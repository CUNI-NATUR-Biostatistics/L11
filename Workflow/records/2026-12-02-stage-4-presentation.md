# Stages 4-5 - Slide Storyboard, Build, and Human Review

## Metadata

- Week: L11 (GLM: binární a početní odezva)
- Date: 2026-12-02
- Author: Claude (Claude Code), working with Ondřej Mottl
- Reviewer: Ondřej Mottl

## Git checkpoint

- Stage group: Stages 4-5 presentation
- Branch: `lesson/l11-presentation`
- Base branch and commit: `main` at `f006f8a` (squash merge of the written-materials PR #2, 2026-12-02)
- Stages 2-3 PR merged: [x] (#2, 2026-12-02)
- Branch created from updated default branch: [x] (`main` fast-forwarded to `f006f8a` before branching)
- `git status --short` reviewed before editing: [x] (clean)
- Presentation PR: not created

## Inspiration consulted

- Relevant sources (`_internal/obecne/nove/biostatistics_course_inspiration_hub.md`, section "L10 to L12"; the same sources as the Stage 0 and Stage 2 records):
  - [CUNY Biostatistics, linear model extensions](https://jsgosnell.github.io/cuny_biostats_book/content/chapters/Linear_model_extensions.html): one data file used for a binomial and then a Poisson model; "the linear model breaks here" as the motivation;
  - [Modern Statistics with R](https://www.modernstatisticswithr.com/regression.html): linear, logistic and count models as one family, read through predictions.
- Visual or data-storytelling pattern worth borrowing:
  - fit the familiar line to 0/1 data and to counts and let students find the impossible predictions;
  - the same linear predictor on two scales, built as a two-step reveal;
  - predictions at three chosen diameters as the main reading of every model.
- How the pattern is adapted to this course's slide rules:
  - every block opens with a data moment, a vote or a prediction; lineární prediktor, link funkce, binomické and Poissonovo rozdělení and nadměrný rozptyl are named only after the encounter;
  - output appears as short excerpts beside visible code, and the full output stays in the skripta.
- What from the source is intentionally not being reused: odds ratios in the core (Stage 0 decision D3), likelihood-ratio tests and deviance tables, quasi-likelihood and negative binomial fits, DHARMa or `performance` diagnostics.

## Presentation vision

One question carries the deck: **Které duby napadá ochmet a kolik ho na nich roste?** On slide 2 students guess how much more likely a 40 cm stem is to be infected than a 20 cm stem. Slide 33 answers the guess, and slide 68 answers the whole question.

- **Part A** meets the Podyjí plot, the stem as the unit and the two responses from one stem. It then sorts responses into three types by how observations scatter around a prediction.
- **Part B** shows the familiar line failing on 0/1 data and repairs it by changing what the line predicts: the same straight line on the scale of the linear predictor bends into an S-curve between 0 and 1. The logistic model is then fitted and read through predictions at 20, 30 and 40 cm.
- **Part C** repeats the route for counts, faster, and ends with the `exp(b)` multiplier that students know from the islands.
- **Part D** replaces the familiar normality checks with observed-versus-expected checks and finds the clumping of mistletoe.
- **Part E** adds distance to the nearest infected stem and shows that the two responses pick different models.
- **The close** answers the question with its limitations, gives the rule "model podle odezvy" and leaves the stems of one tree as the open question for the next lesson.

The slides distil the approved skripta (47 blocks) and introduce no core concept that the skripta lacks. These are deliberately left to the skripta:

- the data-provenance box and the 96-versus-131 discrepancy (speaker note on slide 9);
- the code boxes for the violin plot, the class shares and the base-R band figure;
- the extra on odds and the odds ratio (speaker note on slide 31 only; Stage 0 decision D3);
- the extra on captured variability (deviance share);
- the L10 model B note on negative species counts (the deck uses the PollsLive islands question and slide 37 instead);
- the "Spočítejte sami" solutions, except the two calculations kept as interactions (slides 26 and 41).

## Mandatory story map

- Artifact: Presentation (`Presentation/presentation.qmd`)
- Granularity: one row per slide, including section dividers, PollsLive slides and repeated headings
- Story-map status: complete
- Heading-strip audit completed: [x]
- Knowledge-state audit completed: [x]
- Human story-map approval: approved
- Approved by: Ondřej Mottl
- Approval date: 2026-12-02
- Approval decision and requested revisions: Ondřej Mottl approved the story map and the knowledge-state ledger on 2026-12-02 („approve, recommendations, adopt A1 A2 A3 S1“). The recommended answer was accepted for every open choice:
  - **PollsLive:** the integration map is approved, and the three questions approved on 2026-10-22/23 stay unchanged (key C–B–A).
  - **Optional slides:** 19, 31, 49 and 50 stay in the deck as optional slides.
  - **Galápagos slide (49):** kept as an optional slide.
  - **Odds:** speaker note on slide 31 only.
  - **Illustration plan:** T and G1–G5 are approved as written.
  - **Added visuals:** four ideas from the visual brainstorm (*Visual brainstorm* below) are adopted: A1, A2, A3 and S1. They change slides 21–23, 40–41 and 47 (revision 1 below); no slide is added.
  - **Not requested:** the same frames are not added to the skripta. They are visual devices for concepts the skripta already teaches.
- Revision 3 (2026-12-09): Ondřej Mottl approved the story-map revision after his deck review („Approve full plan“; ten changes, 61 to 71 slides). The rows of the table below follow the 71-slide numbering, and rows added or rewritten in this revision are marked „(revision 3)“. Requested revisions and decisions are in *Revision 3: deck review by the author (2026-12-09)* at the end of this record. The slide numbers in the approval list above use the numbering of revision 1.
- Revision 4 (2026-12-10): Ondřej Mottl's comments on nine slides, applied directly as requested (no separate story-map approval before editing); his decisions on the three open questions: „as recomendet“ (2026-12-10). As decided by Ondřej Mottl after the third PR review („Fix as recommended“, 2026-12-10): his slide-by-slide comments and these decisions served as the approved plan for revision 4, and he confirmed the updated story-map rows with his approval of revision 4 on 2026-12-10 („Revision 4 approved, as recommended“). Rows changed or added in this revision are marked „(revision 4)“, and the table follows the 72-slide numbering: the new slide 33 moves every later slide up by one. See *Revision 4: author's slide comments (2026-12-10)* at the end of this record.

`Internal role` and `Speaker note` are backstage. `Student-facing heading` is the exact proposed visible title. Headings with numbers will compute them inline. No full slide copy has been drafted. Numbers in the speaker notes come from the Stage 2 numerical check and from the merged skripta (`f006f8a`). Numbers that depend on the diameter classes are left as "inline", because the classes changed to equal 7 cm classes on 2026-11-18. On the slides every value will be computed from the data or model objects.

Slides marked **optional** are cut candidates. They stay in the deck, and their speaker note says they can be skipped live.

| Order | Internal role | Student-facing heading | Speaker note |
|---|---|---|---|
| 1 | Question-first title (title image T) | Které duby napadá ochmet a kolik ho na nich roste? | `.course-title .course-title-illustrated` arrival screen: L11, formal title „GLM: binární a početní odezva“, course link, portrait title-image slot `ochmet_titulni.png`. |
| 2 | Visual hook plus personal prediction | Kolikrát častěji napadá ochmet tlusté kmeny? | Left: the skripta photo of a leafless sessile oak with mistletoe clumps (Stefan.lefnaer, Wikimedia Commons, CC BY-SA 4.0; footer credit). Right: two lines of context (a semi-parasitic shrub on oak branches, seeds spread by birds) and the question „Kolikrát pravděpodobněji je napaden kmen o průměru 40 cm než kmen o průměru 20 cm?“ Four equal cards: zhruba stejně; asi dvakrát; asi pětkrát; víc než desetkrát. Show of hands; students remember their choice. Answered on slide 34 (about 47 % versus 3 %, about 16 times; inline). |
| 3 | PollsLive collection | Co si pamatujete z minulé lekce? | Generated by the PollsLive include: QR/link plus three self-paced L10 retrieval questions (approved 2026-10-23; see *PollsLive retrieval proposal*). |
| 4 | Retrieval Q1 (generated) | Kterým výpočtem zjistíte podle modelu Mocninný vztah, kolikrát víc druhů má ostrov stokrát větší? | Approved text, unchanged. The multiplier reading returns on slides 49–50. |
| 5 | Retrieval Q2 (generated) | Krabicový graf hmotností v kilogramech označil 11 z 83 druhů savců jako možná odlehlé. Kolik druhů označí krabicový graf stejných hmotností převedených na z-skóre? | Approved text, unchanged. |
| 6 | Retrieval Q3 (generated) | Grafy residuí modelu Mocninný vztah neukazují žádný zřetelný problém. Co z nich přesto poznat nemůžeme? | Approved text, unchanged. New spoken bridge: L10 left two open points about the islands. Their independence is the topic of the next lesson. The other point was that the species number is a count; this lecture is about counts and yes/no answers. |
| 7 | Learning outcomes | Výsledky učení | Five incremental bullets matching the skripta outcomes. Terms (logistický model, Poissonův model, link funkce) appear only as destinations, with restrained highlights. |
| 8 | Section divider | Ochmet na dubech v Podyjí | Minimal H1. |
| 9 | Source and sampling (G1) | Tisíc kmenů na jedné ploše v Podyjí | G1 (ecologist with binoculars counting mistletoe clumps on leafless oaks) left. Right, four short lines: Matula et al. (2015); plot Nad Šobesem, 2,37 ha; every stem from about 7 cm DBH mapped; mistletoes counted with binoculars in winter 2011/12; former coppice, so many oaks have several stems. Footer: data Dryad, CC0. Speaker note: the published file has 96 infected stems, the paper reports 131 (`data/README.md`). |
| 10 | Data inspection habit | Jeden řádek tabulky představuje jeden kmen | Code left (`read.csv()`, `str()`, `colSums(is.na())`), output right. Quick question: what does one row describe, a tree or a stem? Fragment card (inline): 1 015 rows, no missing values, DBH 6–48 cm, distance 0,3–18,9 m. The stem as the unit is planted for slide 72. |
| 11 | Two responses from one stem | Je kmen napaden a kolik ochmetů na něm roste? | Visible `table(napaden)`, `mean(napaden)`, `table(pocet_ochmetu)`. Quick question: what is the mean of zeros and ones? Fragment: the share of infected stems (9,5 %, inline); 919 stems carry no mistletoe, at most 7 (inline). One question, two answers: ano/ne and kolik. |
| 12 | Three response types, staged panels | Měření, ano/ne a počet: tři druhy odezvy | Three schematic panels from the skripta figure, revealed one by one. Prompt before panel 2: how can observations scatter around a prediction when only 0 and 1 are possible? Panels: a continuous response (temperature, pH) with a normal curve; a binary response with two bars at 0 and 1; a count with bars at 0, 1, 2, … that spread more as the mean grows. „Rozdělení odezvy“ = how observations scatter around the prediction. Distribution names stay off the slide; they are earned on slides 23–26 and 43. |
| 13 | Transfer, pairs | Jaká odezva to je? | Six scenario cards in a 3 × 2 grid (seed germinated; clutch size; leaf length; pollinator visits in 10 minutes; tadpole survived to metamorphosis; lizard body temperature). Pairs, 1 minute. Fragment badges per card: měření, ano/ne, počet. Speaker note: the type of a variable does not depend on how its values look (L01). |
| 14 | Section divider | Je kmen napaden? | Minimal H1. |
| 15 | Familiar first view, then the question turned around | Jsou napadené kmeny tlustší? | Violin plot with jittered stems in the infected and non-infected colours (skripta figure, presentation canvas). Pair (revision 4): which model from earlier lessons would answer the title question, and what would be its response? Fragment: a linear model with two groups, `lm(dbh_cm ~ napaden)` (L06), with stem diameter as the response; infected stems are on average 6,3 cm thicker (95% interval 5,0 to 7,6 cm; inline, `stopifnot()` check that the interval lies above zero). Takeaway: the biologist asks the other way round, how likely infection is at a given thickness; then infection is the response. Speaker note: medians 24 versus 30 cm (inline). |
| 16 | Data moment, think–pair–share (anchor graph) | Jak se podíl napadených kmenů mění s tloušťkou kmene? | Jittered 0/1 stems against DBH, with the share infected per equal 7 cm class as large orange points (anchor graph). 30 s think, then pairs: does the share grow evenly, and what values can it never exceed? Fragment: it grows slowly among thin stems and fast among thicker ones; a share stays between 0 and 1. The thickest class has few stems (inline). |
| 17 | Prediction vote with visible code | Co udělá přímka s odezvou 0 a 1? | Visible `lm(napaden ~ dbh_cm)` (no output). Question: what probability of infection will the line give the thinnest stems? Four equal cards: malou kladnou; přesně nulu; zápornou; přímka pravděpodobnost neodhaduje. Show of hands. |
| 18 | Evidence reveal (anchor graph returns) | Stejná data, ale s přímkou | The anchor graph plus the grey line and its band. Fragment 1: the line estimates a probability, because the mean of 0/1 is a share (slide 11); slope about +1,3 percentage points per cm (inline). Fragment 2, marked with one `.rn-circle-orange`: below 17,6 cm the line gives negative probabilities, for 121 stems (inline). It also underestimates the steep rise among thick stems. |
| 19 | Residual check (**optional**) | Co prozradí residua přímky? | Two panels: residuals against fitted values (two parallel slanted bands) and a two-humped residual histogram. Pair: which familiar check fails? Fragment: the residuals can never be normal, because each stem is either 0 or 1. |
| 20 | Misconception MCQ (blank heading), partner convince | *(prázdný nadpis)* | Blank-heading MCQ box: „Jak přímku pro napadení opravit?“ A: logaritmovat odezvu jako počet druhů na ostrovech; B: záporné odhady nahradit nulou; C: přidat kvadratický člen, aby se přímka ohnula; D: data neměnit, ale změnit, co přímka odhaduje. Partner convince, then circle D. One reason per option from the skripta solution in the speaker note: log(0) does not exist and 0/1 stays two values; zero does not bend the line; a parabola can still leave 0–1. |
| 21 | Concept, step 1: the line keeps its job on its own scale | Přímka, která se ohne do křivky mezi 0 a 1 | Left panel of the two-scale figure only: a purple straight line from deep negative values to positive values, axis „lineární prediktor“. The line may take any value, because it no longer predicts the probability directly. Name „lineární prediktor“. Right half empty, with a question: how do we turn any number into a value between 0 and 1? |
| 22 | Concept, step 2 (repeated heading); animation A1 | Přímka, která se ohne do křivky mezi 0 a 1 | Animation A1 (revision 1), about 4 s, one loop: about 15 stems at chosen diameters move from the straight line on the linear-predictor scale onto the S-curve on the probability scale, with grey connectors. Extreme values press towards 0 and 1, and the order never changes. The PDF and the slide's final state show the static two-panel figure with the class shares as orange points. Fragment: name „link funkce“ (the translation between the two scales) and „logit“ for probabilities; the S-curve is the logistic curve. Caption: „Stejná přímka, dvě škály: čím je lineární prediktor extrémnější, tím víc se pravděpodobnost přimyká k 0 nebo 1.“ |
| 23 | Response distribution as a metaphor (G2), step 1 of 4 (revision 3) | Každý kmen jako nevyvážená mince | G2 (each coin hangs from its own oak) left. Right, revealed one by one: an ordinary coin falls on both sides equally often; the coin of a stem is unbalanced, „napaden“ falls with the probability the curve gives its diameter, and the coin of a thick stem tilts more towards „napaden“. Question: a 40 cm stem has a probability of about 47 % (inline); will it be infected? Takeaway: the model does not say; it says only how often „napaden“ falls among stems of this diameter, and every stem in the table is one draw with the result 0 or 1. |
| 24 | Coins on the curve, step 2 of 4 (revision 3) | Jak nakloněná je mince tenkého a tlustého kmene? | The anchor-graph stems with the purple S-curve and three points at 20, 30 and 40 cm with their probabilities (3 %, 14 %, 47 %; inline). Question: which of the three coins is most like an ordinary coin? Fragment (r-stack; also the PDF state): two bars per diameter, the bar at 1 is the probability of infection and the bar at 0 the rest to 100 %; the 40 cm coin is almost balanced, the 20 cm coin falls almost always on „nenapaden“. |
| 25 | Many draws, animation A2, step 3 of 4 (revision 3) | Co ukáže mnoho hodů každou mincí? | Animation A2 moved here from slide 23: 500 simulated draws per coin accumulate in steps of 10 (revision 4; before: 200 in steps of 5), labelled „simulace z modelu“, light hollow points, `set.seed(900723)`; the last frame is the static fragment and the PDF state. A key: the diamond is the share of „napaden“ in the draws, the dash the probability from the curve. Question: will „napaden“ fall in exactly the share the curve gives? Fragments: not exactly, but close; one draw is chance, and the share of many draws settles near the probability. In the data each stem has only one draw, so the model pools the draws of all stems through the curve. |
| 26 | Response distribution named, step 4 of 4 (revision 3) | Jak se nuly a jedničky rozptylují kolem křivky? | Two small panels from slide 12 (measurement: normal curve; yes/no: two bars). Measurements scatter around the line as a bell (normální rozdělení); zeros and ones „scatter“ like draws of an unbalanced coin (binomické rozdělení, for one stem also Bernoulliho). Fragment: three cards (lineární prediktor; link funkce: logit, which links it with the probability; rozdělení odezvy: binomické) and the takeaway that together they form the logistic model. |
| 27 | Fitting; GLM named | Logistický model v R | Visible `glm(formula = napaden ~ dbh_cm, family = binomial, data = data_ochmet)` and `summary(object = mod_napaden)` left, with three incremental bullets: `glm` = zobecněný lineární model; `family` chooses the response distribution, and the link comes with it; `lm()` is the special case `family = gaussian`. Right: the full `summary()` output at a smaller size (revision 4, replacing the `coef()` output). The coefficients −6,8238 and 0,16792 (inline, enough digits for the hand calculation on slides 28–31) (column `Estimate`) are on the linear-predictor scale, not probabilities. Speaker note (revision 4): show only `Call` and `Estimate`; z instead of t is explained on slide 38, AIC returns in the model comparison, the other lines are in the skripta. |
| 28 | Worked numbers, step 1 of 3 (revision 3) | Jak z odhadů vznikne pravděpodobnost napadení? | The two-scale path figure (`plot_model_path()`), the same size on all three steps: the path for 30 cm on the linear-predictor scale (−1,786; inline), the S-curve still without a path. Krok 1: the coefficients from the `Estimate` column of `summary()` (revision 4) and the formula in words, then fragments with the substitution and the result. Side note: a negative number is fine on the linear-predictor scale; it is not a probability yet. |
| 29 | Worked numbers, step 2 of 3 (repeated heading) (revision 3) | Jak z odhadů vznikne pravděpodobnost napadení? | The same figure, now with the path on the probability scale (0,144; inline). Step 1 in one line; Krok 2 in fragments: exp(−1,786) = 0,168, then 1 + 0,168 = 1,168, then 0,168 / 1,168 = 0,144, about 14 % (inline). |
| 30 | Worked numbers → symbols, step 3 of 3 (repeated heading) (revision 3) | Jak z odhadů vznikne pravděpodobnost napadení? | The same figure. Both steps in two lines and the result in words; fragment „Totéž v symbolech“: logit(pᵢ) = β₀ + β₁xᵢ and pᵢ = exp(β₀ + β₁xᵢ) / (1 + exp(β₀ + β₁xᵢ)), every symbol in words. |
| 31 | Calculation in pairs | Spočítejte pravděpodobnost pro kmen o průměru 40 cm | Evidence card with the two coefficients and the formula from slides 28–30. Pairs with a calculator, 2 minutes. Fragment (revision 4): the answer as formulas, Krok 1 and Krok 2 as on slide 30, from −0,107 to 0,899 / 1,899 = 0,473, about 47 % (inline). The 30 cm example stays visible as a pattern. Kept unchanged in revision 3 by the author's decision. |
| 32 | Prediction scale, misconception (revision 3) | Na které škále počítá predict()? | Visible `data_nove_kmeny <- data.frame(dbh_cm = c(20, 30, 40))` and `predict()` without `type`: the output has negative numbers. Question: can these be probabilities of infection? Fragment: no; without `type`, `predict()` for a `glm()` returns the linear predictor. Fragment: the same call with `type = "response"` (roughnotation box) gives the probabilities on the response scale. Takeaway: with `glm()` always write `type = "response"` to get a probability or a count. |
| 33 | Prediction output with standard errors (revision 4) | Co vrátí predict() se standardní chybou? | Visible `predict(object = mod_napaden, newdata = data_nove_kmeny, type = "response", se.fit = TRUE)` and the printed list `predikce_napaden` (`$fit`, `$se.fit`, `$residual.scale`) left. Right: a box on what `type = "response"` and `se.fit = TRUE` do; fragment: the result is a list, `$fit` holds the probabilities of the three stems and `$se.fit` their standard errors, picked with `$`; fragment: how do you get a 95% interval from an estimate and its standard error? (recap of L04, answered on slide 34). Speaker note: `$fit` repeats the probabilities of slide 32; `$residual.scale` is not needed for the logistic model. |
| 34 | Predictions with intervals, answers slide 2 | Jak pravděpodobné je napadení kmene o průměru 20, 30 a 40 cm? | Visible interval code (`vec_odhad - 1.96 * vec_se`, `vec_odhad + 1.96 * vec_se`) (revision 3); the `predict()` call moved to slide 33 in revision 4. Right: interval = odhad ± 1,96 × standardní chyba, where 1,96 is the more precise version of „asi 2“ from the lesson on uncertainty; fragment: the table of probabilities with 95% intervals (3,0 %, 14,4 %, 47,3 %; inline); fragment: the 40 cm stem is about 16 times more likely to be infected than the 20 cm stem (inline); compare with your choice on slide 2. |
| 35 | Interpretation, equal steps | Stejných 10 cm, jiný přírůstek pravděpodobnosti | The skripta staircase figure (`plot_model_steps()`) on two scales: equal steps on the linear-predictor scale, unequal steps on the probability scale (+11 and +33 percentage points; inline). `.takeaway-strip`: on the probability scale the effect of 1 cm is not one number, so we read predictions at chosen diameters. |
| 36 | Band (anchor graph returns) | Křivka s pásem spolehlivosti | The anchor graph with the purple S-curve and its 95% band. Panel „Pás spolehlivosti: stejný postup jako pro tři kmeny“ (revision 3): `predict()` with `type = "response"` and `se.fit = TRUE` over a sequence of diameters; limits = odhad ± 1,96 × standardní chyba; 1,96 is the more precise „asi 2“ of the lesson on uncertainty and bounds the middle 95 % of the normal distribution. Fragment: the band is narrow among the many thin stems and wide among the few thick ones. Speaker note: `interval` does not work for `glm()`, `confint()` gives intervals for coefficients only, and `emmeans` would give slightly asymmetric intervals that differ from the skripta (decision of 2026-12-09: keep ± 1,96 × se.fit). |
| 37 | Extrapolation, quick question | Kde křivka končí a kde začínají domněnky? | The S-curve continued as a dashed line beyond 48 cm. Quick question: what probability would the model give a 60 cm stem, and do we know? Fragment: only 17 stems are 40 cm or thicker (inline); the upper half of the S is the shape of the model, not data. |
| 38 | Reading the output table (**optional**) | Co ukazuje tabulka koeficientů? | `summary()` excerpt (coefficient block only). Read as in the lesson on testing: estimate, standard error, `z value`, p. One line: z instead of t, because the binomial model has no separate residual SD. The sign and p are readable directly; the size of the effect is read through predictions. Speaker note: odds and the odds ratio are an optional box in the skripta. |
| 39 | Spine return (mid-lecture) | Co už o ochmetu víme? | `.box-question` repeats the title question. Left `.panel-result`: the probability of infection rises steeply with stem diameter, from about 3 % at 20 cm to about 47 % at 40 cm (inline, with intervals). Right `.panel-question`: how many mistletoes grow on an infected stem, and does the neighbourhood matter? |
| 40 | Section divider | Kolik ochmetů roste na kmeni? | Minimal H1. |
| 41 | Count distribution, prompt | Na většině kmenů neroste žádný ochmet | Bar plot of the count table (919 zeros; inline), lower since revision 4. Prompt: what happens to the spread of counts as their mean grows? Fragment: mean and variance by diameter class in a table (inline) and, at the same click (revision 4), a line chart of the class mean (grey) and variance (orange) under the bar plot; both grow together. Speaker note: from the 20–26 cm class upwards the variance exceeds the mean (`stopifnot()` check); not revealed before the model check. |
| 42 | Expected count named (revision 3) | Kolik keřů čekáme na kmeni dané tloušťky? | Bars of the mean count per diameter class (the column „Průměr počtu“ of slide 41), the three teaching classes in orange (0,06, 0,30 and 0,71; inline). Fragments: the class mean says how many shrubs a stem of this diameter carries on average; box: the count expected on average on a stem of this diameter is the expected count, written μ (read „mí“), and the class mean only estimates it; parallel: for infection the same role was played by the probability of infection, the mean of zeros and ones. |
| 43 | Concept naming with figure | Jak se rozptylují počty kolem očekávaného počtu? | The skripta Poisson bars for the three teaching classes, with μ from slide 42 (inline). Counts of single stems scatter around the expected count μ: the height of a bar is the probability that a stem carries exactly that many shrubs; „Poissonovo rozdělení“. Box: its variance equals μ, so the counts spread more as the expected count grows (revision 3); it ends with a pointer: whether this holds for mistletoe is checked with the model (slide 57; 2026-12-09). Revision 4: each panel has a purple segment μ ± SD above the bars, with SD = √μ, so the segment lengthens as μ grows; the box says that the SD is therefore √μ. Speaker note: the left end of the segment reaches slightly below zero, because the SD is a summary, not a range of possible counts. Link back to the right panel of slide 12. (Speaker note on the `rpois()` task of the previous lesson removed on 2026-12-09: the L10 exercise has no such task.) |
| 44 | Prediction and reveal | Co udělá přímka s počty? | Quick vote with visible `lm(pocet_ochmetu ~ dbh_cm)`: will the line give negative counts? Fragment 1: yes, for 160 stems (inline). Fragment 2: the residual plot fans out (heteroskedasticita). The same failure as on slide 18. |
| 45 | Callback to the islands, quick question | Pomůže logaritmus počtů jako u ostrovů? | Question: in the previous lesson we logged the species counts. Why not log the mistletoe counts? Fragment: 919 stems have 0, and log(0) does not exist; the islands had no zero. The speaker note leads to the square root on slide 46 (revision 3). |
| 46 | Square root on counts with zeros (revision 3) | A co odmocnina, která si s nulou poradí? | Visible `lm(formula = sqrt(pocet_ochmetu) ~ dbh_cm, data = data_ochmet)`. Question: in the previous lesson sqrt(0) = 0 made the square root suitable for smaller counts with zeros; will it help here? Fragments, the figure with the first one: the line drops below zero for 160 stems up to 18 cm, but a square root cannot be negative; 919 of 1 015 stems have zero and its root is zero again, so the heap of equal values stays and the residuals will not be normal (inline; `stopifnot()` checks). Right: the line on the square-root scale with the negative region shaded, and the residual histogram (narrow heap, long right tail). Takeaway: transforming the data does not help; for counts with many zeros the model must change, as for infection (as the previous lesson announced). Speaker note: skip together with slide 45 when late. |
| 47 | Concept: log link for counts (two scales) | Logaritmujeme očekávaný počet, ne data | The skripta two-scale Poisson figure: a purple straight line for log(μ) left, an exponential curve on the count scale right. The data stay as they are; the logarithm is applied to the expected count, which is always positive, so zeros do not matter. `.box-warning` in one line: logaritmus dat (minulá lekce) versus logaritmus očekávaného počtu (Poissonův model). |
| 48 | Fitting | Poissonův model v R | Visible `glm(formula = pocet_ochmetu ~ dbh_cm, family = poisson, data = data_ochmet)` left; `coef()` output right (slope 0,151; inline). The same call as on slide 27, only `family` changes. |
| 49 | Prediction vote, then the multiplier | O kolik procent víc ochmetů čekáme na kmeni tlustším o 1 cm? | Evidence card: slope 0,151 on the scale of log(μ). Four equal cards, written as expressions instead of computed values (revision 3): o 0,151 ochmetu víc; o 0,151 × 100 % víc; o (exp(0,151) − 1) × 100 % víc; 0,151krát víc. Show of hands. Fragment: `exp(0,151)` = 1,163, so +16 % per cm, 95% interval from `exp(confint())` (inline). Callback: the same rule as for the islands (Q1 on slide 4): on a log scale the slope becomes a multiplier. The four cards form one 2 × 2 grid (revision 3). |
| 50 | Misconception MCQ, partner convince; figure A3 | Kolikrát víc ochmetů čekáme na kmeni tlustším o 10 cm? | Left (revision 3): the visible `exp(x = coef(object = mod_pocet))` with its output and a card: slope 0,151; exp(0,151) = 1,163 is the multiplier per cm. Options as expressions (revision 3): A: 1 + 10 × 0,163; B: 1,163¹⁰; C: 10 × 1,163; D: 1,163. Partner convince, then circle B. Fragment, figure A3 (revision 1): two staircases over ten 1 cm steps, purple bars multiplying by 1,163 each step against grey bars adding 16 % each step; caption 1,163¹⁰ = exp(10 × 0,151) = 4,54 (inline): per-cm multipliers multiply, they do not add. |
| 51 | Predictions with band | Kolik ochmetů čekáme na kmeni o průměru 20, 30 a 40 cm? | The skripta figure: jittered counts, class means, the purple curve and its band. Fragment: 0,05, 0,23 and 1,06 mistletoes per stem, read as about 5, 23 and 106 per 100 stems (inline). One line (revision 3, wording of 2026-12-09): the model gives μ for every diameter along a smooth curve; the class means of slide 42 scatter randomly around it. |
| 52 | Section divider | Odpovídá model datům? | Minimal H1. |
| 53 | Familiar checks do not apply; what replaces them | Proč u těchto modelů nekontrolujeme normalitu residuí? | Small copy of the slide 12 panels. Quick question: should the residuals of a model for 0/1 or for counts look normal? Fragment: no, the response is not normal by design. Three questions replace the familiar checks: Sedí odhady na pozorované podíly a počty? Je rozptyl takový, jaký model čeká? Neřídí výsledek jeden kmen? |
| 54 | Binary fit check (anchor graph returns) | Sedí očekávané podíly napadených kmenů? | The skripta observed-versus-expected figure by equal classes (orange observed, purple expected). Pair: is there an arch, as in the tree residuals two lessons ago? Fragment (revision 3, on the share scale only): one middle class lies above the expected share and the others slightly below; the largest gap is the thickest class, which has only 12 stems (inline). Takeaway: a weak arc only, no systematic problem. |
| 55 | Binary fit check, observed against expected (revision 3) | Stejná data, jiné osy: pozorované proti očekávaným podílům | The classes of slide 54 on new axes: expected share (x) against observed share (y), the dashed line of agreement („čára shody“), orange points for the observed share of each class, labelled with class and n on the side away from the line (the two thinnest classes, below 5 %, unlabelled), and the regions above and below the line named. Question: where would the points lie if the model fitted exactly? Fragments: on the line; above means more infected stems than the model expects, below fewer; the points lie close to the line, except the thickest class, which has only 12 stems (inline; `stopifnot()` checks). |
| 56 | Poisson probabilities for one stem (revision 3) | S jakou pravděpodobností ponese kmen 0, 1, 2 nebo víc keřů? | Purple bars of the Poisson probabilities of 0, 1, 2 and 3+ shrubs for a 30 cm stem with μ = 0,23 (model value, said on the slide; inline). Text: the model gives each stem its expected count μ; the Poisson distribution turns μ into the probabilities of 0, 1, 2 and 3+ shrubs; out of 100 such stems about 79 carry none, 19 one shrub and 2 two shrubs. Takeaway: every stem has its own μ; summing the probabilities over all 1 015 stems gives the expected numbers of stems with 0, 1, 2 and 3+ shrubs. |
| 57 | Prediction, then reveal | Kolik kmenů s jedním, dvěma a více ochmety model očekává? | Question (revision 3): where does the model expect more stems than there are? Three equal cards: kmeny bez ochmetu; kmeny s jedním keřem; kmeny se třemi a více keři. Fragment (revision 3), replacing the difference figure: grey observed and purple expected numbers of stems in two panels with their own y-axes (without mistletoe; with 1, 2 and 3+ shrubs), and the text: only 58 stems carry one shrub where the model expects 119, and 21 carry three or more where it expects 5 (inline); mistletoe either does not grow at all or grows in clumps: the counts spread more than the Poisson model allows (2026-12-09). Second click: B circled. Speaker note: of the offered options only B; for two shrubs observation and model differ by less than one stem (checked). |
| ~~47~~ removed in revision 2 | Overdispersion named; line-up S1 | Rozptylují se počty víc, než Poissonův model připouští? | Line-up S1 (revision 1) first: eight small panels of variance against mean by diameter class, seven simulated from the fitted Poisson model (`rpois()` at the fitted means, `set.seed(900723)`) and one from the real data in a random position. Prompt: which panel is the real data? Fragment: the real panel is marked; its points lie above the dashed line variance = mean, while the simulated ones scatter around it. Footer „simulace z modelu“. Then the skripta variance-against-mean figure for the real data. Fragment 1: the dispersion ratio from the visible one-line calculation (1,67; inline); a Poisson model expects about 1. Name „nadměrný rozptyl“. Fragment 2: `.box-rule` „Jak číst disperzní podíl“ in short form (near 1 fine, much larger serious; no hard threshold). |
| 58 | Interpretation with metaphor (G3) | Proč ochmet roste ve shlucích? | G3 (mistle thrush feeding on a fruiting mistletoe and leaving seeds in the same crown) left. Right: a possible mechanism, labelled as such (birds return to fruiting shrubs, an infected branch spreads further). Fragment (revision 2): the bridge to the distance predictor („Šíří-li se ochmet od napadených kmenů, měl by být častější blízko nich.“). Fallback without G3: the observed-versus-expected count figure of slide 57 (revision 3). |
| ~~49~~ removed in revision 2 | L10 promise fulfilled (**optional**) | Jak by Poissonův model popsal počty druhů na Galapágách? | Two compact cards: the L10 power law (exponent 0,389, 95% interval 0,30–0,47) versus the Poisson model (0,338, interval much narrower; inline). Fragment: dispersion ratio about 23 (inline), so the narrow interval is far too optimistic; for the islands the log route of the previous lesson was reasonable. |
| 59 | Influential stems (**optional**) | Ovlivňuje některý kmen model výrazně? | Cook's distance plot for the Poisson model with the 4/n line. Fragment: the largest value belongs to the thickest stem (48 cm, no mistletoe); without it `exp(b)` changes from 1,163 to 1,173 (inline); nothing changes in substance. With 1 015 stems the 4/n line flags many stems; it is a pointer, not a rule, and stems are never deleted. |
| 60 | Section divider | Záleží i na vzdálenosti od napadeného kmene? | Minimal H1. Speaker note (revision 4): the whole part (60–66) can be skipped when time is short, continuing at slides 67–68 with one spoken sentence on the distance effect and a pointer to the skripta and the practical for the AIC comparison. |
| 61 | Prediction, then evidence | Jak daleko je to k nejbližšímu napadenému kmeni? | Question first: do stems close to an infected stem have a higher chance of infection? Show of hands. Fragment: the skripta share-by-distance figure on a log axis (46 % below 1 m, a few percent further away; inline). One line: log distance, because multiples matter (previous lesson). Fragment: correlation with DBH only −0,12 (inline), so the two predictors do not stand in for each other. |
| 62 | Prediction vote, then AIC table | Který model popisuje napadení nejlépe? | Four equal cards: jen průměr kmene; jen vzdálenost; průměr + vzdálenost; průměr × vzdálenost (interakce). Vote. Fragment: AIC/ΔAIC table with the null model (inline). The additive model wins; the interaction is only 0,7 worse, so the simpler model is kept. Same response and same stems, as in the lesson on model selection. |
| 63 | Conditional reading | Co říká každý prediktor při stejné hodnotě toho druhého? | The skripta figure: probability against distance for two diameters. Fragment: at 30 cm about 32 % at 1 m versus about 5 % at 16 m (inline). `.box-warning` in one line: association, not cause. |
| 64 | Prediction vote, then AIC table | Vybere počet ochmetů stejný model? | Cards: ano, aditivní model; ne, model s interakcí. Show of hands. Fragment: AIC table for counts; the interaction wins clearly (ΔAIC of the additive model 9,6; inline). Takeaway: AIC compares models only within one response. Speaker note (2026-12-10): the clumping of the counts (nadměrný rozptyl) pushes AIC towards complex models, but the interaction stays clear after the correction used in the skripta (z value from 3,4 to 2,7; inline, checked); overdispersion is named only in this note. |
| 65 | Interaction read through slopes | Klesá počet ochmetů se vzdáleností u tenkých i tlustých kmenů stejně? | The skripta figure: expected count against distance for 20, 30 and 40 cm on log axes. Pair: on which stems does the count fall most steeply? Fragment: per doubling of distance × 0,50, × 0,65 and × 0,84 (inline, with intervals). Read as the tree-volume interaction three lessons ago. |
| 66 | Interpretation with metaphor (G4) | Proč se počet ochmetů na tlustých kmenech se vzdáleností mění méně? | G4 (a mistle thrush perching in a large crown far from other infected stems, next to a thin stem with a small crown) left. Right, labelled as a hypothesis: on thin stems mistletoe appears almost only right next to an infected neighbour; large crowns may attract birds from farther away. Few thick stems lie close to infected ones, so the 40 cm curve is the least certain. `.takeaway-strip`: whether a stem is infected and how many mistletoes it carries are two questions, and they can need two models. |
| 67 | Section divider | Co víme o ochmetu na dubech? | Minimal H1. |
| 68 | Silent write, then pair | Napište závěr o ochmetu dvěma větami | Evidence card (inline): predictions at 20 and 40 cm with intervals for both responses (probability of infection; shrubs per 100 stems), and the distance effect for a 30 cm stem (nearest infected stem at 1 m against 16 m). Sentence stems: „Pravděpodobnost napadení i očekávaný počet ochmetů …“ and „Hlavním omezením je …“. 40 s, then compare with a neighbour. Speaker note (revision 4): if the distance part was skipped, the distance line of the card is mentioned briefly as a result from the skripta. |
| 69 | Spine answer | Na kterých dubech ochmet roste? | `.box-result` (inline): infection and expected counts rise steeply with stem diameter; stems near an infected stem are more often infected, and thin ones carry clearly more mistletoes there. Limitations: one stand and observational data; stems of multi-stem trees, 32 % of infected stems have another infected stem within 1 m, against 4 % of the others (inline); clumping of mistletoe, which the Poisson model does not capture, so its intervals for counts are probably too narrow (2026-12-09). Callback to slide 2. Speaker note (revision 4): if the distance part was skipped, the sentence on stems near an infected stem is given as a result from the skripta. |
| 70 | Rule synthesis | Jak vybrat model podle odezvy | `.box-rule` table: odezva → rozdělení → `family` → link funkce → jak číst výsledek (lm: units; binomial: predicted probabilities; Poisson: `exp(b)` multipliers) → co kontrolovat. Fragment: when `lm()` or a logarithm of the data is still reasonable: large counts without zeros and with roughly constant spread. Speaker note (revision 4): if the distance part was skipped, AIC is mentioned only generally, as a link to the lesson on model selection. |
| 71 | Key-ideas summary | Co si odnést | Five one-line takeaways from the skripta summary, with semantic highlights. Speaker note (revision 4): if the distance part was skipped, the last point (two models for two responses) is mentioned briefly as a result from the skripta. |
| 72 | Closing question and next-lesson bridge (G5) | Jsou kmeny jednoho stromu nezávislá pozorování? | G5 (a multi-stem coppice oak with several stems on one old stump, mistletoe on two neighbouring stems) left. Right: the former coppice, the close infected neighbours from slide 69, and a table without a tree ID. Pairs: what does one row describe, and are two stems from one stump two independent answers? Do not answer; the next lesson takes this up. |

### Planned totals

72 visible slides after revision 4 (71 after revision 3, 61 after revision 2, 63 in the approved revision 1; the rows of the two slides removed in revision 2 stay in the map, struck through):

- 6 H1 dividers (8, 14, 40, 52, 60, 67), matching the six skripta parts;
- 4 PollsLive slides (3–6);
- 1 blank-heading MCQ (20);
- 2 repeated headings (21–22 and 28–30);
- 3 optional slides (19, 38, 59); without them the deck has 69 slides;
- 5 in-deck illustrations (G1 on 9, G2 on 23, G3 on 58, G4 on 66, G5 on 72) and the title image (1);
- 1 photograph (2, from the skripta).
- 1 skippable section: the distance part (60–66) stays in the deck and can be skipped live when time is short (decision of 2026-12-10); its speaker notes say where to continue.

### Revision 1 (approved 2026-12-02)

The visuals A1, A2, A3 and S1 from the brainstorm below are worked into slides 22, 23, 41 and 47. The slide count and headings are unchanged. A1 and A2 are animations built as in earlier decks. Frames are drawn with `ggplot2` and joined with `magick::image_animate()`, as in L03 (`R/Functions/save_local_gif.R`) and L04. `magick` is already in the L11 lockfile, so no new package is needed. No lesson uses `gganimate`; this corrects a statement made in the chat on 2026-12-02. The PDF shows each animation's static final frame.

### Visual brainstorm (2026-12-02)

A read-only subagent brainstormed visuals and searched the web for them; model Sonnet, because idea generation with web search needs a capable general model but not the premium one. Its full report was written to the session scratchpad (`l11_visual_ideas.md`), outside the repository.

- **Method:** it read the course inspiration hub, this story map, the GIF rules in `presentation.md` and `presentation-visual-rhythm.md`, and the skripta figure labels. It ran three web searches and opened two pages, which were used as inspiration only:
  - a sigmoid explorer (CC BY-NC-SA 4.0; no code or image reused);
  - a blog post animating Poisson bars (no licence stated; nothing reused).
- **Adopted:**
  - A1, points mapped from the line onto the S-curve;
  - A2, simulated yes/no draws accumulating;
  - A3, multiplying versus adding staircases;
  - S1, the overdispersion line-up.
- **If time allows:**
  - Poisson bars shifting as μ grows (slide 35);
  - a tangent sliding along the S-curve (slide 28);
  - refits on thin stems only (slide 30).
- **Skipped:**
  - bootstrap curves building the band (L04 does not teach the bootstrap, checked in L04);
  - a continuous interaction sweep;
  - an animated binning of the anchor graph.
- All adopted visuals are built from the mistletoe model or from a labelled simulation from it. Simulated points never use the grey of data.

## Knowledge-state ledger

Concept blocks are grouped by the planned section dividers. Read each row as the state before and after its slides. Slide ranges follow the 72-slide numbering of revision 4 (2026-12-10).

| Concept block | May assume before | Introduced or earned here | Must not assume yet | Evidence or experience |
|---|---|---|---|---|
| 1 — Hook, retrieval, outcomes (1–7) | Parasitic plants and bird dispersal (biology); L10: power law and multiples on log axes, z-score versus logarithm, residual plots and their limits; the L10 limitation "the species number is a count". | The lesson question; a personal guess about probability by thickness; retrieved L10 ideas. | Any GLM vocabulary; the mistletoe data. | Photo, vote, three L10 evidence-reading questions. |
| 2 — Part A: data and response types (8–13) | `read.csv()`, `str()`, missing values, jednotka pozorování (L00–L02); `table()`, mean (L01–L02); normal distribution as the residual reference (L10); variable types (L01). | The plot and sampling; the stem as the unit; mean of 0/1 = share; three response types by how they scatter. | Distribution names; links; fitting. | Visible code and output; three-panel figure; six scenarios. |
| 3 — Part B: first view and the failing line (14–20) | Group comparison plots and median (L01, L06); binning (L01); `lm()`, slope, residual plot and histogram (L03, L10); the L10 log route; quadratic term (L10). | Infected stems are thicker; the share rises faster among thick stems and stays in 0–1; the line gives impossible probabilities; transforming the data cannot fix 0/1. | The S-curve as a model; the term link funkce. | Violin plot, anchor graph, line, residuals, MCQ. |
| 4 — Part B: link and logistic model (21–27) | Block 3; β notation (L06–L10). | lineární prediktor, link funkce, logit, the logistic S-curve; binomické (Bernoulliho) rozdělení as yes/no draws; `glm()`, `family = binomial`, GLM; the full `summary()` output of a `glm()`, read for `Call` and `Estimate` (revision 4); `lm()` as `family = gaussian`. | Odds as the main reading; what `z value`, deviance, the dispersion parameter and Fisher scoring in the full `summary()` mean (z comes on the optional slide 38, the rest only in the skripta; revision 4). | Two-scale figure in two steps; G2 figure; visible code. |
| 5 — Part B: reading the model (28–38) | Block 4; `exp()` (L10); `predict(newdata)`, confidence intervals and the critical value close to 2 (L04); extrapolation (L03–L04); `summary()` columns and p-values (L03–L05). | Linear predictor → probability by hand; `predict()` without `type` returns the linear predictor, `type = "response"` the probability; `se.fit = TRUE` returns a list with `$fit` and `$se.fit` (revision 4); predictions with intervals, with 1,96 as the more precise version of „asi 2“ from L04; the effect on the probability scale is not one number; the band recipe with `se.fit`; the S beyond the data is model shape; z instead of t. | Counts. | Path figure, calculation, table, staircase, band, dashed extrapolation. |
| 6 — Spine return (39) | Blocks 2–5. | What the logistic model has answered; the open question about counts and neighbourhood. | — | Two panels. |
| 7 — Part C: counts and the Poisson idea (40–47) | Block 2 (count panel); mean and variance (L01); skewness and the L10 log route; the L10 rule box on the logarithm and the square root (square root for smaller counts with zeros, better models for counts with many zeros); heteroskedasticita (L03, L10); blocks 3–4. | Mean and variance rise together (table and line chart, revision 4); očekávaný počet μ, estimated first by the class mean; Poissonovo rozdělení, whose variance equals μ, so its SD is √μ (segment μ ± SD, revision 4) (whether this holds for mistletoe is left to the model check); the line fails for counts too; log(0) blocks the data route; the square root keeps the zeros as one heap and gives negative fitted values; the logarithm of μ instead of the data. | `exp(b)` for counts. | Bar plot, class table, class-mean bars, Poisson bars, `lm()` reveal, square-root line, two-scale figure. |
| 8 — Part C: fitting and reading (48–51) | Block 7; the L10 rule "on log axes the slope becomes a multiplier" (retrieved in Q1); blocks 4–5. | `family = poisson`; `exp(b)` and `exp(confint())` as a percentage per cm; multipliers multiply over 10 cm; expected counts with a band, per 100 stems. | — | Visible code, vote, MCQ, figure. |
| 9 — Part D: model checks (52–59) | Normality checks (L03, L10); arch in tree residuals (L09–L10); blocks 2, 5, 7–8; Cook's distance and 4/n (L03, L05, L09); L10 power law and its interval. | Why normality checks have no reference here; observed versus expected shares, also against the line of agreement; Poisson probabilities of 0, 1, 2 and 3+ shrubs for one stem, summed over all stems; observed versus expected count frequencies; clumping: the counts spread more than the Poisson model allows (slide 57, which answers the pointer on slide 43); Cook's distance on `glm()` (optional). | The terms nadměrný rozptyl and dispersion ratio, and other count models (not taught in the deck). | Figures, line of agreement, one-stem probabilities, prediction cards, G3. |
| 10 — Part E: distance and model choice (60–66) | Log scale (L10); correlation of predictors (L07); AIC and ΔAIC (L09); interaction read through slopes (L08); conditional coefficients (L07); association versus cause (L02); blocks 5, 8, 9. | Distance effect concentrated near infected stems; additive model for infection; interaction for counts; per-doubling multipliers; two questions, two models (hypothesis labelled). | The stems-of-one-tree caveat (slide 69). | Votes, AIC tables, curves, G4. |
| 11 — Close (67–72) | All blocks. | A cautious conclusion on the response scale with limitations, among them that the Poisson intervals for counts are probably too narrow because of the clumping earned in block 9 (stated on slide 69, explained in its speaker note); the rule "model podle odezvy"; an open question about independence of stems. | The answer to the closing question (next lesson). | Silent write, result box, rule table, G5. |

### PollsLive retrieval-block knowledge state

| Question | Students may assume | Evidence on screen | Must not assume |
|---|---|---|---|
| Q1 | L10 power law; slope on log axes as an exponent. | L10 coefficient table of Mocninný vztah. | Any L11 idea, including `exp(b)` for counts (it comes on slide 49). |
| Q2 | L10 z-score and logarithm; box plot (L01). | L10 box plot of mammal body mass in kilograms. | — |
| Q3 | L10 residual plots, histogram and Q–Q plot; L03 note that residual plots cannot see groups. | L10 diagnostic panels of Mocninný vztah. | Any statement about hierarchical models. |

## PollsLive retrieval proposal

The three questions were approved for the L11 slot on 2026-10-22 and revised on 2026-10-23 (Ondřej Mottl; key C–B–A). At that time the L11 slot held the hierarchical lesson, which now lives in the L12 repository. The questions retrieve only L10, so their content does not depend on what L11 teaches. Per `.ai/authoring/pollslive.md`, this lesson still needs its own approval of the integration map and of keeping the exact questions.

### Integration map

- Placement: slides 3–6, after the hook (slide 2) and before `Výsledky učení` (slide 7), via `{{< include ../pollslive/generated/active.qmd >}}`. The skripta has no previous-lesson section (author decision, 2026-11-16), so the block replaces nothing.
- Retrieves: approved and released L10 material. Q1 covers the multiplicative reading of the power-law exponent, Q2 scale versus shape, Q3 what residual plots cannot show.
- Spoken bridge after Q3 (new, replaces the hierarchy bridge of the old L11): L10 left two open points about the islands. Independence is the topic of the next lesson; the species number being a count is today's topic.
- Forward links inside the deck: Q1 returns on slide 40 (slope as a multiplier) and Q3's limitation returns on slide 63 (the stems of one tree).
- Scheduled lecture: 2026-12-14 (`_pollslive` activation manifest, L11 row, still disabled and unpinned).

### Exact questions

Unchanged from the approved definition on `L12` branch `lesson/l12-presentation` (`pollslive/quiz.json`, last changed in `00611a6`, 2026-10-23): lesson `L11`, `retrievesLesson` `L10`, lecture date 2026-12-14.

1. **Q1** `stokrat-vetsi-ostrov`: „Kterým výpočtem zjistíte podle modelu Mocninný vztah, kolikrát víc druhů má ostrov stokrát větší?“ Correct: C, `sto-na-sklon`.
2. **Q2** `savci-z-skore`: correct B, `stejne-jedenact`.
3. **Q3** `co-residua-neukazou`: „Grafy residuí modelu Mocninný vztah neukazují žádný zřetelný problém. Co z nich přesto poznat nemůžeme?“ Correct: A, `nezavislost-ostrovu`.

Options, explanations, evidence images, alt texts and provenance stay byte-identical. That keeps the input checksum of the already registered poll unchanged.

### Correct-answer balance

The key C–B–A is unchanged and was balanced against L02–L10 on 2026-10-22: before L11, A 7, B 6, C 7, D 7. With L11 the totals are A 8, B 7, C 8, D 7. Recheck on 2026-12-03 against `quiz.json` on `main` of L02–L10 (keys L02 B–C–A, L03 A–D–C, L04 C–A–D, L05 B–D–A, L06 A–B–D, L07 D–B–C, L08 C–A–B, L09 D–A–C, L10 D–C–B):

| With L11 (30 questions) | A | B | C | D |
|---|---|---|---|---|
| Q1 | 2 | 2 | 3 | 3 |
| Q2 | 3 | 3 | 2 | 2 |
| Q3 | 3 | 2 | 3 | 2 |
| Total | 8 (27 %) | 7 (23 %) | 8 (27 %) | 7 (23 %) |

No position repeats within the L11 key, and no option dominates any question position.

### Adapter and evidence plan (after approval)

- Copy from L12 branch `lesson/l12-presentation`, unchanged:
  - `pollslive/quiz.json`, `pollslive/config.json` and `pollslive/assets/` (three PNG files);
  - `R/render_pollslive_assets.R`, `R/verify_pollslive_assets.R` and `R/prepare_pollslive_quiz.R`;
  - `pollslive/validate.mjs`, `pollslive/.gitignore` and `.github/workflows/pollslive.yml`.
- Check that the client pin is the immutable `v1.0.0` commit. Check that the validator rejects three identical correct positions.
- `data/druhy_galapagy.csv` is already in L11 (an unchanged copy of the L10 file), so the asset script needs no new data.
- The deck can be built and rendered offline before then. Synchronized rendering needs the PollsLive lesson-reader GitHub App to have read access to the new `L11` repository. The Stage 0 record lists this as setup item 6, pending; whether it has been done since was not checked. It is Ondřej's action.

## Active-learning cadence

| Slides | Interaction | Form |
|---|---|---|
| 2 | Personal prediction about 20 versus 40 cm | Vote cards, show of hands |
| 3–6 | Three L10 retrieval questions | PollsLive |
| 10–11 | What one row describes; the mean of 0/1 | Quick questions |
| 13 | Classify six responses | Pairs, scenario grid |
| 15 | Which model would answer whether infected stems are thicker, and what is its response | Pairs (revision 4) |
| 16 | Describe the share along DBH | Think–pair–share |
| 17 | What the line gives thin stems | Vote with visible code |
| 20 | How to repair the line | Blank-heading MCQ, partner convince |
| 23–25 | Will a stem with 47 % be infected; which coin is most like an ordinary coin; does the share of many draws match exactly | Quick questions (revision 3) |
| 31 | Probability for 40 cm | Pairs with calculator |
| 32 | Can these numbers be probabilities? | Quick question (revision 3) |
| 33 | How to get a 95% interval from an estimate and its standard error | Quick question (revision 4) |
| 37 | Probability for 60 cm | Quick question |
| 41 | Spread as the mean grows | Prompt |
| 44–46 | Line on counts; why not log the counts; does the square root help | Quick vote and questions |
| 49–50 | Reading the slope; 10 cm multiplier | Vote, then MCQ with partner convince |
| 53–55 | Should residuals be normal; is there an arch; where the points would lie on a perfect fit | Quick questions, pairs |
| 57 | Where the Poisson model misses most | Prediction cards |
| 61–65 | Distance effect; which model wins (twice); steepest decline | Votes and pairs |
| 68 | Conclusion in two sentences | Silent write, then pair |
| 72 | Are stems of one tree independent? | Pairs, left open |

No stretch is longer than about 8 content slides without an interaction (the longest after revision 4 is 26–30).

## Visual vocabulary (planned)

- **Semantic colours** as in the skripta: grey data, purple model, orange focus (observed class shares and the current contrast). Infected and non-infected stems keep their own skripta colours on the violin plot only.
- **Text highlights:** `.text-hgl-indigo_velvet` for model quantities and the linear-predictor scale; `.text-hgl-orange` for the current contrast or question; `.text-hgl-graphite` for observed data.
- **Two-scale cue:** every two-scale figure (slides 21–22, 28–30, 35, 47) labels the left panel „škála lineárního prediktoru“ and the right „škála pravděpodobnosti“ or „škála počtu“. The same labels appear in text highlights.
- **Anchor graph:** jittered 0/1 stems with orange class shares (slide 16). It returns with the line (18), the S-curve (22), the coins on the curve (24), the band (36) and the observed-versus-expected check (54, and on new axes 55).
- **Interaction cue:** vote cards with equal styling for predictions; one blank-heading MCQ (20); `.panel-olive` for pair tasks.
- **Teaching diameters:** 20, 30 and 40 cm, always in the same order and with the same tints of the model colour (skripta convention), on slides 2, 23–25, 32–34, 51, 65 and 68.
- **Simulated values** (A2; S1 was removed in revision 2) use light hollow points or panels with a „simulace z modelu“ label, never the grey of data.
- No `·` separators in student text; vote options are separate cards.

## Generated illustration plan

### Shared visual language

Warm storybook natural-history watercolour and gouache with gentle academic humour and natural anatomy. Recurring characters: the mistle thrush (*Turdus viscivorus*), sessile oaks with yellow-brown mistletoe clumps in winter, and one field ecologist. `_brand` palette as accents; grey for context, purple and graphite for structure, orange only as a small focus accent. No text, numbers, letters, axes, charts, logos or watermarks. Reference assets: the skripta photo (`Learning_materials/images/ochmet_dub_zima.jpg`, CC BY-SA 4.0) for the look of the mistletoe; L08 `krabi_titulni_ilustrace.png` and L10 `ostrovy_titulni.png` for composition, painterly style and transparency only.

### In-deck series

| Id | Slide | File | Teaching role | Prompt sketch |
|---|---|---|---|---|
| G1 | 9 | `ochmet_pocitani_dalekohledem.png` | How the data were collected: counting mistletoe clumps with binoculars in winter, one stem at a time. | A field ecologist in a winter coat looks up through binoculars at leafless oak stems on a slope; several stems rise from one old stump; yellow-brown mistletoe clumps in some crowns; a notebook in hand. |
| G2 | 23 | `ochmet_nevyvazene_mince.png` | Each stem is a yes/no draw with its own probability. | Above a thin and a thick oak stem hang two large coins, one tilted towards the bare side and one towards a side with a mistletoe sprig; a mistle thrush watches from a branch. |
| G3 | 58 | `ochmet_drozd_shluky.png` | A possible mechanism of clumping: birds return to fruiting mistletoe and leave seeds in the same crown. | A mistle thrush eating yellow mistletoe berries in an oak crown, sticky seeds on nearby twigs, several clumps close together in one crown and none in the neighbouring crown. |
| G4 | 66 | `ochmet_velka_koruna.png` | The labelled hypothesis for the interaction: large crowns may attract birds from farther away. | A wide oak crown with a perching thrush and a flight path from far away, next to a slender oak with a small crown near an infected neighbour. |
| G5 | 72 | `ochmet_parezina.png` | Bridge to the next lesson: stems of one tree are not separate trees. | A multi-stem coppice oak, four stems from one old stump, mistletoe on two neighbouring stems; a thrush on the stump; a hint of a numbered tag on each stem without legible numbers. |

### T — title image `ochmet_titulni.png` (slide 1)

A 3:4 portrait PNG with transparency, composed tall and compact. Lower foreground: the field ecologist with binoculars and a mistle thrush on a stump. Upper half: winter oak crowns with mistletoe clumps rising behind them. It is generated after G1–G5 exist and uses them as references, together with the skripta photo.

### Generation route and boundary

Every image is recorded in `Presentation/Materials/GENERATED_IMAGES.md` with its slide, teaching role, exact prompt, Czech alt text, status and provenance. Planned slides get reserved slots through the lesson helper, so the deck is complete without the generated files. The images are generated by Ondřej or on his request; no image is generated before this plan is approved.

## Story-map audits before human approval

- **Heading strip:** read alone, the headings run as follows:
  - which oaks carry mistletoe → how much more often on thick stems → what you remember (three L10 questions) → outcomes;
  - mistletoe in Podyjí → a thousand stems → one row is one stem → infected and how many → three response types → which response is it;
  - is the stem infected → are infected stems thicker → how the share changes → what a line does with 0 and 1 → the same data with a line → what the residuals show → (MCQ) → a line that bends into a curve (two steps) → each stem as an uneven coin → the logistic model in R → how a probability comes from the estimates → compute 40 cm → 20, 30 and 40 cm → same 10 cm, different gain → the curve with its band → where the curve ends → the coefficient table → what we know so far;
  - how many mistletoes → most stems have none → how counts scatter around the expected count → what a line does with counts → will a logarithm help as with the islands → we log the expected count, not the data → the Poisson model in R → how many per cent more per cm → how many times more per 10 cm → how many at 20, 30 and 40 cm;
  - does the model fit → why no normality check → do expected shares fit → how many stems with one, two or more → more spread than Poisson allows → why clumps → the Galápagos with Poisson → does one stem steer the model;
  - does distance matter → how far is the nearest infected stem → which model is best for infection → each predictor at a fixed value of the other → does the count pick the same model → does the count fall equally → why less on thick stems;
  - what we know → write a conclusion → which oaks → how to choose a model by the response → key ideas → are stems of one tree independent.
- **Checks on the headings:**
  - No workflow labels, and none of the sequencing words *nejdřív, potom, teď, dnes, znovu, nakonec, teprve*.
  - No heading opens a concept block with a statistical term.
  - „Logistický model v R“ (24) follows the naming of the logistic curve on slide 22.
  - „Poissonův model v R“ (39) follows the naming of Poissonovo rozdělení on slide 35.
  - „očekávaný počet“ (38) follows slide 35.
  - „normalitu residuí“ (44) and „pás spolehlivosti“ (29) are known from earlier lessons.
- **Answer leakage:** prediction slides (2, 17, 36, 40, 46, 52, 53, 55) carry neutral question headings. Slide 18 („Stejná data, ale s přímkou“) names only the new layer. Slide 34 states a data fact shown on the same slide. Slide 38 states the explanation it gives. No illustration sits on a prediction slide or shows a result students are about to estimate.
- **Knowledge state:** checked row by row against the ledger:
  - the PollsLive block uses only L10;
  - slide 12 keeps distribution names off the slide until slides 23 and 35;
  - the stems-of-one-tree caveat waits for slides 60 and 63, as in the skripta (decision h).

## Risks and fixes

- **Length:** 63 slides is long for 90 minutes. Fix: four optional slides (19, 31, 49, 50) marked in speaker notes, and Part C runs faster because it repeats the route of Part B.
- **Visual rhythm:** Parts B and C share the same route (line fails → two scales → fit → predictions). Fix: Part C compresses the failure into one slide with fragments (36) and uses a callback question (37) instead of a second MCQ on the repair.
- **Formula load:** the logistic formula appears only on slide 25 after the numbers, and the Poisson formula only as the left panel label on slide 38.
- **PollsLive:** the App access for L11 is still missing. Fix: build and render offline first, and keep synchronized rendering for after Ondřej adds the access.

## Open choices for the human reviewer

1. **PollsLive questions.** Recommended: keep the three approved questions unchanged and approve the new integration map. They retrieve only L10, and identical inputs keep the registered poll valid. Alternative: replace Q3 with a question about counts, which needs a new approval, new evidence and a re-sync.
2. **Optional slides 19, 31, 49 and 50.** Recommended: keep them as optional slides that can be skipped live, as in L12. Alternative: cut them now, which gives 59 slides.
3. **Galápagos slide (49).** Recommended: keep it optional, because it visibly fulfils the L10 promise about counts and links to Q1. Alternative: speaker note only.
4. **Odds.** Recommended: speaker note on slide 31 only, as in Stage 0 decision D3. Alternative: one optional slide.
5. **Illustration plan (T, G1–G5).** Recommended: approve as written. The mistle thrush and the ecologist are the recurring characters, and every image has a teaching role.

## Visual workflow checks

- Story map completed and explicitly human-approved before full slide copy: [x] (Ondřej Mottl, 2026-12-02)
- Text-light slides (no dense walls): [ ]
- Staged reveal via fragments/incremental: [ ]
- Figures generated locally near slide blocks: [ ]
- Immediate interpretation after key visuals: [ ]
- Interaction cadence present: [ ]

## Slide-role rhythm

- Main interaction slide form used: equal vote cards with show of hands, plus one blank-heading MCQ and two pair tasks with a calculator or silent write.
- Main evidence reveal form used: the anchor graph with one new layer, and two-scale figures in two steps.
- Main interpretation form used: graph plus takeaway, contrasted panels, and illustration plus short text.
- Where the bridge to the next concept happens: slide 38 (spine return), slide 44 (islands callback), slide 52 (what replaces the normality checks) and slide 71 (bridge to the next lesson).

## Stage 4 drafting notes

Drafted on 2026-12-02 by Claude (Claude Code subagent) from the approved story map, the knowledge-state ledger, revision 1 and the merged skripta (`f006f8a`). No Git operation was run.

### What was built

- `Presentation/presentation.qmd` replaces the template gallery with the complete deck: 63 visible slides, in the order and with the exact headings of the story map (6 H1 dividers, PollsLive include after slide 2, blank-heading MCQ on slide 20, repeated heading on 21–22). The approved speaker notes are in RevealJS `.notes` blocks; optional slides 19, 31, 49 and 50 say so in their notes.
- Every data-derived value on the slides, in tables, annotations, alt texts and notes is computed inline from the lesson data or model objects. Teaching inputs are named once: `vec_dbh_predikce` (20, 30, 40 cm), `sirka_tridy_dbh` (7 cm classes), distance classes and distances (skripta values), `dbh_otazka_extrapolace` (60 cm), `dbh_extrapolace_max` (70 cm), A1 and A2 animation inputs, line-up size. The 10 cm step of slides 28 and 41 is `diff(vec_dbh_predikce)[1]`.
- Animations, built as in L03/L04 (ggplot2 frames joined with `magick::image_animate()`, no `gganimate`):
  - A1 (slide 22): 15 stems (every 3 cm, 6–48 cm) move along grey connectors from the line on the linear-predictor scale to the S-curve on the probability scale; about 4 s per cycle.
  - A2 (slide 23): 200 simulated yes/no draws per teaching stem, 5 per frame, light hollow amethyst points, running share as a diamond, model probability as a bar in the teaching-diameter tint; titled „Simulace z modelu“; `set.seed(900723)`.
- Static figures A3 (slide 41, multiplying versus adding staircases) and S1 (slide 47, line-up of 7 Poisson simulations and the real data, `set.seed(900723)`, footer „7 panelů: simulace z modelu“).
- Illustration slots T and G1–G5 with `include_optional_figure()`; the AI disclosure appears only when the file exists. `Presentation/Materials/GENERATED_IMAGES.md` records every image with slide, teaching role, full prompt, Czech alt text, fallback and status „planned“.
- The skripta photo was copied unchanged to `Presentation/Materials/ochmet_dub_zima.jpg`, so that it is embedded with `include_local_figure()`.

### Helpers added (`R/Functions/`, one function per file, ASCII)

- `include_optional_figure.R` and `ai_disclosure.R`: adapted from L10.
- `save_local_gif.R`: adapted from L03 (frame delay and loop as arguments).
- `plot_link_mapping.R`: one frame of A1, both scales in one coordinate system so that connectors can join them; also draws the left panel alone for slide 21 and the static final figure.
- `plot_coin_draws.R`: one frame of A2.

The existing skripta helpers (`format_cz()`, `format_cz_text()`, `format_cz_math()`, `format_procenta()`, `get_distance_slope()`, `plot_model_path()`, `plot_model_steps()`) are reused unchanged; the deck theme `theme_l11` is added on top of the two plotting helpers.

### Deviations and interpretations

1. **Slide 10:** the plan puts code left and output right. The `str()` and `colSums()` lines do not fit a half-width column at a readable size, so the code is left, the question and the fact card are right, and the output of both calls runs full width below them. To keep 40 px clearance above the slide number, `str()` and `colSums()` carry short inline comments and `read.csv()` none (familiar code); see review round 1.
2. **Slide 17:** the visible `lm()` call is shown, not run; the identical fit runs hidden on slide 18, where it is first used.
3. **Slide 18:** the „grey line“ is drawn in graphite (the dark reference grey) with a graphite band, so that it is distinct from the light grey of the data and purple stays reserved for the GLM.
4. **Slide 22 (A1):** „one loop“ is read as one cycle of about 4 s that repeats (`loop = 0`). A GIF that plays once starts when the HTML loads and would be over before the slide is reached; L04 and L09 also loop. For the PDF and the final state, the static two-panel figure with the orange class shares is a fragment stacked over the GIF (`.r-stack`); DeckTape prints the final fragment state, which was confirmed on PDF page 22. Earlier decks used either a static follow-up slide (L04, L05), which would add a slide, or a first frame equal to the key state (L09). Within the observed diameters only the lower part of the S is visible, so pressing towards 1 is not shown; the caption keeps the general statement and the speaker note explains it.
5. **Slide 23 (A2):** 200 draws per stem instead of an unspecified number, so that the running shares settle visibly; the realised shares are reported in the speaker note, not tuned. The static figure is the skripta response-distribution figure with bars in the teaching-diameter tints.
6. **Slide 25:** the worked calculation is a words line plus a numeric line for each step, and the symbolic form is split into two lines; a single aligned display was too wide for the slide.
7. **Slide 27:** the visible code is `data.frame()` plus `predict(type = "response", se.fit = TRUE)`; the interval recipe is one line under the code, and the table is built from the same `predikce_napaden` object. The skripta's printed `data.frame()` was dropped for space.
8. **Slide 35:** the Poisson bars use the mean counts of the three diameter classes that contain 20, 30 and 40 cm, as in the skripta figure, not model predictions at 20, 30 and 40 cm, because the count model is fitted only on slide 39. Panel titles name the class and μ.
9. **Slide 12:** the count panel shows two means (0,5 and 2) so that the growing spread is visible; the skripta figure has one mean.
10. **Slide 36:** the quick vote uses two equal cards (ano, ne). **Slide 37:** the fragment adds a one-line visible `log(x = 0)`.
11. **Slide 38:** the body names „Poissonův model“ (first use before the heading of slide 39); the plan left this implicit.
12. **Slide 47:** the line-up, the marked line-up and the real-data variance–mean figure are three stacked states of one figure (left column); the prompt, the commented ratio code and the short `.box-rule` sit in the right column (layout of review round 1). The rule box was shortened to three one-line rules; „no hard threshold“ moved to the speaker note. All eight panels use the same neutral graphite points so that the real one is not given away; it is framed in orange after the vote.
13. **Slide 52:** the question avoids „šance“ (a technical term for odds): „Jsou kmeny, které stojí blízko napadeného kmene, napadené častěji?“, with two vote cards.
14. **Slides 53 and 55:** AIC tables are rendered with `knitr::kable()`; `tinytable` is not in the L11 lockfile.
15. **Slide 62:** the five takeaways are condensed from the nine skripta summary bullets.
16. **Spoken bridge after Q3:** at the start of the speaker note of slide 7, the first slide after the include; the generated quiz slides cannot carry lesson notes.
17. **Illustration fallbacks:** G1 shows the skripta photo (with its footer credit and alt text), G3 the difference figure of slide 46, G4 the figure of slide 56; T, G2 and G5 stay empty. With G5 missing, slide 63 shows only its right-hand column.
18. **Figures rendered directly by knitr** (as in the L10 deck and the L11 skripta): most plots are drawn in display chunks with `fig-alt`, not saved with `ggview::save_ggplot()` and included; only the animations, their static states, the S1 states and the two figures reused as illustration fallbacks are saved as PNG files. `presentation.md` prescribes the saved-PNG route; the lecturer decides whether to accept the L10 pattern (changes-reviewer D1).
19. **Hidden-chunk options:** computation chunks use `include: false` with `message: false` and `warning: false`; display chunks use `echo: false` and rely on the global `warning = FALSE`, `message = FALSE` set in the setup chunk (as in L10).
20. **Amethyst for simulated values:** `barva_simulace` (A2 draws and running share) uses amethyst, the brand's secondary model colour, so that simulations are never in the grey of data and differ from the purple model estimate.
21. **Hidden duplicate models:** `mod_napaden_skryty` (slides 21–23) and `mod_pocet_skryty` (slide 38) are hidden fits of the same models that students fit visibly on slides 24 and 39; they draw the two-scale figures before the model is shown in R, as in the skripta.

### Render results

- Command: `POLLSLIVE_RENDER_MODE=offline HOME="$USERPROFILE" "C:/Program Files/R/R-4.5.1/bin/Rscript.exe" R/render_presentation.R`, with `C:/Program Files/R/R-4.5.1/bin` prepended to `PATH`. Without that, the PollsLive asset check (`Rscript R/verify_pollslive_assets.R`, called by name) ran the machine default R 4.6.2, which lacks the project library, and stopped with „there is no package called 'here'“.
- Final render (2026-12-02): HTML and PDF without R errors; DeckTape printed 63 slides, so `Presentation/presentation.pdf` has 63 pages, matching the 63 planned slides. The renderer also republished `Presentation/presentation.html` and `docs/index.html`.
- Warnings, none from the deck code: `package 'jsonlite' was built under R version 4.5.3`; `renv` reports the project as out of sync; Sass prints eight „variable used before declaration“ warnings from the generated theme.
- `node pollslive/validate.mjs`: passed.
- The theme-sync step of the render script rewrote `Learning_materials/skripta_theme.typ`, `R/render_presentation.R`, `theme/brand_manifest.json` and `theme/presentation_components.scss`; `git diff` shows no content change, only CRLF line-ending noise.

### Audits

- **Heading strip:** the 63 rendered headings are identical to the story map.
- **Visible copy:** no sequencing words (*nejdřív, potom, teď, dnes, znovu, nakonec, teprve*) and no „·“ in student-visible text; no avoided terms; no raw HTML except deliberate `<br>`; no `style=` attributes or lesson CSS. Fixed: slide 37 wording of the island minimum, slide 52 („šance“).
- **First use:** lineární prediktor (21), link funkce and logit (22), binomické rozdělení (23), GLM (24), Poissonovo rozdělení and očekávaný počet (35), Poissonův model (38), nadměrný rozptyl and disperzní podíl (47) are named after their data moment; learning outcomes use them only as destinations. Fixed: „p. b.“ explained on slide 28; „Poissonův model“ named on slide 38.
- **Read-aloud:** student text was read in order as a teacher would say it; sentences were shortened on slides 22 and 47.
- **R object locality:** a script check lists every assignment and its first use; all match except the display-only `lm()` chunk on slide 17 (see deviation 2). Fixed: the Poisson multiplier objects moved from slide 39 to slide 40; an unused intercept object was removed.
- **Hard-coded values:** every displayed numeral was classified; data-derived values are inline. Fixed: the 1 m class boundary on slide 52. The remaining literals are citation facts (2,37 ha, 2011/12, about 7 cm, 131 in the paper), named teaching inputs, timings and rule-of-thumb values in the dispersion box.
- **Visual vocabulary:** the anchor graph returns on 16, 18, 22 (shares), 29 and 45; two-scale figures on 21–22, 25, 28 and 38 carry „Škála lineárního prediktoru“ and „Škála pravděpodobnosti“ or „Škála počtu“ (unified on 21–22 and 25); the teaching-diameter tints appear in the figures of 23, 42, 54 and 56; simulated values are amethyst or neutral graphite, never data grey; vote cards share one style; highlights follow grey data, purple model, orange focus. Component density: no run of five slides has more than three slides dominated by a named box or panel.
- **Rendered layout:** every PDF page was rasterised and inspected; overflow on slides 9 (footer), 10, 22, 25, 27, 31 and 47 and wrong axis labels on slides 12 and 35 were fixed and re-checked.

### Open items

- Independent review: not yet done. `_internal` has no dedicated presentation reviewer prompt; the matching canonical prompts are `.ai/agents/vision-corrector.md` (lesson vision) and `.ai/agents/changes-reviewer.md`. The deck is not review-ready until a separate reviewer has read it.
- Not checked: the HTML in a browser (fragment intermediate states, GIF timing, roughnotation circles, speaker view), synchronized PollsLive rendering (the lesson-reader App access was not checked).
- Illustrations T and G1–G5 are planned only; the title image blocks public release until it exists.

## Review round 1 resolution

Independent review on 2026-12-02: lesson-vision report (`vision-corrector`) and changes report (`changes-reviewer`). The coordinator selected which findings to apply. Each item was checked against the source before it was changed. No git operation was run.

### Lesson-vision report

- **M1 slide 47:** fixed, still one slide.
  - The line-up is drawn at 6,2 × 4,6 in in the left 62 % column: about 140 × 190 px per panel, smaller strips, points of size 3,6.
  - The real panel is named in its strip („skutečná data“), so no label sits on the points.
  - „7 panelů: simulace z modelu, 1 panel: skutečná data“ is now the figure subtitle of the two line-up states, so it disappears with the line-up; the footer was removed.
  - The visible code computes the Pearson residuals in a named step with Czech comments for the residual and for `df.residual()`.
  - The bottom of the rule box sits about 55 px above the slide edge. The slide was not split.
- **M2 slide 41:** fixed. The four options sit in a 2 × 2 `.layout-grid-2` and option A fits on one line. The A3 figure runs full width (10 × 2,6 in), with the 1,163^10^ line below it. Slides 20 and 53 also moved to 2 × 2 grids, so cards in a row have equal heights.
- **M3 slide 10:** fixed. The output now ends about 52 px above the slide edge. `str()` and `colSums()` carry inline comments, and the fact card is shorter. The output is generated by code: a hidden chunk repeats the same two calls, with a comment saying so.
- **M4 slides 24–26:** fixed. The coefficients are shown as intercept −6,8238 and slope 0,16792 (4 and 5 decimals) on slides 24, 25 and 26. The worked values are computed from these displayed numbers, and `stopifnot()` checks that they reproduce the model to three decimals: −1,786 and 0,144 at 30 cm; −0,107, 0,899 and 0,473 at 40 cm.
- **S1:** fixed. Slide 16 names the orange point (class share, n = stems in the class). Slides 38 and 42 have the in-figure subtitle „oranžově: průměrný počet ve třídě“. Slide 45 names the orange point and the purple diamond.
- **S2:** fixed. Slides 17, 36, 40, 46, 52, 53 and 55 are wrapped in `.layout-stack .layout-center-y`. Question and card text is at default size on 46, 52, 53 and 55. Slide 13 was rebuilt as two aligned rows of three cards at default size; slide 37 already had the wrapper. Slide 40 keeps its smaller cards so that the right-hand output fits.
- **S3:** fixed.
  - 22: shorter strip, figure 3,6 in.
  - 25: figure 2,8 in.
  - 35: one sentence moved to the speaker note, figure 3,3 in.
  - 38: shorter text, figure 3,7 in.
  - 44: smaller schema, one sentence moved to the note.
  - 56: shorter lead line.
  - No type size was reduced.
- **S4/Q3:** fixed.
  - Slide 12 panels: „Spojitá odezva (měření)“, „Binární odezva (ano/ne)“, „Početní odezva (0, 1, 2, …)“.
  - Slide 13 task and badges: spojitá, binární, početní.
  - Slide 61 first column; slide 62 first bullet made consistent.
  - The slide 12 heading is unchanged.
- **S5:** not applied, as instructed (pending lecturer decision Q4). The statistical content of slides 55–57 is unchanged.
- **S6/Q5:** fixed for slides 10 and 11. The `mean()` output on slide 11 appears as a fragment; the answering code comment on slide 10 is gone. Slide 30 was left as is, as instructed.
- **S7:** fixed. Axes use the decimal comma on slides 19, 25, 28 (y scales added to both helper calls), 36 and 50.
- **S8:** fixed. The slide 61 table is at `.text-size-smaller`, with three columns plus the response column: rozdělení, `family` and link funkce are merged into one column.
- **S9:** fixed. The answer is at default size, and the ambiguous clause now reads „u tenkých kmenů se počet ochmetů s blízkostí napadeného kmene zvyšuje nejvíc“.
- **S10:** fixed. Slide 54 is a full-width figure with direct labels on the 1 m and 16 m points. Slides 53 (2 × 2 cards over table and text) and 55 (question and cards beside the table) now differ.
- **S11/Q1:** speaker notes of slides 28, 37, 44 and 55 start with „Tier 2 – přeskočit při zpoždění.“; no visible change.
- **S12** (also changes S4): fixed. `popisek_simulace` moved to slide 47 and `barvy_napadeni` to slide 15.
- **S13** (also changes M1): fixed. The slide 15 medians are plain numbers.
- **S14:** fixed. The slide 27 interval column is wider and does not wrap; only „svým odhadem“ is highlighted.
- **Minors:**
  - Fixed:
    - line 586 word order;
    - count-panel colours on slides 12 and 44 (two model tints, no amethyst; slide 44 titles shrunk so they are not cut);
    - slide 13 row alignment;
    - slide 20 equal option heights;
    - slide 29: the broken inline code is now one sentence in the panel;
    - slide 35: „očekávaný počet“ and μ named in the body;
    - n labels on slide 42.
  - Not changed, because the review asked for no action: slide 36 vote, slides 4–6 evidence size, slide 22 caption, Cook's distance practice, empty illustration slots.

### Changes report

- **M1:** fixed (as S13 above).
- **S1:** fixed. All `stats::` and `utils::` prefixes were removed from the qmd (88). The five new helpers had none. The deck renders unchanged otherwise.
- **S2:** recorded as deviation 18; the decision (D1) stays with the lecturer.
- **S3:** fixed (as M1 above).
- **S4:** fixed (as S12 above).
- **S5:** fixed. The objects are now `pocet_kmenu_nad_prahem` and `pocet_napadenych_nad_prahem`, and the chunk label is `spocitat-cviceni-pravdepodobnost`.
- **S6:** not done. The synchronized PollsLive render needs the lesson-reader App access and pushed quiz inputs; it is an open item before merge.
- **S7:** fixed (deviations 18–21).
- **m3:** the output is generated from code, not typed (see M3 above).
- **m1, m2, m4, m5:** not changed (no instruction). m1 is described in deviation 19.

### Render after round 1

- Offline render with R 4.5.1 first on `PATH`: HTML and PDF without R errors, 63 slides.
- `node pollslive/validate.mjs`: passed.
- Final states: every changed slide was checked in the rasterised PDF.
- Initial and intermediate states: checked from DeckTape fragment screenshots (`--fragments=true --screenshots`, 152 steps). The screenshots were taken from the render before the last changes to slides 44 and 47, so those two slides were checked in their final state and in the saved line-up images only.

## Revision 2: overdispersion removed from the deck (2026-12-02)

Decision by Ondřej Mottl, 2026-12-02: overdispersion is not a learning outcome of L11, so the deck does not teach it. The skripta keep their overdispersion section unchanged; no skripta follow-up is needed, because the skripta compare the distance slopes only by their steepness and make no claim that depends on the 40 cm interval. This replaces the open decision on the overdispersion caveat for the interaction slides and adopted visual S1.

Changes in `Presentation/presentation.qmd`:

- Removed the line-up slide „Rozptylují se počty víc, než Poissonův model připouští?“ (visual S1, Pearson residuals, dispersion ratio, „Jak číst disperzní podíl“ box) and its three generated PNGs.
- Removed the optional slide „Jak by Poissonův model popsal počty druhů na Galapágách?“, whose point was the dispersion ratio; the L10 callback stays on „Pomůže logaritmus počtů jako u ostrovů?“.
- „Proč ochmet roste ve shlucích?“ (G3): removed the corrected-interval fragment and the negative binomial model; a new fragment bridges to the distance predictor („Šíří-li se ochmet od napadených stromů, měl by být častější blízko nich.“).
- „Proč u těchto modelů nekontrolujeme normalitu residuí?“: the question about the variance removed (two questions remain).
- „Vybere počet ochmetů stejný model?“: the corrected z of the interaction removed from the slide and the speaker note.
- Conclusion slides: the dispersion ratio removed from the data panel and from the limitations; the model table and „Co si odnést“ no longer list overdispersion among the checks.
- Speaker note of the count table: the forward reference to overdispersion removed.

The deck now has 61 slides; G3 moves to slide 47, G4 to 55, G5 to 61 (cadence and illustration tables above and `Presentation/Materials/GENERATED_IMAGES.md` updated; story-map row numbers above slide 46 are unchanged, later rows are one or two lower). The interaction gap between slides 46 and 50 stays below eight content slides. The 40 cm row of the distance table (slide 54) still shows the Poisson interval; no slide text relies on it (the slides say the count changes less on thick stems and that the 40 cm curve is the least certain).

Render: offline with R 4.5.1 first on `PATH`, HTML and PDF without R errors, 61 slides; slides 44, 47, 53, 57–59 checked in DeckTape screenshots (final states only).

Fix on 2026-12-03 (requested by Ondřej Mottl): in the small reprise of the three response panels on slide 44 the y-axis titles were clipped and the count title was cut off. The reprise now leaves out the y-axis titles and shortens the count title to „Početní odezva“; re-rendered offline (61 slides) and checked in a DeckTape screenshot.

## PR review resolution (2026-12-03)

Independent review of PR 3 on 2026-12-03 by two fresh reviewers (purpose and instructions; model Opus, because the PR changes more than 1500 lines). Ondřej Mottl asked to fix all confirmed findings and to take the recommended decisions; the PR was converted to a draft until Stage 5 approval and the synchronized PollsLive render.

- **Slide 45:** the fragment now also names the largest gap on the share scale of the figure, the thickest class (pozorovaný podíl against očekávaný, with its number of stems), computed inline and checked with `stopifnot()`; the alt text says that this class lies clearly below the expected share.
- **Slide 54:** the 95% interval column is dropped (decision as recommended). The slide asks only which slope is steepest, and the Poisson interval at 40 cm would include 1 once overdispersion is allowed for.
- **Slide 47:** the bridge says „od napadených kmenů“. **Slide 48** (optional Cook's distance): the speaker note says that the distance promised on slide 47 follows in the next part.
- **G3 alt text:** „žluté bobule“ (*Loranthus europaeus*, as in the skripta); the prompt sketch above is corrected.
- **Speaker note of slide 31:** „rozhodnutí při plánování lekce“ instead of a development code.
- **Hidden R code:** 43 one-line assignments of function calls in hidden chunks of the deck, including the `dynamic link generation` chunk, and one in `R/Functions/plot_link_mapping.R` now put the right-hand side on its own line (`r-coding.md`). Student-visible chunks are unchanged.
- **Helpers:** `geom_label(label.size = 0)` became `linewidth = 0` (ggplot2 4.0) in the deck and in `R/Functions/plot_model_path.R` and `plot_model_steps.R`; `plot_coin_draws.R` joins with `dplyr::join_by(poradi)`.
- **Story map and totals:** the rows of the two slides removed in revision 2 are struck through, later rows renumbered, and the planned totals updated to 61 slides.
- **`GENERATED_IMAGES.md`:** the removed S1 files are no longer listed.
- **Answer balance:** per-question counts and percentages recorded above.
- **Standing practices:** `R/check_prior_practices.R L11` run from `_internal` on 2026-12-03 (machine-default R, because R 4.5.1 outside `renv` lacks `here`) on the skripta and the deck: 43 applied, 26 not triggered, 0 missing.
- **Stage 0 outcome 5:** a dated note in the Stage 0 record says that overdispersion stays in the skripta as non-assessed reading.
- **Decisions recorded for Stage 5:** (a) figures drawn directly by knitr, as in the L10 deck and the skripta, are accepted for this deck instead of the saved-PNG route of `presentation.md` (D1); aligning `presentation.md` is a separate `_internal` change. (b) The static states of the A1 and A2 animations appear as the final step on the same slide, not on the next slide; accepted, because the PDF and the last click show the static figure.
- **Not changed:** `$` and `paste()` in hidden code (the merged skripta use the same pattern); `R/render_pollslive_assets.R` stays byte-identical to the approved source.

## Stage 5 - Human review gate

- Finished slide headings compared with the story map: [x] (story map renumbered to the 61 slides of revision 2)
- Heading-strip, visible-copy, and first-use audits completed: [x]
- Lesson-vision review completed: [x] (independent lesson-vision and changes reviews, then the independent PR review of 2026-12-03)
- Human review completed: [x] (Ondřej Mottl, 2026-12-05, on phone sheets of the offline render of 2026-12-03 13:36, commit `f70ef35`)
- Credible findings resolved: [x]
- Presentation rendered and checked: [x] (offline PollsLive mode on 2026-12-03; synchronized render on 2026-12-05 after the lesson-reader App was given access to L11: the `_pollslive` "Synchronize PollsLive quiz" run succeeded, the HTML has the QR slide and the results slide, the HTML has no credential or management URL, and the PDF has no PollsLive URL)
- Reviewer decision: approved by Ondřej Mottl on 2026-12-05 without requested revisions. The approval covers the slide content; the title image T and the illustrations G1–G5 are not generated yet. `lesson-workflow.md` asks for T before final deck approval, so T stays open and blocks the public release.

## Decision

- [x] Slides ready for review
- [x] Story-map status is `complete`
- [x] Human story-map approval is `approved` and recorded (Ondřej Mottl, 2026-12-02; PollsLive integration map and illustration plan approved the same day)
- [x] Diff contains only Stages 4-5 sources, records, and corresponding outputs (checked 2026-12-05 against `origin/main`; also the Stage 0 note on overdispersion and the `linewidth` change in the two shared skripta helpers, both caused by this stage)
- [x] Presentation PR ready to merge (ticked on 2026-12-10 for deck revision 3 in PR #8, after the second PR review and the whole-deck overview; reopened the same day for revision 4; ticked again on 2026-12-10 after the third PR review and the author's approval of revision 4; see the end of this record)
- Notes: presentation PR opened from `lesson/l11-presentation` on 2026-12-03 for Stage 5 human review. Stage 5 approved by Ondřej Mottl on 2026-12-05. Synchronized PollsLive render done on 2026-12-05. Illustrations G1–G5 and the title image T were added and T approved on 2026-12-08 (see "Illustrations added (2026-12-08)" below). Squash-merge with a message without the PR number.

## Illustrations added (2026-12-08)

- Ondřej Mottl generated the title image T and the illustrations G1–G5 on 2026-12-08 and added them to `Presentation/Materials/` (provenance, prompts and SHA-256 in `GENERATED_IMAGES.md`). The existing slots show them with the AI disclosure; on slide 9 the photo credit of the fallback disappears as intended. Ondřej also set the G2 coin illustration on slide 23 to 70 % width.
- Rendered offline (PollsLive offline mode, R 4.5.1) on 2026-12-08, 61 slides; slide 23 checked after the 70 % edit: no clipping. A synchronized PollsLive render is still needed before the deck outputs are committed.
- Independent review (read-only subagent, Opus, `vision-corrector.md` plus the illustration rules of `presentation.md`) on 2026-12-08. Fixed by the author: alt texts of G2, G4 and G5 now describe the pictures; `GENERATED_IMAGES.md` says that *Loranthus europaeus* is leafless in winter (not "evergreen") and the corrupted characters in the submitted prompts ("Podyj?", "G1?G5") are restored. Open, decision for Ondřej Mottl: regenerate G2 (the thin tree carries mistletoe while its coin shows the bare face; both coins read as hanging in the large oak) and G3 (leafy yellow-green shrubs that look like *Viscum*, not the leafless winter clumps of *Loranthus*); the AI disclosure is left-aligned on all in-deck slides because `.text-right` has no effect on an inline span (course-wide pattern, also in L10; fix in `_brand`); the PollsLive static fallback answers on slides 4–6 start with a stray colon (fix in `_pollslive`).
- Title image T: generated and checked on the rendered slide (portrait 3:4, transparent, readable on the indigo slide). Ondřej Mottl's approval of T is not recorded yet; it is required before public release.
- G2 and G3 regenerated by Ondřej Mottl on 2026-12-08 from the revised prompts in `GENERATED_IMAGES.md` (each coin hangs from its own oak and neither oak carries mistletoe; leafless *Loranthus* clumps with yellow berries). Provenance and submitted prompts updated by Ondřej; slide alt texts match the new pictures. Rendered offline again on 2026-12-08 (61 slides): slides 23 and 47 checked, no clipping.
- Title image T approved by Ondřej Mottl on 2026-12-08 ("I approve T"), after the offline render and the independent review. This closes the T item that the Stage 5 approval of 2026-12-05 left open. Synchronized PollsLive render and a separate branch `lesson/l11-illustrations` for the illustration changes requested the same day.
- Synchronized PollsLive render on 2026-12-08 on branch `lesson/l11-illustrations` (pushed without new commits so that the client could read the quiz inputs; inputs unchanged, checksum `e8a94832…`): `_pollslive` run 48081893954 "PollsLive sync" succeeded; 61 slides; `pollslive/generated/status.json` mode `sync`; the HTML has the QR slide and the results slides and the same public poll URLs as the deck on `main`, no credential or management URL; the PDF has no PollsLive URL.

## Changes made with the skripta revision (2026-12-09)

These two presentation edits are part of the learning-materials PR on branch `lesson/l11-overdispersion-box`, because they follow decisions taken in the whole-skripta review (see the Stage 2 record).

- Learning outcome 5 on the outcome slide now also covers comparing candidate models with one and two predictors by AIC (decision by Ondřej Mottl on 2026-12-08, "As recommended"). Only that line changed.
- The speaker note on the Poisson-bars slide no longer claims that students met the Poisson distribution through `rpois()` in an L10 extra task, which does not exist (independent PR review, 2026-12-09).
- Rendered with `R/render_presentation.R` (R 4.5.1) after each edit.

## Revision 3: deck review by the author (2026-12-09)

Work on branch `lesson/l11-deck-review`, created from `main` on 2026-12-09 with Ondřej Mottl's go-ahead („Create branch, run unattended“: edit, render offline and run the independent review without further questions; no commit, push or PR without a separate go-ahead).

### Requested revisions

Ondřej Mottl reviewed the deck on `main` on 2026-12-09 and asked for:

- „Každý kmen jako nevyvážená mince“: very important; more information and slower storytelling.
- „Jak z odhadů vznikne pravděpodobnost napadení?“: show the calculation in smaller steps.
- „Jak pravděpodobné je napadení kmene o průměru 20, 30 a 40 cm?“: stress `type = "response"` more.
- „Křivka s pásem spolehlivosti“: compute the 95% interval with `confint()` or `emmeans` if possible; otherwise remind students that the interval comes from the standard error and 1,96.
- „Jak se rozptylují počty kolem očekávaného počtu?“: introduce μ much better, building on „Průměr počtu“ of the previous slide.
- „Pomůže logaritmus počtů jako u ostrovů?“: the previous lesson recommended `sqrt()` for values with zeros; show why `sqrt(pocet_ochmetu) ~ dbh_cm` should not be used.
- „Kolikrát víc ochmetů čekáme na kmeni tlustším o 10 cm?“: show the coefficients again, and write the answer options as expressions (for example 1,163^10) instead of computed values. Students are not to be tested on arithmetic anywhere in the deck.
- „Sedí očekávané podíly napadených kmenů?“: add a figure that plots predicted against observed.
- „Kolik kmenů s jedním, dvěma a více ochmety model očekává?“: the slide was not understandable.

### Approval and decisions

- The proposed revision (ten changes, 61 to 71 slides) was approved by Ondřej Mottl on 2026-12-09 („Approve full plan“). The story map and the knowledge-state ledger above are updated to the 71 slides.
- Interval method: kept as odhad ± 1,96 × `se.fit` from `predict(type = "response", se.fit = TRUE)` („Keep ± 1,96 × se.fit“, as recommended). `confint()` gives intervals only for coefficients; `emmeans` is not in the lesson's `renv` library and would give intervals computed on the linear-predictor scale, which differ from those in the skripta and the exercise. The method is now visible code on slide 33 and two steps on slide 35; the alternatives are in the speaker note of slide 35.
- Calculator task on slide 31: kept unchanged by the author's decision („Keep the calculator task“). The recommendation was to turn it into a choice of expressions, because it asks for arithmetic.
- Answer options as expressions: applied to the votes on slides 48 and 49. The other votes in the deck (slides 2, 17, 20, 56, 61, 63) ask for a judgement, not a calculation.

### Changes in `Presentation/presentation.qmd`

- **Coin metaphor (23–26):** the single slide became four steps. Slide 23 tells the unbalanced coin with G2 and asks whether a stem with 47 % will be infected. Slide 24 puts the three coins on the S-curve, with bars for the probability of 1 and of 0. Slide 25 holds animation A2 (200 simulated draws per coin; the last frame is the static state). Slide 26 names the binomial (Bernoulli) distribution next to the normal one and sums up the three parts of the logistic model.
- **Hand calculation (28–30):** three slides with the same heading and the same figure: the linear predictor, then exp, 1 + exp and the division, each as a fragment, then the symbols.
- **New slide 32 „Na které škále počítá predict()?“:** `predict()` without `type` gives negative numbers; the same call with `type = "response"` gives probabilities; a takeaway to always write `type = "response"` with `glm()`.
- **Slide 33:** the interval as visible code (`vec_odhad ± 1.96 * vec_se`), a box on what `type` and `se.fit` do, and a line on what 1,96 means.
- **Slide 35:** the band panel lists the same two steps as slide 33.
- **New slide 41 „Kolik keřů čekáme na kmeni dané tloušťky?“:** class means of the count as bars, named očekávaný počet μ, with the parallel to the probability of infection. Slide 42 builds on it.
- **New slide 45 „A co odmocnina, která si s nulou poradí?“:** visible `lm(sqrt(pocet_ochmetu) ~ dbh_cm)`; the line drops below zero for the thinnest stems, and the zeros stay one heap with non-normal residuals.
- **Slides 48 and 49:** the answer options are expressions. Slide 49 shows `exp(coef())` again and gives 1,163¹⁰ = exp(10 × 0,151) under the figure.
- **New slide 54 „Stejná data, jiné osy: pozorované proti očekávaným podílům“:** observed against expected shares per class with the line of agreement.
- **New slide 55 „S jakou pravděpodobností ponese kmen 0, 1, 2 nebo víc keřů?“:** the Poisson probabilities of 0, 1, 2 and 3+ shrubs for one 30 cm stem, then the sum over all stems.
- **Slide 56:** observed and expected numbers of stems, in two panels, replace the figure of differences; the vote stays before the reveal.
- **Slide 57 (G3):** the fallback without G3 is now the figure of slide 56.
- **Figures in `Presentation/Materials/`:** new `ochmet_mince_krivka.png`, `ochmet_mince_simulace.png` and `ochmet_porovnani_poctu.png`; `ochmet_mince.png` now shows the coins on the curve with bars; `ochmet_rozdil_poctu.png` deleted (no remaining reference). `GENERATED_IMAGES.md`: slide numbers of G3–G5 and the list of figures that are not generated updated.
- Every new number on the slides is computed inline. New `stopifnot()` checks cover the last frame of A2, the hand calculation against `predict()`, the teaching diameters in `data_nove_kmeny`, the square-root line and its zero crossing, the labels and the largest gap in the share figure, and the direction of the misses in the frequency comparison.

### Render and checks

- First offline render on 2026-12-09 (PollsLive offline mode, R 4.5.1): HTML and PDF with 71 slides and no R errors. Rscript then exited with status 1, after all outputs were written: the theme sync rewrote `R/render_presentation.R` with CRLF endings while Rscript was still reading the file, and Rscript parsed the shifted tail.
- DeckTape screenshots (final states) of slides 23–35, 40–50 and 53–56 showed overflow or uneven layout on slides 24, 28–30, 32, 35, 45, 49 and 56. Fixed: narrower text and wider columns on 24, 35, 45 and 49; one figure size on 28–30 (`.nostretch`, 75 % width); smaller output on 32 and 49, as on slide 48; on 56 a wider left panel and one shared y-axis title.
- Second offline render on 2026-12-09: 71 slides, exit status 0. DeckTape screenshots of all 71 final states and of the fragment steps of the new and changed slides. Fixed after them: the clipped y-axis title on slide 45 („sqrt(počet)“), `&nbsp;` before „%“ on slides 24, 33, 35 and 48, and named arguments in a hidden `predict()` call.
- `pollslive/generated/status.json` is in mode `offline`. A synchronized PollsLive render is needed before the deck outputs are merged.
- The theme sync changed `theme/brand_manifest.json`, `theme/presentation_components.scss`, `Learning_materials/skripta_theme.typ` and `R/render_presentation.R` in line endings only; they are not part of this revision.

### Independent review (2026-12-09)

A read-only reviewer subagent (model Sonnet, canonical prompt `vision-corrector.md`) reviewed the complete deck with the record and the skripta, the final-state screenshots of all 71 slides, and the fragment states of the new and changed slides. Verdict: the revision does what the author asked; four issues to fix before the Stage 5 human review. Each finding was checked against the sources before it was acted on.

Fixed:

- **1,96 and the lesson on uncertainty:** the deck said that 1,96 bounds the middle 95 % „as in the lesson on uncertainty“, but that lesson taught odhad ± asi 2 SE (L04 deck). Slides 33 and 35 and the speaker note of slide 33 now call 1,96 the more precise „asi 2“. The skripta say „podobně jako v lekci o nejistotě: odhad ± 1,96“ and are left unchanged.
- **μ with two values:** slide 41 named the class mean μ (0,30 at 30 cm), while slides 50 and 55 give the model value (0,23). Slide 41 now says that the class mean only estimates μ, slide 50 says why the model values differ from the class means, and slide 55 says „podle modelu“.
- **Slide 55 heading** could be read as the reverse relation; now „S jakou pravděpodobností ponese kmen 0, 1, 2 nebo víc keřů?“.
- **Slide 56 vote** („Kde se Poissonův model splete nejvíc?“) had no determinate answer: B by number of stems, C by ratio. It now asks „Kde model čeká víc kmenů, než jich opravdu je?“; only B fits (checked by the existing `stopifnot()`), and B is circled on the second click.
- **Slides 53–54:** slide 53 named the largest gap once on the count scale and once on the share scale. It now uses the share scale only, as slide 54 does, and the unused count values are removed from its hidden chunk. Slide 54 says „kromě nejtlustší třídy“, describes the orange points as observed shares, and places the labels on the side away from the line of agreement.
- **Smaller fixes:** slide 26, the link card no longer gives a direction („spojí ho s pravděpodobností“); slide 48, the cards form one 2 × 2 grid and the reveal keeps „%“ with its number; slide 45, the figure appears with the first answer rather than with the question, and „menší počty s nulami“ and the takeaway now follow the L10 skripta (counts with many zeros need other models); slide 25, a key for the diamond and the dash; slide 31, named arguments in the hidden check.

Not changed:

- Slide 13 card heights (before this revision and outside its scope).
- Items that need the author's decision (below).

Gap in the review: the fragment steps of slides 54–56 were captured after the reviewer had finished, so it judged these slides from their final states and the source.

Third offline render after these fixes on 2026-12-09: 71 slides, exit status 0. The changed slides (25, 26, 33, 35, 41, 45, 48, 50, 53–56) and the click steps of slides 45 and 56 were checked in DeckTape screenshots: no overflow; slide 45 opens with the question only; on slide 56 the circle around B comes after the figure.

### Open for the author

- **Count limitation in the conclusion.** Slide 56 now shows that the Poisson model misses the clumping (58 stems with one shrub where it expects 119), while slides 67–68 report the Poisson predictions with intervals and do not name this limit. Slide 42 says that the Poisson variance equals μ, next to the table on slide 40 where the variance is two to three times the mean. Revision 2 decided that the deck does not teach overdispersion. Recommendation: add one limitation line to slide 68 („Poissonův model nezachytí shlukování (snímek 56), intervaly pro počty jsou proto spíš příliš úzké“) and one clause to slide 42 pointing to the check of the model, without naming overdispersion.
- **Skripta.** The square root on counts with many zeros (slide 45), the default scale of `predict()` for `glm()` (slide 32) and the observed-against-expected plot with the line of agreement (slide 54) are not in the skripta. Recommendation: a short skripta passage for the square root and one sentence on the default scale of `predict()`, in a separate skripta change; the plot with the line of agreement can stay deck-only, because it redraws a check the skripta teach.
- **G2 on slide 23.** The coin of the thick stem shows the mistletoe face next to the open question „Bude tento kmen napaden?“. Recommendation: keep it (the picture shows one throw, which is the point of the slide) and say so in the speaker note.
- **Slide 31.** The calculator task asks for the 40 cm probability, which slides 23–25 already state, so the result works as a check rather than a discovery. Kept by the author's decision; noted as a consequence.
- Stage 5 human review of revision 3.

### Author's decisions and Stage 5 approval (2026-12-09)

Decisions by Ondřej Mottl on 2026-12-09 ("As recommended") on the items open for the author, after the skripta revision 2 (see the Stage 2 record) and PR #8 were prepared:

- **Stage 5:** deck revision 3 approved by Ondřej Mottl on 2026-12-09, after the phone sheets of the offline render ("I like overall like these slides") and the recommendation in PR #8.
- **Count limitation:** slide 68 has a third limitation, "shlukování ochmetu: Poissonův model ho nezachytí, intervaly pro počty jsou proto spíš příliš úzké"; its speaker note explains the link to slide 56. The rule box on slide 42 ends with "Zda to platí i pro ochmet, ověříme při kontrole modelu.", and its speaker note points forward to the frequency check on slide 56. Overdispersion is still not named in the deck.
- **G2 on slide 23:** kept; the speaker note now says that the picture shows one throw of each coin, not the answer to the question.
- **Skripta:** the items listed above for the skripta are covered by skripta revision 2 on the same branch.

Synchronized PollsLive render on 2026-12-09 on branch `lesson/l11-deck-review` (quiz inputs unchanged, checksum `e8a94832…`): `_pollslive` run 48390404777 "Synchronize PollsLive quiz" succeeded; 71 slides, exit status 0; `pollslive/generated/status.json` mode `sync`; the HTML has the QR slide and the results slides with the same public poll URLs as the deck on `main`, and no credential or management URL; the PDF has no PollsLive URL; `docs/index.html` is identical to `Presentation/presentation.html`. Slides 42 and 68 were checked on phone sheets of the PDF: no overflow. The theme sync again changed only line endings of `theme/brand_manifest.json`, `theme/presentation_components.scss`, `Learning_materials/skripta_theme.typ` and `R/render_presentation.R`; they are not part of this revision.

### Independent PR review of PR #8 (2026-12-09)

`/pr-review` of PR #8: two read-only subagents, a purpose review and an instruction review, both Opus because the PR changes about 4 700 lines. Full reports are kept outside the repository (session scratchpad). The author checked every finding against head `091e9dc` and recomputed the disputed numbers in R. Nothing had to change before merge. Decision by Ondřej Mottl on 2026-12-09: "Fix all as recommended". The skripta items are recorded in the Stage 2 record.

Deck changes:

- **Slide 56:** the limitation on slide 68 was earned only in a speaker note. The text now reads "Ochmet buď neroste vůbec, nebo ve shlucích: počty se rozptylují víc, než Poissonův model připouští.", which answers the pointer on slide 42 without naming overdispersion. The speaker note says "Z nabízených možností" for B, because for two shrubs the model also expects slightly more (17,65 against 17); a new check keeps that difference below one stem.
- **Slide 41:** the speaker note computes "0,3 keře" and "asi 30 keřů" inline from the class mean, and explains the difference from the model values by chance (which stems fell into the class). The alt text now says that the class means rise up to 0,71 and drop a little to 0,67 in the thickest class (checked).
- **Slide 50:** the line under the table now reads "Model dává μ po hladké křivce; průměry tříd kolem ní náhodně kolísají." The earlier reason, the mix of diameters in a class, does not explain the gap (the model's mean μ over the 287 stems of the 27–33 cm class is 0,227, the class mean 0,303). A first, longer wording overflowed the slide and was shortened.
- **Slide 54:** the speaker note no longer mentions a purple diamond, which this figure does not draw.
- **Slide 32:** a hidden check that the three values on the scale of the linear predictor are negative.
- **Slide 24:** the percentage labels start at their own stem's dotted line, so that a long bar no longer pushes "97 %" and "86 %" next to the following stem (`ochmet_mince.png` redrawn).
- **Hidden R code:** one 83-character line wrapped; new call assignments start on a new line after `<-`, with named arguments.
- **Records:** ledger rows 5, 7, 9 and 11 and story-map rows 42, 50, 54, 56 and 68 now describe the approved deck; row 9 no longer lists the overdispersion content removed in revision 2, and row 11 says where the claim about too-narrow intervals is earned. "Check" replaces "guard", and "gap in the review" replaces "validation gap".

Copy audit of deck revision 3 (2026-12-09), the four passes of `student-facing-language.md`:

- **Heading strip:** all slide headings in order. They form a content narrative; the repeated headings of slides 21–22 and 28–30 are intended same-heading sequences.
- **Visible copy:** prompts, takeaways, answer options and panel texts of slides 23–26, 28–30, 32–33, 35, 41–42, 45, 48–50, 53–56 and 68, in order. No author cues; nothing to move to the notes.
- **First use:** μ appears on slide 41 before slide 42; `type = "response"` on slide 32 before slide 33; 1,96 on slide 33 with its link to "asi 2" from the lesson on uncertainty; the line of agreement on slide 54; "ve shlucích" on slide 56 before "shlukování" on slide 68.
- **Read-aloud:** the new and changed copy reads as natural Czech for this audience; no change needed.

Standing practices: `R/check_prior_practices.R L11`, run from `_internal` on 2026-12-09: all triggered practices are applied in the deck (the two missing rows belong to the exercise and are recorded there). Recorded omission: the straight line for the square root of the count (slide 45) is shown only to fail, so it has no residual-versus-fitted plot, Q–Q plot or Cook's distance, like the failing straight lines of blocks 3 and 7.

Synchronized PollsLive render after the fixes (quiz inputs unchanged, checksum `e8a94832…`): `_pollslive` runs 48398992144 and, after the slide 50 shortening, 48399945870 "Synchronize PollsLive quiz" succeeded; 71 slides, exit status 0; the HTML has the same public poll links as the deck on `main` and `docs/index.html` is identical to `Presentation/presentation.html`; the PDF has no PollsLive link. Slides 24, 50 and 56 were checked on page images of the PDF: no overflow. The corrections were not reviewed independently again.

### Second independent PR review of PR #8 (2026-12-09 and 2026-12-10)

`/pr-review` of PR #8 at head `8622cd6`: two new read-only subagents, a purpose review and an instruction review, both Opus because the PR changes about 4 770 lines. Full reports are kept outside the repository (session scratchpad). The author checked every finding against the head and recomputed the class means, the model's μ and the arithmetic of slide 49 in R. Nothing had to change before merge; two items should change. Decision by Ondřej Mottl on 2026-12-10: "Fix as recommended". The skripta items are recorded in the Stage 2 record.

Deck changes:

- **Slides 41 and 50, class means against μ:** the first PR review gave chance as the only reason why the class means differ from the model's μ. That holds for 30 cm (class mean 0,303, the model's mean μ over the class 0,227), but not for 40 cm: the stems of the 34–40 cm class measure 36,2 cm on average, and the class mean (0,71) is close to the model's mean μ over these stems (0,62), while μ at 40 cm is 1,06. The speaker note of slide 41 now names both reasons, the typical stem of the class (computed inline; checked that it is thinner than 40 cm and that the class mean lies below the model's value for 40 cm) and chance. The line on slide 50 reads "Model dává μ po hladké křivce; průměry tříd platí pro typický kmen třídy a kolem křivky kolísají."
- **Slide 56:** the observed numbers of stems are highlighted in graphite and the model's numbers in indigo, matching the grey and purple bars of the figure (`presentation.md`, semantic text highlights); orange stays for "ve shlucích".
- **Slide 49:** "1,163¹⁰ = exp(10 × 0,151) ≈ 4,54", because the rounded values give 4,53.
- **Slide 53:** "ostatní třídy pod ním, většinou jen mírně", because the thickest class lies 25 percentage points below; the comment of the check follows the text.
- **Slide 54, speaker note:** "při tak malém počtu kmenů" replaces "na malém vzorku" (`terminology.md`).
- **Slide 63, speaker note:** one sentence on clumping and AIC (see story-map row 63), with a check that the counts are overdispersed and that the corrected z value of the interaction stays above 2.
- **Hidden R code:** the calls added by this PR now name their arguments (helpers such as `format_cz()` and `include_local_figure()`, `round()`, `rep()`, `coef()`, `dplyr::last()` and others, also in the new alt-text expressions); lines that grew past 80 characters are wrapped. Calls with `...` (`here::here()`, `paste()`), formula terms and older calls are unchanged.
- **Records:** story-map rows 63 and 67 no longer describe content the deck does not have (the AIC caveat is now in the speaker note; the evidence card has no dispersion ratio), and the rule for simulated values names only A2.

Synchronized PollsLive render on 2026-12-10 (quiz inputs unchanged, checksum `e8a94832…`): `_pollslive` run 48484980048 "PollsLive sync" for L11 succeeded; 71 slides, exit status 0; `pollslive/generated/status.json` mode `sync`; the HTML has the same three public poll links as the deck on `main`, and no credential or management URL; the PDF has no PollsLive link; `docs/index.html` is identical to `Presentation/presentation.html`. The new speaker notes of slides 41, 54 and 63 were checked in the HTML.

Whole-deck overview after the final edits (`lesson-workflow.md`, Phase 5): all 71 slides of the PDF on three contact sheets, and the changed slides 41, 49, 50, 53, 54, 56 and 63 at full size. No overflow or clipping. Remaining warning: on slide 50 the last line of the text column ends close to the bottom edge; it is not clipped. The theme sync again changed only line endings of `theme/brand_manifest.json`, `theme/presentation_components.scss`, `Learning_materials/skripta_theme.typ` and `R/render_presentation.R`; they are not part of this revision.

Gap in the review: the corrections of this round were not reviewed independently again.

Presentation readiness: ready to merge, as marked in "Decision" above (2026-12-10). The merge itself is Ondřej Mottl's decision.

## Revision 4: author's slide comments (2026-12-10)

Work on branch `lesson/l11-deck-review` (PR #8), after the second PR review. No commit, push or PR edit in this revision without a separate request.

### Requested revisions

Ondřej Mottl's comments on 2026-12-10 (slide numbers of the 72-slide deck):

1. Slide 15 „Jsou napadené kmeny tlustší?“: the pair question should ask how students would answer the title question (which model).
2. Slide 25 „Co ukáže mnoho hodů každou mincí?“: 500 simulated draws instead of 200.
3. Slide 27 „Logistický model v R“: show the whole `summary()`.
4. Slide 31 „Spočítejte pravděpodobnost pro kmen o průměru 40 cm“: add the formulas on the right side.
5. Slides 33–34 (predictions for 20, 30 and 40 cm): show the result of `predict(se.fit = TRUE)` before the interval is computed.
6. Slide 37 „Kde křivka končí a kde začínají domněnky?“: a question whether to draw the confidence band.
7. Slide 41 „Na většině kmenů neroste žádný ochmet“: with the table, also a figure of the class means and variances or SDs.
8. Slide 43 „Jak se rozptylují počty kolem očekávaného počtu?“: for each class a figure of the mean ± variance or SD.
9. Distance part (slides 60–66): the deck is getting long; remove the part, or keep it and skip it live when time is short.

### Decisions

Recommendations given on 2026-12-10 and accepted by Ondřej Mottl the same day („as recomendet“):

- **Distance part:** kept; it carries learning outcome 5 (AIC with one and two predictors), the closing slides and the alignment with the skripta and the practical. Speaker notes say how to skip it.
- **Slide 37:** no confidence band. Beyond the data the ± 1,96 × se.fit band would be narrow (about 0,92 to 1,01 at 60 cm) and would cross 1, which suggests certainty exactly where the slide says that there are no data.
- **Slide 48 „Poissonův model v R“:** keeps `coef()`; its `summary()` has the same structure as on slide 27 and is in the skripta.

Interpretations by Claude, open for the author's review of the slides:

- Comment 4 was read as setting the answer in formulas (Krok 1 and Krok 2 as on slide 30); the plain-text answer lines were replaced, not kept alongside.
- Comment 5 was implemented as a new slide 33 with the printed `predict()` output and a recap question on the 95% interval; slide 34 keeps the interval code, the table and the answer to the opening vote.
- Comment 7 shows the mean and the variance as two lines, not mean ± SD, because SD bars would reach far below zero (0,71 ± 1,53 in the 34–40 cm class).
- Comment 8 shows μ ± SD with SD = √μ, the Poisson SD: the slide shows what the Poisson model assumes. The observed spread is already visible on slide 41 (in the 34–40 cm class the variance is about three times the mean) and is compared with the model in the model check. (Reason corrected after the third PR review; the earlier reason, that the observed SD would reveal the clumping before the model check, did not hold once slide 41 drew the variances.)

### Changes in `Presentation/presentation.qmd`

- **Slide 15:** pair question „Jakým modelem z dřívějších lekcí byste na otázku v nadpisu odpověděli? Co by v něm bylo odezvou?“; fragment: `lm(dbh_cm ~ napaden)` with stem diameter as the response (graphite highlight, not orange, because orange-brown marks the infected group in the figure); infected stems are on average 6,3 cm thicker (95% interval 5,0 to 7,6 cm; inline, with a check that the interval lies above zero). Medians moved to the speaker note.
- **Slide 25:** 500 draws per coin, 10 per frame, so the animation still lasts about 5 s; realised shares 3, 16 and 48 % against the model's 3, 14 and 47 % (speaker note, inline); a new check that the shares are close (within 5 percentage points) but not identical, as the fragment says.
- **Slide 27:** the visible code fits the model and calls `summary(object = mod_napaden)`; the full output is printed beside it at a smaller size; the three bullets moved under the code; the takeaway names the `Estimate` column. Speaker note: what to show in the output, and one sentence on z if the optional slide 38 is skipped. Slide 28 and its note take the coefficients from the `Estimate` column of `summary()`.
- **Slide 31:** the answer in formulas, Krok 1 and Krok 2, then the result in words.
- **Slide 33 (new):** „Co vrátí predict() se standardní chybou?“ with the printed list; `$fit` in indigo, `$se.fit` in orange as the uncertainty (`presentation.md`, semantic text highlights). Slide 34 renumbers its fragments and its note answers the recap question.
- **Slide 41:** the bar plot is lower; under it, at the same click as the table, a line chart of the class mean (grey) and variance (orange) of the count, labelled directly; checks that the variance exceeds the mean from the 20–26 cm class upwards and that it peaks in the second-thickest class.
- **Slide 43:** a purple segment μ ± SD above the bars of each panel; the box says that the SD is √μ; the speaker note explains the end below zero and that the height of the segment has no meaning.
- **Distance part:** skip note on the divider (slide 60) and skip-aware sentences in the notes of slides 68–71; the note of slide 27 no longer promises the AIC comparison as certain.
- `Presentation/Materials/GENERATED_IMAGES.md`: slide numbers of G3, G4 and G5 and of their fallbacks follow the 72-slide deck.

### Record

The story map, the ledger, the PollsLive knowledge state, the active-learning cadence, the visual vocabulary and the illustration plan follow the 72-slide numbering; rows changed in this revision are marked „(revision 4)“. Historical sections (approval lists, drafting notes, earlier reviews) keep the numbering and values of their time, for example 200 draws in steps of 5 for A2. Slide numbers in this record are the pages of the PDF; in the browser the counter is one higher from slide 4 on, because the results slide of the retrieval quiz („Jak odpovídala skupina?“) exists only in the live HTML.

### Independent review (2026-12-10)

Read-only subagent with `.ai/agents/changes-reviewer.md`, model Sonnet (a capable general model, enough for a review of a bounded set of changes); it read the changed source, the record and page images of the changed slides. Verdict: all requested changes implemented; the statistics correct (6,3 cm with 5,0 to 7,6; −0,107 and 0,473; the predictions and intervals of slides 33–34; SD = √μ). Findings and resolution:

- Fixed: the missing revision 4 section and skip notes in the story map; a check for the claim on slide 25; the axis title and direct labels on slide 41 („průměr počtu“, „rozptyl počtu“; the label had a literal line break) and a check for its alt text; `$se.fit` in orange; the highlight and the double meaning of „průměr“ on slide 15; the skip note on the divider and on slides 68–71; the wording of two bullets on slide 27; the note on skipping slide 38; stale slide numbers in `GENERATED_IMAGES.md`; a positional argument in hidden code; the note on slide 41 now lets students notice that the variance exceeds the mean; the note on slide 43; the ledger entry for the full `summary()`.
- Kept by choice: the historical sections keep 200 draws (see *Record*); the colour switch between slides 41 (mean grey, variance orange) and 42 (teaching classes orange), because orange marks the current focus on each slide.

### Render and checks

- Offline renders on 2026-12-10 (PollsLive offline mode, R 4.5.1): 72 slides, exit status 0, no R errors; the 8 known SCSS warnings („variable used before declaration“) as before. `docs/index.html` is identical to `Presentation/presentation.html`.
- Page images of the changed slides 15, 25, 27, 31, 33, 34, 41 and 43 and contact sheets of slides 25–48 were checked after each render. Fixed after them: on slide 27 the `summary()` output is printed at a smaller size in its own wrapper (the output class `text-size-tiny` enlarged it and cut it off) and the takeaway moved to the right column; on slide 41 the label of the bar 919, the two-line y-axis title, and the label „průměr počtu“, which now sits below the grey line in the thickest class (above the peak the variance line crossed it, above the last class the panel edge cut it off), with a check that the class mean leaves room for it; on slide 43 the label „μ ± SD“ beside the segment. Final page images: no overflow or clipping. On slide 25 the text column ends close to the bottom edge; it is not clipped.
- Synchronized PollsLive render on 2026-12-10 after these fixes (quiz inputs unchanged, checksum `e8a94832…`): `_pollslive` run 48520129511 "PollsLive sync" succeeded; 72 slides, exit status 0; `pollslive/generated/status.json` mode `sync`; the HTML has the same three public poll links as the deck on `main`, and no credential or management URL; `docs/index.html` is identical to `Presentation/presentation.html`. Whole-deck overview of all 72 slides of its PDF on three contact sheets: no overflow or clipping visible.
- The theme sync changed `theme/brand_manifest.json`, `theme/presentation_components.scss`, `Learning_materials/skripta_theme.typ` and `R/render_presentation.R` in line endings only; they are not part of this revision.
- Not checked: the click steps in the HTML (only the final states of the PDF were seen) and the timing of the coin animation (500 draws, 50 frames) in a browser.

Gap in the review: the layout fixes made after the independent review (labels on slide 41) were not reviewed independently again.

### Third independent PR review of PR #8 (2026-12-10)

`/pr-review` of PR #8 at head `b34797f`, after revision 4: two new read-only subagents, a purpose review and an instruction review, both Opus because the PR changes about 5 600 lines. Full reports are kept outside the repository (session scratchpad). The purpose reviewer knitted deck and skripta at the head (all hidden checks pass), recomputed the values of revision 4 from the data and found them correct. Every finding was checked against the head before it was reported. Nothing had to change before merge. Decision by Ondřej Mottl on 2026-12-10: „Fix as recommended“.

Changes:

- **Slide 38:** the coefficient excerpt under `summary(object = mod_napaden)` is printed as in the full output on slide 27 (`digits = 4`, with significance stars, without their legend); before, the two slides showed the same table with different digits.
- **Named arguments:** the hidden calls added by the PR to functions without `...` now name their arguments: in the deck `invisible()`, `nrow()`, `is.unsorted()`, `ceiling()` and two `dplyr::filter()` calls; in the skripta `floor()`, `abs()`, `ceiling()` and `dplyr::if_else()`. Calls with `...` (`as.integer()`, `diff()`) are unchanged.
- **Hidden code:** the `levels()` call on slide 41 starts on a new line after `<-`.
- **Slide 43:** the reason for the Poisson SD in *Interpretations* is corrected (see there); the slide itself is unchanged.
- **Speaker note of slide 27:** the AIC comparison comes in the distance part, or, if that part is skipped, in the skripta and the practical.
- **Records:** the slide-number convention (PDF pages; the browser counter is one higher from slide 4 on) under *Record*, and the basis of revision 4 (the author's comments and decisions as the approved plan; story-map rows to be confirmed with the approval) in the header.

Checks required after a deck revision, done for revision 4 on 2026-12-10:

- **Copy audit** (`student-facing-language.md`, four passes) of the changed slides 15, 25, 27, 28, 31, 33, 34, 41 and 43 and the skip notes of the distance part. Heading strip: the new heading „Co vrátí predict() se standardní chybou?“ sits between the slide on the scale of `predict()` and the interval slide and keeps the content narrative; the repeated headings of slides 21–22 and 28–30 are intended. Visible copy: no author cues. First use: the two-group linear model and the 95% interval (slide 15), the column `Estimate` (slide 27), list elements selected with `$` (slide 33), variance and standard deviation (slides 41 and 43) are known from earlier lessons; √μ and the segment μ ± SD are explained on slide 43. Read-aloud: natural Czech; no change. One speaker note was corrected (slide 27, see above).
- **Click steps:** DeckTape captured all 187 click steps of the synchronized HTML; the steps of slides 15, 25, 27, 28, 31, 33, 34, 38, 41 and 43 were checked. Each slide opens with its question or code, and answers and takeaways follow on later clicks. On slide 41 the takeaway comes with the table and the line chart on the same click, as on `main` before this PR; unchanged.
- **Standing practices:** `R/check_prior_practices.R L11`, run from `_internal`: 59 applied, 2 missing, the same as before revision 4 (`plot_residual_qq` and `show_groups_in_plot` in `Exercises/cviceni.R`, recorded in the exercise record).

Renders: skripta with `R/render_skripta.R` (R 4.5.1), exit status 0, all hidden checks passed, 68-page PDF; its HTML is identical to the committed one, because only hidden code changed. Deck in synchronized mode (quiz inputs unchanged, checksum `e8a94832…`): `_pollslive` run 48534103874 "PollsLive sync" succeeded; 72 slides, exit status 0; `pollslive/generated/status.json` mode `sync`; the HTML has the same three public poll links as the deck on `main`, and no credential or management URL; `docs/index.html` is identical to `Presentation/presentation.html`. Slide 38 was checked on a page image of the PDF. The theme sync again changed only line endings of `theme/brand_manifest.json`, `theme/presentation_components.scss`, `Learning_materials/skripta_theme.typ` and `R/render_presentation.R`; they are not part of this revision.

Gap in the review: the corrections of this round were not reviewed independently again.

### Author's approval of revision 4 (2026-12-10)

Stage 5: deck revision 4 (72 slides) approved by Ondřej Mottl on 2026-12-10 („Revision 4 approved, as recommended“), after the page images of the changed slides, the third PR review and the checks recorded above. The approval covers the four interpretations of his comments (formulas on slide 31, the new slide 33, mean and variance as two lines on slide 41, the Poisson SD on slide 43 with the corrected reason) and confirms the story-map rows marked „(revision 4)“.

Presentation readiness: ready to merge, as marked in "Decision" above. The merge itself is Ondřej Mottl's decision; at the squash merge, a message in the commit format, for example `L11 GLM: revise deck, skripta and exercise after the author's review`, rather than the default title with „(#8)“.
