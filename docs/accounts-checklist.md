# Accounts Checklist

Turn on two-step login (2FA) for every account on the day it is created. Use an authenticator app, not SMS. Store recovery codes offline.

Owner = who holds the account and pays. ASSUMPTION: the developer owns accounts during the pilot. OCSAR/university ownership after the pilot is an open question (Q9). Ideally each account has one backup admin.

| Done | Account | Notes | Owner (ASSUMPTION) | 2FA |
|---|---|---|---|---|
| [ ] | GitHub | Private repo. Turn on secret scanning | Developer | [ ] |
| [ ] | Supabase: **dev** project | Region Singapore | Developer | [ ] |
| [ ] | Supabase: **staging** project | Region Singapore | Developer | [ ] |
| [ ] | Supabase: **prod** project | Region Singapore. Only real data lives here | Developer; backup admin: [TBD] | [ ] |
| [ ] | Firebase | Push notifications only. No analytics or database | Developer | [ ] |
| [ ] | Sentry | Error reports. No personal content in logs | Developer | [ ] |
| [ ] | Language-model provider | Provider [TBD]. Check data-retention and no-training terms | Developer | [ ] |
| [ ] | Apple Developer | Needed to publish on iOS. Paid; needs an individual or organisation identity | [TBD] | [ ] |
| [ ] | Google Play Console | Needed to publish on Android. One-time fee | [TBD] | [ ] |

Before publishing in the stores: decide whether the app is listed under a person or under BRAC University (Q9).
