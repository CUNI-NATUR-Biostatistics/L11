# Stage Log

Use this file as the running history for lesson-production decisions and stage transitions.

## Entry format

| Date | Stage | Status | Key change | Record file | Branch / PR | Reviewer |
|---|---|---|---|---|---|---|
| YYYY-MM-DD | Stage X | started/in review/done | One sentence summary | `Workflow/records/...` | `branch-name` / #PR | Name |

## Current lesson log

| Date | Stage | Status | Key change | Record file | Branch / PR | Reviewer |
|---|---|---|---|---|---|---|
| 2026-11-06 | Stage 0 | done | New GLM L11 after the L11/L12 swap; repository created from `_L-template` with all setup items done; scope draft with proposed `osnova_lekci.md` entry (five outcomes), starting-knowledge summary from L01-L10 and standing-practice handling; D1-D6 decided (`glmmTMB()` with a `glm()` Extra, one data story preferred, probabilities without odds in the core, observed-vs-predicted checks, AIC) | `Workflow/records/2026-11-06-stage-0-scope.md` | `lesson/l11-scope-data` / PR not opened | Ondřej Mottl |
| 2026-11-06 | Stage 1 | done | 16 examples from 12 sources; three finalists probed with `glmmTMB`; selected and locked: mistletoe (*Loranthus europaeus*) on 1,015 oak stems in Podyjí NP (Matula et al. 2015, Dryad CC0) (`data/ochmet_duby.csv`, prepared by `R/prepare_mistletoe_data.R`) with an infected 0/1 and a mistletoe count response, DBH and distance to the nearest infected stem as predictors | `Workflow/records/2026-11-06-stage-1-dataset.md` | `lesson/l11-scope-data` / PR not opened | Ondřej Mottl |
| 2026-11-07 | Stage 0 | done | D1 revised: base `glm()` in L11 (Cook's distance and all `lm()` tools work directly; no new package, no `glm()` Extra box); `glmmTMB()` kept for L12 instead of `lme4`; proposed `osnova_lekci.md` entry updated to name `glm()` | `Workflow/records/2026-11-06-stage-0-scope.md` | `lesson/l11-scope-data` / PR not opened | Ondřej Mottl |
| 2026-11-16 | Stage 2 | in review | Skripta story map (49 rows in six parts: data and response types, logistic model, Poisson model, model checks with the Galápagos callback, distance and AIC, conclusion) and knowledge-state ledger complete, with a numerical check on the mistletoe data and nine open choices; awaiting explicit story-map approval before any prose. Revision 1 applies decisions a–i (both responses in Part E, response-scale band, Galápagos collapsed) | `Workflow/records/2026-11-16-stage-2-learning-materials.md` | `lesson/l11-skripta` / PR not opened | Ondřej Mottl (pending) |
| 2026-11-16 | Stage 2 | started | Story map revision 1 and knowledge-state ledger explicitly approved by Ondřej Mottl; structural draft of `skripta.qmd` may begin | `Workflow/records/2026-11-16-stage-2-learning-materials.md` | `lesson/l11-skripta` / PR not opened | Ondřej Mottl |
| 2026-11-16 | Stage 3 | in review | Skripta drafted (structural and development pass), lesson-vision review (Sonnet) and glossary-coverage review (Haiku) resolved, HTML and 55-page PDF rendered and inspected; awaiting human review | `Workflow/records/2026-11-16-stage-2-learning-materials.md` | `lesson/l11-skripta` / PR not opened | Ondřej Mottl (pending) |
| 2026-11-18 | Stage 3 | in review | Two further rounds of independent review (lesson vision, `.ai/` compliance, glossary coverage), five new figures and the author's review comments applied (equal 7 cm diameter classes, temperature and pH as normal-response examples, grey optional boxes in the PDF); HTML and 60-page PDF rendered | `Workflow/records/2026-11-16-stage-2-learning-materials.md` | `lesson/l11-skripta` / PR not opened | Ondřej Mottl (pending) |
| 2026-12-02 | Stage 3 | done | Human review of the skripta approved; PR opened; findings of the independent PR review resolved (alt text, summary table, biology statements checked against Matula et al. 2015, chunk options, R style of the helpers); HTML and 62-page PDF re-rendered | `Workflow/records/2026-11-16-stage-2-learning-materials.md` | `lesson/l11-skripta` / #2 | Ondřej Mottl |
