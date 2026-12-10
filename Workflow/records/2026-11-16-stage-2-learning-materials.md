# Stages 2-3 - Learning Materials and Human Review

## Metadata

- Week: L11 (GLM: binární a početní odezva)
- Date: 2026-11-16
- Author: Claude (Claude Code), working with Ondřej Mottl
- Reviewer: Ondřej Mottl

## Git checkpoint

- Stage group: Stages 2-3 written materials
- Branch: `lesson/l11-skripta`
- Base branch and commit: `main` at `70778b5` (merge of the planning PR #1, 2026-11-16)
- Stages 0-1 PR merged: [x] (#1, 2026-11-16)
- Branch created from updated default branch: [x] (`main` fast-forwarded to `70778b5` before branching)
- `git status --short` reviewed before editing: [x] (clean)
- Written-materials PR: not created

## Inspiration consulted

- Relevant sources (traced in the Stage 0 and Stage 1 records):
  - [CUNY Biostatistics, linear model extensions](https://jsgosnell.github.io/cuny_biostats_book/content/chapters/Linear_model_extensions.html): one data file used first for a binomial and then for a Poisson model; "the linear model breaks here" as the motivation.
  - [Modern Statistics with R](https://www.modernstatisticswithr.com/regression.html): linear, logistic and count models as one connected family, with interpretation and diagnostics next to fitting.
- Patterns being borrowed:
  - fit the familiar `lm()` to 0/1 data and to counts and let students find the impossible predictions;
  - show the same linear predictor on two scales (a straight line on the link scale, a curve on the response scale);
  - read results through predictions at chosen predictor values with intervals, not through coefficients alone;
  - `exp(b)` as "kolikrát víc" per unit, echoing L10.
- How the patterns are adapted to Czech, beginner, model-first teaching:
  - every model is one `glm()` call read through the familiar `summary()` layout;
  - the new idea is "rozdělení odezvy + link funkce", not new machinery;
  - both models share one structure (response type → distribution → link → predictions → check → conclusion), so the Poisson part repeats the logistic route at a faster pace.
- What is intentionally not reused: likelihood derivations, the exponential-family form, link algebra, deviance and likelihood-ratio tests as the inference route, odds ratios as the main reading, separate tests for categorical data, `DHARMa` and `performance` diagnostics, classification metrics.

## Numerical check of the story map (2026-11-16)

Scratch probes on `data/ochmet_duby.csv` (scripts and output in the session scratchpad, not part of the repository; run with the machine-default R 4.6.2 using base `stats` only, so the unrestored project library did not matter; corrected on 2026-11-16 from an earlier note that said R 4.5.1). Every number quoted in the story map comes from this check. In the skripta, every number will be computed inline.

- **Data:** 1,015 stems, six columns, no missing values. DBH 6–48 cm (median 25; 10 % and 90 % quantiles 17 and 32 cm). Distance to the nearest other infected stem 0.30–18.9 m (median 6.9 m). Only 17 stems are 40 cm or thicker (5 of them infected), and 2 are 45 cm or thicker.
- **Responses:**
  - binary: 96 infected stems (9.5 %); the mean of `napaden` is the share of infected stems;
  - count: 0 (919 stems), 1 (58), 2 (17), 3 (12), 4 (5), 5 (1), 6 (1), 7 (2); mean 0.170, variance 0.437; infected stems carry 1.80 mistletoes on average.
- **Familiar first view:** median DBH is 24 cm for non-infected and 30 cm for infected stems.
- **Prevalence and mean count by DBH class:**

  | DBH class (cm) | Stems | Infected | Share infected | Mean count | Variance of count |
  |---|---|---|---|---|---|
  | 6–14 | 60 | 0 | 0 % | 0.000 | 0.000 |
  | 15–19 | 125 | 1 | 0.8 % | 0.008 | 0.008 |
  | 20–24 | 308 | 9 | 2.9 % | 0.049 | 0.112 |
  | 25–29 | 302 | 32 | 10.6 % | 0.156 | 0.278 |
  | 30–34 | 156 | 32 | 20.5 % | 0.378 | 0.804 |
  | 35–48 | 64 | 22 | 34.4 % | 0.797 | 2.514 |

- **`lm(napaden ~ dbh_cm)`:** intercept −0.236, slope 0.0134 per cm (+1.3 percentage points per cm), R² 0.085. The line crosses zero at 17.6 cm, and 121 stems have fitted values below 0 (range −0.155 to 0.407). The residuals form two parallel bands: −0.41 to 0.16 for non-infected stems and 0.66 to 0.99 for infected stems.
- **Logistic `glm(napaden ~ dbh_cm, family = binomial)`:**
  - intercept −6.824 (SE 0.579), slope 0.168 (SE 0.019), z 8.64, p < 2e−16; profile CI of the slope 0.131–0.207;
  - null deviance 635.4, residual deviance 547.2, AIC 551.2; deviance explained 13.9 %;
  - fitted probabilities 0.003–0.775; p = 0.5 would be reached only at 40.6 cm (17 stems are that thick);
  - odds ratio `exp(b)` 1.18 per cm (CI 1.14–1.23), for the Extra only.

  | DBH (cm) | Linear predictor | Probability | 95% band (link scale, back-transformed) |
  |---|---|---|---|
  | 10 | −5.15 | 0.6 % | 0.3–1.2 % |
  | 20 | −3.47 | 3.0 % | 2.0–4.5 % |
  | 30 | −1.79 | 14.4 % | 11.8–17.4 % |
  | 40 | −0.11 | 47.3 % | 36.0–58.9 % |

  The same 10 cm adds 11 percentage points between 20 and 30 cm but 33 points between 30 and 40 cm.
- **Observed vs expected infected stems by DBH class (binary):** 0 vs 0.5; 1 vs 2.5; 9 vs 13.4; 32 vs 27.2; 32 vs 27.5; 22 vs 24.9. There is no systematic arch, only a slight overprediction at 20–24 cm and underprediction at 25–34 cm.
- **`lm(pocet_ochmetu ~ dbh_cm)`:** intercept −0.519, slope 0.028; fitted range −0.351 to 0.822, and 160 stems are predicted below zero. The spread of counts grows with the mean (variance 0.11 → 2.51 across DBH classes).
- **Poisson `glm(pocet_ochmetu ~ dbh_cm, family = poisson)`:**
  - intercept −5.986, slope 0.151 (SE 0.011), z 13.9; AIC 938.1; deviance explained 20.2 %;
  - `exp(b)` = 1.163 per cm (CI 1.139–1.188), i.e. +16 % per cm; per 10 cm × 4.54 (CI 3.66–5.61);
  - expected counts: 0.052 at 20 cm (band 0.039–0.069), 0.235 at 30 cm (0.20–0.27), 1.06 at 40 cm (0.84–1.35);
  - mean counts by DBH class match the model well (observed vs expected 0.156 vs 0.146 at 25–29 cm, 0.378 vs 0.295 at 30–34 cm, 0.797 vs 0.864 at 35–48 cm).
- **Observed vs expected number of stems with each count (Poisson):** 0: 919 vs 873; 1: 58 vs 119; 2: 17 vs 18; 3 or more: 21 vs 5.6. The model gets the mean trend right but expects too many single mistletoes and too few large clusters, so mistletoe is clumped.
- **Overdispersion:** Pearson dispersion 1.67 (residual deviance/df 0.70, which shows why the deviance ratio is not used with mostly zero counts). Correcting for it (quasi-Poisson) multiplies the SE by about 1.29, and the multiplier interval widens from 1.139–1.188 to 1.132–1.196. The conclusion is unchanged.
- **Cook's distance:**
  - binary model: maximum 0.046, for stem 1398 (48 cm, not infected); the slope is 0.168 with it and 0.174 without it;
  - Poisson model: maximum 0.334, for the same stem; `exp(b)` is 1.163 with it and 1.173 without it;
  - the 4/n line (0.004) flags 108 and 62 stems, which illustrates that with n = 1,015 the line is low.
- **Second predictor:**
  - Prevalence by distance class: 0–1 m 45.6 %; 1–2 m 11.8 %; 2–4 m 12.8 %; 4–8 m 3.3 %; 8–12 m 6.7 %; 12–19 m 9.6 %. The effect is concentrated at very short distances, and the curve is not monotonic beyond 4 m.
  - 32 % of infected stems have another infected stem closer than 1 m, against 4 % of non-infected stems. In a former coppice, many of these pairs are probably stems of one tree; the data have no tree ID.
  - Correlation of DBH with log distance −0.12 (with raw distance −0.05). The competition index correlates −0.78 with DBH, so it is not used.
- **AIC, binary response:**

  | Model | AIC | ΔAIC |
  |---|---|---|
  | `dbh_cm` | 551.2 | 41.8 |
  | `log(distance)` | 583.0 | 73.6 |
  | `dbh_cm + log(distance)` | 509.4 | 0 |
  | `dbh_cm * log(distance)` | 510.1 | 0.7 |
  | null | 637.4 | 128.1 |

  The additive model has DBH slope 0.166 and log-distance slope −0.767. Predicted probabilities:

  | DBH | Distance 1 m | Distance 4 m | Distance 16 m |
  |---|---|---|---|
  | 20 cm | 8.4 % (5.3–13.0) | 3.1 % (2.0–4.7) | 1.1 % (0.6–1.9) |
  | 30 cm | 32.5 % (25.2–40.6) | 14.2 % (11.5–17.4) | 5.4 % (3.6–8.1) |

- **AIC, count response:** `dbh` 938.1 (Δ68.8); `log(distance)` 1024.9 (Δ155.7); additive 878.9 (Δ9.6); interaction 869.3 (Δ0); null 1115.4. The additive Poisson model gives `exp(b)` 1.151 per cm (1.126–1.176) and × 0.666 per doubling of distance (0.602–0.736), with dispersion 1.52. Here AIC prefers the interaction, whereas the binary response does not (decision g; blocks 41a–41b).
- **Count interaction (revision 1, decision g):**
  - `glm(pocet_ochmetu ~ dbh_cm * log(vzdalenost_napadeny_m), family = poisson)`: interaction coefficient 0.0376, z 3.44. Divided by the square root of the dispersion (1.62), z is still 2.7, so the interaction does not rest on overdispersion alone. Without stem 1398 (largest Cook's distance, 0.321) the coefficient is 0.044.
  - Expected count per doubling of distance: × 0.50 (CI 0.41–0.60) at 20 cm, × 0.65 (0.59–0.72) at 30 cm, × 0.84 (0.71–0.99) at 40 cm. `exp()` of the DBH slope is 1.11 per cm at 1 m, 1.17 at 4 m and 1.23 at 16 m.
  - Expected counts from the interaction model:

    | DBH | 1 m | 4 m | 16 m |
    |---|---|---|---|
    | 20 cm | 0.19 | 0.05 | 0.01 |
    | 30 cm | 0.52 | 0.22 | 0.09 |
    | 40 cm | 1.44 | 1.02 | 0.73 |

  - Observed mean counts agree. Stems under 25 cm average 0.23 at 0–2 m, then 0.01–0.02. Stems of 25 cm or more average 0.56, 0.32 and 0.19.
  - Only 17 stems are ≥ 35 cm and closer than 2 m, so the 40 cm row leans on few stems.
- **Band on the response scale (revision 1, decision i):**
  - fit ± 1.96 × `se.fit` from `predict(type = "response", se.fit = TRUE)` stays inside 0–1 (and above 0 for counts) over the whole observed DBH range;
  - it differs from the link-scale band by less than one percentage point up to 40 cm, and most at 48 cm: binomial 0.64–0.91 versus 0.62–0.88; Poisson 2.19–4.95 versus 2.43–5.25.
- **Galápagos callback (L10 data, 30 islands):**
  - `glm(pocet_druhu ~ log(plocha_km2), family = poisson)` gives exponent 0.338 (CI 0.324–0.352), against 0.389 (CI 0.303–0.474) from the L10 power law `lm(log(pocet_druhu) ~ log(plocha_km2))`;
  - per doubling of area: × 1.26 (Poisson) versus × 1.31 (L10);
  - Pearson dispersion 23.3. The Poisson interval is about six times narrower than L10's and too optimistic; with a quasi-Poisson correction it widens to 0.27–0.41.

## Mandatory story map

- Artifact: Learning materials (`Learning_materials/skripta.qmd`)
- Granularity: one row per major section or concept block
- Story-map status: complete
- Heading-strip audit completed: [x]
- Knowledge-state audit completed: [x]
- Human story-map approval: approved
- Approved by: Ondřej Mottl
- Approval date: 2026-11-16
- Approval decision and requested revisions: Ondřej Mottl approved revision 1 of the story map (49 rows in six parts) and the knowledge-state ledger on 2026-11-16, after deciding open choices a–i (see "Decisions on the open choices"). Requested revisions, all applied in revision 1: "link funkce" as the term; the Galápagos block collapsed; captured variability as a collapsed Extra; both responses in Part E; the stems-of-one-tree caveat only in the conclusion; the band from `predict(type = "response", se.fit = TRUE)`. The figure style is approved subject to a visual check after rendering.
- Revision 2 approval: Ondřej Mottl, 2026-12-09, "Go" to the six-item skripta revision plan and the three exercise comments that align the written materials with presentation revision 3 (plan presented in the session the same day; see "Revision 2: alignment with presentation revision 3"). The rows marked "Revision 2" below were updated to match the approved plan; block 25a is new.

Revision 1 (2026-11-16) applies Ondřej Mottl's decisions on open choices a–i (see "Decisions on the open choices"). Part E gained blocks 41a–41b for the count response. Lettered rows keep the other block numbers stable, so the map has 49 rows.

`Internal role` and `Speaker note` are backstage planning text. `Student-facing heading` holds only the exact proposed rendered heading; no student-facing prose has been drafted. Proposed H1 parts are marked **Part**; they group the blocks for self-study and later for the Stage 4 section dividers. Data-derived numbers in headings will be written as inline R (the L12 lesson).

| Order | Internal role | Student-facing heading | Speaker note |
|---|---|---|---|
| 1 | Opening biological question (document title, intro and "Hlavní otázka" box; no separate heading, as in L10) | Které duby napadá ochmet a kolik ho na nich roste? | Subtitle "GLM: binární a početní odezva — podkladové čtenářské materiály k přednášce". A CC-licensed photo of *Loranthus europaeus* on oak (decision e). Short story: a hemiparasitic shrub on oaks in Podyjí whose sticky seeds are spread by birds (mainly the mistle thrush). Prediction prompt: how much likelier is a 40 cm stem to carry mistletoe than a 20 cm stem? Students compare their guess in block 18. |
| 2 | Prediction prompt in the opening (no own heading) — revised in human review, 2026-11-16 | — | No separate previous-lesson section (author decision: no context jump away from the mistletoe). The opening ends with a box-question "Co by na to řekla přímka?": what would a straight line through infection (0/1) against stem diameter predict for the thinnest stems? Paid off in block 13. The L10 link moved to a collapsed note in block 26: candidate model B, `lm(pocet_druhu ~ log(plocha_km2))`, predicts negative species counts for the 5 smallest islands (Onslow, 0.01 km²: about −73), plus a recall of model C and why its route fails for mistletoe zeros, leading into block 27. Replaces the original "Co nám u počtů druhů nedovolil logaritmus?" (log-of-zero framing). |
| 3 | Learning outcomes (H1) | Co se v této lekci naučíte | The five outcomes from the approved `osnova_lekci.md` entry, in student language; logistický model, Poissonův model and link funkce appear only as destinations. |
| 4 | **Part A** divider | Ochmet na dubech v Podyjí | Part heading only. |
| 5 | Source and sampling | Tisíc kmenů na jedné ploše v Podyjí | Matula et al. (2015): plot Nad Šobesem, 2.37 ha; all stems ≥ 7 cm DBH mapped, stems within 12 m of the edge and broken trees excluded; mistletoes counted with binoculars in winter 2011/12; former coppice, so many oaks have several stems. Collapsed box: provenance, CC0 licence, the preparation script and the 96-versus-131 discrepancy with the paper (from `data/README.md`). |
| 6 | Observational unit and inspection habit | Jeden řádek tabulky představuje jeden kmen | Visible `read.csv()`, `str()`, `summary()`, `colSums(is.na())`; variable table; DBH 6–48 cm; distance 0.3–18.9 m. The stem, not the tree, is the unit (planted for block 41). |
| 7 | Two responses from one stem | Je kmen napaden a kolik ochmetů na něm roste? | `table(napaden)`: 919 versus 96; `mean(napaden)` = 0.095, so the mean of a 0/1 variable is the share of ones (used in block 11). `table(pocet_ochmetu)`: 919 zeros, at most 7. One question has two answers: yes/no and how many. |
| 8 | Response types and their spread (outcome 1) | Měření, ano/ne a počet: tři druhy odezvy | Three small panels for one predicted value: a normal curve (continuous response, L10); two bars at 0 and 1 (binary: the model can only give the probability of a one); bars at 0, 1, 2, … (count: whole numbers, never negative, spread growing with the mean). The phrase "rozdělení odezvy" means how observations scatter around the prediction. Name binomické (Bernoulliho) and Poissonovo rozdělení as labels only; they are earned in blocks 15 and 24. |
| 9 | Transfer task | Jaká odezva to je? | Six short study descriptions (seed germinated yes/no; clutch size; leaf length; pollinator visits in 10 minutes; tadpole survived until metamorphosis; body mass). Collapsed answers with the response type and the matching distribution. |
| 10 | **Part B** divider | Je kmen napaden? | Part heading only. |
| 11 | Familiar first view | Jsou napadené kmeny tlustší? | Violin plot with points of DBH by `napaden` (L06-style comparison of two groups; decision d, checked visually after rendering). Medians 24 versus 30 cm. Prompt: are infected stems thicker? Payoff: yes, but the biological question runs the other way, about the chance of infection at a given thickness. |
| 12 | Question turned around: proportion along DBH | Jak se podíl napadených kmenů mění s tloušťkou kmene? | Jittered 0/1 points against DBH with the share infected per DBH class overlaid (0 %, 0.8 %, 2.9 %, 10.6 %, 20.5 %, 34.4 %). Prompt: describe how the share changes. Payoff: it grows faster among thick stems and can never leave 0–1. |
| 13 | Familiar model on 0/1 and its evidence | Co udělá přímka s odezvou 0 a 1? | Visible `lm(napaden ~ dbh_cm)`; the line estimates the probability because the mean of 0/1 is a share (block 7); slope +1.3 percentage points per cm. Evidence: the line crosses zero at 17.6 cm and 121 stems get a negative probability. Residual plot with two parallel bands and a two-humped residual histogram (standing practices applied to show the failure). R² 0.085 mentioned only as "small and hard to interpret here". |
| 14 | Misconception checkpoint and callback | Nepomůže logaritmus jako u ostrovů? | MCQ with explanations: log the response (fails: `log(0)` again, and a 0/1 variable stays two values); replace negative predictions by zero (the line still cannot bend); a quadratic term (bends, but can still leave 0–1); "change what the line predicts, not the data" (correct, leads to block 15). |
| 15 | Concept: same linear part, curve on the response scale; link named | Přímka, která se ohne do křivky mezi 0 a 1 | The model keeps the familiar β₀ + β₁·DBH (named lineární prediktor), which can take any value. A function turns any number into a value between 0 and 1: the logistic S-curve. Figure: the same coefficients drawn as a straight line on the left and as an S-curve on the right. Name the link funkce (decision a; glossary slug `link-funkce`): logit for probabilities; "logit = logaritmus šance" in one sentence pointing to the Extra. Name the binomické (Bernoulliho) rozdělení: each stem is a yes/no draw with its own probability. Revision 2 (2026-12-09): a rule box "Tři části logistického modelu" (lineární prediktor, link funkce logit, binomické rozdělení odezvy) closes the block, as on deck slide 26. |
| 16 | Fitting; GLM named | Logistický model v R | Visible `glm(formula = napaden ~ dbh_cm, family = binomial, data = data_ochmet)`. `glm` = zobecněný lineární model; `family` sets the response distribution, and the link comes with it. Many functions fit GLMs; base `glm()` is the most common (Stage 0 decision D1). `lm()` is the special case with `family = gaussian` (one sentence). |
| 17 | Worked numbers → symbols | Jak z odhadů vznikne pravděpodobnost napadení? | Text-only equation, then a table for 10/20/30/40 cm with linear predictor and probability, then the 30 cm stem by hand: −6.824 + 0.168 × 30 = −1.79 → exp(−1.79)/(1 + exp(−1.79)) = 0.14. Then symbols: logit(p_i) = β₀ + β₁x_i and p_i = exp(·)/(1 + exp(·)). The table comes before the equation (lesson-workflow baseline 4). |
| 18 | Predictions with uncertainty (outcome 3) | Jak pravděpodobné je napadení kmene o průměru 20, 30 a 40 cm? | Visible `predict(type = "response")`; 3.0 %, 14.4 % and 47.3 % with intervals. Key insight: the same 10 cm adds 11 percentage points between 20 and 30 cm but 33 between 30 and 40 cm, so on the probability scale the effect is not one number. Students compare with their guess from block 1. Revision 2 (2026-12-09): before the predictions, visible `predict()` without `type` returns the linear predictor (all three values negative; the middle one is the hand calculation of block 17), so `type = "response"` is stressed, as on deck slide 32; 1.96 is introduced as the critical value close to 2 from L04. |
| 19 | Confidence band recipe | Křivka s pásem spolehlivosti | `predict(interval = "confidence")` does not work for `glm()`. Short recipe (decision i): `predict(type = "response", se.fit = TRUE)`, then fit ± 1.96 × `se.fit`, the same ± construction as in L04, with 1.96 tied to the z in block 21. Figure: S-curve with band, jittered points and binned shares. One sentence of caveat: very close to 0 or 1 such a symmetric band could leave the possible range; here it stays inside across the observed stems. |
| 20 | Extrapolation (standing practice) | Kde křivka končí a kde začínají domněnky? | The fitted curve reaches 0.775 at 48 cm; only 17 stems are ≥ 40 cm, so the upper half of the S-curve, the plateau near 1, is model shape, not data. The band widens at the edge. Predictions are allowed only within 6–48 cm. |
| 21 | Reading the output table | Co ukazuje tabulka koeficientů? | `summary(mod_napaden)`: Estimate, Std. Error, z value, Pr(>\|z\|) read as in L05. One sentence on z instead of t (a normal approximation; the binomial model has no separate residual SD to estimate). The sign and the p-value are readable directly; the size of the slope is not, so we read predictions (block 18). Lines named but not interpreted: the dispersion parameter, null and residual deviance, Fisher scoring iterations; AIC is known from L09. `confint()` gives the slope interval 0.131–0.207. |
| 22 | Extra: odds | Doplňující: šance a poměr šancí | Collapsed box: odds = p/(1 − p) at 20 and 30 cm; `exp(0.168)` = 1.18, so the odds multiply by 1.18 per cm (CI 1.14–1.23). Why this is less intuitive than probabilities; logit = log of the odds. Stage 0 decision D3. |
| 23 | **Part C** divider | Kolik ochmetů roste na kmeni? | Part heading only. |
| 24 | Count distribution and mean–variance link | Na většině kmenů neroste žádný ochmet | Bar plot of the count table (919 zeros). Table of mean and variance by DBH class: both grow together (0.05 and 0.11 → 0.80 and 2.51). Prompt: what happens to the spread as the mean grows? Name Poissonovo rozdělení: counts around an expected count μ, variance equal to μ. Figure: Poisson bars for μ = 0.06, 0.30, 0.71 (the mean counts of the diameter classes that contain 20, 30 and 40 cm; inline in the skripta). `dpois()` introduced directly in an optional box (M1, 2026-12-08). Revision 2 (2026-12-09): μ is named from the class means before the Poisson distribution (class 27–33 cm: 0.30 shrubs per stem, not a whole number; the class mean only estimates μ), as on deck slide 41; the figure panels are labelled with μ. |
| 25 | Familiar model on counts and its failure | Co udělá přímka s počty? | Visible `lm(pocet_ochmetu ~ dbh_cm)`: fitted −0.35 to 0.82, 160 stems below zero; residual plot with a fan (heteroskedasticita, known term). Same pattern as block 13, faster. |
| 25a | Transformations of the count data fail (revision 2, 2026-12-09) | Nepomůže logaritmus nebo odmocnina počtů? | The log of the data is impossible (919 zeros; paragraph moved from block 26). L10 recommended the square root for smaller counts with zeros (its rule box "Kdy používáme logaritmus a kdy odmocninu?"): visible `lm(sqrt(pocet_ochmetu) ~ dbh_cm)`; the line falls below zero for 160 stems up to 18 cm, and the residual histogram is a narrow heap near zero (stems without mistletoe), a gap, then a smaller hump and a long right tail. Pays off L10's "Kdy ne" sentence: counts with many zeros need a different model. Deck slide 45. |
| 26 | Log link as the L10 bridge | Logaritmujeme očekávaný počet, ne data | log(μ) = β₀ + β₁x. Zeros in the data do not matter, because the logarithm is applied to the expected count, which is always positive (answers block 2). Contrast with L10 `log(y) ~ x`, which transformed the data and described a typical (geometric-mean-like) value. Figure: a straight line on the log scale and an exponential curve on the count scale. Revision 2 (2026-12-09): the log-of-data paragraph moved to block 25a; a rule box "Tři části Poissonova modelu" replaces the sentence about "dvě části". |
| 27 | Fitting | Poissonův model v R | Visible `glm(formula = pocet_ochmetu ~ dbh_cm, family = poisson, data = data_ochmet)`; `summary()`: slope 0.151, SE 0.011, z 13.9. Same table layout as block 21. |
| 28 | `exp(b)` as multiplier (outcome 4) | O kolik procent víc ochmetů čekáme na kmeni tlustším o 1 cm? | Numbers first: `exp(0.151)` = 1.163, so +16 % per cm; `exp(confint())` 1.139–1.188; per 10 cm × 4.54 (3.66–5.61). Direct echo of the L10 rule box (`log(y) ~ x`: multiply by exp(slope) per unit), now on the expected count. |
| 29 | Predictions with band | Kolik ochmetů čekáme na kmeni o průměru 20, 30 a 40 cm? | `predict(type = "response")`: 0.05, 0.23 and 1.06 mistletoes per stem, read as about 5, 23 and 106 per 100 stems; band with the same recipe as block 19; figure with jittered counts and class means. Revision 2 (2026-12-09): one paragraph under the band figure: the model gives μ for every diameter along a smooth curve, so it differs slightly from the class means (30 cm: 0.23 against 0.30 in class 27–33 cm), as on deck slide 50. |
| 30 | **Part D** divider | Odpovídá model datům? | Part heading only. |
| 31 | Why the familiar normality checks do not apply (standing practice omitted with reason) | Proč u těchto modelů nekontrolujeme normalitu residuí? | A binomial or Poisson response is not normal by design (blocks 8, 24), so a residual histogram or Q–Q plot has no reference shape here. Instead we ask: do predictions match the observed shares and counts, is the spread as the model expects, and does one stem steer the result? |
| 32 | Observed vs predicted, binary | Sedí očekávané podíly napadených kmenů? | Table and figure by DBH class (six 7 cm classes): observed versus expected infected stems; the largest count difference is 50 against 39.5 in class 27–33 cm. Prompt: is there an arch like in the L09 tree residuals? Payoff: a weak arch (the middle class above the curve, the edges below), so the model captures the main trend but not every detail. Revision 2 (2026-12-09): a second figure plots observed against expected shares with a line of agreement and class sizes (deck slide 54); the answer separates the count view (largest difference in class 27–33 cm) from the share view (the thickest class, 0.33 against 0.59, has only 12 stems, so one stem moves its share by 8 percentage points). |
| 33 | Observed vs expected count frequencies | Kolik kmenů s jedním, dvěma a více ochmety model očekává? | Prompt before the table: predict where the model will miss. Table: 0: 919/873; 1: 58/119; 2: 17/18; ≥ 3: 21/5.4. Means by DBH class match, but single mistletoes are rarer and large clusters commoner than the model expects, so mistletoe is clumped (an infected branch spreads it; birds return to fruiting shrubs). Revision 2 (2026-12-09): a one-stem example first (30 cm, μ = 0.23; visible `predict()` and `dpois()`; probabilities 0.79, 0.19 and 0.02), then the sum over all stems; side-by-side bars of observed and expected stems in two panels replace the chart of differences, which the author found hard to read on the slide (deck slides 55–56). |
| 34 | Overdispersion check | Rozptylují se počty víc, než Poissonův model připouští? | Visible `sum(residuals(mod_pocet, type = "pearson")^2) / df.residual(mod_pocet)` = 1.67; a Poisson model expects about 1. Name nadměrný rozptyl. Consequence: SE and intervals somewhat too narrow (by about 1.3×); the corrected multiplier interval is 1.13–1.20, so the conclusion stands. Remedy named only: negativně binomický model. No hard threshold; "near 1 fine, much larger serious" (see block 35). |
| 35 | Galápagos callback (fulfils the L10 promise) | Jak by Poissonův model popsal počty druhů na Galapágách? | `glm(pocet_druhu ~ log(plocha_km2), family = poisson)` on the L10 data: exponent 0.338 against L10's 0.389, similar per-doubling multiplier (1.26 versus 1.31); dispersion 23, and the interval 0.324–0.352 is far too narrow (about 0.27–0.41 after correction). The Poisson model is the natural model for counts, but its uncertainty is trustworthy only when the spread fits; for the islands the L10 log route was reasonable. The whole block is one collapsed box titled with the heading, not a `##` section (decision b). The L10 promise is also answered in the open in blocks 2 and 26. |
| 36 | Influential observations (standing practice) | Ovlivňuje některý kmen model výrazně? | `cooks.distance()` on both models: maximum 0.046 and 0.334, both for stem 1398 (the thickest stem, 48 cm, without mistletoe). Refit without it: slope 0.168 → 0.174, `exp(b)` 1.163 → 1.173; nothing changes in substance. With n = 1,015 the 4/n line flags many stems; it is a pointer, not a rule. Never delete. |
| 37 | Extra: explained variability | Doplňující: kolik variability model zachytí? | Collapsed Extra box (decision c): R² does not exist for `glm()`; the share of deviance captured, 1 − residual/null deviance, is 13.9 % for infection and 20.2 % for counts, read like R² with the L09 limits. Deviance named as "the GLM counterpart of the residual sum of squares", no formula beyond the share. |
| 38 | **Part E** divider | Záleží i na vzdálenosti od napadeného kmene? | Part heading only. |
| 39 | Second predictor: mechanism, look, correlation | Jak daleko je to k nejbližšímu napadenému kmeni? | Birds drop seeds near fruiting mistletoes. Share infected by distance class: 46 % below 1 m, about 12 % at 1–4 m, 3–10 % beyond, so log distance is used (L10: equal steps for multiples). `cor(dbh_cm, log(vzdalenost_napadeny_m))` = −0.12, a weak correlation (L07 standing practice). The stems-of-one-tree caveat is kept for the conclusion (decision h). |
| 40 | Candidate models and AIC, binary | Který model popisuje napadení nejlépe? | Four candidates for `napaden`: DBH, log distance, additive, interaction, plus the null model; AIC/ΔAIC as in L09 (same response, same rows). The additive model is best; the interaction has ΔAIC 0.7, so the simpler additive model is kept (consider-interaction practice). |
| 41 | Conditional interpretation, binary | Co říká každý prediktor při stejné hodnotě toho druhého? | The DBH slope barely changes (0.168 → 0.166), as expected with weak correlation. Predicted probabilities for 20 and 30 cm at 1, 4 and 16 m (table and two curves): at 30 cm 32 % at 1 m versus 5 % at 16 m. Association, not causation (L02 standing practice). |
| 41a | Same candidates for the count response (decision g) | Vybere počet ochmetů stejný model? | Prompt before the table: will the same model win? The same five candidates for `pocet_ochmetu`: the interaction is best (ΔAIC of the additive model 9.6). One sentence on overdispersion: it makes AIC lean towards more complex models, but the interaction stays clear after accounting for it (z 3.44 → 2.7, with Pearson ratio 1.62). AIC compares models only within one response (L09, L10), never the yes/no model with the count model. Cook's distance of the interaction model in one sentence: the largest value (0.321) belongs to the same thickest stem, and without it the interaction is slightly stronger. |
| 41b | Conditional slopes in the count interaction (L08 numeric × numeric) | Klesá počet ochmetů se vzdáleností u tenkých i tlustých kmenů stejně? | Interaction read as in the L08 tree-volume example, through slopes at chosen values: per doubling of distance the expected count is × 0.50 at 20 cm, × 0.65 at 30 cm, × 0.84 at 40 cm, with intervals. Figure: expected counts against distance for 20, 30 and 40 cm, with observed class means. Plausible reading, labelled as a hypothesis: on thin stems mistletoe appears almost only right next to an infected neighbour, while thick stems with large crowns carry it farther away. Few thick stems lie close to infected ones (17 stems ≥ 35 cm within 2 m), so the 40 cm curve is the least certain. Contrast: whether a stem is infected is described additively, and how many mistletoes grow on it with an interaction, so different questions can need different models. |
| 42 | **Part F** divider | Co víme o ochmetu na dubech? | Part heading only. |
| 43 | Biological conclusion | Na kterých dubech ochmet roste? | Student task "Napište závěr" first, then the model answer: response types and models; infection probability and expected count rise steeply with DBH (numbers with intervals on the response scale); stems near an infected stem are more often infected and, among thin stems, carry clearly more mistletoes. Limitations: one stand; stems of multi-stem trees are not independent; 32 % of infected stems have another infected stem within 1 m, against 4 % of the others, and many of these are probably stems of one tree, so distance partly measures membership of one tree (decision h, stated only here); moderate overdispersion; the 96-versus-131 discrepancy. |
| 44 | Synthesis: choosing a model by the response | Jak vybrat model podle odezvy | Rule box: response type → distribution → `family` → link → how to read the coefficients (lm: units; binomial: predicted probabilities; Poisson: `exp(b)` multipliers) → what to check. When `lm()` or the L10 log route remains reasonable: large counts without zeros and with roughly constant spread (Stage 0 risk). |
| 45 | Bridge to the next lesson | Jsou kmeny jednoho stromu nezávislá pozorování? | Box: the former coppice with multi-stem oaks, the close infected neighbours from the conclusion, and a table without a tree ID. Which observations can count as independent is the topic of the next lesson. No hierarchical content. |
| 46 | Summary | Shrnutí | Five to seven key points. |
| 47 | Glossary | Slovníček pojmů | Interactive table in HTML, online link in PDF (template). |

### Heading strip (audit)

Read alone, the headings run as follows.

- **Opening:** which oaks are infected and how many mistletoes they carry → outcomes.
- **Part A:** mistletoe on oaks in Podyjí → a thousand stems on one plot → one row is one stem → infected and how many → measurement, yes/no and count as three response types → which response is it.
- **Part B:** is the stem infected → are infected stems thicker → how the share changes with thickness → what a line does with 0 and 1 → won't a logarithm help as with islands → a line that bends into a curve between 0 and 1 → the logistic model in R → how a probability comes from the estimates → how likely infection is at 20, 30, 40 cm → the curve with its band → where the curve ends and guesses begin → what the coefficient table shows → Extra on odds.
- **Part C:** how many mistletoes per stem → most stems have none → what a line does with counts → we log the expected count, not the data → the Poisson model in R → how much more per cm → how many at 20, 30, 40 cm.
- **Part D:** does the model fit → why no normality check → do predicted shares fit → how many stems with one, two or more → more spread than Poisson allows → (collapsed box) how the Poisson model would describe the Galápagos → does one stem steer the model → Extra on captured variability.
- **Part E:** does distance matter too → how far is the nearest infected stem → which model describes infection best → what each predictor says at a fixed value of the other → does the mistletoe count pick the same model → does the count fall with distance equally on thin and thick stems.
- **Part F and close:** what we know about mistletoe → which oaks it grows on → how to choose a model by the response → are stems of one tree independent → summary → glossary.

Checks:

- No workflow labels (motivation, bridge, formalisation, checkpoint) and no sequencing words (*nejdřív, potom, teď, dnes, znovu, nakonec, teprve*) appear in the headings.
- Technical terms appear in a heading only after the block that introduces them:
  - "logistický model" (named in block 15) before block 16;
  - "Poissonův model" (Poissonovo rozdělení named in block 24) before block 27;
  - "očekávaný počet" (block 24) before block 26;
  - "normalitu residuí" is known from L10;
  - "pás spolehlivosti" is known from L04;
  - "šance" appears only in the Extra heading, which itself introduces it.
- Answer-revealing headings checked:
  - block 24 states a data fact shown in the same block;
  - block 26 states the explanation it gives;
  - the prompts in blocks 13, 14, 33, 40 and 41a sit under neutral question headings;
  - block 41b asks the question its figure answers.
- Block 5 says "Tisíc kmenů" as a rounded word, so no inline number is needed; if the exact figure is preferred, it becomes inline R.

## Standing practices (from `standing_practices.csv`; the triggers include `glm(`)

| Practice | Where applied or why omitted |
|---|---|
| `check_table_structure`, `state_observation_unit`, `check_missing_values` | Block 6 |
| `plot_distribution_before_summary` | Blocks 7, 11, 24 |
| `plot_relationship_before_model`, `show_groups_in_plot` | Blocks 11–12, 24 (jittered 0/1 points, binned shares and means); block 39 for distance. No grouping variable exists, and block 45 names the hidden grouping by tree. |
| `state_association_not_causation` | Blocks 41 and 43 |
| `check_independence_from_design` | Blocks 6, 39, 43 and 45 (stems of multi-stem trees, spatial contagion) |
| `plot_residuals_vs_fitted`, `plot_residual_histogram` | Applied to both `lm()` fits (blocks 13 and 25) to show the failure. For the GLMs they are replaced by observed-versus-predicted checks (blocks 32–33), with the reason stated (block 31). |
| `plot_residual_qq` | Omitted for all models, with the reason stated in block 31. For the two `lm()` fits, the histogram already shows the impossible shape. |
| `check_influential_observations` | Block 36, both GLMs, with a refit; the count interaction model's Cook's distance (0.321, the same stem) is one sentence in block 41a |
| `report_effect_in_original_units` | Adapted: probabilities in percentage points (block 18), `exp(b)` as a percentage per cm (block 28), counts per 100 stems (block 29) |
| `stay_within_observed_range` | Block 20; predictions only within 6–48 cm and 0.3–18.9 m |
| `report_standard_error`, `report_confidence_interval` | Blocks 18, 21, 28, 29, 41 |
| `show_confidence_band` | Blocks 19 and 29 (link-scale recipe) |
| `report_effect_size_with_p_value` | Blocks 21 and 27 |
| `check_predictor_correlation`, `interpret_coefficient_conditionally`, `consider_interaction` | Block 39; blocks 41 and 41b; blocks 40 and 41a (the interaction is rejected for the binary response and kept for the count) |
| `state_reference_level`, `adjust_pairwise_comparisons` | Not triggered (no categorical predictor) |

`R/check_prior_practices.R L11` runs after the structural draft exists; its result is recorded in Stage 2B.

## Active-learning plan

The learning materials use individual self-study prompts, each followed by a short payoff or a collapsed answer. Partner work and PollsLive belong to the separately approved presentation story map.

| Story-map block | Student task | Self-study implementation | Teaching purpose |
|---|---|---|---|
| 1 | Guess how much likelier a 40 cm stem is to be infected than a 20 cm stem. | Left open; compared in block 18. | Commit to an intuition about probability. |
| 2 | Say what to do with a count that has zeros. | Left open; answered in blocks 14 and 26. | Activate the L10 limitation. |
| 9 | Classify six responses. | Collapsed answers. | Practise outcome 1. |
| 12 | Describe how the share infected changes with DBH. | Payoff below the figure. | Notice the bounded, accelerating pattern before any model. |
| 13 | Find where the line predicts impossible values. | Payoff with 17.6 cm and 121 stems. | Experience the failure of `lm()`. |
| 14 | Choose how to repair the line. | MCQ with an explanation for every option. | Repair "transform the data" and lead to the link idea. |
| 17 | Compute the probability for a 40 cm stem by hand. | Collapsed solution (0.47). | Make the link concrete. |
| 18 | Compare the 20→30 and 30→40 cm changes. | Payoff. | The effect on the probability scale is not constant. |
| 24 | Say what happens to the spread as the mean count grows. | Payoff with the table. | Earn the Poisson idea. |
| 28 | Compute the multiplier for a 10 cm thicker stem. | Collapsed solution (× 4.54). | Practise `exp(b)` (outcome 4). |
| 33 | Predict where the Poisson model will miss. | Table reveal. | See overdispersion before naming it. |
| 40 | Choose a model from the AIC table. | Payoff. | Transfer L09 to GLMs. |
| 41a | Predict whether the count response picks the same model. | Table reveal. | Different questions can need different models. |
| 41b | Read the per-doubling multiplier at 20 and 40 cm. | Payoff with the figure. | Read a numeric × numeric interaction as in L08. |
| 43 | Write a two- or three-sentence conclusion. | Model answer. | Cautious conclusion on the response scale with a limitation (outcome 5). |

## Knowledge-state ledger

Read each row as the state before and after its matching story-map block. A question may point forward, but an answer may use only evidence already shown.

| Concept block | May assume before | Introduced or earned here | Must not assume yet | Evidence or experience |
|---|---|---|---|---|
| 1 — Question | Parasitic plants, bird seed dispersal (biology). | Lesson question; a guess about probability by thickness. | Any model. | Photo, question. |
| 2 — Opening prompt | `lm()` from earlier lessons. | What a straight line would predict for the thinnest stems. | Its answer (block 13); the L10 model B parallel in the block 26 note. | Prediction recorded. |
| 3 — Outcomes | Course workflow. | Destinations named. | Their meaning. | Outcome list. |
| 5-6 — Data | `read.csv()`, `str()`, `summary()`, missing values, jednotka pozorování (L00–L02). | Source, plot, stem as the unit, ranges. | Tree as a grouping level. | Visible inspection code. |
| 7 — Two responses | `table()`, `prop.table()` (L02); mean (L01). | Mean of 0/1 = share; the count has many zeros. | Probability as the modelled quantity. | Two tables and one mean. |
| 8 — Response types | Normal distribution as the residual reference (L10); binary and discrete variables (glossary, L01–L02). | Three response types and how they scatter around a prediction; distribution names as labels. | Link functions; fitting. | Three-panel figure. |
| 9 — Transfer | Block 8. | Classification of new responses. | — | Six scenarios. |
| 11 — First view | Group comparison plots (L01, L06); median. | Infected stems are thicker. | Probability along DBH. | Violin plot. |
| 12 — Shares | Block 7; binning as in a histogram (L01). | Share infected rises with DBH, faster among thick stems, bounded by 0–1. | The S-curve as a model. | Jittered points and binned shares. |
| 13 — `lm()` on 0/1 | `lm()`, slope in units, residual plot, residual histogram (L03, L10). | The line as a probability estimate; impossible predictions; two residual bands. | GLM. | R output and two plots. |
| 14 — Checkpoint | L10 log route; quadratic term (L10). | Transforming the data cannot fix 0/1; change what the line predicts. | The logistic function by name. | MCQ. |
| 15 — Link idea | Block 14; β notation (L06–L10). | lineární prediktor, logistic S-curve, link funkce, logit named; Bernoulli/binomial as yes/no draws with a probability. | Odds as the main reading. | Two-scale figure. |
| 16 — Fitting | `lm()` call syntax, formula, `data =` (L03–L10). | `glm()`, `family = binomial`, GLM named; `lm()` as the gaussian special case. | Output reading. | Visible code. |
| 17 — Worked numbers | Block 15; `exp()` (L10). | Linear predictor → probability by hand; symbolic form. | — | Table, then equation. |
| 18 — Predictions | `predict(newdata)` (L04, L10); CI from estimate, SE and a critical value close to 2 (L04); block 17. | `predict()` without `type` returns the linear predictor (revision 2); `predict(type = "response")`; 1.96 as the critical value; the effect on the probability scale changes along DBH. | The band recipe. | Two R outputs (without and with `type`). |
| 19 — Band | Confidence band and estimate ± SE construction (L04); `se.fit` new. | Band from `predict(type = "response", se.fit = TRUE)`; why it could leave 0–1 near the edges and does not here. | Link-scale band (not taught). | Figure and recipe. |
| 20 — Extrapolation | Extrapolation (L03–L04). | The upper S-curve is model shape, not data. | — | Figure with the observed range. |
| 21 — Output table | `summary(lm)` columns, t and p (L03–L05); AIC (L09). | z instead of t; which lines to read; `confint()` for a GLM slope. | Deviance as a concept. | R output. |
| 22 — Extra odds | Block 21. | Odds and odds ratio (Extra only). | — | Collapsed box. |
| 24 — Counts | Block 8; mean and variance (L01); skewness (L10); probability as the mean of 0/1 (block 7). | Mean and variance rise together; expected count μ estimated by the class mean (revision 2); Poissonovo rozdělení. | Log link; μ from a model. | Bar plot, table, Poisson bars labelled with μ. |
| 25 — `lm()` on counts | Block 13; heteroskedasticita (L03, L10). | Negative predictions; fan. | — | R output, residual plot. |
| 25a — Transformed counts | L10 log route and its rule box on log versus square root; residual histogram (L03, L10); blocks 14 and 25. | Neither log nor square root of the data fixes counts with many zeros: log(0), a line below zero, a heap of zeros in the residuals. | The log link. | R output and residual histogram. |
| 26 — Log link | L10 `log(y) ~ x` and the geometric-mean warning; blocks 15 and 24. | log of the expected count; zeros allowed; contrast with transforming the data. | — | Two-scale figure. |
| 27 — Fitting | Block 16. | `family = poisson`. | — | Visible code and output. |
| 28 — Multiplier | L10 rule box (`exp(slope)` per unit). | `exp(b)` and `exp(confint())` for the Poisson model. | — | Numbers then formula. |
| 29 — Predictions | Blocks 18–19. | Expected counts with a band; per-100-stems reading. | — | Figure and output. |
| 31 — No normality check | Normality of residuals (L03, L10); blocks 8 and 24. | Why the normal checks have no reference shape here; what replaces them. | — | Explanation. |
| 32 — Binary fit check | Arch in residuals (L09–L10 trees); block 12. | Observed versus expected shares; line of agreement; a share in a small class is uncertain (revision 2). | — | Table and two figures. |
| 33 — Count frequencies | Blocks 24 and 29; `dpois()` (block 24 box); summing probabilities (block 32). | One stem's probabilities of 0, 1, 2 shrubs from its μ (revision 2); expected numbers of stems as sums; too few singles and too many clusters: clumping. | The term nadměrný rozptyl. | Visible code, table, side-by-side bars. |
| 34 — Overdispersion | Block 33; residual (L03). | nadměrný rozptyl, Pearson ratio, too-narrow intervals; negative binomial named. | Fitting a negative binomial model. | Visible ratio. |
| 35 — Galápagos (collapsed) | L10 power law and its interval; block 34. | Same data, similar exponent, too-narrow Poisson interval. | — | Two-model comparison. |
| 36 — Cook's distance | Cook's distance, 4/n, never delete (L03, L05, L09). | Works on `glm()` objects; refit comparison. | — | Plot and refit. |
| 37 — Extra variability | R² and its L09 limits; RSS (L09). | Share of deviance captured (Extra only). | Deviance tests. | Collapsed box. |
| 39 — Distance | Log scale (L10); correlation of predictors (L07). | Dispersal mechanism; concentrated effect; weak correlation. | The stems-of-one-tree caveat (block 43); hierarchical modelling. | Binned shares, correlation. |
| 40 — AIC | AIC, ΔAIC, same response and rows (L09); interaction (L08). | AIC for GLMs; additive model chosen for infection. | — | AIC table. |
| 41 — Conditional reading | Conditional coefficients (L07). | Predictions at fixed values of the other predictor. | — | Table and curves. |
| 41a — AIC for counts | Blocks 34 and 40; AIC only within one response (L09–L10). | The count response picks the interaction; overdispersion and AIC in one sentence. | Quasi-AIC and other corrections. | AIC table. |
| 41b — Count interaction | Numeric × numeric interaction read through slopes at chosen values (L08 trees); `exp(b)` (block 28). | Per-doubling multiplier of distance changing with DBH; a biological hypothesis; why two responses can need two models. | — | Figure with three curves and class means. |
| 43 — Conclusion | All blocks. | Conclusion on the response scale with limitations, including the stems-of-one-tree caveat. | Models for dependence. | Evidence card. |
| 44 — Synthesis | Blocks 8, 15–34. | Response → distribution → `family` → link → reading → check; when `lm()` or a log transformation suffices. | — | Rule table. |
| 45 — Bridge | Blocks 6, 39. | An open question about independence. | Its answer. | One question. |

## Glossary coverage plan

Existing slugs to use (checked in `slovnik/pojmy.yaml` on 2026-11-16):

- GLM vocabulary: `glm`, `link-funkce`, `logisticka-regrese`, `poissonova-regrese`, `binarni-promenna`, `diskretni-promenna`, `rozdeleni`, `normalni-rozdeleni`.
- Model output and uncertainty: `odezva`, `prediktor`, `intercept`, `sklon`, `efekt`, `parametry-modelu`, `odhadnuta-hodnota`, `predikce`, `extrapolace`, `standardni-chyba`, `interval-spolehlivosti`, `pas-spolehlivosti`, `p-hodnota`.
- Diagnostics: `residuum`, `graf-residui`, `histogram`, `qq-graf`, `heteroskedasticita`, `cookova-vzdalenost`, `vlivne-pozorovani`, `diagnostika-modelu`.
- Model comparison: `aic`, `delta-aic`, `kandidatni-model`, `nulovy-model`, `aditivni-model`, `interakce-predikatoru`, `korelace`, `korelace-predikatoru`, `konfundovani`.
- Data, scales and summaries: `logaritmicka-skala`, `transformace`, `geometricky-prumer`, `cetnost`, `relativni-cetnost`, `jednotka-pozorovani`, `prumer`, `median`, `rozptyl`, `variabilita`, `linearni-model`.

Candidates to add through the `slovnik` workflow (separate repository and authorization); until then the prose stays plain with a TODO comment. Superseded on 2026-11-17: all of these slugs are now on `slovnik` main (commit `1cc309f`), and the skripta wraps them with no TODO comments left (see the 2026-11-17 review notes below).

- **lineární prediktor**;
- **binomické rozdělení** (with Bernoulliho rozdělení as the single-trial case);
- **Poissonovo rozdělení**;
- **logit**;
- **nadměrný rozptyl** (overdispersion);
- **šance** and **poměr šancí** (Extra only);
- **deviance** (for the Extra in block 37).

The existing `link-funkce` slug is used with the display text "link funkce" (decision a). The approved `osnova_lekci.md` entry says "spojovací funkce"; aligning it, and adding a `terminology.md` rule, are separate `_internal` changes.

## Environment note for drafting

- The L11 project library is not restored on this machine ("None of the packages recorded in the lockfile are currently installed"). Run `renv::restore()` before the first render. The lesson needs no new package (`glm()` is in base `stats`). The `glossary`, `showtext` and `sysfonts` snapshot gap inherited from the template (Stage 1 record) is resolved with `renv::snapshot()`, never by editing `renv.lock` by hand.
- The Galápagos callback (block 35) reads an unchanged copy of `L10/data/druhy_galapagy.csv`, saved as `data/druhy_galapagy.csv` and documented in `data/README.md`, as L12 did with the L05 crabs.

## Decisions on the open choices (Ondřej Mottl, 2026-11-16)

- **a:** "link funkce" with the existing slug `link-funkce`, not "spojovací funkce".
- **b:** the Galápagos block (35) is one collapsed box.
- **c:** captured variability (block 37) is a collapsed Extra.
- **d:** violin plot and hidden `ggplot2` figures accepted, subject to a visual check of the rendered figures.
- **e:** a CC-licensed photo of *Loranthus europaeus* on oak, plus generated illustrations, mostly for the presentation as in earlier lessons.
- **f:** left to the author. Applied: 20, 30 and 40 cm (40 cm makes the extrapolation block concrete); may change at review.
- **g:** both responses in Part E. Applied as blocks 41a–41b (count AIC prefers the interaction; read through per-doubling multipliers at 20, 30 and 40 cm, using the L08 numeric × numeric pattern).
- **h:** the stems-of-one-tree caveat appears only in the conclusion (block 43). Block 39 no longer mentions it, and the bridge (45) refers back to the conclusion.
- **i:** asked whether `predict(type = "response")` suffices. Applied: the band is fit ± 1.96 × `se.fit` from `predict(type = "response", se.fit = TRUE)`, with no back-transformation. On these data it stays inside the possible range and is within one percentage point of the link-scale band up to 40 cm (numerical check). One caveat sentence covers predictions very close to 0 or 1. This revises the Stage 0 plan of a link-scale band.

## Open choices for the human reviewer (as presented)

1. **(a) Term for the link function.** The approved `osnova` entry says "spojovací funkce"; `slovnik` has the slug `link-funkce` and `terminology.md` has no rule. Recommended: "spojovací funkce" in prose, with "(link)" at first use. Record the rule in `terminology.md` and rename the glossary entry in a separate `slovnik` change; until then, wrap the slug `link-funkce` with the display text "spojovací funkce". Alternative: "link funkce" throughout.
2. **(b) Galápagos callback (block 35).** Recommended: a short `##` section in the main text, because it fulfils the L10 promise and shows why the dispersion check matters. The corrected interval goes in a collapsed box. Alternative: the whole block collapsed.
3. **(c) Captured variability (block 37).** Stage 0 kept deviance out of the core. Recommended: a collapsed Extra with the share of deviance captured (13.9 % and 20.2 %), because the L12 review added R² for mixed models and students will ask for it. Alternative: drop the block and name deviance only in block 21.
4. **(d) Figure style.** Recommended: follow the L12 review. The first view (block 11) is a violin plot with points rather than a box plot, and figures are built with hidden `ggplot2` with the code in collapsed boxes. Models, predictions and checks stay visible in base R. The binned shares (block 12) appear as large points per DBH class over jittered 0/1 points.
5. **(e) Images.** Recommended: a licensed photo of *Loranthus europaeus* on oak (Wikimedia Commons, searched in Stage 2A and recorded with its licence), plus generated illustrations only where no photo exists (prompt file `Learning_materials/images/GENERATED_IMAGES.md`, as in L12). Alternative: generated illustrations only.
6. **(f) Prediction points.** Recommended: 20, 30 and 40 cm. Then 40 cm sits near the edge (17 stems ≥ 40 cm) and makes the extrapolation block concrete. Alternative: 15, 25 and 35 cm, all well inside the data.
7. **(g) Count response in Part E.** For counts, AIC prefers the interaction (ΔAIC 9.6), but overdispersion makes AIC favour more complex models. Recommended: Part E works with the binary response only, and a collapsed note gives the count result with this caveat. Alternative: both responses in the core, which needs an extra block on interactions in a GLM.
8. **(h) Distance caveat.** Recommended: state in block 39 that 32 % of infected stems have another infected stem within 1 m, probably often on the same tree, and reuse it in the conclusion and the bridge to L12. Alternative: mention it only in the conclusion.
9. **(i) Back-transformation in the band recipe.** Recommended: write `exp(x) / (1 + exp(x))` explicitly, because it matches the formula in block 17. Alternative: `plogis()`, which is shorter but is one more new function.

## Stage 2A - Structural draft

- Story map completed and explicitly human-approved before full prose: [x] (Ondřej Mottl, 2026-11-16)
- Section order complete: [x]
- First visual/table included: [x]
- First interpretation prompt included: [x]
- Misconception checkpoint included: [x] (block 14, "Nepomůže logaritmus jako u ostrovů?")
- Bridge to next concept included: [x] (block 45)

### Structural draft notes

- **Opening biological question:** the document title and a "Hlavní otázka" box ("Které duby ochmet napadá a na kterých ho roste nejvíc? Záleží na tom, jak tlustý je kmen, a na tom, jak daleko je nejbližší napadený kmen?"). There is no separate heading, following L10 and L12. The prediction prompt (40 cm against 20 cm) is answered in block 18.
- **First data moment:** the visible inspection (`read.csv()`, `str()`, `summary()`, `colSums(is.na())`) and the two `table()` calls in blocks 6–7.
- **Where the model-based framing first appears:** block 8 (response types and their distribution around one predicted value), then `lm(napaden ~ dbh_cm)` in block 13.
- **Photo:** `Learning_materials/images/ochmet_dub_zima.jpg`.
  - Source: Wikimedia Commons, "Loranthus europaeus + Quercus petraea (s. lat.) sl5.jpg". Author Stefan.lefnaer, CC BY-SA 4.0, taken 22. 1. 2022 near Bergau, Lower Austria.
  - Downloaded as the 1280 px rendition, 382 kB. Author, licence and link are in the figure caption.
  - No generated illustrations in the skripta (decision e: they are mainly for the presentation).

### Deviations from the approved story map

- **Block 32 heading:** "Sedí předpovězené podíly napadených kmenů?" became "Sedí očekávané podíly napadených kmenů?" after the independent review, because `terminology.md` lists "předpověď" as a term to avoid. The author may restore the approved wording.
- **Block 17 worked table:** shows two stems (20 and 30 cm) instead of all three. The 40 cm stem is the student task, and the intercept and slope moved from the table into its caption.
- **Block 24 Poisson bars:** use the observed mean counts of three diameter classes (20–24, 30–34 and 35–48 cm) rather than the model predictions at 20, 30 and 40 cm. The model is fitted only later (block 27), so this avoids a forward dependency.
- **Block 22 Extra:** says "logit = logaritmus šance". The term "šance" is introduced only there; the main text uses "pravděpodobnost" throughout.
- **Additions from the independent review:**
  - the full equation progression for the Pearson dispersion ratio (block 34): text equation, one stem's numbers, the collapsed ratio, and the symbol $\hat\phi$;
  - a display equation for the multiplier per doubling of distance (block 41b);
  - a by-hand Poisson prediction for the 30 cm stem (block 29);
  - one sentence on why 1.96 (block 18);
  - one sentence on why no dispersion check for 0/1 data (block 34);
  - the L08 composed-slope formula next to the centring trick (block 41b).
- **Block 41a:** reports the interaction coefficient with and without the most influential stem (0.0376 → 0.0442), computed, instead of an unsupported "even stronger".
- **Data file:** `data/druhy_galapagy.csv` (an unchanged copy from L10) is added to `website-release.yml`, because the visible Galápagos code in block 35 reads it. The data-README extra is relabelled "Původ dat".

## Stage 2B - Development pass

- Major concept blocks have visual anchors: [x]
- Interpretation prompts expanded: [x]
- Explanatory payoff text improved: [x]
- Transitions revised for self-study readability: [x]
- Glossary markup checked where relevant: [x] (independent glossary-coverage review, 88 first-occurrence wrappers added)

### Development pass notes

- **Which concept block improved most:** block 33, the table of observed and expected numbers of stems with 0, 1, 2 and 3+ mistletoes. It makes overdispersion visible as clumping before the ratio is named.
- **Which visual or comparison became the main anchor:** the two-scale figures (blocks 15 and 26) and the jittered 0/1 plot with binned shares (blocks 12, 13 and 19).
- **Where the lesson still feels thin:**
  - Part F has no figure.
  - The binary fit check (block 32) is a coarse table comparison without intervals.
  - The interaction curve for 40 cm stems rests on few stems close to infected ones (stated in the text).
- **Implementation notes:**
  - Hidden computations use a separate hidden copy of the data (`data_ochmet_skryte`), loaded at the start of Part A.
  - Diameter classes are built in Part B, beside their first use.
  - Every displayed number is inline R. Helpers: `R/Functions/format_cz.R` and `format_cz_math.R` (copied from L12), plus the new `format_cz_text.R`, `format_procenta.R` and `get_distance_slope.R`, one function per file (`quarto.md`).
  - `vec_dbh_predikce` (20, 30, 40 cm) is the one global teaching input. It is used in the opening, Parts B, C, E and F.
- **Standing practices:** `R/check_prior_practices.R L11` (run on 2026-11-16) reports all 22 triggered practices as applied in the skripta.
  - The one `missing` row is `stay_within_observed_range` in the unwritten template `Presentation/presentation.qmd`. That is a false positive for this stage.
  - `plot_residual_qq` counts as applied only through the text that states the omission. The Q–Q plot is omitted for the GLMs with the reason given in block 31, which is the recorded omission.
- **Copy audits:**
  - Heading strip: all 43 headings match the approved map, apart from the block 32 change above.
  - Sequencing words: none in headings. Two in prose were removed ("nejdřív přímku" and "teprve převede").
  - No lesson codes in student text.
  - Numeral audit: the remaining literals are teaching inputs named once (the diameters and distances for predictions, the class boundaries, the thresholds of 35 cm and 2 m, the near-neighbour threshold of 1 m, the schematic values in block 8), plus citation years and ordinary counting language.

### Independent reviews (2026-11-16)

- **Lesson-vision review** (`.ai/agents/vision-corrector.md`). Read-only subagent, model Sonnet: a capable general model is needed for a complete-lesson pedagogical review, but not the premium one.
  - **Verdict:** close to review-ready after one revision pass, with no HIGH findings.
  - **Resolved:**
    - "šance" used as a synonym of probability in block 11;
    - ordinal part references ("v páté části", "na konci druhé části") replaced by named references;
    - a false backward reference ("lekce o diagnostice modelu");
    - the equation stages for the dispersion ratio;
    - the clumping mechanism, now hedged as a possible explanation;
    - a comment that variance exceeds the mean in the thickest class;
    - softened fit-check wording;
    - the clipped y-axis label of figure 14;
    - the worked table and rule-box table layout;
    - object locality (data loading moved to Part A, the class summaries to Part B, the distance inputs to Part E, the diameter grid redefined in Part C);
    - inline helper functions moved to `R/Functions/`;
    - "přímo úměrně" corrected to "lineárně";
    - literal teaching inputs tied to named objects, including the `!expr` caption and alt text in block 8;
    - an inaccurate alt text ("minus pěti" → "minus šesti");
    - the 1.96 explanation;
    - the band-width explanation;
    - AIC paragraph order, with the Cook refit value computed;
    - the uncomputed "většinou napadených" (now 81 %, computed);
    - terminology: "předpověď/předpovídá" replaced by "odhad/odhaduje", fitted values called "odhadnuté", "nevyváženou mincí";
    - named arguments in visible calls (`fitted(object = …)`, `resid(object = …)`, `nrow(x = …)`, `which.max(x = …)`);
    - the worked Poisson prediction;
    - the L08 link;
    - causal wording in block 41;
    - the dispersion note for 0/1 data.
  - **Not adopted:** making the "Extra:" and "Doplňující:" box labels uniform. The distinction is deliberate (Extra = beyond the lesson scope, Doplňující = supporting technical detail), as in L12, and both Extra titles are approved story-map headings.
- **Glossary-coverage review** (`.ai/agents/glossary-coverage-reviewer.md`). Read-only subagent, model Haiku: an economical model for a bounded mechanical check.
  - Found no wrapper with a missing slug and none in a heading or code chunk.
  - Listed missed first occurrences per `##` section. 88 wrappers were added, including `t-rozdeleni`, `nulova-hypoteza`, `smerodatna-odchylka`, `stupne-volnosti`, `pricinnost` and `kvadraticky-clen`.
  - **Rejected as incorrect:**
    - "jednotkou pozorování je kmen" is a correct Czech predicate instrumental (L12 uses the same);
    - "tvoří vějíř (heteroskedasticitu)" is accusative on both sides.
  - New terms remain plain text with TODO comments: lineární prediktor, binomické and Poissonovo rozdělení, logit, nadměrný rozptyl, šance, poměr šancí, deviance. (Superseded on 2026-11-17: the slugs were added to `slovnik` in commit `1cc309f`, and the terms are now wrapped.)

### Render

- `R/render_skripta.R`, run with R 4.5.1 (`QUARTO_R` set). The machine default is now R 4.6.2, and under 4.6 `renv::restore()` fails to compile `rlang`.
  - HTML about 5.6 MB; PDF 55 pages.
  - No R errors. One harmless warning: `jsonlite` was built under R 4.5.3.
- Every PDF page was inspected as 60 dpi contact sheets after the first render and again after the revision. Rendered values were checked against the probe numbers, and no `NA`, `NaN` or `Inf` appears in the text.
- **Unresolved (outside this lesson's source):** a callout header can be stranded at the foot of a PDF page (for example "Odpověď na hlavní otázku"). The Typst callout style belongs to `_brand`, as recorded in L12.
- **Theme sync:** the render's theme sync updated the presentation-only files `R/Functions/render_presentation_outputs.R`, `theme/brand_manifest.json` and `theme/presentation_components.scss` to the current `_brand`. It also changed line endings in about 20 other template files. This is the designed behaviour of `R/render_skripta.R`; L12 carried the same sync.
- **Environment:** `renv::snapshot()` added `glossary`, `showtext`, `sysfonts` and `patchwork` with their dependencies, updated `xfun`, and removed the now unused `palmerpenguins` from the lockfile.

## Quality check notes

- **What improved most:** the model-check part (D), which now teaches overdispersion from a visible table and a fully staged statistic.
- **What remains weak:** the binary fit check has no uncertainty, and the interaction interpretation (block 41b) is a hypothesis that the data cannot test.
- **What needs reviewer focus:**
  - the pace of Parts B–C for a 90-minute lecture's preparation (the PDF has 55 pages);
  - whether the count-model interaction (decision g) is worth its length;
  - the figure style (decision d) in the rendered HTML and PDF.

## Stage 3 - Human review gate

- Finished headings and transitions compared with the story map: [x]
- Heading-strip, visible-copy, and first-use audits completed: [x]
- Lesson-vision review completed: [x]
- Glossary-coverage review completed: [x]
- Human review completed: [x] (Ondřej Mottl, 2026-12-02)
- Credible findings resolved: [x] (independent reviews)
- HTML/PDF rendered and checked: [x]
- Reviewer decision: approved by Ondřej Mottl on 2026-12-02, with no further revisions requested. Still open: the biology claims (tree felling, thrush dispersal, branch decline) have not been checked against Matula et al. (2015), and the minor items listed under the 2026-11-17 third review were not requested.

### Human review changes

- **2026-11-16, retrieval callback (block 2):** Ondřej Mottl rejected the log-of-zero framing as a weak catch and chose the "straight-line paradox" option. The section is now "Může na ostrově růst záporný počet druhů?". It shows L10 candidate model B predicting negative species counts for the smallest islands, with a locate-and-interpret question, a collapsed answer, a recall of model C and the L10 promise, and a bridge to mistletoe counts and probabilities. Block 13 ("Co udělá přímka s odezvou 0 a 1?") is kept as the mistletoe payoff, with one sentence linking it back to model B; it was not shortened, because the callback uses island data and does not pre-empt the 0/1 figure. All values are inline R. Re-rendered HTML and PDF (56 pages) and checked pages 3–4 visually.
- **2026-11-16, retrieval callback revised again:** the author found the jump to the islands at the start of the lesson too abrupt and asked to stay with the mistletoe data and return to the previous lesson later as a note. The previous-lesson H1 is removed. The opening now ends with the prediction prompt "Co by na to řekla přímka?" (paid off in block 13). The model B figure and text moved into a collapsed `box-extra` note, "Doplňující: záporný počet druhů na ostrovech z minulé lekce", in block 26 ("Co udělá přímka s počty?"), where the line also predicts negative mistletoe counts; the note ends with why model C's route fails for zeros, leading into block 27. The Part B link sentence to model B was removed, because model B now appears later. The hidden island chunk moved with the note (its objects are reused in block 35). **Deviation:** `lesson-workflow.md` item 26 expects a previous-lesson retrieval between the hook and the outcomes "when applicable"; the author decided against it for the skripta. The presentation rule ("Co si pamatujete z minulé lekce?" with PollsLive before "Výsledky učení") is separate and still applies in Stage 4. Re-rendered HTML and PDF (56 pages) without errors; pages 3 and 29 checked visually.
- **2026-11-17, second independent review round (requested by the author):** two separate read-only Sonnet reviewers (a capable general model, as `behaviour.md` recommends for a complete-lesson review) ran on the complete skripta. One used `vision-corrector.md` for story flow and Czech language. The other used `changes-reviewer.md` for compliance with `.ai/` instructions, including box labelling. Resolved:
  - **Box labels:** no `.ai/` rule defines "Extra:", and `_L-template` uses only "Doplňující:". All optional boxes are now "Doplňující: …", including the unprefixed Galápagos box. The two text references to a "rozšiřující box" now name the box. This supersedes the earlier "Extra = beyond scope" convention recorded under Independent reviews.
  - **Terminology:** "předpovídat/předpověděla" became "odhadovat/odhadla". "měřítko" became "osa" or "ukazatel". "mez/meze" became "hranice". "rozložení" was reworded. "model čeká" became "model očekává", in the heading of block 33 as well. "nesouměrné" became "pravostranně šikmé".
  - **Story flow:** the opening box no longer states the Part B result as fact, and its payoff in block 13 is signposted. The heading of block 14 is now "Nepomůže logaritmus jako v minulé lekci?", with the Galápagos data named. One-sentence bridges open Parts C and E. The interaction paragraph in Part E is split in two. The summary gains a biological bullet and an independence caveat. "Odpověď na hlavní otázku" became "Příklad odpovědi", as in L10.
  - **Language:** ambiguous referents ("porovnáte ho"), "průměr" used for both mean and diameter, the overstated clumping claim, "ochmetu" vs "ochmetů", and several clumsy sentences were fixed.
  - **Data wording:** "alespoň 7 cm" became "přibližně od 7 cm". The pinned Zenodo source (SHA-256 verified) records DBH in whole centimetres and contains two 6 cm stems, so the preparation script is correct.
  - **Numbers:** literal values were removed from six alt texts. The caption of the distance-class figure builds its class boundaries from `vec_hranice_trid_vzdalenost`.
  - **Formatting:** "link funkce" is bold at its introduction, and the bold on "podmíněně" was removed.
  - **Visible code:** six one-line function-call assignments are split, and `set.seed()` is added to the shown violin-plot code.
  - **Czech quotes:** nine closing quotes now use “ instead of an ASCII `"`.
- Not changed, with reasons:
  - `stats::` and `utils::` in hidden chunks, and about 130 one-line assignments in hidden chunks: the same pattern is in L10 and L12, so this is a cross-lesson decision rather than an L11 fix.
  - The "podíl pro nadměrný rozptyl" label: the author decides (alternative: "disperzní podíl").
  - Repeated "Co vidíte?" titles, box class of the class-share code box, and missing `message`/`warning` options in hidden chunks: optional.
- **Known rendering issue (outside L11):** in the Typst PDF, a closing “ after an opening „ renders as „. Pandoc passes „ to Typst as a literal character and “ as an ASCII `"`, so Typst's smart quotes treat that `"` as an opening quote. This was confirmed with a minimal test document. The HTML is correct. The fix belongs in `_brand` (a Typst-only Lua filter), not in lesson text.
- Re-rendered HTML and PDF (56 pages) after the fixes: no R errors, only the known `jsonlite` build warning.
- **2026-11-17, author decisions on the open review points (Ondřej Mottl):**
  - **D1:** the ratio is now named **disperzní podíl**. It is introduced in bold where the ratio is defined, and used in both equations, the `box-rule` title and the Galápagos comparison.
  - **D2:** the hidden-code style is fixed in this lesson. All 89 `stats::`/`utils::` prefixes on preloaded packages are removed. 125 single-line function-call assignments are split after `<-`; no multi-line calls or function definitions were affected. L10 and L12 are unchanged.
  - **D3:** prose quotes are plain ASCII pairs (`"…"`). Pandoc renders them as “…” in HTML, and Typst localises them to correctly paired „…“ in the PDF. This replaces the „…“ characters that broke in Typst. The `_brand` filter is no longer needed for this lesson.
  - Re-rendered HTML and PDF (56 pages): no R errors, only the `jsonlite` build warning.
- **2026-11-17, visualisations (requested and approved by Ondřej Mottl):** the author found the text heavy. A read-only survey of figure devices in L05–L10 and L12 (Haiku) and a brainstorm following `inspiration-bringer.md` and the inspiration hub (Sonnet) produced a shortlist. The brainstorm made no web lookups. The author approved ideas 1–5; ideas 6 (interaction curves by distance class, L08 style) and 7 (ΔAIC dot plot) are not built. Added:
  - **`nakreslit-rucni-vypocet` (block 17):** the two calculation steps for the 20 and 30 cm stems as dashed paths on the line and on the curve. It replaces the two-stem table and acts as the "numbers" stage before the equations.
  - **`nakreslit-schody-napadeni` (end of block 18):** equal 10 cm steps on the linear-predictor scale and on the probability scale, showing +11 and +33 percentage points. The coefficient-table section refers back to it.
  - **`nakreslit-rozdeleni-napadeni` (block 15) and `nakreslit-rozdeleni-poctu` (end of block 27):** the response distribution drawn as horizontal bars at 20, 30 and 40 cm beside the logistic curve and the count curve, labelled with probabilities. Block 32 ("Proč nekontrolujeme normalitu residuí?") refers back to both.
  - **`nakreslit-porovnani-poctu` (block 33):** observed minus expected number of stems with 0, 1, 2 and at least 3 shrubs.
  - **`nakreslit-rozptyl-a-prumer` (start of block 34):** class variance against class mean, with the line where the variance equals the mean, before the Pearson residual and the disperzní podíl.
  - **New helper files:** `R/Functions/plot_model_path.R` and `plot_model_steps.R` (one function per file, sourced in setup). The bar-length scale `delka_pruhu_cm` is a global teaching input.
- **Independent review of the additions:** a read-only Sonnet reviewer with `vision-corrector.md` (figure scope) reviewed the new figures and the prose around them. Resolved:
  - two overstatements ("téměř nezmění"; "přesně jak Poissonovo rozdělení předpokládá");
  - a circular class filter, now a diameter teaching input with a `stopifnot()` check;
  - colour-only and unnamed figure references;
  - numbers in alt texts;
  - helpers defined inside chunks;
  - distribution bars without a readable scale: now purple (model), drawn under the data, with percentages;
  - an unreadable left panel in the count comparison (removed);
  - a missing lead-in;
  - the repeated Poisson-distribution introduction (now acknowledged).
  
  Not changed: "p. b." in the staircase labels (defined in the caption), ASCII axis minus signs in the other figures (lesson-wide), and `label.size` (deprecated in ggplot2 4.0 but renders).
- Re-rendered HTML and PDF (60 pages): no R errors, only the `jsonlite` build warning. All six new figures were checked visually in the PDF; the HTML was not inspected visually.
- **2026-11-17, third independent review of the complete skripta (requested by the author):** two read-only reviewers ran on the whole file.
  - **Lesson vision:** `vision-corrector.md` on Sonnet, the capable general tier for a complete-lesson review. It read the full source and this record. It could not open the PDF (no rasteriser), so its figure remarks come from the code only.
  - **Glossary coverage:** `glossary-coverage-reviewer.md` on Haiku, for a bounded mechanical check.

  No blocking findings. The author approved the recommended fixes on 2026-11-18. Resolved:
  - **Diameter colours (the two distance figures in Part E):** the two distance figures had colour roles that conflicted (blue for not infected, orange for highlight, purple for model). They now share `barvy_dbh`, tints of the model colour that get darker for thicker stems.
  - **"Měření, ano/ne a počet":** it no longer claims that every earlier response was a continuous measurement. It now says the earlier responses were treated as continuous, including last lesson's species count.
  - **Dispersion parameter ("Co ukazuje tabulka koeficientů?"):**
    - The dispersion-parameter line is now described as the assumed variance rule, not as a measure of fit, with a pointer to the model-fit part.
    - The overdispersion section ties the disperzní podíl back to the "taken to be 1" line in `summary()`.
  - **Terminology:** "meze" became "hranice" (lines around the confidence band); "predikovaných" became "odhadnutých" in "Sedí očekávané podíly napadených kmenů?".
  - **Plot input in setup:** `delka_pruhu_cm` moved from setup into `nakreslit-rozdeleni-napadeni`. The count figure reuses it.
  - **Glossary:**
    - The slugs added this week (lineární prediktor, binomické and Poissonovo rozdělení, logit, nadměrný rozptyl, šance, deviance) are now wrapped at the first prose use in each `##` section.
    - Also wrapped: link funkce (outcomes); relativní četnost ("podíl", twice); šikmost; spojitá proměnná; rozdělení; odhadnutá hodnota; normální rozdělení and t-rozdělení (prediction section); lineární model and rozptyl ("Proč u těchto modelů nekontrolujeme normalitu residuí?"); korelace prediktorů; p-hodnota and AIC (closing comparison).
    - A script check found no duplicate wraps within a section and no wraps in headings.

  Not changed:
  - **Glossary scope:**
    - Recurring model names ("logistický model", "Poissonův model") stay plain beyond their existing wraps.
    - The Shrnutí bullets stay plain.
  - **Minor items not requested:**
    - "čeká" and "očekává" are mixed.
    - Some sequencing words remain in the prose.
    - "viz graf v předchozí části" (count-frequency section) is ambiguous.
    - The phrase "z 15 procent" reads awkwardly.
    - The longest MCQ option gives away the answer.
    - The caption of the bar figures could say that only the bar length matters.
    - Two long sections could be split (this would change the story map).
    - Visible literals duplicate teaching inputs.
    - A literal line break sits inside a hidden string.
  - **Biology claims (lines about tree felling, thrush dispersal and branch decline):** these still need a check against Matula et al. (2015).
- Re-rendered HTML and PDF on 2026-11-18 (60 pages): no R errors, only the `jsonlite` build warning. Both distance figures were checked visually in the PDF; the HTML was not inspected visually.
- **2026-11-18, author review comments (Ondřej Mottl), applied:**
  - **"Měření, ano/ne a počet":**
    - Length and mass are no longer the examples of a normally distributed response: as positive, right-skewed measurements they are closer to a gamma distribution. The examples are now temperature and pH (figure title, caption and bullet). The bullet adds that length and mass are positive and skewed, that other distributions such as the gamma describe them better, and that the linear model often still works when the residuals look normal.
    - Quiz items 3 and 6 changed to lizard body temperature and pond-water pH.
    - Added a callback to the variable types (numerical continuous and discrete, categorical nominal and ordinal). They are taught in L01 ("Typy proměnných: zobecnění na konci"), not in L02, so the text refers to "lekce o popisu jedné proměnné". The binary response is described as a two-level categorical variable and the count as a numerical discrete variable. The quiz solution repeats the L01 rule that the type of a variable does not depend on how its values look.
  - **Diameter classes:**
    - Unequal classes (6–14, 15–19, …, 35–48 cm) were replaced by equal 7 cm classes from the thinnest to the thickest stem (6–12, 13–19, …, 41–48 cm), set by `sirka_tridy_dbh` with a guard against the visible `seq(from = 6, to = 48, by = 7)` code.
    - The class figure now shows the classes as alternately shaded bands with stem counts, and adds a mean ± SD bar per class. A new paragraph notes that every SD bar of a class with infected stems reaches below zero, linking back to the three-response schematic.
    - Consequences of the equal classes:
      - The thickest class has only 12 stems, and its share of infected stems (33 %) flattens.
      - The straight-line text now names the classes it overestimates and underestimates.
      - The logistic fit check now reports a weak arc: class 27–33 cm has 50 observed against 39.5 expected, and the model slightly overestimates every other class.
      - The count table text names the class with the highest mean.
      - Four alt texts were updated.
      - Every new direction claim is guarded with `stopifnot()`.
    - The Poisson example panels now use classes 3–5.
  - **"Nepomůže logaritmus":** the solution is now a bulleted list matching the question.
  - **Link function:** it is now introduced as the translation step. The estimated coefficients describe the line on the linear-predictor scale, and results have to be converted back to probabilities.
  - **Box colour in the PDF:** `box-extra` (Doplňující) used the purple "note" callout, the same as `box-rule`, while `box-data` Doplňující boxes were grey. The canonical `_brand/lua/semantic-boxes.lua` now maps `box-extra` to the grey "tip" callout for Typst output only, and the render synced it into L11. HTML is unchanged. Other lessons pick this up at their next render.
- **2026-12-02, independent review of PR #2 (requested by the author):** two read-only reviewers ran on Opus because the PR changes about 9,200 lines. One checked whether the PR does what its description and this record say; the other checked compliance with the user-level and `.ai/` rules. Both read the pushed head `b0a691b`. The purpose reviewer knitted the skripta from that commit (every `stopifnot()` passed) and matched all 177 printed decimals against the committed HTML and PDF. No statistical errors were found. Ondřej Mottl approved fixing every finding as recommended. Resolved:
  - **Alt text of the variance-against-mean figure:** it said the thickest class lies highest. With equal 7 cm classes the 34–40 cm class has the largest variance (2.33; the 41–48 cm class has 1.52), so the alt text now names the second-thickest class.
  - **Closing table "Model podle typu odezvy":** the normal-response examples are now temperature and pH, matching the 2026-11-18 decision.
  - **Biology statements, checked against Matula et al. (2015):**
    - The paper attributes the multiple stems to the coppice origin of the stand and says the stand "has not been actively coppiced since the end of 19th century", with some singling of coppice stools in the 1980s–90s. The text now gives the coppice origin as the reason and says the stand has not been managed as coppice since the end of the 19th century; it no longer says that no cutting takes place.
    - The paper describes damage only for whole trees ("severe mistletoe infection may lead to serious damage of infected trees or even tree death"). The unsupported sentence about branch decline was replaced by that statement.
    - Seed dispersal by the mistle thrush is supported and unchanged.
  - **Distance-versus-diameter sentence (Part F):** it no longer claims that distance is "about as strongly" related to infection as stem diameter. That comparison depended on the contrasts chosen, and the single-predictor AIC favours diameter. It now says that proximity is clearly related to infection even for stems of the same diameter.
  - **Hidden chunks:** the 46 hidden chunks that lacked them now have `message: false` and `warning: false`, as `student-facing-r.md` requires.
  - **Student-visible code:** the three `abline()` calls are vertical, and `exp()` names its argument. `table()` stays as it is, because its arguments are `...`.
  - **Hidden code:**
    - the two inline `labels = function(x)` definitions are now purrr-style lambdas;
    - R lines over 80 characters, including six table captions, are wrapped;
    - four objects that were overwritten by transformed versions of themselves now have separate names (`data_ochmet_tridy`, `data_mrizka_kombinace`, `data_mrizka_vzdalenost`, `data_mrizka_pocet_vzdalenost`).
    - Long `fig-cap` and `fig-alt` chunk options stay on one line, because they are prose options, not R code.
  - **Helper functions in `R/Functions/` (format_cz, format_cz_math, format_cz_text, format_procenta, get_distance_slope, plot_model_path, plot_model_steps):**
    - they have the framed script header and ASCII-only source; the minus sign and the non-breaking space are written as `−` and ` `;
    - their layout is vertical, and they no longer prefix functions from preloaded packages (`stats::`, `utils::`);
    - they use `.data[["..."]]` instead of `.data$`, and object names carry a type prefix.
    - As Ondřej Mottl decided, the user-level function rules (roxygen, argument checks, tests) do not apply to lesson helpers, following the L08–L10 precedent. Formatting outputs were checked against expected strings in R.
  - **Record:** the out-of-date TODO statements about glossary terms are marked as superseded.
  - **Render:** `R/render_skripta.R` with R 4.5.1 on 2026-12-02 gave HTML and a 62-page PDF (previously 60, because the visible code is more vertical), with no R errors and only the `jsonlite` build warning. Its theme sync also brought in the current `_brand` `semantic-boxes.lua`, which adds handling of typographic quotes. A text diff of the old and new PDF shows only the intended changes, and no printed number changed. The figures were not inspected visually again.
  - **Standing practices:** `R/check_prior_practices.R L11` was rerun on 2026-12-02 on the revised skripta, using the machine-default R because R 4.5.1 outside `renv` lacks `here`. Result: 22 applied, 1 missing; the missing row is the same false positive as before, for the unwritten `Presentation/presentation.qmd`.
  - **Not changed:** the subject of the earlier commit `1f3a2ee` is 76 characters long (the limit is 72). Correcting it would rewrite pushed history, and a squash merge with a compliant one-line message replaces it on `main` anyway.

## Decision

- [x] Written materials are review-ready (human review approved by Ondřej Mottl, 2026-12-02)
- [x] Story-map status is `complete`
- [x] Human story-map approval is `approved` and recorded (Ondřej Mottl, 2026-11-16)
- [x] Diff contains only Stages 2-3 sources, records, and corresponding outputs, plus the render's theme sync, the R 4.5.1 project pin and the `renv` additions described above
- [x] Written-materials PR opened: #2, with the independent-review findings resolved on 2026-12-02
- Notes: merging waits for Ondřej Mottl. Squash-merge with a one-line message that has no PR number.

## Extra box: dispersion ratio with `performance` (2026-12-08)

Requested by Ondřej Mottl on 2026-12-08, together with an optional exercise task on the same function: the skripta gets a collapsed extra box after the rule box "Jak číst disperzní podíl" in the section "Rozptylují se počty víc, než Poissonův model připouští?". easystats as a course-wide tool is noted for 2027/28 in `_internal/obecne/nove/napady_2027-28.md`.

- The box "Doplňující: disperzní podíl jedním příkazem" runs `performance::check_overdispersion(x = mod_pocet)` as visible code and explains its output: the dispersion ratio equals the hand calculation above, the Pearson chi-squared is the sum of squared Pearson residuals, the test flags even mild overdispersion with more than a thousand stems, so the size of the ratio and the rule above decide, not the p-value; for a 0/1 response the function stops, because the variance of a Bernoulli variable is fixed by the probability.
- A hidden guard chunk checks that the package reproduces the hand-computed ratio and sum of squares and that the p-value is below 0,001, so the prose cannot drift from the output.
- Glossary: the first "p-hodnoty" in the section (in the rule box) is now linked; no new glossary terms (the box uses terms already linked earlier in the section).
- `renv.lock`: `performance` 0.20.0 with its dependencies `insight` 1.7.0, `datawizard` 1.5.0 and `bayestestR` 0.20.0 added with `renv::snapshot(packages = ..., update = TRUE)`; no other record changed. A full snapshot was rejected because it would have dropped packages used elsewhere in the lesson (`waffle`, `ggview` and others).
- Branch `lesson/l11-overdispersion-box` from `main` at `bf7cba3`; the deck is not affected.

Independent review (2026-12-08): separate read-only subagent (Sonnet, balanced effort, because a small prose and code addition is checked against fixed rules), prompts `.ai/agents/changes-reviewer.md` and the changed-prose part of `.ai/agents/glossary-coverage-reviewer.md`. It refit the model, verified every number and statement, the glossary link and the renv records, and read the box in the rendered HTML and PDF (text extraction). Findings and resolution:

- Must change: the box said the p-value shows that the ratio "differs from 1", but `check_overdispersion()` uses a one-sided test (upper tail). Now: "P-hodnota říká jen to, že je disperzní podíl větší než 1." The same wording in the exercise (optional N07) was corrected as well.
- Should change: "soubor balíčků" replaced by "sada balíčků *easystats* pro práci se statistickými modely"; the guard now also checks that the model has more than 1000 observations ("více než tisícem kmenů").
- Minor: Czech chunk labels (`ukazat-kod-disperze-performance`, `ulozit-disperze-performance`); "Řádek *dispersion ratio*"; "jiný být nemůže" instead of "větší být nemůže" for the 0/1 response (also in N07).
- Not checked by the reviewer: the visual PDF layout.

Rendered after the fixes with `R/render_skripta.R` (R 4.5.1): exit 0, the box shows dispersion ratio 1.670, Pearson's chi-squared 1691.299 and the matching Czech prose (1,67; 1 691,3).

## Whole-skripta review against course conventions (2026-12-08)

Requested by Ondřej Mottl on 2026-12-08 after reading the phone render of the skripta: the answers to the student questions were not in foldable boxes, as in earlier lessons, and he asked why no review had found this. Cause: L07–L10 follow a question box with a collapsed answer box almost every time (L10: 26 of 27), but no `.ai/` file states this convention, and every review of L11 checked only the written rules.

Independent review: separate read-only subagent (Sonnet, default effort, because a complete lesson review against fixed rules is the capable general-purpose tier in `.ai/core/behaviour.md`), prompt `.ai/agents/vision-corrector.md`, plus a structural comparison with the L09 and L10 skripta. It was not told about the answer boxes and found them itself. Full report kept outside the repository (session scratchpad). The author checked each finding against the files; the claim that L10 links glossary terms in its summary was not confirmed (L10 has no summary section), but S4 stands on the written rule and on L09.

Decisions by Ondřej Mottl on 2026-12-08 ("As recommended"): follow the L09/L10 conventions; fold all eight "Co vidíte?" answers; extend learning outcome 5; drop "mírně" for the dispersion ratio; make the fixes in this branch; write the missing conventions into `_internal/.ai/`.

Changes:

- M1: the box "Doplňující: Poissonovo rozdělení v R" claimed that students had used `rpois()` in a previous-lesson exercise on beetles in pitfall traps; the current L10 exercise has no such task (`prior-knowledge.md`, rule 3). The sentence now introduces `dpois()` directly.
- S1: all eight "Co vidíte?" boxes are followed by a collapsed `box-result` "Možná odpověď" holding the interpretive answer; bridges to the next step stay in the main text. The answer under "Klesá počet ochmetů se vzdáleností …" now also answers the second question (a multiplier close to 1).
- S2: the eight `box-extra` boxes are now `box-data`, like the other two "Doplňující" boxes and like L01–L10.
- S3: the four "Řešení" boxes and "Příklad odpovědi" are renamed "Možná odpověď"; the section "Na kterých dubech ochmet roste?" opens with an open `box-result` "Odpověď na hlavní otázku", as in L09 and L10, before the student writes a conclusion.
- S4: the summary links the first occurrence of 23 glossary terms.
- S5: the setup chunk sets the decimal comma for hidden chunks with the `desetinna_carka` hook copied from L10; figure axes now show decimal commas (checked on the proportions figure in the PDF).
- S6: the five visible plot chunks have a caption and Czech alt text; the chunk with the residual plot and the histogram is split into two.
- S7: the additive logistic model now has an observed-versus-expected check in diameter classes and in fifths of the distance (good fit for stems closest to an infected stem, deviations in both directions further away, so predictions for larger distances are read with more caution); the Poisson interaction model has a frequency check (dispersion ratio 1,62; too many stems with one shrub expected, too few with three or more). Both texts are protected by hidden `stopifnot()` checks.
- S8: learning outcome 5 now also covers comparing candidate models with one and two predictors by AIC. On 2026-12-09 the same clause was added to the presentation's outcome slide (rendered again) and to `_internal/osnova_lekci.md`.
- m2: the text names the correction (standard error times the square root of the dispersion ratio).
- m3: "mírně" was removed for the dispersion ratio of 1,67: the rule box now reads "Nad 1, ale ne mnohonásobně" with the lesson's value and the factor for the standard errors, and the limitation in the conclusion states the ratio and its consequence. Exercise N07 (separate PR) was changed to match.
- m9: story-map rows 22 and 37 now carry the current box titles.

Not changed: duplicate box titles "Co vidíte?" (m1), the guarded opening photo (m5), bold without glossary wrapper at 1384 (m6), straight quotes (m7, recorded Typst decision), "čeká/očekává" (m8), the absent opening retrieval box (m10, recorded decision), relative data links (m4, not checked on the published site).

Rendered with `R/render_skripta.R` (R 4.5.1): exit 0, all new hidden checks passed, new text verified in the HTML, 65 PDF pages.

Second independent review (2026-12-08, same model and reason, prompts `vision-corrector.md` and `glossary-coverage-reviewer.md` on the changed prose): every listed change confirmed, the numbers of both new checks recomputed in R. Resolution:

- Must change: `_internal/moodle/knowledge/L11.yaml` cited the renamed box "Příklad odpovědi" five times and still said "mírně nad 1"; the citations now name the section "Na kterých dubech ochmet roste?", and the wording follows the rule box. On 2026-12-09 the L11 Moodle question bank (`moodle/questions/L11/L11.yaml`) was changed to the new category wording and rebuilt (62 questions); the knowledge file's outcome 5 and its concept map were aligned as well.
- Should change: the distance-fifths paragraph now states the typical random deviation (about 3 stems), says that only one deviation is clear, and softens the conclusion to "naznačuje"; its guard uses standardised differences. The Poisson frequency guard now checks the size of the mismatch (more than 1,5 times and less than half). Four more glossary links in the summary (prediktor, predikce, vlivná pozorování, pozorování).
- Minor: wording of the multiplier answer, the standard-error factor in the rule box, and "nadměrný rozptyl" instead of "shlukování" for the interaction model. The new checks stay hidden, because the method is shown as visible code in the earlier observed-versus-expected section.

Rendered again with `R/render_skripta.R` (R 4.5.1): exit 0, all hidden checks passed.

Independent PR review (2026-12-09, `/pr-review` of this PR: two read-only subagents, Opus for the purpose review because the PR changes numerical checks, Sonnet for the instruction review; full reports kept outside the repository). The author checked every finding against the head commit. Decision by Ondřej Mottl on 2026-12-09 ("As recommended, fix all"). Changes:

- Distance-fifths paragraph: the two quoted deviations are almost equally large (standardised −2,30 and +1,94), so the text no longer says that only the first is clear; it now says that both are roughly twice the typical random deviation and keeps "naznačuje". The guard requires both between 1,5 and 3 standard deviations and at least two fifths beyond 1,5.
- The false `rpois()` reference (M1) was also removed from the presentation's speaker notes and from story-map row 24 here and row 35 of the Stage 4 record.
- Hidden code calls `quantile()` and `median()` without the `stats::` prefix (`r-coding.md`).
- The four repeated box titles cited by the Moodle knowledge file are now specific: "Spočítejte sami: pravděpodobnost napadení", "Spočítejte sami: násobek počtu ochmetů", "Než zobrazíte výsledek: kmeny s jedním a více keři" and "Než zobrazíte výsledek: model pro počet ochmetů"; the four citations in `_internal/moodle/knowledge/L11.yaml` were updated.
- The presentation edits of this PR are recorded in the Stage 4 record as well.

## Revision 2: alignment with presentation revision 3 (2026-12-09)

Requested by Ondřej Mottl on 2026-12-09 after reading the phone render of deck revision 3 ("Is there anything to improve in skripta and R excercise based on those new changes?"). Six skripta items and three exercise comments were proposed and approved with "Go" on the same day (see the approval bullet in "Mandatory story map"). Branch `lesson/l11-deck-review`, the same branch as deck revision 3.

Changes in `Learning_materials/skripta.qmd`:

1. Scale of `predict()`: the new visible chunk `predikovat-bez-type` shows `predict()` without `type` for stems of 20, 30 and 40 cm (linear predictor −3,47, −1,79 and −0,11) before the call with `type = "response"`, followed by the bold rule "Chceme-li u `glm()` pravděpodobnost nebo počet, píšeme vždy `type = "response"`." The 1,96 paragraph links back to the L04 critical value ("blízko čísla 2"). Hidden check chunk `overit-predikci-bez-type`.
2. Three-part boxes: `.box-rule` "Tři části logistického modelu" (linear predictor, logit link, binomial response) after the logistic model is named, and "Tři části Poissonova modelu" (linear predictor, log link, Poisson response) in "Logaritmujeme očekávaný počet, ne data".
3. Expected count μ: introduced from the mean count of the 27–33 cm class (0,30) in "Na většině kmenů neroste žádný ochmet"; the caption and panel labels of the Poisson figure use μ. Under the band figure a new paragraph explains why the model's μ for a 30 cm stem (0,23) differs from that class mean: the class averages stems of different diameters and depends on which stems happened to fall into it.
4. New section "Nepomůže logaritmus nebo odmocnina počtů?": the log-of-zero paragraph moved here, followed by the L10 square-root recommendation and the visible chunk `odhadnout-primku-odmocniny` (straight line for the square root of the count, range of its fitted values, histogram of residuals). The prose states that the line falls below zero for 160 stems up to 18 cm, that all zeros stay one heap of equal values and that the residuals are not normal. Hidden check chunk `shrnout-primku-odmocniny`.
5. Shares and counts in "Sedí očekávané podíly napadených kmenů?": a bridge paragraph (a share is the number of infected stems divided by all stems of the class) introduces a second figure of observed against expected shares with the line of agreement (`nakreslit-shodu-podilu`). The question now refers to the line of agreement; the answer starts with the share view (thickest class 0,33 against 0,59, only 12 stems, 8 percentage points per stem, 3,1 stems) and then the count view (27–33 cm: 50 against 39,5; elsewhere overestimated by at most 4,1).
6. Frequency check in "Kolik kmenů s jedním, dvěma a více ochmety model očekává?": a one-stem example first (30 cm, μ = 0,23; `dpois(x = 0:2, lambda = ...)` gives 0,79, 0,19 and 0,02, leaving 0,002 for three or more; per 100 stems 79, 19 and 2), then the sum over all 1 015 stems. The difference chart is replaced by side-by-side bars of observed and expected numbers of stems (`nakreslit-porovnani-poctu`), with a check on the direction of each mismatch.
7. Summary: two bullets extended (a logarithm or square root of the counts does not help; `predict()` without `type` returns the linear predictor).

Changes in `Exercises/cviceni.R`, comments only (the script parses, 29 expressions):

- header: `predict()` without `type` returns the linear predictor, not a probability or a count;
- Krok 2: `lambda` is the expected count (μ in the lecture), with a worked value for μ = 0,2;
- introduction to N01: the square root served for the Galápagos endemics because only one island has a zero, but does not help for mistletoe, where about nine stems in ten have none.

Story map and ledger: rows 15, 18, 24, 26, 29, 32 and 33 carry "Revision 2" notes, block 25a is new; ledger rows 18, 24, 25a, 32 and 33 updated.

Independent review (2026-12-09): separate read-only subagent (Sonnet, default effort, because checking a revised lesson against fixed rules is the capable general-purpose tier in `.ai/core/behaviour.md`), prompts `.ai/agents/vision-corrector.md`, `.ai/agents/glossary-coverage-reviewer.md` (changed prose) and `.ai/agents/changes-reviewer.md` (exercise comments). It read the complete skripta diff, the revised sections, the L04 and L10 sources, the exercise diff and the rendered PDF (text and page images); it ran no R. Full report kept outside the repository (session scratchpad). No Must change. Resolution:

- Should change 1–4, applied: a sentence that explains the arguments `x` and `lambda` of `dpois()` before the one-stem chunk; the shares answer reordered (share view first); the bridge from counts to shares and the line of agreement in the question; the subject ("model čeká") and the reason in the paragraph on μ under the band figure.
- Should change 5, applied: story-map rows 32 and 33 carry the current headings and values.
- Minor, applied: the repeated number of stems without mistletoe removed from the square-root section; glossary links for "Intercept" and "sklon" in the logistic part and for "intercept", "sklon" and "odezvy" in the Poisson box; vaguer N01 wording replaced by the one-zero argument.
- Not changed: the forward mention "pravděpodobnost nebo počet" in the `predict()` rule (kept as a deliberate preview, as the reviewer recommended); the PDF line break inside `type = "response"`, and the Poisson three-part box and the shares answer splitting across pages (layout only).

Author's check after the review: "Ponese žádný keř" lacked the Czech double negative; now "S pravděpodobností 0,79 na něm nebude žádný keř, s pravděpodobností 0,19 jeden keř a …".

Rendering with `R/render_skripta.R` (R 4.5.1):

- Render 1 stopped at chunk `ukazat-kod-disperze-performance`: `performance` is in `renv.lock` but was missing from the local library. `insight`, `datawizard`, `bayestestR` and `performance` were restored with `renv::restore(packages = ..., prompt = FALSE)`; the lockfile is unchanged.
- Render 2 (before the review) and renders 3 and 4 (after the review fixes and the wording check): exit 0, all hidden checks passed, 68 PDF pages. The changed passages were checked in the PDF text.

Not done here: `_internal/moodle/knowledge/L11.yaml`, item `L11.logaritmus-dat-nepomuze`, still cites "Logaritmujeme očekávaný počet, ne data" for the log-of-zero claim, which now sits in "Nepomůže logaritmus nebo odmocnina počtů?"; its line 444 also still describes "sloupcový graf rozdílů", which side-by-side bars of observed and expected numbers of stems replaced. Both to be updated with the next `_internal` Moodle change.

Human review: Ondřej Mottl approved revision 2 on 2026-12-09 ("I approve") after reading the phone render of the 68-page PDF (render 4), without requested revisions.

## Independent PR review of PR #8 (2026-12-09)

`/pr-review` of PR #8 (deck revision 3, skripta revision 2 and the exercise comments): two read-only subagents, a purpose review and an instruction review, both Opus because the PR changes about 4 700 lines. Full reports are kept outside the repository (session scratchpad). The author checked every finding against head `091e9dc` and recomputed the disputed numbers in R. Decision by Ondřej Mottl on 2026-12-09: "Fix all as recommended". The deck items are recorded in the Stage 4 record; the skripta and record items are listed here.

- **μ and the class mean:** the skripta explained the difference between the model's μ for a 30 cm stem (0,23) and the 27–33 cm class mean (0,30) partly by the mix of diameters in the class. That does not explain it: the model's mean μ over the 287 stems of the class is 0,227, below the value at 30 cm (0,235), while the class mean is 0,303, about 1,6 standard errors higher. The sentence now names only chance: "Průměr třídy naproti tomu závisí na tom, které kmeny do třídy náhodou padly, a model nemusí sedět na každou třídu přesně."
- **Glossary:** the second link to `linearni-prediktor` in "Jak pravděpodobné je napadení kmene o průměru …" (the paragraph on the staircase of steps) is now plain text; the new paragraph on `predict()` without `type` holds the first link of the section.
- **Hidden R code:** the new call assignments start on a new line after `<-`, with named arguments where the new code allowed it. The unnamed `dplyr::pull()` calls stay consistent with the rest of the file.
- **Records:** story-map row 24 gives the class means (0.06, 0.30, 0.71) instead of the earlier model predictions; "check" replaces "guard" in the Revision 2 section; the follow-up for `_internal/moodle/knowledge/L11.yaml` now also names its line 444 ("sloupcový graf rozdílů").

Copy audit of skripta revision 2 (2026-12-09), the four passes of `student-facing-language.md`:

- **Heading strip:** all `#` and `##` headings of the skripta in order. They form a content narrative; the new heading "Nepomůže logaritmus nebo odmocnina počtů?" sits between the failing line for counts and the logarithm of the expected count.
- **Visible copy:** all 36 added or changed prose lines since `main`, in order. No author cues or change narratives; nothing to move.
- **First use:** μ is introduced in "Na většině kmenů neroste žádný ochmet" before the Poisson distribution; `dpois()` and `lambda` are explained in the optional box and again before the one-stem chunk; the line of agreement ("čára shody") is defined in the bridge paragraph before the question that uses it; the critical value refers back to the lesson on uncertainty ("blízko čísla 2").
- **Read-aloud:** the new prose reads as natural Czech for this audience; no change needed.

Standing practices: `R/check_prior_practices.R L11`, run from `_internal` on 2026-12-09 (machine-default R): 59 applied, 8 not triggered, 2 missing, both in the exercise (`plot_residual_qq`, `show_groups_in_plot`) and already recorded in the exercise record. All triggered practices are applied in the skripta. Recorded omission: the straight line for the square root of the count (block 25a) is shown only to fail, through its fitted values below zero and the residual histogram, so it has no residual-versus-fitted plot, Q–Q plot or Cook's distance, like the failing lines of blocks 13 and 25.

Rendered with `R/render_skripta.R` (R 4.5.1) after the fixes: exit 0, all hidden checks passed, 68 PDF pages; the new sentence on μ checked in the PDF text.

## Second independent PR review of PR #8 (2026-12-09 and 2026-12-10)

`/pr-review` of PR #8 at head `8622cd6`: two new read-only subagents, a purpose review and an instruction review, both Opus because the PR changes about 4 770 lines. Full reports are kept outside the repository (session scratchpad). The author checked every finding against the head. Nothing had to change before merge. Decision by Ondřej Mottl on 2026-12-10: "Fix as recommended". The deck items are recorded in the Stage 4 record; the skripta and record items are listed here.

- **Glossary:** "logaritmus" in the summary bullet on the linear model now links to `logaritmus`; it is the first occurrence in "Shrnutí".
- **Hidden R code:** "Check for the text" replaces "Guard for the text" in the five comments added by this PR (`writing.md`, vocabulary); the six older comments are unchanged. The calls added by this PR now name their arguments (`all.equal()`, `isTRUE()`, `dplyr::pull()`, `purrr::chuck()`, `coef()`, `rep()`, `abs()`, `format_cz()`), and lines that grew past 80 characters are wrapped. Formula terms such as `sqrt(pocet_ochmetu)` and calls with `...` are unchanged.
- **Unchanged by decision:** the single value `ocekavany_pocet_kmene` keeps its name without `vec_`, because single values in L11 carry no prefix.
- **Scope of the independent review of revision 2:** revision 2 was a targeted revision (six items aligned with the deck, about 36 changed prose lines), not a substantial rewrite. Its independent review therefore read the diff, the revised sections and the rendered PDF rather than the complete skripta. The complete skripta was reviewed in Stage 3, and the purpose reviewer of this PR review ran all of its R code at head `8622cd6`.

Rendered with `R/render_skripta.R` (R 4.5.1) on 2026-12-10: exit 0, all hidden checks passed, 68 PDF pages; the summary sentence checked in the PDF text and the new glossary link in the HTML.

## Third independent PR review of PR #8 (2026-12-10)

`/pr-review` of PR #8 at head `b34797f`, after deck revision 4: two new read-only Opus subagents, a purpose review and an instruction review. The purpose reviewer knitted the skripta at the head (all hidden checks pass). Decision by Ondřej Mottl on 2026-12-10: „Fix as recommended“. The deck items are recorded in the Stage 4 record; the skripta item is listed here.

- **Hidden R code:** four calls added by this PR to functions without `...` now name their arguments: `floor()`, `abs()`, `ceiling()` and `dplyr::if_else()` (`r-coding.md`).

Rendered with `R/render_skripta.R` (R 4.5.1) on 2026-12-10: exit 0, all hidden checks passed, 68 PDF pages; the HTML is identical to the committed one, because only hidden code changed.
