# L11 exercise blueprint

## Metadata and authoring gate

- Week: L11, GLM: binární a početní odezva
- Date: 2026-12-05 (Europe/Prague)
- Drafted with: Claude (Claude Code, Opus 5.5); responsible author: Ondřej Mottl
- Presentation dependency: Ondřej Mottl approved the L11 presentation (Stage 5) on 2026-12-05; presentation PR #3 merged on 2026-12-05 (`e55b2e6`), after the synchronized PollsLive render.
- Branch: `lesson/l11-exercises`, created on 2026-12-05 from the updated `main` (`e55b2e6`) after Ondřej Mottl's go-ahead to start the exercise
- Human plan approval: Ondřej Mottl, 2026-12-06, approved the blueprint with decisions D1–D3 as recommended (no revisions requested)
- Status: script drafted and independently reviewed twice (2026-12-06); fixes of the second review applied; approved by Ondřej Mottl on 2026-12-08 (see "Human approval" below); findings of the independent PR review resolved on 2026-12-08 (see "Independent PR review" below); explanations of the model checks and optional N07 added, reviewed a third time and the extended timing approved on 2026-12-08 (see "Independent review 3" below); findings of the second independent PR review resolved on 2026-12-09 (see the last section)

## Design idea

The lecture and the skripta model mistletoe with stem diameter (`dbh_cm`) and distance to the nearest infected stem. The exercise keeps the same stems and the same workflow but asks a question the lesson did not answer: **does competition from neighbouring stems (`index_konkurence`, the Hegyi index already in the lesson file) change infection?** The source paper's title says that infection "is influenced by competition and host size" (Matula et al. 2015), so students test a published claim with the tools of the week.

Students therefore repeat every step of the lesson on a new predictor instead of copying the skripta: line versus GLM, predicted probabilities with their uncertainty, the multiplier `exp(sklon)`, observed versus expected shares and counts, and Cook's distance. The closing task brings back stem diameter and shows why competition and size cannot be separated easily: the Hegyi index contains the focal stem's own diameter, so the two predictors correlate at r = −0.78. One transfer task on another count dataset (`InsectSprays`, built into R) shows a count model with a categorical predictor.

Focus on statistics and ecology, not arithmetic drills (Ondřej Mottl's request for L10, 2026-12-02). Students write all model and check code themselves; only longer helper constructions (class breaks, the expected-frequency table) are supplied as worked examples on the lesson's predictor first, then modified by the student.

## Data probe (R 4.5.1, `--vanilla`, 2026-12-05)

All values from `data/ochmet_duby.csv` (1,015 stems, 96 infected) and `datasets::InsectSprays`.

| Model | Key numbers |
| --- | --- |
| `index_konkurence` | 0.82–23.4; quartiles 3.5, 4.6, 5.9; correlation with `dbh_cm` −0.78 |
| `lm(napaden ~ index_konkurence)` | fitted values −0.37 to 0.20; 55 stems below 0 |
| `glm(napaden ~ index_konkurence, binomial)` | slope −0.556 (SE 0.081, z −6.9); AIC 576.7. Predicted probability 0.26 (index 2), 0.06 (index 5), 0.004 (index 10) |
| Observed vs expected infected stems, five equal-size classes of the index | 41/43.8, 26/24.0, 17/15.5, 9/9.3, 3/3.4: close fit |
| Cook's distance (logistic, competition) | maximum 0.036 (stem 537, infected, index 6.8); 100 stems above 4/n = 0.0039 |
| `glm(pocet_ochmetu ~ index_konkurence, poisson)` | multiplier `exp(sklon)` 0.545 per index unit (95% CI 0.487–0.608); AIC 972.4 |
| Observed vs expected stems with 0, 1, 2, 3+ mistletoes (Poisson, competition) | 0: 919 vs 867; 1: 58 vs 126; 2: 17 vs 18; 3+: 21 vs about 4. Too many stems without mistletoe and with many: clustering, as in the lecture |
| Candidates for infection (binomial) | `dbh_cm` 551.2; `index_konkurence` 576.7; both 552.4. In the additive model the competition slope is −0.11 (SE 0.12; CI includes 0), the diameter slope 0.147 |
| Candidates for counts (Poisson) | `dbh_cm` 938.1; both 933.8; competition slope in the additive model −0.21 (SE 0.086), multiplier about 0.81 |
| `glm(count ~ spray, poisson)` on `InsectSprays` (72 plots, 6 sprays) | multipliers against spray A (14.5 insects): B 1.06, C 0.14 (CI 0.09–0.21), D 0.34, E 0.24, F 1.15; two zero counts; with a single categorical predictor the predicted counts equal the group means |

Reading for the closing task: competition alone predicts infection well, but once diameter is in the model it adds almost nothing for the yes/no response and a little for the counts. A careful conclusion is that thick stems with few competitors are infected more often, and the data cannot fully separate size from competition, because the index is computed from the stem's own size.

## Outcomes-to-task map

This is the approved plan; the final task map and timing are in "Final task map and timing (2026-12-08)" below.

Weekly outcomes (Stage 0 record, outcome 5 without overdispersion by the decision of 2026-12-02):

1. Distinguish continuous, binary and count responses and assign a distribution and model type.
2. Explain why a linear model with normal residuals does not suit 0/1 data and counts.
3. Fit a logistic and a Poisson model with `glm()` and interpret the effect through predicted probabilities or counts and their uncertainty.
4. Interpret a Poisson coefficient as a multiplier of the expected count and explain the role of the link function in words.
5. Judge whether the model fits the data (observed versus expected, Cook's distance, independence) and write a careful biological conclusion.

| Task | Heading (Czech, draft) | Student action | Outcomes | Min |
| --- | --- | --- | --- | ---: |
| Příprava | – | Download and open files, load `data_ochmet`, check `str()` and missing values | – | 5 |
| L11-U01 | Jaká odezva to je? | For six variables (`napaden`, `pocet_ochmetu`, `dbh_cm`, `index_konkurence`, `InsectSprays$count`, one continuous measure from `trees`) write the response type, distribution and `family` | 1 | 5 |
| L11-U02 | Co udělá přímka s konkurencí? | Fit `lm(napaden ~ index_konkurence)`, find the range of fitted values and count stems below 0, draw the residual plot (two bands), say in two sentences why the line is unsuitable | 2 | 8 |
| L11-U03 | Jak konkurence mění pravděpodobnost napadení? | Fit the logistic model, read the sign of the slope, predict probabilities for index 2, 5 and 8 (drafting: 10 replaced by 8, see below) with `type = "response"` and `se.fit = TRUE`, compute 95% intervals, write one sentence per stem | 3 | 13 |
| L11-U04 | Sedí model na pozorované podíly? | Worked example: classes of the index with `cut()` and supplied breaks. Student: observed and expected infected stems per class with `tapply()`, Cook's distance with the 4/n line, the most influential stem, independence verdict for stems of multi-stem trees (sporné) | 5 | 10 |
| L11-U05 | Kolik ochmetů roste při silné konkurenci? | Fit the Poisson model, `exp(coef())` and `exp(confint())` as multiplier per index unit, predicted counts for index 2, 5 and 8. Worked example (expected frequencies for the diameter model, as in the skripta); student repeats it for the competition model and says what the mismatch at 1 and 3+ mistletoes means biologically | 3, 4, 5 | 14 |
| L11-U06 | Kolik hmyzu zůstane po postřiku? | `InsectSprays`: choose the response type, fit `glm(count ~ spray, poisson)`, read multipliers against spray A with CIs, name the most effective sprays, compare predicted counts with group means | 1, 3, 4 | 11 |
| L11-U07 (closing, own top-level section) | Konkurence, nebo velikost kmene? | Correlation of diameter and index (and why: the index contains the stem's own diameter); candidate models (diameter, competition, both) for infection and for counts; AIC; competition slope with CI in the additive models; two-sentence conclusion that compares the result with the paper's claim and names one limitation | 3, 5 | 18 |

Core direct work: about 84 minutes (author estimate: 5 + 5 + 8 + 13 + 10 + 14 + 11 + 18), within the 85–95 minute target only if novices are not much slower than the author. In L10 independent reviewers estimated novices at 1.1–1.3 times the author estimate, so a realistic range is about 90–105 minutes. Fallback (teacher decision in class, not in the script): move U06 to the optional bank. Internal checkpoint: start U07 by about minute 70.

## Optional practice plan

| ID | Purpose | Requires | Min |
| --- | --- | --- | ---: |
| L11-N01 | Galápagos endemics revisited: `glm(pocet_endemitu ~ log(plocha_km2), poisson)`. In L10 Daphne Minor with zero endemics ruled out the logarithm of the response; the Poisson model handles the zero. Multiplier for tenfold area 1.88; predictions 11 (1 km²) and 39 (100 km²), close to L10's square-root model. Cook's distance flags one large island (maximum 2.2) | own data load (`druhy_galapagy.csv`, already in the L11 data folder) | 10 |
| L11-N02 | Same 1-unit step, different change in probability: probabilities at index 2→3 and 8→9 from the U03 model | U03 | 6 |
| L11-N03 | Curve with confidence band for the U03 model (the skripta's `plot()` and `lines()` construction on the new predictor) | U03 | 8 |
| L11-N04 | Correct four misleading conclusions: the slope −0.56 read as a drop in probability; a small p-value as proof that competition causes lower infection; non-normal residuals as a reason to reject the GLM; AIC compared between the line and the logistic model | U02–U05 | 10 |
| L11-N05 (decision D2) | Sexing penguins from body mass: logistic model of `pohlavi` on `hmotnost_tela_g` for Adélie penguins (a standard field-ornithology use of logistic regression) | `palmer_penguins.csv` copied from L10 | 10 |

Purposes: transfer (N01, N05), understanding of the link function (N02, N03), reflection (N04).

## Assumed knowledge and prerequisites

- R from L01–L10 exercises (checked by search of `Exercises/*.R`): `read.csv()`, `str()`, `colSums()`, `is.na()`, `table()`, `mean()`, `range()`, `sum()`, `tapply()` (L06, L08), `cor()` (L02, L07), `data.frame()`, `lm()`, `coef()`, `confint()`, `fitted()`, `residuals()`, `predict()` with `newdata`, `AIC()`, `cooks.distance()` with the 4/n line, `plot()`, `abline()`, `cor()`, `log()`, `exp()`.
- From the L11 lecture and skripta: `glm()` with `family = binomial` and `family = poisson`, `predict(type = "response", se.fit = TRUE)`, `exp(coef())`, `exp(confint())`, observed versus expected shares and frequencies, `dpois()` and `cut()` (skripta only, not in any earlier exercise; both supplied in worked examples with a short explanation).
- The competition index is not explained in the skripta or the deck. The script explains it in two sentences before U02. Checked on 2026-12-06 against the formula in Matula et al. (2015), Methods, "Data collection" (MathML of equation e001 in the Europe PMC full text, PMC4436252): CI = sum over competitors j within 12 m of d_j / (d_i (l_ij + 1)), so the focal stem's own DBH d_i is in the denominator and 1 m is added to each distance.
- No prerequisite refresher block; a short "Připomenutí" lists the GLM checks from the deck's model-choice table (observed versus expected shares or frequencies, Cook's distance, independence from the study design). No custom function.

## Data and dependencies

- Files: `data/ochmet_duby.csv` (CC0; already distributed with the lesson) and, for N01, `data/druhy_galapagy.csv` (GPL; already in the L11 data folder). If D2 is accepted, `data/palmer_penguins.csv` is copied unchanged from L10 (CC0) and added to `website-release.yml` and `data/README.md`.
- Built into R: `InsectSprays`, `trees` (`datasets`). No packages, no `library()`, no `here`.
- Setup as in L10: download the script and CSV files, a project folder with a `data` subfolder, `file.exists()` check with a Czech message.
- Observational units stated at first use: one stem (mistletoe), one field plot (sprays), one island (N01).
- Core objects: `data_ochmet`; `mod_napaden_konkurence_primka`, `mod_napaden_konkurence`, `mod_pocet_konkurence`; `data_postriky` (copy of `InsectSprays`), `mod_hmyz`; closing `mod_napaden_dbh`, `mod_napaden_oba`, `mod_pocet_dbh`, `mod_pocet_oba`. No core object is overwritten.

## Teacher facilitation (internal only)

- 3 min before U02: the Hegyi index in words (sum of neighbours' diameters, weighted by distance, relative to the stem's own diameter); it is a property of the neighbourhood.
- 2 min after U05: the 0/1/3+ mismatch is the clustering from the lecture; no new term.
- 4 min before U07: why two correlated predictors share one effect; "při stejné hodnotě toho druhého" from the deck.
- Discussion after U07: compare the conclusions of pairs with the paper's title.

## Out of scope

Remedies for overdispersion (quasi-Poisson, negative binomial; overdispersion itself is named in U05, U06 and N06 and measured only in optional N07, as in the skripta), odds and odds ratios, deviance and likelihood-ratio tests, binomial responses with more than one trial, offsets, mixed models (the next lesson; the multi-stem trees are only named as a limitation), formal collinearity measures.

## Risks

- **Collinearity is new as a word.** The closing task uses only what the deck showed ("při stejné hodnotě toho druhého") and the correlation; no VIF.
- **The index includes the focal diameter.** Stated in the worked example before U07 from the paper's definition, so the conclusion does not overreach.
- **Expected-frequency table is long code.** Supplied for the diameter model; the student changes one model name.
- **Timing.** See the fallback above.
- **Paper versus published file.** The published file has 96 infected stems, the paper 131 (data README). The script says that results may differ from the paper for this reason.

## Decisions for Ondřej Mottl

- **D1. Competition index as the exercise's question.** Recommended: yes, because it is in the lesson file, tests the paper's own claim and trains every step on a new predictor instead of repeating the skripta.
- **D2. Penguin sexing (N05) as an optional binary transfer.** Recommended: yes, as an optional task only, because it is the only clean ecological binary example available without a new data source; it costs one copied CC0 file.
- **D3. InsectSprays (U06) in the core route.** Recommended: yes, with the recorded fallback to move it to the optional bank, because it is the only core transfer to a different dataset and shows a count model with a categorical predictor.

## Drafting and validation (2026-12-06)

### Changes against the plan

- **Prediction points 2, 5 and 8 instead of 2, 5 and 10** (U03, U05). At index 10 the lower bound of the logistic interval, computed as fit ± 1.96 SE on the probability scale as in the skripta, is below 0 (−0.00009). At index 8 every bound lies inside (0, 1). No stem with index 8 or more is infected (0 of 83), which the expected result states.
- **N05 masses 3400, 3700 and 4000 g** instead of more extreme masses, for the same reason (3200 g and 4200 g give bounds outside 0–1).
- **Paper comparison in U07** uses only verified statements: the abstract says stem infection depends mostly on stem size, while competition matters most for whole trees and mistletoe abundance. The paper's direction for abundance is not cited: its Results ("increased ... with increasing CIstem") and Discussion contradict each other, and the published file differs from the paper (96 against 131 infected stems).
- **Index explanation** before U02 follows the verified formula (neighbours' diameters divided by the focal diameter and by distance + 1 m, within 12 m).
- **Classes for U04** come from `quantile()` (used in the L01 exercise) and `cut()` with `include.lowest = TRUE` in a worked example: five classes of 203 stems.
- **D2 implemented:** `data/palmer_penguins.csv` copied unchanged from L10 (SHA-256 `051995a0…0741`, identical), added to `website-release.yml` and `data/README.md`.

### Checks run (R 4.5.1, `--vanilla`, temporary folder outside the repository)

1. UTF-8 without byte-order mark, no replacement characters, LF line endings; `parse()` succeeds. One line exceeds 80 characters (a URL).
2. The unfilled script sourced from a clean session in a temporary folder with only `cviceni.R` and `data/`: no error; creates only the worked-example objects.
3. Reference harness (untracked, in the session scratchpad): every task solved along the student route, following the hints; every expected value in the script matches (U01–U07, N01–N03, N05; N04 is verbal and rests on N02, U04, U05 and U07).
4. Answer spaces are two blank lines; no task leaves an incomplete expression.
5. No `library()`, `require()`, `install.packages()`, `setwd()`, `attach()`, `View()`, `par()`, `T`/`F`, TODO markers, teacher cues or "·" separators.
6. Timing: unchanged author estimate of about 84 min for the core route; independent estimate pending from the review.

Independent review: see the next section.

## Independent review (2026-12-06)

Reviewer: separate read-only subagent (Sonnet, balanced effort; complete exercise review per the subagent tiers in `.ai/core/behaviour.md`), prompt `.ai/agents/exercise-reviewer.md`. The reviewer solved every task in its own harness; all expected values matched. It did not run RStudio live or rehearse the download route (the L11 URLs are not published yet).

| Finding | Resolution |
| --- | --- |
| M1. Core route too long: reviewer's novice estimate about 111 min (100–120) against the author's 84 min; target 85–95 | Resolved by Ondřej Mottl's decision of 2026-12-06; see "Decision on M1" below |
| M2. U05 step 4: copying the whole worked example and replacing the model name would overwrite `mod_pocet_konkurence` with the diameter model | Fixed: step 4 names the exact lines to copy (from the comment "Očekávaný počet ochmetů pro každý kmen" to `data_cetnosti_dbh`), says not to copy the model, and lists both replacements with their counts. Rechecked: AIC of `mod_pocet_konkurence` stays 972.4 |
| S1. Skripta and deck say "Index konkurence v této lekci nepoužijeme" | Fixed in the exercise only: the index section opens by saying the lecture did not use the index and that the exercise asks a new question |
| S2. Standing practices without evidence | `plot_distribution_before_summary`: U01 now asks for a histogram of `index_konkurence` (check now passes). `show_groups_in_plot`: U06 now asks for a box plot by spray; the checker still reports it as missing because the box plot is student code, named only in the hint. `plot_residual_qq`: omitted on purpose, because GLM checks do not use normality of residuals (lecture and Připomenutí). Cook's distance and independence for the Poisson models: omitted for time; U04 trains both on the logistic model. Interaction: U07 now says it is not tested |
| S3. N04 depends on N02 and U07 | Fixed: `Zadání` names U04, U05, U07 and N02 |
| S4. N03 `Nápověda 1` restated the task | Rewritten as a conceptual hint (dense sequence of predictor values; the band as two more lines) |
| S5. `order()` never introduced | Replaced by `which.max()` (known from earlier lessons and U04); N01 asks for one island |
| m1. Line of 111 characters | Fixed; only a URL exceeds 80 characters |
| m2. Restart without action | Added "Ctrl + A … Ctrl + Enter" |
| m3. "0, 1, 2 a více" | Fixed to "0, 1, 2 a 3 a více" |
| m4. `confint()` profiling message | Explained in Připomenutí |
| m5. Preflight stops when optional-only files are missing | Not changed: same pattern as L10; all files are on the same download route |
| m6. U07 expected result contains the full conclusion | Not changed: same as L10 |
| m7. N05 interpretation relied on breeding-season biology | Replaced by data-based questions |
| m8. `InsectSprays` Poisson model is overdispersed (about 1.5) | Recorded here as a known limitation; overdispersion is out of scope by the decision of 2026-12-02 |

Timing after the revisions (reviewer's novice estimate plus about 2 min for the new histogram and box plot): about 113 min with U06 in the core route, about 99 min without it.

Checks rerun after the revisions: `parse()`, clean-session `source()` of the unfilled script, the U05 copy step as instructed, the new histogram and N01 statements; `R/check_prior_practices.R L11` (2 rows missing, both explained above).

Task numbers in the table above refer to the reviewed draft, in which the InsectSprays task was U06 and the closing task U07.

## Decision on M1 (2026-12-06)

Ondřej Mottl chose the recommended option on 2026-12-06: move the InsectSprays task to `Úlohy navíc` and drop the count predictions from U05. This replaces the in-class fallback recorded under D3.

Changes in `Exercises/cviceni.R`:

- The InsectSprays section, its worked example and the task moved to the end of `Úlohy navíc` as N06 (unchanged content).
- The closing task is now U06; all references updated (overview "U01–U06" and "N01–N06", U03 interpretation, N04 `Zadání`, hint and expected result, recap mapping).
- U05 step 3 (expected counts with intervals at index 2, 5 and 8) removed with its hint sentence and expected values; the copy step is now step 3. Predicted counts with intervals remain practised in N01; the learning outcome now names predicted probabilities with intervals only.
- U01 keeps `InsectSprays$count` as one of the six response variables.

Core route after the change: U01–U06. Reviewer-based estimate about 95 min: about 99 min after moving the InsectSprays task, minus about 4 min for the removed U05 predictions.

Checks rerun after the change (R 4.5.1, `--vanilla`, temporary folder): UTF-8 without byte-order mark, LF endings; `parse()`; clean-session `source()` of the unfilled script; reference harness along the new student route (U01–U06, N01, N03, N05, N06): every expected value matches; only line 24 (a URL) exceeds 80 characters; `R/check_prior_practices.R L11` reports the same two explained rows (`plot_residual_qq`, `show_groups_in_plot`, the latter now in optional N06). Not rerun: an independent review of the changed script (the change is a move and a deletion of reviewed text).

## Independent review 2 (2026-12-06)

Requested by Ondřej Mottl on 2026-12-06 after the M1 decision. Reviewer: separate read-only subagent (Sonnet), `.ai/agents/exercise-reviewer.md`, whole script read and solved in a clean folder (R 4.5.1, `--vanilla`). Every value in every `Očekávaný výsledek` reproduced; task anatomy, prohibited patterns, first-use audit, copy step in U05 and recap mapping passed. Not verified: live RStudio, download route, the source paper (taken from the record), images of plots.

| Finding | Status |
| --- | --- |
| M1. U06 count conclusion rests on a Poisson interval that U05 shows to be too narrow: dispersion 1,67 in `pocet_ochmetu ~ dbh_cm + index_konkurence`; with this dispersion the competition multiplier is 0,81 (95% interval 0,65 to 1,004, p = 0,055) instead of 0,68 to 0,96. "Závěr se shoduje se souhrnem článku" is stronger than the data allow | Open, decision for Ondřej Mottl. Author check: confirmed in R (quasi-Poisson refit, author's check only; quasi-Poisson is not used in the script). Reviewer's fix: add a clause on overdispersion to the U06 expected result and limitations, and write "neodporuje souhrnu článku"; no new method |
| M2. Core route about 100 min (90–115) against 85–95 | Open. Reviewer's fix: move "Porovnejte ho se souhrnem článku" from U06 step 4 to `Interpretace` (about 3 min) |
| M3. Outcome "ani malým počtům" (lines 92–93) not earned by a core task; link function not named in any core task | Open. Reviewer's fix: delete "ani malým počtům"; add one `Interpretace` question on the link function to U03 or U05 |
| m1–m10 (decimal-comma list in the class example, title translation, "průměr v průměru", U02 slope not requested, U03 hint near a recipe, feet without SI, header still names "postřiky", public written conclusions, preflight for optional files, selection wording) | Open; m5, m8, m9 recommended unchanged |

Full report: session scratchpad (`l11_ex/review_exercise_2.md`), not in the repository.

### Fixes applied after review 2 (2026-12-06)

Ondřej Mottl approved applying the reviewer's fixes on 2026-12-06 ("Apply the excercise fixes").

- M1: the U06 expected result now says that the Poisson model does not fit these counts (U05, clustering), that the interval is probably narrower than it should be and its upper bound 0,96 lies near 1, that the count conclusion is weaker, and that it "neodporuje" the paper's summary; overdispersion is added to the limitations. No new method.
- M2: "Porovnejte ho se souhrnem článku" moved from U06 step 4 to `Interpretace`.
- M3: "ani malým počtům" deleted from the outcomes; U03 `Interpretace` asks to explain in own words why the slope is read on another scale than the probability and what the link function converts.
- m1 list with semicolons; m2 title "je ovlivněno konkurencí a velikostí hostitele"; m3 "střední průměr kmene"; m4 U02 step 1 asks for the coefficients; m6 feet with metres (as in L10); m7 header "ochmet a konkurence"; m10 selection ends at `read.csv(file = soubor_tucnaci)`. Not changed (as recommended): m5, m8, m9.

Checks rerun (R 4.5.1, `--vanilla`, temporary folder): UTF-8 without byte-order mark, LF endings; `parse()` and clean-session `source()`; reference harness along the student route, every expected value matches (U06 numbers unchanged); only line 24 (URL) exceeds 80 characters; `R/check_prior_practices.R L11` the same two explained rows. Not rerun: an independent review (wording changes only; the changed U06 text was checked against the R output by the author).

## Human approval (2026-12-08)

Ondřej Mottl approved the exercise on 2026-12-08 ("I approve the exercise, prepare its PR"), after the fixes of the second independent review (U06 count conclusion with overdispersion, paper comparison moved to `Interpretace`, link-function question in U03, wording fixes). No revisions requested.

## Final task map and timing (2026-12-08)

The tables under "Outcomes-to-task map" and "Optional practice plan" are the approved plan. They still show the reviewed draft, in which the InsectSprays task was U06, the closing task was U07 and there was no N06. The final state after the M1 decision and the fixes of review 2:

| Task | Heading | Outcomes | Author min |
| --- | --- | --- | ---: |
| Příprava | – | – | 5 |
| L11-U01 | Jakých hodnot může odezva nabývat? | 1 | 5 |
| L11-U02 | Co měří index konkurence? | 2 | 8 |
| L11-U03 | Jak konkurence mění pravděpodobnost napadení? | 3, 4 (link function in `Interpretace`) | 13 |
| L11-U04 | Sedí model na pozorované počty napadených kmenů? | 5 | 10 |
| L11-U05 | Kolik ochmetů roste při silné konkurenci? | 4, 5 | 10 |
| L11-U06 (closing) | Konkurence, nebo velikost kmene? | 3, 5 | 15 |

| ID | Purpose | Requires |
| --- | --- | --- |
| L11-N01 | Transfer: Galápagos endemics with a Poisson model | own data load |
| L11-N02 | Link function: the same step at two places of the curve | U03 |
| L11-N03 | Link function: curve with its confidence band | U03 |
| L11-N04 | Reflection: four misleading conclusions | U04, U05, U06, N02 |
| L11-N05 | Transfer: penguin sex from body mass | `palmer_penguins.csv` |
| L11-N06 | Transfer: insecticide sprays as a Poisson model with groups (former U06) | own data load |
| L11-N07 | Size of the overdispersion: dispersion ratio by hand and with `performance::check_overdispersion()` (added 2026-12-08) | U03, U05, U06; optional package `performance` |

Timing: the author estimate is about 66 min (U05 minus about 4 min for the removed predictions, U06 minus about 3 min for the moved paper comparison). The independent novice estimates are higher: about 99 min after moving InsectSprays (review 1, adjusted), and about 100 min (90–115) in review 2 before its M2 fix of about 3 min. The realistic core route is therefore about 95–100 min, at or slightly above the 85–95 min budget of `exercises.md` and inside the 120-minute practical. No timed class run exists.

Exception approved by Ondřej Mottl on 2026-12-08 ("I approve the timing"), as recommended by the author: the core route stays as it is, because the overrun is small and the 25–35 min reserve absorbs it. In-class fallback for a slow group (teacher decision, not in the script): skip U06 step 3 (counts) and write the conclusion for infection only.

## Independent PR review (2026-12-08)

Two separate read-only reviewers checked PR #5 at `71b3793`: a purpose reviewer (Opus, because the exercise states numerical GLM results that had to be recomputed; it solved every task in its own harness with R 4.6.2 and reproduced every expected value) and a rules reviewer (Sonnet, enough for reading rules against text). The author checked each finding against the head commit before acting on it.

| Finding | Resolution |
| --- | --- |
| N06 read an interval containing 1 as "prokazatelně neliší" | Fixed: hint and expected result say "data rozdíl od postřiku A neprokazují"; the expected result adds that an increase of about 40 % in F is still compatible with the data and that the intervals are probably too narrow (Pearson dispersion 1,51) |
| No `STAGE_LOG.md` entry for the exercise | Fixed: row added |
| Task map and timing in this record described the superseded draft | Fixed: section "Final task map and timing" above |
| Core route about 95–100 min against 85–95 | Exception and fallback recorded above; approved by Ondřej Mottl on 2026-12-08 |
| PR text said "90-minute class" | Corrected to the 120-minute practical in the PR description |
| U04 named only "kmen 537", while `which.max()` returns row 339 | Fixed: "řádek 339, kmen číslo 537" |
| U05 multiplier interval without a caveat (Pearson dispersion 1,84) | Fixed: one sentence that the interval is probably too narrow, with a pointer to U06 |
| Avoided terms ("meze", bare "odhad" for fitted values, "výchozí skupina") | Fixed: "dolní a horní hranice", "odhadnutá hodnota", "referenční skupina" with "kategoriální prediktor". "odhad ± 1,96 standardní chyby" kept, because the skripta uses the same wording for the band |
| `dpois()` calls with two arguments on one line | Fixed: vertical formatting |
| Model of review 2 recorded without effort and reason | Recorded here: Sonnet, balanced effort, because a complete exercise review reads and solves the script against fixed rules (subagent tiers in `.ai/core/behaviour.md`) |

Checks rerun (R 4.5.1, `--vanilla`, temporary folder): UTF-8 without byte-order mark, LF endings; `parse()` and clean-session `source()`; reference harness along the student route without errors; the changed values rechecked in R (row 339 and stem 537, N06 multipliers and intervals, dispersion 1,51 in N06 and 1,84 in U05, expected frequencies of the worked example); only line 24 (URL) exceeds 80 characters. Not rerun: an independent review of the changed wording.

## Explanations of the model checks and optional N07 (2026-12-08)

Requested by Ondřej Mottl on 2026-12-08: the comparison of observed and expected counts is code-heavy and needs much more explanation, and `performance::check_overdispersion()` should appear as an optional task (and as an extra box in the skripta, in a separate PR). easystats as a course-wide tool is noted for 2027/28 in `_internal/obecne/nove/napady_2027-28.md`.

- Before U04: a plain-language explanation of why the expected number of infected stems is the sum of the stems' probabilities (three stems with 0,1, 0,3 and 0,6 give 1), what each argument of `tapply()` does, a runnable toy example with five invented stems in two classes, and how the same step maps onto the real stems. U04 `Nápověda 2` now points to this example and names `data.frame()` for joining the two columns.
- U05 worked example: four numbered steps explained before the code (expected count per stem; `dpois()` for one stem, with 0,82, 0,16 and 0,02 for an expected count of 0,2; summing over stems; three and more shrubs as the remainder), step comments in the code, `head()` of the expected counts, and a comment on how `sum()` counts `TRUE`. The copy instruction in U05 step 3 names the new first comment; the copied block still contains one `mod_pocet_dbh` and two `data_cetnosti_dbh`.
- New optional N07 "Jak velký je nadměrný rozptyl?": the dispersion ratio by hand as in the skripta, then `performance::check_overdispersion()` for `mod_pocet_konkurence` (1,843) and `mod_pocet_oba` (1,670), and on the logistic model (error for Bernoulli models). The package is checked by the student with `requireNamespace()`; the installation command appears only as a comment, so sourcing the script never installs anything and does not need the package.
- Overview updated to N01–N07.

Time: the core tasks are unchanged; the added reading before U04 and in the U05 example adds time (see review 3 below).

Checks (R 4.5.1, `--vanilla`, temporary folder; `performance` 0.20.0 from a scratch library): `parse()` and clean-session `source()`; reference harness along the student route without errors; the toy example prints 1,0 and 0,4; `head()` prints 0,03 to 0,50; N07 values as stated (hand calculation 1,84326; `check_overdispersion()` 1,843 and 1,670; the Bernoulli error message; √1,84 = 1,36; quasi-Poisson interval 0,65 to 1,004 for the interpretation question); only line 24 (URL) exceeds 80 characters.

## Independent review 3 (2026-12-08)

Reviewer: separate read-only subagent (Sonnet, balanced effort, because a complete exercise review reads and solves the script against fixed rules; subagent tiers in `.ai/core/behaviour.md`), prompt `.ai/agents/exercise-reviewer.md`, complete script, every task solved in its own harness (R 4.5.1, `--vanilla`, `performance` 0.20.0 from a scratch library). Every value in every `Očekávaný výsledek` reproduced, including the toy example, the U05 copy step and N07. No must-change findings.

| Finding | Resolution |
| --- | --- |
| S1. N07 step 4 presupposed "jen málo nad 1", and the expected result did not say what the p-value means | Step 4 now asks what the box "Jak číst disperzní podíl" says, what the p-value says and what the ratio means for the U06 intervals. The expected result keeps the skripta's classification ("mírně nad 1", not 5 or 10, as the skripta says for the mistletoe data), adds that the model still does not describe the counts exactly (U05), and states that the p-value only says the ratio is greater than 1 (the test is one-sided); with 1015 stems the test would flag a ratio of 1,2 (p ≈ 0,00001, checked in R). The reviewer's view that 1,84 is not mild was not adopted, because it would contradict the skripta's rule box |
| S2. N07 step 3 produces an error that could stop a whole-script run | Step 3 tells students to comment out the line after reading the message |
| S3. U04 hints repeated the new explanation above the task | `Nápověda 1` now points to the A/B example and keeps the independence reminder; `Nápověda 2` keeps only `data.frame()`, Cook's distance and `which.max()` |
| m1. `requireNamespace()` only in prose; its messages look like errors; installation pulls in dependencies | Runnable line in a short `Ukázka` with notes on the messages and the three dependencies. Sourcing without the package prints a notice and continues (checked) |
| m2. Name the skripta box in N07 | Done with S1 |
| m3. N07 `Nápověda 1` named the exact functions | Functions moved to `Nápověda 2` |
| m4. Output text verified only for `performance` 0.20.0 | Expected result says the text may differ slightly between versions |
| m5. `vec_pst_ukazka` used an unexplained abbreviation | Renamed `vec_pravdepodobnost_ukazka` |
| m6. "Out of scope" still listed overdispersion; the reading estimate was low | "Out of scope" now lists only the remedies; timing below |
| m7. The section before U04 is long | Kept, as the reviewer recommended |

Timing (reviewer's novice estimate): core route about 100–110 min (95–120), above the approved exception of about 95–100 min; the new explanations add about 4–5 min net. Ondřej Mottl approved extending the exception to about 100–110 min on 2026-12-08 ("I approve the timing"), as recommended by the author: the explanations were requested to reduce confusion in U04 and U05, and the in-class fallback for a slow group stays (skip U06 step 3).

Checks rerun after the fixes (R 4.5.1, `--vanilla`, temporary folder): UTF-8 without byte-order mark, LF endings; `parse()` and clean-session `source()`, also without `performance` installed; reference harness without errors; only line 24 (URL) exceeds 80 characters.

## Wording of the dispersion ratio aligned with the skripta (decided 2026-12-08, applied 2026-12-09)

Ondřej Mottl decided on 2026-12-08 ("As recommended", after the whole-skripta review) to stop calling the dispersion ratio of 1,67 "mírně nad 1". The skripta rule box now reads "Nad 1, ale ne mnohonásobně" with the lesson value and the factor for the standard errors; the expected result of N07 uses the same wording (changed on 2026-12-09). Script checks rerun afterwards (`parse()`, `source()` from a clean R 4.5.1 session, reference harness): exit 0.

## Independent PR review 2 (2026-12-09)

`/pr-review` of PR #5: two read-only subagents (Opus for the purpose review, because the review recomputes every expected value; Sonnet for the instruction review), full reports kept outside the repository. Every expected value reproduced in R 4.6.2 and N07 with `performance` 0.20.0. The author checked every finding against the head commit. Decision by Ondřej Mottl on 2026-12-09 ("As recommended, fix all"). Changes:

- `requireNamespace()` now has `quietly = TRUE`: without the package, R otherwise prints "Failed with error: there is no package called 'performance'", which the comment did not explain. The comment no longer mentions the loading message.
- N07 expected result: the factor √1,84 = 1,36 now refers to the U05 model, and the U06 intervals get their own factor √1,67 = 1,29 (`mod_pocet_oba`).
- `STAGE_LOG.md` row updated (N01–N07, timing of about 100–110 min); the final task map above now lists N07 and the current headings of U01, U02 and U04.
- The metadata names Ondřej Mottl as the responsible author and Claude as the drafting tool; the dates of the wording decision and its application are separated.
- Merge order stated in the PR: the skripta PR https://github.com/CUNI-NATUR-Biostatistics/L11/pull/6 first, because N07 quotes its rule box.
- Kept: the box-drawing folder tree, `±` and `×` in comments (same as L09 and L10; the script needs UTF-8 for Czech anyway).
