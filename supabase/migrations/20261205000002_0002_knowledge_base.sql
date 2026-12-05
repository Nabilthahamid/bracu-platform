-- 0002: knowledge base for the career assistant (RAG) on pgvector.
-- Tables follow bracu_platform_v2.dbml section 8, with one deliberate change:
-- embeddings are vector(1024) (Amazon Titan Text Embeddings v2), not 768.

-- profiles.embedding was created as vector(768) in 0001. It holds no data yet.
-- A policy depends on the column, so drop it, change the type, and recreate it unchanged.
drop policy profiles_insert_own on public.profiles;
alter table public.profiles alter column embedding type extensions.vector(1024);
create policy profiles_insert_own on public.profiles for insert to authenticated
  with check (
    user_id = (select auth.uid()) and is_alumni is not true
    and embedding is null and embedding_updated_at is null
  );

create type public.source_approval as enum ('draft', 'approved', 'retired');

create table public.knowledge_sources (
  id uuid primary key default gen_random_uuid(),
  kind varchar(30),  -- ocsar_guide | forum_answer | admissions | policy
  title varchar(250),
  url varchar(500),
  ref_table varchar(60),
  ref_id uuid,
  approval public.source_approval default 'draft',
  approved_by uuid references public.users (id),
  approved_at timestamptz,
  last_indexed_at timestamptz
);

create table public.knowledge_chunks (
  id uuid primary key default gen_random_uuid(),
  source_id uuid references public.knowledge_sources (id),
  chunk_index int,
  content text,
  language varchar(5),
  embedding extensions.vector(1024),
  token_count int
);

create index knowledge_chunks_source_idx on public.knowledge_chunks (source_id);
create index knowledge_chunks_embedding_idx
  on public.knowledge_chunks using hnsw (embedding extensions.vector_cosine_ops);

alter table public.knowledge_sources enable row level security;
alter table public.knowledge_chunks enable row level security;

-- Signed-in users may read approved sources and their chunks. Staff read everything.
create policy knowledge_sources_select on public.knowledge_sources for select to authenticated
  using (approval = 'approved' or public.is_staff());
create policy knowledge_chunks_select on public.knowledge_chunks for select to authenticated
  using (
    public.is_staff()
    or exists (
      select 1 from public.knowledge_sources s
      where s.id = source_id and s.approval = 'approved'
    )
  );

-- Staff may add DRAFT sources only. The approval column is never client-writable after that:
-- it changes only through set_knowledge_source_approval() below. Chunks are written by the
-- AI service (service connection), never by a client.
create policy knowledge_sources_staff_insert on public.knowledge_sources for insert to authenticated
  with check (public.is_staff() and approval = 'draft' and approved_by is null and approved_at is null);

create function public.set_knowledge_source_approval(source uuid, new_status public.source_approval)
returns void
language plpgsql security definer set search_path = ''
as $$
begin
  if not public.is_staff() then
    raise exception 'staff only' using errcode = '42501';
  end if;
  update public.knowledge_sources
     set approval = new_status,
         approved_by = case when new_status = 'approved' then (select auth.uid()) else approved_by end,
         approved_at = case when new_status = 'approved' then now() else approved_at end
   where id = source;
  if not found then
    raise exception 'unknown source' using errcode = 'P0002';
  end if;
  insert into public.audit_logs (actor_id, action, entity_type, entity_id, meta)
  values ((select auth.uid()), 'knowledge_source_' || new_status::text, 'knowledge_source', source, null);
end;
$$;
revoke all on function public.set_knowledge_source_approval(uuid, public.source_approval) from public, anon;
grant execute on function public.set_knowledge_source_approval(uuid, public.source_approval) to authenticated;

-- Similarity search over APPROVED sources only. SECURITY INVOKER: RLS still applies.
create function public.match_chunks(query_embedding extensions.vector(1024), match_count int default 4)
returns table (source_id uuid, title varchar, content text, similarity float)
language sql stable set search_path = ''
as $$
  select c.source_id, s.title, c.content,
         1 - (c.embedding operator(extensions.<=>) query_embedding) as similarity
  from public.knowledge_chunks c
  join public.knowledge_sources s on s.id = c.source_id
  where s.approval = 'approved' and c.embedding is not null
  order by c.embedding operator(extensions.<=>) query_embedding
  limit least(greatest(match_count, 1), 20);
$$;
revoke all on function public.match_chunks(extensions.vector, int) from public, anon;
grant execute on function public.match_chunks(extensions.vector, int) to authenticated, service_role;

revoke all on public.knowledge_sources, public.knowledge_chunks from anon;
