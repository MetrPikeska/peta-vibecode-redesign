// Zdroj faktů pro všechny varianty životopisu.
//
// Každý fakt je zde právě jednou. Řetězce, které se liší jazykem, jsou dvojice
// `(cz: "…", en: "…")` – díky tomu se česká a anglická verze nemohou rozejít,
// protože obě čtou stejnou položku.
//
// Kanonickým zdrojem dat je `src/data/content.ts` (česká verze webu).
// `src/data/content.en.ts` je vůči ní zastaralý a jako zdroj se nepoužívá.
//
// Tagy u odrážek řídí, která varianta je zobrazí:
//   core  – ukaž vždy, v každé variantě
//   geoai – computer vision, detekce, hloubka, fotogrammetrie
//   3d    – LiDAR, mračna bodů, 3D rekonstrukce a modelování
//   gis   – prostorové analýzy, databáze, DPZ, kartografie
//   web   – webový vývoj, aplikace, provoz
//   ai    – AI-asistovaný vývoj, agentní workflow, vlastní nástroje
//   biz   – vedení, provoz, obchodní stránka
//   acad  – jen pro akademickou variantu

// ─────────────────────────────────────────────────────────────────────────────
// Kontakt
// ─────────────────────────────────────────────────────────────────────────────

#let contact = (
  name: "Petr Mikeska",
  email: "piter.mikeska@gmail.com",
  phone: "+420 773 426 330",
  web: (label: "petrmikeska.cz", url: "https://petrmikeska.cz"),
  linkedin: (label: "linkedin.com/in/mikeskapetr", url: "https://www.linkedin.com/in/mikeskapetr"),
  github: (label: "github.com/MetrPikeska", url: "https://github.com/MetrPikeska"),
  ico: "23195126",
  location: (cz: "Čeladná · Olomouc", en: "Čeladná / Olomouc, Czechia"),
)

// ─────────────────────────────────────────────────────────────────────────────
// Titulek pod jménem – liší se variantou
// ─────────────────────────────────────────────────────────────────────────────

#let headlines = (
  general: (
    cz: "Geospatial engineer & computer vision · Prostorová analýza · Web GIS",
    en: "Geospatial engineer & computer vision · Spatial analysis · Web GIS",
  ),
  geoai: (
    cz: "Computer vision & GeoAI · Detekce objektů a jejich lokalizace v prostoru",
    en: "Computer vision & GeoAI · Object detection and spatial localisation",
  ),
  ai: (
    cz: "Applied AI & computer vision · Detekce, lokalizace, agentní vývoj",
    en: "Applied AI & computer vision · Detection, localisation, agentic development",
  ),
  gis: (
    cz: "GIS analytik · Prostorové databáze · Web GIS a kartografie",
    en: "GIS analyst · Spatial databases · Web GIS and cartography",
  ),
  academic: (
    cz: "Geoinformatika a kartografie · Computer vision · Univerzita Palackého v Olomouci",
    en: "Geoinformatics and cartography · Computer vision · Palacký University Olomouc",
  ),
)

// ─────────────────────────────────────────────────────────────────────────────
// Profil – jediné místo, kde se varianty liší tónem, ne jen výběrem
//
// Tři věty, do padesáti slov. Delší profil nikdo nečte a v CV není na vyprávění
// místo: co se dá doložit odrážkou, do profilu nepatří.
// ─────────────────────────────────────────────────────────────────────────────

#let profiles = (
  general: (
    cz: [Z detekcí na snímcích z ulice dělám objekty na mapě. V CEDA Maps stavím
      geoprostorovou vrstvu pipeline pro mobilní mapování: triangulaci pozorování
      z více průjezdů a ověření proti lidaru. Vedle toho vedu VečerkaPlus, noční
      rozvoz, kterému jsem napsal celou platformu.],
    en: [I turn detections in street-level imagery into objects on a map. At CEDA Maps
      I build the geospatial layer of a mobile mapping pipeline: triangulating
      observations from repeated passes and checking them against lidar. Alongside
      that I run VečerkaPlus, a late-night delivery service whose platform I wrote.],
  ),
  geoai: (
    cz: [Computer vision se zázemím v geoinformatice. Trénuji detekční modely na obraz
      z mobilního mapování a na ortofota, pak řeším to, co následuje: triangulaci
      z více průjezdů, monokulární hloubku a ověření proti lidarovému mračnu.],
    en: [Computer vision with a geoinformatics background. I train detection models on
      mobile mapping imagery and orthophotos, then solve what comes next: triangulation
      from repeated passes, monocular depth and validation against the lidar point
      cloud.],
  ),
  ai: (
    cz: [Aplikovaná computer vision se zázemím v geoinformatice. V CEDA Maps dělám
      detekci značek a poruch vozovky z mobilního mapování a prostorové zpracování
      výstupů: vlastní anotační nástroj, dataset 7 481 cropů, triangulace. Agentní
      vývojové nástroje používám denně a doménová pravidla práce s prostorovými daty
      jsem do nich zapsal vlastním rozšířením.],
    en: [Applied computer vision with a geoinformatics background. At CEDA Maps I work
      on detecting road signs and pavement defects from mobile mapping and on the
      spatial processing that follows: my own annotation tool, a 7,481-crop dataset,
      triangulation. I use agentic development tooling daily and wrote the domain rules
      of spatial data work into it as my own extension.],
  ),
  gis: (
    cz: [GIS analytik: prostorové databáze, webová kartografie, dálkový průzkum Země.
      Stavím PostGIS databáze s REST API, mapové aplikace nad Leafletem a Python
      pipeline na dávkové zpracování geodat. Od multispektrálních satelitních snímků
      po síťovou analýzu dostupnosti ve třech krajských městech.],
    en: [GIS analyst: spatial databases, web cartography, remote sensing. I build
      PostGIS databases with REST APIs, Leaflet map applications and Python pipelines
      for batch geodata processing. From multispectral satellite imagery to network
      accessibility analysis across three regional capitals.],
  ),
  academic: (
    cz: [Student navazujícího magisterského studia geoinformatiky a kartografie na
      Přírodovědecké fakultě UP v Olomouci. Zajímá mě detekce objektů z obrazu
      a lidaru s navazujícím prostorovým zpracováním, evaluace map generovaných
      jazykovými modely a dostupnost městské zeleně. Souběžně pracuji v R&D týmu
      CEDA Maps.],
    en: [MSc student of Geoinformatics and Cartography at the Faculty of Science,
      Palacký University Olomouc. My interests are object detection from imagery and
      lidar with downstream spatial processing, evaluation of maps generated by language
      models, and urban green space accessibility. In parallel I work in the CEDA Maps
      R&D team.],
  ),
)

// ─────────────────────────────────────────────────────────────────────────────
// Vzdělání
// ─────────────────────────────────────────────────────────────────────────────

#let education = (
  (
    tags: ("core",),
    org: "Univerzita Palackého v Olomouci",
    org-en: "Palacký University Olomouc",
    period: "2025 – 2028",
    place: (cz: "Přírodovědecká fakulta, Katedra geoinformatiky", en: "Faculty of Science, Dept. of Geoinformatics"),
    degree: (
      cz: "Mgr. – Geoinformatika a kartografie (probíhá)",
      en: "MSc – Geoinformatics and Cartography (in progress)",
    ),
    bullets: (
      (tags: ("core",),
       cz: [Zaměření: webová kartografie, dálkový průzkum Země, zpracování obrazu],
       en: [Focus: web cartography, remote sensing, image processing]),
      (tags: ("core", "acad"),
       cz: [Diplomová práce (probíhá): _Porovnání kvality map generovaných LLM
            s tradičním GIS workflow_],
       en: [Master's thesis (in progress): _Evaluating LLM-generated maps against
            a traditional GIS workflow_]),
      (tags: ("core",),
       cz: [Erasmus+ – Aristotelova univerzita v Soluni, Rural and Surveying
            Engineering / geoinformatika, září 2026 – únor 2027],
       en: [Erasmus+ – Aristotle University of Thessaloniki, Rural and Surveying
            Engineering / geoinformatics, September 2026 – February 2027]),
      (tags: ("3d", "acad"),
       cz: [Drony, laserové skenování, 3D tisk],
       en: [Drones, laser scanning, 3D printing]),
    ),
  ),
  (
    tags: ("core",),
    org: "Univerzita Palackého v Olomouci",
    org-en: "Palacký University Olomouc",
    period: "2022 – 2025",
    place: (cz: "Přírodovědecká fakulta, Katedra geoinformatiky", en: "Faculty of Science, Dept. of Geoinformatics"),
    degree: (
      cz: "Bc. – Geoinformatika a kartografie",
      en: "BSc – Geoinformatics and Cartography",
    ),
    bullets: (
      (tags: ("core",),
       cz: [Bakalářská práce: _Uživatelský GIS toolbox pro hodnocení dostupnosti parků
            a zelených ploch pro obyvatele měst_ – hodnocení B],
       en: [Bachelor's thesis: _A user GIS toolbox for assessing the accessibility of
            parks and green spaces for urban residents_ – grade B]),
      (tags: ("gis", "acad"),
       cz: [GIS, dálkový průzkum Země, GNSS, geostatistika, tematická kartografie],
       en: [GIS, remote sensing, GNSS, geostatistics, thematic cartography]),
    ),
  ),
  (
    tags: ("core",),
    org: "Střední škola informačních technologií",
    org-en: "Secondary School of Information Technology",
    period: "2018 – 2022",
    place: (cz: "Frýdek-Místek", en: "Frýdek-Místek, Czechia"),
    degree: (
      cz: "Maturitní zkouška – Programování a vývoj aplikací / Internet věcí",
      en: "Maturita – Programming and Application Development / Internet of Things",
    ),
    bullets: (
      (tags: ("core",),
       cz: [Programování, webové technologie, sítě, databáze, IoT],
       en: [Programming, web technologies, networks, databases, IoT]),
    ),
  ),
)

// ─────────────────────────────────────────────────────────────────────────────
// Praxe
// ─────────────────────────────────────────────────────────────────────────────

#let experience = (
  (
    tags: ("core",),
    org: "CEDA Maps",
    period: (cz: "červen 2026 – současnost", en: "June 2026 – present"),
    place: (cz: "Brno, remote", en: "Brno, remote"),
    role: (
      cz: "Computer Vision & Geospatial Engineer (OSVČ)",
      en: "Computer Vision & Geospatial Engineer (contractor)",
    ),
    bullets: (
      (tags: ("core",),
       cz: [Geoprostorová vrstva GeoAI pipeline pro mobilní mapování: z detekcí značek
            a poruch vozovky dělám mapový inventář],
       en: [The geospatial layer of a GeoAI pipeline for mobile mapping: I turn sign and
            pavement defect detections into a map inventory]),
      (tags: ("core", "geoai"),
       cz: [Lokalizace značek bez přesného GNSS: multi-view triangulace z desítek
            průjezdů a least-squares refinement],
       en: [Localising signs without precise GNSS: multi-view triangulation from dozens
            of passes and least-squares refinement]),
      (tags: ("geoai",),
       cz: [Monokulární odhad vzdálenosti (Depth Anything V2, MoGe-2) jako nezávislý
            zdroj; nulový test shodil dřívější metriku přesnosti],
       en: [Monocular distance estimation (Depth Anything V2, MoGe-2) as an independent
            source; a null test invalidated an earlier accuracy metric]),
      (tags: ("3d",),
       cz: [Detekce panelů v mračnu RIEGL: filtr výšky a intenzity, DBSCAN v Open3D.
            Mračno slouží jako reference pro obrazovou pipeline],
       en: [Detecting panels in the RIEGL point cloud: height and intensity filtering,
            DBSCAN in Open3D. The cloud is the reference for the image pipeline]),
      (tags: ("gis",),
       cz: [Klastrování opakovaných detekcí poruch vozovky z více průjezdů flotily do
            jedné události na silnici],
       en: [Clustering repeated pavement defect detections from multiple fleet passes
            into a single road event]),
      (tags: ("geoai",),
       cz: [Vlastní anotační nástroj: 53 465 detekcí ze 47 tracků protříděno na 7 481
            cropů v 11 třídách],
       en: [My own annotation tool: 53,465 detections from 47 tracks sorted down to
            7,481 crops in 11 classes]),
      (tags: ("geoai",),
       cz: [Per-track split proti data leakage, deduplikace snímků, kontrola class
            imbalance. PoC klasifikátor typu značky],
       en: [Per-track splits against data leakage, frame deduplication, class-imbalance
            control. A proof-of-concept sign-type classifier]),
      (tags: ("geoai", "3d"),
       cz: [Kalibrace panoramatického rigu Ladybug přes COLMAP SfM: extrinsics ověřené
            proti bearingu z GNSS],
       en: [Calibrating the Ladybug panoramic rig via COLMAP SfM: extrinsics checked
            against the bearing from GNSS]),
      (tags: ("gis",),
       cz: [Pokrytí tras nad silniční sítí TN-ROAD v GeoPandas a Shapely],
       en: [Route coverage over the TN-ROAD road network in GeoPandas and Shapely]),
      (tags: ("core",),
       cz: [Python, PyTorch, Ultralytics YOLOv8, OpenCV, Open3D, laspy, COLMAP,
            GeoPandas, Shapely, SciPy],
       en: [Python, PyTorch, Ultralytics YOLOv8, OpenCV, Open3D, laspy, COLMAP,
            GeoPandas, Shapely, SciPy]),
    ),
  ),
  (
    tags: ("core",),
    org: "VečerkaPlus",
    period: (cz: "duben 2026 – současnost", en: "April 2026 – present"),
    place: (cz: "Frýdek-Místek", en: "Frýdek-Místek, Czechia"),
    role: (
      cz: "Spoluzakladatel a technický lead",
      en: "Co-founder and technical lead",
    ),
    link: (label: "vecerkaplus.cz", url: "https://vecerkaplus.cz/"),
    bullets: (
      (tags: ("core",),
       cz: [Spoluvlastník nočního rozvozu nápojů a pochutin ve Frýdku-Místku; celou
            platformu jsem napsal od nuly],
       en: [Co-owner of a late-night drinks and snacks delivery service in
            Frýdek-Místek; I wrote the whole platform from scratch]),
      (tags: ("core", "gis"),
       cz: [Doručovací zóny z prostorové analýzy: cena podle reálné dojezdové
            vzdálenosti, ne vzdušné čáry],
       en: [Delivery zones from spatial analysis: pricing follows real driving distance,
            not straight-line distance]),
      (tags: ("web",),
       cz: [E-shop, administrace pro operátora a kurýrská aplikace na Reactu; Supabase
            backend s PL/pgSQL triggery a RLS],
       en: [Shop, operator admin and courier app in React; a Supabase backend with
            PL/pgSQL triggers and RLS]),
      (tags: ("web", "ai"),
       cz: [Provoz aplikace v produkci včetně incidentů hlášených zákazníky],
       en: [Running the application in production, incidents reported by customers
            included]),
      (tags: ("biz",),
       cz: [Analytika prodejů a marží, podle které řídím nákup a ceny],
       en: [Sales and margin analytics that guide my purchasing and pricing]),
      (tags: ("core", "biz"),
       cz: [Vedle vývoje řídím provoz: objednávky, kurýry, nákup],
       en: [Alongside development I run operations: orders, couriers, purchasing]),
    ),
  ),
  (
    tags: ("core",),
    org: "Univerzita Palackého v Olomouci",
    org-en: "Palacký University Olomouc",
    period: (cz: "březen 2023 – současnost", en: "March 2023 – present"),
    place: (cz: "Olomouc", en: "Olomouc, Czechia"),
    role: (cz: "Webový vývojář a správce", en: "Web Developer & Administrator"),
    bullets: (
      (tags: ("core",),
       cz: [Weby olomouckymajales.cz a meetup.upol.cz: akce s náhlými špičkami
            návštěvnosti],
       en: [olomouckymajales.cz and meetup.upol.cz: event sites with sudden traffic
            peaks]),
      (tags: ("core", "web"),
       cz: [Obsah a nastavení ve WordPressu měním narychlo před akcí i během ní],
       en: [I change content and settings in WordPress at short notice, before an event
            and during it]),
      (tags: ("web",),
       cz: [WordPress, YOOtheme Builder],
       en: [WordPress, YOOtheme Builder]),
    ),
  ),
  (
    tags: ("core",),
    org: "SkyMaps Geomatics",
    period: (cz: "únor 2025 – červenec 2025", en: "February 2025 – July 2025"),
    place: (cz: "Brno", en: "Brno, Czechia"),
    role: (cz: "GIS analytik", en: "GIS Analyst"),
    bullets: (
      (tags: ("core",),
       cz: [DPZ a precizní zemědělství: satelitní a dronové snímky do map produktivity
            půdy],
       en: [Remote sensing and precision agriculture: satellite and drone imagery into
            soil productivity maps]),
      (tags: ("core", "gis"),
       cz: [Automatizace zpracování ortofot v GDAL: ořez, přeprojekce, mozaikování],
       en: [Automating orthophoto processing in GDAL: clipping, reprojection,
            mosaicking]),
      (tags: ("gis",),
       cz: [Statistiky NDVI z dronových snímků pro polní pokusy s hnojivy],
       en: [NDVI statistics from drone imagery for fertiliser field trials]),
      (tags: ("gis",),
       cz: [QGIS, ArcGIS Pro, SNAP, EO Browser, Python],
       en: [QGIS, ArcGIS Pro, SNAP, EO Browser, Python]),
    ),
  ),
)

// ─────────────────────────────────────────────────────────────────────────────
// Výzkumné a univerzitní projekty
// ─────────────────────────────────────────────────────────────────────────────

#let research = (
  (
    tags: ("core",),
    org: (
      cz: "Univerzita Palackého v Olomouci",
      en: "Palacký University Olomouc",
    ),
    period: (cz: "2026 – současnost", en: "2026 – present"),
    place: (
      cz: "Olomouc · KGI, FF a VTP UP ve spolupráci s Advolution",
      en: "Olomouc · Dept. of Geoinformatics, Faculty of Arts and Science and Technology Park, with Advolution",
    ),
    role: (
      cz: "Koordinátor terénního sběru dat a datový analytik",
      en: "Field Data Collection Coordinator & Data Analyst",
    ),
    project: (
      cz: "Výzkum vnímání vizuální pozornosti v městském prostředí pomocí eye-trackingu",
      en: "Visual attention and perception research in urban environments using eye-tracking",
    ),
    bullets: (
      (tags: ("core",),
       cz: [Koordinace 40–60 terénních měření vizuální pozornosti s eye-tracking
            brýlemi: logistika, trasy, komunikace s účastníky],
       en: [Coordinating 40–60 field sessions of visual attention with eye-tracking
            glasses: logistics, routes, participant communication]),
      (tags: ("core",),
       cz: [Preprocessing v Tobii Pro Lab: eventy, segmentace nahrávek, ROI pro
            vizuální expozici venkovní reklamy],
       en: [Preprocessing in Tobii Pro Lab: events, recording segmentation, ROIs for
            visual exposure to outdoor advertising]),
      (tags: ("gis", "acad"),
       cz: [Sběr GPS tras z terénu a jejich synchronizace se záznamy pohledu],
       en: [Collecting GPS tracks in the field and synchronising them with gaze
            recordings]),
      (tags: ("acad",),
       cz: [Spolupráce geoinformatiky a psychologie se soukromým sektorem],
       en: [Geoinformatics and psychology working with the private sector]),
    ),
  ),
  (
    tags: ("core",),
    org: "Univerzita Palackého v Olomouci",
    org-en: "Palacký University Olomouc",
    period: (cz: "prosinec 2025 – únor 2026", en: "December 2025 – February 2026"),
    place: (cz: "Olomouc", en: "Olomouc, Czechia"),
    role: (cz: "Specialista 3D modelování", en: "3D Modelling Specialist"),
    project: (
      cz: "Modelování, zpracování a výroba rozměrných 3D modelů dvou grott včetně světelné a vodní instalace",
      en: "Modelling, processing and production of large-scale 3D models of two grottos including lighting and water installation",
    ),
    bullets: (
      (tags: ("core",),
       cz: [3D modelování pro fyzickou instalaci a 3D tisk; optimalizace geometrie
            pro výrobu (Blender)],
       en: [3D modelling for physical installation and 3D printing; optimising geometry
            for manufacturing (Blender)]),
    ),
  ),
)

// ─────────────────────────────────────────────────────────────────────────────
// Projekty
// ─────────────────────────────────────────────────────────────────────────────

#let projects = (
  (
    tags: ("geoai", "3d", "gis"),
    name: "Vehicle Detection na ortofotomapách",
    name-en: "Vehicle Detection on Orthophotos",
    period: "2025 – 2026",
    link: (label: "github.com/MetrPikeska/vehicle-detection-ortophoto",
           url: "https://github.com/MetrPikeska/vehicle-detection-ortophoto"),
    desc: (
      cz: [Detekce vozidel na ortofotomapách Olomouce. YOLOv8-OBB se SAHI zvládne
        snímek větší, než pojme GPU; detekce pak klastruje DBSCAN a adresy přiřadí
        Voronoi polygony v GeoPandas. Semestrální projekt v předmětu POGEO (KGI UP).],
      en: [Vehicle detection on orthophotos of Olomouc. YOLOv8-OBB with SAHI handles
        images larger than the GPU can hold; DBSCAN then clusters the detections and
        Voronoi polygons in GeoPandas assign addresses. Semester project for the POGEO course
        (KGI UP).],
    ),
    stack: "Python · YOLOv8-OBB · SAHI · GeoPandas · Shapely · CUDA",
  ),
  (
    tags: ("core", "geoai", "ai", "web"),
    name: (cz: "Detekce obsazenosti parkoviště z kamerového streamu",
           en: "Parking Occupancy Detection from a Camera Stream"),
    period: "2025 – 2026",
    link: none,
    desc: (
      cz: [Obsazenost parkoviště z kamer areálu: plánovač spustí snímkování, detekci
        i zápis do PostgreSQL. Inference kombinuje víc modelů s vlastním slučováním
        překryvů, snímky se georeferencují do S-JTSK. Dashboardové API běží jako
        oddělená FastAPI služba, aby server netahal GPU závislosti.],
      en: [Parking occupancy from site cameras: a scheduler triggers capture, detection
        and the write to PostgreSQL. Inference combines several models with custom
        overlap merging, and frames are georeferenced into the Czech national grid.
        The dashboard API runs as a separate FastAPI service to keep GPU dependencies
        off the server.],
    ),
    stack: "Python · Ultralytics YOLO · PyTorch · OpenCV · FastAPI · PostgreSQL · rasterio · pyproj · pytest",
  ),
  (
    tags: ("core", "ai"),
    name: (cz: "Vlastní nástroje pro agentní vývoj", en: "Own Tooling for Agentic Development"),
    period: "2026",
    link: none,
    desc: (
      cz: [Rozšíření _geospatial-engineer_ zapisuje doménová pravidla práce
        s prostorovými daty, která se jinak musí opakovat v každém projektu:
        souřadnicové systémy, hranice zájmových území, tiché chyby při zpracování
        rastrů. K tomu AI code review v CI a pull request do _aw-watcher-git_ na
        sledování procesů mimo Linux.],
      en: [The _geospatial-engineer_ extension writes down the domain rules of spatial
        data work that otherwise get restated in every project: coordinate systems,
        area-of-interest boundaries, silent failures in raster processing. Plus AI code
        review in CI and a pull request to _aw-watcher-git_ for process sampling beyond
        Linux.],
    ),
    stack: "Claude Code · Markdown · PowerShell · GitHub Actions",
  ),
  (
    tags: ("core", "web", "biz"),
    name: "VečerkaPlus",
    period: "2026",
    link: (label: "vecerkaplus.cz", url: "https://vecerkaplus.cz/"),
    desc: (
      cz: [Objednávková platforma pro noční rozvoz, běží v provozu. React 19 a Vite
        na frontendu, Supabase backend s PL/pgSQL triggery a RLS. Doručovací zóna
        spočtená z gridu přes Google Distance Matrix API.],
      en: [An ordering platform for late-night delivery, live in production. React 19
        and Vite on the front end, a Supabase backend with PL/pgSQL triggers and RLS.
        The delivery zone is computed from a grid via the Google Distance Matrix API.],
    ),
    stack: "React · TypeScript · Supabase · PostgreSQL · Google Maps API · Vercel",
  ),
  (
    tags: ("gis", "acad"),
    name: "Park Accessibility Toolbox",
    period: "2025",
    link: (label: "github.com/MetrPikeska/park-accessibility-toolbox",
           url: "https://github.com/MetrPikeska/park-accessibility-toolbox"),
    desc: (
      cz: [ArcGIS Python toolbox na pěší dostupnost parků, jedním workflow pro Olomouc,
        Brno a Ostravu. Síťová analýza v Network Analyst, od vstupu dat po výstupní
        mapy bez manuálních kroků. Bakalářská práce, hodnocení B.],
      en: [An ArcGIS Python toolbox for pedestrian access to parks, one workflow across
        Olomouc, Brno and Ostrava. Network analysis in Network Analyst, from data input
        to final maps with no manual steps. Bachelor's thesis, grade B.],
    ),
    stack: "ArcGIS Pro · ArcPy · Network Analyst · Python",
  ),
  (
    tags: ("gis", "acad"),
    name: (cz: "Volební atlas – GWR analýza", en: "Electoral Atlas – GWR analysis"),
    period: "2026",
    link: (label: "petrmikeska.cz/pogeo", url: "https://petrmikeska.cz/pogeo/"),
    desc: (
      cz: [Volební úspěch Pirátů napříč 6 157 obcemi geograficky váženou regresí.
        GWR (R#super[2] 0,445) proti OLS (R#super[2] 0,188) odstranila prostorovou
        autokorelaci v reziduích, prediktory ze SLDB 2021. Výstup je interaktivní
        atlas.],
      en: [The Czech Pirate Party's electoral results across 6,157 municipalities under
        geographically weighted regression. GWR (R#super[2] 0.445) against OLS
        (R#super[2] 0.188) removed spatial autocorrelation in the residuals, predictors
        from the 2021 Census. The output is an interactive atlas.],
    ),
    stack: "R · GWR · PostGIS · FastAPI · Leaflet · ArcGIS Pro",
  ),
  (
    tags: ("geoai",),
    name: (cz: "Detekce výjezdů z kruhového objezdu", en: "Roundabout Exit Detection"),
    period: "2025",
    link: (label: "github.com/MetrPikeska/01_Detekce_vyjezdu",
           url: "https://github.com/MetrPikeska/01_Detekce_vyjezdu"),
    desc: (
      cz: [Počítání vozidel, která opouští kruhový objezd. YOLOv8 s geometrickým
        trackingem přes Shapely polygony drží stabilní ID i při okluzi, na CUDA jde
        video v reálném čase i na GTX 1060.],
      en: [Counting vehicles as they leave a roundabout. YOLOv8 with geometric tracking
        via Shapely polygons keeps IDs stable through occlusion, and on CUDA the video
        runs in real time even on a GTX 1060.],
    ),
    stack: "Python · YOLOv8 · OpenCV · Shapely · CUDA",
  ),
  (
    tags: ("geoai", "ai", "acad"),
    name: (cz: "Evaluace map generovaných LLM", en: "LLM-Generated Map Evaluation"),
    period: (cz: "2026 – probíhá", en: "2026 – in progress"),
    link: (label: "github.com/MetrPikeska/ai-generated-map-evaluation",
           url: "https://github.com/MetrPikeska/ai-generated-map-evaluation"),
    desc: (
      cz: [Diplomová práce: systematické porovnání kvality map generovaných pěti
        velkými jazykovými modely (ChatGPT, Claude, Gemini, Mistral, Perplexity)
        s referenčním workflow v ArcGIS Pro pomocí objektních metrik a kartografické analýzy.
        Batch pipeline v Pythonu, výsledky v interaktivní Leaflet mapě.],
      en: [Master's thesis: a systematic comparison of maps generated by five large
        language models (ChatGPT, Claude, Gemini, Mistral, Perplexity) against
        a reference workflow in ArcGIS Pro, using object-based metrics and cartographic
        analysis. A Python batch pipeline, with results in an interactive Leaflet map.],
    ),
    stack: "Python · GeoPandas · Leaflet · GIS metriky",
    stack-en: "Python · GeoPandas · Leaflet · GIS metrics",
  ),
)

// ─────────────────────────────────────────────────────────────────────────────
// Publikace a výstupy
// ─────────────────────────────────────────────────────────────────────────────

#let publications = (
  (
    year: "2026",
    kind: (cz: "Kapitola ve sborníku", en: "Proceedings chapter"),
    title: (
      cz: "Znečištění ovzduší v Moravskoslezském kraji",
      en: "Air pollution in the Moravian-Silesian Region",
    ),
    venue: "SYKAR 2026",
    url: "https://petrmikeska.cz/sykar2026_kapitola_Mikeska.pdf",
  ),
  (
    year: "2025",
    kind: (cz: "Bakalářská práce", en: "Bachelor's thesis"),
    title: (
      cz: "Uživatelský GIS toolbox pro hodnocení dostupnosti parků a zelených ploch pro obyvatele měst",
      en: "A user GIS toolbox for assessing the accessibility of parks and green spaces for urban residents",
    ),
    venue: (
      cz: "Katedra geoinformatiky, Univerzita Palackého v Olomouci",
      en: "Dept. of Geoinformatics, Palacký University Olomouc",
    ),
    url: "https://geoinformatics.upol.cz/dprace/bakalarske/mikeska25",
  ),
  (
    year: (cz: "probíhá", en: "in progress"),
    kind: (cz: "Diplomová práce", en: "Master's thesis"),
    title: (
      cz: "Porovnání kvality map generovaných LLM s tradičním GIS workflow",
      en: "Evaluating LLM-generated maps against a traditional GIS workflow",
    ),
    venue: (
      cz: "Katedra geoinformatiky, Univerzita Palackého v Olomouci",
      en: "Dept. of Geoinformatics, Palacký University Olomouc",
    ),
    url: none,
  ),
)

// ─────────────────────────────────────────────────────────────────────────────
// Konference a odborné akce
// ─────────────────────────────────────────────────────────────────────────────

// Hodnoty jsou obsah `[…]`, ne řetězce – jen tak se v nich vysází kurzíva.
#let conferences = (
  (year: "2026", name: (cz: [ISSonVIS 2026 – International Spring School on Visualization,
                             Katedra geoinformatiky UP Olomouc; téma _Emotions and Map:
                             The Affective Dimension of Visualisation_],
                        en: [ISSonVIS 2026 – International Spring School on Visualization,
                             Dept. of Geoinformatics, Palacký University Olomouc; theme
                             _Emotions and Map: The Affective Dimension of Visualisation_])),
  (year: "2026", name: (cz: [GeoArts – přednáška, Katedra geoinformatiky UP Olomouc],
                        en: [GeoArts – talk, Dept. of Geoinformatics, Palacký University Olomouc])),
  (year: "2026", name: (cz: [InstallFest 2026, FEL ČVUT Praha],
                        en: [InstallFest 2026, Faculty of Electrical Engineering, CTU Prague])),
)

// ─────────────────────────────────────────────────────────────────────────────
// Dovednosti
// ─────────────────────────────────────────────────────────────────────────────

#let skills = (
  (
    tags: ("core",),
    name: (cz: "Jazyky a databáze", en: "Languages & databases"),
    items: "Python · SQL / PL-pgSQL · JavaScript / TypeScript · R · Bash · PostgreSQL / PostGIS",
  ),
  (
    tags: ("core", "geoai"),
    name: (cz: "Computer vision a strojové učení", en: "Computer vision & machine learning"),
    items: "PyTorch · Ultralytics YOLOv8 / OBB · SAHI · OpenCV · Hugging Face Transformers · Depth Anything V2 · MoGe-2 · scikit-learn",
  ),
  (
    tags: ("core", "gis"),
    name: (cz: "GIS a prostorová data", en: "GIS & spatial data"),
    items: "QGIS · ArcGIS Pro / ArcPy · GDAL/OGR · GeoServer · GeoPandas · Shapely · pyproj · Rasterio · OGC standardy",
    items-en: "QGIS · ArcGIS Pro / ArcPy · GDAL/OGR · GeoServer · GeoPandas · Shapely · pyproj · Rasterio · OGC standards",
  ),
  (
    tags: ("core", "3d", "geoai"),
    name: (cz: "LiDAR, 3D a fotogrammetrie", en: "LiDAR, 3D & photogrammetry"),
    items: "Zpracování mračen bodů (RIEGL) · Open3D · laspy · CloudCompare · COLMAP (SfM) · multi-view triangulace · kalibrace kamerového rigu",
    items-en: "Point cloud processing (RIEGL) · Open3D · laspy · CloudCompare · COLMAP (SfM) · multi-view triangulation · camera rig calibration",
  ),
  (
    tags: ("core", "web"),
    name: (cz: "Web a backend", en: "Web & backend"),
    items: "React · TypeScript · Leaflet · FastAPI · REST API · Supabase · WordPress · Vercel",
  ),
  (
    tags: ("core",),
    name: (cz: "Nástroje a provoz", en: "Tooling & operations"),
    items: "Git / GitHub · Linux / WSL · Docker · pytest · NumPy · Pandas",
  ),
  (
    tags: ("core",),
    name: (cz: "AI-asistovaný vývoj", en: "AI-assisted development"),
    items: "Claude Code: vlastní rozšíření a projektová pravidla · MCP klienti · AI code review v CI",
    items-en: "Claude Code: custom extensions and project rules · MCP clients · AI code review in CI",
  ),
  (
    tags: ("geoai", "gis", "acad"),
    name: (cz: "Doména a standardy", en: "Domain & standards"),
    items: "TP 65 (dopravní značení) · HD mapy · mobilní mapovací systémy · GNSS a NMEA · TN-ROAD (INSPIRE) · RÚIAN · Sentinel / DPZ",
    items-en: "TP 65 (Czech road sign standard) · HD maps · mobile mapping systems · GNSS and NMEA · TN-ROAD (INSPIRE) · RÚIAN · Sentinel / remote sensing",
  ),
)

// ─────────────────────────────────────────────────────────────────────────────
// Certifikáty
// ─────────────────────────────────────────────────────────────────────────────

#let certifications = (
  (
    tags: ("core",),
    date: (cz: "říjen 2024", en: "October 2024"),
    name: (cz: "Pilot bezpilotních prostředků, kategorie A1/A3",
           en: "Remote pilot certificate, category A1/A3"),
    issuer: (cz: "Úřad pro civilní letectví ČR / EASA",
             en: "Civil Aviation Authority of the Czech Republic / EASA"),
  ),
  (
    tags: ("core",),
    date: (cz: "květen 2023", en: "May 2023"),
    name: "Python for Everyone",
    issuer: "Esri",
  ),
  (
    tags: ("core", "acad"),
    date: (cz: "duben 2026", en: "April 2026"),
    name: (cz: "ISSonVIS 2026 – International Spring School on Visualization",
           en: "ISSonVIS 2026 – International Spring School on Visualization"),
    issuer: (cz: "Katedra geoinformatiky, UP Olomouc",
             en: "Dept. of Geoinformatics, Palacký University Olomouc"),
  ),
  (
    tags: ("full",),
    date: (cz: "duben 2020", en: "April 2020"),
    name: "Introduction to IoT",
    issuer: "Cisco Networking Academy",
  ),
  (
    tags: ("full",),
    date: (cz: "prosinec 2021", en: "December 2021"),
    name: (cz: "Instruktor snowboardingu, licence APUL/D",
           en: "Snowboard instructor, APUL/D licence"),
    issuer: (cz: "Asociace profesionálních učitelů lyžování, platnost do 2027",
             en: "Association of Professional Ski Instructors (APUL), valid to 2027"),
  ),
)

// ─────────────────────────────────────────────────────────────────────────────
// Jazyky
// ─────────────────────────────────────────────────────────────────────────────

#let languages = (
  (name: (cz: "Čeština", en: "Czech"), level: (cz: "rodilý mluvčí", en: "native")),
  (name: (cz: "Angličtina", en: "English"), level: (cz: "B2", en: "B2")),
)
