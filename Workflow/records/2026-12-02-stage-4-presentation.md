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

One question carries the deck: **Které duby napadá ochmet a kolik ho na nich roste?** On slide 2 students guess how much more likely a 40 cm stem is to be infected than a 20 cm stem. Slide 27 answers the guess, and slide 60 answers the whole question.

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

`Internal role` and `Speaker note` are backstage. `Student-facing heading` is the exact proposed visible title. Headings with numbers will compute them inline. No full slide copy has been drafted. Numbers in the speaker notes come from the Stage 2 numerical check and from the merged skripta (`f006f8a`). Numbers that depend on the diameter classes are left as "inline", because the classes changed to equal 7 cm classes on 2026-11-18. On the slides every value will be computed from the data or model objects.

Slides marked **optional** are cut candidates. They stay in the deck, and their speaker note says they can be skipped live.

| Order | Internal role | Student-facing heading | Speaker note |
|---|---|---|---|
| 1 | Question-first title (title image T) | Které duby napadá ochmet a kolik ho na nich roste? | `.course-title .course-title-illustrated` arrival screen: L11, formal title „GLM: binární a početní odezva“, course link, portrait title-image slot `ochmet_titulni.png`. |
| 2 | Visual hook plus personal prediction | Kolikrát častěji napadá ochmet tlusté kmeny? | Left: the skripta photo of a leafless sessile oak with mistletoe clumps (Stefan.lefnaer, Wikimedia Commons, CC BY-SA 4.0; footer credit). Right: two lines of context (a semi-parasitic shrub on oak branches, seeds spread by birds) and the question „Kolikrát pravděpodobněji je napaden kmen o průměru 40 cm než kmen o průměru 20 cm?“ Four equal cards: zhruba stejně; asi dvakrát; asi pětkrát; víc než desetkrát. Show of hands; students remember their choice. Answered on slide 27 (about 47 % versus 3 %, about 16 times; inline). |
| 3 | PollsLive collection | Co si pamatujete z minulé lekce? | Generated by the PollsLive include: QR/link plus three self-paced L10 retrieval questions (approved 2026-10-23; see *PollsLive retrieval proposal*). |
| 4 | Retrieval Q1 (generated) | Kterým výpočtem zjistíte podle modelu Mocninný vztah, kolikrát víc druhů má ostrov stokrát větší? | Approved text, unchanged. The multiplier reading returns on slides 40–41. |
| 5 | Retrieval Q2 (generated) | Krabicový graf hmotností v kilogramech označil 11 z 83 druhů savců jako možná odlehlé. Kolik druhů označí krabicový graf stejných hmotností převedených na z-skóre? | Approved text, unchanged. |
| 6 | Retrieval Q3 (generated) | Grafy residuí modelu Mocninný vztah neukazují žádný zřetelný problém. Co z nich přesto poznat nemůžeme? | Approved text, unchanged. New spoken bridge: L10 left two open points about the islands. Their independence is the topic of the next lesson. The other point was that the species number is a count; this lecture is about counts and yes/no answers. |
| 7 | Learning outcomes | Výsledky učení | Five incremental bullets matching the skripta outcomes. Terms (logistický model, Poissonův model, link funkce) appear only as destinations, with restrained highlights. |
| 8 | Section divider | Ochmet na dubech v Podyjí | Minimal H1. |
| 9 | Source and sampling (G1) | Tisíc kmenů na jedné ploše v Podyjí | G1 (ecologist with binoculars counting mistletoe clumps on leafless oaks) left. Right, four short lines: Matula et al. (2015); plot Nad Šobesem, 2,37 ha; every stem from about 7 cm DBH mapped; mistletoes counted with binoculars in winter 2011/12; former coppice, so many oaks have several stems. Footer: data Dryad, CC0. Speaker note: the published file has 96 infected stems, the paper reports 131 (`data/README.md`). |
| 10 | Data inspection habit | Jeden řádek tabulky představuje jeden kmen | Code left (`read.csv()`, `str()`, `colSums(is.na())`), output right. Quick question: what does one row describe, a tree or a stem? Fragment card (inline): 1 015 rows, no missing values, DBH 6–48 cm, distance 0,3–18,9 m. The stem as the unit is planted for slide 63. |
| 11 | Two responses from one stem | Je kmen napaden a kolik ochmetů na něm roste? | Visible `table(napaden)`, `mean(napaden)`, `table(pocet_ochmetu)`. Quick question: what is the mean of zeros and ones? Fragment: the share of infected stems (9,5 %, inline); 919 stems carry no mistletoe, at most 7 (inline). One question, two answers: ano/ne and kolik. |
| 12 | Three response types, staged panels | Měření, ano/ne a počet: tři druhy odezvy | Three schematic panels from the skripta figure, revealed one by one. Prompt before panel 2: how can observations scatter around a prediction when only 0 and 1 are possible? Panels: a continuous response (temperature, pH) with a normal curve; a binary response with two bars at 0 and 1; a count with bars at 0, 1, 2, … that spread more as the mean grows. „Rozdělení odezvy“ = how observations scatter around the prediction. Distribution names stay off the slide; they are earned on slides 23 and 35. |
| 13 | Transfer, pairs | Jaká odezva to je? | Six scenario cards in a 3 × 2 grid (seed germinated; clutch size; leaf length; pollinator visits in 10 minutes; tadpole survived to metamorphosis; lizard body temperature). Pairs, 1 minute. Fragment badges per card: měření, ano/ne, počet. Speaker note: the type of a variable does not depend on how its values look (L01). |
| 14 | Section divider | Je kmen napaden? | Minimal H1. |
| 15 | Familiar first view, then the question turned around | Jsou napadené kmeny tlustší? | Violin plot with jittered stems in the infected and non-infected colours (skripta figure, presentation canvas). Pair: are infected stems thicker? Fragment: medians 24 versus 30 cm (inline). Then a bridge line: we want the other direction, how likely infection is at a given thickness. |
| 16 | Data moment, think–pair–share (anchor graph) | Jak se podíl napadených kmenů mění s tloušťkou kmene? | Jittered 0/1 stems against DBH, with the share infected per equal 7 cm class as large orange points (anchor graph). 30 s think, then pairs: does the share grow evenly, and what values can it never exceed? Fragment: it grows slowly among thin stems and fast among thicker ones; a share stays between 0 and 1. The thickest class has few stems (inline). |
| 17 | Prediction vote with visible code | Co udělá přímka s odezvou 0 a 1? | Visible `lm(napaden ~ dbh_cm)` (no output). Question: what probability of infection will the line give the thinnest stems? Four equal cards: malou kladnou; přesně nulu; zápornou; přímka pravděpodobnost neodhaduje. Show of hands. |
| 18 | Evidence reveal (anchor graph returns) | Stejná data, ale s přímkou | The anchor graph plus the grey line and its band. Fragment 1: the line estimates a probability, because the mean of 0/1 is a share (slide 11); slope about +1,3 percentage points per cm (inline). Fragment 2, marked with one `.rn-circle-orange`: below 17,6 cm the line gives negative probabilities, for 121 stems (inline). It also underestimates the steep rise among thick stems. |
| 19 | Residual check (**optional**) | Co prozradí residua přímky? | Two panels: residuals against fitted values (two parallel slanted bands) and a two-humped residual histogram. Pair: which familiar check fails? Fragment: the residuals can never be normal, because each stem is either 0 or 1. |
| 20 | Misconception MCQ (blank heading), partner convince | *(prázdný nadpis)* | Blank-heading MCQ box: „Jak přímku pro napadení opravit?“ A: logaritmovat odezvu jako počet druhů na ostrovech; B: záporné odhady nahradit nulou; C: přidat kvadratický člen, aby se přímka ohnula; D: data neměnit, ale změnit, co přímka odhaduje. Partner convince, then circle D. One reason per option from the skripta solution in the speaker note: log(0) does not exist and 0/1 stays two values; zero does not bend the line; a parabola can still leave 0–1. |
| 21 | Concept, step 1: the line keeps its job on its own scale | Přímka, která se ohne do křivky mezi 0 a 1 | Left panel of the two-scale figure only: a purple straight line from deep negative values to positive values, axis „lineární prediktor“. The line may take any value, because it no longer predicts the probability directly. Name „lineární prediktor“. Right half empty, with a question: how do we turn any number into a value between 0 and 1? |
| 22 | Concept, step 2 (repeated heading); animation A1 | Přímka, která se ohne do křivky mezi 0 a 1 | Animation A1 (revision 1), about 4 s, one loop: about 15 stems at chosen diameters move from the straight line on the linear-predictor scale onto the S-curve on the probability scale, with grey connectors. Extreme values press towards 0 and 1, and the order never changes. The PDF and the slide's final state show the static two-panel figure with the class shares as orange points. Fragment: name „link funkce“ (the translation between the two scales) and „logit“ for probabilities; the S-curve is the logistic curve. Caption: „Stejná přímka, dvě škály: čím je lineární prediktor extrémnější, tím víc se pravděpodobnost přimyká k 0 nebo 1.“ |
| 23 | Response distribution as a metaphor (G2); animation A2 | Každý kmen jako nevyvážená mince | G2 (coins weighted differently above thin and thick stems) left. Right: animation A2 (revision 1). Simulated yes/no draws accumulate for stems of 20, 30 and 40 cm, and the running share settles near the model probability (inline). It is labelled „simulace z modelu“ and drawn in light hollow points, never in the grey of data, with `set.seed(900723)`. The PDF and the final state show the skripta figure of the response distribution (two bars per diameter). Every stem is one yes/no draw with its own probability. Name „binomické (Bernoulliho) rozdělení“ and link it back to the middle panel of slide 12. |
| 24 | Fitting; GLM named | Logistický model v R | Visible `glm(formula = napaden ~ dbh_cm, family = binomial, data = data_ochmet)` left; `coef()` output right. `glm` = zobecněný lineární model; `family` chooses the response distribution, and the link comes with it. One line: `lm()` is the special case `family = gaussian`. The coefficients −6,82 and 0,168 (inline) are on the linear-predictor scale, not probabilities. |
| 25 | Worked numbers → symbols | Jak z odhadů vznikne pravděpodobnost napadení? | The skripta two-step path figure (`plot_model_path()`): from 30 cm up to the line and across (−1,79), then up to the S-curve and across (0,14), all inline. Fragment 1: the calculation for 30 cm in words and numbers. Fragment 2: the symbolic form, logit(p) = β₀ + β₁ · průměr and p = exp(·) / (1 + exp(·)), every symbol in words. |
| 26 | Calculation in pairs | Spočítejte pravděpodobnost pro kmen o průměru 40 cm | Evidence card with the two coefficients and the formula from slide 25. Pairs with a calculator, 2 minutes. Fragment: about 0,47 (inline). The 30 cm example stays visible as a pattern. |
| 27 | Predictions with intervals, answers slide 2 | Jak pravděpodobné je napadení kmene o průměru 20, 30 a 40 cm? | Visible `predict(type = "response", se.fit = TRUE)` left; a compact table of probabilities with 95% intervals right (3,0 %, 14,4 %, 47,3 %; inline). Fragment: the 40 cm stem is about 16 times more likely to be infected than the 20 cm stem (inline); compare with your choice on slide 2. |
| 28 | Interpretation, equal steps | Stejných 10 cm, jiný přírůstek pravděpodobnosti | The skripta staircase figure (`plot_model_steps()`) on two scales: equal steps on the linear-predictor scale, unequal steps on the probability scale (+11 and +33 percentage points; inline). `.takeaway-strip`: on the probability scale the effect of 1 cm is not one number, so we read predictions at chosen diameters. |
| 29 | Band (anchor graph returns) | Křivka s pásem spolehlivosti | The anchor graph with the purple S-curve and its 95% band. Recipe in one line: odhad ± 1,96 × standardní chyba, as for the line in the lesson on uncertainty; `predict(interval = "confidence")` does not work for `glm()`. Fragment: the band is narrow among the many thin stems and wide among the few thick ones. |
| 30 | Extrapolation, quick question | Kde křivka končí a kde začínají domněnky? | The S-curve continued as a dashed line beyond 48 cm. Quick question: what probability would the model give a 60 cm stem, and do we know? Fragment: only 17 stems are 40 cm or thicker (inline); the upper half of the S is the shape of the model, not data. |
| 31 | Reading the output table (**optional**) | Co ukazuje tabulka koeficientů? | `summary()` excerpt (coefficient block only). Read as in the lesson on testing: estimate, standard error, `z value`, p. One line: z instead of t, because the binomial model has no separate residual SD. The sign and p are readable directly; the size of the effect is read through predictions. Speaker note: odds and the odds ratio are an optional box in the skripta. |
| 32 | Spine return (mid-lecture) | Co už o ochmetu víme? | `.box-question` repeats the title question. Left `.panel-result`: the probability of infection rises steeply with stem diameter, from about 3 % at 20 cm to about 47 % at 40 cm (inline, with intervals). Right `.panel-question`: how many mistletoes grow on an infected stem, and does the neighbourhood matter? |
| 33 | Section divider | Kolik ochmetů roste na kmeni? | Minimal H1. |
| 34 | Count distribution, prompt | Na většině kmenů neroste žádný ochmet | Bar plot of the count table (919 zeros; inline). Prompt: what happens to the spread of counts as their mean grows? Fragment: mean and variance by diameter class side by side, both growing together (inline). |
| 35 | Concept naming with figure | Jak se rozptylují počty kolem očekávaného počtu? | The skripta Poisson bars for the expected counts at 20, 30 and 40 cm (inline μ). Name „Poissonovo rozdělení“ and „očekávaný počet“ (μ): counts scatter around μ, and their variance equals μ. Link back to the right panel of slide 12. (Speaker note on the `rpois()` task of the previous lesson removed on 2026-12-09: the L10 exercise has no such task.) |
| 36 | Prediction and reveal | Co udělá přímka s počty? | Quick vote with visible `lm(pocet_ochmetu ~ dbh_cm)`: will the line give negative counts? Fragment 1: yes, for 160 stems (inline). Fragment 2: the residual plot fans out (heteroskedasticita). The same failure as on slide 18. |
| 37 | Callback to the islands, quick question | Pomůže logaritmus počtů jako u ostrovů? | Question: in the previous lesson we logged the species counts. Why not log the mistletoe counts? Fragment: 919 stems have 0, and log(0) does not exist; the islands had no zero. |
| 38 | Concept: log link for counts (two scales) | Logaritmujeme očekávaný počet, ne data | The skripta two-scale Poisson figure: a purple straight line for log(μ) left, an exponential curve on the count scale right. The data stay as they are; the logarithm is applied to the expected count, which is always positive, so zeros do not matter. `.box-warning` in one line: logaritmus dat (minulá lekce) versus logaritmus očekávaného počtu (Poissonův model). |
| 39 | Fitting | Poissonův model v R | Visible `glm(formula = pocet_ochmetu ~ dbh_cm, family = poisson, data = data_ochmet)` left; `coef()` output right (slope 0,151; inline). The same call as on slide 24, only `family` changes. |
| 40 | Prediction vote, then the multiplier | O kolik procent víc ochmetů čekáme na kmeni tlustším o 1 cm? | Evidence card: slope 0,151 on the scale of log(μ). Four equal cards: o 0,151 ochmetu víc; o 15,1 % víc; asi o 16 % víc; 0,151krát víc. Show of hands. Fragment: `exp(0,151)` = 1,163, so +16 % per cm, 95% interval from `exp(confint())` (inline). Callback: the same rule as for the islands (Q1 on slide 4): on a log scale the slope becomes a multiplier. |
| 41 | Misconception MCQ, partner convince; figure A3 | Kolikrát víc ochmetů čekáme na kmeni tlustším o 10 cm? | Options: A: o 160 % víc (10 × 16 %); B: asi 4,5krát víc; C: o 1,5 ochmetu víc; D: asi 1,16krát víc. Partner convince, then circle B (1,163¹⁰ = 4,54; inline). Fragment, figure A3 (revision 1): two staircases over ten 1 cm steps, purple bars multiplying by 1,163 each step up to 4,5, against grey bars adding 16 % each step up to 2,6 (inline). Speaker note: per-cm multipliers multiply, they do not add. |
| 42 | Predictions with band | Kolik ochmetů čekáme na kmeni o průměru 20, 30 a 40 cm? | The skripta figure: jittered counts, class means, the purple curve and its band. Fragment: 0,05, 0,23 and 1,06 mistletoes per stem, read as about 5, 23 and 106 per 100 stems (inline). |
| 43 | Section divider | Odpovídá model datům? | Minimal H1. |
| 44 | Familiar checks do not apply; what replaces them | Proč u těchto modelů nekontrolujeme normalitu residuí? | Small copy of the slide 12 panels. Quick question: should the residuals of a model for 0/1 or for counts look normal? Fragment: no, the response is not normal by design. Three questions replace the familiar checks: Sedí odhady na pozorované podíly a počty? Je rozptyl takový, jaký model čeká? Neřídí výsledek jeden kmen? |
| 45 | Binary fit check (anchor graph returns) | Sedí očekávané podíly napadených kmenů? | The skripta observed-versus-expected figure by equal classes (orange observed, purple expected). Pair: is there an arch, as in the tree residuals two lessons ago? Fragment: a weak arc only, one class above the curve and the others slightly below (inline). No systematic problem. |
| 46 | Prediction, then reveal | Kolik kmenů s jedním, dvěma a více ochmety model očekává? | Three equal cards first: kmeny bez ochmetu; kmeny s jedním keřem; kmeny se třemi a více keři. Question: where will the model miss most? Fragment: the skripta difference figure, observed minus expected (inline: too few single mistletoes, too many large clusters). |
| ~~47~~ removed in revision 2 | Overdispersion named; line-up S1 | Rozptylují se počty víc, než Poissonův model připouští? | Line-up S1 (revision 1) first: eight small panels of variance against mean by diameter class, seven simulated from the fitted Poisson model (`rpois()` at the fitted means, `set.seed(900723)`) and one from the real data in a random position. Prompt: which panel is the real data? Fragment: the real panel is marked; its points lie above the dashed line variance = mean, while the simulated ones scatter around it. Footer „simulace z modelu“. Then the skripta variance-against-mean figure for the real data. Fragment 1: the dispersion ratio from the visible one-line calculation (1,67; inline); a Poisson model expects about 1. Name „nadměrný rozptyl“. Fragment 2: `.box-rule` „Jak číst disperzní podíl“ in short form (near 1 fine, much larger serious; no hard threshold). |
| 47 | Interpretation with metaphor (G3) | Proč ochmet roste ve shlucích? | G3 (mistle thrush feeding on a fruiting mistletoe and leaving seeds in the same crown) left. Right: a possible mechanism, labelled as such (birds return to fruiting shrubs, an infected branch spreads further). Consequence: standard errors and intervals are somewhat too narrow (about 1,3 times; inline), but the corrected multiplier interval still lies clearly above 1, so the conclusion stands. A model for counts with extra spread exists (negativně binomický model); it is only named. |
| ~~49~~ removed in revision 2 | L10 promise fulfilled (**optional**) | Jak by Poissonův model popsal počty druhů na Galapágách? | Two compact cards: the L10 power law (exponent 0,389, 95% interval 0,30–0,47) versus the Poisson model (0,338, interval much narrower; inline). Fragment: dispersion ratio about 23 (inline), so the narrow interval is far too optimistic; for the islands the log route of the previous lesson was reasonable. |
| 48 | Influential stems (**optional**) | Ovlivňuje některý kmen model výrazně? | Cook's distance plot for the Poisson model with the 4/n line. Fragment: the largest value belongs to the thickest stem (48 cm, no mistletoe); without it `exp(b)` changes from 1,163 to 1,173 (inline); nothing changes in substance. With 1 015 stems the 4/n line flags many stems; it is a pointer, not a rule, and stems are never deleted. |
| 49 | Section divider | Záleží i na vzdálenosti od napadeného kmene? | Minimal H1. |
| 50 | Prediction, then evidence | Jak daleko je to k nejbližšímu napadenému kmeni? | Question first: do stems close to an infected stem have a higher chance of infection? Show of hands. Fragment: the skripta share-by-distance figure on a log axis (46 % below 1 m, a few percent further away; inline). One line: log distance, because multiples matter (previous lesson). Fragment: correlation with DBH only −0,12 (inline), so the two predictors do not stand in for each other. |
| 51 | Prediction vote, then AIC table | Který model popisuje napadení nejlépe? | Four equal cards: jen průměr kmene; jen vzdálenost; průměr + vzdálenost; průměr × vzdálenost (interakce). Vote. Fragment: AIC/ΔAIC table with the null model (inline). The additive model wins; the interaction is only 0,7 worse, so the simpler model is kept. Same response and same stems, as in the lesson on model selection. |
| 52 | Conditional reading | Co říká každý prediktor při stejné hodnotě toho druhého? | The skripta figure: probability against distance for two diameters. Fragment: at 30 cm about 32 % at 1 m versus about 5 % at 16 m (inline). `.box-warning` in one line: association, not cause. |
| 53 | Prediction vote, then AIC table | Vybere počet ochmetů stejný model? | Cards: ano, aditivní model; ne, model s interakcí. Show of hands. Fragment: AIC table for counts; the interaction wins clearly (ΔAIC of the additive model 9,6; inline). One line: nadměrný rozptyl pushes AIC towards complex models, but the interaction stays clear after accounting for it. AIC compares models only within one response. |
| 54 | Interaction read through slopes | Klesá počet ochmetů se vzdáleností u tenkých i tlustých kmenů stejně? | The skripta figure: expected count against distance for 20, 30 and 40 cm on log axes. Pair: on which stems does the count fall most steeply? Fragment: per doubling of distance × 0,50, × 0,65 and × 0,84 (inline, with intervals). Read as the tree-volume interaction three lessons ago. |
| 55 | Interpretation with metaphor (G4) | Proč se počet ochmetů na tlustých kmenech se vzdáleností mění méně? | G4 (a mistle thrush perching in a large crown far from other infected stems, next to a thin stem with a small crown) left. Right, labelled as a hypothesis: on thin stems mistletoe appears almost only right next to an infected neighbour; large crowns may attract birds from farther away. Few thick stems lie close to infected ones, so the 40 cm curve is the least certain. `.takeaway-strip`: whether a stem is infected and how many mistletoes it carries are two questions, and they can need two models. |
| 56 | Section divider | Co víme o ochmetu na dubech? | Minimal H1. |
| 57 | Silent write, then pair | Napište závěr o ochmetu dvěma větami | Evidence card (inline): predictions at 20 and 40 cm with intervals for both responses, the distance effect at 30 cm, the dispersion ratio. Sentence stems: „Pravděpodobnost napadení i očekávaný počet ochmetů …“ and „Hlavním omezením je …“. 40 s, then compare with a neighbour. |
| 58 | Spine answer | Na kterých dubech ochmet roste? | `.box-result` (inline): infection and expected counts rise steeply with stem diameter; stems near an infected stem are more often infected, and thin ones carry clearly more mistletoes there. Limitations: one stand; moderate overdispersion; stems of multi-stem trees; 32 % of infected stems have another infected stem within 1 m, against 4 % of the others (inline). Callback to slide 2. |
| 59 | Rule synthesis | Jak vybrat model podle odezvy | `.box-rule` table: odezva → rozdělení → `family` → link funkce → jak číst výsledek (lm: units; binomial: predicted probabilities; Poisson: `exp(b)` multipliers) → co kontrolovat. Fragment: when `lm()` or a logarithm of the data is still reasonable: large counts without zeros and with roughly constant spread. |
| 60 | Key-ideas summary | Co si odnést | Five one-line takeaways from the skripta summary, with semantic highlights. |
| 61 | Closing question and next-lesson bridge (G5) | Jsou kmeny jednoho stromu nezávislá pozorování? | G5 (a multi-stem coppice oak with several stems on one old stump, mistletoe on two neighbouring stems) left. Right: the former coppice, the close infected neighbours from slide 60, and a table without a tree ID. Pairs: what does one row describe, and are two stems from one stump two independent answers? Do not answer; the next lesson takes this up. |

### Planned totals

61 visible slides after revision 2 (63 in the approved revision 1; the rows of the two removed slides stay in the map, struck through):

- 6 H1 dividers (8, 14, 33, 43, 49, 56), matching the six skripta parts;
- 4 PollsLive slides (3–6);
- 1 blank-heading MCQ (20);
- 1 repeated heading (21–22);
- 3 optional slides (19, 31, 48); without them the deck has 58 slides;
- 5 in-deck illustrations (G1 on 9, G2 on 23, G3 on 47, G4 on 55, G5 on 61) and the title image (1);
- 1 photograph (2, from the skripta).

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

Concept blocks are grouped by the planned section dividers. Read each row as the state before and after its slides.

| Concept block | May assume before | Introduced or earned here | Must not assume yet | Evidence or experience |
|---|---|---|---|---|
| 1 — Hook, retrieval, outcomes (1–7) | Parasitic plants and bird dispersal (biology); L10: power law and multiples on log axes, z-score versus logarithm, residual plots and their limits; the L10 limitation "the species number is a count". | The lesson question; a personal guess about probability by thickness; retrieved L10 ideas. | Any GLM vocabulary; the mistletoe data. | Photo, vote, three L10 evidence-reading questions. |
| 2 — Part A: data and response types (8–13) | `read.csv()`, `str()`, missing values, jednotka pozorování (L00–L02); `table()`, mean (L01–L02); normal distribution as the residual reference (L10); variable types (L01). | The plot and sampling; the stem as the unit; mean of 0/1 = share; three response types by how they scatter. | Distribution names; links; fitting. | Visible code and output; three-panel figure; six scenarios. |
| 3 — Part B: first view and the failing line (14–20) | Group comparison plots and median (L01, L06); binning (L01); `lm()`, slope, residual plot and histogram (L03, L10); the L10 log route; quadratic term (L10). | Infected stems are thicker; the share rises faster among thick stems and stays in 0–1; the line gives impossible probabilities; transforming the data cannot fix 0/1. | The S-curve as a model; the term link funkce. | Violin plot, anchor graph, line, residuals, MCQ. |
| 4 — Part B: link and logistic model (21–24) | Block 3; β notation (L06–L10). | lineární prediktor, link funkce, logit, the logistic S-curve; binomické (Bernoulliho) rozdělení as yes/no draws; `glm()`, `family = binomial`, GLM; `lm()` as `family = gaussian`. | Odds as the main reading. | Two-scale figure in two steps; G2 figure; visible code. |
| 5 — Part B: reading the model (25–31) | Block 4; `exp()` (L10); `predict(newdata)` and confidence intervals (L04); extrapolation (L03–L04); `summary()` columns and p-values (L03–L05). | Linear predictor → probability by hand; predictions with intervals; the effect on the probability scale is not one number; the band recipe with `se.fit`; the S beyond the data is model shape; z instead of t. | Counts. | Path figure, calculation, table, staircase, band, dashed extrapolation. |
| 6 — Spine return (32) | Blocks 2–5. | What the logistic model has answered; the open question about counts and neighbourhood. | — | Two panels. |
| 7 — Part C: counts and the Poisson idea (33–38) | Block 2 (count panel); mean and variance (L01); skewness and the L10 log route; heteroskedasticita (L03, L10); blocks 3–4. | Mean and variance rise together; Poissonovo rozdělení and očekávaný počet μ; the line fails for counts too; log(0) blocks the data route; the logarithm of μ instead of the data. | `exp(b)` for counts. | Bar plot, class table, Poisson bars, `lm()` reveal, two-scale figure. |
| 8 — Part C: fitting and reading (39–42) | Block 7; the L10 rule "on log axes the slope becomes a multiplier" (retrieved in Q1); blocks 4–5. | `family = poisson`; `exp(b)` and `exp(confint())` as a percentage per cm; multipliers multiply over 10 cm; expected counts with a band, per 100 stems. | — | Visible code, vote, MCQ, figure. |
| 9 — Part D: model checks (43–50) | Normality checks (L03, L10); arch in tree residuals (L09–L10); blocks 2, 5, 7–8; Cook's distance and 4/n (L03, L05, L09); L10 power law and its interval. | Why normality checks have no reference here; observed versus expected for shares and count frequencies; clumping; nadměrný rozptyl and the dispersion ratio; too-narrow intervals; the negative binomial model named; Poisson on the islands (optional); Cook's distance on `glm()` (optional). | Fitting a negative binomial model. | Figures, prediction cards, G3. |
| 10 — Part E: distance and model choice (51–57) | Log scale (L10); correlation of predictors (L07); AIC and ΔAIC (L09); interaction read through slopes (L08); conditional coefficients (L07); association versus cause (L02); blocks 5, 8, 9. | Distance effect concentrated near infected stems; additive model for infection; interaction for counts; per-doubling multipliers; two questions, two models (hypothesis labelled). | The stems-of-one-tree caveat (slide 60). | Votes, AIC tables, curves, G4. |
| 11 — Close (58–63) | All blocks. | A cautious conclusion on the response scale with limitations; the rule "model podle odezvy"; an open question about independence of stems. | The answer to the closing question (next lesson). | Silent write, result box, rule table, G5. |

### PollsLive retrieval-block knowledge state

| Question | Students may assume | Evidence on screen | Must not assume |
|---|---|---|---|
| Q1 | L10 power law; slope on log axes as an exponent. | L10 coefficient table of Mocninný vztah. | Any L11 idea, including `exp(b)` for counts (it comes on slide 40). |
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
| 16 | Describe the share along DBH | Think–pair–share |
| 17 | What the line gives thin stems | Vote with visible code |
| 20 | How to repair the line | Blank-heading MCQ, partner convince |
| 26 | Probability for 40 cm | Pairs with calculator |
| 30 | Probability for 60 cm | Quick question |
| 34 | Spread as the mean grows | Prompt |
| 36–37 | Line on counts; why not log the counts | Quick vote and question |
| 40–41 | Reading the slope; 10 cm multiplier | Vote, then MCQ with partner convince |
| 44–46 | Should residuals be normal; where Poisson misses | Quick question, prediction cards |
| 50–54 | Distance effect; which model wins (twice); steepest decline | Votes and pairs |
| 57 | Conclusion in two sentences | Silent write, then pair |
| 61 | Are stems of one tree independent? | Pairs, left open |

No stretch is longer than about 8 content slides without an interaction.

## Visual vocabulary (planned)

- **Semantic colours** as in the skripta: grey data, purple model, orange focus (observed class shares and the current contrast). Infected and non-infected stems keep their own skripta colours on the violin plot only.
- **Text highlights:** `.text-hgl-indigo_velvet` for model quantities and the linear-predictor scale; `.text-hgl-orange` for the current contrast or question; `.text-hgl-graphite` for observed data.
- **Two-scale cue:** every two-scale figure (slides 21–22, 25, 28, 38) labels the left panel „škála lineárního prediktoru“ and the right „škála pravděpodobnosti“ or „škála počtu“. The same labels appear in text highlights.
- **Anchor graph:** jittered 0/1 stems with orange class shares (slide 16). It returns with the line (18), the S-curve (22), the band (29) and the observed-versus-expected check (45).
- **Interaction cue:** vote cards with equal styling for predictions; one blank-heading MCQ (20); `.panel-olive` for pair tasks.
- **Teaching diameters:** 20, 30 and 40 cm, always in the same order and with the same tints of the model colour (skripta convention), on slides 2, 23, 27, 42, 56 and 59.
- **Simulated values** (A2, S1) use light hollow points or panels with a „simulace z modelu“ label, never the grey of data.
- No `·` separators in student text; vote options are separate cards.

## Generated illustration plan

### Shared visual language

Warm storybook natural-history watercolour and gouache with gentle academic humour and natural anatomy. Recurring characters: the mistle thrush (*Turdus viscivorus*), sessile oaks with yellow-brown mistletoe clumps in winter, and one field ecologist. `_brand` palette as accents; grey for context, purple and graphite for structure, orange only as a small focus accent. No text, numbers, letters, axes, charts, logos or watermarks. Reference assets: the skripta photo (`Learning_materials/images/ochmet_dub_zima.jpg`, CC BY-SA 4.0) for the look of the mistletoe; L08 `krabi_titulni_ilustrace.png` and L10 `ostrovy_titulni.png` for composition, painterly style and transparency only.

### In-deck series

| Id | Slide | File | Teaching role | Prompt sketch |
|---|---|---|---|---|
| G1 | 9 | `ochmet_pocitani_dalekohledem.png` | How the data were collected: counting mistletoe clumps with binoculars in winter, one stem at a time. | A field ecologist in a winter coat looks up through binoculars at leafless oak stems on a slope; several stems rise from one old stump; yellow-brown mistletoe clumps in some crowns; a notebook in hand. |
| G2 | 23 | `ochmet_nevyvazene_mince.png` | Each stem is a yes/no draw with its own probability. | Above a thin and a thick oak stem hang two large coins, one tilted towards the bare side and one towards a side with a mistletoe sprig; a mistle thrush watches from a branch. |
| G3 | 47 | `ochmet_drozd_shluky.png` | A possible mechanism of clumping: birds return to fruiting mistletoe and leave seeds in the same crown. | A mistle thrush eating yellow mistletoe berries in an oak crown, sticky seeds on nearby twigs, several clumps close together in one crown and none in the neighbouring crown. |
| G4 | 55 | `ochmet_velka_koruna.png` | The labelled hypothesis for the interaction: large crowns may attract birds from farther away. | A wide oak crown with a perching thrush and a flight path from far away, next to a slender oak with a small crown near an infected neighbour. |
| G5 | 61 | `ochmet_parezina.png` | Bridge to the next lesson: stems of one tree are not separate trees. | A multi-stem coppice oak, four stems from one old stump, mistletoe on two neighbouring stems; a thrush on the stump; a hint of a numbered tag on each stem without legible numbers. |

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
- Where the bridge to the next concept happens: slide 32 (spine return), slide 37 (islands callback), slide 44 (what replaces the normality checks) and slide 63 (bridge to the next lesson).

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
- [ ] Presentation PR ready to merge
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
