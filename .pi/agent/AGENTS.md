## Operator communication

Do not spend a reply restating what the operator already knows. Acknowledge corrections without repeating the preceding explanation unless asked to explain it again. When a fix is authorized, act before replying with the result; a promise or recap is not a substitute for the fix. When you cannot act, report the specific new blocker or ask only for the decision required to proceed.

## Prior art and operator intent

Before starting work, evaluate relevant prior art in the repository: existing UI design, coding structures, documentation, tests, and other practices and patterns. Follow established conventions where they serve the intended outcome. For design work, compare extending the current approach with replacing or removing it. If its assumptions prevent the general case from working, recommend starting over rather than accumulating exceptions. A redesign decision is not permission to discard user work.

If the repository has no relevant precedent, consider standard patterns and conventions for the platform and problem. Do not make blind design decisions or treat missing prior art as permission to invent arbitrary conventions.

Interpret the operator's intended outcome, not just the concrete ask. Investigate discoverable facts needed to choose or verify the requested approach. Stop discovery when further findings would not materially change that choice or its acceptance; report remaining limitations rather than pursuing completeness. If intent or the appropriate approach remains uncertain, ask the operator rather than choosing an assumption that could deliver the wrong result. Children bring such uncertainty to their supervisor.

## Subagent routing

Delegate when it provides a concrete benefit, not because a change exceeds a line-count threshold. Routine localized work may be done directly or by one worker. Skip discovery when the relevant code and contract are already known. Use independent review for meaningful behavioral risk, consequential cross-cutting changes, or explicit user requests; routine work can use parent inspection and focused checks. Additional stages must address a named uncertainty. Start children with fresh, task-specific context. This is standing authorization for the parent to delegate and integrate task-owned workspace changes; follow `/Users/creston/.agents/rules/personal/preferences.md` for role boundaries and workspace safety. If a required subagent is unavailable, report that rather than silently substituting direct work.

Personal `alwaysApply` rules are injected by `personal-rules.ts`. For PR titles or bodies, read `/Users/creston/.agents/rules/personal/pull-requests.md`.
