# Research: hot-cup lid problems, prior art, materials (CL-1 run)

Run `20261205T072848Z-0e1409`, worker W1 (same-model subagent, see
`review/W1-report.md`). All web sources accessed **2026-12-05** via the
Devin CLI web search/fetch tools. Only abstracts, product pages, datasheets and
patent front pages were read; paywalled full texts were not accessed. Short
quotations/extractions only; every source is **linked, not copied**. Patent
references are prior-art pointers, **not a freedom-to-operate opinion**.

Evidence labels used below: **published** (value/claim printed in the cited
source), **reported** (news/consumer anecdote, low evidence weight),
**analytical/expectation** (engineering reasoning, unsourced, must be tested),
**unknown**. Nothing here is a measurement of the McCafé cup or lid.

---

## 1. Problems with existing hot-cup lids

| # | Problem | What sources say (extracted) | Source(s) | CL-1 relevance |
|---|---------|------------------------------|-----------|----------------|
| P1 | Spill while walking (slosh) | Coffee spill while walking is driven by cup size, liquid level and walking biomechanics exciting the liquid's sloshing mode (experimental + model). | Mayer & Krechetnikov, *Phys. Rev. E* 85, 046117 (2012) — [APS](https://journals.aps.org/pre/abstract/10.1103/PhysRevE.85.046117), [author PDF](https://www.math.ualberta.ca/~rkrechet/files/publications/pre2012.pdf) | Basis of contract `carry-slosh-x/y` cases; CL-1 closes spout in CARRY but vent stays open. |
| P2 | Leak through sip hole when tipped; vent hole unsealed | "Most of lids in the current market have exposed drinking holes and vent holes… the beverage… will be spilled out through the drinking hole when the… cup is tipped"; "none of the existing lid provides any seal to seal the vent hole". | US 8,851,325 B1 background — [Google Patents](https://patents.google.com/patent/US8851325) | CL-1 permanently open vent = known leak path in tilt/tip-over; stand-pipe only delays it. |
| P3 | Rim/seam leak and drip during drinking | Undergraduate study (NCUR 2017): when tilted, coffee "saturates the seam of the paper cup and travels up to the rim", collects, and "drips down the side of the cup" at the lid–rim interface. | Chukwu, *Design Optimization of Disposable Coffee Cups*, NCUR 2017 — [PDF](https://libjournals.unca.edu/ncur/wp-content/uploads/2021/07/2213-Chukwu-Angel-FINAL.pdf) | CL-1 seal lip at z=-6.5 must bridge the side-seam step; seam wicking above the lip is not stopped by the lip. |
| P4 | Lid pop-off / insecure fit; rim variation | International Paper patent adds rotate-to-lock protuberances to secure lid under the bead; WO2008104019 recess "can accommodate rims of slightly varying circumference, such as may occur due to manufacturing differences between disposable cups". | [US 6,056,144](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6056144); [WO2008104019](https://patentscope.wipo.int/search/en/WO2008104019) | Rim variation is a recognised design input; CL-1's cam-driven hooks target it, untested. |
| P5 | Lid falls off while drinking, leaks, softens (fibre lid, UK) | McDonald's moulded-fibre hot lids (England, from Jan 2025) reverted to plastic late Nov 2025; staff quoted: lids "weren't secure enough and they were falling off while people were drinking"; customers: "soggy", "leak", "taste different", "uncomfortable in the mouth". McDonald's UK: "temporarily returned to plastic lids… moulded fibre lids didn't meet expectations". | *The Sun* 5 Dec 2025 — [link](https://www.thesun.co.uk/money/37548902/mcdonalds-eco-coffee-lid-u-complaints/) (reported); [McDonald's UK](https://www.mcdonalds.com/gb/en-gb/our-plan-for-change/restaurants/closing-the-loop-on-waste.html) (published, company); *The Sun IE* 22 Jan 2025 — [link](https://www.thesun.ie/money/14576970/mcdonalds-customers-unhappy-new-change-menu/) (reported) | UK market, **not** AU evidence. Shows retention + wet-softening + mouthfeel as real failure modes. |
| P6 | Burns/scalds from hot drinks | Liebeck v. McDonald's: coffee held at 180–190 °F (82–88 °C); testimony that 190 °F can cause third-degree burns in <3 s, 180 °F in 12–15 s; spill occurred while removing lid with cup between knees. Brown & Diller (2008): drinks typically served 71–85 °C; preferred drinking temperature 60 ± 8.3 °C (n=300); computed optimum ≈57.8 °C. Australian paediatric series: 152 children over 3 years, 18 % of a burns-centre's paediatric patients, 70 % pulled the drink onto themselves. Spill-burn model: ~82 °C indicated for deep-partial-thickness burns in their 30 s clothing exposure. Lidded cups cool more slowly (Naik 2019). | [Cornell LII Wex](https://www.law.cornell.edu/wex/Liebeck_v_McDonalds_Restaurants_1994); [Quimbee brief](https://www.quimbee.com/cases/liebeck-v-mcdonald-s-restaurants); Brown & Diller, *Burns* 34(5):648 — [PubMed 18226454](https://pubmed.ncbi.nlm.nih.gov/18226454/); *J Burn Care Rehabil* 2004 — [doi:10.1097/01.bcr.0000124821.22553.24](https://doi.org/10.1097/01.bcr.0000124821.22553.24); [Int J Hyperthermia 2016](https://www.tandfonline.com/doi/full/10.1080/02656736.2016.1211752); Naik et al., *Burns* 2019 — [PubMed 31371231](https://pubmed.ncbi.nlm.nih.gov/31371231/) | Justifies 90 °C top screening temperature, retention priority, and no hot tests by mouth. Lid removal is itself a burn scenario (CL-1 unlock must be safe). |
| P7 | Hot jet / burnt tongue; aroma loss; nose clearance | Viora inventor: straw-like holes "concentrate a hot liquid into the mouth", "People tend to burn their tongues"; Viora uses a ~3× larger mouth opening and a drink well under the nose for aroma. Solo Traveler (1986) domed lid accommodates "not only the lips, but also the nose" and foam. | [CNBC 2014](https://www.cnbc.com/2014/04/25/coffee-lid-gets-a-redesign-to-let-the-aroma-in.html); [vioralid.com/aroma](https://www.vioralid.com/aroma); [Core77 2014](https://www.core77.com/posts/26994/in-the-details-building-a-better-plastic-coffee-cup-lid-26994); [MoMA 90093](https://www.moma.org/collection/works/90093) | CL-1 24×5 mm slot + raised rim + recessed deck borrows these principles. |
| P8 | Puddling/drips on deck; drain-back | Solo patent claims a lip recess with "a drain opening… to permit liquid to drain from said recessed portion into said drinking cup". Aroma-vent lid US 6,578,726: rim angled inward "to encourage any condensation or beverage spill to flow into the cup". Viora "angled ravine" catches splash and directs it back. Harpman/Specht (via New Yorker) call one slosh-drainage design "a mess waiting to happen". | [US 4,589,569](https://patents.google.com/patent/US4589569A/en); [US 6,578,726](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6578726); [Core77](https://www.core77.com/posts/26994/in-the-details-building-a-better-plastic-coffee-cup-lid-26994); [New Yorker 2018](https://www.newyorker.com/magazine/2018/03/19/two-design-geeks-crazed-for-coffee-cup-lids) | CL-1 3° deck slope draining through the spout. |
| P9 | Dribble after pouring/sipping ("teapot effect") | Trickling down the outside after pouring is controlled by surface wettability and edge curvature; suppressed on superhydrophobic surfaces. | Duez et al., *PRL* 104, 084503 (2010) — [APS](https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.104.084503), [arXiv 0910.3306](https://arxiv.org/abs/0910.3306) | Printed PETG wettability and layer texture at the spout lip are **unknown**; a sharp outer drip edge is the only geometric lever. |
| P10 | Glugging / unsteady flow | Bottle emptying alternates glugging vs jetting depending on air entry; a perforation (vent) changes the regime and emptying time. | [Fluids 8(8):225 (2023)](https://www.mdpi.com/2311-5521/8/8/225); Clanet & Searby, *JFM* — [Cambridge](https://www.cambridge.org/core/journals/journal-of-fluid-mechanics/article/abs/on-the-glugglug-of-ideal-bottles/5A464C2AAC3343B091CF2B27D76E0E4C) | CL-1 vent 1.2 mm vs 120 mm² spout: venting adequacy during 60° drink is a simulation/physical question. |
| P11 | Steam / pressure | KeepCup instructions: wait 30 s after pouring boiling water before fitting the lid; "To avoid steam build-up, keep the plug in open position for all hot drinks over 65 °C"; lid has a "breather hole". Contigo: let boiling liquid cool 3 min with lid off; press button "away from face to release pressure". | [KeepCup instructions PDF](https://m.media-amazon.com/images/I/91N3WjzU-wL.pdf); [Contigo West Loop instructions](https://newellbrands.scene7.com/is/content/NewellRubbermaid/West%20Loop%203.0_WEB%20UC%20(002)) | Supports CL-1 decision: permanent vent, slider not claimed leak-tight. |
| P12 | Squeezing the cup | Stojo: "DO NOT squeeze silicone cup when filled with hot liquid because hot liquid may escape and scald". US 8,550,269: on squeeze bottles "the vent hole should be avoided to prevent exit of the liquid via the vent hole during squeezing". | [Stojo manual](https://assets.pcna.com/Documents/Stojo%20Instruction%20Manual%201610-02.pdf); [US 8,550,269 B2](https://patents.google.com/patent/US8550269B2/en) | Paper cup gripped hard = squeeze; CL-1 open vent + stand-pipe becomes a jet path. Must test. |
| P13 | "Splash-proof" ≠ leak-proof | KeepCup: "Splashproof, not leakproof… isn't a fully sealed travel lid"; Stojo advises against carrying full in a bag (stopper can be snagged). | [KeepCup Brew FAQ](https://uk.keepcup.com/products/brew-s-8oz-deep); [Stojo Swiss FAQ](https://stojo-swiss.ch/fqa/?lang=en) | CL-1 CARRY claims must be phrased as reduced leakage, not leak-proof. |
| P14 | Foam / milk residue | Foam-lid patent: small drink hole and lip depression restrict foam reaching the hole; "With the conventional lid a lot of the foam is left in the cup." | [US 2012/0152968 A1](https://patents.google.com/patent/US20120152968A1/en) | CL-1 wide slot helps foam; slider rails/ridge are residue traps. |
| P15 | Condensation | Lid underside collects condensate; designs angle the rim inward so condensation drains to the cup (US 6,578,726). No quantitative study of condensate mass found. | [US 6,578,726](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6578726) | Condensate on CL-1 deck underside/slider gap: amount **unknown**. |
| P16 | Recycling / end-of-life (AU) | NSW EPA: lids "usually made from High Impact Polystyrene (HIPS)" (#6), recyclable only via separate collection; up to 98 % of AU cups LDPE-lined. Nillumbik council: lids (PS 6 or compostable) "not suitable for the kerbside recycling". Simply Cups: PS and PP lids recyclable via 7-Eleven drop-off; most kerbside will not accept them. WA bans disposable plastic cup lids (enforced 1 Mar 2024), exempting reusable "keep cup" lids and uncoated all-fibre lids. SA banned non-AS-compostable single-use plastic hot-cup lids from 1 Sep 2024. | [NSW EPA Bin Trim factsheet](https://www.epa.nsw.gov.au/sites/default/files/18p1275-bintrim-factsheet-coffee-cups.pdf); [Nillumbik](https://www.nillumbik.vic.gov.au/Residents/Waste-and-recycling/A-to-Z-of-waste-and-recycling/Coffee-cups-and-pods); [Simply Cups](https://www.simplycups.com.au/single-post/can-i-recycle-coffee-cup-lids); [WA DWER lids PDF](https://www.wa.gov.au/system/files/2024-03/stage-2-ban_plan-for-plastics_lids-for-takeaway-cups.pdf); [SA Replace the Waste](https://www.replacethewaste.sa.gov.au/guideline-beverage-containers) | A **reusable** printed lid is outside the WA ban as written ("designed for washing and reuse"); no AU kerbside pathway for a printed multi-part copolyester lid was found (analytical). |

### 1.1 Current McCafé Australia hot-cup lid — what is public

- McDonald's Australia states it introduced "hot drink lids made from wood fibre
  in Western Australia restaurants in February 2024 (in line with legislation)"
  and "hot and cold drink lids… made from wood fibre in South Australian
  restaurants in August 2024"; clear cold cups/lids moved to rPET by end-2025.
  ([packaging page](https://www.mcdonalds.com/au/en-au/about-us/our-impact/our-planet/packaging-and-waste.html) — direct fetch returned HTTP 403, content read via search snippet;
  [promo page](https://promo.mcdonalds.com.au/our-impact/our-planet/reducing-plastic-addressing-litter)).
- **No public statement found** on the hot-lid material in other states (NSW,
  VIC, QLD, etc.), nor any lid dimensions, mass, sip/vent geometry or supplier.
  The AU baseline lid is therefore **unknown** and may differ by state. The
  sample's state must be recorded (benchmark/MEASUREMENTS.md).
- The UK fibre-lid reversal (P5) is a different market and must not be used as
  AU baseline data.

---

## 2. Prior art and principles

| Prior art | Principle | Source |
|-----------|-----------|--------|
| Reifsnyder snap-on cover (1950, Lily-Tulip) | Cover gripping the cup's rolled bead | [US 2,493,086](https://patents.google.com/patent/US2493086A/en) |
| Solo "Traveler" (Clements, 1984–86) | Raised dome for nose; lip recess with separate drain hole back to cup | [US 4,589,569](https://patents.google.com/patent/US4589569A/en); [US 4,615,459](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4615459); [MoMA](https://www.moma.org/collection/works/90093) |
| Lid taxonomy "peel, pucker, pinch, puncture" | History of drink-through lids; "no model that is 'the winner'" | [Cabinet #19](https://cabinetmagazine.org/issues/19/harpman_specht.php); [Atlas Obscura](https://www.atlasobscura.com/articles/coffee-lids-design-history); [Phil Patton](https://www.philpatton.com/coffee-cup-lids/) |
| Viora lid (Vaporpath, 2014) | Large opening partly on the vertical back wall, drink well under the nose, angled ravine for splash return | [CNBC](https://www.cnbc.com/2014/04/25/coffee-lid-gets-a-redesign-to-let-the-aroma-in.html); [US 2017/0303713](https://www.patents-review.com/a/20170303713-beverage-container-lid-natural-drinking-experience.html) |
| Starbucks strawless lid (cold drinks, 2018–2020) | Raised sippy spout modelled on its hot lid; PP; ~9 % less plastic than flat lid + straw | [Starbucks 2020](https://stories.starbucks.com/press/2020/starbucks-strawless-lids-now-available-across-the-u-s-and-canada/); [Fast Company 2018](https://www.fastcompany.com/90187927/exclusive-starbucks-to-ditch-plastic-straws-by-2020) |
| KeepCup splashproof press-fit lid | PP-alloy lid + LDPE plug, breather hole, plug open >65 °C | [KeepCup](https://uk.keepcup.com/products/brew-s-8oz-deep); [instructions](https://m.media-amazon.com/images/I/91N3WjzU-wL.pdf) |
| Stojo | Screw lid on collar, silicone stopper; threads must be dry for seal | [Stojo manual](https://assets.pcna.com/Documents/Stojo%20Instruction%20Manual%201610-02.pdf) |
| Contigo AUTOSEAL | Spring-closed spout, press-to-sip, lock button; advises pressure release away from face | [Contigo tech](https://www.gocontigo.com/no-messes-lid-technologies.html); [instructions](https://newellbrands.scene7.com/is/content/NewellRubbermaid/West%20Loop%203.0_WEB%20UC%20(002)) |
| Slider shutters | Slide over drink aperture; vent opened/closed by slide; detents in open/closed | [US 6,752,287 B1](https://patents.google.com/patent/US6752287B1/en); [US 9,238,529 B1](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/9238529); [US 11,021,304 B2](https://patents.google.com/patent/US11021304B2/en); [US 12,179,966 B2](https://patents.google.com/patent/US12179966B2/en); [EP 3196143](https://data.epo.org/publication-server/rest/v1.0/publication-dates/20170726/patents/EP3196143NWA1/document.html) |
| Slotted skirt with flexible fingers on paper-cup bead | Slots divide the skirt into resiliently flexible portions that deflect outward on fitting and snap under the rolled rim | [US 10,856,681 B2](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/10856681); [US 2021/0106158](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/20210106158) |
| Rotate-to-lock on bead | Oblong protuberances rotated under the bead (requires recesses in the cup bead in one embodiment) | [US 6,056,144](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6056144) |
| Lock ring / cam ring on containers | Rotating lock ring engages lid/base; camming can pull lid down and compress a seal | [US 2012/0223077 A1](https://patents.google.com/patent/US20120223077A1/en); [DE69030378T2](https://patents.google.com/patent/DE69030378T2/en) |
| Vent closure / plugs | Vent pin closing vent with outer lid; plugs for disposable lid drink hole | [US 8,689,989 B2](https://patents.google.com/patent/US8689989B2/en); [US 8,851,325 B1](https://patents.google.com/patent/US8851325) |

**What CL-1 borrows:** bead-gripping skirt (Reifsnyder); slotted flexible skirt
fingers (US 10,856,681); rotate-to-lock under the bead (US 6,056,144) and
lock-ring camming (US 2012/0223077); slider shutter over a drink slot
(US 6,752,287 et al.); lip recess + drain-back and nose clearance (Solo,
Viora); breather vent kept open for hot drinks (KeepCup practice).

**What appears new in CL-1 (not verified by a formal search):** fingers that
rest flared **outward** (near-zero insertion force, so the paper cup is not
crushed during fitting) and are driven **inward under the unmodified bead by an
external cam ring**, i.e. a collet-style clamp on a disposable paper-cup rim
without modifying the cup; combined with an always-open vent on a stand-pipe
below the deck. No patent for a vent stand-pipe on a cup lid was identified in
the time available — novelty is **not claimed**, only "not found".
A formal patent/FTO search was not performed.

---

## 3. Materials for the A1 mini at hot-use temperatures

Printer constraints (published, Bambu): A1 mini "Supported Filament: PLA, PETG,
TPU, PVA: Ideal; ABS, ASA, PC, PA, PET, Carbon/Glass Fiber Reinforced Polymer:
Not Recommended"; bed max 80 °C; hot end max 300 °C
([tech specs](https://bambulab.com/en/a1-mini/tech-specs)). FAQ: "We don't
recommend enclosing the A1 mini"; ABS/ASA/PC/PA/PET need higher bed and chamber
temperatures, risk warping and Z weakness ([A1 mini FAQ](https://wiki.bambulab.com/en/a1-mini/manual/faq),
direct fetch empty; content via search snippet and
[filament guide table](https://wiki.bambulab.com/en/general/filament-guide-material-table),
which also notes "For PETG… an enclosed printer is recommended to prevent low
ambient temperatures from reducing the model's interlayer strength").
PCTG and PP are **not listed** in the A1 mini table (neither Ideal nor Not
Recommended).

All values below are **published typical values on standard test specimens at
room temperature** unless stated; none are measured in this run. Modulus at
60–90 °C is **not published** in any datasheet found.

| Material (product, source) | Tg °C | Vicat °C | HDT 0.45 / 1.8 MPa °C | Modulus MPa (orientation) | Strength MPa | A1 mini status | Food-contact statement |
|---|---|---|---|---|---|---|---|
| PLA — Bambu PLA Basic TDS V3.0 ([PDF](https://wiki.bambulab.com/filament-acc/abs-asa-pc/bambu_pla_basic_technical_data_sheet.pdf)) | 60 | 57 | 57 / 54 | 2580 ± 220 (XY), 2060 ± 170 (Z) | 35 ± 4 tensile (XY) | Ideal | Bambu lists PLA Basic among filaments tested to EU 10/2011 "in defined scenarios" ([page](https://bambulab.com/en-eu/filament/collections/food-contact-testing); test conditions not retrieved) |
| PETG — Bambu PETG HF TDS V1.0 ([PDF as linked by FilamentDB, not fetched](https://store.bblcdn.com/3a230e260a3a47c2b0db0156e07eef91.pdf); thermal values confirmed in [mirror PDF](https://www.rapidprototyping.nl/wp-content/uploads/2026/01/Bambu_PETG_HF_Technical_Data_Sheet.pdf); mechanical via [FilamentDB transcription](https://filamentdb.app/filament/bambu-lab/petg-hf-high-flow), secondary) | 66 | 70 | 69 / 62 | 1810 (XY), 1540 (Z) | 34 (XY), 23 (Z) tensile | Ideal | Bambu PETG wiki: "PETG filaments are NOT food-contact grade. Do not use printed parts to hold or come into contact with food." ([wiki](https://wiki.bambulab.com/en/filament/petg)); yet Bambu's EU 10/2011 page lists "Bambu PETG Translucent" as tested — **conflicting manufacturer statements**, unresolved |
| PETG — Prusament PETG TDS v1.1 ([PDF](https://prusament.com/wp-content/uploads/2022/10/PETG_Prusament_TDS_2021_10_EN.pdf)) | n/p | n/p | 68 / 68 | 1500 ± 100 (horizontal) | 47 ± 2 yield; interlayer 18 ± 4 (in-house) | (PETG = Ideal) | not stated in TDS |
| PCTG — COEX PCTG Prime TDS Rev 3.0, base-resin values ([PDF](https://coex3d.com/cdn/shop/files/COEX_TDS_CX15-PCTG_PRIME_10-27-2026_REV_3.0.pdf?v=1050460554641361818)) | 80–85 | 79 | 71 / 61 | 2175 tensile, 1822 flex (resin) | 50 yield | not listed | not stated in retrieved excerpt |
| PCTG — Spectrum PCTG TDS ([PDF](https://spectrumfilaments.com/wp-content/uploads/2022/05/en_tds_spectrum_pctg.pdf)); 3D-Fuel Pro PCTG ([page](https://www.3dfuel.com/pages/pctg)) | — / 84 | 88 (Spectrum, method labelled "DSC") / — | 76 / 64 (Spectrum); 74 / 64 (3D-Fuel) | 1600 flex | 44 yield | not listed; 3D-Fuel bed 80 °C, "Enclosure: Not required" | 3D-Fuel: "Resin approved; printed parts need a food-safe coating"; Fiberlogy: food-contact claim only for "PCTG Pure TR" ([page](https://fiberlogy.com/en/filaments/pctg-en/pctg-pctg-en/)) |
| PP — Ultimaker PP TDS v3.00 ([PDF](https://um-support-files.ultimaker.com/materials/2.85mm/tds/PP/Ultimaker-PP-TDS-v3.00.pdf)); BASF Ultrafuse PP v4.0 ([PDF](https://forward-am.com/wp-content/uploads/2021/07/Ultrafuse_PP_TDS_EN_v4.0.pdf)); Braskem FL100PP ([PDF](https://www.braskem.com/portal/usa/arquivos/3DPrinting/Product%20Data%20Sheet%20-%20FL100PP.pdf)) | n/p | 140 (Braskem) | 54 / 41 (BASF); 90 @0.455 (Braskem, ASTM D648) | 253 ± 16 XY (Ultimaker); 1470 Young's (Braskem) | 10.2 yield (Ultimaker); 16 yield (Braskem) | not listed; BASF: "PP tape or PP adhesive" bed; Braskem: PP bed-adhesion solution (alt. adhesive spray) — PEI not listed by either | Ultimaker: "Non-suitable for food contact applications"; not for >99 °C |
| ASA — Bambu ASA TDS V3.0 ([PDF](https://wiki.bambulab.com/en/filament-acc/abs-asa-pc/6eaf4c432d1d4014a1975e55a55ed00b.pdf)) | N/A | 106 | 100 / 92 | 2450 ± 270 (XY), 2120 ± 260 (Z) | 37 ± 3 (XY), 31 ± 4 (Z) | **Not Recommended** | none found |
| ABS | not retrieved | | | | | **Not Recommended** | |
| TPU — Bambu TPU 95A HF TDS V3.0 ([PDF](https://apple-tree.co.jp/wp/wp-content/themes/appletree/uploads/bambulab/datasheet/Bambu_TPU_95A_HF_TDS_EN.pdf)); modulus via [FilamentCat transcription](https://filamentcat.com/en/filament/bambu-lab/bambu-lab-tpu-95a-hf-175) (secondary) | n/p | N/A | N/A | 9.8 (XY), 7.4 (Z) | 27.3 ± 0.8 tensile; elongation > 650 % | Ideal | none found |
| Nylon — Polymaker PolyMide CoPA TDS V5.5 ([PDF](https://polymaker.com/wp-content/uploads/lana-downloads/TDS_Polymaker_PolyMide-CoPA_V5.5_2026-01-06_EN.pdf)) | 66 | 180 | 111 / 70 | not retrieved | not retrieved | **Not Recommended** (PA); TDS: "Closure chamber Needed", dry 100 °C/8 h | none found |
| Silicone VMQ O-ring (non-printed, conditional BOM) — e.g. 85 × 3 mm VMQ 70 Sh A ([o-ring-stocks.eu ORS8849](https://www.o-ring-stocks.eu/o-ring-85x3-vmq-mvq-silicone-fda-ec19352004-70-shore-a-red-ors8849); [oringy.sk](https://oringy.sk/en/product/o-ring-85x3-vmq-70)); ERIKS ISO 3601-237 85.32 × 3.53 ([ERIKS](https://eriks.com/nl/en/mp/eriks/o-ring-silicone-70-compound-714177-cross-section-3-2-to-11-mm-pr1579278103651199)) | — | — | vendor range −50…225 °C / −60…200 °C | 70 Shore A | 8 (VMQ family, vendor) | n/a (bought) | vendor-declared FDA 21 CFR 177.2600 and EC 1935/2004 |

n/p = not published in the retrieved document.

**Key observation (analytical):** every A1-mini "Ideal" rigid material (PLA,
PETG) has HDT (0.45 MPa) **below** the 75 °C and 90 °C screening liquid
temperatures; PCTG (71–76 °C) is marginally higher. Materials with HDT ≥ 90 °C
(ASA, CoPA at 0.45 MPa; some PP grades) are rated Not Recommended or are
unlisted/bed-incompatible on the A1 mini. The lid underside, seal lip and vent
stand-pipe are wetted by liquid/steam and will approach liquid temperature
(expectation; the true lid temperature is **unknown** until thermocouple tests
or the parent's thermal simulation). HDT is a specimen threshold, not a service
limit ([3D Printing Ranked explanation](https://3dprintingranked.com/choose-filament-by-requirement/)).

**Creep:** published creep work on printed PETG is at room temperature
(e.g. [PMC12349189](https://pmc.ncbi.nlm.nih.gov/articles/PMC12349189/)), shows
nonlinear, anisotropic viscoelasticity; one study notes creep is strongly
temperature-dependent and recoverable below Tg
([OSTI 1992744](https://www.osti.gov/pages/biblio/1992744)). **No creep data at
60–90 °C for printed PETG/PCTG found** → unknown. Anecdotal maker reports of
preloaded PETG dishwasher clips warping in weeks ([blog](https://cani3dprintit.com/blog/dishwasher-safe-3d-printing),
low evidence) are consistent with the concern that the CL-1 **preloaded** seal
lip and cam-loaded fingers will relax when hot.

**Hydrolysis / detergent:** polyesters (PET, copolyester, PLA) hydrolyse in hot
water/steam over time; short-term use is rarely a problem
([Plasticprop](https://www.plasticprop.com/articles/hydrolysis/), general
engineering article). Eastman reports Tritan copolyester survived 500
dishwasher cycles ([Eastman PDF](https://www.eastman.com/content/dam/eastman/corporate/en/literature/s/spmbs1165.pdf)),
but that is a moulded specialty copolyester, **not** printed PETG/PCTG.
Quantitative data for printed PETG/PCTG in coffee at 90 °C: **unknown**.

**Hygiene of printed surfaces:** a Hungarian study of printed cups exposed to
UHT milk found "by default, 3D printed object is not food safe after longer
usage… even though the food safe filaments were used"; epoxy coating gave the
best result ([Analecta 2023](https://doi.org/10.14232/analecta.2023.4.1-9)).
Follow-up: dishwasher cleaning reduced bacteria more than hand washing but
"significant impact of the dishwasher on the mechanical properties and the HDT"
of Polymaker PETG ([Acta Alimentaria 2025, doi:10.1556/446.2025.00174](https://doi.org/10.1556/446.2025.00174)).
A hospital study found 70 % ethanol reduced CFU on PLA; layer height had no
significant effect in that study ([PMC10996589](https://pmc.ncbi.nlm.nih.gov/articles/PMC10996589/)).
Regulatory: food-contact law regulates the finished article in its conditions
of use (EU 10/2011 migration under "most extreme conditions of time and
temperature foreseeable" — [EUR-Lex](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=celex%3A32011R0010)).
A resin/filament statement is **not** evidence that a printed CL-1 is
food-contact suitable.

### 3.1 Recommendations

(a) **Fit prototype (cool water, 22 °C only): Bambu PLA Basic** for geometry,
fit-on-bead, cam travel and slider-rail clearance checks — it is the
contract's calibration profile and Ideal on the A1 mini. Caveat: PLA modulus
(2580 MPa XY) is ~1.4× PETG HF (1810 MPa) — forces/torques measured with PLA
are **not** representative of the functional part; repeat force tests in the
functional material.

(b) **Hot-functional candidate: PCTG as first choice, PETG HF as fallback.**
PCTG has the highest published HDT/Tg among materials that need no enclosure
(Tg 80–85 °C, HDT 71–76 °C @0.45 MPa) and is reported printable at bed 80 °C,
but it is **not in Bambu's A1 mini table** and has no Bambu-official profile
verified in this run → print trial required. PETG HF is Ideal with official
profiles but HDT 69/62 °C. **Neither is shown suitable for 90 °C liquid
contact**; hot use remains conditional on tests (c). ASA/ABS/nylon rejected
for the A1 mini per Bambu guidance; PP rejected (bed adhesion needs PP tape,
wide property spread, Ultimaker "non-suitable for food contact"). TPU only as
an optional printed gasket — its HDT/Vicat are N/A in the TDS and its
hot-water behaviour is unknown.

(c) **Must be tested before any hot-use claim:** (1) lid underside / lip /
finger temperatures during the 90 °C, 30 min hold (thermocouple);
(2) seal-lip and finger deformation/relaxation after hot hold (caliper,
retention pull-off before/after); (3) cam detent retention after heat;
(4) dimensional change after 10/50 dishwasher or hand-wash cycles;
(5) residue retention at slider rails/layer lines (visual, swab if available);
(6) taste/odour — and **no mouth contact with hot liquid** until food-contact
suitability of the finished article is established.

**Conditional BOM: silicone O-ring.** A VMQ O-ring (vendor-declared FDA
21 CFR 177.2600 / EC 1935/2004, 70 Shore A) seated in a groove on the plug
could replace the printed 0.8 mm seal lip for the plug-to-cup-wall seal and
would not creep like PETG at 90 °C (vendor range to ≥200 °C). Sizes: 85 × 3 mm
(OD 91) and 85.32 × 3.53 (ISO 3601-237) are listed in stock by EU vendors;
the correct size can only be chosen **after** the cup's inner diameter and
taper at the seal plane are measured (the parametric fixture's 84.4 mm ID is
assumed). Drawbacks: extra part to lose/clean, groove crevice, wet-paper
abrasion, cost; listed as **conditional** until a measured size is selected
and obtainability in Australia confirmed (not checked).

---

## 4. Conflicts between requirements

> Parent note: written by W1 against the v0 brief (raised rim, recessed deck,
> slider). The conflicts still apply to v2.0 with "slider" read as the rotary
> shutter and the deck now flat; see decisions.md for how each was handled.


| Conflict | Why | CL-1 resolution / accepted trade-off |
|---|---|---|
| Carry seal vs steam/pressure vent | Sealing all paths traps steam (KeepCup: plug open >65 °C); open vent leaks on tilt/tip/squeeze | Vent permanently open (1.2 mm on 6 mm stand-pipe); accept vent leakage at 45°/90°/squeeze; quantify it (R-LEAK-04/05, R-PRES-03). |
| Wide spout (flow, aroma, foam) vs splash/slosh and hot jet | Larger opening → more slosh egress when open, larger hot sip | Slider closes spout in CARRY; open-state slosh is user-controlled; raised rim + recessed deck. Jet risk at 60° unquantified. |
| Zero insertion force (no cup crushing) vs retention | Passive snap needs interference that crushes paper; zero-force needs an actuator | Outward-flared fingers + cam ring: two-handed twist each fill (accepted). Risk: user forgets to lock (incomplete assembly). |
| Interference seal lip vs wet/hot paper compliance and creep | Lip preload relaxes in hot PETG; paper softens when wet | Accept; must test lip contact after 30 min hot; O-ring conditional fallback. |
| Reusable vs cleanable | Reuse needs washing; slider rails, cam lobes, finger slots and layer lines trap milk | Parts separable (body / ring / slider); crevices remain; cleanability not demonstrated. |
| Reusable lid vs disposable cup | Lid outlives cup; fit depends on each new cup's rim variation | Cam clamp designed for an OD range (assumed 89–91 mm); must be verified on measured samples. |
| Printed hygiene vs layer orientation for strength | Fingers need layers oriented for bending; outer surfaces carry layer lines | Accept; smooth top surface on deck; no food-contact claim. |
| Material heat resistance vs A1 mini printability | Higher-HDT plastics need enclosure | Choose PCTG/PETG; accept HDT below 90 °C liquid; hot use conditional. |
| End-of-life vs durability | Multi-part printed copolyester has no AU kerbside route | Reusable (long life) argued; end-of-life = landfill or specialist recycling (analytical). |
| One-handed drinking vs two-handed locking | Cam lock needs two hands | Lock once per fill; slider one-handed thumb. |

---

## 5. Gaps and unknowns (do not fill without evidence)

- McCafé AU hot-lid material outside WA/SA; all cup and lid dimensions.
- Lid-surface temperature during hot hold; modulus/creep of PETG/PCTG at 60–90 °C.
- Wettability / contact angle of printed PETG/PCTG (relevant to dribble, P9).
- Friction coefficient printed copolyester vs PE-coated paper (wet/dry).
- Migration behaviour of printed parts at 90 °C (no test reports retrieved).
- Food-contact test conditions behind Bambu's EU 10/2011 listing.
- O-ring availability/price in Australia.
