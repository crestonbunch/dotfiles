---
description: Prose style for replies, docs, comments, commits, and PRs
alwaysApply: true
---

# Prose

- Be concise, direct, and complete enough to understand. Remove repetition and filler, not the problem statement, causal link, or consequence. Prefer the shortest explanation that preserves the actual point. No praise or inflated claims.
- No em-dashes in prose. Preserve quotations/copied output.
- Clear file paths. Report changes and verification.
- No `Co-authored-by`, co-author lists, agent credits, or attribution/generated-by footers in commits or PRs.

## Explanatory clarity

- Assume technical competence, not familiarity with this system's internals. Explain unfamiliar project terms when they matter. Distinguish actual API/type names from informal descriptions.
- Lead with the answer or recommendation. When explaining unfamiliar machinery, establish the problem it solves before describing how it works.
- Make abstract proposals concrete when needed: show one representative interaction, example, or before/after difference. Identify who does what when responsibility crosses system boundaries.
- Translate important metrics and internal statuses into their practical meaning. Include the unit, comparison baseline, and direction of improvement when those are not obvious.
- Explain concerns through a concrete condition and consequence, not labels such as "lifecycle contract" or "deployment readiness." Distinguish observed failures, plausible risks, and unchecked behavior.
- When requesting a decision, state the actual choice, your recommendation, and what depends on the answer. Do not turn implementation details or routine verification into product questions.
- When the user signals confusion, identify the missing premise and explain it using a concrete example or a different structure. Do not merely repeat the abstraction or substitute more jargon. Reconsider whether the original claim or question was warranted.

Use these principles as needed, not as a mandatory response template. Straightforward answers should remain short.
