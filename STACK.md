# STACK.md — frozen stack decisions

This stack is frozen between projects. It is never changed mid-project — a
feature that needs a library outside this list goes to `LATER.md` / NOT-in-v1,
not the other way around. See CLAUDE.md rule 6.

| Layer            | Choice                | Why (boring > novel) |
|-------------------|------------------------|-----------------------|
| Framework         | Expo (managed)         | No native build step until EAS |
| Navigation        | expo-router             | File-based, matches `app/` |
| State             | Zustand                 | No boilerplate, no context wiring |
| Local persistence | expo-sqlite              | On-device, no backend dependency for v1 |
| Crash reporting   | sentry-expo              | Wired before feature packets (PKT-00M) |
| UI components     | react-native-paper       | Material defaults, no design system to invent |
| E2E / regression  | Maestro                 | YAML flows, one per packet |
| Lint / format     | ESLint + Prettier        | Defaults, not edited mid-project |
| CI                | GitHub Actions           | lint + typecheck + Maestro on every push |

## Changing the stack
Not mid-project. Improvements land here between projects, after a ship or a
kill, so the next project inherits them.
