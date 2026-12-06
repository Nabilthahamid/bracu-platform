"""Serve apps/app/build/web on 127.0.0.1:8080 with caching switched off, so a browser
always loads the newest build after a rebuild. Local development only."""
import functools
import http.server
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent / "apps" / "app" / "build" / "web"


class NoCache(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        self.send_header("Cache-Control", "no-store, max-age=0")
        super().end_headers()


if __name__ == "__main__":
    handler = functools.partial(NoCache, directory=str(ROOT))
    http.server.ThreadingHTTPServer(("127.0.0.1", 8080), handler).serve_forever()
