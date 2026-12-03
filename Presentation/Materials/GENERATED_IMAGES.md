# L11 generated images

Record of every AI-generated image planned for `Presentation/presentation.qmd`, as required by `_internal/.ai/authoring/presentation.md`. The plan (title image T and in-deck illustrations G1–G5) was approved by Ondřej Mottl on 2026-12-02 and is recorded in `Workflow/records/2026-12-02-stage-4-presentation.md` (section *Generated illustration plan*).

No image has been generated yet. Every planned slide has a reserved slot (`include_optional_figure()`) that shows the image and the AI disclosure („Ilustrace vytvořená pomocí AI.“, from `ai_disclosure()`) automatically once the file exists in `Presentation/Materials/`. Until then the slot shows the fallback listed below or stays empty, without a disclosure caption and without placeholder text. Slots with a fallback switch their alt text together with the image.

## Series identity

- Recurring cast: the mistle thrush (*Turdus viscivorus*) and one field ecologist (winter coat, binoculars, plain notebook). Both keep the same appearance in every image, including the title image.
- Setting: a sessile-oak (*Quercus petraea*) forest on a slope above a river valley in winter (Podyjí); many oaks are former coppice with several stems from one old stump; yellow-brown evergreen mistletoe clumps (*Loranthus europaeus*) in the bare crowns.
- Style: warm storybook natural-history watercolour and gouache; gentle academic humour; natural anatomy of birds, trees and people.
- Palette: `_brand` palette as accents only. Grey for context, purple and graphite for structure, orange only as a small focus accent. No large purple or orange areas, so that the deck's semantic colours (grey data, purple model, orange focus) stay free.
- Global constraints: no text, letters, numbers, axes, tick marks, charts, logos or watermarks. No image may show a numerical result or the answer to a prediction the students make (the opening 20 cm versus 40 cm guess, the dispersion check, the model choice).
- Format: 4:3 for the in-deck images (they sit in a column beside slide text); 3:4 portrait PNG with transparency for the title image.
- Reference assets for every image: the skripta photo `Learning_materials/images/ochmet_dub_zima.jpg` (Stefan.lefnaer, Wikimedia Commons, CC BY-SA 4.0) for the look of mistletoe clumps in a leafless oak crown only, not for composition; L08 `krabi_titulni_ilustrace.png` and L10 `ostrovy_titulni.png` for painterly style, composition and transparency only, never as a source of subjects.

## Title image

| Field | Value |
|---|---|
| File | `ochmet_titulni.png` |
| Slide | 1, arrival screen „Které duby napadá ochmet a kolik ho na nich roste?“ (`.course-title-illustrated`, slot in `.course-title-illustration`) |
| Teaching role | Introduces the lesson question, the oaks with mistletoe and the cast. Shows no result. |
| Fallback | None; the slot stays empty and the caption stays empty. |
| Status | planned (generate after G1–G5 exist and use them as references) |
| Reference assets | G1–G5 once generated; `Learning_materials/images/ochmet_dub_zima.jpg` (CC BY-SA 4.0; mistletoe look only); L08 `krabi_titulni_ilustrace.png` or L10 `ostrovy_titulni.png` (style, composition and transparency only). |
| Prompt | Use case: illustration-story / compositing. Warm storybook natural-history watercolour and gouache illustration, 3:4 portrait, PNG with genuine transparency and an irregular painterly vignette that fills almost the whole canvas, with no rectangular backdrop and no sky fill. Lower foreground: the field ecologist from the series (winter coat, binoculars raised, plain notebook under the arm) stands beside an old oak stump on which a mistle thrush perches. Upper half: the leafless crowns of several sessile oaks on a winter slope rise behind them; some crowns carry dense yellow-brown mistletoe clumps, others none; one oak grows as several stems from a single old stump. Composition tall and compact, readable at about 380 px wide on a deep purple slide. Gentle academic humour, natural anatomy. Brand accents only as small touches: a little deep purple in the shadows, one very small orange accent. No text, numbers, letters, axes, charts, logos or watermarks. |
| Alt text | „Terénní ekolog s dalekohledem a drozd brávník na starém pařezu; nad nimi se zvedají zimní koruny dubů se žlutohnědými shluky ochmetu. Ilustrace vytvořená pomocí AI.“ |
| Caption | „Ilustrace vytvořená pomocí AI.“ (shown only when the file exists) |
| Acceptance | The cast matches G1–G5; mistletoe clumps read clearly as clumps in bare crowns; no chart elements; readable on the indigo title background in HTML and PDF. |

## In-deck illustration series

| ID | File | Slide | Teaching role | Fallback until generated | Status |
|---|---|---|---|---|---|
| G1 | `ochmet_pocitani_dalekohledem.png` | 9, „Tisíc kmenů na jedné ploše v Podyjí“ | How the data were collected: counting mistletoe clumps with binoculars in winter, one stem at a time; several stems from one stump. | Skripta photo `ochmet_dub_zima.jpg` (copied to `Presentation/Materials/`), with its own alt text and photo credit in the footer | planned |
| G2 | `ochmet_nevyvazene_mince.png` | 23, „Každý kmen jako nevyvážená mince“ | Each stem is one yes/no draw with its own probability (binomial response distribution). | None; the slot stays empty | planned |
| G3 | `ochmet_drozd_shluky.png` | 47, „Proč ochmet roste ve shlucích?“ | A possible mechanism of clumping: birds return to fruiting mistletoe and leave seeds in the same crown. Labelled as a possible explanation on the slide. | Difference figure of slide 46 (`ochmet_rozdil_poctu.png`, observed minus expected stems by number of mistletoes) | planned |
| G4 | `ochmet_velka_koruna.png` | 55, „Proč se počet ochmetů na tlustých kmenech se vzdáleností mění méně?“ | The labelled hypothesis for the interaction: large crowns may attract birds from farther away, small crowns get mistletoe mainly next to an infected neighbour. | Figure of slide 54 (`ochmet_pocet_vzdalenost.png`, expected count against distance for 20, 30 and 40 cm) | planned |
| G5 | `ochmet_parezina.png` | 61, „Jsou kmeny jednoho stromu nezávislá pozorování?“ | Bridge to the next lesson: stems of one tree are not separate trees. | None; the slot stays empty | planned |

None of the five slots sits on a prediction or MCQ slide; G2 sits beside the reveal of the response distribution and shows no probability values.

### G1 — `ochmet_pocitani_dalekohledem.png`

- Prompt: Warm storybook natural-history watercolour and gouache illustration, 4:3. A winter sessile-oak forest on a gentle slope above a river valley; the oaks are leafless. The field ecologist from the series, in a winter coat, stands on the slope and looks up through binoculars at the crown of one oak stem; a plain notebook with blank pages is tucked under one arm. Several oak stems rise from a single old stump in the foreground, a former coppice; some crowns carry dense yellow-brown mistletoe clumps, others carry none. A mistle thrush sits on a branch in the background. Calm, curious mood with gentle academic humour; natural anatomy. Brand accents only as small touches. No text, numbers, letters, tally marks, tick marks, charts, logos or watermarks; the notebook pages are blank.
- Alt text: „Terénní ekolog v zimním kabátě se na svahu dívá dalekohledem do holých korun dubů; několik kmenů vyrůstá z jednoho starého pařezu a v některých korunách jsou žlutohnědé shluky ochmetu.“
- Alt text of the fallback photo: „Osamělý dub bez listí pod modrou oblohou; v koruně jsou mezi holými větvemi vidět žlutohnědé shluky keřů ochmetu.“
- Acceptance: one stem is clearly being looked at; multi-stem stumps are visible; the notebook shows no marks or numbers.

### G2 — `ochmet_nevyvazene_mince.png`

- Prompt: Warm storybook natural-history watercolour and gouache illustration, 4:3. Two leafless oak stems stand side by side, one slender and one thick. Above each hangs a large old coin on a thin twig, like a balance: above the slender stem the coin tilts clearly towards its plain, bare face; above the thick stem the coin tilts towards the face that shows a small sprig of yellow-brown mistletoe. A mistle thrush watches the two coins from a branch with a curious, slightly puzzled expression. The tilt must suggest that the thick stem is more likely to get mistletoe without showing how much more likely. Gentle academic humour; natural anatomy. Brand accents only as small touches. No text, numbers, letters, percentages, axes, charts, logos or watermarks; the coins carry no numerals or inscriptions.
- Alt text: „Nad tenkým a tlustým kmenem dubu visí dvě velké mince, každá nakloněná jinak: jedna k holé straně, druhá ke straně se snítkou ochmetu; z větve to pozoruje drozd brávník.“
- Acceptance: the two coins are visibly tilted differently; nothing implies a numerical probability.

### G3 — `ochmet_drozd_shluky.png`

- Prompt: Warm storybook natural-history watercolour and gouache illustration, 4:3. Close view of an oak crown in winter. A mistle thrush perches beside a fruiting mistletoe shrub and eats its berries; sticky seeds cling to the nearby twigs of the same crown, and several mistletoe clumps grow close together in this one crown. The crown of the neighbouring oak, a little further away, is bare and has no mistletoe. Gentle academic humour; natural anatomy of bird and plant. Brand accents only as small touches. No text, numbers, letters, arrows, axes, charts, logos or watermarks.
- Alt text: „Drozd brávník zobe bobule ochmetu v koruně dubu; na okolních větvičkách ulpívají lepkavá semena a v jedné koruně je několik keřů těsně u sebe, v sousední koruně žádný.“
- Alt text of the fallback figure: „Oranžové sloupce rozdílu mezi pozorovaným a očekávaným počtem kmenů: víc kmenů bez ochmetu a se třemi a více keři, méně s jedním keřem, než čeká model.“
- Acceptance: clumping in one crown versus a bare neighbour is obvious; the scene reads as a possible mechanism, not as proof.

### G4 — `ochmet_velka_koruna.png`

- Prompt: Warm storybook natural-history watercolour and gouache illustration, 4:3. On the left a thick old oak with a wide, spreading winter crown, far from any other mistletoe; a mistle thrush glides in towards it from far away across the valley, its flight path suggested only by a few soft brush strokes, no arrows. On the right a slender young oak with a small crown stands right next to a neighbouring stem that carries mistletoe clumps. The field ecologist from the series stands small in the middle distance, comparing the two with binoculars. Gentle academic humour; natural anatomy. Brand accents only as small touches. No text, numbers, letters, arrows, axes, charts, logos or watermarks.
- Alt text: „Široká koruna dubu, na které usedá drozd brávník přilétající zdaleka, vedle štíhlého dubu s malou korunou, který stojí hned u napadeného souseda.“
- Alt text of the fallback figure: „Tři klesající fialové přímky očekávaného počtu ochmetů proti vzdálenosti na logaritmických osách; přímka pro nejtlustší kmen klesá nejméně.“
- Acceptance: the contrast large crown far away versus small crown next to an infected neighbour is clear; no numbers.

### G5 — `ochmet_parezina.png`

- Prompt: Warm storybook natural-history watercolour and gouache illustration, 4:3. A multi-stem coppice oak in winter: four stems grow from one large old stump and share the same roots. Mistletoe clumps grow on two neighbouring stems of this tree. A mistle thrush sits on the stump. Each stem has a small field tag nailed to it, but the tags are blank or blurred, with no legible numbers or letters. The field ecologist from the series looks at the tags with a thoughtful, slightly doubtful expression. Gentle academic humour; natural anatomy. Brand accents only as small touches. No text, numbers, letters, axes, charts, logos or watermarks.
- Alt text: „Vícekmenný dub v bývalé pařezině: čtyři kmeny vyrůstají z jednoho starého pařezu, na dvou sousedních kmenech rostou keře ochmetu a na pařezu sedí drozd brávník.“
- Acceptance: one stump with several stems is unmistakable; tags carry no legible marks; the image raises the question without answering it.

## Provenance

| File | Tool | Generated | Added to repository | SHA-256 |
|---|---|---|---|---|
| `ochmet_titulni.png` | not yet generated | — | — | — |
| `ochmet_pocitani_dalekohledem.png` | not yet generated | — | — | — |
| `ochmet_nevyvazene_mince.png` | not yet generated | — | — | — |
| `ochmet_drozd_shluky.png` | not yet generated | — | — | — |
| `ochmet_velka_koruna.png` | not yet generated | — | — | — |
| `ochmet_parezina.png` | not yet generated | — | — | — |

## Non-generated assets in this folder

- `ochmet_dub_zima.jpg`: unchanged copy of `Learning_materials/images/ochmet_dub_zima.jpg` (Stefan.lefnaer, Wikimedia Commons, CC BY-SA 4.0), used on slide 2 and as the G1 fallback, with the credit in the slide footer.
- `ochmet_dve_skaly_animace.gif`, `ochmet_dve_skaly.png` (A1), `ochmet_mince_animace.gif`, `ochmet_mince.png` (A2), `ochmet_sestava_rozptylu*.png`, `ochmet_rozptyl_prumer.png` (S1), `ochmet_rozdil_poctu.png` and `ochmet_pocet_vzdalenost.png`: figures and animations drawn from the lesson data and models when the presentation renders; they are not AI-generated.
