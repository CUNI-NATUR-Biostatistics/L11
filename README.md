# L11 — GLM: binární a početní odezva

**Výskyt a počet ochmetu na kmenech dubů v Podyjí**

Tento repozitář obsahuje jedenáctou lekci kurzu [Biostatistika a plánování ekologických pokusů (MB120P163)](https://cuni-natur-biostatistics.github.io/) vyučovaného na Přírodovědecké fakultě Univerzity Karlovy.

Úplný přehled kurzu, rozvrh, pravidla hodnocení a materiály ostatních lekcí najdete na [veřejném HUBu kurzu](https://cuni-natur-biostatistics.github.io/).

## O této lekci

Které duby napadá ochmet a kolik jeho keříků na nich roste? Lekce navazuje na transformace a nelineární vztahy z předchozí lekce a ukazuje, jak modelovat odezvu, která není spojité měření, ale odpověď ano/ne nebo počet.

Výuková data pocházejí ze studie R. Matuly a kolegů (2015) z Národního parku Podyjí: 1 015 kmenů dubu zimního na jedné trvalé ploše. U každého kmene známe průměr ve výšce prsou, vzdálenost k nejbližšímu napadenému kmeni a údaj, zda na něm roste poloparazitický ochmet evropský a kolik jeho keříků. Studenti nejprve vidí, proč přímka u odezvy 0/1 předpovídá nemožné pravděpodobnosti a u počtů záporné hodnoty. Potom odhadnou logistický a Poissonův model funkcí `glm()` a jejich výsledky čtou jako predikované pravděpodobnosti, očekávané počty a násobky, vždy s intervalem spolehlivosti.

Důraz je na kontrolu modelu a opatrný závěr: porovnání pozorovaných a očekávaných počtů, nadměrný rozptyl u počtů, které rostou ve shlucích, a výběr mezi kandidátními modely s jedním a dvěma prediktory pomocí AIC.

Odpovědi ano/ne a počty jsou v ekologii běžné (výskyt druhu, počet jedinců, počet napadených rostlin) a zobecněné lineární modely jsou základem, na kterém stavějí modely pro závislá pozorování.

## Výsledky učení

Po prostudování této lekce dokážete:

- rozlišit spojitou, binární a početní odezvu a přiřadit jí vhodné rozdělení a typ modelu;
- vysvětlit, proč se lineární model s normálně rozdělenými residui nehodí pro data typu 0/1 a pro počty;
- odhadnout logistický a Poissonův model funkcí `glm()` a interpretovat jejich výsledky pomocí predikovaných pravděpodobností a počtů s jejich nejistotou;
- číst koeficient Poissonova modelu jako násobek očekávaného počtu a slovy vysvětlit, co dělá link funkce;
- posoudit, zda model odpovídá datům, porovnat kandidátní modely s jedním a dvěma prediktory pomocí AIC a formulovat opatrný biologický závěr.

## Materiály pro studenty

Následující odkazy vedou vždy na nejnovější schválené vydání L11. Rozpracovaná verze ve větvi `main` může být novější, ale není určena jako závazná studijní verze.

| Materiál | Online verze | PDF |
| --- | --- | --- |
| Skripta | [Číst online](https://cuni-natur-biostatistics.github.io/L11/current/learning/) | [Stáhnout PDF](https://cuni-natur-biostatistics.github.io/L11/current/learning/skripta.pdf) |
| Prezentace | [Otevřít slidy](https://cuni-natur-biostatistics.github.io/L11/current/presentation/) | [Stáhnout PDF](https://cuni-natur-biostatistics.github.io/L11/current/presentation/presentation.pdf) |

Pro navazující praktické cvičení je připraven [R skript ke stažení](https://cuni-natur-biostatistics.github.io/L11/current/code/cviceni.R). Skript obsahuje úlohy a kód, se kterými budete pracovat během praktika.

- [HUB kurzu](https://cuni-natur-biostatistics.github.io/) je hlavní vstup ke všem veřejným studijním materiálům.
- [Moodle kurzu](https://dl2.cuni.cz/course/view.php?id=106) slouží zapsaným studentům pro oznámení, testy, zadání, odevzdávání a individuální výsledky.

## Pro vyučující a správce

### Zdrojové a vyrenderované soubory

- `Learning_materials/skripta.qmd` je zdroj skript; výsledky jsou `Learning_materials/skripta.html` a `Learning_materials/skripta.pdf`.
- `Presentation/presentation.qmd` je zdroj slidů; výsledky jsou `Presentation/presentation.html` a `Presentation/presentation.pdf`.
- `Exercises/cviceni.R` je studentský R skript pro praktické cvičení.
- `data/` obsahuje datové soubory specifické pro tuto lekci.
- `R/` obsahuje podporované renderovací a tematické nástroje.
- `theme/` obsahuje synchronizovanou lokální kopii společné vizuální identity kurzu.
- `pollslive/` obsahuje konfiguraci a otázky opakovacího kvízu z lekce L10; slidy obsahují i náhradní otázky pro výuku bez živého hlasování.
- `Workflow/` obsahuje záznamy rozhodnutí, kontrol a schválení během přípravy lekce; není součástí veřejného release balíčku.

### Reprodukovatelné prostředí

Repozitář používá `renv`. Po klonování otevřete `L11.Rproj` a v čerstvé R relaci spusťte:

```r
renv::restore()
renv::status()
```

Kompletní lokální render spustíte podporovaným wrapperem:

```r
source("R/render_all.R")
```

Samostatně lze použít `R/render_skripta.R` nebo `R/render_presentation.R`. Přímé volání `quarto render` obchází synchronizaci sdíleného tématu a nemá se používat pro release render.

### Publikování

`website-release.yml` je explicitní seznam souborů povolených ve veřejném balíčku. Větev `main` vytváří veřejný náhled, zatímco stabilní tag `L11-vMAJOR.MINOR.PATCH-YYYYMMDD` vytváří neměnné vydání a aktualizuje cestu `/L11/current/`.

Podrobný publikační postup je v [`WEBSITE_RELEASES.md`](WEBSITE_RELEASES.md). Postup tvorby a kontroly lekce je v [`Workflow/README.md`](Workflow/README.md).

Před vydáním je nutné zkontrolovat vyrenderované HTML a PDF, úplnost manifestu, provenanci a podmínky použití dat a médií a nepřítomnost neveřejných informací v celém repozitáři.

## Licence

Původní výukový obsah je licencován pod CC BY 4.0 a software pod licencí MIT. Přesné vymezení, doporučená citace a výjimky pro převzatá data, média, fonty, loga a další položky jsou v [`LICENSE.md`](LICENSE.md).
