# Težina broja

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25861022.svg)](https://doi.org/10.5281/zenodo.25861022)

> **Rad (1. jan 2027):** *The Principle of Bounded Applicability: a Philosophical Framework with a Machine-Checked Core*, preprint na Zenodu, DOI [10.5281/zenodo.25861022](https://doi.org/10.5281/zenodo.25861022); PDF i LaTeX u folderu [`rad/`](rad/), citiranje u [`CITATION.cff`](CITATION.cff).

**Informacija, masa i granice fizičkog prostora: od četvorobitnog zapisa do kapaciteta zapremine od 1 cm³**

*Srodan rad: [Priča sa Claude-om oko Rimana i nule](https://github.com/sreckojovancevic/prica-sa-claudeom-riman-nula).*

*Istraživački okvir, 18. decembar 2026. Polazni tekst: Srećko Jovančević (`Informacija_masa_i_fizicki_prostor.docx`, original je u ovom folderu). Proveru brojeva i dorade (odeljci 9–11) uradio je Claude. Svi brojevi se dobijaju skriptom `provera.py`, a izlaz je u `izlaz.txt`.*

> **Povod.** Srećku je neko rekao da u 1 cm³ može da stane beskonačno mnogo brojeva. **Odgovor:** matematički da, fizički ne. **Ako važi holografska granica**, fizika daje konačnu gornju granicu, oko **10⁶⁶ bitova**, za sferu zapremine 1 cm³, bez obzira na materijalni nosač (odeljak 9). To nije kapacitet obične kutije sa materijom. Za običnu materiju od 1 g granica je mnogo niža, oko 10³⁸ bitova.

## Sažetak

Tekst razmatra odnos između apstraktnog informacionog sadržaja i njegove fizičke realizacije. Polazna jedinica je jedna decimalna cifra (0–9), za čije je predstavljanje u fiksnom binarnom kodu potrebno najmanje četiri bita. Četiri bita daju 16 kodnih stanja, od kojih se deset koristi za decimalne cifre.

Zatim se razmatra da li se informaciono stanje može fizički realizovati elektronskim sistemom i da li se promena informacionog stanja može povezati sa promenom energije i ukupne mase sistema. Posebno se razdvajaju masa elektrona, energija fizičkog stanja, Landauerov princip i geometrijska skala klasičnog radijusa elektrona.

Glavni zaključak: beskonačan matematički skup brojeva ne znači da konačan fizički sistem može istovremeno da predstavi ili skladišti beskonačno mnogo međusobno razlikovljivih zapisa.

## 1. Polazna ideja

Informacija se ne sme poistovetiti sa svojim trenutnim fizičkim nosačem. Apstraktni broj je matematički objekat, a njegovo skladištenje ili prenos u fizičkom svetu zahteva konkretno fizičko stanje. Zato treba razlikovati:

- **informacioni sadržaj**: šta zapis predstavlja;
- **kodiranje**: kako se sadržaj preslikava na moguća stanja;
- **fizički nosač**: sistem koji ostvaruje ta stanja;
- **energiju stanja i procesa**: fizičke veličine koje mogu zavisiti od kodiranja i realizacije;
- **masu sistema**: ukupnu masu-energiju fizičkog sistema, a ne neku univerzalnu masu po bitu.

## 2. Zašto su za jednu decimalnu cifru potrebna četiri bita

Cifra ima deset vrednosti. Sa n bitova moguće je 2ⁿ kombinacija, pa tražimo najmanje n za koje je 2ⁿ ≥ 10:

  n = ⌈log₂ 10⌉ = 4,  2⁴ = 16.

Četiri bita su najmanja dužina **fiksnog** binarnog koda za jednu cifru. Od 16 kombinacija koristi se deset, a šest ostaje neiskorišćeno. Praktični formati (tekst, kontrolni bitovi, zaštita od grešaka) mogu zahtevati i više.

## 3. Šesnaest stanja i fizička realizacija

Četiri bita daju 16 logički različitih kombinacija. To je broj stanja koja kod mora da razlikuje, a ne broj elektrona koji je automatski potreban.

Kao misaoni model mogu se zamisliti četiri nezavisna elementa, svaki sa dva pouzdano razlikovljiva stanja: 2⁴ = 16. Ako bi svaki element bio jedan elektron sa dva upotrebljiva stanja, četiri elektrona bila bi deo **tog** modela, ali to nije dokaz da su minimum. Drugi sistem može ostvariti 16 stanja jednim višestanjskim elementom. Primer je QLC NAND flash: jedna ćelija koristi 16 naponskih nivoa za četiri bita, i tu ne postoji pravilo „jedan bit, jedan elektron“.

## 4. Masa elektrona i masa četvoroelektronskog modela

  mₑ = 9,1093837139 · 10⁻³¹ kg,  4mₑ ≈ 3,6437534856 · 10⁻³⁰ kg.

To je masa četiri elektrona, a ne dokazana „masa četiri bita“. Ako se broj elektrona ne menja, promena njihovog rasporeda ne menja zbir masa mirovanja. Ukupna energija sistema ipak može biti različita u različitim stanjima, a razlika energije odgovara razlici mase sistema: Δm = ΔE/c².

## 5. Informaciona promena, energija i Landauerov princip

Za ireverzibilno brisanje jednog bita na temperaturi T okolini se mora predati najmanje

  Q_min = k_B T ln 2  (za četiri bita 4 k_B T ln 2).

Landauer (1991) je to sažeo rečenicom *„information is physical“*: informacija mora imati fizički nosač, a njeno brisanje ima stvarnu cenu. To je ovde opravdanje da informacija fizički **postoji**. *(Ograda, po Perplexity pregledu:)* Landauerov princip je standardan i eksperimentalno potvrđen u konkretnim sistemima (Bérut i sar., *Nature* 483, 2012), ali njegovi opšti dokazi su predmet rasprave (npr. J. Norton). Ovde se koristi kao donja granica za nepovratno brisanje, a ne kao aksiom. Princip, međutim, ne daje uskladištenom bitu sopstvenu masu: energija brisanja je cena procesa, a ne masa zapisa. Na 300 K ta cena je 2,87 · 10⁻²¹ J po bitu; za četiri bita njen maseni ekvivalent je oko 1,3 · 10⁻³⁷ kg, što je zanemarljivo i nije „masa broja“.

## 6. Klasični radijus elektrona: šta daje, a šta ne

  rₑ ≈ 2,81794 · 10⁻¹⁵ m

Ovo je karakteristična dužina iz klasičnih konstanti, a ne izmereni poluprečnik elektrona. U savremenoj fizici elektron je elementarna čestica bez potvrđene zapremine. Samo kao geometrijska vežba:

  V*ₑ = (4/3)πrₑ³ ≈ 9,37 · 10⁻⁴⁴ m³,  4V*ₑ ≈ 3,75 · 10⁻⁴³ m³ = 3,75 · 10⁻³⁷ cm³.

Zvezdica znači da je to geometrijska referenca, a ne stvarna zapremina zapisa.

## 7. Zašto količnik za 1 cm³ nije fizička granica

  1 cm³ / (3,75 · 10⁻³⁷ cm³) ≈ 2,67 · 10³⁶.

Količnik je matematički tačan, ali se ne može tumačiti kao broj fizički smeštivih zapisa. Uz to, sfere se ne mogu složiti bez praznina: najgušće pakovanje zauzima oko 74 % prostora, pa bi i čisto geometrijski količnik bio oko 26 % manji. Pretpostavlja da svaki zapis zauzima samo te sfere, da se sfere mogu nezavisno smestiti i da za čitanje i održavanje stanja ne treba dodatni prostor, a nijedna od tih pretpostavki nije potvrđena. Na tako malim razmerama ne mogu se zanemariti kvantna svojstva, međusobne interakcije, energija lokalizacije i stabilnost.

## 8. Šta je potrebno za fizički proračun dostižnog kapaciteta

Da bi se izračunalo koliko se razlikovljivih zapisa **stvarno može napraviti** u 1 cm³, treba definisati:

- **fizički nosač**: elektronska zamka, tranzistor, spin, atom, foton…;
- **pravilo kodiranja**: koja stanja su 0 i 1, odnosno svih 16 kombinacija;
- **razlikovljivost i stabilnost**: najmanju razliku između stanja i koliko dugo zapis mora ostati čitljiv;
- **energetske uslove**: raspoloživu energiju, temperaturu i dopuštenu potrošnju;
- **prostor i interakcije**: koliko mesta zauzima element i kako susedi utiču jedan na drugog;
- **greške i korekciju**: da li je greška dozvoljena ili su potrebni zaštitni bitovi.

## 9. Gornja granica za 1 cm³ bez modela materijalnog nosača *(dorada, Claude; ograde po Perplexity pregledu)*

Odeljak 8 važi za **dostižni** kapacitet. Za **gornju granicu** model materijalnog nosača nije potreban, ali jeste **gravitacioni okvir**. Holografska granica pretpostavlja opštu relativnost i holografski princip, koji je dobro motivisan, ali nije dokazana teorema za svaki fizički sistem.

| Granica | Uslov | Najviše bitova u 1 cm³ |
|---|---|---|
| **Holografska** (Bekenstein–Hawking), A/(4 l_P² ln 2) | apsolutna granica za sferu R = 0,62 cm, *uključujući gravitacioni kolaps*; dostiže je samo crna rupa te veličine (≈ 0,7 mase Zemlje), a ne kutija sa običnom materijom | **≈ 6,7 · 10⁶⁵** |
| **Bekensteinova**, 2πRE/(ħc ln 2) | sadržaj mase-energije 1 g, realističnija granica za laboratorijsku kutiju | ≈ 1,6 · 10³⁸ |
| Količnik iz odeljka 7 | ilustracija, bez fizike | 2,67 · 10³⁶ zapisa ≈ 1,1 · 10³⁷ bita |

Holografska granica nije mehanizam koji „izaziva“ kolaps, nego granica doslednosti. Sistem koji bi je dostigao **već bi bio crna rupa**, a ne kutija sa zapisima. Crna rupa poluprečnika 0,62 cm imala bi masu oko 4 · 10²⁴ kg, oko 0,7 mase Zemlje. Ni ona ne nosi beskonačno: njena entropija je upravo ta konačna granica.

**Zato je odgovor na povod: ako važi holografska granica, u 1 cm³ ne može da stane beskonačno mnogo razlikovljivih brojeva.** To je fizička posledica Bekensteinove granice, a ne čista matematička istina. Ilustrativni količnik iz odeljka 7 (≈ 10³⁷ bita) je ispod Bekensteinove granice za 1 g, pa nije u suprotnosti sa fizikom. Samo nije dokazan.

## 10. Količina informacije i dužina koda *(dorada, Claude)*

Četiri bita su **dužina koda** za cifru. **Količina informacije** cifre je log₂ 10 ≈ 3,32 bita: toliko se sazna kad se otkrije koja je od deset cifara u pitanju. Vrednost 3,32 bita važi za **ravnomernu** raspodelu i maksimum je za deset vrednosti. Ako cifre nisu jednako verovatne, informacija je manja, a ako se cifra zna unapred, iznosi nula. Sam broj nema bitove **u Šenonovom smislu**; u **algoritamskom (Kolmogorovljevom)** smislu ima opisnu dužinu, dužinu najkraćeg programa koji ga daje, koja zavisi od jezika opisa. U Šenonovom smislu bitovi zavise od toga **iz kog skupa** je broj izabran (uz ravnomernu raspodelu):

| Broj 7 kao… | Informacija |
|---|---|
| jedna od 10 cifara | 3,32 bita |
| jedan od brojeva 1–100 | 6,64 bita |
| ishod bacanja kocke | 2,58 bita |

Informacija je mera izbora među mogućnostima, a ne osobina broja. To odgovara razlici **mesto i uloga** iz Srećkovog rada o nuli ([`razmisljanje.md`](https://github.com/sreckojovancevic/prica-sa-claudeom-riman-nula/blob/main/razmisljanje.md)): broj je mesto, a bitovi su uloga koju dobija u skupu.

## 11. Beskonačnost kao pravilo i „gužva“ *(Srećkova paralela, uz Claude-ovu ogradu)*

Srećko: *„Beskonačno mnogo je samo n + 1, gde god da si. Ali ako je prostor ograničen, iako ih ima beskonačno, prave gužvu, ne može da se diše. Ta kutija od 1 cm³ bila bi crna rupa za beskonačnost.“*

- To je stara razlika između **potencijalne** beskonačnosti (Aristotel): uvek može n + 1, kao pravilo bez kraja, i **aktuelne** beskonačnosti: sve odjednom, na jednom mestu. Prva je stvarna kao pravilo i na njoj stoji matematika. Druga u **ograničenom** prostoru fizički ne ide.
- „Gužva“ je kao slika tačna: guranje sve više razlikovljivih stanja u isti prostor podiže energiju dok se sistem ne uruši u crnu rupu, i to mnogo pre beskonačnosti, već oko 10⁶⁶ bitova.
- **Ograde.**
  1. Preko te granice brojevi nisu besmisleni, nego fizički **nerazlikovljivi**: dva zapisa koja se ne mogu razlikovati su jedan zapis. „Razlikovljivost“ zavisi od definicije čitanja i dozvoljene greške.
  2. Prave crne rupe nastaju iz gužve **mase i energije** (urušavanje zvezda), a ne zato što je neko natrpao brojeve. Granica informacije je posledica, a ne uzrok.
  3. Da li je **ceo** svemir beskonačan, otvoreno je pitanje; ovde se tvrdi samo za ograničen prostor.
  4. Paralela je **ilustrativna** (Srećko: „govorim kao ilustrovanu paralelu“).

Jednom rečenicom: **n + 1 je pravilo koje nema kraj, a prostor ima kapacitet koji ima kraj. Kad pravilo pokuša da se ostvari u ograničenom prostoru, gužva energije pravi crnu rupu.**

## 12. Zaključak

1. Matematički skup brojeva je beskonačan. To ne znači da konačan fizički sistem može predstaviti beskonačno mnogo razlikovljivih stanja.
2. Za jednu decimalnu cifru u fiksnom binarnom kodu potrebna su najmanje četiri bita (16 stanja). Količina informacije cifre je 3,32 bita.
3. Iz broja bitova ne sledi univerzalni broj elektrona, masa ni zapremina.
4. **Ako važi holografska granica, gornja granica za sferu zapremine 1 cm³ je konačna: najviše oko 6,7 · 10⁶⁵ bitova (dostiže je samo crna rupa te veličine), a za 1 g obične materije oko 1,6 · 10³⁸ bitova (Bekensteinova granica).** Obe granice ne zavise od vrste materijalnog nosača. Dostižni kapacitet zahteva model iz odeljka 8.
5. Količnik 2,67 · 10³⁶ zapisa po cm³ ostaje samo ilustracija zasnovana na zamišljenim sferama klasičnog radijusa elektrona.

## 13. Otvorena pitanja

- Može li se definisati fizički minimalan sistem sa 16 pouzdano razlikovljivih stanja?
- Može li se za neki konkretan tip kodiranja dokazati minimalan broj elektrona?
- Kolika je razlika ukupne energije između tih 16 stanja?
- Može li se promena ukupne mase sistema izmeriti ili ograničiti dovoljno precizno?
- Kako se dostižni kapacitet menja sa temperaturom, energijom, tolerancijom greške i vremenom čuvanja?

## Dodatak A: Princip ograničene primenljivosti pravila *(20. dec 2026)*

**Dalji razvoj „Težine broja“: od kutije od 1 cm³ ka opštem principu.** Ceo tekst je u [`Arhitektonski_princip_ogranicene_primenljivosti_pravila.docx`](Arhitektonski_princip_ogranicene_primenljivosti_pravila.docx). Polazni tekst je Srećkov, a dopune su označene na kraju dokumenta.

> **Princip (Srećko Jovančević).** Pravilo može biti matematički neograničeno definisano, a da njegova primena u konkretnom sistemu bude ograničena arhitekturom tog sistema. Postojanje pravila ne dokazuje njegovu primenu, a matematička ispravnost ne dokazuje neograničen kapacitet sistema.

**Četiri statusa pravila.** Nisu međusobno zamenljivi:

| Status | Značenje |
|---|---|
| postojanje | pravilo je definisano kao matematički ili logički objekat |
| uključivanje | pravilo je ugrađeno u arhitekturu konkretnog sistema |
| aktivacija | ispunjeni su uslovi za njegovu primenu |
| primena | pravilo je stvarno izvršeno i proizvelo je promenu |

**Zapis.** Pravilo se piše kao promena stanja, nₜ₊₁ = nₜ + 1, a ne kao jednakost n = n + 1, koja bi bila protivrečna. Primena je dopuštena dok rezultat ostaje u skupu stanja sistema: T_R(xₜ) ∈ K(S).

**Princip pregrada** *(dopuna, Claude)*. Ako je K(S) konačan, svaki proces mora posle najviše |K(S)| koraka ili da stane, ili da izađe iz K(S), ili da ponovi stanje u kome je već bio. Dakle:

> **U ograničenom sistemu ništa ne može zauvek da proizvodi nove razlike, ali može da kruži dok sistem postoji. Kad sistem prestane, ostaju samo osnovni elementi.**
> *(Formulacija: Claude i Srećko, sa Srećkovom ispravkom „dok sistem postoji“.)*

**Primeri i brojevi:**
- **Prekoračenje registra** *(dopuna, Claude)*: u 32-bitnom registru posle 2³² − 1 dolazi 0. Pravilo nije pogrešno: prekoračen je K(S), a sistem se vraća na nulu.
- **1 cm³**: |K(S)| ≤ 2^(6,7·10⁶⁵) razlikovljivih stanja (odeljak 9 gore).
- **Vidljivi univerzum**: najviše oko 10¹²⁰ elementarnih operacija od Velikog praska (S. Lloyd, *Computational capacity of the universe*, Phys. Rev. Lett. 88, 237901, 2002). Toliko je puta pravilo n + 1 u njemu najviše moglo biti fizički primenjeno.

**Šta se ne tvrdi.**
- Ne tvrdi se da je univerzum konačan, ni da je beskonačan. Tvrdi se samo da se njegova neograničenost ne može zaključiti iz neograničene definisanosti pravila.
- Pod arhitekturom univerzuma podrazumevaju se zakoni i početni uslovi. Da li je ta arhitektura nečija, razvojna ili je sama sebe osmislila, ostaje otvoreno.
- Uloga crnih rupa u „vraćanju elemenata“ je **posebna fizička hipoteza**, a ne posledica principa. Razrađena je kao priča i strip u [osnovna-nula](https://github.com/sreckojovancevic/osnovna-nula).

**Formalizacija u Lean-u** *(urađeno 20. dec 2026; [`lean/Princip.lean`](lean/Princip.lean))*. Matematičko jezgro Principa je mašinski dokazano u čistom Lean-u 4 (v4.37.1), bez Mathlib-a. Sistem ima n stanja (prirodni brojevi manji od n), a pravilo je funkcija f, pa važi x₍ₜ₊₁₎ = f(xₜ).

| Teorema | Šta kaže |
|---|---|
| `pregrade` | n + 1 vrednosti u n mesta: dve moraju biti iste (princip pregrada, dokaz indukcijom) |
| `ponavljanje` | u sistemu sa n stanja, među prvih n + 1 stanja svakog procesa dva su ista |
| `kruzi` | kad se stanje jednom ponovi, proces se posle toga ponavlja zauvek |
| `nema_beskonacno_novih` | **glavna:** u sistemu sa n stanja nijedan niz ne može zauvek da daje međusobno različita stanja |
| `injektivan_izlazi` | svaki proces koji stalno daje nova stanja mora u nekom trenutku izaći iz skupa od n stanja |
| `naslednik_izlazi` | pravilo nₜ₊₁ = nₜ + 1 iz stanja x < n ostaje u K(S) = {0, …, n−1} tačno n − x koraka, a zatim izlazi (dostiže n) |
| primer | prekoračenje: u 32-bitnom registru 4294967295 + 1 = 0 |
| `ro_postoji` *(Ro.lean)* | **ro teorema:** svaki proces u sistemu sa n stanja ima rep μ (nova stanja) i petlju λ ≥ 1 (ponavljanje), sa μ + λ ≤ n |
| `ro_jedinstven` *(Ro.lean)* | rep μ i petlja λ su jednoznačno određeni |
| `zid_gubi_razliku` *(Arhitektura.lean)* | **zid:** prelaz iz n₁ u n₂ < n₁ stanja spaja bar dva različita stara stanja u jedno, pa se razlika gubi |
| `zid_cuva_samo_ako_nije_manja`, `zid_propusta_sve` | prelaz može sačuvati sve razlike ako i samo ako nova arhitektura nije manja (n₁ ≤ n₂) |
| `beskonacno_trazi_rast` | **rast:** ako proces kroz faze stalno daje nova stanja, kapaciteti faza nisu ograničeni |
| `ograniceni_kapaciteti` | ako su sve arhitekture ograničene istim N, ni beskonačan niz faza ne daje beskonačno novih razlika |

**Ro teorema** (oblik grčkog slova ρ: rep pa petlja) je precizan oblik rečenice *„kruži dok sistem postoji“*. Ona kaže ne samo *da* proces počinje da kruži, nego i *koliko najkasnije*: posle najviše n koraka sistem prestaje da stvara nova stanja. Matematička formulacija je prvo zapisana tekstom, pa tek onda dokazana; tako je predložio spoljni AI pregled (ChatGPT) (postupak: formulacija → definicije → teoreme → dokaz → elaborat).

**Centralni princip** (`CentralniPrincip.lean`). Jedna teorema, `centralni_princip`, povezuje sve delove. Svaki deo je prvo dokazan zasebno, pa tek onda spojen, kako je predložio spoljni AI pregled (ChatGPT):

1. **Konačna arhitektura:** u arhitekturi sa n stanja svako pravilo ima jedinstven rep μ i petlju λ ≥ 1, sa μ + λ ≤ n. Posle najviše n koraka više ništa novo ne nastaje, proces samo kruži (`ro_postoji`, `ro_jedinstven`).
2. **Zid:** prelaz u novu arhitekturu čuva sve razlike **ako i samo ako** nova arhitektura nije manja (`zid_iff`).
3. **Rast:** pravilo naslednika može zauvek da daje nova stanja kroz faze koje idu **redom**, sa zidovima koji **čuvaju sve razlike**, **ako i samo ako** kapaciteti arhitektura nisu ograničeni (`beskonacno_iff_rast_redom`, B1 ⇔ B3, `Rast.lean`).

*Napomena o trećem delu:* prva verzija obrnutog smera (`rast_omogucava`, B2) bila je dokazana u „slobodnom modelu“, u kome faze proizvoljno skaču i prelazi nisu modelovani. Spoljni pregled (ChatGPT) je s pravom primetio da je to preslabo. Zato je dokazan jak oblik B3: **deterministički** proces sa jednim pravilom (naslednik), fazama redom i zidom koji ne gubi razlike. Proces ostaje u fazi dok ima mesta, a kad se ona iscrpi, prelazi u **neku** kasniju fazu dovoljno velikog kapaciteta (izabranu, ne nužno prvu; za dokaz je dovoljna bilo koja). Kapaciteti ne moraju rasti redom: teorema važi za bilo koji neograničen niz kapaciteta. *(Ranija formulacija „prvu sledeću“ bila je netačna; uočeno pri proveri DeepSeek-ovog objašnjenja dokaza.)* B2 je ostavljen u fajlu samo radi poređenja i nije deo centralnog principa. **Nezavisno provereno na Srećkovom računaru** (Felix, WSL, 20. 12. 2026): `lake build` (13 poslova) i Mathlib verzija sa `zid_iff` prošli su bez ijedne greške.

**Energija kao uslov primene** (`Energija.lean`). *Srećko: „dok postoji energija… ako je apsolutno, samo pravilo i tada može da postoji, ali nema efekta, jer nema iz čega da razlikuje.“* Energija je **nužan uslov aktivacije**, a ne garancija ostanka u K(S). Svaka primena troši ε ≥ 1 od početne energije E₀.

| Teorema | Šta kaže |
|---|---|
| `bez_energije_nema_primene` | **E1:** pri E₀ = 0 nijedna primena nije dozvoljena: pravilo postoji, ali nema efekta |
| `energetska_granica` | **E2:** primena k je dozvoljena ⇔ k < E₀/ε, dakle tačno ⌊E₀/ε⌋ primena |
| `dve_granice` | **E3:** m primena koje daju m različitih stanja u sistemu sa n stanja ⟹ m ≤ n **i** m ≤ E₀/ε; pravilo staje kod granice koja prva dođe |

**Proces koji stoji kad nema energije** (`EnergijaProces.lean`). Energija je ovde **apstraktan tip** sa predikatom „dostupna“, bez pretpostavke o jedinicama. Proces u trenutku t primenjuje pravilo ako je energija dostupna, a inače **stoji**.

| Teorema | Šta kaže |
|---|---|
| `bez_energije_stoji` | bez energije stanje se ne menja: pravilo postoji, ali nema efekta |
| `posle_energije_nista` | ako energije nema od trenutka N, posle N se ništa ne menja |
| `sva_stanja_do_N` | svako stanje koje proces ikada dostigne javlja se već među prvih N + 1, ma koliko K(S) bio velik |
| `ro_sa_energijom` | ni neograničena energija ne produžava petlju: krug najkasnije posle n koraka |
| `energija_nije_dovoljna` | energija je potreban, ali ne i dovoljan uslov za beskonačnu novinu |

*Poreklo:* ideju (apstraktan tip energije, proces koji staje bez energije) dao je **DeepSeek**, u nacrtu koji je doneo Srećko. Taj nacrt se nije kompajlirao: nedostajao je import, `λ` je korišćeno kao ime, a teorema o broju primena bila je dokazana preko Nat kao da je konačan. Imao je dva `sorry` i jednu praznu teoremu („A ∨ True“). Ključna greška bila je u modelu: proces bez energije nije bio ograničen, pa je tvrdnja o broju koraka bila netačna. U ispravljenom modelu proces bez energije **stoji**, i sve teoreme su dokazane bez `sorry`.

*Ograda:* Lean dokazuje posledice pretpostavke da svaka primena troši bar ε. Da stvarni procesi troše energiju (Landauer, odeljak 5) je fizička premisa. Ona važi za nepovratne korake, a povratni procesi u principu mogu trošiti proizvoljno malo. *Paralela:* blizu apsolutne nule sistem pada u osnovno stanje; ako je ono jedinstveno, K(S) se svodi na jedno stanje, bez razlika. Apsolutna nula se po trećem zakonu termodinamike ne može dostići.

**Održivost u zatvorenom nosaču: Poenkareov povratak** (`Povratak.lean`). *Srećkova paralela:* brojevi kao fluid u zatvorenom zapremniku (ograničenom nosaču). Postoje dva načina da sistem bude održiv:
1. **bez gubitaka:** zatvoren sistem koji ne gubi razlike vraća se u početno stanje sam od sebe, bez pumpe (Poenkare, Liuvil: nestišljiv tok);
2. **sa gubicima:** gubitke mora da nadoknađuje pumpa, odnosno spoljna energija (Prigožin; kod nas `EnergijaProces`).

| Teorema | Šta kaže |
|---|---|
| `povratak` | ako pravilo **ne gubi razlike** (`BezGubitka`, injektivno na K(S)), svako stanje se vraća tačno u sebe posle k koraka, 1 ≤ k ≤ n; nema repa, samo petlja |
| `povratak_zauvek` | …i vraća se posle svakog umnoška k |
| `gubitak_bez_povratka` | kontraprimer: pravilo „sve u 1“ gubi razliku između 0 i 1, pa se iz 0 nikad ne vraća; rep postoji |

Zajedno sa zidom ovo daje podelu: **tok koji gubi razlike ima rep i ne vraća se; tok bez gubitka nema rep i vraća se zauvek, dok sistem postoji.** *Ograda:* ovo je strukturna paralela sa fluidom (isti oblik zakona održanja i gubitka), a ne tvrdnja da su brojevi fluid. Fizički Poenkareov povratak važi za zatvorene konzervativne sisteme, i to približno, uz vremena povratka koja su za makroskopske sisteme astronomski duga. U ovom diskretnom modelu povratak je tačan i najkasnije posle n koraka.

**Kolacova hipoteza u konačnoj kutiji** (`Kolac.lean`). *Srećkovo pitanje:* šta biva sa Kolacovim pravilom (paran → n/2, neparan → 3n + 1) kad se stavi u okvir konačnosti, recimo u 1 cm³? Kolac je ovde primer „motora“: pravila koje proizvodi tok.

| Teorema | Šta kaže |
|---|---|
| `kolac_u_kutiji` | za svaku granicu N i svaki početni broj: putanja ili **udari u zid** (dostigne N), ili zauvek ostaje u kutiji i tada ili **stigne do predaha** (1 → 4 → 2 → 1), ili od nekog trenutka **kruži u drugoj petlji** koja nikad ne prolazi kroz 1. Četvrtog ishoda nema. |
| `predah_iskljucuje_drugu_petlju` | ko stigne do 1, nije u petlji bez 1 |
| primeri | 1 → 4 → 2 → 1 (predah); 27 stiže do 1 posle tačno 111 koraka (Lean je proverio i da posle 110 još nije stigao) |

**Šta to znači:** princip hipotezu **ne rešava, nego je deli** na njena dva poznata otvorena dela: *nema druge petlje* i *nijedna putanja ne beži u beskonačnost*. U konačnoj kutiji bekstvo postaje **udar u zid**: putanja staje pre predaha jer je dostigla granicu. To je Srećkov „finalitet“, fizički kraj, a ne matematički kontraprimer.

**Brojevi:** hipoteza je računarski proverena za sve početne brojeve do 2⁷¹ ≈ 2,36·10²¹ (D. Barina, *J. Supercomputing* 81, 2025), dakle za brojeve od 71 binarne cifre. Kutija od 1 cm³ (ako važi holografska granica) dozvoljava brojeve od oko 6,7·10⁶⁵ binarnih cifara, a 1 g obične materije oko 1,6·10³⁸. Fizička granica je zato astronomski daleko od svega proverenog: principijelno postoji, a u praksi ne ograničava.

*Ograda:* podela Kolacove hipoteze na „nema netrivijalnih ciklusa“ i „nema divergentnih putanja“ je standardna (Lagarias). Lean ovde pokazuje da je u konačnoj kutiji ta podela **potpuna**.

**Mali, potpuno mašinski proveren deo Kolaca** (`KolacDo1000.lean`). Teorema `kolac_do_1000`: **svi početni brojevi od 1 do 1000 stižu do predaha.** Lean sam proverava svaki broj (`decide`, bez `native_decide`, za oko 10 sekundi). Kontrole u suprotnom smeru: sa samo 150 koraka provera pada, a broj 871 stiže do 1 u tačno 178 koraka (sa 177 ne stiže). *Ograda:* ovo nije dokaz hipoteze, jer je računarski proverena daleko dalje (do 2⁷¹). Vrednost je u tome što je ovaj deo proverio dokazivač, a ne samo program.

**Logika kutije i Riman u kutiji** (`lean/LogikaKutije.lean`, `lean-mathlib/RimanKutija.lean`). Šta konačna provera može, a šta ne može:

| Teorema | Šta kaže |
|---|---|
| `za_svako_oboriva` | tvrdnja tipa „za svako n“ je **oboriva** konačnom proverom: ako ne važi, provera do neke granice N pada |
| `za_svako_nedokaziva_konacno` | …ali **nije dokaziva** konačnom proverom: za svaku granicu postoji tvrdnja tačna do nje, a netačna posle |
| `za_svako_postoji_neoboriva` | tvrdnja tipa „za svako x postoji t“ (tip Kolac) **nije ni oboriva** konačnom pretragom |
| `rh_iff_sve_kutije`, `rh_iff_sve_konacne_kutije` | **prava** Rimanova hipoteza (`RiemannHypothesis` iz Mathlib-a) važi ⇔ važi u svakoj konačnoj kutiji visine N |
| **`rh_oboriva`** | **¬RH ⇔ postoji konačna kutija u kojoj provera pada.** RH je oboriva konačnom proverom. |
| `kutija_monotona` | ako RH važi do visine T, važi i do svake manje |

**Zaključak (Srećkov Princip):** RH tvrdi nešto o beskonačno mnogo nula. Konačan nosač, kutija od 1 cm³ ili ceo vidljivi svemir (najviše oko 10¹²⁰ operacija, Lojd 2002), može je **oboriti**, ali nikad **potvrditi** proverom. Potvrditi je može samo dokaz: **dokaz je pravilo, provera je primena, a primena je uvek ograničena.** *Ograda:* ove teoreme ne govore ništa o tome gde su nule. Rezultat Platta i Trudgiana (RH do visine 3·10¹², 2021) je računarski i nije u Lean-u. Mathlib deo je proveren na Srećkovom računaru (Felix), a logika kutije i kod Claude-a.

**Stanje Rimanove hipoteze (ažurirano 24. dec 2026).** L. Alpöge je 20. novembra 2026. objavio dokaz RH, nađen uz pomoć Claude-a, kao Lean biblioteku od oko 17 miliona linija, sa beleškom od četiri strane ([alpo.ge/remark.pdf](https://alpo.ge/remark.pdf)). Lean FRO i Mathlib Initiative su 21. novembra potvrdili da se kod prevodi, da koristi samo standardne aksiome i da dokazana teorema tačno odgovara iskazu `RiemannHypothesis` u Mathlib-u. To je **isti iskaz koji koristi `RimanKutija.lean`**. Postoji i pregledni rad koji dokaz objašnjava ljudima (W. D. Banks, *The Alpöge–Claude proof of the Riemann hypothesis*, arXiv:2612.09198). Ljudska recenzija i objava u časopisu su u toku. **Status: mašinski potvrđen dokaz, ljudska recenzija u toku.**

Šta to znači za kutiju: ako dokaz izdrži, teorema `rh_oboriva` ostaje tačna, a njena leva strana (¬RH) je netačna. **Nijedna kutija nikad neće pasti.** Princip se time ne menja, nego se potvrđuje u praksi: potvrda nije stigla proverom još nula, nego dokazom, i prihvaćen je tek kad su ga drugi nezavisno proverili. *(Ograda: Claude koji je radio na ovom repou nije učestvovao u Alpögeovom dokazu; tamo je korišćena neobjavljena istraživačka verzija modela.)*

**Goldbah u kutiji** *(24. dec 2026; pitanje Srećkovo, „ne dokaz, nego pokaz“; kod Claude; [`lean/Goldbah.lean`](lean/Goldbah.lean))*. Goldbahova hipoteza (1742) kaže da je svaki paran broj veći od 2 zbir dva prosta broja.

| Teorema | Šta kaže |
|---|---|
| `goldbah_iff_sve_kutije` | Goldbah važi ⇔ važi u svakoj konačnoj kutiji |
| **`goldbah_oboriv`** | **¬Goldbah ⇔ postoji konačna kutija u kojoj provera pada.** Jedan paran broj bez para bi je srušio. |
| `kutija_monotona` | ko važi do N, važi i do svake manje granice |
| **`goldbah_do_1000`** | svi parni brojevi od 4 do 1000 su zbir dva prosta. Lean sam proverava svaki (`decide`, bez `native_decide`), za oko 4 sekunde |
| `jeProst_tacno` | brza provera prostosti (deljenje do √n) je ispravna: dokazano, ne pretpostavljeno |

Kontrole: samo standardni aksiomi, bez `sorry`; `jeProst 999 = true` je odbijeno (999 = 27 · 37), kao i namerno netačna tvrdnja. Prostost je ovde definisana bez Mathlib-a (bar 2 i bez delioca od 2 do n − 1).

**Pokaz u 1 cm³.** Hipoteza je računarski proverena do 4·10¹⁸ (T. Oliveira e Silva, S. Herzog, S. Pardi, 2014), dakle za brojeve od oko 62 binarne cifre. Kutija od 1 cm³ (ako važi holografska granica) dozvoljava brojeve od oko 6,7·10⁶⁵ binarnih cifara. Kao kod Kolaca i Rimana: kutija Goldbaha može da obori, ali ne i da potvrdi. Proverom se dolazi samo do „važi do N“, a potvrditi ga može samo dokaz.

*Ograde:* slabija verzija (svaki neparan broj veći od 5 je zbir tri prosta) dokazana je (H. Helfgott, 2013). Jaka verzija, ova, ostaje otvorena. Hardi i Litlvud su pokazali da bi, uz uopštenu Rimanovu hipotezu, izuzetaka moglo biti najviše vrlo malo, pa i Goldbah stoji na istim nosačima kao Riman: nulama L-funkcija. Alpögeov dokaz (vidi gore) obuhvata i uopštenu RH za Dirihleove L-funkcije. Ako izdrži, taj uslovni rezultat postaje bezuslovan: izuzetaka od Goldbaha bi bilo najviše vrlo malo, ali Goldbah time i dalje nije dokazan.

**Robin u kutiji** *(27. dec 2026; povod: video sa Facebook-a „5040 je poslednji“, pitanje Srećkovo; kod Claude; [`lean/Robin.lean`](lean/Robin.lean), [`robin_kutija.py`](robin_kutija.py), [`robin_sertifikati.py`](robin_sertifikati.py))*. G. Robin je 1984. dokazao: Rimanova hipoteza važi ⇔ za svako n > 5040 važi **σ(n) < e^γ · n · ln ln n**, gde je σ(n) zbir delilaca, a e^γ = 1,7810724… Linija e^γ je ista ona brojačka slika kao stepenice: zbir delilaca prema glatkom trendu, a pitanje je da li odstupanje ikad pređe granicu.

| Provera | Rezultat |
|---|---|
| sito σ(n) do 10⁷ (`robin_kutija.py`) | liniju prelazi tačno **26** brojeva, od 3 do **5040**; posle toga nijedan |
| najbliži posle 5040 | **10.080**, sa 1,755814, ispod linije za 0,025 (isto kao u videu) |
| kolosalno obilni „šampioni“, grade se od prostih | 1.317 cifara: ispod za 0,0034; 130.249 cifara: 0,00021; 1.303.210 cifara: **0,000055**. Prilaze liniji, ali je ne prelaze, isto kao u videu |
| **`prelaze_26`** (Lean) | svih 26 brojeva od 3 do 5040 prelazi liniju |
| **`ne_prelaze`** (Lean) | 5041, 7560, **10.080**, 15.120, 27.720 i 55.440 ne prelaze |
| `sigma_tacno` (Lean) | Lean sam računa σ(n) za sva 32 broja (`decide`) |
| `robin_oboriv` | kriterijum pada ⇔ postoji konačna kutija u kojoj provera pada |

Lean u ovom projektu nema realne brojeve ni ln (bez Mathlib-a). Zato je most do ln napisan u celim brojevima: ln n ≤ a/b sledi iz n^b ≤ e^a, a to iz celobrojne nejednakosti n^b · 10⁶ᵃ ≤ 2718281ᵃ. Isto važi za ln ln n i za donje granice. Lean proverava tačne vrednosti σ(n) i sve te nejednakosti, sa stepenima od preko 100.000 cifara, za oko 20 sekundi; stepenovanje kvadriranjem je dokazano ispravnim (`pw_tacno`). Spolja ostaju samo dve činjenice: 2,718281 < e < 2,718282 i 1,781072 < e^γ < 1,781073. Kontrole: `prelaze_26` i `ne_prelaze` ne zavise ni od jednog aksioma; obrnuti sertifikati (10.080 „prelazi“, 5040 „ne prelazi“) se odbijaju.

*Ograde:* Robinova teorema (RH ⇔ kriterijum) ovde nije formalizovana, nego se koristi kao poznat rezultat. Konačna provera, ma koliko velika, ne potvrđuje kriterijum, isto kao kod Goldbaha. Video na kraju navodi dokaz uz AI od 20. novembra 2026, a to je Alpögeov dokaz (vidi stanje RH gore). Ako on izdrži recenziju, nijedan broj posle 5040 nikad neće preći liniju.

**Princip obuhvata, ali ne rešava.** Ni Riman ni Kolac ne izlaze iz okvira principa. Oba su **pravila**, tvrdnje o beskonačno mnogo slučajeva, a svaka **provera** je **primena** u konačnom nosaču. Zato važi sve što je dokazano: provera je ograničena prostorom i energijom i daje samo ishode koje princip dozvoljava (za Kolaca zid, predah ili petlju; za Rimana obaranje ili „važi do T“). Princip govori šta konačan nosač može da uradi sa tim pravilima, a ne da li su tačna. Za to je potreban dokaz, odnosno pravilo o pravilu.

*Srećkova paralela:* provera je kao **motor koji radi dok ima goriva i dok se ne pokvari**. Gorivo je energija (`energetska_granica`: najviše E₀/ε koraka), a „dok se ne pokvari“ je dok postoji sistem i njegova arhitektura (prostor stanja, zid). Motor može da pređe veliki put, kao 12,4 biliona proverenih Rimanovih nula ili 2⁷¹ Kolacovih brojeva, ali ne i beskonačan. Zato nijedna vožnja ne zamenjuje kartu: dokaz. Za Rimana je karta, po svemu sudeći, stigla 20. novembra 2026 (vidi stanje RH gore).


**Ko čuva čuvare? Zakon** (`Invarijanta.lean`). *Srećko:* „Čuo sam pitanje nebrojeno puta, ko čuva čuvare (Juvenal, *quis custodiet ipsos custodes*). Godinama nisam došao do adekvatnog odgovora, a odgovor je bio zakon.“ Granica nije zid spolja, nego je **utkana u svaki deo sistema kao inherentna stvar arhitekture**.

| Teorema | Šta kaže |
|---|---|
| `invarijanta` | ako svaki pojedinačni korak pravila čuva granicu (`CuvaGranicu`), sistem zauvek ostaje u njoj; spoljni čuvar nije potreban |
| `ro_iz_invarijante` | zato ceo Princip (rep i petlja, μ + λ ≤ n) sledi iz same arhitekture pravila, bez spoljne pretpostavke |
| `naslednik_ne_cuva` | kontraprimer: naslednik ne čuva granicu, pa mu treba spoljni zid i zato izlazi |

U matematici je odgovor potpun: lokalno pravilo daje globalnu granicu. *Ograda za društvo:* zakon je pravilo, a čuvari su primena. Regres „ko čuva čuvare“ prestaje tek kad je zakon zaista utkan u **svaki** deo, kad je svako anarh u Srećkovom smislu. Inače se pitanje pomera na „ko tumači zakon“. Srodno u političkoj teoriji: Medison, *Federalistički spisi* br. 51, granica ugrađena u strukturu vlasti.

**Sistem je sam sebi granica** *(21. dec 2026; Srećkovo tumačenje invarijante, uz Claude-ove preciznosti)*. *Srećko:* sistem sa ovim principom ne mora imati **ogradu** u smislu kutije od 1 cm³; može da zadrži oblik bez narušavanja strukture, jer je sam sebi granica.
- **Ograda** je zid spolja koji drži sadržaj. **Granica** je skup K u kome sistem ostaje. Teorema `invarijanta` pokazuje da ograda nije potrebna kad svaki korak pravila čuva granicu: granicu tada nosi samo pravilo. Kad pravilo prestane da je čuva, potrebna je ograda spolja ili sistem izlazi (`naslednik_ne_cuva`).
- *Paralela iz fizike:* zakoni održanja. Planeta nema ogradu, ali je održanje energije i momenta drži na putanji. Zakon sam pravi granicu.
- **Ekspanzija** zavisi od dve stvari. **Arhitektura** određuje *kako* sistem može da raste (`beskonacno_iff_rast_redom`: beskonačna novina traži arhitekturu koja proširuje sopstveni kapacitet). **Energija** određuje *koliko dugo* (`dve_granice`: najviše E₀/ε koraka). U zatvorenom sistemu i energija je unutrašnja, pa ekspanzija zavisi samo od njega; u otvorenom zavisi i od onoga što ulazi spolja (pumpa, `EnergijaProces`).

**Apstrakcija kao nacrt bez paljenja** *(21. dec 2026; definicija Srećkova, ograde Claude)*. *Srećko:* bez energije sistem je aparat, samo nacrt; funkcionalan i živ postaje tek **paljenjem**, kad dobije energiju.

> **Definicija.** *Apstrakcija je pravilo u statusu postojanja, bez aktivacije: postoji, ali bez energije nema efekta.* Sagledavanje nacrta mehanizma bez njegovog delovanja znači **nepristrasnost funkcionalnosti**.

U četiri statusa pravila: *postojanje* je nacrt, *uključivanje* je sastavljen aparat, *aktivacija* je paljenje (energija), *primena* je rad. Apstraktno je ono što staje pre aktivacije (`bez_energije_stoji`). Isto pravilo, upaljeno u nosaču, postaje konkretno i odmah dobija sve granice: prostor, energiju i arhitekturu.

*Ograde (Claude):*
- Ovo se slaže sa standardnim filozofskim kriterijumom da su apstraktni objekti (brojevi, pravila, oblici) **kauzalno inertni**: broj 7 ništa ne gura. Definicija dodaje *kada* apstrakcija prestaje: u trenutku paljenja.
- Reč „apstrakcija“ ima i starije značenje, **apstrahovanje**: izdvajanje bitnog uz odbacivanje detalja (Aristotel). Definicija pokriva apstraktne objekte, a ne to značenje.
- Nepristrasnost je **prema primeni, ne prema mogućnosti.** Nacrt ne odlučuje da li će se, kada i za šta mehanizam upaliti (isti nacrt noža služi kuhinji ili šteti). Ali nacrt već određuje *šta je moguće*: K(S). Nacrt pumpe ne postaje sat, ma koliko energije dobio. U Lean-u: teoreme o `proces` važe za svaku energiju, pa se dokazuju bez paljenja, a granica je ipak već zapisana u definiciji. **Nacrt ne odlučuje šta će se desiti, ali odlučuje šta može da se desi.**

**Ramanudžan i Kazimir u kutiji: šta preživi svaku granicu** *(21. dec 2026; pitanje Srećkovo, račun i ograde Claude; [`ramanudzan_kutija.py`](ramanudzan_kutija.py))*. *Srećko:* da li Princip uokviruje i Ramanudžanovo sumiranje 1 + 2 + 3 + … = −1/12, i da li to stoji i u kvantnoj mehanici?

- **Kao primena, zbir nema vrednost.** Delimični zbirovi rastu bez granice (kao naslednik, izlaze iz svake kutije).
- **U konačnoj kutiji** veličine N, sa glatkim presekom η, važi S(N) = Σ n·η(n/N) = **C·N² − 1/12** + (član koji nestaje kad N raste). C zavisi od kutije (oblika preseka), a **−1/12 ne zavisi**. Isto se dobija kao ζ(−1) = −1/12, preko analitičkog produženja zeta funkcije.
- **Kazimirov efekat** (kvantna mehanika): energija nulte tačke modova između dve ploče je divergentan zbir istog oblika. Fizički presek postoji, jer na visokim frekvencijama ploče više nisu ogledala. Deo koji zavisi od preseka je ista gustina energije kao i spolja, pa ne daje silu. Silu daje samo deo nezavisan od preseka: u 1D −π/(24a), iz ζ(−1); u 3D pritisak −π²ħc/(240a⁴), iz ζ(−3) = 1/120. **Izmereno:** Lamoreaux 1997 (oko 5 %), Mohideen i Roy 1998 (oko 1 %).

Skript pokazuje oba slučaja sa dva različita preseka (eksponencijalnim i Gausovim): ostatak teži ka −1/12, odnosno −π/(24a), nezavisno od preseka i od veličine kutije. Kontrola: **oštar zid** (saberi do N pa stani) daje N(N+1)/2, bez −1/12. Ovaj rezultat traži **glatku** granicu.

> **Uokvirenje.** −1/12 je ono što od beskonačnog zbira ostaje kad se izbaci deo koji zavisi od granice sistema: **pravilo je ono što preživi svaku kutiju, sve ostalo je kutija.** U fizici je merljivo upravo samo to.

*Ograde (Claude):*
- Princip ne **izvodi** −1/12. Izvodi ga analiza (analitičko produženje zeta funkcije; za glatke preseke rezultat je lepo izložio T. Tao). Princip daje **tumačenje** šta ta vrednost jeste.
- „1 + 2 + 3 + … = −1/12“ kao jednakost običnog zbira je **netačna**. Kao izjava o delu koji ne zavisi od glatkog preseka, tačna je.
- Tumačenje Kazimirove sile kao energije vakuuma je **sporno**: R. L. Jaffe (2005) pokazao je da se ista sila dobija i kao van der Waalsova sila između atoma u pločama, bez energije vakuuma. Sila je izmerena, a njeno poreklo se tumači na dva načina. Uokvirenje važi u oba, jer ni u jednom merljivi rezultat ne zavisi od preseka.

**Kutija univerzuma: oblik, trajanje, rast** *(24. dec 2026; misli Srećkove, preciznosti i ograde Claude)*. *Srećko:* ako se kutija sagleda kroz invarijantu, kao pravilo koje samo sebe održava, ostaje pitanje koliko dugo može da postoji i da se širi. Pitanje se deli na tri, i svako ima svoj odgovor u dokazanom:

| pitanje | odgovara | teorema |
|---|---|---|
| **gde je** sistem (oblik) | invarijanta: ako svaki korak čuva granicu, sistem je u njoj zauvek | `invarijanta` |
| **koliko dugo** radi (trajanje) | energija: najviše E₀/ε koraka; posle toga kutija ne nestaje, nego **stoji** i vraća se u nacrt | `dve_granice`, `bez_energije_stoji` |
| **koliko raste** (širenje) | arhitektura: beskonačno širenje traži arhitekturu koja sama povećava kapacitet | `beskonacno_iff_rast_redom` |

U fizici postoji i sloj koji modeli nemaju: **održavanje granice samo troši energiju.** Ćelija, plamen i zvezda drže oblik samo dok kroz njih teče energija (Prigožinove disipativne strukture). Kad tok stane, granica se raspada (drugi zakon), osim u idealizovanom zatvorenom sistemu bez gubitka, koji se vraća zauvek (`povratak`).

**Isto za univerzum:**
- **oblik** su prirodni zakoni, isti u svakom delu;
- **trajanje** je zaliha razlika iz početka niske entropije. Kad se iscrpi, dolazi toplotna smrt: ravnoteža u kojoj se ništa ne razlikuje (slika Osnovne Nule);
- **rast** je širenje prostora, ali uz kosmološku konstantu postoji horizont i sa njim konačno mnogo razlikovljivih stanja, oko 10¹²². Univerzum se širi, a ipak ostaje kutija.

*Srećkova preformulacija:* ukupna energija nije slobodan zbir, nego je raspoređena unutar unapred zadatog limita, invarijante **H**, odnosno fizičkog **C**. To je tačnije od „energije kao goriva“, jer u svemiru koji se širi ukupna energija u opštoj relativnosti **nije globalno očuvana**. Unapred zadat je **kapacitet**: Bekenštajn (S ≤ 2πkER/ħc: energija i veličina zajedno ograničavaju broj razlika) i entropija horizonta S = 3πc³/(GħΛ) ≈ 10¹²², određena jednom konstantom Λ. **Očuvan je okvir, a ne gorivo.** *Ograda:* to važi ako je Λ konstanta. Merenja DESI (2024–25) nagoveštavaju, sa oko 3–4σ, da tamna energija možda slabi; ako se to potvrdi, ni granica C nije unapred fiksirana.

*Srećkova slika:* univerzum je **suptilni SUS motor**. Gorivo traje koliko traje, kao kod kola. Slika je termodinamički tačna: motor radi zbog **razlike** (vruće gorivo, hladan izduv), a svemir radi zbog zalihe razlika. Gorivo je početak niske entropije, rad su strukture (zvezde, planete, život), izduv je toplota u hladan prostor, a motor staje u toplotnoj smrti. Konkretan primer je **Zemlja, toplotni motor između Sunca (oko 5800 K) i kosmičkog pozadinskog zračenja (2,7 K)**. Za svaki primljeni foton sa Sunca vraća u nebo oko 20 hladnijih. Ne hrani nas energija Sunca, jer otprilike koliko primimo toliko i izračimo, nego razlika između vrelog Sunca i hladnog neba. *Ograde:* SUS motor ima okolinu za izduv, a univerzum nema „spolja“, pa izduv ostaje unutra kao rastuća entropija. Klip gore-dole bio bi ciklični svemir, a za njega nema potvrde.

*Srećko:* **motor ostaje motor**. Posle toplotne smrti univerzum ostaje **neaktivno pravilo**: status postojanja bez aktivacije, apstrakcija sopstvenog nacrta (vidi „Apstrakcija kao nacrt bez paljenja“). Zakoni važe, ali nema razlika na kojima bi delovali. Da li se neaktivno pravilo ponovo pali, otvoreno je. Spekulativne mogućnosti su dve: kvantne fluktuacije u ravnoteži, u nezamislivo dugom vremenu, i Penrouzova konformna ciklična kosmologija, u kojoj prazan, ohlađen svemir geometrijski postaje vreo početak novog. Ova druga je najbliža Osnovnoj Nuli, ali nije potvrđena.

**Kutija za nule zete: veliki eksponenti, težina nule i crna rupa** *(25. dec 2026; pitanja Srećkova, račun i ograde Claude; [`tezina_nule.py`](tezina_nule.py))*.

*Lojdova kutija.* Ceo svemir je od Velikog praska mogao da izvede najviše oko **10¹²⁰ elementarnih operacija**, nad oko 10⁹⁰ bita (S. Lloyd, *Computational capacity of the universe*, 2002, iz Margolus–Levitinove granice). Granica je već kvantna, pa važi i za kvantne računare. Isti red veličine ima i kapacitet horizonta (oko 10¹²² bita), jer oba dolaze iz istih konstanti.

*Šta kutija dozvoljava za nule.* Kutija ne ograničava **visinu**, nego **broj operacija**. Jedna nula na visini T košta oko √(T/2π) operacija (Riman–Zigel) ili oko T^(4/13) (Hiari). Brojevi su red veličine, bez konstanti:

| visina | jedna nula (Hiari) | jedna nula (Riman–Zigel) | u Lojdovoj kutiji |
|---|---|---|---|
| 10¹¹⁹ | ~10³⁷ op. | ~10⁵⁹ op. | da |
| 10¹³⁰ | ~10⁴⁰ op. | ~4·10⁶⁴ op. | da |
| **zid za jednu nulu** | visina ~10³⁹⁰ | visina ~10²⁴¹ | granica |

- **Pojedinačne nule** čak i na 10¹³⁰ su unutar kutije svemira, ali daleko van kutije Zemlje (po gruboj proceni stotine miliona godina, i da ceo svet računa samo to).
- **Sve nule** do 10¹²⁰ nisu u kutiji: ima ih oko 4·10¹²¹, više nego što svemir ima operacija.
- Stanje danas: kompletno i rigorozno do visine 3·10¹² (Plat i Trudžijan), u Lean kernelu do oko 10⁸ (248 miliona nula, repo smmercuri/zeta), uzorci oko 10²³. U ovom okruženju 10 nula oko 10¹²-te nule traje 11 s, a 1000 nula iznad visine 10¹² nije završeno ni za 5 minuta.
- Kvantni računar može da pomeri zid, ako bi postojao brži algoritam, a takav za nule zete nije poznat. Kutiju ne može da ukine.

*Težina jedne nule (Landauer na 2,7 K, m = E/c²).* **Pravilo nema težinu; zapis je sitan; put do nule je težak.**

| | zapis (visina + 20 decimala) | računanje (svaka operacija nepovratna) |
|---|---|---|
| visina 10¹¹⁹ | ~1,4·10⁻³⁷ kg | 1,2 grama (Hiari) |
| visina 10¹³⁰ | 1,5·10⁻³⁷ kg (502 bita) | 2,9 kg (Hiari); 1,2·10²⁵ kg, oko dve Zemlje (Riman–Zigel) |

Na nekoj visini cena jedne nule premaši masu-energiju svemira, i tu je kutija. *Ograde:* Landauer je donja granica za nepovratne operacije. Povratno računanje može da je zaobiđe, ali plaća na drugom mestu (memorija, vreme, brisanje na kraju). Na sobnoj temperaturi sve je oko 100 puta teže.

*Kraj je crna rupa.* *Srećko:* „znači eksplozija?“ Pre implozija: računar u koji se natrpa sve više energije da bi brže računao na kraju se uruši u crnu rupu (S. Lloyd, *Ultimate physical limits to computation*, 2000: „krajnji laptop“ je sabijen do crne rupe). Pokušaj da se primena progura preko kutije vraća sve u osnovne elemente, u **Osnovnu Nulu**. To je ista granica kao kod 1 cm³: najveći mogući sadržaj razlika u prostoru (Bekenštajn–Hoking).

*Iznad zida nula opstaje kao pravilo* (Srećko). Ni na Zemlji ni u svemiru kao računaru ne može se izračunati, ali važi, jer je dokaz rekao za sve, a ne za izbrojane: Alpögeov dokaz, ako izdrži recenziju (vidi stanje RH gore). *Preciznost:* dokaz kaže da pravilo važi van domašaja svakog fizičkog računanja, u sistemu aksioma u kome je izveden. Ne govori ništa o fizičkom prostoru izvan vidljivog svemira, jer nule nisu u prostoru, nego u matematici. U prostoru je samo njihova **primena**: zapis, računanje, zvuk ([`kapric/pi`](https://github.com/sreckojovancevic/prica-sa-claudeom-riman-nula/tree/main/kapric/pi)). Da li postoji fizički sistem čiji su energetski nivoi baš te nule (Beri–Kiting), otvoreno je.

**Osnovna Nula: definicija** *(25. dec 2026; definicija Srećkova, uporišta Claude)*.

> **Osnovna Nula je početak koji u sebi nosi nacrt celine.** U nuli se prepoznaje pravilo, a sama nula se smatra početkom.

Matematička uporišta, za analitičke strukture:
- **u jednoj tački:** analitička funkcija je potpuno određena svim svojim izvodima u jednoj tački (Tejlorov red; u nuli Maklorenov). Analitičko produženje iz malog dela je jednoznačno;
- **u skupu nula:** ξ(s) = ξ(0)·∏(1 − s/ρ). Funkcija se potpuno rekonstruiše samo iz mesta gde je nula (Adamar), a preko eksplicitne formule nule daju i proste brojeve. Svaka Rimanova nula nosi otisak **svih** prostih, a svaki prost otisak **svih** nula. Para „ova nula, ovaj prost“ nema.

*Ograda:* to važi za analitičke („krute“) strukture. Ima funkcija kod kojih jedna tačka ne govori ništa o ostatku, a da li je svet tako krut, otvoreno je pitanje. Pravilo u nuli nema težinu; težinu dobija tek primena u nosaču (vidi „Apstrakcija kao nacrt bez paljenja“).

**Piksel holograma, saturacija i dva budžeta kutije** *(30. dec 2026; pitanja i formulacije Srećkove, brojevi i ograde Claude)*.

*Srećko:* Plankova dužina ne obesmišljava prostor-vreme, nego upućuje na stvaranje crne rupe, odnosno na **saturaciju**. Piksel je deo holograma, u smislu **jedinica holograma**, i kao takav je stvaran i postojan.

- **Jedinica holograma.** Holografska granica meri kapacitet u Plankovim površinama na obodu: najviše jedan bit na svakih 4·ln 2 · l_P² ≈ 7·10⁻⁷⁰ m² granice. l_P je sastavljena samo od konstanti (ħ, G, c), pa je ista svuda i uvek: piksel ne menja veličinu.
- **Crna rupa i „kraj prostor-vremena“ su isti događaj.** Merenje razdaljine manje od l_P traži toliko energije da nastaje crna rupa čiji je horizont veći od onoga što se meri. Rezolucija se ne gubi zato što je prostor besmislen, nego zato što je **kutija puna**. Crna rupa je sistem sa C = H (vidi „Osnovna Nula“ i [osnovna-nula](https://github.com/sreckojovancevic/osnovna-nula)).
- **Saturacija = C / H**, gde je H holografski plafon, a C stvarni kapacitet (uvek H ≥ C). Plankova dužina nije stepen saturacije, nego jedinica u kojoj se oba mere. Za 1 cm³: H ≈ 8·10⁶⁵ bita (6 cm² oboda), a gram vode nosi C ≈ 4·10²³ bita (termodinamička entropija), pa je saturacija ≈ **5·10⁻⁴³**. Obična materija je praktično prazna kutija.
- **Dva budžeta.** Broj mogućih stanja (C ≤ H) je prostor, ograničen površinom. Vreme nije broj mogućnosti u okviru, nego broj **prelaza** između stanja, ograničen energijom: najviše 2E/(πħ) u sekundi (Margolus–Levitin; vidi [vreme-tumacenje](https://github.com/sreckojovancevic/vreme-tumacenje), vreme kao kapacitet za promenu). Crna rupa dostiže oba maksimuma zajedno (Lojd: crna rupa kao krajnji računar).

| budžet | šta meri | čime je ograničen |
|---|---|---|
| prostor, C ≤ H | koliko stanja može da postoji | površinom oboda, u Plankovim jedinicama |
| vreme | koliko prelaza može da se dogodi | energijom |

*Ograde.* (1) **Jedinica nije pločica.** U pravom hologramu informacija o jednoj tački razmazana je po celoj ploči, a i u AdS/CFT granična teorija je neprekidna, sa konačnim brojem stanja, a ne mreža piksela. Doslovna mreža prostora sa korakom l_P je i testirana: fotoni gama-bleska GRB 090510 (satelit Fermi, 2009), vrlo različitih energija, stigli su posle oko 7 milijardi godina skoro istovremeno, što isključuje linearno „zrnjenje“ do iznad Plankove skale; Fermilabov Holometar (2015) nije našao holografski šum u očekivanom obliku. Stvaran je **broj**, kapacitet, a ne raspored pločica. (2) **Postojanost okvira svemira** (~10¹²² bita) važi ako je Λ konstanta; DESI (2024–25) nagoveštava, sa oko 3–4σ, da tamna energija možda slabi. Piksel bi ostao isti, ali bi se menjala veličina ploče. (3) Da li je prostor-vreme na Plankovoj skali zrnasto ili samo nemerljivo, otvoreno je pitanje kvantne gravitacije.

**Haos u kutiji** *(30. dec 2026; pitanje Srećkovo, kod i ograde Claude; [`haos_kutija.py`](haos_kutija.py))*. *Srećko:* teorema iz kutije nije definisala šta ako je sama kutija haos. Teorema to preživljava, i čak odgovara: `ponavljanje` kaže da u kutiji sa konačno mnogo stanja svaki niz posle najviše |S| koraka ponovi neko stanje; `kruzi` kaže da posle toga **determinističko** pravilo zauvek kruži. Deterministički haos (Lorenc; logistička mapa) traži beskonačnu preciznost, pa u konačnoj kutiji postaje veoma dug ciklus:

| kutija za logističku mapu x → 3,99·x·(1−x) | broj stanja | ponavljanje posle | dužina ciklusa |
|---|---|---|---|
| float16 | 65.536 | 7 koraka | 5 |
| float32 | ~4,3 milijarde | 1638 koraka | 1577 |

Isto je kod generatora „slučajnih“ brojeva (Mersenne Twister: period 2¹⁹⁹³⁷ − 1, ogroman, ali konačan). Ako je proces pravi slučaj, `ponavljanje` i dalje važi (stanja se ponavljaju), a `kruzi` ne (nema pravila koje ga vraća istim putem). Posledica: **pravi, beskonačno neponovljiv haos ne može postojati u konačnoj kutiji**; neponavljanje traži beskonačnu kutiju, što je `Arhitektura.lean` već rekla (beskonačno mnogo novog traži neograničen rast arhitekture). Šire o haosu kao neiznađenom pravilu, nosaču pravila i idempotentnosti: [vreme-tumacenje](https://github.com/sreckojovancevic/vreme-tumacenje), odeljak 10.

**Gustina omotača i „prostor“ zete.** Gustina nula koju daje sam omotač (π i faktorijel) je (1/2π)·ln(t/2π): 0,13 nula po jedinici kod prve nule, 0,81 na visini 1.000, 4,28 na 3·10¹². Opšte, za L-funkciju stepena d i konduktora q: (d/2π)·ln(q·t/2π), pa gustina čita **temelj** svake zgrade u naselju zeta funkcija. Po Vejlovom zakonu gustina spektra odaje dimenziju i zapreminu prostora u kom sistem živi („može li se čuti oblik bubnja“, Kac 1966); kod zete rast (T/2π)·ln(T/2π) ne odgovara nijednom običnom zatvorenom prostoru. Kandidat Berrija i Kitinga (1999) za Rimanov operator, H = xp, generator je **dilatacija**, ravnomernog širenja x → eᵗx. *Ograde:* operator nije konstruisan do kraja, pa je to pravac, a ne rezultat; t u zeti nema jedinicu, pa brzina širenja svemira iz zete ne sledi bez rečnika između t i kosmičkog vremena, koji ne postoji. Eksplicitna formula radi u oba smera (prosti ↔ nule), pa zeta nije motor koji pravi polje, nego bliže **detektoru**: transformacija koja strukturu prostih prevodi u spektar, a omotač je kućište instrumenta.

**Pregled koda** ([`lean/PREGLED.md`](lean/PREGLED.md)): teorema po teorema, sa isečcima i opisom svakog dokaza. Odeljke 1–6 napisao je DeepSeek iz stvarnog koda, a Claude ih je proverio; nastavak (7–10) i ispravku autorstva napisao je Claude.

**Opšti oblik, uz Mathlib** (`lean-mathlib/PrincipOpste.lean`). Iste teoreme važe za **bilo koji konačan skup stanja S**, a ne samo za brojeve 0…n−1: registre, konfiguracije, čestice, bilo šta, dok ih ima konačno mnogo.

| Teorema | Šta kaže, za bilo koji konačan S |
|---|---|
| `nema_beskonacno_novih` | nijedan beskonačan niz u S ne daje samo nova stanja |
| `ponavljanje`, `ponavljanje_ograniceno` | svaki proces ponovi stanje, najkasnije posle \|S\| koraka |
| `kruzi` | posle ponavljanja proces kruži |
| `zid_gubi_razliku`, `zid_cuva_samo_ako_nije_manja`, `zid_iff` | zid između bilo koje dve konačne arhitekture, kao ekvivalencija |

Ovaj deo je **prvo proveren na Srećkovom računaru** (Felix, WSL, Lean v4.38.0-rc2 sa Mathlib-om, 20. 12. 2026), jer Claude-ovo okruženje nema pristup Mathlib kešu. Kontrola: samo standardni aksiomi, bez `sorry`; namerno netačna tvrdnja je odbijena. Pokretanje: `cd lean-mathlib && lake exe cache get && lake build`.

**Promena arhitekture** (`Arhitektura.lean`) formalizuje prelaz u novu fazu, odnosno zid iz stripa [osnovna-nula](https://github.com/sreckojovancevic/osnovna-nula). Kroz manji svet ne prolaze sve razlike. A beskonačno mnogo novih razlika ne traži samo beskonačno pravilo, nego i **neograničen rast arhitekture**. *Ograda:* model ne tvrdi da univerzum raste neograničeno, nego samo šta bi morao da radi kad bi proizvodio beskonačno mnogo novog.

**Dinamička arhitektura** *(1. jan 2027; ideja Srećkova, Lean Claude; [`lean/DinamickaArhitektura.lean`](lean/DinamickaArhitektura.lean))*. *Srećko:* univerzum nije završen, beskonačnost je proces gradnje, a ne finalitet. Ako je ciljana arhitektura konačna kao kutija, sve razlike unutra mogu samo da kruže; ali kako nacrt stalno raste, invarijanta arhitekture je sama kutija, jer je inherentno unutar sebe: dinamička arhitektura. `Arhitektura.lean` je dokazala smer „beskonačno novo traži rast“; ova teorema dodaje obrnuti smer i invarijantu:

| teorema | kaže |
|---|---|
| `rast_omogucava_novo` | ako kapaciteti strogo rastu, **postoji** proces koji zauvek daje nova stanja, a u svakom trenutku t ostaje u kutiji faze t (rast je i dovoljan) |
| `unutar_faze_ponavlja` | proces zarobljen u jednoj fazi mora da ponovi stanje (svaka faza je i dalje kutija, pa posle `kruzi`) |
| `nijedna_faza_sve` | uvek postoji stanje koje nema faza k, a ima faza k + 1 |
| `bez_granice` | kapaciteti nemaju gornju granicu, a nijedan trenutak nije beskonačan |
| `dinamicka_arhitektura` | sve četiri zajedno |

**Invarijanta nije veličina, nego kutijastost:** u svakom trenutku konačno i samo sebi granica, a niz trenutaka bez kraja. To je Aristotelova **potencijalna beskonačnost** (gradnja, ne gotov objekat), za razliku od Kantorove aktuelne; Brauer i intuicionisti su na istoj strani kao Srećko. Tako se slažu „novi kraj“ i „nema finaliteta“: unutar svake kutije važe kraj i kruženje, preko kutija važi rast bez finaliteta. *Slika iz nula repoa* (razgovor istog jutra): Gramova polja iz faktorijela su tunel zatvoren sa strane, a bez kraja po dužini; oko 7 % nula „tuneluje“ u susedno polje, a broj u Gramovom bloku ostaje tačan (Roserovo pravilo; „tunel“ je metafora). Omotač (π^(−s/2)Γ(s/2)) postoji i bez zete, kao zeta realne prave (Tejt: ∫ e^(−πx²)|x|^s dx/x), a simetrija ξ(s) = ξ(1−s), i kritična prava na kojoj leže nule, postoji tek za proizvod omotača i prostih. *Ograde:* Lean dokazuje implikacije o modelu kutija; da li univerzum zaista raste (Λ, DESI) je fizičko pitanje. Aksiomi: `propext`, `Classical.choice`, `Quot.sound`.

**Samoodrživi rast** *(1. jan 2027; ideja Srećkova, Lean Claude; [`lean/SamoodrziviRast.lean`](lean/SamoodrziviRast.lean))*. *Srećko:* ako je invarijanta deo arhitekture, odnosno nacrta sistema, da se sam razvija, dobija se sistem koji sam sebi postavlja granice i širi se kad utvrdi da je samoodrživ (ne misli se na živo biće, nego na formalnu osobinu). U dinamičkoj arhitekturi rast je zadat spolja; ovde ga sistem bira: kapacitet posle faze k raste za 1 samo ako je faza k održiva (proizvoljan unutrašnji uslov).

| teorema | kaže |
|---|---|
| `odrziv_neograniceno` | ako se održivost uvek iznova javlja, kapacitet nema granicu |
| `neodrziv_stabilizuje`, `neodrziv_kutija` | ako održivost prestane u trenutku N, kapacitet zauvek ostaje kap(N), a proces zarobljen u toj kutiji mora da ponovi stanje |
| `samoodrzivi_rast` | kapacitet je neograničen **ako i samo ako** je održivost česta |

Isti nacrt daje ili rast bez kraja ili stabilnu kutiju; odluka je unutar sistema. Pojam je blizak **autopoezi** (Maturana i Varela: sistem sam proizvodi svoju granicu). *Ograda:* teorema ne kaže šta je održivost, nego samo šta sledi kad je ona deo pravila. Ušlo je u rad, verzija 1.2 (folder [`rad/`](rad/)).

**Morfan sistem** *(1. jan 2027; ideja Srećkova, Lean Claude; [`lean/MorfanSistem.lean`](lean/MorfanSistem.lean))*. Sistem je morfan ako u nacrtu ima **dozvolu** da menja sopstveno pravilo („ako ne možeš ovde, prilagodi te parametre i pokušaj ponovo“); dozvola sama je nacrt i ne menja se. Model: stanje s < n, pravilo r < m, a dozvola D(s, r) daje sledeće pravilo. Lestvica emergencije je u [vreme-tumacenje](https://github.com/sreckojovancevic/vreme-tumacenje), odeljak 12.

| teorema | kaže |
|---|---|
| `bez_dozvole` | bez dozvole pravilo ostaje ono sa kojim je sistem počeo (bez aksioma) |
| `morfan_ponavlja` | i sa dozvolom, u kutiji sa n stanja i m pravila par (stanje, pravilo) se ponovi u najviše m·n koraka |
| `morfan_kruzi`, `morfan_u_kutiji` | posle ponavljanja sistem kruži zauvek |

Promena pravila sama ne izlazi iz kutije: učenje bez rasta kapaciteta se vrti u krug, a novo donosi tek rast (samoodrživi rast) ili izlazak iz kutije. *Ograda:* ovo je model, ne teorija svesti.

Fajl `Princip.lean` je podeljen na dva dela: **Deo 1**, konačnost prostora stanja, važi za svako pravilo; **Deo 2**, ograničena primenljivost konkretnog pravila, na primeru naslednika. Ovu podelu je predložio spoljni AI pregled (ChatGPT) koji je doneo Srećko; on je i primetio da je prva verzija teoreme `naslednik_izlazi` bila samo aritmetička činjenica (x + n ≥ n), a ne proces. Zato je zamenjena teoremom koja prati stvarnu primenu pravila korak po korak.

Provera: `cd lean && lake build` gradi sve fajlove bez ijedne greške. Dokazi ne koriste `sorry`, nego samo tri standardna aksioma Lean-a (`propext`, `Classical.choice`, `Quot.sound`). Kontrola je urađena i u suprotnom smeru: namerno netačna tvrdnja je odbijena. **Nezavisno provereno 20. 12. 2026 na Srećkovom računaru** (WSL, Lean 4.37.1): `lean Princip.lean` je prošao bez ijedne greške, a zatim i `lake build` za oba fajla, uključujući ro teoremu (*Build completed successfully*).

**Šta Lean dokazuje, a šta ne.** Lean dokazuje implikaciju: *ako* sistem ima konačno mnogo stanja, *onda* ne može zauvek da proizvodi nove razlike, ali može da kruži. Da 1 cm³ ima konačno mnogo razlikovljivih stanja nije teorema, nego fizička premisa (holografska granica, odeljak 9). Tačna rečenica je zato: *ako važi holografska granica, svi prirodni brojevi ne mogu biti zapisani kao razlikovljiva stanja u 1 cm³.* Svaki njihov konačan deo može, a svi zajedno ne mogu. Arhitektonski deo Principa (statusi, namena, projektant) nije matematička teorema i ostaje konceptualni okvir.

**Srećkov dodatak (ilustracija).** *„Ultimativna beskonačnost bila bi sadržana od plutajućih osnovnih elemenata; beskonačnost uređenog sistema je ograničena i samim tim nije beskonačna.“* Za ostvarene sisteme ovo se slaže sa teoremom `nema_beskonacno_novih`: uređenost traži razlikovljiva stanja, a njih je u ograničenom prostoru konačno mnogo. Ograde: u matematici su prirodni brojevi i uređeni i beskonačni, pa tvrdnja važi za ostvarene sisteme, a ne za pravila. I neuređeno stanje u ograničenom prostoru ima konačno mnogo mikrostanja; beskonačno bi bilo samo u neograničenom prostoru.

## Status tvrdnji

Ovo je istraživački okvir, a ne nova fizička teorija. Odvojeni su: (a) matematičke činjenice o kodiranju; (b) poznate konstante i principi (Landauer, Bekenstein, holografska granica); (c) ilustrativne pretpostavke (sfere rₑ, četiri elektrona, „gužva“); (d) otvorena pitanja. Klasični radijus elektrona nije stvarna zapremina, a četiri elektrona nisu dokazani minimum za četiri bita.

**Šta rad dokazuje, a od čega polazi.** Ovaj rad ne dokazuje holografsku granicu. Polazi od nje kao prihvaćenog fizičkog okvira i izvodi posledice. Zato glavni zaključak treba čitati uslovno: **ako važi holografska granica, svaki konačan region ima konačan kapacitet razlikovljivih stanja.** Isti zaključak važi u svakom modelu koji prihvata tu granicu ili jaču. U modelima koji je odbacuju pitanje ostaje otvoreno, ali takav model mora da ponudi sopstvenu granicu, ili da prihvati beskonačan kapacitet i objasni kako izbegava probleme u koje je takav pristup istorijski vodio. Klasična fizika kontinuuma je dopuštala beskonačno mnogo stanja u konačnom prostoru, i to je vodilo u ultraljubičastu katastrofu i Gibsov paradoks, koje je rešila tek kvantna fizika, sa konačnim brojem razlikovljivih stanja. *(Formulacija: Perplexity, uz Srećkov izbor; dopuna o klasičnoj fizici: Claude.)*

**Logički oblik.** Neka je H holografska granica, a C tvrdnja da 1 cm³ ne može da sadrži beskonačno mnogo razlikovljivih stanja. Rad dokazuje **H ⇒ C**: C važi u svakom modelu u kome važi H ili jača granica. Odbacivanje H ne daje ¬C, nego samo znači da ovaj argument tu ne daje odgovor. To nije slabost, nego uobičajen oblik fizičkih rezultata. Da bi se C oborio, nije dovoljno pokazati da H ne važi, jer to ruši argument, a ne zaključak. Potreban je okvir u kome 1 cm³ zaista nosi beskonačno mnogo razlikovljivih stanja. *(Perplexity; preciznost o rušenju argumenta naspram zaključka: Claude.)*

**C ne zavisi samo od H.** Isti zaključak sledi i iz slabijih premisa:
- iz **Bekensteinove granice** B (konačna energija u konačnom prostoru, bez holografskog principa): B ⇒ C;
- iz **kvantne mehanike sa konačnom energijom**: sistem zatvoren u konačnom prostoru, sa energijom ispod neke granice, ima konačno mnogo razlikovljivih stanja (diskretan spektar), čak i bez gravitacije.

Ko želi beskonačan kapacitet u 1 cm³, mora dakle da odbaci sve tri premise, a ne samo H. *(Claude.)*

## Literatura

- R. Landauer, *Irreversibility and Heat Generation in the Computing Process*, IBM J. Res. Dev. 5 (1961) 183–191
- R. Landauer, *Information is physical*, Physics Today 44 (5) (1991) 23–29
- J. D. Bekenstein, *Universal upper bound on the entropy-to-energy ratio for bounded systems*, Phys. Rev. D 23 (1981) 287–298
- S. W. Hawking, *Particle creation by black holes*, Commun. Math. Phys. 43 (1975) 199–220; G. 't Hooft (1993) i L. Susskind (1995): holografski princip
- R. Bousso, *The holographic principle*, Rev. Mod. Phys. 74 (2002) 825–874
- CODATA 2022 (NIST): masa elektrona, klasični radijus elektrona, ħ, G, k_B
- M. M. Vopson, *The mass-energy-information equivalence principle*, AIP Advances 9 (2019) 095206. Predlog je spekulativan i nije potvrđen kao fizički zakon.
- Aristotel, *Fizika*, knjiga III: potencijalna i aktuelna beskonačnost

## Autori

**Srećko Jovančević**: polazni tekst, Princip ograničene primenljivosti pravila (Dodatak A), pitanje o beskonačnosti u 1 cm³, Landauer kao opravdanje fizičnosti informacije, paralela „gužva / crna rupa za beskonačnost“, naziv „Težina broja“.
**Claude** (Anthropic, Claude Opus 5.5): dopune Dodatka A (princip pregrada, prekoračenje, brojevi za K(S), napomena o arhitekturi), Lean formalizacija (`lean/Princip.lean`, `lean/Ro.lean`, `lean/Arhitektura.lean`, `lean/Rast.lean`, `lean/CentralniPrincip.lean`, `lean/Energija.lean`, `lean/EnergijaProces.lean`, `lean/Povratak.lean`, `lean/Kolac.lean`, `lean/KolacDo1000.lean`, `lean/LogikaKutije.lean`, `lean/Invarijanta.lean`, `lean/Goldbah.lean`, `lean/Robin.lean`, `lean/DinamickaArhitektura.lean`, `lean/SamoodrziviRast.lean`, `lean/MorfanSistem.lean`, `lean-mathlib/RimanKutija.lean`, `lean-mathlib/PrincipOpste.lean`), provera svih brojeva, odeljci 9 i 10, ograde u odeljku 11, skripte `provera.py`, `ramanudzan_kutija.py`, `tezina_nule.py`, `robin_kutija.py`, `robin_sertifikati.py` i `haos_kutija.py` i ova GitHub verzija teksta.
**ChatGPT** (OpenAI): spoljni pregled Lean formalizacije koji je doneo Srećko. Predložio je podelu na Deo 1 i Deo 2, postupak „formulacija → definicije → teoreme → dokaz“ i povezivanje u centralnu teoremu. Primetio je da su prva verzija `naslednik_izlazi` i slobodni model rasta (B2) bili preslabi.
**DeepSeek**: nacrt `PrincipEnergija.lean` koji je doneo Srećko. Ideja energije kao apstraktnog tipa i procesa koji staje bez energije uneta je u ispravljenom obliku u `EnergijaProces.lean`.
**Perplexity**: pregled celog teksta koji je doneo Srećko. Unete su njegove ograde: holografska granica uz gravitacioni okvir, Landauer kao standardan ali osporavan princip, razlika između Šenonove i Kolmogorovljeve informacije, 3,32 bita samo za ravnomernu raspodelu, kolaps kao granica doslednosti, gustina pakovanja.

## Pokretanje

```bash
python3 provera.py           # samo standardna biblioteka Pythona
python3 ramanudzan_kutija.py # Ramanudžan i Kazimir u kutiji
python3 tezina_nule.py       # težina jedne nule zete i zid kutije
python3 robin_kutija.py      # Robinov kriterijum: 26 prelazaka, 5040, šampioni (pip install numpy mpmath)
python3 robin_sertifikati.py # celobrojni sertifikati za lean/Robin.lean
python3 haos_kutija.py       # haos u kutiji: logistička mapa ulazi u ciklus (pip install numpy)
cd lean && lake build         # Lean 4 (v4.37.1), bez Mathlib-a
```

## Licenca

MIT (vidi `LICENSE`).
