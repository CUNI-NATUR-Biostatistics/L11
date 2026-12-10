#----------------------------------------------------------#
#
#         L11 — GLM: binární a početní odezva
#    Praktické cvičení v R: ochmet a konkurence
#             Studenti biologie a ekologie
#                       O. Mottl
#                         2026
#
#----------------------------------------------------------#

#----------------------------------------------------------#
# Příprava -----
#----------------------------------------------------------#

#--------------------------------------------------#
## Jak získat a otevřít soubory -----
#--------------------------------------------------#
# Ke cvičení potřebujete čtyři soubory: tento skript cviceni.R a tři datové
# soubory, ochmet_duby.csv, druhy_galapagy.csv a palmer_penguins.csv.
# Všechny najdete na webu kurzu:
# https://cuni-natur-biostatistics.github.io/L11/current/code/cviceni.R
# https://cuni-natur-biostatistics.github.io/L11/current/data/ochmet_duby.csv
# https://cuni-natur-biostatistics.github.io/L11/current/data/druhy_galapagy.csv
# https://cuni-natur-biostatistics.github.io/L11/current/data/palmer_penguins.csv
# Ostatní data jsou součástí každé instalace R.
#
# Jak soubory uložit:
# 1. Vytvořte složku L11_praktikum a v ní podsložku data.
# 2. Soubor cviceni.R uložte do složky L11_praktikum.
# 3. Všechny tři soubory CSV uložte do podsložky data. Jejich jména
#    neměňte.
# Pokud prohlížeč uloží soubory rovnou do složky Stažené soubory,
# přesuňte je odtud na uvedená místa.
#
# Jak otevřít projekt v RStudiu:
# RStudio Project je obyčejná složka, ve které pracujete. RStudio do ní
# přidá soubor .Rproj, pomocí kterého složku příště snadno znovu otevřete.
# Skript, data i výstupy zůstávají samostatnými soubory uvnitř složky.
# 1. V RStudiu zvolte File > New Project > Existing Directory.
# 2. Vyberte složku L11_praktikum a potvrďte Create Project.
# 3. V panelu Files otevřete cviceni.R.
# 4. Přes File > Save As si uložte vlastní kopii, například
#    cviceni_L11_prijmeni.R.
#
# Výsledná složka vypadá takto:
# L11_praktikum/
# ├── L11_praktikum.Rproj
# ├── cviceni.R
# └── data/
#     ├── druhy_galapagy.csv
#     ├── ochmet_duby.csv
#     └── palmer_penguins.csv

#--------------------------------------------------#
## Jak se skriptem pracovat -----
#--------------------------------------------------#
# Hlavní úlohy U01–U06 řešte v uvedeném pořadí, protože na sebe navazují.
# Úlohy navíc N01–N07 jsou dobrovolné. Slouží k dalšímu procvičování,
# klidně i po praktiku, a nemusíte je stihnout.
#
# Většina hlavních úloh pracuje se stejnými kmeny dubů jako přednáška.
# Přednáška popsala napadení ochmetem průměrem kmene. Vy zjistíte, zda
# napadení souvisí i s konkurencí okolních kmenů, a v závěrečné úloze
# rozhodnete, zda je důležitější konkurence, nebo velikost kmene.
#
# Spouštění kódu:
# - Jeden příkaz spustíte tak, že do něj umístíte kurzor a stisknete
#   Ctrl + Enter.
# - Více příkazů najednou označte myší a stiskněte Ctrl + Enter.
# - Výsledky se vypisují v panelu Console, grafy v panelu Plots a vytvořené
#   objekty uvidíte v panelu Environment.
# - Starší grafy si v panelu Plots prohlédnete šipkami vlevo nahoře.
#
# Komentáře a odpovědi:
# - Řádky začínající znakem # jsou komentáře; R je nespouští.
# - Kód pište pod řádek "Vaše řešení". Slovní odpovědi pište jako komentáře.
# - Bloky označené „Ukázka“ jsou hotový kód, ne úkol. Označte všechny jejich
#   řádky a spusťte je Ctrl + Enter; nic odkomentovávat ani přepisovat
#   nemusíte.
#
# Když se něco pokazí:
# Pokud objekty v Environmentu neodpovídají skriptu, zvolte Session >
# Restart R. Restart smaže objekty z paměti, ale uložený skript zůstane.
# Potom spusťte skript znovu shora dolů, včetně ukázek a svých řešení:
# Ctrl + A označí celý skript a Ctrl + Enter ho spustí.

#--------------------------------------------------#
## Výsledky učení a předpoklady -----
#--------------------------------------------------#
# Po cvičení byste měli umět:
# - u odezvy rozpoznat, zda je spojitá, binární, nebo početní, a zvolit
#   k ní rozdělení a argument family,
# - vysvětlit, proč přímka nevyhovuje odezvě ano/ne,
# - odhadnout logistický a Poissonův model funkcí glm() a vyložit výsledek
#   přes predikované pravděpodobnosti s intervaly spolehlivosti,
# - číst exp(sklon) Poissonova modelu jako násobek očekávaného počtu,
# - posoudit, zda model odpovídá datům (pozorované proti očekávaným
#   podílům a četnostem, Cookova vzdálenost, nezávislost), a napsat
#   opatrný biologický závěr.
#
# Navazujeme na předchozí lekce: read.csv(), str(), table(), range(),
# sum(), mean(), quantile(), tapply(), cor(), data.frame(), lm(), coef(),
# confint(), fitted(), residuals(), predict() s argumentem newdata, AIC()
# a cooks.distance() s orientační čarou 4/n. Z přednášky L11 znáte
# glm() s argumentem family = binomial nebo family = poisson, predict()
# s argumenty type = "response" a se.fit = TRUE, násobek exp(sklon)
# a porovnání pozorovaných a očekávaných podílů a četností. Nové funkce
# cut() a dpois() vysvětlujeme v ukázkách, kde je poprvé potřebujete.

#--------------------------------------------------#
## Technická kontrola a data -----
#--------------------------------------------------#
# Spusťte následující řádek. Vypíše verzi R. Očekávané výsledky ve skriptu
# platí pro R 4.0 a novější.
R.version.string

# Následující kód načte všechny tři tabulky. Označte vše až po řádek
# read.csv(file = soubor_tucnaci) včetně a spusťte Ctrl + Enter.
# Cesty k souborům začínají ve složce otevřeného projektu. Pokud soubor
# chybí, R se zastaví a vypíše, co máte zkontrolovat.
soubor_ochmet <- "data/ochmet_duby.csv"
soubor_ostrovy <- "data/druhy_galapagy.csv"
soubor_tucnaci <- "data/palmer_penguins.csv"
if (
  !all(file.exists(c(soubor_ochmet, soubor_ostrovy, soubor_tucnaci)))) {
  stop(
    paste0(
      "Datové soubory nebyly nalezeny. Otevřete projekt L11_praktikum ",
      "a zkontrolujte, že všechny tři soubory CSV leží v podsložce data ",
      "a mají nezměněná jména."
    ),
    call. = FALSE
  )
}
data_ochmet <-
  read.csv(file = soubor_ochmet)
data_ostrovy <-
  read.csv(file = soubor_ostrovy)
data_tucnaci <-
  read.csv(file = soubor_tucnaci)

# data_ochmet: jeden řádek představuje jeden kmen dubu zimního na ploše
# Nad Šobesem v Národním parku Podyjí (1 015 kmenů). Proměnné: kmen (číslo
# kmene), dbh_cm (průměr kmene ve výšce prsou), napaden (1 = roste na něm
# alespoň jeden ochmet, 0 = žádný), pocet_ochmetu (počet keřů ochmetu),
# vzdalenost_napadeny_m (vzdálenost k nejbližšímu jinému napadenému
# kmeni) a index_konkurence (konkurence okolních kmenů, vysvětlíme před
# úlohou U02). Porost je bývalá pařezina, takže mnoho dubů má více kmenů.
# Zdroj: Matula a kol. (2015), PLoS ONE 10: e0127055; data Dryad, CC0.
#
# data_ostrovy: jeden řádek představuje jeden ostrov Galapág (30 ostrovů),
# stejná tabulka jako v lekci L10. Zdroj: Johnson a Raven (1973), Science
# 179: 893–895; balíček faraway, GPL.
#
# data_tucnaci: jeden řádek představuje jednoho dospělého tučňáka ze
# souostroví Palmer v Antarktidě (344 tučňáků tří druhů), stejná tabulka
# jako v lekci L10. Zdroj: palmerpenguins 0.1.1 (K. Gorman, Palmer Station
# LTER), CC0.

# Prohlédněte si strukturu tabulky s kmeny a zkontrolujte, zda v ní
# nechybějí hodnoty. Žádný sloupec by neměl mít chybějící hodnotu.
str(object = data_ochmet)
colSums(x = is.na(x = data_ochmet))

#----------------------------------------------------------#
# Připomenutí: GLM v R -----
#----------------------------------------------------------#
# Tabulka z konce přednášky, podle které volíme model:
#
#   Odezva                  Rozdělení, family         Jak číst výsledek
#   spojitá (měření)        normální, gaussian        sklon v jednotkách
#                           (stejné jako lm())        odezvy
#   binární (ano/ne, 0/1)   binomické, binomial       predikované
#                                                     pravděpodobnosti
#   početní (0, 1, 2, ...)  Poissonovo, poisson       exp(sklon) jako
#                                                     násobek; predikované
#                                                     počty
#
# Co u GLM kontrolujeme:
# - binární odezva: pozorované a očekávané počty napadených ve třídách
#   prediktoru;
# - početní odezva: pozorované a očekávané četnosti kmenů s 0, 1, 2
#   a 3 a více keři;
# - u obou: Cookovu vzdálenost a nezávislost pozorování podle toho, jak
#   data vznikla.
# Normalitu residuí u GLM nekontrolujeme: odezva 0/1 ani malé počty
# normální rozdělení nemají a model ho nepředpokládá.
#
# Predikci s 95% intervalem spolehlivosti spočítá predict() s argumenty
# type = "response" (výsledek na škále odezvy, tedy pravděpodobnost nebo
# počet) a se.fit = TRUE (přidá standardní chybu). Dolní a horní hranice
# intervalu jsou odhad ± 1,96 standardní chyby, stejně jako na přednášce.
# Bez argumentu type vrátí predict() u modelu z glm() hodnoty lineárního
# prediktoru (u logistického modelu často záporná čísla), ne
# pravděpodobnost ani počet.
#
# Funkce confint() u modelu z glm() někdy nejdřív vypíše hlášku „Waiting
# for profiling to be done...“. Je to jen oznámení, že výpočet běží, ne
# chyba.

#----------------------------------------------------------#
# Hlavní úlohy -----
#----------------------------------------------------------#

#--------------------------------------------------#
## Jakých hodnot může odezva nabývat? -----
#--------------------------------------------------#
# InsectSprays je polní pokus se šesti insekticidy (součást R; znáte ho
# možná z úloh navíc v L10). Sloupec count je počet hmyzu na pokusné ploše
# po postřiku. Tabulka trees popisuje pokácené stromy střemchy pozdní
# z lekce L10; sloupec Height je jejich výška ve stopách.

#----------------------------------------#
### Úloha | L11-U01 -----
#----------------------------------------#

# Zadání:
# Představte si, že každá z následujících šesti proměnných je odezvou
# modelu: data_ochmet$napaden, data_ochmet$pocet_ochmetu,
# data_ochmet$dbh_cm, data_ochmet$index_konkurence, InsectSprays$count
# a trees$Height.
# 1. U každé zjistěte, jakých hodnot nabývá. U index_konkurence navíc
#    nakreslete histogram.
# 2. Do komentáře ke každé zapište typ odezvy (spojitá, binární, početní),
#    rozdělení a hodnotu argumentu family.

# Vaše řešení:


# Nápověda 1:
# Rozhoduje, co hodnota znamená: zda je to odpověď ano/ne, počet jedinců
# nebo keřů (celé číslo od nuly výš), nebo výsledek měření na spojité
# škále. To, že jsou hodnoty v tabulce zapsané jako celá čísla, samo
# o sobě nestačí.
#
# Nápověda 2:
# U proměnné s několika málo hodnotami vypíše table() četnost každé
# z nich. U ostatních stačí range() a pohled na prvních několik hodnot
# funkcí head(). Histogram nakreslí hist() s argumentem x.
#
# Očekávaný výsledek:
# napaden: jen 0 a 1, binární odezva, binomické rozdělení, binomial.
# pocet_ochmetu: celá čísla 0 až 7, nejčastěji 0 (919 kmenů); početní
# odezva, Poissonovo rozdělení, poisson.
# dbh_cm: 6 až 48 cm; zapsáno v celých centimetrech, ale je to měření,
# ne počet; spojitá odezva, normální rozdělení, gaussian.
# index_konkurence: asi 0,8 až 23,4, desetinná čísla; spojitá odezva,
# gaussian. Histogram je šikmý doprava: většina kmenů má index mezi 2 a 8,
# jen několik kmenů nad 15. Pro model s touto odezvou by proto mohl
# pomoci logaritmus jako v L10.
# InsectSprays$count: celá čísla 0 až 26; početní odezva, poisson.
# trees$Height: 63 až 87 stop (asi 19 až 27 m; 1 stopa = 0,3048 m, jako
# v L10); spojitá odezva, gaussian.
#
# Interpretace:
# Proč průměr kmene není počet, i když je zapsaný v celých centimetrech?
# Co by se stalo, kdyby ho autoři měřili s přesností na milimetry?

#--------------------------------------------------#
## Co měří index konkurence? -----
#--------------------------------------------------#
# Přednáška a skripta index konkurence nepoužily. V tomto cvičení s ním
# zkoumáte novou otázku: souvisí napadení ochmetem s konkurencí okolních
# kmenů?
#
# Autoři studie spočítali index konkurence (Hegyiho index) pro každý kmen
# z okolních kmenů do vzdálenosti 12 m. Každý soused přispěje svým
# průměrem, který autoři vydělili průměrem sledovaného kmene
# a vzdáleností k sousedovi (ke vzdálenosti v metrech přičetli 1).
# Index proto roste, když je sousedů hodně, když jsou tlustí a blízko,
# a také když je sledovaný kmen sám tenký. Vyšší hodnota znamená silnější
# konkurenci.

#----------------------------------------#
### Úloha | L11-U02 -----
#----------------------------------------#

# Zadání:
# Pracujte s data_ochmet; odezva je napaden, prediktor index_konkurence.
# 1. Vytvořte přímku mod_napaden_konkurence_primka funkcí lm() a vypište
#    její koeficienty.
# 2. Vypište rozsah odhadnutých hodnot a spočítejte, u kolika kmenů je
#    odhadnutá hodnota menší než 0.
# 3. Nakreslete graf residuí (odhadnuté hodnoty na ose x, residua na ose
#    y) s vodorovnou čarou v nule.
# 4. Dvěma větami do komentáře zapište, proč přímka pro tuto odezvu
#    nevyhovuje.

# Vaše řešení:


# Nápověda 1:
# Odhadnutá hodnota přímky pro odezvu 0/1 se čte jako pravděpodobnost
# napadení. Ptejte se, jaké hodnoty pravděpodobnost mít smí. V grafu
# residuí sledujte, kolik různých hodnot může mít odezva a jaký tvar proto
# residua vytvoří.
#
# Nápověda 2:
# Odhadnuté hodnoty vrátí fitted(object = ...) a jejich rozsah range().
# Kmeny se zápornou odhadnutou hodnotou spočítá sum() z porovnání
# odhadnutých hodnot s nulou (operátor <). Graf residuí nakreslí plot()
# s argumenty x a y a čáru abline() s argumenty h = 0 a lty = 2, jako
# v L10.
#
# Očekávaný výsledek:
# Sklon je asi -0,025: s každou jednotkou indexu klesne odhadnutá hodnota
# o 2,5 procentního bodu. Odhadnuté hodnoty sahají asi od -0,37 do 0,20;
# zápornou odhadnutou hodnotu má 55 kmenů, všechny s indexem nad 8,7.
# Nejnižší, asi -0,37, patří kmeni o průměru 6 cm s indexem 23,4. Graf
# residuí tvoří dvě rovnoběžné šikmé čáry: horní pro napadené kmeny,
# dolní pro nenapadené. Přímka předpovídá nemožné záporné
# pravděpodobnosti a residua nemohou tvořit pás kolem nuly, protože
# odezva má jen dvě hodnoty.
#
# Interpretace:
# Co by znamenala „pravděpodobnost napadení -0,37“? Byla by přímka
# vhodnější, kdyby v datech nebyly kmeny s indexem nad 8,7?

#--------------------------------------------------#
## Jak konkurence mění pravděpodobnost napadení? -----
#--------------------------------------------------#

#----------------------------------------#
### Úloha | L11-U03 -----
#----------------------------------------#

# Zadání:
# Pracujte s data_ochmet; odezva je napaden, prediktor index_konkurence.
# 1. Vytvořte logistický model mod_napaden_konkurence funkcí glm().
# 2. Vypište jeho souhrn a do komentáře zapište znaménko sklonu a co
#    znamená pro napadení.
# 3. Spočítejte pravděpodobnost napadení s 95% intervalem spolehlivosti
#    pro tři kmeny s indexem konkurence 2, 5 a 8.
# 4. Ke každému ze tří kmenů napište do komentáře jednu větu
#    s pravděpodobností a intervalem.

# Vaše řešení:


# Nápověda 1:
# Logistický model se zapisuje stejně jako přímka, jen zvolíte rozdělení
# odezvy. Sklon je na škále lineárního prediktoru, proto z něj čtěte jen
# směr. Velikost vlivu ukážou až predikované pravděpodobnosti.
#
# Nápověda 2:
# Model: glm() s argumenty formula, family = binomial a data. Souhrn
# vypíše summary(object = ...). Pro predikci vytvořte tabulku
# data.frame(index_konkurence = c(2, 5, 8)); sloupec se musí jmenovat
# stejně jako prediktor. Predikci uložte z predict() s argumenty object,
# newdata, type = "response" a se.fit = TRUE. Dolní a horní hranici
# intervalu spočítáte z jejích částí $fit a $se.fit.
#
# Očekávaný výsledek:
# Sklon je asi -0,556 (standardní chyba 0,081, p < 0,001): s rostoucí
# konkurencí pravděpodobnost napadení klesá. Pravděpodobnost napadení:
# index 2 asi 0,26 (95% interval 0,19 až 0,33), index 5 asi 0,062 (0,045
# až 0,080), index 8 asi 0,012 (0,004 až 0,021). Všechny predikce
# i hranice intervalů leží mezi 0 a 1. Pro srovnání s daty: z 36 kmenů
# s indexem nejvýš 2 je napadeno 11 (asi 31 %), z 83 kmenů s indexem 8
# a více žádný.
#
# Interpretace:
# Kolikrát nižší je pravděpodobnost napadení při indexu 5 než při indexu 2?
# Znamená tento výsledek, že silnější konkurence napadení brání?
# Pamatujte si svou odpověď; vrátíte se k ní v závěrečné úloze U06.
# Řekněte vlastními slovy, proč sklon čteme na jiné škále než
# pravděpodobnost a co mezi oběma škálami převádí link funkce.

#--------------------------------------------------#
## Sedí model na pozorované počty napadených kmenů? -----
#--------------------------------------------------#
# Stejně jako na přednášce rozdělíme kmeny do tříd podle prediktoru
# a v každé třídě porovnáme pozorovaný a očekávaný počet napadených kmenů.
# Index konkurence nemá přirozené hranice tříd, proto kmeny rozdělíme do
# pěti stejně početných tříd. Hranice najde quantile(): pro probs = 0;
# 0,2; 0,4; 0,6; 0,8; 1 vrátí hodnoty indexu, pod kterými leží 0 %, 20 %,
# 40 % ... 100 % kmenů. Funkce cut() pak každému kmeni přiřadí třídu podle
# těchto hranic; include.lowest = TRUE zařadí i kmen s nejnižším indexem.
#
# Ukázka: třídy indexu konkurence. Označte všechny řádky a spusťte je.
vec_hranice_konkurence <-
  quantile(
    x = data_ochmet$index_konkurence,
    probs = seq(
      from = 0,
      to = 1,
      by = 0.2
    )
  )
vec_trida_konkurence <-
  cut(
    x = data_ochmet$index_konkurence,
    breaks = vec_hranice_konkurence,
    include.lowest = TRUE
  )
table(vec_trida_konkurence)
# Každá třída má 203 kmenů. Zápis (3.24,4.18] znamená index větší než 3,24
# a nejvýš 4,18.
#
# Jak model „očekává“ počet napadených kmenů:
# Logistický model dává každému kmeni pravděpodobnost napadení. Představte
# si třídu se třemi kmeny, kterým model dává pravděpodobnosti 0,1; 0,3
# a 0,6. Kdyby takové tři kmeny rostly v lese mnohokrát, byl by z nich
# v průměru napadený 0,1 + 0,3 + 0,6 = 1 kmen. Očekávaný počet napadených
# kmenů ve třídě je proto součet pravděpodobností všech jejích kmenů.
# Pozorovaný počet je součet nul a jedniček ve sloupci napaden: každá
# jednička je jeden napadený kmen.
#
# Součty po třídách spočítá tapply(). Argument X jsou čísla, která chceme
# sčítat. INDEX říká, do které třídy patří každé z nich (ve stejném
# pořadí jako X). FUN = sum je funkce, kterou tapply() použije v každé
# třídě zvlášť.
#
# Ukázka: pět smyšlených kmenů ve dvou třídách, A a B. Označte všechny
# řádky a spusťte je.
vec_pravdepodobnost_ukazka <-
  c(0.1, 0.3, 0.6, 0.2, 0.2)
vec_trida_ukazka <-
  c("A", "A", "A", "B", "B")
tapply(
  X = vec_pravdepodobnost_ukazka,
  INDEX = vec_trida_ukazka,
  FUN = sum
)
# Třída A: 0,1 + 0,3 + 0,6 = 1; třída B: 0,2 + 0,2 = 0,4. Model tedy čeká
# ve třídě A jeden napadený kmen a ve třídě B méně než jeden.
#
# V U04 uděláte totéž se skutečnými kmeny. Místo
# vec_pravdepodobnost_ukazka použijete pravděpodobnosti z modelu, které
# vrátí fitted(object = ...): 1015 čísel ve stejném pořadí jako řádky
# data_ochmet. Místo vec_trida_ukazka použijete třídy vec_trida_konkurence
# z ukázky výše. Pro pozorovaný počet dáte do X sloupec napaden.

#----------------------------------------#
### Úloha | L11-U04 -----
#----------------------------------------#

# Zadání:
# Pracujte s mod_napaden_konkurence z U03 a s vec_trida_konkurence
# z ukázky.
# 1. Vytvořte tabulku data_kontrola_napadeni se dvěma sloupci: pozorovaný
#    počet napadených kmenů v každé třídě (pozorovano) a počet, který
#    očekává model (ocekavano).
# 2. Nakreslete Cookovy vzdálenosti modelu s čarou 4/n. Vypište řádek
#    tabulky data_ochmet s kmenem, který má největší Cookovu vzdálenost.
# 3. Do komentáře zapište verdikt (splněno, sporné, porušeno, nebo nevíme)
#    a jeden důkaz pro tři kontroly: shoda pozorovaných a očekávaných
#    počtů, vliv a nezávislost.

# Vaše řešení:


# Nápověda 1:
# Bod 1 počítá totéž co ukázka s třídami A a B, jen se skutečnými kmeny:
# jednou sčítáte pravděpodobnosti z modelu, jednou nuly a jedničky.
# Nezávislost
# z grafů nepoznáte; posuďte, jak data vznikla (viz popis data_ochmet
# v Přípravě).
#
# Nápověda 2:
# Oba výsledky tapply() spojte funkcí data.frame() do dvou sloupců
# s názvy pozorovano a ocekavano. Cookovy vzdálenosti vrátí
# cooks.distance(model = ...); kreslete je plot() s type = "h" a čáru
# přidejte abline() s h = 4 / nrow(x = data_ochmet). Pořadí největší
# hodnoty najde which.max(); použijte ho v hranatých závorkách jako číslo
# řádku tabulky.
#
# Očekávaný výsledek:
# Pozorované a očekávané počty napadených kmenů od nejslabší po nejsilnější
# konkurenci: 41 a 43,8; 26 a 24,0; 17 a 15,5; 9 a 9,3; 3 a 3,4. Rozdíly
# jsou nejvýš asi 3 kmeny a nemají pravidelný vzor: splněno. Největší
# Cookova vzdálenost je asi 0,036 (řádek 339, kmen číslo 537, napadený,
# průměr 22 cm, index 6,8; ze všech napadených kmenů má nejvyšší index).
# Nad čarou 4/n (asi 0,0039) leží 100 kmenů, ale žádný nevyčnívá; druhá
# největší hodnota je asi 0,034: splněno. Nezávislost:
# sporné, protože mnoho dubů má více kmenů a kmeny jednoho stromu sdílejí
# kořeny, korunu i ptáky, kteří semena ochmetu roznášejí.
#
# Interpretace:
# Proč u logistického modelu porovnáváme pozorované a očekávané počty
# napadených, a ne histogram residuí? Proč má kmen 537 větší vliv než
# většina ostatních kmenů?

#--------------------------------------------------#
## Kolik ochmetů roste při silné konkurenci? -----
#--------------------------------------------------#
# U Poissonova modelu nesrovnáváme jen průměry, ale celé rozdělení
# počtů: kolik kmenů nese 0, 1, 2 a 3 a více keřů a kolik takových kmenů
# čeká model. Postup má čtyři kroky.
#
# Krok 1. Model dává každému kmeni očekávaný počet ochmetů. Vrátí ho
# fitted(object = ...), stejně jako pravděpodobnosti u logistického
# modelu. U většiny kmenů je to číslo blízko nuly, například 0,03 keře.
#
# Krok 2. Z očekávaného počtu spočítá funkce dpois() pravděpodobnost, že
# na kmeni poroste právě x keřů. Argument x je počet keřů, argument
# lambda je očekávaný počet (na přednášce μ). Kmen s očekávaným počtem
# 0,2 nenese žádný keř s pravděpodobností dpois(x = 0, lambda = 0.2),
# tedy asi 0,82, jeden keř s pravděpodobností asi 0,16 a dva keře asi
# 0,02.
#
# Krok 3. Stejně jako u napadení v U04 tyto pravděpodobnosti sečteme přes
# všechny kmeny. Součet pravděpodobností „žádný keř“ je počet kmenů bez
# ochmetu, který model čeká. Když dpois() dostane jako lambda všech 1015
# očekávaných počtů najednou, vrátí 1015 pravděpodobností, jednu pro
# každý kmen, a sum() je sečte.
#
# Krok 4. Kmeny s 0, 1, 2, 3, ... keři dají dohromady všech 1015 kmenů.
# Kmeny se třemi a více keři proto nemusíme počítat zvlášť: model jich
# čeká tolik, kolik zbude po odečtení kmenů s 0, 1 a 2 keři.
#
# Ukázka: Poissonův model s průměrem kmene z přednášky a jeho pozorované
# a očekávané četnosti. Označte všechny řádky a spusťte je.
mod_pocet_dbh <-
  glm(
    formula = pocet_ochmetu ~ dbh_cm,
    family = poisson,
    data = data_ochmet
  )

# Krok 1: očekávaný počet ochmetů pro každý kmen
vec_ocekavany_pocet <-
  fitted(object = mod_pocet_dbh)

# Očekávané počty prvních šesti kmenů
head(x = vec_ocekavany_pocet)

# Kroky 2 a 3: kolik kmenů s 0, 1 a 2 keři model čeká
ocekavano_0 <-
  sum(
    dpois(
      x = 0,
      lambda = vec_ocekavany_pocet
    )
  )
ocekavano_1 <-
  sum(
    dpois(
      x = 1,
      lambda = vec_ocekavany_pocet
    )
  )
ocekavano_2 <-
  sum(
    dpois(
      x = 2,
      lambda = vec_ocekavany_pocet
    )
  )

# Krok 4: zbytek kmenů model čeká se třemi a více keři
ocekavano_3_a_vic <-
  nrow(x = data_ochmet) - ocekavano_0 - ocekavano_1 - ocekavano_2

# Porovnání s pozorovanými počty kmenů. Výraz pocet_ochmetu == 0 dá TRUE
# u každého kmene bez ochmetu a sum() spočítá, kolikrát vyšlo TRUE.
data_cetnosti_dbh <-
  data.frame(
    pocet_keru = c("0", "1", "2", "3 a víc"),
    pozorovano = c(
      sum(data_ochmet$pocet_ochmetu == 0),
      sum(data_ochmet$pocet_ochmetu == 1),
      sum(data_ochmet$pocet_ochmetu == 2),
      sum(data_ochmet$pocet_ochmetu >= 3)
    ),
    ocekavano = c(ocekavano_0, ocekavano_1, ocekavano_2, ocekavano_3_a_vic)
  )
data_cetnosti_dbh
# Prvních šest kmenů má očekávaný počet od 0,02 do 0,50 keře. V tabulce:
# stejně jako na přednášce je kmenů bez ochmetu 919, model čeká asi 873;
# kmenů s jedním keřem je 58, model čeká asi 119; kmenů se třemi a více
# keři je 21, model čeká asi 5.

#----------------------------------------#
### Úloha | L11-U05 -----
#----------------------------------------#

# Zadání:
# Pracujte s data_ochmet; odezva je pocet_ochmetu, prediktor
# index_konkurence.
# 1. Vytvořte Poissonův model mod_pocet_konkurence.
# 2. Spočítejte násobek očekávaného počtu ochmetů na jednotku indexu i jeho
#    95% interval spolehlivosti. Do komentáře zapište, o kolik procent
#    méně ochmetů čekáme na kmeni s indexem vyšším o 1.
# 3. Zkopírujte z ukázky výše řádky od komentáře „Krok 1: očekávaný počet
#    ochmetů pro každý kmen“ až po data_cetnosti_dbh na konci ukázky. Model
#    mod_pocet_dbh na začátku ukázky nekopírujte. Ve zkopírovaném kódu
#    vyměňte mod_pocet_dbh za mod_pocet_konkurence (jeden výskyt)
#    a data_cetnosti_dbh za data_cetnosti_konkurence (dva výskyty). Do
#    komentáře zapište, u kterých počtů keřů se model nejvíc mýlí.

# Vaše řešení:


# Nápověda 1:
# Poissonův model počítá s logaritmem očekávaného počtu. Sklon proto
# převeďte funkcí exp() na násobek: číslo menší než 1 znamená úbytek.
# Řádek (Intercept) se týká kmene s indexem 0, takový kmen v datech není.
#
# Nápověda 2:
# Model: glm() s family = poisson. Násobek a jeho interval vrátí
# exp(x = coef(object = ...)) a exp(x = confint(object = ...)). Úbytek
# v procentech je (1 - násobek) × 100.
#
# Očekávaný výsledek:
# Násobek je asi 0,545 (95% interval asi 0,487 až 0,608): s každou
# jednotkou indexu čekáme asi o 45 % méně ochmetů (asi o 39 až 51 %).
# Četnosti: kmenů bez ochmetu je 919, model čeká asi 867; s jedním keřem
# 58, model čeká asi 126; se dvěma 17, model čeká asi 18; se třemi a více
# 21, model čeká jen asi 3. Model tedy čeká příliš málo kmenů bez ochmetu
# a s mnoha keři a příliš mnoho kmenů s jedním keřem, stejně jako model
# s průměrem kmene v ukázce. Kvůli tomuto nesouladu je interval násobku
# nejspíš užší, než by měl být; vrátíme se k tomu v U06.
#
# Interpretace:
# Ochmet na kmeni buď neroste, nebo roste v několika keřích. Jaký
# biologický proces by mohl takové shlukování vysvětlit? Ukazují data
# shlukování, nebo jeho příčinu?

#----------------------------------------------------------#
# Konkurence, nebo velikost kmene? -----
#----------------------------------------------------------#
# Článek, ze kterého data pocházejí, se v překladu jmenuje „Napadení
# doubravy ochmetem je ovlivněno konkurencí a velikostí hostitele“
# (Matula a kol. 2015). Autoři v souhrnu píší, že napadení jednotlivých
# kmenů ovlivňovala hlavně velikost kmene, kdežto konkurence měla největší
# vliv na napadení celých stromů a na počet ochmetů.
#
# V U03 a U05 vyšla konkurence jako silný prediktor. Index konkurence ale
# obsahuje průměr samotného kmene: tenký kmen mezi stejnými sousedy má
# vyšší index než tlustý. V této závěrečné úloze zjistíte, co konkurence
# přidá, když už model průměr kmene zná. Každý prediktor v modelu se
# dvěma prediktory čteme při stejné hodnotě toho druhého, jako na
# přednášce.
#
# Zveřejněná data obsahují 96 napadených kmenů, článek uvádí 131. Vaše
# čísla se proto od článku mohou lišit.

#----------------------------------------#
### Úloha | L11-U06 -----
#----------------------------------------#

# Zadání:
# Pracujte s data_ochmet a s modely z předchozích úloh.
# 1. Spočítejte korelaci průměru kmene a indexu konkurence a nakreslete
#    jejich bodový graf (osa x: průměr kmene). Do komentáře zapište, proč
#    spolu souvisejí.
# 2. Napadení: vytvořte mod_napaden_dbh (jen průměr kmene) a
#    mod_napaden_oba (průměr kmene i index konkurence, bez interakce).
#    Porovnejte AIC těchto dvou modelů a mod_napaden_konkurence z U03.
#    Vypište 95% interval sklonu indexu konkurence v mod_napaden_oba.
# 3. Počet ochmetů: vytvořte mod_pocet_oba (průměr kmene i index
#    konkurence, bez interakce). Porovnejte jeho AIC s mod_pocet_dbh
#    z ukázky před U05 a s mod_pocet_konkurence z U05. Vypište násobek
#    indexu konkurence v mod_pocet_oba a jeho 95% interval.
# 4. Napište závěr dvěma větami: co přidá konkurence k průměru kmene
#    u napadení a u počtu ochmetů (alespoň jedno číslo) a jaké je hlavní
#    omezení závěru.
# Interakci průměru kmene a konkurence v této úloze nezkoušíme.

# Vaše řešení:


# Nápověda 1:
# AIC smíme porovnat, protože modely mají stejnou odezvu a stejné kmeny.
# Model se dvěma prediktory odpovídá na otázku: liší se napadení kmenů
# se stejným průměrem, ale s různou konkurencí? Pokud interval sklonu
# obsahuje 0 (u násobku 1), data takový rozdíl neprokazují.
#
# Nápověda 2:
# Korelaci spočítá cor() s argumenty x a y. Dva prediktory spojíte ve
# formuli znaménkem +, například napaden ~ dbh_cm + index_konkurence.
# AIC více modelů najednou vypíše AIC() se jmény modelů oddělenými
# čárkou. Interval sklonu je řádek index_konkurence ve výstupu confint();
# u Poissonova modelu ho převeďte funkcí exp().
#
# Očekávaný výsledek:
# Korelace je asi -0,78: tenké kmeny mají vysoký index, protože se jejich
# průměrem dělí. Kmeny s indexem 8 a více mají střední průměr kmene asi
# 14 cm, kmeny s indexem nejvýš 2 asi 35 cm.
# Napadení: AIC asi 551,2 (průměr kmene), 576,7 (index konkurence) a 552,4
# (oba). Přidání indexu k průměru AIC nezlepší. Sklon indexu
# v mod_napaden_oba je asi -0,11 a jeho 95% interval (asi -0,34 až 0,13)
# obsahuje 0: u kmenů se stejným průměrem data souvislost napadení
# s konkurencí neprokazují.
# Počet ochmetů: AIC asi 938,1 (průměr kmene), 972,4 (index konkurence)
# a 933,8 (oba). Index model mírně zlepší. Násobek indexu v mod_pocet_oba
# je asi 0,81 (95% interval asi 0,68 až 0,96): při stejném průměru kmene
# čekáme s každou jednotkou indexu asi o 19 % méně ochmetů. Poissonův
# model ale u těchto počtů nesedí: v U05 čekal příliš málo kmenů bez
# ochmetu i s mnoha keři, protože ochmet roste ve shlucích (nadměrný
# rozptyl). Interval je proto nejspíš užší, než by měl být, a jeho horní
# hranice 0,96 leží blízko 1.
# Závěr: zda je kmen napadený, souvisí hlavně s jeho velikostí; u počtu
# ochmetů konkurence k velikosti možná něco přidá, ale tento závěr je
# slabší. Souhrnu článku to neodporuje.
# Hlavní omezení: index obsahuje průměr kmene, takže velikost a konkurenci
# nelze úplně oddělit. Další omezení: nadměrný rozptyl počtů, pozorovací
# data jednoho porostu (souvislost, ne příčina) a kmeny vícekmenných
# stromů, které nejsou nezávislé.
#
# Interpretace:
# Vraťte se ke své odpovědi z U03. Proč byla věta „silnější konkurence
# napadení brání“ ukvapená, i když byl sklon v U03 velmi přesně odhadnutý?
# Porovnejte svůj závěr se souhrnem článku v úvodu této části.

#----------------------------------------------------------#
# Úlohy navíc -----
#----------------------------------------------------------#

#--------------------------------------------------#
## Kolik endemitů čeká Poissonův model? -----
#--------------------------------------------------#
# V lekci L10 jste počet endemitů na ostrovech Galapág popsali modelem
# sqrt(pocet_endemitu) ~ log(plocha_km2). Mocninný vztah
# log(pocet_endemitu) ~ log(plocha_km2) použít nešel, protože ostrov
# Daphne Minor nemá žádného endemita a log(0) není konečné číslo.
# Poissonův model logaritmuje očekávaný počet, ne data, takže mu nula
# nevadí. Odmocnina u endemitů posloužila, protože nulu má jen jeden
# ostrov. U ochmetu, kde nulu má zhruba devět kmenů z deseti, nepomůže
# (viz přednáška a skripta).

#----------------------------------------#
### Úloha navíc | L11-N01 -----
#----------------------------------------#

# Zadání:
# Pracujte s data_ostrovy (30 ostrovů); odezva je pocet_endemitu.
# 1. Vytvořte mod_endemiti_poisson: Poissonův model
#    pocet_endemitu ~ log(plocha_km2).
# 2. Spočítejte, kolikrát více endemitů model čeká na desetkrát větším
#    ostrově, i s 95% intervalem.
# 3. Spočítejte očekávaný počet endemitů s 95% intervalem spolehlivosti
#    pro ostrov o ploše 1 km² a 100 km².
# 4. Nakreslete Cookovy vzdálenosti s čarou 4/n a vypište jméno ostrova
#    s největší hodnotou.

# Vaše řešení:


# Nápověda 1:
# Prediktor je logaritmus plochy. Desetkrát větší ostrov má logaritmus
# plochy větší o log(10), takže se očekávaný počet vynásobí
# exp(sklon × log(10)), což je totéž jako 10 umocněné na sklon.
#
# Nápověda 2:
# Násobek spočítáte operátorem ^ ze sklonu a z obou hranic jeho intervalu
# z confint(). V tabulce pro predikci musí být sloupec plocha_km2
# s hodnotami 1 a 100. Pořadí ostrova s největší Cookovou vzdáleností
# najde which.max(); použijte ho v hranatých závorkách u sloupce
# data_ostrovy$ostrov.
#
# Očekávaný výsledek:
# Sklon je asi 0,274; desetkrát větší ostrov má asi 1,88krát více
# endemitů (95% interval asi 1,78 až 1,98). Očekávaný počet endemitů:
# asi 11 pro 1 km² (9,6 až 12,5) a asi 39 pro 100 km² (36 až 42).
# Odmocninový model v L10 dal podobné predikce (11 a 42). Největší
# Cookovu vzdálenost má Isabela (asi 2,2); čára 4/n leží asi na 0,13
# a nad ní je ještě několik dalších velkých ostrovů, například Fernandina
# (asi 1,0) a Santa Cruz (asi 0,76).
#
# Interpretace:
# Intervaly jsou mnohem užší než predikční intervaly z L10. Jaký je rozdíl
# mezi intervalem pro očekávaný počet a intervalem pro jeden nový ostrov?
# Ostrovy se kolem křivky rozptylují víc, než Poissonovo rozdělení
# připouští; jak by to mohlo ovlivnit šířku intervalů?

#--------------------------------------------------#
## Stejný krok indexu, různá změna pravděpodobnosti -----
#--------------------------------------------------#

#----------------------------------------#
### Úloha navíc | L11-N02 -----
#----------------------------------------#

# Zadání:
# Pracujte s mod_napaden_konkurence z U03.
# 1. Spočítejte pravděpodobnost napadení pro index konkurence 2, 3, 8 a 9.
# 2. Spočítejte, o kolik se pravděpodobnost změní, když index vzroste
#    ze 2 na 3 a z 8 na 9.

# Vaše řešení:


# Nápověda 1:
# Lineární prediktor se při kroku o jednu jednotku změní vždy stejně, ale
# logistická křivka ho převádí na pravděpodobnost různě strmě podle toho,
# kde na křivce jste.
#
# Nápověda 2:
# Použijte predict() s type = "response" a tabulkou se sloupcem
# index_konkurence a hodnotami 2, 3, 8 a 9. Rozdíly spočítejte odečtením
# prvků výsledku v hranatých závorkách.
#
# Očekávaný výsledek:
# Pravděpodobnosti jsou asi 0,261; 0,168; 0,012 a 0,007. Krok ze 2 na 3
# sníží pravděpodobnost asi o 0,092 (9 procentních bodů), krok z 8 na 9
# jen asi o 0,005 (půl procentního bodu).
#
# Interpretace:
# Proč u logistického modelu nestačí jedno číslo, které by říkalo,
# o kolik se změní pravděpodobnost s jednotkou prediktoru?

#--------------------------------------------------#
## Křivka s pásem spolehlivosti -----
#--------------------------------------------------#

#----------------------------------------#
### Úloha navíc | L11-N03 -----
#----------------------------------------#

# Zadání:
# Pracujte s data_ochmet a s mod_napaden_konkurence z U03.
# 1. Vytvořte tabulku data_rada_konkurence se sloupcem index_konkurence:
#    100 hodnot od nejnižšího po nejvyšší pozorovaný index.
# 2. Spočítejte pro ni predikce se standardní chybou a dolní a horní
#    hranici 95% pásu spolehlivosti.
# 3. Nakreslete kmeny jako body (osa x: index, osa y: napaden), přidejte
#    křivku pravděpodobnosti a obě hranice pásu.

# Vaše řešení:


# Nápověda 1:
# Křivku nakreslíte jen z predikcí pro hustou řadu hodnot prediktoru;
# predikce pro tři kmeny z U03 by daly lomenou čáru. Pás tvoří dvě další
# čáry, dolní a horní hranice, spočítané ze stejných predikcí.
#
# Nápověda 2:
# Řadu hodnot vytvoří seq() s argumenty from, to a length.out = 100.
# Body nakreslí plot(), čáry do grafu přidá lines() s argumenty x a y;
# plnou čáru pro křivku, přerušovanou (lty = 2) pro hranice pásu.
#
# Očekávaný výsledek:
# Křivka klesá od asi 0,40 u nejnižšího indexu a od indexu asi 10 je
# téměř na nule. Pás je nejširší vlevo, kde je kmenů s nízkým indexem
# málo. Vpravo dolní hranice nepatrně klesne pod nulu (asi -0,0005),
# protože odhad ± 1,96 standardní chyby u pravděpodobností těsně u nuly
# hranici 0 nehlídá; čteme ji jako nulu.
#
# Interpretace:
# Napadené kmeny (body nahoře) leží jen vlevo od indexu asi 7. Co by
# znamenala predikce pro index 30?

#--------------------------------------------------#
## Opravte zavádějící závěry -----
#--------------------------------------------------#

#----------------------------------------#
### Úloha navíc | L11-N04 -----
#----------------------------------------#

# Zadání:
# Pracujte s výsledky úloh U04, U05, U06 a úlohy navíc N02.
# Každá z následujících vět zní věrohodně, ale je zavádějící. U každé
# napište do komentáře, co je špatně, a opravte ji.
#
# 1. „Sklon logistického modelu je -0,56. S každou jednotkou indexu
#    konkurence tedy klesne pravděpodobnost napadení o 0,56.“
# 2. „Sklon indexu konkurence v U03 má p < 0,001. Tím je dokázáno, že
#    konkurence napadení ochmetem snižuje.“
# 3. „Residua logistického modelu nemají normální rozdělení, model proto
#    nevyhovuje.“
# 4. „Poissonův model čeká na kmeni s indexem 2 asi 0,57 ochmetu. Na
#    každém takovém kmeni tedy roste zhruba půl keře.“

# Vaše řešení:


# Nápověda 1:
# U každé věty si položte otázku, na jaké škále model pracuje, co
# p-hodnota říká a co ne, co GLM předpokládá a co znamená očekávaný
# počet.
#
# Nápověda 2:
# U věty 1 použijte výsledek N02, u věty 2 výsledek U06. U věty 4 si
# vzpomeňte na četnosti z U05: kolik kmenů nese 0, 1 a více keřů.
#
# Očekávaný výsledek:
# 1: Sklon je na škále lineárního prediktoru, ne pravděpodobnosti. Změna
#    pravděpodobnosti závisí na poloze na křivce: ze 2 na 3 asi -0,09,
#    z 8 na 9 asi -0,005. Úbytek o 0,56 by dal záporné pravděpodobnosti.
# 2: Data jsou pozorovací a index souvisí s průměrem kmene. U kmenů se
#    stejným průměrem interval sklonu konkurence obsahuje 0 (U06).
# 3: Logistický model normální residua nepředpokládá; kontrolujeme
#    pozorované a očekávané počty napadených (U04), vliv a nezávislost.
# 4: Očekávaný počet je průměr přes mnoho kmenů. Jednotlivé kmeny nesou
#    0, 1, 2 i více keřů a většina žádný; podle U05 navíc ochmet roste
#    ve shlucích.
#
# Interpretace:
# Která z těchto chyb by podle vás v diplomové práci prošla nejsnáz?

#--------------------------------------------------#
## Dá se pohlaví tučňáka určit podle hmotnosti? -----
#--------------------------------------------------#
# Samci a samice tučňáků kroužkových (druh Adelie) mají stejné peří.
# Pohlaví se proto v terénu často odhaduje z rozměrů těla. Logistický
# model řekne, s jakou pravděpodobností je tučňák dané hmotnosti samec.
#
# Ukázka: tučňáci kroužkoví a odezva samec (1 = samec, 0 = samice).
# Označte všechny řádky a spusťte je.
data_adelie <-
  data_tucnaci[data_tucnaci$druh == "Adelie", ]
data_adelie$samec <-
  as.numeric(x = data_adelie$pohlavi == "male")
# U 6 ze 152 tučňáků pohlaví chybí a sloupec samec má u nich hodnotu NA.
# Funkce glm() takové řádky vynechá, model tedy stojí na 146 tučňácích.

#----------------------------------------#
### Úloha navíc | L11-N05 -----
#----------------------------------------#

# Zadání:
# Pracujte s data_adelie.
# 1. Vytvořte mod_pohlavi: logistický model samec ~ hmotnost_tela_g.
# 2. Spočítejte pravděpodobnost, že tučňák je samec, s 95% intervalem
#    spolehlivosti pro hmotnost 3400, 3700 a 4000 g.
# 3. Vypište rozsah hmotnosti samic a samců.
# 4. Do komentáře zapište, zda by šlo tučňáka o hmotnosti 3700 g podle
#    hmotnosti spolehlivě zařadit.

# Vaše řešení:


# Nápověda 1:
# Model sestavíte stejně jako v U03, jen s jinou odezvou a prediktorem.
# Rozsah hmotností obou pohlaví ukáže, v jakém rozmezí se samci a samice
# překrývají.
#
# Nápověda 2:
# Predikce spočítá predict() s type = "response" a se.fit = TRUE
# a tabulkou se sloupcem hmotnost_tela_g. Rozsah po skupinách spočítá
# tapply() s argumenty X = data_adelie$hmotnost_tela_g, INDEX =
# data_adelie$pohlavi a FUN = range.
#
# Očekávaný výsledek:
# Sklon je kladný, asi 0,0078 na gram: těžší tučňák je spíš samec.
# Pravděpodobnost samce: 3400 g asi 0,10 (95% interval 0,02 až 0,18),
# 3700 g asi 0,54 (0,41 až 0,67), 4000 g asi 0,92 (0,85 až 0,99). Samice
# váží 2850 až 3900 g, samci 3325 až 4775 g; mezi 3325 a 3900 g se obě
# pohlaví překrývají. Tučňáka o hmotnosti 3700 g podle hmotnosti zařadit
# nejde: pravděpodobnost je blízko 0,5.
#
# Interpretace:
# Jaký další rozměr těla z tabulky data_adelie byste do modelu přidali,
# aby se pohlaví dalo určit spolehlivěji? Jak by vypadala křivka, kdyby
# se hmotnosti samic a samců vůbec nepřekrývaly?

#--------------------------------------------------#
## Kolik hmyzu zůstane po postřiku? -----
#--------------------------------------------------#
# Ukázka: polní pokus se šesti insekticidy A–F (tabulka InsectSprays,
# součást R; Beall 1942). Každý postřik dostalo 12 pokusných ploch; po
# postřiku se na každé ploše spočítal hmyz. Označte všechny řádky
# a spusťte je.
data_postriky <-
  data.frame(
    pocet_hmyzu = InsectSprays$count,
    postrik = InsectSprays$spray
  )
# Jeden řádek představuje jednu pokusnou plochu. Prediktor postrik je
# faktor se skupinami A až F. Model proto odhadne zvláštní koeficient
# pro každý postřik a porovná ho s prvním postřikem, A, stejně jako
# lineární model se skupinami v dřívějších lekcích.

#----------------------------------------#
### Úloha navíc | L11-N06 -----
#----------------------------------------#

# Zadání:
# Pracujte s data_postriky.
# 1. Nakreslete krabicový graf počtu hmyzu podle postřiku. Do komentáře
#    zapište, jaká odezva je pocet_hmyzu a jakou family zvolíte.
# 2. Vytvořte mod_hmyz: pocet_hmyzu ~ postrik.
# 3. Vypište exp() koeficientů a jejich 95% intervalů. Do komentáře
#    zapište, co znamená řádek (Intercept), co ostatní řádky a které
#    postřiky snižují počet hmyzu nejvíc.
# 4. Spočítejte očekávaný počet hmyzu pro každý postřik a porovnejte ho
#    s průměrným počtem hmyzu v každé skupině.

# Vaše řešení:


# Nápověda 1:
# U kategoriálního prediktoru je referenční skupinou postřik A.
# exp(interceptu) je očekávaný počet pro postřik A a exp() každého dalšího
# koeficientu je násobek tohoto počtu pro jiný postřik. Pokud interval
# násobku obsahuje 1, data rozdíl od postřiku A neprokazují.
#
# Nápověda 2:
# Krabicový graf nakreslí boxplot() s formulí pocet_hmyzu ~ postrik
# a argumentem data. Pro predikci vytvořte tabulku
# data.frame(postrik = c("A", "B", "C",
# "D", "E", "F")) a použijte predict() s type = "response". Průměry
# skupin spočítá tapply() s argumenty X = data_postriky$pocet_hmyzu,
# INDEX = data_postriky$postrik a FUN = mean.
#
# Očekávaný výsledek:
# V krabicovém grafu mají postřiky C, D a E málo hmyzu, postřiky A, B a F
# hodně. Odezva je početní (celá čísla 0 až 26), family = poisson.
# Postřik A: asi 14,5 kusu hmyzu na plochu. Násobky proti A: B asi 1,06
# (95% interval 0,86 až 1,30) a F asi 1,15 (0,94 až 1,41); rozdíl od A
# data neprokazují, u F je ale s daty slučitelný i nárůst asi o 40 %.
# C asi 0,14 (0,09 až 0,21), E asi 0,24 (0,17 až 0,33) a D asi 0,34 (0,25
# až 0,45). Nejúčinnější je postřik C: hmyzu zůstane asi sedmina.
# Očekávané počty jsou 14,5; 15,3; 2,1; 4,9; 3,5 a 16,7, tedy přesně
# průměry skupin. I tady je rozptyl počtů větší, než Poissonův model čeká
# (nadměrný rozptyl), takže intervaly jsou nejspíš užší, než by měly být.
#
# Interpretace:
# Proč se očekávané počty přesně rovnají průměrům skupin? Proč je
# u postřiků výstižnější říct „postřik C sníží počet hmyzu asi na
# sedminu“ než „o 12,4 kusu“?

#--------------------------------------------------#
## Jak velký je nadměrný rozptyl? -----
#--------------------------------------------------#
# V U05 model čekal příliš málo kmenů bez ochmetu i s mnoha keři: počty
# se rozptylují víc, než Poissonův model připouští (nadměrný rozptyl).
# Skripta to shrnují jedním číslem, disperzním podílem: součet čtverců
# Pearsonových residuí vydělený stupni volnosti residuí. Pearsonovo
# residuum je rozdíl pozorovaného a očekávaného počtu vydělený odmocninou
# očekávaného počtu. Podíl kolem 1 odpovídá Poissonovu modelu; nad 1 jsou
# intervaly spolehlivosti užší, než by měly být.
#
# Stejné číslo spočítá funkce check_overdispersion() z balíčku
# performance. Balíček není součástí R. Funkci voláte s názvem balíčku
# a dvěma dvojtečkami: performance::check_overdispersion().
#
# Ukázka: máte balíček performance? Spusťte následující řádek.
requireNamespace(package = "performance", quietly = TRUE)
# TRUE znamená, že balíček máte. Pokud řádek vrátí FALSE, zkopírujte do
# Console následující řádek bez znaku # na začátku a spusťte ho. Instalace
# stačí jednou; R spolu s balíčkem stáhne i tři další, na kterých závisí,
# a může to chvíli trvat.
# install.packages("performance")

#----------------------------------------#
### Úloha navíc | L11-N07 -----
#----------------------------------------#

# Zadání:
# Pracujte s mod_pocet_konkurence z U05, mod_pocet_oba z U06
# a mod_napaden_konkurence z U03.
# 1. Spočítejte ručně disperzní podíl modelu mod_pocet_konkurence.
# 2. Spočítejte ho funkcí performance::check_overdispersion() pro
#    mod_pocet_konkurence i mod_pocet_oba a porovnejte s ručním výpočtem.
# 3. Použijte check_overdispersion() i na logistický model
#    mod_napaden_konkurence a přečtěte si hlášku. Funkce skončí chybou;
#    řádek pak zakomentujte znakem #, aby se skript dál spouštěl celý.
# 4. Do komentáře zapište, jak velký je nadměrný rozptyl podle rámečku
#    „Jak číst disperzní podíl“ ve skriptech, co říká p-hodnota testu
#    a co podíl znamená pro intervaly v U06.

# Vaše řešení:


# Nápověda 1:
# Potřebujete dvě části: Pearsonova residua všech kmenů a stupně
# volnosti residuí, tedy počet kmenů minus počet odhadnutých koeficientů.
# U odezvy 0/1 si rozmyslete, zda může být rozptyl větší, než odpovídá
# pravděpodobnosti napadení.
#
# Nápověda 2:
# Pearsonova residua vrátí residuals() s argumentem type = "pearson";
# umocněte je operátorem ^, sečtěte funkcí sum() a vydělte hodnotou
# df.residual(object = ...). Funkci check_overdispersion() předejte model
# argumentem x.
#
# Očekávaný výsledek:
# Ruční výpočet: asi 1867 / 1013 = 1,84. Funkce check_overdispersion()
# vypíše pro mod_pocet_konkurence dispersion ratio = 1.843 (disperzní
# podíl), Pearson's Chi-Squared = 1867.222 (součet čtverců Pearsonových
# residuí) a p-value < 0.001; pro mod_pocet_oba dispersion ratio = 1.670.
# Výstup je anglicky a s desetinnou tečkou; v jiné verzi balíčku se text
# může mírně lišit. U logistického modelu se funkce zastaví s chybou
# „Overdispersion checks cannot be used for Bernoulli models.“: u odezvy
# 0/1 je rozptyl dán pravděpodobností, takže jiný být nemůže. Podle
# rámečku ve skriptech je podíl nad 1, ale ne mnohonásobně (ne 5 nebo
# 10): Poissonův model jde dál použít, ale počty nevystihuje přesně (U05)
# a jeho standardní chyby jsou menší, než by měly být: v U05 asi 1,36krát
# (odmocnina z 1,84), u mod_pocet_oba z U06 asi 1,29krát (odmocnina
# z 1,67). Intervaly v U06 jsou proto příliš úzké a závěr formulujeme
# opatrně.
# p-hodnota říká jen to, že je podíl větší než 1; s 1015 kmeny by test
# označil i podíl 1,2. O tom, co dělat, rozhoduje velikost podílu, ne
# p-hodnota.
#
# Interpretace:
# V U06 vyšel násobek indexu konkurence v mod_pocet_oba s intervalem asi
# 0,68 až 0,96. Jak by se interval změnil, kdyby model počítal
# s disperzním podílem 1,67, a co by to znamenalo pro závěr o konkurenci?

#----------------------------------------------------------#
# Ohlédnutí a vlastní kontrola -----
#----------------------------------------------------------#
# Zkuste bez kódu odpovědět na tyto otázky:
# 1. Podle čeho poznáte, zda je odezva spojitá, binární, nebo početní?
#    Jaké family k nim patří?
# 2. Proč přímka nevyhovuje odezvě 0/1? Uveďte dva důvody.
# 3. Proč sklon logistického modelu nečteme přímo jako změnu
#    pravděpodobnosti a co čteme místo něj?
# 4. Co znamená násobek exp(sklon) 0,55 u Poissonova modelu?
# 5. Co u GLM kontrolujeme místo normality residuí?
# 6. Proč se závěr o konkurenci změnil, když model znal i průměr kmene?
# Pokud si nejste jistí, vraťte se k úlohám: otázka 1 k U01, otázka 2
# k U02, otázka 3 k U03, otázka 4 k U05, otázka 5 k U04 a U05 a otázka 6
# k U06.
