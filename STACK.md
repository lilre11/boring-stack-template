# STACK.md — frozen stack decisions

This stack is frozen between projects. It is never changed mid-project — a
feature that needs a library outside this list goes to `LATER.md` / NOT-in-v1,
not the other way around. See CLAUDE.md rule 6.

| Layer            | Choice                | Why (boring > novel) |
|-------------------|------------------------|-----------------------|
| Framework         | Expo (managed)         | No native build step until EAS |
| Navigation        | expo-router             | File-based, matches `app/` |
| State             | Zustand                 | No boilerplate, no context wiring |
| Data — local lane | expo-sqlite              | Default. One user, one device, no backend |
| Data — backend lane | Supabase (@supabase/supabase-js) | ONLY if the core action inherently needs shared data/accounts |
| Crash reporting   | @sentry/react-native     | Wired before feature packets (PKT-00M) |
| UI components     | react-native-paper       | Material defaults, no design system to invent |
| E2E / regression  | Maestro                 | YAML flows, one per packet |
| Lint / format     | ESLint + Prettier        | Defaults, not edited mid-project |
| CI                | GitHub Actions           | lint + typecheck on every push; Maestro at graduation |

## Data lane rule (decided once, at /init, per project)
Ask: "Does the CORE ACTION require another user's data or an account?"
- NO → local lane. Even if v2 might need a backend. Ship v1 local.
- YES → backend lane. Supabase client lives in lib/supabase.ts only.
  Auth screens count against the 3 core actions — they are never free.
Switching lanes mid-project is a stack change → forbidden, see LATER.md.

## Changing the stack
Not mid-project. Improvements land here between projects, after a ship or a
kill, so the next project inherits them.
