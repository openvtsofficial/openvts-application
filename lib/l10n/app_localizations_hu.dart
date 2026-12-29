// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get networkOffline => 'Nincs internetkapcsolat';

  @override
  String get shareTrackAction => 'Megosztás';

  @override
  String get shareTrackFailure => 'Nem tudok megosztani ezt a linket.';

  @override
  String get fleetRunningFor => 'futás a';

  @override
  String get fleetStoppedFor => 'Megállt a';

  @override
  String get fleetHistoryChooseDay =>
      'Válasszon ki egy napot, hogy megtekinthesse az útvonalat, megállókat és időzítést.';

  @override
  String get fleetHistorySelectDate => 'Válassza ki: Dátum';

  @override
  String get fleetHistoryEmptyDay => 'Nincs történelem a mai napig.';

  @override
  String get fleetHistoryRouteSaved => 'Megmentett út';

  @override
  String get fleetHistoryOptions => 'Történelmi lehetőségek';

  @override
  String get fleetHistoryFilters => 'Stop és túlgyorsítás';

  @override
  String get fleetHistorySaveRoute => 'Mentés as Útvonal';

  @override
  String get fleetHistoryExports => 'Teljes exporttörténet';

  @override
  String get fleetHistoryExportRequestFailed =>
      'Nem tudjuk teljesíteni az export kérelmet. Próbáld meg újra!';

  @override
  String get fleetHistoryCancelExport => 'Export törlése';

  @override
  String get fleetHistoryDownload => 'Letöltés';

  @override
  String get fleetHistoryRows => 'Sorok';

  @override
  String get fleetHistorySaveFailed => 'Nem tudta megmenteni az utat.';

  @override
  String get fleetHistoryExportFailed => 'Nem tudjuk exportálni a történelmet.';

  @override
  String get fleetHistoryStartPoint => 'Kezdőlap Pont';

  @override
  String get fleetHistoryEndPoint => 'Végpont pont';

  @override
  String get fleetHistoryMinimum => 'Minimális megállás (min)';

  @override
  String get fleetHistoryData => 'adatot';

  @override
  String get fleetHistoryProvisional => 'ideiglenes';

  @override
  String get fleetHistoryEstimated => 'becsült';

  @override
  String get fleetHistoryAverage => 'Avg Sebesség';

  @override
  String get fleetHistoryMaximum => 'Max Sebesség';

  @override
  String get fleetHistoryDurations => 'időtartamok';

  @override
  String get fleetHistoryMinStop => 'A megállás';

  @override
  String get fleetVehicleDetails => 'Jármű adatai';

  @override
  String get fleetSpeed => 'Sebesség';

  @override
  String get fleetFrom => 'Ettől';

  @override
  String get fleetTo => 'Eddig';

  @override
  String get fleetEventDetails => 'Esemény részletek';

  @override
  String get jobR01 => 'Járművek üzemeltetése és használata';

  @override
  String get jobR02 => 'Trip jelentés';

  @override
  String get jobR03 => 'Landmark jelentés';

  @override
  String get jobR04 => 'A túlzott jelentés';

  @override
  String get jobR05 => 'Időpontjelentés';

  @override
  String get jobR06 => 'Sensorok jelentése';

  @override
  String get jobR07 => 'riasztási jelentés';

  @override
  String get jobR08 => 'Logos jelentés';

  @override
  String get jobR09 => 'GPS minőség és a minőség';

  @override
  String get jobR10 => 'Vezetői viselkedés és biztonság';

  @override
  String get jobR11 => 'Felhasználói tevékenység jelentése';

  @override
  String get jobR12 => 'Aktuális vs. tervezett jelentés';

  @override
  String get jobR13 => 'Flotta végrehajtó összefoglaló';

  @override
  String get jobSaved => 'Megmentett jelentések';

  @override
  String get jobAvailable => 'Elérhető jelentések';

  @override
  String get jobNoSaved => 'Még nincs mentett jelentés';

  @override
  String get jobQueued => 'Kövér';

  @override
  String get jobRunning => 'generálása';

  @override
  String get jobCancelling => 'törlés';

  @override
  String get jobCancelled => 'törölt';

  @override
  String get jobFailed => 'Sikertelen';

  @override
  String get jobComplete => 'Befejezve';

  @override
  String get jobDaily => 'Napi idő ablak';

  @override
  String get jobAdvanced => 'Jelentés beállítások';

  @override
  String get jobMine => 'A tevékenységem';

  @override
  String get jobEveryone => 'Minden engedélyezett felhasználó';

  @override
  String get jobPlaces => 'Geofencék és helyek';

  @override
  String get jobRadius => 'POI sugár (m)';

  @override
  String get jobSensor => 'Érzékelők';

  @override
  String get jobMin => 'Minimális';

  @override
  String get jobMax => 'Maximális';

  @override
  String get jobGap => 'A jelentés hiányossága (min)';

  @override
  String get jobDelay => 'Késleltetett idő (min)';

  @override
  String get jobQuiet => 'Nincs adat (h)';

  @override
  String get jobJump => 'A székhelyű álláspont (km/h)';

  @override
  String get jobDrift => 'GPS Személyi állomány (m)';

  @override
  String get jobReview =>
      'Ellenőrizze a kiválasztást, dátumokat és korlátokat.';

  @override
  String get jobNarrow =>
      'Kattintson a kereséshez, hogy több mérkőzést lásson.';

  @override
  String get jobJourney => 'Utazás megtekintése';

  @override
  String get jobRoute => 'Utazás';

  @override
  String get jobDelete => 'Törölje ezt a mentett jelentést?';

  @override
  String get jobCancel => 'A generációs jelentés törlése?';

  @override
  String get jobCheck =>
      'Ellenőrizze a mentett jelentéseket, mielőtt újra generálná.';

  @override
  String get jobFull => 'Export teljes jelentés';

  @override
  String get jobResults => 'eredmények';

  @override
  String get jobRecords => 'rekordok';

  @override
  String get jobSpeed => 'Sebességkorlátozás (km/h)';

  @override
  String get jobDeviceTime => 'Időzóna eszközök';

  @override
  String get jobPrevious => 'Előző oldal';

  @override
  String get jobNext => 'Következő oldal';

  @override
  String get jobActive =>
      'A háttérben generálva. Visszatérhet a mentett jelentésekből.';

  @override
  String get fleetHourUnit => 'h';

  @override
  String get fleetSecondUnit => 's';

  @override
  String get fleetList => 'Lista';

  @override
  String get fleetIdle => 'Alapjárat';

  @override
  String get fleetNoData => 'Nem adat';

  @override
  String get fleetSearch => 'Keresés név vagy lemez';

  @override
  String get fleetRestricted => 'korlátozott';

  @override
  String get fleetNotReported => 'Még nincs frissítés';

  @override
  String get fleetSpeedUnit => 'km/h';

  @override
  String get fleetDistanceToday => 'A mai távolság';

  @override
  String get fleetEngineOn => 'Gyújtás bekapcsolva';

  @override
  String get fleetEngineOff => 'Gyújtás kikapcsolva';

  @override
  String get fleetUpdated => 'Utolsó frissítés';

  @override
  String get fleetAllApps => 'Minden app';

  @override
  String get fleetOpenMap => 'Nyitott térkép';

  @override
  String get fleetResetFilters => 'Tiszta szűrők';

  @override
  String get date => 'Dátum';

  @override
  String get time => 'Idő';

  @override
  String get direction => 'irányt';

  @override
  String get units => 'Mértékegységek';

  @override
  String get appTitle => 'OpenVTS';

  @override
  String get settings => 'Beállítások';

  @override
  String get localization => 'Lokalizáció';

  @override
  String get language => 'Nyelv';

  @override
  String get theme => 'Téma';

  @override
  String get dateFormat => 'Dátumformátum';

  @override
  String get timeFormat => 'Időformátum';

  @override
  String get timezone => 'Időzóna';

  @override
  String get use24Hour => '24 órás idő';

  @override
  String get save => 'Mentés';

  @override
  String get cancel => 'Mégse';

  @override
  String get edit => 'Szerkesztés';

  @override
  String get search => 'Keresés';

  @override
  String get delete => 'Törlés';

  @override
  String get reset => 'Visszaállítás';

  @override
  String get close => 'Bezárás';

  @override
  String get back => 'Vissza';

  @override
  String get next => 'Tovább';

  @override
  String get prev => 'Előző';

  @override
  String get loading => 'Betöltés…';

  @override
  String get error => 'Hiba';

  @override
  String get success => 'Siker';

  @override
  String get warning => 'Figyelmeztetés';

  @override
  String get light => 'Világos';

  @override
  String get dark => 'Sötét';

  @override
  String get system => 'Rendszer';

  @override
  String get en => 'Angol';

  @override
  String get hi => 'Hindu szótár';

  @override
  String get ar => 'arab';

  @override
  String get es => 'spanyol';

  @override
  String get fr => 'francia';

  @override
  String get pt => 'portugál';

  @override
  String get profile => 'Profil';

  @override
  String get logout => 'Kijelentkezés';

  @override
  String get login => 'Bejelentkezés';

  @override
  String get register => 'Regisztráció';

  @override
  String get administrators => 'adminisztrátorok';

  @override
  String get payments => 'kifizetések';

  @override
  String get support => 'Támogatás';

  @override
  String get tickets => 'Jegyek';

  @override
  String get home => 'Kezdőlap';

  @override
  String get dashboard => 'Áttekintés';

  @override
  String get keepEditing => 'Folytassa a szerkesztést';

  @override
  String get discardChanges => 'Eltávolítás változások';

  @override
  String get unsavedChanges => 'Meg nem változtatott változások';

  @override
  String get refresh => 'Frissítés';

  @override
  String get selectLanguage => 'Nyelv kiválasztása';

  @override
  String get selectTheme => 'Válasszon témát';

  @override
  String get selectDateFormat => 'Dátumformátum kiválasztása';

  @override
  String get selectTimeFormat => 'Válassza ki az időformátumot';

  @override
  String get selectTimezone => 'Időzóna kiválasztása';

  @override
  String previewDate(String date) {
    return 'Előzetes: $date';
  }

  @override
  String previewTime(String time) {
    return 'Előzetes: $time';
  }

  @override
  String get settingsUpdated => 'Frissítve a beállítások';

  @override
  String get profileUpdated => 'Profil frissítve.';

  @override
  String get localizationUpdated => 'Helymeghatározás frissítése';

  @override
  String get failedToUpdate =>
      'Nem sikerült frissíteni. Kérjük próbálja meg újra!';

  @override
  String get noData => 'Nincs elérhető adat';

  @override
  String get retry => 'Újra';

  @override
  String get confirmDiscard => 'A nem megőrzött változások elhagyása?';

  @override
  String confirmDiscardMessage(String tab) {
    return '$tab Nem volt meg az újszülött. Az eltávolítás elveszíti ezeket a változásokat.';
  }

  @override
  String get reportsTitle => 'Jelentések';

  @override
  String get reportsSearchHint => 'A kutatási jelentések…';

  @override
  String reportsNoResultsFor(Object query) {
    return 'Nincs találat a \"$query\" címre';
  }

  @override
  String get reportsGenerate => 'Generált jelentés';

  @override
  String get reportsGenerating => 'Generálva…';

  @override
  String get reportsReset => 'Visszaállítás';

  @override
  String get reportsNoResults =>
      'A kiválasztott szűrőknek nem találtunk eredményt.';

  @override
  String get reportsScopeAll => 'Összes Járművek';

  @override
  String get reportsScopeSingle => 'Egyetlen jármű';

  @override
  String get reportsScopeMultiple => 'Több jármű';

  @override
  String get reportsScopeGroup => 'Csoport';

  @override
  String get reportsScopeSelectVehicle => 'Jármű kiválasztása';

  @override
  String get reportsScopeSelectVehicles => 'Válogatott járművek';

  @override
  String get reportsScopeSelectGroup => 'Válasszon csoportot';

  @override
  String get reportsScopeSearchHint => 'Keresés név, lemez vagy IMEI…';

  @override
  String get reportsScopeDone => 'Kész';

  @override
  String reportsScopeNVehiclesSelected(Object count) {
    return '$count járművet választottak';
  }

  @override
  String get reportsDateFrom => 'Indítás';

  @override
  String get reportsDateTo => 'Véget ér';

  @override
  String get adminRole => 'Admin';

  @override
  String get users => 'felhasználók';

  @override
  String get vehicles => 'Járművek';

  @override
  String get drivers => 'Sofőrök';

  @override
  String get team => 'Csapat';

  @override
  String get inventory => 'Készlet';

  @override
  String get map => 'Térkép';

  @override
  String get transactions => 'tranzakciók';

  @override
  String get calendar => 'Naptár';

  @override
  String get logs => 'Naplók';

  @override
  String get plans => 'Tervek';

  @override
  String get roles => 'szerepek';

  @override
  String get smtp => 'SMTP';

  @override
  String get settingsDescription =>
      'Profil, lokalizáció és SMTP beállítások kezelése.';

  @override
  String get localizationDescription =>
      'Nyelv, dátum/idő, egységek és alapértelmezett térképfókusz.';

  @override
  String get whiteLabel => 'Fehér címke';

  @override
  String get saveChanges => 'Módosítások mentése';

  @override
  String get textDirection => 'Szövegirány';

  @override
  String get languageAndDirection => 'Nyelv és irány';

  @override
  String get languageAndDirectionSubtitle => 'A nyelv és a szöveg irányítása.';

  @override
  String get dateAndTime => 'Dátum & Idő';

  @override
  String get dateAndTimeSubtitle =>
      'Dátum formátum, időzónás stílus és időzónás.';

  @override
  String get unitsAndTheme => 'Egységek & téma';

  @override
  String get unitsAndThemeSubtitle =>
      'Távoli egységek és alkalmazás megjelenése.';

  @override
  String get defaultMapFocus => 'Alapértelmezett térkép Focus';

  @override
  String get defaultMapFocusSubtitle => 'Kezdőlap > ZOOM és ZOOM szint';

  @override
  String get couldNotLoadLocalization => 'Nem tudjuk lokalizálni a helyét.';

  @override
  String get localizationSaved => 'Helyszín mentés';

  @override
  String get quickPresets => 'Gyors előzetes';

  @override
  String get settingsHeaderSubtitle =>
      'Profil, márkaépítés, levelezés, lokalizáció és platform preferenciák.';

  @override
  String get localizationPreview => 'Helyszínelőzetes előzetes';

  @override
  String get latitude => 'Szélesség';

  @override
  String get longitude => 'Hosszúság';

  @override
  String get mapZoom => 'Zoo térkép';

  @override
  String get mapCenter => 'Térkép középpontja';

  @override
  String get kilometers => 'kilométerek';

  @override
  String get miles => 'Mérföld';

  @override
  String get latitudeRequired => 'A latitude szükséges.';

  @override
  String get validLatitude => 'Adjon meg egy érvényes szélességet.';

  @override
  String get latitudeRange => 'Szélesség legyen között -90 és 90.';

  @override
  String get longitudeRequired => 'Hosszúságra van szükség.';

  @override
  String get validLongitude => 'Adjon meg egy érvényes hosszúságot.';

  @override
  String get longitudeRange => 'Hosszúság legyen között -180 és 180.';

  @override
  String get mapZoomRequired => 'A zoom térkép szükséges.';

  @override
  String get validMapZoom => 'Adja meg a zoom szintet.';

  @override
  String get mapZoomRange => 'A térkép zoomjának 1 és 22 között kell lennie.';

  @override
  String get unsupportedLanguageFallback =>
      'A mentett nyelv nem érhető el az alkalmazásban. Válasszon ki egy támogatott nyelvet; Angol jelenleg használt.';

  @override
  String homeWorkspace(Object role) {
    return '$role munkakör';
  }

  @override
  String get homeAccessUnavailable =>
      'A munkaterület-hozzáférés nem frissíthető. Töltse le a retry.';

  @override
  String get homeCopyright => '© 2026 Open VTS Minden jog fenntartva.';

  @override
  String get lightMode => 'Fényes módszer';

  @override
  String get darkMode => 'Sötét mód';

  @override
  String get landmarksStudio => 'Stúdió Landmarks';

  @override
  String get trackLinks => 'Baloldali nyomvonal';

  @override
  String get messages => 'üzenetek';

  @override
  String get accounts => 'számlák';

  @override
  String get notifications => 'Értesítések';

  @override
  String get operations => 'műveletek';

  @override
  String get server => 'Szerver';

  @override
  String get trips => 'Utak';

  @override
  String get documents => 'Dokumentumok';

  @override
  String get userRole => 'felhasználó';

  @override
  String get subuserRole => 'alhasználó';

  @override
  String get driverRole => 'Sofőr';

  @override
  String get superadminRole => 'Szuperadmin';

  @override
  String get demoReadOnly => 'Demo - csak olvasás';

  @override
  String get security => 'Biztonság';

  @override
  String get routeBuilderCreate => 'Útvonal létrehozása';

  @override
  String get routeBuilderEdit => 'Útvonal szerkesztése';

  @override
  String get routeBuilderName => 'Útvonal Név';

  @override
  String get routeBuilderNameHint => 'Például a reggeli szállítás';

  @override
  String get routeBuilderNameError =>
      'Adjon meg egy útvonalnévet, legalább 2 karakterrel.';

  @override
  String get routeBuilderStops => 'megállás';

  @override
  String get routeBuilderAddStop => 'Add stop';

  @override
  String get routeBuilderEditStop => 'Edit megállás';

  @override
  String get routeBuilderStopName => 'Ne feledje a nevét';

  @override
  String get routeBuilderStopNameError =>
      'Adjon meg egy nevet 1 és 160 karakter között.';

  @override
  String get routeBuilderAddress => 'Cím (optional)';

  @override
  String get routeBuilderCoordinates => 'Koordináták';

  @override
  String get routeBuilderLatitude => 'Szélesség';

  @override
  String get routeBuilderLongitude => 'Hosszúság';

  @override
  String get routeBuilderCoordinateError =>
      'Adjon meg érvényes szélességet (−90 és 90 között) és hosszúságot (−180 és 180 között).';

  @override
  String get routeBuilderMap => 'Válasszon térképet';

  @override
  String get routeBuilderMapHint =>
      'Kattintson a térképre, hogy kiválassza a megállóhelyet.';

  @override
  String get routeBuilderUseLocation => 'Használja a helyszínt';

  @override
  String get routeBuilderPoi => 'Érdekességpontok';

  @override
  String get routeBuilderGeofence => 'Geokerítés';

  @override
  String get routeBuilderLandmarkSearch => 'Megmentett jelölések keresése';

  @override
  String get routeBuilderNoLandmarks =>
      'Nem egyezik meg a helyes koordinátákkal.';

  @override
  String get routeBuilderLandmarkError =>
      'Nem tudta feltölteni a mentett mérföldköveket. Kérjük próbálja meg újra!';

  @override
  String get routeBuilderStopLimit =>
      'Egy útvonal legfeljebb 100 megállót tartalmazhat, beleértve a visszatérő állomást is.';

  @override
  String get routeBuilderMinimumStops =>
      'Adjon hozzá legalább 2 különálló megállót.';

  @override
  String get routeBuilderRoundTrip => 'Vissza a kezdéshez';

  @override
  String get routeBuilderRoundTripHint =>
      'A kiindulási pontot a végső célpontként adja hozzá.';

  @override
  String get routeBuilderOptimize => 'Optimalizáljuk a rendet';

  @override
  String get routeBuilderOptimizeHint =>
      'A Reorders megáll a földrajzi távolság használatával, megtartva a kiindulási és rendeltetési helyét. A távolságot külön-külön kell kiszámítani.';

  @override
  String get routeBuilderRoadPath => 'Előrejelzés útvonalról';

  @override
  String get routeBuilderRouting => 'A járművezető útvonalának kiszámítása…';

  @override
  String get routeBuilderRoutingError =>
      'Nem áll rendelkezésre vezetési út. Ellenőrizze a megállóhelyeket vagy a kapcsolatot, majd próbálja meg újra.';

  @override
  String get routeBuilderReady => 'Felkészült a vezetési út';

  @override
  String get routeBuilderChanged =>
      'Megváltozott a megállás. Az új vezetési útvonal előrejelzése a megtakarítás előtt.';

  @override
  String get routeBuilderSaveError =>
      'Nem tudta megmenteni az utat. Kérjük próbálja meg újra!';

  @override
  String get routeBuilderAccessDenied =>
      'Nem rendelkezik engedélyekkel útvonalak létrehozására vagy szerkesztésére.';

  @override
  String get routeBuilderOrigin => 'Indítás';

  @override
  String get routeBuilderDestination => 'Destináció';

  @override
  String get routeBuilderWaypoint => 'Leállítás';

  @override
  String get routeBuilderShapePoint => 'Út formájában';

  @override
  String get routeBuilderMoveUp => 'Korábban költözött';

  @override
  String get routeBuilderMoveDown => 'Később költözik';

  @override
  String get routeBuilderRemove => 'Eltávolítás Stop';

  @override
  String get routeBuilderNoStops =>
      'Adja hozzá a kiindulási pontot és a célpontot, majd az út mentén bármely megállást.';

  @override
  String get routeBuilderSavedGeometry => 'Megmentett útvonal';

  @override
  String get routeBuilderEditingLoadError =>
      'Nem tudta teljes körűen megközelíteni az útvonalat. Menj vissza és próbáld meg újra!';

  @override
  String get routeBuilderDiscardTitle => 'Az útvonal változását elkerüljük?';

  @override
  String get routeBuilderDiscardMessage =>
      'A mentetlen útvonalváltozások elvesznek.';

  @override
  String get routeBuilderDiscard => 'Elhagyás';

  @override
  String get routeBuilderKeepEditing => 'Folytatjuk a szerkesztést';

  @override
  String get routeBuilderClose => 'Bezárás';

  @override
  String get routeBuilderRetry => 'Próbáld meg újra';

  @override
  String get routeBuilderMapAttribution =>
      '© OpenStreetMap hozzájárulók · Routing: OSRM';

  @override
  String get routeBuilderRouteDetails => 'Részletek útvonal';

  @override
  String get routeBuilderMinutes => 'Minő';

  @override
  String get routeBuilderDistanceUnit => 'km';

  @override
  String get routeBuilderChooseSource => 'Adjon meg egy megállót a';

  @override
  String get routeBuilderLandmarksPermission =>
      'A megmentett terepjelzőkhez a Látványtér engedélyre van szükség.';

  @override
  String get routeBuilderShapeHint =>
      'Az útvonalon lévő pontok irányítják az utat. Ezek nem szállítási megállók. Az optimalizálás eltávolítja a formapontokat.';

  @override
  String get routeBuilderGeofenceHint =>
      'Használja a Geofence Center. Bizonyítsa be, hogy útközben érhető el.';

  @override
  String selectField(Object field) {
    return 'Válassz $field';
  }

  @override
  String searchField(Object field) {
    return 'Keresés $field';
  }

  @override
  String noMatchingField(Object field) {
    return 'Nem találkozunk $field';
  }

  @override
  String fieldRequired(Object field) {
    return '$field kötelező';
  }

  @override
  String get clearSelection => 'Törlés';

  @override
  String get clearSearch => 'Törlés Keresés';

  @override
  String get noResults => 'Nincs találat';

  @override
  String get select => 'Kiválasztás';

  @override
  String get unableToLoad => 'Nem tudjuk betölteni';

  @override
  String get mobileApiToken => 'API Tömeg';

  @override
  String get mobileTokenOnce =>
      'Ez a token csak egyszer jelenik meg. tárolja biztonságosan. Bárki hozzáférhet a kiválasztott API engedélyhez.';

  @override
  String get mobileSaveRecovery => 'Mentse el a helyreállítási kódokat';

  @override
  String get mobileRecoveryHelp =>
      'Minden kód egyszer működik, ha elveszíti a hitelesítőjét. Ezek helyettesítik a korábbi visszaállítási kódokat. Tartsa őket biztonságos helyen.';

  @override
  String get mobileCopiedSecurely => 'A másolatot. Ezt tartsa biztonságosan.';

  @override
  String get mobileSavedSecurely => 'Ezt biztonságosan mentettem';

  @override
  String get mobileDone => 'Kész';

  @override
  String get mobileRevokeTokenQuestion => 'API A székelyek?';

  @override
  String mobileTokenStops(Object name) {
    return '$name Azonnal leáll a munka.';
  }

  @override
  String get mobileRevoke => 'visszavonás';

  @override
  String get mobileMfa => 'Többfaktoros hitelesítés';

  @override
  String get mobileMfaOn => 'MFA Az';

  @override
  String get mobileMfaOff => 'MFA Eltűnt';

  @override
  String get mobileMfaHelp =>
      'Védje a bejelentkezést az autentikátor alkalmazással.';

  @override
  String get mobileSecuritySessions =>
      'A biztonsági változások más munkamenetekre is feliratkoznak, és érvénytelenítik a meglévő API tokent.';

  @override
  String mobileAddedDate(Object date) {
    return 'Hozzáadás $date';
  }

  @override
  String get mobileRemoveAuthenticator => 'Authenticator eltávolítása';

  @override
  String get mobileAddAuthenticator => 'Authenticator hozzáadása';

  @override
  String get mobileSetupMfa => 'A beállítások MFA';

  @override
  String mobileRecoveryRemaining(Object count) {
    return '$count használatlan visszaállítási kód';
  }

  @override
  String get mobileReplaceRecovery => 'helyreállítási kódok cseréje';

  @override
  String get mobileTurnOffMfa => 'A szünet MFA';

  @override
  String get mobileApiAccess => 'API hozzáférés';

  @override
  String get mobileApiHelp =>
      'Hozzon létre hitelesítő adatokat a fiókjával való integrációkhoz.';

  @override
  String get mobileReadWrite => 'Olvasni és írni';

  @override
  String get mobileReadOnly => 'Csak olvasni';

  @override
  String get mobileExpires => 'lejárt';

  @override
  String get mobileInactive => 'Inaktív';

  @override
  String get mobileRevokeToken => 'Visszavonás token';

  @override
  String get mobileCreateToken => 'API Térképek készítése';

  @override
  String get mobileDeleteAccount => 'Számla törlése';

  @override
  String get mobileDeleteWorkspaceHelp =>
      'Törölje fiókját és munkaterületéhez való hozzáférését, beleértve az alfelhasználókat is. Minden ülés véget ér. Ez a művelet nem törölhető az alkalmazásban.';

  @override
  String get mobileDeleteSelfHelp =>
      'Törölje a fiókját, és zárja be a munkameneteket. Ez a művelet nem törölhető az alkalmazásban.';

  @override
  String get mobileDeleteMyAccount => 'Törölje a fiókomat';

  @override
  String get mobilePasswordOnly => 'A jövőben csak a jelszavát kell használni.';

  @override
  String get mobileRecoveryReplaced =>
      'A korábbi helyreállítási kódok nem fognak működni.';

  @override
  String get mobileTokenName => 'Token név';

  @override
  String get mobileAuthenticatorName => 'Authenticator név';

  @override
  String get mobileEnterName => 'Adjon meg egy nevet.';

  @override
  String get mobileAccess => 'hozzáférés';

  @override
  String get mobileExpiresAfter => 'A lejárat után';

  @override
  String mobileDays(Object count) {
    return '$count nap';
  }

  @override
  String get mobileCurrentPassword => 'Jelenlegi jelszó';

  @override
  String get mobileEnterPassword => 'Adja meg a jelszavát.';

  @override
  String get mobileAuthenticatorOrRecovery =>
      'A hitelesítő vagy helyreállítási kód';

  @override
  String get mobileEnterVerification => 'Adja meg a hitelesítési kódot.';

  @override
  String get mobileDeleteConfirmation =>
      'Megértem, hogy a fiókom és a munkaterület hozzáférése törlődik.';

  @override
  String get mobileContinue => 'Folytatás';

  @override
  String get mobileSixDigits => 'Adja meg mind a 6 számjegyet.';

  @override
  String get mobileConnectAuthenticator => 'Csatlakoztassa a hitelesítőjét';

  @override
  String get mobileScanQrHelp =>
      'Olvassa be a QR-kódot egy másik eszközzel, vagy másolja a beállítási kulcsot a hitelesítő alkalmazásba. A beállításra 10 perc áll rendelkezésre.';

  @override
  String get mobileCopySetup => 'Kopírozás beállítás kulcs';

  @override
  String get mobileNewAuthenticatorCode => 'Új hitelesítő kód';

  @override
  String get mobileVerifying => 'Ellenőrzés…';

  @override
  String get mobileConfirm => 'Megerősítés';

  @override
  String get mobileVerifySignIn => 'Bejelentkezés megerősítése';

  @override
  String get mobileUnusedRecovery =>
      'Adja meg a fel nem használt helyreállítási kódját.';

  @override
  String get mobileAuthenticatorInstructions =>
      'Adja meg a hatjegyű kódot az autentikátor alkalmazásból.';

  @override
  String get mobileRecoveryCode => 'Helyreállítási kód';

  @override
  String get mobileAuthenticatorCode => 'Hitelesítő kód';

  @override
  String get mobileCompleteRecovery =>
      'Adja meg a teljes helyreállítási kódot.';

  @override
  String get mobileVerifyAndSignIn => 'Megerősítés és bejelentkezés';

  @override
  String get mobileUseAuthenticator => 'Használjon hitelesítő kódot';

  @override
  String get mobileUseRecovery => 'Helyreállítási kód használata';

  @override
  String get mobileBackSignIn => 'Vissza a bejelentkezéshez';

  @override
  String get mobileName => 'Név';

  @override
  String get mobileCallingCode => 'Országhívó kód';

  @override
  String get mobileMobileNumber => 'Mobilszám';

  @override
  String get mobileAddress => 'Cím';

  @override
  String get mobileCountry => 'Ország';

  @override
  String get mobileState => 'Ország / tartomány';

  @override
  String get mobileCity => 'Város';

  @override
  String get mobilePostcode => 'Postai kód';

  @override
  String get mobileChangePassword => 'Jelszó módosítása';

  @override
  String get mobileRequired => 'Ez a mező szükséges.';

  @override
  String get mobileValidEmail => 'Írjon be érvényes angol e-mail címet.';

  @override
  String get mobilePasswordSessions =>
      'A jelszó megváltoztatása minden munkamenetből kiiratkozik.';

  @override
  String get mobileNewPassword => 'Új jelszó';

  @override
  String get mobilePasswordCharacters => '6-72 angol karaktert használjon.';

  @override
  String get mobileDifferentPassword => 'Válasszon egy másik jelszót.';

  @override
  String get mobileConfirmPassword => 'Megerősítés Új jelszó';

  @override
  String get mobilePasswordMismatch => 'A jelszavak nem egyeznek meg.';

  @override
  String get mobileChangesSaved => 'Változás mentett';

  @override
  String get mobileLanguageCodeHelp =>
      'Írjon be egy nyelvi kódot, például en vagy hi.';

  @override
  String get mobileReload => 'Újraélesztés';

  @override
  String get mobileEnterYourName => 'Adja meg a nevét.';

  @override
  String get mobileEnterCallingCode => 'Adja meg a hívó kódot.';

  @override
  String get mobileValidMobile => 'Adjon meg érvényes mobiltelefonszámot.';

  @override
  String get mobileSaveProfile => 'Mentse a profilját';

  @override
  String get mobileDisplayPreferences => 'Előnyben részesített megjelenítés';

  @override
  String get mobileDateFormat => 'Dátumformátum';

  @override
  String get mobileTimeFormat => 'Időformátum';

  @override
  String get mobileDistanceUnit => 'Távolsági egység';

  @override
  String get mobileTextDirection => 'Szövegirány';

  @override
  String get mobileTimeOffset => 'Időzóna offset';

  @override
  String get mobileLanguageCode => 'Nyelvi kód';

  @override
  String get mobileSavePreferences => 'Mentse a preferenciákat';

  @override
  String get mobileProofAccountChanged =>
      'A számla hozzáférése megváltozott. Nyissa meg újra ezt az utazási bizonyítékot.';

  @override
  String get mobileActivity => 'tevékenység';

  @override
  String get mobileAllStatuses => 'Minden státusz';

  @override
  String get mobileApproximateRoute =>
      'Közelítődő stop szekvencia • számozott stops';

  @override
  String get mobileAttention => 'Figyelem';

  @override
  String get mobileChooseRoute => 'Válassz egy utat';

  @override
  String get mobileValidSchedule => 'Válasszon egy érvényes menetrendet.';

  @override
  String get mobileValidStartTime =>
      'Válasszon ki egy érvényes kezdő időpontot.';

  @override
  String get mobileChooseVehicle => 'Válasszon járművet';

  @override
  String get mobileChooseVehicleRoute => 'Válasszon járművet és útvonalat.';

  @override
  String get mobileChooseEligibleVehicle => 'Válasszon jogosult járművet';

  @override
  String get mobileEndDateAfterStart =>
      'Válasszon ki egy befejező dátumot a kezdési dátumon vagy azt követően.';

  @override
  String get mobileChooseWeekday => 'Válasszon legalább egy napot.';

  @override
  String get mobileChooseDate => 'Válasszon dátumot';

  @override
  String get mobileChooseDateRange => 'Válasszon dátumot';

  @override
  String get mobileChooseDay => 'Válassza ki a napot';

  @override
  String get mobileMultiDayHelp =>
      'Válassza ki a kezdő és befejező dátumot és időt egy többnapos utazáshoz.';

  @override
  String get mobileFutureDate =>
      'Válasszon egy mai vagy egy későbbi időpontot.';

  @override
  String get mobileCompleted => 'Befejezve';

  @override
  String get mobileCompletionAfterStart =>
      'A befejezés a kezdet után történik.';

  @override
  String get mobileCreateRouteFirst =>
      'Tervezzen egy útvonalat, hogy elkezdje a tervezést.';

  @override
  String get mobileCreateSchedule => 'Tervezze meg';

  @override
  String get mobileCreateTrip => 'Trip létrehozása';

  @override
  String get mobileDeleteSchedule => 'Eltávolítsa a menetrendet';

  @override
  String get mobileDiscardChanges => 'Változás elutasítása';

  @override
  String get mobileDiscardTrip => 'A változás útja?';

  @override
  String get mobileEditRecurring => 'Edit ismétlődő ütemterv';

  @override
  String get mobileEditSchedule => 'Edit menetrend';

  @override
  String get mobileEndDate => 'Végső dátum';

  @override
  String get mobileEndSchedule => 'Végleges ütemterv';

  @override
  String get mobileEndTime => 'End Idő';

  @override
  String get mobileEndTimeAfterStart =>
      'A befejezésnek későbbi időpontnak kell lennie, mint a kezdeti idő.';

  @override
  String get mobileEndsOptional => 'Véget ér (opcionális)';

  @override
  String get mobileTripTitleLength =>
      'Adjon meg egy 2 és 120 karakter közötti címet.';

  @override
  String get mobileAtLeastTwo => 'Adjon meg legalább 2 karaktert';

  @override
  String get mobileAtLeastThree => 'Adjon meg legalább 3 karaktert';

  @override
  String get mobileExpandRoute => 'Továbbfejlesztett útvonal térkép';

  @override
  String get mobileFitRoute => 'Jó út';

  @override
  String get mobileNoGpsPlanning =>
      'GPS nem kapcsolódik hozzá. Az utazás megtervezhető, de az élő követés nem lesz elérhető.';

  @override
  String get mobileKeepEditing => 'Folytatjuk a szerkesztést';

  @override
  String get mobileKeepSchedule => 'Tartsa a menetrendet';

  @override
  String get mobileLastKnownPosition => 'Az utolsó ismert jármű pozíciója';

  @override
  String get mobileLatestStart => 'Legutóbbi indítási idő';

  @override
  String get mobileNextMonth => 'Jövő hónap';

  @override
  String get mobileNoEligible => 'Nem áll rendelkezésre jogosult jármű.';

  @override
  String get mobileNoEligibleHelp =>
      'Nem áll rendelkezésre jogosult jármű. Az aktív járművezetőt egy aktív járműhöz kell rendelni a tervezés előtt.';

  @override
  String get mobileNoRecordsView => 'Nincs rekord ehhez a nézethez.';

  @override
  String get mobileNoRouteGps =>
      'Nincs útvonal vagy GPS koordináta elérhető erre az utazásra.';

  @override
  String get mobileStopsWithoutGeometry =>
      'Részletesebben A nem elérhető útvonal geometria';

  @override
  String get mobilePause => 'Szünet';

  @override
  String get mobilePlanTrip => 'Trip terv';

  @override
  String get mobilePlannedNumbered => 'Tervezett útvonal • számozott megállók';

  @override
  String get mobilePreviousMonth => 'Előző hónap';

  @override
  String get mobileReasonRemark => 'Értékelés / Reason';

  @override
  String get mobileRecurring => 'ismétlődő';

  @override
  String get mobileRecurringSchedule => 'Ismétlődő ütemterv';

  @override
  String get mobileRecurringActions => 'Folyamatos ütemterv-beállítások';

  @override
  String get mobileRefreshPlanning => 'Frissítés tervezési lehetőségek';

  @override
  String get mobileRefreshSchedule =>
      'Frissítse meg ezt a menetrendet, mielőtt szerkeszti.';

  @override
  String get mobileRemarkOptional => 'Megjegyzés (opcionális)';

  @override
  String get mobileRemoveEndDate => 'Végső dátum eltávolítása';

  @override
  String get mobileRepeatOn => 'Ismételjük meg';

  @override
  String get mobileResume => 'Összefoglaló';

  @override
  String get mobileRoute => 'Útvonal';

  @override
  String get mobileRunning => 'Mozgásban';

  @override
  String get mobileSaveShareProof => 'Save or share bizonyíték';

  @override
  String get mobileSaveSchedule => 'Mentse a menetrendet';

  @override
  String get mobileSchedule => 'ütemterv';

  @override
  String get mobileScheduleSaved => 'Mentett menetrend';

  @override
  String get mobileSearchRoutes => 'Keresés útvonalak';

  @override
  String get mobileSearchVehicleDriver => 'Keresés jármű, lemez vagy sofőr';

  @override
  String get mobileSkipDates => 'Skip dátumok (opcionális)';

  @override
  String get mobileSkipDatesRange =>
      'A dátumok a menetrend határidőn belül kell lennie.';

  @override
  String get mobileStartTime => 'Indítás Idő';

  @override
  String get mobileStarts => 'Kezdőlap';

  @override
  String get mobileStatus => 'Állapot';

  @override
  String get mobileSubmittedProofs => 'Bemutatott bizonyítékok';

  @override
  String get mobileAnyTimeDay =>
      'A sofőr a kiválasztott napon bármikor indulhat.';

  @override
  String get mobileStartWindowHelp =>
      'A sofőr az idő ablakán belül elindulhat. Az ablak vége nem az utazás befejezésének ideje.';

  @override
  String get mobileRequestFailed =>
      'A kérelmet nem lehetett teljesíteni. Kérjük, frissítsen és próbálkozzon újra.';

  @override
  String get mobileRouteUnavailable =>
      'A mentett útvonal nem elérhető a tervezéshez. Frissítse az útvonalakat, és próbálja meg újra.';

  @override
  String get mobileAccountTimeHelp =>
      'Az utazás a számla időzónájában meghatározott időpontban kezdődik.';

  @override
  String get mobilePdfPreviewFailed =>
      'PDF nem lehetett előzetesen megnézni. Mentés vagy megosztás segítségével nyithatja meg egy másik alkalmazásban.';

  @override
  String get mobileImagePreviewFailed =>
      'Ezt a képet nem lehetett előre megnézni. Mentés vagy megosztás segítségével nyithatja meg egy másik alkalmazásban.';

  @override
  String get mobileToday => 'Ma';

  @override
  String get mobileTripCreated => 'Trip létrehozása';

  @override
  String get mobileTripDetails => 'Trip részletek';

  @override
  String get mobileTripRoute => 'Trip út';

  @override
  String get mobileTripTitle => 'Trip cím';

  @override
  String get mobileProofShareFailed =>
      'Ezt a bizonyítékot nem tudjuk megosztani. Kérjük próbálja meg újra!';

  @override
  String get mobileUnavailableVehicles => 'Elérhetetlen járművek';

  @override
  String get mobileMaxSkipDates => '100 skip dátumnál több';

  @override
  String get mobileRemarkLength =>
      'A megjegyzéshez legfeljebb 600 karaktert használjon.';

  @override
  String get mobileValidDates =>
      'A dátumok érvényes használata a YYY-MM-DD formátumban';

  @override
  String get mobileVehicleGpsPosition => 'GPS jármű';

  @override
  String get mobileVehicleDriver => 'Jármű és sofőr';

  @override
  String get mobileVehicleRoute => 'Jármű és útvonal';

  @override
  String get mobileViewTrip => 'Látnivalók Trip';

  @override
  String get mobileDatesPerLine => 'YYYY-MM-DD, egy dátum a sorban';

  @override
  String get mobileDiscardPlanningHelp =>
      'A nem mentett tervezési változások elvesznek. A megmentett útvonalak továbbra is rendelkezésre állnak.';

  @override
  String mobileTimesTimezone(Object timezone) {
    return 'Időzítés $timezone';
  }

  @override
  String mobileStopsCount(Object count) {
    return '$count megálló';
  }

  @override
  String mobileTripsCount(Object count) {
    return '$count Tovább';
  }

  @override
  String mobileLoadMoreCount(Object loaded, Object total) {
    return 'Tovább olvasom ($loaded / $total)';
  }

  @override
  String mobileScheduledDate(Object date) {
    return 'Összes látogatás: $date';
  }

  @override
  String mobileEndsDate(Object date) {
    return 'Végül: $date';
  }

  @override
  String mobileNextDate(Object date) {
    return 'Következő: $date';
  }

  @override
  String mobileGpsStatus(Object status) {
    return 'Autószoba: GPS $status';
  }

  @override
  String mobileLastPosition(Object date) {
    return 'Utolsó hely: $date';
  }

  @override
  String mobileActualDistance(Object distance) {
    return 'Aktuális távolság: $distance km';
  }

  @override
  String mobileTripScore(Object value) {
    return 'A pályázat eredménye: $value';
  }

  @override
  String mobileStopsProgress(Object completed, Object total) {
    return '$completed/$total állomás';
  }

  @override
  String mobileScheduleAction(Object action) {
    return '$action A megismételt programok.';
  }

  @override
  String get dateRangeSelect => 'Válassza ki: Dátumtartomány';

  @override
  String get dateRangeChoose => 'Válasszon dátumot Range';

  @override
  String get dateTimeRangeChoose => 'Válassza ki a dátum és időtartam';

  @override
  String get dateRangeFrom => 'Ettől';

  @override
  String get dateRangeTo => 'Eddig';

  @override
  String get dateRangeSelected => 'Válogatott tartomány';

  @override
  String get dateRangeStartTime => 'Indítás Idő';

  @override
  String get dateRangeEndTime => 'End Idő';

  @override
  String get dateRangeSelectStartTime => 'Válassza ki a kezdő időpontot';

  @override
  String get dateRangeSelectEndTime => 'Válasszon ki egy végső időt';

  @override
  String get dateRangeInvalidTime =>
      'A befejezés időpontja a kezdeti idő után kell lennie.';

  @override
  String get dateRangeCustom => 'Kód';

  @override
  String get dateRangeLastHour => 'Utolsó órája';

  @override
  String get dateRangeLast3Hours => 'Az elmúlt 3 órában';

  @override
  String get dateRangeLast6Hours => 'Az elmúlt 6 órában';

  @override
  String get dateRangeLast12Hours => 'Az elmúlt 12 órában';

  @override
  String get dateRangeLast24Hours => 'Az elmúlt 24 órában';

  @override
  String get dateRangeToday => 'Ma';

  @override
  String get dateRangeYesterday => 'Tegnap';

  @override
  String get dateRangeThisWeek => 'Ezen a héten';

  @override
  String get dateRangeLastWeek => 'A múlt héten';

  @override
  String get dateRangeLast7Days => 'Az elmúlt 7 nap';

  @override
  String get dateRangeLast30Days => 'Az elmúlt 30 nap';

  @override
  String get apply => 'Alkalmaz';

  @override
  String get calendarToday => 'Ma';

  @override
  String get calendarPreviousMonth => 'Előző hónap';

  @override
  String get calendarNextMonth => 'Jövő hónap';

  @override
  String get calendarExpiry => 'Expirál';

  @override
  String get legacyUi869d62ddcd => ' A gombot engedélyezze.';

  @override
  String get legacyUi7f4f41c8c3 => '#RRGGBB';

  @override
  String get legacyUi9515360684 => '+ Új eszközök hozzáadása';

  @override
  String get legacyUi6116c134de => '+ Új terv készítése';

  @override
  String get legacyUic10e9a1c41 => '+ Új felhasználó létrehozása';

  @override
  String get legacyUi5e9a7040e4 => '2 számjegy';

  @override
  String get legacyUia0483eec37 => '3 számjegy';

  @override
  String get legacyUi3994dbd48e => '6–35 karakter';

  @override
  String get legacyUi250e268e83 => '7 - 15 számjegy';

  @override
  String get legacyUie69a9a5ee9 => '7 napos használat';

  @override
  String get legacyUib8cee60c75 =>
      'Az alfelhasználó csak a fiókjához elérhető funkciókat és jelentéseket használhatja. A beállítások és a fiókbiztonság továbbra is elérhető.';

  @override
  String get legacyUif0ee13e963 => 'Korlátozott hozzáférés';

  @override
  String get legacyUi6e702cb4e0 => 'Számla állapot';

  @override
  String get legacyUi6d6eba9279 => 'Számla hozzáférés';

  @override
  String get legacyUi82cf8a5fc7 => 'Számla beállítások';

  @override
  String get legacyUi9beb96dac8 => 'elismerés';

  @override
  String get legacyUibf539b1d10 => 'Acme Logistics Pvt. Ltd.';

  @override
  String get legacyUic3cd636a58 => 'Műveletek';

  @override
  String get legacyUia733b809d2 => 'Aktív';

  @override
  String get legacyUi15cf579b89 => 'Aktív időtartam';

  @override
  String get legacyUifaa171bc07 => 'Aktív Jármű';

  @override
  String get legacyUibde34d0278 => 'Aktív Állapot';

  @override
  String get legacyUi14c5b09cd4 => 'Részletes tevékenység';

  @override
  String get legacyUifbed23bc25 => 'Tevékenységi naplók';

  @override
  String get legacyUie35effbf63 => 'Tevékenység dátumok Range';

  @override
  String get legacyUicbd19b5c39 => 'színész';

  @override
  String get legacyUi7980ca2475 => 'Felhasználó színész';

  @override
  String get legacyUi4ac5084db4 => 'A készülék vagy a SIM';

  @override
  String get legacyUiaa752d14b8 => 'Sofőr hozzáadása';

  @override
  String get legacyUi224f2486e6 => 'Inventarizálás hozzáadása';

  @override
  String get legacyUi1836b111cd => 'Meta Row hozzáadása';

  @override
  String get legacyUi31dd5bb29e => 'Hozzon létre új csapatot';

  @override
  String get legacyUi47b2149c9c => 'Adjon meg tervet';

  @override
  String get legacyUic08d1e9d3f => 'Adja meg a szenzort';

  @override
  String get legacyUi12071f1c87 =>
      'Hozzáad egy új tervet, vagy módosítsa a keresést.';

  @override
  String get legacyUic0c181937e => 'Hozzáadjuk a tulajdonságokat';

  @override
  String get legacyUi5367d642e2 => 'Hozzáadunk hiteleket';

  @override
  String get legacyUi1fa55e4562 => 'Metadata row hozzáadása';

  @override
  String get legacyUi7be087b7a7 => 'Adjon bizonyítékot';

  @override
  String get legacyUib68734c259 => 'hozzáadása';

  @override
  String get legacyUi41b5f2e6ae => 'További jegyzetek';

  @override
  String get legacyUid5e920a5cb => 'Címvonal';

  @override
  String get legacyUi7748043229 => 'Cím és földrajzi részletek.';

  @override
  String get legacyUi4faa35048a => 'Admin login kérés teljes.';

  @override
  String get legacyUi1eda23758b => 'adminisztrátor';

  @override
  String get legacyUi3df513225f => 'adminisztrátor létrehozása érdekében.';

  @override
  String get legacyUif981236722 => 'érintett járművek';

  @override
  String get legacyUib7fb586ff2 => 'Repülőtér';

  @override
  String get legacyUi25f8c55de8 => 'riasztás';

  @override
  String get legacyUib5faca3a78 => 'Riasztási típus';

  @override
  String get legacyUic03d80790d => 'Mindenki elismer';

  @override
  String get legacyUi0b313a76be => 'Minden ország';

  @override
  String get legacyUiffeed47b5a => 'Minden szolgáltató';

  @override
  String get legacyUi4745c5dce5 => 'Minden időben';

  @override
  String get legacyUieb672cb3ba => 'Minden típus';

  @override
  String get legacyUib4f25a1426 => 'Minden felhasználó';

  @override
  String get legacyUidd9eb32418 => 'Összes Járművek';

  @override
  String get legacyUi060be00f4f => 'Minden kategóriában';

  @override
  String get legacyUi0aaede0bb1 => 'Minden értesítés olvashatóvá van jelölve.';

  @override
  String get legacyUi30c8a0fc9c => 'Minden típus';

  @override
  String get legacyUice832d9b31 => 'Minden felhasználó';

  @override
  String get legacyUie512a2f10a => 'Történelem engedélyezése';

  @override
  String get legacyUif8f993b052 =>
      'A történelmi útvonalhoz való hozzáférés engedélyezése.';

  @override
  String get legacyUi1ffee134b1 =>
      'A látogatóknak lehetővé kell tenni, hogy bejelentkezzenek egy demo munkaterületre.';

  @override
  String get legacyUie5d30dc481 => 'Megengedett tartomány: 10–300';

  @override
  String get legacyUi22786d42cc => 'Magasság';

  @override
  String get legacyUi43dc8532f7 => 'összeg';

  @override
  String get legacyUi76aa32f207 => 'összeg *';

  @override
  String get legacyUia01154a861 => 'A túlzott összeg';

  @override
  String get legacyUi7d66157b06 =>
      'Az összegnek a 0,01 és 9999999.99 között kell lennie';

  @override
  String get legacyUib34440b2cd => 'A túlzott mennyiség';

  @override
  String get legacyUib757c50159 => 'Az összeg támogatja a 2 decimális helyet';

  @override
  String get legacyUic8c3ba95bb =>
      'Az Analytics megjelenik, amikor a kifizetések rendelkezésre állnak.';

  @override
  String get legacyUif6c665f4fe =>
      'Az Analytics megjelenik, ha a tranzakciók rendelkezésre állnak.';

  @override
  String get legacyUi6b2a78a8f7 => 'Alkalmaz Szűrők';

  @override
  String get legacyUi2444928438 => 'Megosztás';

  @override
  String get legacyUi561f6317fe => 'Vezető kijelölése';

  @override
  String get legacyUi3d2183f9ae => 'A kiválasztott feladatok';

  @override
  String get legacyUi5e97289597 => 'Felhasználói hozzárendelések';

  @override
  String get legacyUib8db201262 => 'Járművek kiosztása';

  @override
  String get legacyUi20b5675c39 => 'Járművek kiosztása';

  @override
  String get legacyUic403a13c66 =>
      'Egy vagy több járművet rendeljen hozzá ehhez az alfelhasználóhoz.';

  @override
  String get legacyUie12261bf18 =>
      'A felhasználók hozzárendelése ennek a vezetőnek.';

  @override
  String get legacyUi41c90cdeef => 'A felhasználók hozzárendelése a járműhöz.';

  @override
  String get legacyUi32265d6dad =>
      'A járművek kijelölése az alapvető értesítések konfigurálására.';

  @override
  String get legacyUi117326ffd2 =>
      'A járművek kijelölése az időtartam-értesítések konfigurálására.';

  @override
  String get legacyUi74dfd6593f =>
      'A járművek kijelölése a geofence értesítések konfigurálására.';

  @override
  String get legacyUi8c6586176a =>
      'A járművek kijelölése a túlgyors értesítések konfigurálására.';

  @override
  String get legacyUi086854873d =>
      'A járművek kijelölése az útvonal-értesítések konfigurálására.';

  @override
  String get legacyUie24e824b68 => 'Elosztott';

  @override
  String get legacyUie94ba984c3 => 'Elosztott járművek';

  @override
  String get legacyUie55df441e8 => 'Megosztás';

  @override
  String get legacyUi0c686b74d7 =>
      'Legalább 5 karakter. A változásokat ellenőrizzük.';

  @override
  String get legacyUi1afff0157c => 'Ajtó';

  @override
  String get legacyUi0c431f4969 => 'Fájl melléklete';

  @override
  String get legacyUi137135dbf6 => 'Fájlok csatolása';

  @override
  String get legacyUi2286866966 => 'URL A megrendelés nem áll rendelkezésre.';

  @override
  String get legacyUib6b6277691 => 'A csatlakozási út nem áll rendelkezésre.';

  @override
  String get legacyUi1b30607d41 =>
      'A kulcsok egyedi tulajdonságokkal rendelkeznek.';

  @override
  String get legacyUia6652617f2 => 'Attribútumok';

  @override
  String get legacyUi7c62a14244 => 'elérhetőség';

  @override
  String get legacyUicdc93143c6 => 'Avg';

  @override
  String get legacyUib1ff8731de => 'Avg Sebesség';

  @override
  String get legacyUi3e6e9b59e4 => 'Backend tokenek';

  @override
  String get legacyUib15950ccc9 => 'Backend tokenek';

  @override
  String get legacyUief5c48114b => 'Ellenőrzött háttér';

  @override
  String get legacyUidd96994d01 => 'Backup';

  @override
  String get legacyUi775fe0e609 => 'Backup / Adatmegőrzés';

  @override
  String get legacyUi17ef50d8f8 => 'Bankátviteli átutalás';

  @override
  String get legacyUi1007a1a728 => 'Bank ref / UTR / tranzakciós azonosító';

  @override
  String get legacyUi5be1ae92e8 => 'Bankátviteli jegy / UTR / tranzakciós ref';

  @override
  String get legacyUi6b57349e97 => 'URL Bázisállomás';

  @override
  String get legacyUiaa2c96dacf => 'Alapvető';

  @override
  String get legacyUic73c27be48 => 'A vezetői login alapvető fiókjogosultsága.';

  @override
  String get legacyUi904d23cb6a => 'Az új jármű azonosítása.';

  @override
  String get legacyUi99613c74ce => 'Blokkolva';

  @override
  String get legacyUi584522b903 => 'Márka és kapcsolattartási adatok';

  @override
  String get legacyUibfc8921ede => 'Színes márka';

  @override
  String get legacyUi54a2cf5e63 => 'böngésző';

  @override
  String get legacyUi73e0b16797 =>
      'A böngésző ikonja Tab. ICO, PNG vagy SVG. Max 2 MB.';

  @override
  String get legacyUicfadbd7a57 => 'A';

  @override
  String get legacyUi42878ce3fa => 'CPU használata';

  @override
  String get legacyUi37efa8a990 => 'Kávézó';

  @override
  String get legacyUi26b937c51d => 'Visszavonja a megújítási kérelmet?';

  @override
  String get legacyUi84837a2168 => 'A kérés törlése';

  @override
  String get legacyUi2738a0a1db =>
      'Nem lehet a parancsokat a jármű részletei nélkül betölteni.';

  @override
  String get legacyUi4d4ce73b15 => 'Kártya';

  @override
  String get legacyUi758ec54e43 => 'készpénz';

  @override
  String get legacyUi6ccb60071b => 'Kategóriák';

  @override
  String get legacyUi49289db43e => 'Jelszó változtatása';

  @override
  String get legacyUi6fc0529f2d => 'Változó státusz';

  @override
  String get legacyUica5df1dad1 => 'Válassza ki a dátum időtartamát';

  @override
  String get legacyUid2174d8075 => 'Válassza ki a Replay Range';

  @override
  String get legacyUi66542fe55c =>
      'Válasszon egy tervet, a regisztráció dátumát és az 5–500 karakterből álló okot.';

  @override
  String get legacyUi7db804aa37 =>
      'Válassza ki a járműveket, a lejárati időt és a megosztási lehetőségeket.';

  @override
  String get legacyUi037c5eba86 => 'Város (optional)';

  @override
  String get legacyUief153831d1 => 'Város kötelező';

  @override
  String get legacyUi8da6bb0466 => 'Tisztítás befejeződött';

  @override
  String get legacyUi381c4bf1d4 => 'Tiszta szűrők';

  @override
  String get legacyUicdb64ef80e => 'Tiszta dátumok';

  @override
  String get legacyUid3c69afc35 => 'Tiszta dátumok';

  @override
  String get legacyUi1bf7452cd6 => 'Tiszta expozíció';

  @override
  String get legacyUi40b66a41b8 => 'Tiszta lejárati dátum';

  @override
  String get legacyUi92e60a4db3 => 'Törlés Visszajátszás';

  @override
  String get legacyUi53dde4f2c0 =>
      'Az ügyfél bevétele a kifizetések rögzítését követően jelenik meg.';

  @override
  String get legacyUide4e7f6fad => 'Záró szekrény';

  @override
  String get legacyUi3dc631324c => 'Közel térkép';

  @override
  String get legacyUid75dc68bbd => 'klaszter';

  @override
  String get legacyUiadac69379a => 'Kód';

  @override
  String get legacyUiea6ac41a6a => 'Kód szükséges.';

  @override
  String get legacyUi5b0f7590d0 => 'Gyűjtött';

  @override
  String get legacyUi8901895fb1 => 'parancsnokság';

  @override
  String get legacyUif7e08456d0 => 'Részletek parancsnoki';

  @override
  String get legacyUi6c4cb3de03 => 'A parancsolat szöveg';

  @override
  String get legacyUibfed234d46 => 'Rendelkezésre nem áll';

  @override
  String get legacyUi45e5f3f72e => 'parancsok';

  @override
  String get legacyUi7a1994999d => 'társaság';

  @override
  String get legacyUi8599f5cc48 => 'Cégnév';

  @override
  String get legacyUi1e5f7dc45c => 'Cégnév';

  @override
  String get legacyUib55887f633 => 'Cégünk frissítette';

  @override
  String get legacyUi657063c67c => 'Cégünk frissítette';

  @override
  String get legacyUif1ab0a6f4e => 'teljes kézi';

  @override
  String get legacyUif14ebb39ce => 'Config verzió';

  @override
  String get legacyUi755bea99c0 => 'Config frissítés';

  @override
  String get legacyUic69463a5a9 =>
      'A kiszállított levelek küldésének beállítása.';

  @override
  String get legacyUic2d404cb7b => 'Jelszó megerősítése';

  @override
  String get legacyUiea3723a45c => 'Megerősített hozzáférés';

  @override
  String get legacyUi4a7c565d4c => 'Jelszó megerősítése';

  @override
  String get legacyUi5febc18b54 => 'Megerősítse a fizetést';

  @override
  String get legacyUi05a7fffae1 => 'A befizetést megerősítő';

  @override
  String get legacyUi90d96c7cec => 'Megerősítő mondat';

  @override
  String get legacyUic2f9b7b489 => 'Kapcsolatban';

  @override
  String get legacyUib37456c453 => 'Kapcsolatfelvétel';

  @override
  String get legacyUicc11b3a28f => 'kontextus';

  @override
  String get legacyUi3cf29aa7f5 => 'Folyamatos idegesség';

  @override
  String get legacyUic352b92e1f => 'Folyamatos futás';

  @override
  String get legacyUi347d3dbf17 => 'Folyamatos megállás';

  @override
  String get legacyUi49fdb038f4 => 'Ellenőrizze, hogy a nézők mit láthatnak.';

  @override
  String get legacyUi02c6c04dec => 'Kópiás KML';

  @override
  String get legacyUi44fe06869f => 'Kopírozás header';

  @override
  String get legacyUi3a9d77c901 => 'Nem tudott megnyitni URL';

  @override
  String get legacyUi0c09a7eccc => 'Nem tudott megnyitni a kötődés.';

  @override
  String get legacyUif2344997aa => 'Nem tudta megnyitni a dokumentumot.';

  @override
  String get legacyUi2209ab63ce => 'Nem tudta megnyitni a fájlt.';

  @override
  String get legacyUi5905ce4109 => 'Nem tudta megnyitni a fájlt. Link másolva';

  @override
  String get legacyUi9b09f53bdd => 'Nem tudtam megnyitni a linket.';

  @override
  String get legacyUi72be0e8616 => 'Nem tudta kivenni a fájlt';

  @override
  String get legacyUi76e835f8c3 => 'Nem tudta megvenni a fájlt.';

  @override
  String get legacyUiaef46d6729 => 'Nem tudta elolvasni a kiválasztott fájlt';

  @override
  String get legacyUi280c98ccef => 'Országos szűrő';

  @override
  String get legacyUi1c9a9315c9 => 'Ország kötelező';

  @override
  String get legacyUid82b56cad9 => 'Irány';

  @override
  String get legacyUi6e157c5da4 => 'Létrehozás';

  @override
  String get legacyUi318d1da4e0 => 'Admin létrehozása';

  @override
  String get legacyUi0a62dd4d37 => 'Sofőr létrehozása';

  @override
  String get legacyUie3429ab78d => 'Geofence létrehozása';

  @override
  String get legacyUidb7c457634 => 'Teremtés POI';

  @override
  String get legacyUicdd060d443 => 'Árak tervezése';

  @override
  String get legacyUi5d16c5ffd7 => 'Alkalmazó létrehozása';

  @override
  String get legacyUiafe9a7ae15 => 'Készítsen jegyet';

  @override
  String get legacyUib25c91fe61 => 'Felhasználó létrehozása';

  @override
  String get legacyUi705b0946b2 => 'Jármű létrehozása';

  @override
  String get legacyUi22a6b9d964 =>
      'Hozzon létre egy webes alkalmazásból származó dashboardot, hogy megtekinthesse azt itt.';

  @override
  String get legacyUi769479a4d5 =>
      'Hozzon létre nyilvános linket az élő járműkövetés megosztásához.';

  @override
  String get legacyUi50aab1f7b5 => 'Készítsen egy érzékelőt erre a járműre.';

  @override
  String get legacyUi0d2cd08b59 => 'Adminisztrátor létrehozása';

  @override
  String get legacyUi6f876ff9c0 =>
      'Exportálás előtt legalább egy elemet hozzon létre.';

  @override
  String get legacyUic42adee4d7 =>
      'Készítsen készüléket anélkül, hogy elhagyná ezt a formát';

  @override
  String get legacyUiaba922c9b5 => 'Sofőr létrehozása';

  @override
  String get legacyUi6efd8652f4 =>
      'Hozzon létre vezetőket, kezelje a kijelölt járműveket, dokumentumokat és a vezetői tevékenységet.';

  @override
  String get legacyUiba98384ac3 =>
      'Geofence értesítések konfigurálása érdekében hozzon létre geofenceket.';

  @override
  String get legacyUif7b868f7d4 =>
      'Érdekességek létrehozása kategóriával, ikonokkal, színekkel és tolerancia-tartományokkal.';

  @override
  String get legacyUie42ed33e33 =>
      'Hozzon létre egy ártervet anélkül, hogy elhagyná ezt a formát';

  @override
  String get legacyUie40f966076 =>
      'Útvonalak manuálisan vagy a forrásból és célállomásból történő létrehozása, ahol támogatott.';

  @override
  String get legacyUi567e040ce2 =>
      'Útvonal létrehozása útvonal eltérés értesítések konfigurálására.';

  @override
  String get legacyUica09bbf34d =>
      'Alhasználók létrehozása és ellenőrzése, hogy mely járművek férhetnek hozzá.';

  @override
  String get legacyUi3afcbed7e6 => 'Készítsen jegyet';

  @override
  String get legacyUibdbcfa0af0 => 'Felhasználó létrehozása';

  @override
  String get legacyUie7358de58e =>
      'Felhasználó létrehozása anélkül, hogy elhagyná ezt a jármű formanyomtatványt';

  @override
  String get legacyUi505a950fbb => 'Autó létrehozása';

  @override
  String get legacyUi1ef0c932b3 =>
      'Hozza létre az első vezetőjét a feladatok elindításához.';

  @override
  String get legacyUi7d3ca14313 =>
      'Hozza létre az első geofence-t a működési határok meghatározásához.';

  @override
  String get legacyUi60a39e1fde =>
      'Hozza létre az első helyet a működési pontok nyomon követéséhez.';

  @override
  String get legacyUi4fbf4f09cd =>
      'Hozza létre az első alfelhasználót a kiválasztott hozzáférés megosztásához.';

  @override
  String get legacyUiaccf40c89b => 'létrehozott';

  @override
  String get legacyUia5682ef199 => 'Megalakultak a : ';

  @override
  String get legacyUi5db1542e68 => 'létrehozott a';

  @override
  String get legacyUif1c69716be => 'létrehozott at';

  @override
  String get legacyUidd097a2297 => 'hitelesítő';

  @override
  String get legacyUi9f58b9e39b =>
      'A rendszer adminisztrátorai a OpenVTS-as számot használják.';

  @override
  String get legacyUiec535bab6f =>
      'A felhasználó által használt hitelesítő adatok a OpenVTS.';

  @override
  String get legacyUi8a45d339a6 => 'hitel';

  @override
  String get legacyUic3dc6e3ef9 =>
      'A hitel, a fizetési vagy számlázási frissítések itt jelennek meg.';

  @override
  String get legacyUibfac50d642 => 'hitelek';

  @override
  String get legacyUie070de2244 => 'Valuták';

  @override
  String get legacyUiea4b114ac6 => 'Jelenlegi állam';

  @override
  String get legacyUieeed986410 => 'Jelenlegi hitelek';

  @override
  String get legacyUibe1ac4e322 => 'Jelenlegi lépés';

  @override
  String get legacyUi9c378938cd => 'Custom parancsnokság';

  @override
  String get legacyUi28be3fd018 => 'Custom domain név';

  @override
  String get legacyUif130609dfc => 'Custom tartomány';

  @override
  String get legacyUia9d9e61bf2 => 'Egyéni kategóriák (pl. „eladó”)';

  @override
  String get legacyUi0354c8896b => 'Custom domain név';

  @override
  String get legacyUi3a55eba66f => 'Custom domain és brand szín.';

  @override
  String get legacyUi9f1d0368da => 'Ügyfél Expiry';

  @override
  String get legacyUi1588fe44aa => 'Ügyfél lejárati dátum';

  @override
  String get legacyUib13a49701d => 'Ügyfél megújítási kérelmek';

  @override
  String get legacyUi0c919bd08d => 'Ügyfélszolgálat lejár';

  @override
  String get legacyUidce04fd315 => 'Custom…';

  @override
  String get legacyUi118de3988f => 'vágás';

  @override
  String get legacyUi5c487cb2d8 =>
      'Napi bevételi pontok nem állnak rendelkezésre ebben a tartományban.';

  @override
  String get legacyUi99c0019cc6 => 'Sötét logó';

  @override
  String get legacyUia167278399 => 'Dark Logo frissítés';

  @override
  String get legacyUi2b197ef6be =>
      'Az adatbázis és az élő telemetria naplók itt jelennek meg.';

  @override
  String get legacyUi6bb4b674b3 => 'Dátumtartomány';

  @override
  String get legacyUie3d06ca6a1 => 'Időtartomány dátum';

  @override
  String get legacyUic65ea4ae01 => 'Dátumtartomány';

  @override
  String get legacyUi853aab7f56 => 'Dátum / Idő';

  @override
  String get legacyUi842b7b5d71 => 'dátumok';

  @override
  String get legacyUi987b9ced08 => 'Napok';

  @override
  String get legacyUi82c29dd5fa => 'Éjszakai / nappali összehasonlítás';

  @override
  String get legacyUibfb1ba6e3e => 'Éjszakai / nappali tartomány';

  @override
  String get legacyUicf558941e0 => 'adósság';

  @override
  String get legacyUibb3cec5175 => 'Deduct hitelek';

  @override
  String get legacyUi6bccca646f => 'dedukció';

  @override
  String get legacyUi1dcab135ef => 'Dédár';

  @override
  String get legacyUi15462a4954 => 'Duplikált események elkerülése';

  @override
  String get legacyUi6184deb041 => 'Default terv';

  @override
  String get legacyUiee1b9a9f23 => 'Számla törlése';

  @override
  String get legacyUie81c14c990 => 'Sofőr törlése';

  @override
  String get legacyUi749f8e14e3 => 'Használati utasítások törlése';

  @override
  String get legacyUi0a0a90f6c5 => 'Használati utasítás';

  @override
  String get legacyUi4bcd1233a1 => 'Admin eltávolítása';

  @override
  String get legacyUi6fd38c1fb9 => 'Eltávolítás adminisztrátor';

  @override
  String get legacyUie8df0b7902 => 'Dokumentum törlése?';

  @override
  String get legacyUi4ecae3e148 => 'Dokumentum törlése?';

  @override
  String get legacyUid1571af327 => 'A sofőr számlája';

  @override
  String get legacyUia34ada32da => 'Szemléletlen szenzor';

  @override
  String get legacyUi1ce5593800 => 'Eltávolítjuk ezt a dokumentumot?';

  @override
  String get legacyUi6a58093cab => 'Linkek nyomkövetése';

  @override
  String get legacyUi9afe6c7b95 => 'Használati utasítás';

  @override
  String get legacyUif7ff7065a9 => 'Jármű törlése';

  @override
  String get legacyUi441bda6cd8 => 'törölt';

  @override
  String get legacyUif7c094a571 => 'Eltávolított rows';

  @override
  String get legacyUic6bdaac949 => 'Delhi részleg';

  @override
  String get legacyUibc4f986ecb => 'szállítások';

  @override
  String get legacyUi921a6f6b55 => 'Szállítási napló';

  @override
  String get legacyUib2c4e6cb46 => 'Demo Login szolgáltatás';

  @override
  String get legacyUi4675a25777 => 'Demo Login beállítás';

  @override
  String get legacyUi59013d16af => 'A kérés vagy probléma leírása';

  @override
  String get legacyUi55f8ebc805 => 'Leírás';

  @override
  String get legacyUi388de6fa3a => 'Leírás (optional)';

  @override
  String get legacyUi763630a9ce => 'Leírás szükséges.';

  @override
  String get legacyUi8a96cce5e5 =>
      'A leírásnak legalább egy betűt vagy számot kell tartalmaznia.';

  @override
  String get legacyUidc3decbb93 => 'Részletek';

  @override
  String get legacyUia5a74a6df0 => 'Eszköz';

  @override
  String get legacyUid69ba8a9eb => 'Személyi + SIM';

  @override
  String get legacyUic587837fda => 'A készülék IMEI';

  @override
  String get legacyUif59a7a21bb => 'A készülékek telepítése';

  @override
  String get legacyUi219288726d => 'Csak ezen az eszközön';

  @override
  String get legacyUi554dd558bd => 'készülék összefoglaló';

  @override
  String get legacyUi20d5df8b4a => 'Eszköztípus';

  @override
  String get legacyUi30de920ef1 => 'A készülék létrehozott és kiválasztott';

  @override
  String get legacyUi3c47b57c83 => 'Device válasz';

  @override
  String get legacyUi6d2870160a => 'Eszköz Idő';

  @override
  String get legacyUi21fe5a18d0 => 'Eszköz frissítve.';

  @override
  String get legacyUidf485c8713 => 'Eszközök';

  @override
  String get legacyUibb73469225 => 'A link törlése nélkül kikapcsol.';

  @override
  String get legacyUid3e4b30e10 => 'Eltávolítás & Refresh';

  @override
  String get legacyUi427dc4f0cd => 'Új adminisztrátorra bukik?';

  @override
  String get legacyUid1b8679c63 => 'Új felhasználó elhagyása?';

  @override
  String get legacyUi6012a2d760 => 'Új járművet dobnak ki?';

  @override
  String get legacyUifb0a3e6787 => 'Disk használata';

  @override
  String get legacyUi70afe9eff3 => 'Elutasítás';

  @override
  String get legacyUi515aa7ad86 =>
      'A kijelző geofence kontextusban jelenik meg.';

  @override
  String get legacyUi37bbdde1a6 => 'Geofence határok megjelenítése a térképen';

  @override
  String get legacyUi2eebf5225a =>
      'A mentett útvonalak megjelenítése a térképen';

  @override
  String get legacyUifb71a3779e => 'Távolságszint multiplikátor';

  @override
  String get legacyUib3262ecb53 => 'Távolságváltozás';

  @override
  String get legacyUiac3f0eb0ea => 'Távolság / órák';

  @override
  String get legacyUi2c21f68832 => 'Dokumentum Típus';

  @override
  String get legacyUi7615530d7a => 'URL nem áll rendelkezésre.';

  @override
  String get legacyUi6dad05c10e => 'Dokumentumok cselekvés';

  @override
  String get legacyUibd9a0f027e => 'Dokumentum törölve.';

  @override
  String get legacyUi3859bdaa8c => 'Dokumentum címe';

  @override
  String get legacyUi300b6ef0cd => 'Dokumentum Típus';

  @override
  String get legacyUi9b10914d8b => 'Domain';

  @override
  String get legacyUifb349182fc => 'Domain & színek';

  @override
  String get legacyUi8b58eea04e => 'Domain és brand szín mentett';

  @override
  String get legacyUi0ec2ae5cda => 'Domain, logó, favicon és márka színe.';

  @override
  String get legacyUibfa50c7a38 => 'Vágó';

  @override
  String get legacyUi2e617aeb36 =>
      'Rajzoljon köröket, poligont, téglalapot és vonalhatárokat a térképen.';

  @override
  String get legacyUid952b9d3da =>
      'Rajzolja meg az első útvonalfolyosót, hogy elkezdje a nyomkövetést.';

  @override
  String get legacyUi0ecf1d5bc0 => 'vezetés';

  @override
  String get legacyUi845a6bd3ab => 'sofőr profil';

  @override
  String get legacyUi450d68e4fe => 'Vezetői akciók';

  @override
  String get legacyUid1ba6aea38 => 'A sofőr felkérte.';

  @override
  String get legacyUifbaa386fbc =>
      'A sofőr feladata és profilaktivitása itt jelenik meg.';

  @override
  String get legacyUi017bb97653 => 'A sofőr létrehozott.';

  @override
  String get legacyUif8acdd5348 =>
      'A vezető létrehozása vagy a járművezető frissítése itt jelenik meg.';

  @override
  String get legacyUib057fefdc2 => 'Sofőr törölve.';

  @override
  String get legacyUi63a7342acd => 'Sofőr Név';

  @override
  String get legacyUi8d30cc59a1 => 'A sofőr nem állt rendelkezésre.';

  @override
  String get legacyUia010b0a25f => 'A sofőr frissítette.';

  @override
  String get legacyUifdd68e9960 => 'Vezető munkavégzés';

  @override
  String get legacyUi3d14659ca9 => 'Szárító';

  @override
  String get legacyUi87bd16c150 => 'Dry-run befejeződött';

  @override
  String get legacyUi91310be76f => 'Dubaiban';

  @override
  String get legacyUi1370004da7 => 'Időtartam';

  @override
  String get legacyUia051787af6 =>
      'Minden mellékletnek 5 MB-osnak vagy kisebbnek kell lennie.';

  @override
  String get legacyUi9bb58b2d1b => 'keleti';

  @override
  String get legacyUi7de491bedc => 'Edit cég';

  @override
  String get legacyUi5b7faa9d61 => 'Edit eszközök';

  @override
  String get legacyUicf5ddc10b3 => 'Sofőr szerkesztése';

  @override
  String get legacyUi13a7a7c3a7 => 'Edit Terv';

  @override
  String get legacyUicd280a41f7 => 'Profil szerkesztése';

  @override
  String get legacyUi19d57bd021 => 'Edit SIM megtekintése';

  @override
  String get legacyUi4a0fe224b9 => 'Edit érzékelő';

  @override
  String get legacyUic8e262db5b => 'Edit felhasználó alatt';

  @override
  String get legacyUi38a1cb0f89 => 'Edit csapat tagja';

  @override
  String get legacyUi0e457253ad => 'Edit felhasználó';

  @override
  String get legacyUib213eb6d7b => 'Edit jármű';

  @override
  String get legacyUid03750ccbf => 'Edit cég';

  @override
  String get legacyUi15141eab3a => 'Profil szerkesztése';

  @override
  String get legacyUi84add5b295 => 'E-mail';

  @override
  String get legacyUi5c10b588a9 => 'E-mail (optional)';

  @override
  String get legacyUi094f6a5934 => 'E-mail-cím vagy felhasználónév';

  @override
  String get legacyUi79d1feaf62 => 'Email állapot';

  @override
  String get legacyUia674e88b73 => 'Email ellenőrzés';

  @override
  String get legacyUic1feb155ec => 'Demo login lehetőség';

  @override
  String get legacyUi7cf7a0d02a => 'Nyilvános aláírás engedélyezése';

  @override
  String get legacyUif6321257f1 => 'Engedélyezze ezt a nyilvános linket.';

  @override
  String get legacyUid093b28018 => 'Felújítás / Refresh';

  @override
  String get legacyUi0af149c2ed => 'titkosítás';

  @override
  String get legacyUic1f65ddb75 => 'motoros';

  @override
  String get legacyUi49dda3d71a => 'Motoros órák';

  @override
  String get legacyUi4c9c7856d1 => '6 számjegyű kód beírása';

  @override
  String get legacyUibc96ad8350 =>
      'Adjon meg egy tizedesjegyet, legfeljebb 2 tizedesjegyű helyével';

  @override
  String get legacyUib0e59c93d7 => 'Adjon meg érvényes összeget.';

  @override
  String get legacyUi6d59e6aee7 =>
      'Adjon meg egy 5–500 karakterből álló túlszárnyalási okot';

  @override
  String get legacyUi571c7347b7 =>
      'Adjon meg egy 5–500 karakterből álló túlszárnyalt okot.';

  @override
  String get legacyUi18b809c9fb => 'Írja be a parancsot';

  @override
  String get legacyUid5cd51c7b9 => 'Adja meg a hitelösszeget';

  @override
  String get legacyUibe7572b6c5 => 'Belépés az állam vagy terület';

  @override
  String get legacyUid148321ad7 => 'Adja meg a 6 számjegyű kódot';

  @override
  String get legacyUi0d639c50f1 => 'Adja meg a küldött 6 számjegyű kódot';

  @override
  String get legacyUi6d1e849865 =>
      'Írja be a OTP-at, amelyet a regisztrált kapcsolattartójának küldött.';

  @override
  String get legacyUied634c4edc =>
      'Írja be az e-mail címet vagy felhasználónév, amelyet a bejelentkezéshez használt. Ha a fiók létezik, időben korlátozott visszaállítási linket küldünk.';

  @override
  String get legacyUi1378167d52 => 'Adja meg a jelszavát';

  @override
  String get legacyUib6334ab817 =>
      'Adja meg felhasználónevét vagy e-mail címét';

  @override
  String get legacyUic7fb317725 => 'entitás';

  @override
  String get legacyUi04d694e298 => 'Személyi azonosító';

  @override
  String get legacyUi948542c1d6 => 'Hiba / kritikus';

  @override
  String get legacyUic250d77524 => 'Esemény részletek';

  @override
  String get legacyUi894b1c749d => 'Események ID';

  @override
  String get legacyUif8e451a5d0 => 'Események nem elérhető';

  @override
  String get legacyUief09596668 => 'Demo kilépés';

  @override
  String get legacyUia689a999a5 => 'Kiszállt';

  @override
  String get legacyUib98d67213b => 'Expirálás';

  @override
  String get legacyUi57fe01159c => 'Érkezési dátum (opcionális)';

  @override
  String get legacyUi1275b51587 => 'Érkezési dátum / idő';

  @override
  String get legacyUi6b440cd506 => 'Expiry dátum';

  @override
  String get legacyUic9f6710324 => 'A futamot a jövőben kell megtenni.';

  @override
  String get legacyUif3e4fadb9e => 'exportálás';

  @override
  String get legacyUi416a52a386 => 'Exportálás KML';

  @override
  String get legacyUi09b28aeb8d => 'FCM Token';

  @override
  String get legacyUic2bf1a9df5 => 'FCM token utolsó 10';

  @override
  String get legacyUi82da67b211 => 'Facebookon';

  @override
  String get legacyUi09fef5d8d9 => 'Sikertelen';

  @override
  String get legacyUid68666787d => 'Elbukott asztalok';

  @override
  String get legacyUi706b9a59b6 => 'Nem sikerült a városokat megteremteni';

  @override
  String get legacyUi6eb9516fdf => 'Nem sikerült országokat megterhelni';

  @override
  String get legacyUi4bc4b2e555 => 'Nem sikerült feltölteni a részleteket';

  @override
  String get legacyUia7bc426a05 =>
      'Nem sikerült a teljes jármű részleteit feltölteni.';

  @override
  String get legacyUia17267ffa7 => 'Nem sikerült a tagállamok';

  @override
  String get legacyUi6bb1f1d9fb => 'Állapot frissítése sikertelen';

  @override
  String get legacyUi1656649117 => 'kudarc';

  @override
  String get legacyUib7ef43c84d => 'Kódhiány';

  @override
  String get legacyUi41510b1b21 => 'A kudarc üzenete';

  @override
  String get legacyUi8db6a2f1d3 => 'Gyors';

  @override
  String get legacyUiadc7ac2ae5 => 'Gyorsabb';

  @override
  String get legacyUib0f47aaf77 => 'Faviconok';

  @override
  String get legacyUi7d9baea15f => 'Favicon frissítés';

  @override
  String get legacyUi2c3cafa4db => 'Fájl';

  @override
  String get legacyUi55fee60744 => 'URL nem áll rendelkezésre.';

  @override
  String get legacyUif76f22f075 => 'A fájl 10 MB-os limit felett van.';

  @override
  String get legacyUi7e184124be => 'Fájl szükséges .';

  @override
  String get legacyUi36f2202687 =>
      'A fájlnak 10 MB-osnak vagy kisebbnek kell lennie.';

  @override
  String get legacyUi937fd74b36 => 'SIM kártyás szűrő';

  @override
  String get legacyUi15db08d15e => 'Szűrő Tevékenységi naplók';

  @override
  String get legacyUi582198fab2 => 'Filterkezelő';

  @override
  String get legacyUi9911a4c0ed => 'Filter eszközök';

  @override
  String get legacyUi6a7fe2dc2c => 'Filter sofőrök';

  @override
  String get legacyUi5439ccf95d => 'Geofencés szűrő';

  @override
  String get legacyUif1fe9835a2 => 'Filter csapat';

  @override
  String get legacyUi8cfc14a859 => 'Felhasználói szűrők';

  @override
  String get legacyUia9d1432d0d => 'Filter járművek';

  @override
  String get legacyUiaa234fb61d => 'tűzoltó';

  @override
  String get legacyUib15839eae8 => 'Tűzoltó kezdeményezés';

  @override
  String get legacyUi916a78d701 => 'Elsőként';

  @override
  String get legacyUic617ebad3b =>
      'A tesztelés előtt a validációs problémák megoldása';

  @override
  String get legacyUi4d4e9621c4 => 'Flotta Állapot';

  @override
  String get legacyUi1cc8d18151 => 'Elfelejtette a jelszavát?';

  @override
  String get legacyUibaa0e2872d => 'Ingyenes aláírás hitelek';

  @override
  String get legacyUi236ddee138 => 'Admin által';

  @override
  String get legacyUi19fe826cc8 => 'E-mailből';

  @override
  String get legacyUi64346b483c => 'Teljes név';

  @override
  String get legacyUi9f8ce19bf4 => 'Teljes cím';

  @override
  String get legacyUieeb692087d => 'Teljes név';

  @override
  String get legacyUifcee5b52cc => 'GMT Személyi háttér';

  @override
  String get legacyUi590df4df1f =>
      'A GMT offsetnek +05:30 formátumot kell használnia.';

  @override
  String get legacyUi0933ed5657 => 'GPS modell';

  @override
  String get legacyUicbb0014411 => 'Gázállomás';

  @override
  String get legacyUifc45f9b7a9 => 'generál';

  @override
  String get legacyUi549f31c53e => 'Út generálása';

  @override
  String get legacyUidfde035f40 => 'Geokódolás';

  @override
  String get legacyUi5cdf1dbd7e => 'Geofenzívák';

  @override
  String get legacyUic09b487feb => 'Újrajátszás';

  @override
  String get legacyUi5442e2b64f => 'GitHub';

  @override
  String get legacyUi1efbf15894 =>
      'Csoportosított járművek alacsonyabb zoomban';

  @override
  String get legacyUiac69db7d02 => 'Növekedési chart';

  @override
  String get legacyUibc4359231d => 'Gymás';

  @override
  String get legacyUifa8a6b01e3 => 'Kopírozott header';

  @override
  String get legacyUi071c1366b0 => 'A nagyobb pontosság több keresést igényel.';

  @override
  String get legacyUi90ccd64974 => 'Előzmények';

  @override
  String get legacyUic3669ffe53 =>
      'A történelemben egy IMEI élő távmérővel rendelkező járműre van szükség.';

  @override
  String get legacyUi8d4a22ea2b => 'A történelmi értékek nem numerikusak.';

  @override
  String get legacyUidbb927867e => 'Kórház';

  @override
  String get legacyUi3960ec4ca5 => 'Vendéglátó';

  @override
  String get legacyUiadd03be31a => 'Host, port és titkosítás.';

  @override
  String get legacyUi9c4ba7d047 => 'szálloda';

  @override
  String get legacyUi1e3beed01c =>
      'Mennyi ideig tároljuk a történelmi adatokat a tisztítás előtt?';

  @override
  String get legacyUi2635a51635 =>
      'Hogyan azonosítható a rendszergazda a platformon?';

  @override
  String get legacyUi0f053057ee =>
      'Hogyan azonosítható a felhasználó a platformon.';

  @override
  String get legacyUi077f5f9dad => 'Már van egy reset link';

  @override
  String get legacyUibff7cfa991 => 'ICCID (a választott)';

  @override
  String get legacyUidc7458a51a =>
      'IMEI A telemetria naplóinak betöltéséhez szükséges.';

  @override
  String get legacyUif4c88fb92e =>
      'IMEI A járművek feltöltéséhez szükséges események.';

  @override
  String get legacyUi7e77081c51 => 'IMEI A parancsok küldéséhez szükséges.';

  @override
  String get legacyUif44426c787 =>
      'IMEI nem áll rendelkezésre a jármű számára. Csak az élő térkép összefoglalóját jeleníti meg.';

  @override
  String get legacyUi8a4b9cf4a9 => 'IMEI eltűnt';

  @override
  String get legacyUi11da2cb7f0 => 'Az IMSI (opcionális)';

  @override
  String get legacyUi716f63b96e => 'Ikonok';

  @override
  String get legacyUi7e5a975b6a => 'Identitás';

  @override
  String get legacyUi2d40c36445 => 'Gyújtás';

  @override
  String get legacyUif2d738d99c => 'Tűzforrás';

  @override
  String get legacyUi4157fc56ab => 'Túl nagy a kép. Max 2 MB.';

  @override
  String get legacyUifcf7141427 => 'Túl nagy a kép. Max 5 MB.';

  @override
  String get legacyUieeec98db23 => 'Importálás CSV';

  @override
  String get legacyUieebd26ef51 => 'Inaktív - 48 óra';

  @override
  String get legacyUi4b631f6984 => 'infó';

  @override
  String get legacyUi29981bf033 =>
      'A kezdetleges hitelösszeg, amelyet erre a rendszergazdai számlára rendeltünk.';

  @override
  String get legacyUi58984ab1ac => 'Kezdeti hitelek';

  @override
  String get legacyUi5721bbef40 => 'Instagramon';

  @override
  String get legacyUi9b5ca633e8 => 'Elégtelen számla hitel';

  @override
  String get legacyUi2ab95a4afe =>
      'A nem megfelelő adminisztrátor azonosítója.';

  @override
  String get legacyUicfa3e9c7e1 => 'létrehozott leltárelemek.';

  @override
  String get legacyUi32091e3797 => 'A találmányok állapota';

  @override
  String get legacyUia430dcf58c => 'Jane Smith életrajza';

  @override
  String get legacyUi049874e4f7 => 'KML A székelyek megosztása';

  @override
  String get legacyUi62fc561458 => 'Tartsd a kérést';

  @override
  String get legacyUic67dd20ee8 => 'kulcsszó';

  @override
  String get legacyUi52c4afe84f => 'Landmark stúdió';

  @override
  String get legacyUid1c69a859a => 'Utolsó';

  @override
  String get legacyUi43df3046ba => 'Utolsó változás';

  @override
  String get legacyUi7a78ad49d8 => 'A múlt hónap bevételei';

  @override
  String get legacyUicec3d948d9 => 'Utolsó kifizetés';

  @override
  String get legacyUiada1b72559 => 'Utolsó ellenőrzés';

  @override
  String get legacyUi43dab84ff6 => 'Utolsó login';

  @override
  String get legacyUib916a123cc => 'A múlt hónap bevételei';

  @override
  String get legacyUi76c1ed9309 => 'A múlt héten';

  @override
  String get legacyUieb3a622ae8 => 'Hosszú / Long';

  @override
  String get legacyUi1e5421b5bc => 'Látnivaló / Lng';

  @override
  String get legacyUidecd7ca800 => 'Legújabb';

  @override
  String get legacyUiefaed3a1b0 =>
      'Hagyja üresen, hogy megőrizze az aktuális jelszót';

  @override
  String get legacyUib8100f5ba8 => 'Könyvtár';

  @override
  String get legacyUi3229609e15 => 'engedélyezési';

  @override
  String get legacyUi99929a05d8 => 'Licenc blokkolva';

  @override
  String get legacyUi7452738cf9 => 'engedélyt adtak ki';

  @override
  String get legacyUibbe96bcfaa => 'Használt engedély';

  @override
  String get legacyUib957e7bd7b => 'Engedélyt blokkoltak';

  @override
  String get legacyUiee92c8a4b6 => 'engedélyezési';

  @override
  String get legacyUi6731d7cd1a => 'Fényes logó';

  @override
  String get legacyUi6a1c6c8807 => 'A logó frissítése';

  @override
  String get legacyUi24d948e4bd => 'Korlát';

  @override
  String get legacyUied1ed2b68d => 'Link másolva';

  @override
  String get legacyUi36d1b59b88 =>
      'Csatlakoztassa a járművet egy elsődleges felhasználóhoz, GPS eszközhöz és ártervhez.';

  @override
  String get legacyUi6b6390a441 => 'Linkedin szolgáltatás';

  @override
  String get legacyUi4ac08d16b8 => 'Korábbi üzenetek feltöltése';

  @override
  String get legacyUidfe60ca92e => 'Tovább töltse';

  @override
  String get legacyUifc53db81a0 => 'Töltse le a szervertől többet';

  @override
  String get legacyUi949d7ee41c => 'Idősebbek töltése';

  @override
  String get legacyUi6db90a0ab6 => 'töltött';

  @override
  String get legacyUi326ad2f9f8 => 'A kijelölt járművek rakodása';

  @override
  String get legacyUi8936529136 => 'Elérhető járművek beszerzése';

  @override
  String get legacyUi9f1e0ce448 => 'Dokumentumok feltöltés';

  @override
  String get legacyUide261e9b89 => 'Töltő logó';

  @override
  String get legacyUi324989adf0 => 'Betöltés: Érzékelők';

  @override
  String get legacyUid219c68101 => 'Helyszín';

  @override
  String get legacyUi2350df02c2 => 'Log Részletek';

  @override
  String get legacyUiaacbd6aa68 => 'Idézet ID';

  @override
  String get legacyUia3d749050e => 'Login mint felhasználó';

  @override
  String get legacyUi31a519ee99 =>
      'A bejelentkezés, jelszó vagy fiók állapotának változása itt jelenik meg.';

  @override
  String get legacyUi16b583cf21 => 'Nem elérhető logók';

  @override
  String get legacyUi4c57f0c88d => 'Londonban';

  @override
  String get legacyUi3bf98fa618 => 'Márk olvas';

  @override
  String get legacyUia95e85aed5 => 'Max meg';

  @override
  String get legacyUi35f72dc38d => 'Max Sebesség';

  @override
  String get legacyUi03a68b7d8b => 'Memória használata';

  @override
  String get legacyUi68f4145fee => 'Üzenet';

  @override
  String get legacyUi54a144c1dd => 'Üzenetküldés';

  @override
  String get legacyUi23b9e4546e => 'A flotta menedzserét itt találja.';

  @override
  String get legacyUi8d546a6dea => 'célpont';

  @override
  String get legacyUi251edc0eb5 => 'Metaadatok';

  @override
  String get legacyUic0b8960edf => 'Metadatok másolása';

  @override
  String get legacyUi7eb0cee888 => 'Min';

  @override
  String get legacyUib6bcd4535a => 'Legalább 3 karakter…';

  @override
  String get legacyUi925c181c00 => 'Minimum 6 karakter';

  @override
  String get legacyUi092f99ea11 => 'percek';

  @override
  String get legacyUib1d7024593 => 'Mobilon';

  @override
  String get legacyUia0d9c28a1e => 'Mobil (opcionális vagy';

  @override
  String get legacyUi5968acfb01 => 'Mobilszám';

  @override
  String get legacyUic242b24d94 => 'Mobil előtag';

  @override
  String get legacyUi802cdad736 => 'Mobil nyomás';

  @override
  String get legacyUi00618b3856 => 'Mobil és e-mail használt kommunikáció.';

  @override
  String get legacyUi5d96299833 => 'Mobil szám (opcionális)';

  @override
  String get legacyUi2ab961738f => 'Mobil előzetes';

  @override
  String get legacyUi90ee975346 => 'Mobil előtag (opcionális)';

  @override
  String get legacyUiaa6630b79b => 'A mobil push regisztráció visszavonult.';

  @override
  String get legacyUia1e34f9157 => 'Több akció';

  @override
  String get legacyUi86c0a35ec8 => 'Több lehetőség';

  @override
  String get legacyUi69d9f3e5ae => 'Múzeum';

  @override
  String get legacyUi4ff2aa7688 => 'A jegyek';

  @override
  String get legacyUi2e65b706ae => 'A név és a kód szükséges.';

  @override
  String get legacyUi1eee3afea2 => 'Navigáció';

  @override
  String get legacyUiccfb5f0286 => 'Új POI';

  @override
  String get legacyUi4894cb39ee => 'Új jelszó';

  @override
  String get legacyUidcaa5db473 => 'Új jegyek';

  @override
  String get legacyUib85e445f60 => 'Új felhasználó';

  @override
  String get legacyUia273c96341 => 'Új jármű';

  @override
  String get legacyUie0725b6664 => 'New Geokerítés';

  @override
  String get legacyUif39fa269a9 => 'New Útvonal';

  @override
  String get legacyUi395e182389 => 'Új felhasználók jelennek meg itt.';

  @override
  String get legacyUi2213317245 => 'Új járművek jelennek meg itt.';

  @override
  String get legacyUi4bfc194b68 => 'Következő oldal';

  @override
  String get legacyUi1097b553dc => 'éjszaka';

  @override
  String get legacyUi4276e6ab2a => 'Nem adat';

  @override
  String get legacyUi3de93f521b => 'Nincs Eszköz';

  @override
  String get legacyUi79858167e6 => 'Még nem kaptunk';

  @override
  String get legacyUia434e9985c => 'Nem szolgáltató';

  @override
  String get legacyUi7094ba4f01 =>
      'Nincs aktív megosztás. Új utazások jelennek meg itt, amikor a dispatch hozzárendeli őket.';

  @override
  String get legacyUia9206f399a => 'Nincs Tevékenységi naplók';

  @override
  String get legacyUi8bd5b910e5 => 'Nem található Tevékenységi naplók';

  @override
  String get legacyUic38a37a193 =>
      'Nincs tevékenység, amely megfelelne a szűrőinek.';

  @override
  String get legacyUibff9905096 => 'Még nincs regisztrált tevékenység.';

  @override
  String get legacyUi0f5cca70f8 => 'Nem találtak adminisztrátorokat';

  @override
  String get legacyUi31d3df94ab => 'Nem találtak adminisztrátorokat.';

  @override
  String get legacyUic0d322c2b0 => 'Adott adataink nincsenek';

  @override
  String get legacyUie5d64448e5 => 'Nem riasztás';

  @override
  String get legacyUi501176c9f8 => 'Nincs elemző adat';

  @override
  String get legacyUi63f5349bb8 => 'Nincs felhasználói felosztás';

  @override
  String get legacyUi852751d61f => 'Nem rendelhető járművek';

  @override
  String get legacyUi7546829892 => 'Nem találtunk számlázási tevékenységet.';

  @override
  String get legacyUi657275c0c1 => 'Nincs elérhető város ebben az országban';

  @override
  String get legacyUia130e0f01b => 'Nincs történelmi parancs';

  @override
  String get legacyUi92db635f14 => 'Még nincs parancs';

  @override
  String get legacyUi14a4bfc72c => 'Ebben a hónapban nem érkezett bejárat.';

  @override
  String get legacyUiee9c2e1df0 => 'Nem konfig';

  @override
  String get legacyUic3017a3316 => 'Még nem beszélgetünk';

  @override
  String get legacyUic140165b8f => 'Még nincs hitelesítési előzmény.';

  @override
  String get legacyUic8114767e8 => 'Nincs konfigurált dashboard';

  @override
  String get legacyUi7be70212b0 =>
      'Nincs nappali vagy éjszakai adat a tartományban.';

  @override
  String get legacyUi2a4eb69350 => 'Nem részletezik';

  @override
  String get legacyUi03ca0261ac => 'Nincs Eszköz';

  @override
  String get legacyUi893d388d16 =>
      'Nincs olyan eszköz, amelyhez ez a jármű tartozott.';

  @override
  String get legacyUi8386fe15ef => 'Nincs dokumentum';

  @override
  String get legacyUi017ce6604c => 'Nincs feltöltött dokumentum';

  @override
  String get legacyUiec7eb3c93e => 'Nincs Dokumentumok feltöltve yet.';

  @override
  String get legacyUi54e1079e44 =>
      'Még nincs dokumentum. Töltse fel első dokumentumát a feltöltési gomb segítségével.';

  @override
  String get legacyUia419748e62 => 'Nem találtunk járművezetői tevékenységet.';

  @override
  String get legacyUi98e6629503 =>
      'Nincs konfigurálva vezetői dokumentumtípus. Kérje meg a rendszergazdát, hogy adjon hozzá egyet.';

  @override
  String get legacyUi36f5cbf894 => 'Nincs vezetői dokumentum';

  @override
  String get legacyUic5dc9718a6 => 'Nincs Sofőrök';

  @override
  String get legacyUi7a127d70b3 => 'Nincs elérhető sofőr';

  @override
  String get legacyUi9c8198d34d => 'Nem találtak sofőröket';

  @override
  String get legacyUi208ffc64d1 => 'Esemény részletek Nincsenek megtalálva';

  @override
  String get legacyUiec11a02374 =>
      'A kiválasztott dátumtartomány és szűrők esetében nem léteznek események.';

  @override
  String get legacyUia48cbba615 => 'Események Nincsenek megtalálva';

  @override
  String get legacyUi81ab95b9f0 => 'Még nincs esemény';

  @override
  String get legacyUi774a252215 => 'Nincs elérhető fájl.';

  @override
  String get legacyUi35f65e1e57 => 'Nincs elérhető geofence.';

  @override
  String get legacyUi019549899f => 'Még nincs geofenzív';

  @override
  String get legacyUi5358cec56d => 'Nincs történelmi pont';

  @override
  String get legacyUia0ed9c8031 =>
      'Nincs történelmi pont ebben a tartományban.';

  @override
  String get legacyUi8bf09d954a => 'Nincs elérhető jármű';

  @override
  String get legacyUif48787eb30 => 'Nem találtak logót';

  @override
  String get legacyUi6b68d448a0 => 'Nem találtak autósok erre a járműre';

  @override
  String get legacyUic7462a9dac => 'Még nem logolt';

  @override
  String get legacyUi1db215fbaa => 'Nincs találat a keresésedre.';

  @override
  String get legacyUia734fde29a => 'Nem találkozunk a pontokkal';

  @override
  String get legacyUi2d928306c1 => 'Nem egyeztethető sofőrök';

  @override
  String get legacyUid6e8839481 => 'Nem a geofenzívákkal';

  @override
  String get legacyUif6830db2e7 => 'Nem találkozunk a logóval';

  @override
  String get legacyUi748bd377da => 'Nincs rekordok összehasonlítása';

  @override
  String get legacyUi6590e5eab8 => 'Nem egyeztethető útvonalak';

  @override
  String get legacyUid17e9558cf => 'Nincs párhuzamos felhasználó';

  @override
  String get legacyUif1d8690cd7 =>
      'Nem találtak megfelelő járműveket. Próbáljon ki egy másik keresést vagy szűrőt.';

  @override
  String get legacyUic04921f8d9 => 'Még nincs üzenet';

  @override
  String get legacyUi2449a03436 => 'Nincs mód adat';

  @override
  String get legacyUi50806db52e => 'Nincs értesítési beállítások találhatók';

  @override
  String get legacyUic1f531f996 => 'Nem találtak kifizetést';

  @override
  String get legacyUiaf4a7f06d0 => 'Nem találtak tervet';

  @override
  String get legacyUi4ae157aff3 => 'Nemrégiben nem érkezett riasztás.';

  @override
  String get legacyUi26776d0320 => 'Nemrégiben használt felhasználók';

  @override
  String get legacyUi42ec1ecf96 => 'Nem új járművek';

  @override
  String get legacyUi9833364a35 => 'Nincs elérhető útvonal.';

  @override
  String get legacyUid233dd5d9f => 'Még nincs út';

  @override
  String get legacyUic9bfb1492b => 'Nem található biztonsági tevékenység.';

  @override
  String get legacyUid07b6b93d6 => 'Nem kiválasztott járművek';

  @override
  String get legacyUi5653bf7251 => 'Nincs szenzor pont ebben a tartományban.';

  @override
  String get legacyUi1ef59c9c2b => 'Nincs Érzékelők';

  @override
  String get legacyUi3c30b80f16 =>
      'Nincs érzékelő konfigurálva erre a járműre.';

  @override
  String get legacyUicbae766d34 => 'Nincsenek aktív beállítások.';

  @override
  String get legacyUicd0c79d188 => 'Nem osztja meg a linkeket';

  @override
  String get legacyUi9eac2f6695 => 'Nincs elérhető ország ebben az országban';

  @override
  String get legacyUid05ab60501 => 'Nincs adatállapot';

  @override
  String get legacyUi4b78e836ec => 'Nincs felhasználó alatt';

  @override
  String get legacyUib30adf9758 => 'Nincs elérhető felhasználó';

  @override
  String get legacyUi3a1fa8f145 => 'Nincsenek csapattagok megtalálva';

  @override
  String get legacyUi12c6f10a41 => 'Telemetriai részlet nem található';

  @override
  String get legacyUi429d6e6ece => 'Telemetriai logók nem találhatók';

  @override
  String get legacyUiea04e18b66 =>
      'Nincs felső szintű eszköz ebben a tartományban.';

  @override
  String get legacyUi48d2d8da35 => 'Nem tranzakciók';

  @override
  String get legacyUid60c045dd2 => 'Nem találtak tranzakciókat';

  @override
  String get legacyUif794b6c6d1 => 'Még nincs tranzakció.';

  @override
  String get legacyUi8d92589518 => 'Nem trend adat';

  @override
  String get legacyUi7d3e5f72b8 => 'Nincs trükk ebben a nézetben.';

  @override
  String get legacyUib4c96ae04e =>
      'Nem találtak nem kapcsolódó felhasználókat.';

  @override
  String get legacyUi4b3155e704 =>
      'Nincs olyan felhasználó, aki nem felel meg a keresésnek.';

  @override
  String get legacyUid9c71203a5 =>
      'Nincs felhasználási adat a kiválasztott tartományhoz.';

  @override
  String get legacyUic4b060bd59 => 'Nincs felhasználó';

  @override
  String get legacyUi5cc2b29f54 => 'Nincs felhasználó kijelölve';

  @override
  String get legacyUi3b614a59c7 => 'Nincs felhasználó elérhető';

  @override
  String get legacyUi612eb3c64c => 'Felhasználók nem találtak';

  @override
  String get legacyUie611ef5702 => 'Felhasználók nem találtak.';

  @override
  String get legacyUif800dfd722 =>
      'Nem érkezett vissza érvényes GPS útvonal vagy megállás jelölő.';

  @override
  String get legacyUib96ee669b0 => 'Nem találtunk járműtevékenységet.';

  @override
  String get legacyUi748eafd21d => 'Nincs Járművek';

  @override
  String get legacyUi8fbc8deb7a => 'Jelenleg nem látható a térképen a jármű.';

  @override
  String get legacyUi72ed5bbcdf => 'Még nem rendeltek járművet.';

  @override
  String get legacyUi7223e6b8cb => 'Nincs Járművek assigned.';

  @override
  String get legacyUiac0e4dbd5b => 'Nincs elérhető jármű';

  @override
  String get legacyUic578cfdbd5 => 'Nem található Járművek';

  @override
  String get legacyUie1de5f8ce2 =>
      'Nincs jármű, amely megfelelne a keresésnek.';

  @override
  String get legacyUia41b297cf1 => 'Heti összehasonlítás nélkül.';

  @override
  String get legacyUi35163920f3 => 'Nincs konfigurált widget';

  @override
  String get legacyUi45e118d056 => 'Normál';

  @override
  String get legacyUif8e45b2be2 => 'Észak';

  @override
  String get legacyUi2c924e3088 => 'jegyzet';

  @override
  String get legacyUi2fd5716446 => 'A képek (opcionális)';

  @override
  String get legacyUicf62dbc83d => 'Értékelés / leírás';

  @override
  String get legacyUi3e56dbb775 => 'Megjegyzések a dokumentumról';

  @override
  String get legacyUi7faf33fcca => 'Nem exportálhatunk semmit';

  @override
  String get legacyUi76544814eb => 'Értesítési cselekvések';

  @override
  String get legacyUi4eb32de6c9 =>
      'Az értesítési beállítások sikeresen mentésre kerültek.';

  @override
  String get legacyUi8ca2cb9290 => 'Kilométeróra';

  @override
  String get legacyUi6c3a72eaf6 => 'Irodánk';

  @override
  String get legacyUi63f34dd211 => 'Idősebb';

  @override
  String get legacyUi35c5d4307a => 'Régi rózsa';

  @override
  String get legacyUi9f8f7411e8 =>
      'Egy vagy több kiválasztott jármű érvénytelen.';

  @override
  String get legacyUie81cd61ea1 =>
      'Csak a felhasználó által kijelölt járművek oszthatók meg.';

  @override
  String get legacyUicf9b77061f => 'Nyitott';

  @override
  String get legacyUi8f5f529938 => 'Nyitott / Save';

  @override
  String get legacyUi55d00c31ab => 'Nyitott Járművek';

  @override
  String get legacyUicc6b7ec50c => 'A nem megfelelő szálak CSV';

  @override
  String get legacyUi99bd9c01d7 => 'OpenVTS Jelentések';

  @override
  String get legacyUic1b94f880c => 'Opcionális összeg';

  @override
  String get legacyUi7afdcf3257 => 'Opcionális e-mail';

  @override
  String get legacyUic553137ef5 => 'opcionális mobil';

  @override
  String get legacyUi410d481882 => 'Opcionális jegyzetek';

  @override
  String get legacyUi4f8f9c2bba =>
      'Opcionális átvételi elismervény vagy jegyzet';

  @override
  String get legacyUi3494a60f96 => 'Opcionális felhasználó';

  @override
  String get legacyUia493c04fb5 => 'Opcionális: legalább 3 karaktert adjon meg';

  @override
  String get legacyUi6bf5da9c08 => 'opciók';

  @override
  String get legacyUidefe0db589 => 'Rendelés a';

  @override
  String get legacyUi6e6a6f2086 => 'Egyéb';

  @override
  String get legacyUi4bed336194 => 'kimeneti';

  @override
  String get legacyUi9e339da256 => 'A túlélés lehetővé teszi';

  @override
  String get legacyUi0efc2e6be4 => 'Áttekintés';

  @override
  String get legacyUi3e90e4cbf4 => 'tulajdonjog';

  @override
  String get legacyUi07afcc61d8 => 'csomag típus';

  @override
  String get legacyUif92c24e8df => 'parkban';

  @override
  String get legacyUi07ba1bef85 => 'Pártok';

  @override
  String get legacyUi8be3c943b1 => 'Jelszó';

  @override
  String get legacyUi408255ed02 => 'Jelszó (opcionális lehetőségek';

  @override
  String get legacyUi092a16e7af => 'Jelszó változás';

  @override
  String get legacyUi47fa528931 => 'Jelszó megváltozott';

  @override
  String get legacyUi3efdbb2011 => 'Jelszó frissítve!';

  @override
  String get legacyUi8ac0c75d5e =>
      'Helyezze be a teljes visszaállítási linket vagy tokent az e-mailből. A visszaállítási linkek egyszer használatosak és automatikusan lejárnak.';

  @override
  String get legacyUi5616b61bb7 => 'Székelyföld JSON';

  @override
  String get legacyUif8c3596eab =>
      'A Payload-nek érvényesnek kell lennie JSON objektumnak.';

  @override
  String get legacyUi23b35c414a => 'Fizetési mód';

  @override
  String get legacyUi670d2a76c7 => 'Fizetési mód *';

  @override
  String get legacyUi662210d869 => 'Fizetési módok megszakítása';

  @override
  String get legacyUia629fd8a2e => 'Fizetési típus';

  @override
  String get legacyUi43f8c9c90f => 'A fizetési tevékenység itt jelenik meg.';

  @override
  String get legacyUi8fbf2ec0dd => 'Fizetési mód';

  @override
  String get legacyUi653c04fc42 =>
      'A fizetési mód felosztása nem érhető el ebben a tartományban.';

  @override
  String get legacyUidbc3c0ca72 => 'Fizetési rekord';

  @override
  String get legacyUi197b45d161 => 'Referencia kifizetések';

  @override
  String get legacyUi96f608c16c => 'Függőben';

  @override
  String get legacyUid1240d2832 => 'Kudarc / kudarc';

  @override
  String get legacyUi9126c119ae => 'Fizetés várakozás';

  @override
  String get legacyUib4ebfb2f75 => 'Kifizetések várakozása';

  @override
  String get legacyUi167a47ff3e => 'Végrehajtották a';

  @override
  String get legacyUi1785713451 => 'engedélyezése';

  @override
  String get legacyUid06d555709 => 'engedélyezési';

  @override
  String get legacyUi1e99c04657 => 'Frissítve engedélyek';

  @override
  String get legacyUi0219adf447 => 'Személyes adatok és cím';

  @override
  String get legacyUib1b9e59387 => 'Személyes információ';

  @override
  String get legacyUi77064d5265 => 'Telefonos';

  @override
  String get legacyUi26730cddc4 => 'Pécsi CSV';

  @override
  String get legacyUif2c5ca7b8c => 'Irányítószám';

  @override
  String get legacyUifd25c49d56 => 'Irányítószám (optional)';

  @override
  String get legacyUiae2f98a099 => 'Terv';

  @override
  String get legacyUiec0632cbbf => 'Terv neve';

  @override
  String get legacyUi2b366a2f95 => 'Terv ár';

  @override
  String get legacyUi7f97f6a268 => 'Terv készített és kiválasztott';

  @override
  String get legacyUi2db331cefa => 'Fizetős';

  @override
  String get legacyUi7d86677521 => 'Számlázó szám';

  @override
  String get legacyUia6b7aa4d9c => 'A számok száma (opcionális)';

  @override
  String get legacyUif2ce282e2d => 'Számlázó szám';

  @override
  String get legacyUi09d9c23846 => 'A számok száma (opcionális)';

  @override
  String get legacyUi123a7f2fcc => 'platformot';

  @override
  String get legacyUi16596c477e =>
      'Platform viselkedés, regisztráció, geokódolás és megtartás.';

  @override
  String get legacyUid095e279b3 =>
      'Kérjük, a folytatás előtt javítsa ki a kiemelt mezőket.';

  @override
  String get legacyUi51668149ea => 'Kérjük válasszon egy adminisztrátort.';

  @override
  String get legacyUife035157cd => 'kikötő';

  @override
  String get legacyUi16c2eb4dbb => 'kikötők';

  @override
  String get legacyUib629d4165b => 'ZIP kód / zip kód';

  @override
  String get legacyUib86b6a2b3b => 'Postai kód (opcionális)';

  @override
  String get legacyUi90eceb016c => 'előzetes';

  @override
  String get legacyUif1fbb2b43d => 'Előzetes';

  @override
  String get legacyUiba3e0b4a86 => 'Előzetes frissítés';

  @override
  String get legacyUi81f547195b => 'Előző oldal';

  @override
  String get legacyUi3e8248e32e => 'ár';

  @override
  String get legacyUi15ac0c0a27 => 'Árak Terv';

  @override
  String get legacyUid3dcce7d10 => 'Elsődleges színek';

  @override
  String get legacyUi170f443f36 => 'Elsődleges felhasználó';

  @override
  String get legacyUia1055f11a9 => 'Elsődleges színek';

  @override
  String get legacyUic1ee865b42 => 'Elsődleges szín (hex)';

  @override
  String get legacyUi0554f68465 => 'Elsődleges felhasználó';

  @override
  String get legacyUi1e5947a051 =>
      'Elsődleges felhasználó, eszköz, járműtípus és árterv szükséges.';

  @override
  String get legacyUi886cbff9d9 => 'Prioritás';

  @override
  String get legacyUi7e7302bb73 => 'Profilja még nem töltött.';

  @override
  String get legacyUi5049e8f42b => 'Profilkép frissítése';

  @override
  String get legacyUi49ba5b4d7b => 'Profil beállítások nem elérhető';

  @override
  String get legacyUibcf7629607 => 'Profil frissítve.';

  @override
  String get legacyUibda244507b =>
      'A profil, a vállalat vagy a konfiguráció változása itt jelenik meg.';

  @override
  String get legacyUi204be1a53a => 'tervezett';

  @override
  String get legacyUi5c620cdb78 => 'bizonyíték típus';

  @override
  String get legacyUi1ed77c3f7f => 'Jegyzőkönyv';

  @override
  String get legacyUi7ceee3f361 => 'szolgáltató';

  @override
  String get legacyUi767359109d => 'Szolgáltató REF';

  @override
  String get legacyUi8d80f9c731 => 'A szolgáltató lefedettségének lejárata';

  @override
  String get legacyUi8a87202949 => 'URL Nem áll rendelkezésre.';

  @override
  String get legacyUi411c13db3b => 'A közönség aláírása és üdvözlő kreditek.';

  @override
  String get legacyUicf0a64d03d =>
      'Húzza fel frissítésre, és próbálja újra feltölteni a profilját.';

  @override
  String get legacyUic8f58b21ae =>
      'Húzza vissza a frissítést, vagy adjon hozzá egy új illesztőprogramot.';

  @override
  String get legacyUi011bc421c2 =>
      'Húzza vissza a frissítést, vagy hozzon létre egy új alfelhasználót.';

  @override
  String get legacyUi6a599877d7 => 'Kövér';

  @override
  String get legacyUia16c5bbe4b => 'Range';

  @override
  String get legacyUida433cd41e => 'Raw';

  @override
  String get legacyUice09c15f57 => 'Raw csomag';

  @override
  String get legacyUia3ccb33027 => 'Részvények';

  @override
  String get legacyUi2af51c3e17 => 'Újra beírja a jelszót';

  @override
  String get legacyUi852b438f91 => 'Olvasás';

  @override
  String get legacyUid14d593883 => 'Olvasson minden';

  @override
  String get legacyUi00db810078 => 'A kiigazítás oka';

  @override
  String get legacyUid4835a2d13 =>
      'Az összeg túlcsordulásának oka (5-500 karakter)';

  @override
  String get legacyUi03c3ccd3ff => 'Legutóbbi figyelmeztetések';

  @override
  String get legacyUi3abf211c93 => 'Legutóbbi kifizetések';

  @override
  String get legacyUi93c62de33f => 'Legutóbbi felhasználók';

  @override
  String get legacyUi6b33999078 => 'Legutóbbi járművek';

  @override
  String get legacyUi790a1b9e7b =>
      'A legutóbbi tevékenység megjelenik itt, amikor a backend visszaadja azt.';

  @override
  String get legacyUic1541851a1 => 'A legutóbbi szolgáltatási tevékenységek';

  @override
  String get legacyUi204110a010 =>
      'A legutóbbi felhasználók megjelennek itt, amikor a vezérlőpult áttekintése visszaküldi őket.';

  @override
  String get legacyUida67fde0f7 => 'A közelmúltban';

  @override
  String get legacyUi7df7c0bb40 => 'E-mail címzett';

  @override
  String get legacyUi8ee92c936a => 'Felhasználó / felhasználó';

  @override
  String get legacyUi6577ced3c0 => 'Rekordfizetés';

  @override
  String get legacyUib19313692e => 'Felvétel a';

  @override
  String get legacyUi471b94d402 => 'Újra';

  @override
  String get legacyUidb1c784524 => 'Hivatkozás';

  @override
  String get legacyUic9dc8442d5 => 'Hivatkozás (optional)';

  @override
  String get legacyUie3039b8476 => 'Hivatkozás (optional)';

  @override
  String get legacyUid8b2ee1dcd => 'A maximális referenciaméret 200';

  @override
  String get legacyUi7a8e2a362c =>
      'A hivatkozásnak 100 karakternek vagy kevesebbnek kell lennie.';

  @override
  String get legacyUi483e715402 => 'Frissítés adminisztrátorok';

  @override
  String get legacyUif2b5787c06 => 'Frissítés Irányítópult';

  @override
  String get legacyUie75f05fced => 'Frissítse a sofőröket';

  @override
  String get legacyUiebbc55f9ce => 'Történelem frissítése';

  @override
  String get legacyUid0512701b2 => 'Frissítse a leltárt';

  @override
  String get legacyUif6cf59106a => 'Frissítse üzeneteit';

  @override
  String get legacyUid7cb2b4eea => 'Frissítés jelentés lehetőségek';

  @override
  String get legacyUi323540a087 => 'Frissítse a beállításokat';

  @override
  String get legacyUiade15a52e2 => 'Frissítés állapot';

  @override
  String get legacyUie4d3b8b5ff => 'Frissítő csapat';

  @override
  String get legacyUi12f92ceb6e => 'Jegyek frissítése';

  @override
  String get legacyUi3367ca735f => 'Frissítés tranzakciók';

  @override
  String get legacyUi892f6f322d => 'Frissítse a felhasználókat';

  @override
  String get legacyUidf50facb6a => 'Autófrissítés';

  @override
  String get legacyUid42d9c1932 => 'Frissítse a widgetet';

  @override
  String get legacyUia844fcf834 => 'Regisztrálva';

  @override
  String get legacyUi9aba73febb => 'A legutóbbi 10 bejegyzés';

  @override
  String get legacyUic498221a5a => 'Regisztráció dátuma';

  @override
  String get legacyUi20e264f6a1 => 'Kapcsolódó stop';

  @override
  String get legacyUi62d14389b3 => 'Reload dokumentumtípusok';

  @override
  String get legacyUia2653dac4a => 'Megjegyzések';

  @override
  String get legacyUie963907dac => 'Eltávolítás';

  @override
  String get legacyUi0fcc6594fc => 'A kötődés eltávolítása';

  @override
  String get legacyUi48666118ca => 'Metadata row eltávolítása';

  @override
  String get legacyUif96ba1e583 =>
      'A járművek elosztását eltávolítani ebből a sofőrből?';

  @override
  String get legacyUi0165f7088a => 'megújulás';

  @override
  String get legacyUib219a06163 => 'Új járművek';

  @override
  String get legacyUi4913250b6c => 'Éves fedezeti felújítás';

  @override
  String get legacyUif192fe3e94 => 'Éves fedezeti felújítás?';

  @override
  String get legacyUi1cce449350 => 'Egyszerre akár 100 járművet is felújíthat';

  @override
  String get legacyUi714c2b126f => 'Egyszerre akár 100 járművet is felújíthat.';

  @override
  String get legacyUibb47b991fe => 'Megújítási kérelmek';

  @override
  String get legacyUiac2377c0dd => 'Gyorsítás ismétlés';

  @override
  String get legacyUi5cc45fda55 =>
      'A válaszok itt jelennek meg, amint a beszélgetés elkezdődik.';

  @override
  String get legacyUid7a41420c8 =>
      'A válaszok itt jelennek meg, amint a jegy beszélgetés kezdődik.';

  @override
  String get legacyUi1f21d9edca => 'A válasz túl hosszú.';

  @override
  String get legacyUi4c7c79f6a9 => 'Válasz üzenet szükséges.';

  @override
  String get legacyUic9e8dd4159 => 'Válasz sikeresen elküldött.';

  @override
  String get legacyUi5ce1bacd48 => 'Válasz küldött';

  @override
  String get legacyUi49072e5767 => 'Válasz (választható választás)';

  @override
  String get legacyUi6e2c712363 => 'Jelentés témája';

  @override
  String get legacyUi0ca4fce136 => 'Jelentés típus';

  @override
  String get legacyUi4857497af3 => 'Új linket kér a Reset';

  @override
  String get legacyUida30a140cc => 'Autófelújításra van szükség?';

  @override
  String get legacyUic26bf60fed => 'Kérelmezett';

  @override
  String get legacyUi1d3cb8a962 => 'Kód visszaadása';

  @override
  String get legacyUi56553100b0 => 'Filterek visszaállítása';

  @override
  String get legacyUibb02ea158c => 'Link vagy token visszaállítása';

  @override
  String get legacyUi3ddc852b26 => 'Észak visszaállítása';

  @override
  String get legacyUi5c4bc97ee5 => 'Jelszó visszaállítása';

  @override
  String get legacyUi4f21821190 => 'válaszolt';

  @override
  String get legacyUi966ea65ee9 => 'Válasz HEX';

  @override
  String get legacyUi3585d7553d => 'Étterem';

  @override
  String get legacyUiab6d02bfbb => 'Az adminisztrátor által korlátozott';

  @override
  String get legacyUic7199d9e95 => 'visszatartás';

  @override
  String get legacyUi9393bfa8e2 => 'Tartózkodási idő';

  @override
  String get legacyUibf1c27deea => 'A pénznemek újratöltésének módja';

  @override
  String get legacyUi2e84dd3c7d => 'Regisztráció Retry';

  @override
  String get legacyUic507a566fc =>
      'Reverse Geocoding Precision - fordított geokódolás';

  @override
  String get legacyUi7148d08646 => 'Ripple megtekintése';

  @override
  String get legacyUic3f104d136 => 'szerepét';

  @override
  String get legacyUib1b392607d => 'futás';

  @override
  String get legacyUi26c35575bf => 'Fuss szenzor';

  @override
  String get legacyUiba51f0a9fa => 'Kezdje el a történelem keresést';

  @override
  String get legacyUia84c30c93c => 'Tisztítás futás';

  @override
  String get legacyUibd4e4bc9f2 => 'SIM-szám';

  @override
  String get legacyUi135447fb8f => 'SIM Egyedül';

  @override
  String get legacyUi3454bbef7f => 'SIM-szolgáltató';

  @override
  String get legacyUi0366e95ddf => 'SIM Szolgáltató (opcionális)';

  @override
  String get legacyUi4636ab9e9a => 'SIM frissítéssel rendelkezik.';

  @override
  String get legacyUi12897d0b88 => 'SIM Álláspont';

  @override
  String get legacyUi1f4f5e7e3c => 'SMTP számla beállítása.';

  @override
  String get legacyUi7d08205aa6 => 'SMTP megmentett hely';

  @override
  String get legacyUia70c3bcf1d => 'San Francisco';

  @override
  String get legacyUi340bbc7875 => 'Műholdak';

  @override
  String get legacyUidb95397447 => 'Megszabadulni .km';

  @override
  String get legacyUifa2984b367 => 'Módosítások mentése';

  @override
  String get legacyUi78fe0922d6 => 'Társaság megmentése';

  @override
  String get legacyUic6606cd51c => 'Konfiguráció mentése';

  @override
  String get legacyUi909bf3e807 => 'Mentse a profilját';

  @override
  String get legacyUif2f3d66a79 => 'Iskolánk';

  @override
  String get legacyUid09c8bca28 => 'SIM számot keresünk…';

  @override
  String get legacyUiabddbf1811 => 'A keresés tevékenységei napló…';

  @override
  String get legacyUi9a99566535 => 'Keresési tevékenységek…';

  @override
  String get legacyUi1321daf435 => 'Megbízott sofőrök keresése';

  @override
  String get legacyUie6ac2b6800 => 'Megbízott járművek keresése';

  @override
  String get legacyUi3a97577679 => 'Elérhető sofőrök keresése';

  @override
  String get legacyUiacd1382ab4 => 'Elérhető járművek keresése';

  @override
  String get legacyUi03ef7546a9 => 'Keresés: by IMEI…';

  @override
  String get legacyUia8854d5f97 => 'Kód keresés…';

  @override
  String get legacyUi411482b8e7 => 'Keresés dátum, tevékenység, kredit, jármű…';

  @override
  String get legacyUi28abc0313d => 'Keresés név szerint';

  @override
  String get legacyUi28f3d064ea => 'Keresés név vagy kategória szerint';

  @override
  String get legacyUi4120e178da => 'Keresés név vagy lemez alapján…';

  @override
  String get legacyUibb6cfd804d => 'Keresés név, e-mail…';

  @override
  String get legacyUi1c1d641fe8 => 'Keresés név, lemez, IMEI, vagy VIN';

  @override
  String get legacyUife32b8f32a => 'Keresés név szerint, pl. IMEI…';

  @override
  String get legacyUibdc6551409 =>
      'Keresés név szerint, lemez, VIN, IMEI, SIM…';

  @override
  String get legacyUiba20cfd893 => 'Keresés referenciával vagy admin-rel…';

  @override
  String get legacyUi45b6baaad3 => 'A napi rekordok keresése…';

  @override
  String get legacyUie43926680a => 'Keresés eszközök log';

  @override
  String get legacyUi26eb1d222b => 'Keresés eszköz típusú…';

  @override
  String get legacyUi98110e65a0 => 'Keresés töltött logók';

  @override
  String get legacyUi48225af1f4 => 'Keresés logó';

  @override
  String get legacyUi20f28ed35b => 'Keresés név, IMEI, SIM, típus';

  @override
  String get legacyUic60723c651 => 'Keresés név, lemez vagy IMEI';

  @override
  String get legacyUi3dadc5cddf =>
      'Keresés név, felhasználónév, e-mail, mobil, jármű, platform…';

  @override
  String get legacyUi0417c5f97b =>
      'Keresés neve, felhasználónév, e-mail, mobil…';

  @override
  String get legacyUi5196e5c8da => 'Keresés helye vagy címe…';

  @override
  String get legacyUic3290fb221 => 'Keresés helyszín…';

  @override
  String get legacyUi60c8ce351b => 'Keresési tervek, valuta, időtartam, ár…';

  @override
  String get legacyUie5483c71e7 => 'Kereső szolgáltató…';

  @override
  String get legacyUi98e27d7b41 => 'Keresés referencia, szolgáltató, partner…';

  @override
  String get legacyUidd77f6ecc1 =>
      'Keresés referencia, szolgáltató, felhasználó, jármű';

  @override
  String get legacyUi0066a752cb => 'Keresés útvonalak név szerint';

  @override
  String get legacyUi502e6eaf2c => 'Keresés: Érzékelők';

  @override
  String get legacyUi0cfffb61af => 'Keresés: Érzékelők…';

  @override
  String get legacyUi233ad2b14f => 'Keresés téma, szám, állapot';

  @override
  String get legacyUid320d41a03 => 'Jegyek keresése';

  @override
  String get legacyUi65da39d5f0 => 'Keressen tranzakciókat…';

  @override
  String get legacyUi25dfae4e3a => 'Trips keresés';

  @override
  String get legacyUida80ead473 => 'A nem használt felhasználók keresése…';

  @override
  String get legacyUie5b2404515 => 'Keresés felhasználók, járművek…';

  @override
  String get legacyUi8cdc4c0930 => 'Keresés: Users…';

  @override
  String get legacyUi2e4b72c10c => 'Kereső jármű';

  @override
  String get legacyUi1bd54471c2 => 'A járművek keresése…';

  @override
  String get legacyUiba537c59ae =>
      'Keresés jármű, lemez, VIN, IMEI, SIM, felhasználó…';

  @override
  String get legacyUi4a54a9e6db => 'Kereső jármű, lemez, VIN, IMEI, SIM…';

  @override
  String get legacyUi5780b5d6bf => 'Keresés: Járművek';

  @override
  String get legacyUi50efae1b5f => 'Keresse meg a járművet név szerint, pl…';

  @override
  String get legacyUib09b43245d => 'Keresés: Járművek…';

  @override
  String get legacyUif54fbca187 => 'Keresés…';

  @override
  String get legacyUifaaee5e23e => 'Válassza ki: SIM';

  @override
  String get legacyUi69cc521201 => 'Válasszon országot';

  @override
  String get legacyUi400a58f1cc =>
      'Válasszon egy tartományt a történelem betöltéséhez.';

  @override
  String get legacyUie216b735f0 => 'Válasszon ki először egy felhasználót.';

  @override
  String get legacyUie965317576 => 'Válasszunk ki először egy járművet!';

  @override
  String get legacyUia72bd23c12 =>
      'Válasszon ki egy járművet, álljon meg a küszöbértéket és a dátum időtartamot.';

  @override
  String get legacyUi29c9360313 => 'Válasszon adminisztrátort';

  @override
  String get legacyUi8a152d2c3f => 'Válassz legalább egy megújuló járművet';

  @override
  String get legacyUi5573da8514 => 'Válassza ki: legalább one Jármű';

  @override
  String get legacyUi42303635fc => 'Válassza ki: Város';

  @override
  String get legacyUi9915f6e5c2 => 'Válasszon színt';

  @override
  String get legacyUia96ce92893 => 'Válassza ki a templom parancsot';

  @override
  String get legacyUi59ee76bad1 => 'Válassza ki: Ország';

  @override
  String get legacyUi74c388ab91 => 'Válasszon ki dátum időtartamot';

  @override
  String get legacyUi46bfa11b12 => 'Válassza ki: Eszköztípus';

  @override
  String get legacyUidba2e6bd04 => 'Válasszon ki dokumentum típusát';

  @override
  String get legacyUi386f8ba9d0 => 'Válassza ki az elsődleges felhasználót';

  @override
  String get legacyUic7a9e8ea6a => 'Válasszon szolgáltatót';

  @override
  String get legacyUib350802ae1 => 'Válassza ki: Állam';

  @override
  String get legacyUi905d012288 => 'Válassza ki: Típus';

  @override
  String get legacyUib8a1d9de7d => 'Válasszon felhasználót';

  @override
  String get legacyUie574e3a29d =>
      'Válasszon olyan járműveket, amelyek ugyanazzal a tervvel rendelkeznek';

  @override
  String get legacyUi07f0f61db9 => 'A kiválasztott fájl üres.';

  @override
  String get legacyUi9bc2575c39 => 'Küldés';

  @override
  String get legacyUi0ad7c21624 => 'Küldjön parancsot';

  @override
  String get legacyUi9b48248439 =>
      'Küldjön egy parancsot a történelem megtekintéséhez.';

  @override
  String get legacyUi724aa54b02 => 'Rendelkezik a járművel?';

  @override
  String get legacyUic70a890d14 => 'Küldjön üzenetet';

  @override
  String get legacyUia89d641794 => 'Küldjön kérelmet';

  @override
  String get legacyUib8ec554332 => 'A linket küldjük vissza';

  @override
  String get legacyUi1aba33d6c2 => 'Küldjön tesztet';

  @override
  String get legacyUifc552c754d => 'Küldjön teszt emailt';

  @override
  String get legacyUi17b874d289 => 'Küldjön';

  @override
  String get legacyUi679e8f61b9 => 'Küldő név';

  @override
  String get legacyUi73dcba5635 => 'A szenzor története';

  @override
  String get legacyUia14460cfb3 => 'Történelmi szenzorok';

  @override
  String get legacyUia9bc44292f => 'Sensor akciók';

  @override
  String get legacyUi18d80b838f => 'A szenzor eltávolítása.';

  @override
  String get legacyUi711bf35988 => 'Érzékelők';

  @override
  String get legacyUi48380dd0e2 => 'Sensorok nem elérhető';

  @override
  String get legacyUi35f49dcfbf => 'Szólj';

  @override
  String get legacyUi2d7bb03171 =>
      'A küldött parancsok és a készülékre adott válaszok itt jelennek meg.';

  @override
  String get legacyUi1d5d1effa9 => 'Szerverek URL';

  @override
  String get legacyUif85e6f1bdc => 'Server időtartama';

  @override
  String get legacyUi10802e852c => 'Szerver Idő';

  @override
  String get legacyUi7ef53dd844 =>
      'A szolgáltatás lejáratát a regisztráció követheti.';

  @override
  String get legacyUi2ad34ef4cf => 'Szolgáltatási terv';

  @override
  String get legacyUi2bacd5f581 => 'Szolgáltatás kezdete';

  @override
  String get legacyUiaa02a8d843 => 'Motoros órák';

  @override
  String get legacyUi837c0d47b5 => 'A szögesfémek';

  @override
  String get legacyUiaef97bb06a => 'Mentett beállítások';

  @override
  String get legacyUi96a0dc481b => 'Vásárlás';

  @override
  String get legacyUi5e65ca08ed => 'Rövid címek';

  @override
  String get legacyUi4c742d5133 => 'Geofence bemutató';

  @override
  String get legacyUi5abbf34ba3 => 'Történelem bemutatása';

  @override
  String get legacyUi8268618610 =>
      'Animált impulzusok megjelenítése a futó járművek körül';

  @override
  String get legacyUi25911d48e0 => 'Több megjelenítése';

  @override
  String get legacyUi50b47f1483 => 'Érdekességek megjelölése a markerekkel';

  @override
  String get legacyUib7f93469b9 => 'Részletesebben TRADITOR TRADE';

  @override
  String get legacyUi510904927e =>
      'A jármű neve a térképen található ikon mellett';

  @override
  String get legacyUi6e61e47d5c =>
      'A sötét háttérben látható. PNG, JPG, SVG és WEBP. Max 5 MB.';

  @override
  String get legacyUi39e4052ecf =>
      'fényes háttérben látható. PNG, JPG, SVG és WEBP. Max 5 MB.';

  @override
  String get legacyUi894bc414e6 => 'aláírás';

  @override
  String get legacyUi69c2037890 => 'Skip vége';

  @override
  String get legacyUia8522e4c9d => 'Skip indulás';

  @override
  String get legacyUi33dcec9ce4 => 'Lassú';

  @override
  String get legacyUicf606d0913 => 'Lassabb';

  @override
  String get legacyUi339c1ea94b => 'Szociális baloldal';

  @override
  String get legacyUi3db7211438 => 'SIM kártyás';

  @override
  String get legacyUi66758a74bc => 'Fekete adminisztrátorok';

  @override
  String get legacyUi3655295cb4 => 'Fekete eszközök';

  @override
  String get legacyUi3a21e72182 => 'Fekete sofőrök';

  @override
  String get legacyUi1e891a0102 => 'Fekete csapat';

  @override
  String get legacyUi6d1ba980e8 => 'Fekete felhasználók';

  @override
  String get legacyUi2512bda9e7 => 'Fekete járművek';

  @override
  String get legacyUi6da13addb0 => 'Forrás';

  @override
  String get legacyUi6ace449732 => 'déli';

  @override
  String get legacyUi2d2cb022bc => 'Sebesség';

  @override
  String get legacyUi8a14aeec13 => 'sebesség multiplikátor';

  @override
  String get legacyUid6a0aaa660 => 'sebesség variáció';

  @override
  String get legacyUi09a7707087 => 'Kezdődik a manuális';

  @override
  String get legacyUi7e244fee11 =>
      'A befejezés időpontja előtt kell elkezdeni.';

  @override
  String get legacyUia725020675 => 'Állam';

  @override
  String get legacyUi4e5c9805af => 'Állam (optional)';

  @override
  String get legacyUic01247416e => 'Állam kötelező';

  @override
  String get legacyUiedde30a0b6 => 'Állapot ';

  @override
  String get legacyUia0539c7e7a =>
      'Az állapotelosztás nem áll rendelkezésre ebben a tartományban.';

  @override
  String get legacyUie4fe064446 => 'Pár perc megállás';

  @override
  String get legacyUif32715a2f1 => 'Stopper jelölés';

  @override
  String get legacyUi5ca845e914 => 'utca, épület, terület…';

  @override
  String get legacyUi4d08ec5874 => 'Strippel';

  @override
  String get legacyUi8de713bd12 => 'Alkalmazók';

  @override
  String get legacyUi97a0373212 => 'A felhasználó által létrehozott.';

  @override
  String get legacyUi5cae4f427b => 'A felhasználó eltávolította.';

  @override
  String get legacyUi2cc74ff5c3 => 'Felhasználó neve alatt';

  @override
  String get legacyUie44d50f72d => 'A felhasználó frissítése.';

  @override
  String get legacyUibd3159ff21 => 'A téma szükséges.';

  @override
  String get legacyUi6844979e4f =>
      'A témának legalább egy betűt vagy számot kell tartalmaznia.';

  @override
  String get legacyUid6981f7476 => 'aláírni';

  @override
  String get legacyUia547aab586 => 'Regisztrálj az email frissítésre';

  @override
  String get legacyUid7932a2917 => 'Sikeres';

  @override
  String get legacyUib879505819 => 'Támogatás jegyek';

  @override
  String get legacyUi848eed0fbd => 'Tags  Székely';

  @override
  String get legacyUi8c7e01ee22 => 'A komposzt (komposzt elválasztva)';

  @override
  String get legacyUi1df356a49e =>
      'Koppintson a térképre, vagy adja meg a koordinátákat a POI. helyre.';

  @override
  String get legacyUi61ad50a9b9 => 'Célpont';

  @override
  String get legacyUi78560d88ef => 'A csapat aktiválódott.';

  @override
  String get legacyUid8f82f6030 => 'Csapattevékenység';

  @override
  String get legacyUi8aef227384 => 'A csapat deaktiválva.';

  @override
  String get legacyUi72df525608 => 'A csapat tagja létrehozott.';

  @override
  String get legacyUi07fed9d9b3 => 'A csapat tagja frissült.';

  @override
  String get legacyUi0194c31b6d => 'Csapatjogosultságok frissítése';

  @override
  String get legacyUi6730423d83 => 'Telemetria részletek';

  @override
  String get legacyUieef4095d19 => 'Telemetriai naplózás';

  @override
  String get legacyUif8d42e6122 => 'Telemetriai dátumtartomány';

  @override
  String get legacyUi3ec1ae061c => 'templom';

  @override
  String get legacyUi7200f86ae5 => 'Mobil Push teszt';

  @override
  String get legacyUi8b9bbdf230 => 'Push teszt';

  @override
  String get legacyUi8135cd8fa3 =>
      'Az ügyfél friss kérelmet is létrehozhat. A gépjármű-szolgáltatást nem hosszabbították meg.';

  @override
  String get legacyUidc46c2859b => 'A link automatikusan lejár.';

  @override
  String get legacyUic77eaa41ef =>
      'A szervezet, amelyet ez a rendszergazda vezet, OpenVTS belül működik.';

  @override
  String get legacyUi461197e42e =>
      'A felhasználó által használt szervezethez tartozik a OpenVTS.';

  @override
  String get legacyUia491398fbb =>
      'A válasz nem tartalmaz még grafikon pontokat.';

  @override
  String get legacyUi214cddfadb =>
      'A válasz nem tartalmazza a legújabb járműveket.';

  @override
  String get legacyUi9e4a7b1c4c =>
      'Az engedély katalógus nem elérhető. A szerkesztés fogyatékos.';

  @override
  String get legacyUiac4a475bbb =>
      'A szerver visszaadta a nem támogatott engedélykatalógust. A szerkesztés fogyatékos.';

  @override
  String get legacyUi8895c1d4b6 =>
      'A feltöltés befejeződött, de az új profilképet a szerver nem küldte vissza.';

  @override
  String get legacyUidbc2f6bd85 => 'Jelenleg nincs elérhető riasztás.';

  @override
  String get legacyUi9b519b14b9 => 'Nincsenek események ezen a napon';

  @override
  String get legacyUi354cfe028c =>
      'Ezek a módosítások globális hozzáférést biztosítanak vagy törölnek. Ezeket a csapat tagjaira alkalmazza?';

  @override
  String get legacyUi0f6cc3a89c => 'Ebben a hónapban';

  @override
  String get legacyUi77528c94d9 => 'Idén';

  @override
  String get legacyUi951f495b34 => 'Ezt a cselekvést nem lehet elhárítani.';

  @override
  String get legacyUi9b646010b8 => 'Ez a fajta fájl nem megengedett.';

  @override
  String get legacyUi1b4785331d => 'Ebben a hónapban';

  @override
  String get legacyUi0e606e3993 =>
      'Ez a mentett dashboard még nem rendelkezik widgetekkel.';

  @override
  String get legacyUi1e191e95f4 => 'Ez a jegyet lezárták.';

  @override
  String get legacyUi8866cb1e0a =>
      'Ez egy számla hitel használatával történik, amikor a jármű jogosult.';

  @override
  String get legacyUi7b72883e07 => 'Ezen a héten';

  @override
  String get legacyUi261bd2f51b => 'Jegyár beszélgetés';

  @override
  String get legacyUie1b858991f => 'Készült a jegyek.';

  @override
  String get legacyUi61322c9a86 => 'Jegy részletek';

  @override
  String get legacyUif1e8e34245 =>
      'Jegyárak részletei nem állnak rendelkezésre';

  @override
  String get legacyUiaa27494c39 => 'Jegyállapot frissítésre került.';

  @override
  String get legacyUiedcd363083 => 'Időzített ki';

  @override
  String get legacyUi768e0c1c69 => 'Cím';

  @override
  String get legacyUie39bf0152d => 'Ma a távolság';

  @override
  String get legacyUif43482f042 => 'A mai napig ing. órák';

  @override
  String get legacyUi7adacb5405 => 'Tovább a status';

  @override
  String get legacyUi6d91e0bb03 => 'Tolerancia';

  @override
  String get legacyUid1bbcb6c01 => 'Tolerancia (a mérőszámok között)';

  @override
  String get legacyUi63cfb27f40 => 'Top ügyfelek';

  @override
  String get legacyUibc6debbc28 => 'Top Performance eszközök';

  @override
  String get legacyUib25928c699 => 'Összesen';

  @override
  String get legacyUia672e7faed => 'Összességében eng. órák';

  @override
  String get legacyUie9511a6560 => 'Teljes körű fogadtatás';

  @override
  String get legacyUia028fce203 => 'Összes felhasználó';

  @override
  String get legacyUi5bcce6c936 => 'Összes Járművek';

  @override
  String get legacyUi7b777b27e0 => 'Motoros órák száma';

  @override
  String get legacyUi8578188376 => 'Összes logó';

  @override
  String get legacyUi0538b10824 => 'Link link QR';

  @override
  String get legacyUi070fb0b6ea => 'Link link törlés.';

  @override
  String get legacyUief1f899cb2 => 'tranzakció részletek';

  @override
  String get legacyUi06d8ffe653 => 'tranzakciós azonosító';

  @override
  String get legacyUi105b1510d9 =>
      'A tranzakciós tevékenység itt jelenik meg, amikor elérhető.';

  @override
  String get legacyUid016e453e5 => 'tranzakció részletek';

  @override
  String get legacyUiab39260fea => 'átmenetek';

  @override
  String get legacyUic10d76c9a4 => 'közlekedés';

  @override
  String get legacyUie82c27ca1d => 'Trip törlés';

  @override
  String get legacyUi4a9e77914e => 'Próbáljon ki egy másik nevet vagy tányér.';

  @override
  String get legacyUi4e653834fa =>
      'Próbáljon ki egy másik keresést vagy szűrőt.';

  @override
  String get legacyUi39d6420eaa => 'Próbáljon ki egy másik keresési kifejezést';

  @override
  String get legacyUi0ba628a33e =>
      'Próbáljon ki egy másik keresési kifejezést.';

  @override
  String get legacyUi10239b38b5 =>
      'Próbálja ki az aktuális szűrőket vagy a keresési lekérdezést.';

  @override
  String get legacyUi2253479cff => 'Próbáld ki a szűrőket.';

  @override
  String get legacyUie3f4c649b5 => 'Próbáljon ki egy másik nevet vagy számot.';

  @override
  String get legacyUi10f570e880 =>
      'Próbáld meg megváltoztatni a szűrőket vagy a keresési lekérdezést.';

  @override
  String get legacyUif28432df1f => 'Próbáld meg cserélni a szűrőket.';

  @override
  String get legacyUi3c86b09439 =>
      'Próbáld meg megváltoztatni a keresést vagy a szűrőket.';

  @override
  String get legacyUi0ba0bd18bf =>
      'Próbálja meg törölni a keresési vagy állapotszűrőket.';

  @override
  String get legacyUi7a2fe508f6 =>
      'Próbáld ki a frissítést! Ha ez továbbra is fennáll, akkor a fiókja még nem rendelkezik értesítési preferenciákkal.';

  @override
  String get legacyUia0b470cb00 => 'Twitter / X';

  @override
  String get legacyUi8981df4d6a => 'Twitter/X';

  @override
  String get legacyUi3deb745651 => 'Típus';

  @override
  String get legacyUie298b0ec36 => 'Típus ';

  @override
  String get legacyUi4b3072dd4e => 'Payload parancs típus';

  @override
  String get legacyUi5712bb4ea1 => 'Manuális típus';

  @override
  String get legacyUi968be8d576 => 'Nem tudod megváltoztatni a jelszót.';

  @override
  String get legacyUi1da33a6b30 => 'Nem tudják megteremteni a városokat.';

  @override
  String get legacyUia4c5468d38 => 'Nem tudjuk feltölteni a cég részleteit.';

  @override
  String get legacyUicbae41853b =>
      'Nem tudjuk beállítani a formanyomtatványokat.';

  @override
  String get legacyUid06763ac1a => 'Nem tudják megteremteni az államokat.';

  @override
  String get legacyUia471ebf750 => 'Nem tudjuk a felhasználókat feltölteni.';

  @override
  String get legacyUibf0bc28bdb => 'Nem tudjuk a járműveket feltölteni.';

  @override
  String get legacyUid73d7a7c96 => 'Nem lehet Nyitott Fájl.';

  @override
  String get legacyUi8ace6e9280 => 'Nem tudjuk megnyitni a képet pick-up.';

  @override
  String get legacyUidcbaa0588e =>
      'Nem tudjuk megnyitni a navigációt erre a járműre.';

  @override
  String get legacyUi14fdbab84b => 'Nem tudjuk megnyitni ezt a csatlakozást.';

  @override
  String get legacyUia457295e9f => 'Nem tudod elolvasni a kiválasztott képet.';

  @override
  String get legacyUi9e97e5bfed => 'Nem tudjuk frissíteni a felhasználókat.';

  @override
  String get legacyUi800f200671 => 'Nem tudjuk frissíteni a státuszt.';

  @override
  String get legacyUice1c9c972b =>
      'Nem tudjuk frissíteni a csapattag státuszát.';

  @override
  String get legacyUib5f12c7d4f => 'Nem tudjuk frissíteni a csapat tagjait.';

  @override
  String get legacyUia046b8ac56 => 'Nem tudjuk frissíteni a szerver URL.';

  @override
  String get legacyUi896bfd3a9a => 'El nem rendelhető';

  @override
  String get legacyUi7be6acc7f8 => 'Nem használt felhasználó?';

  @override
  String get legacyUi05027a8753 => 'Nem használt felhasználó';

  @override
  String get legacyUi2d5a96092e => 'Nem használt jármű';

  @override
  String get legacyUi39fc721248 => 'Visszavonás';

  @override
  String get legacyUice77c2f42c => 'Egyedi kód';

  @override
  String get legacyUif6b935ab33 => 'egység';

  @override
  String get legacyUi07b032b56f => 'Olvasás nélkül';

  @override
  String get legacyUi100cb4d890 => 'Nem támogatott fájltípus.';

  @override
  String get legacyUicb9925a338 =>
      'Nem támogatott formátumok. Használjon PNG, JPG, JPEG vagy WEBP formátumot.';

  @override
  String get legacyUi99974d3476 => 'Nem támogatott widget';

  @override
  String get legacyUieb27a190c0 => 'Ellenőrizhetetlen';

  @override
  String get legacyUi61dcf34e70 => 'Frissítés Jelszó';

  @override
  String get legacyUieae1f5caf5 => 'frissítés állapot';

  @override
  String get legacyUif2f8570ddd => 'frissítve';

  @override
  String get legacyUi22714274a4 => 'Frissítve a';

  @override
  String get legacyUi8bdf057f91 => 'Feltöltés';

  @override
  String get legacyUi9e2628eec4 => 'Dokumentum feltöltése';

  @override
  String get legacyUidcad7d982a => 'Töltse fel a dokumentumot, hogy elkezdje.';

  @override
  String get legacyUi73183a7050 => 'Dokumentum feltöltése';

  @override
  String get legacyUid714896782 =>
      'A járművekhez kapcsolódó dokumentumok feltöltése.';

  @override
  String get legacyUi4b87ccd949 =>
      'Töltse fel a vezetői fájlokat, például engedélyt vagy személyazonosságot igazoló dokumentumokat.';

  @override
  String get legacyUi6aafa80cab => 'időzítés';

  @override
  String get legacyUif1f71137de => 'Használjon erős, egyedi jelszót';

  @override
  String get legacyUid81b6af542 => 'Használd az összes';

  @override
  String get legacyUi5895bc72eb =>
      'A regionális alapértelmezéseket, például a pénznemet, az időzónát és az útválasztást használja.';

  @override
  String get legacyUi81c9245d46 => 'Felhasználói jegyek';

  @override
  String get legacyUi81939432dd => 'Felhasználói akciók';

  @override
  String get legacyUi0abfc13cb8 => 'Felhasználó által kijelölt.';

  @override
  String get legacyUi6188702f9e => 'Felhasználó létrehozott és kiválasztott';

  @override
  String get legacyUi0ba72d0bce => 'Felhasználó törölve';

  @override
  String get legacyUi8fd72dd6f9 => 'Felhasználó szükséges';

  @override
  String get legacyUi5ed13310cc => 'Felhasználó szükséges.';

  @override
  String get legacyUib0b238b57a => 'Felhasználói engedélyek frissítése';

  @override
  String get legacyUia42cd2f9d5 => 'Felhasználó nem rendelkező.';

  @override
  String get legacyUi2355aced23 => 'Felhasználó frissítése';

  @override
  String get legacyUi84c29015de => 'Felhasználónév';

  @override
  String get legacyUib1974b83bc => 'Felhasználói név (opcionális)';

  @override
  String get legacyUi2c7ab350b3 => 'E-mail-cím vagy felhasználónév';

  @override
  String get legacyUi73dbef356e => 'VIN (a választott)';

  @override
  String get legacyUi39852971ee => 'VIN szám';

  @override
  String get legacyUia4aefa35c3 => 'érvényes';

  @override
  String get legacyUi8dce170de2 => 'Érték';

  @override
  String get legacyUi7bac966778 => 'Jármű / Terv';

  @override
  String get legacyUi43188a5960 => 'Autószalon részletek';

  @override
  String get legacyUi2d80c33ed3 => 'jármű események';

  @override
  String get legacyUi4d461104bf => 'járművek lejárata';

  @override
  String get legacyUi9e47ccbff4 =>
      'IMEI járművet kell használni az események betöltéséhez.';

  @override
  String get legacyUi2b51e72835 =>
      'A IMEI járművet az érzékelők betöltéséhez kell használni.';

  @override
  String get legacyUief04c2235a =>
      'A IMEI járművet telemetriai naplók betöltéséhez kell használni.';

  @override
  String get legacyUi62dc158d0e => 'Jármű címke';

  @override
  String get legacyUicb4e4154e4 => 'Céljármű';

  @override
  String get legacyUi92dc53a1bc => 'Jármű Név';

  @override
  String get legacyUi441399c250 => 'Járműválasztás';

  @override
  String get legacyUi2d6ca00998 => 'Járműtípus';

  @override
  String get legacyUi5c931770ef => 'járművek akciók';

  @override
  String get legacyUi6ac26355c9 =>
      'A jármű tevékenységének és a rendszer naplói itt jelennek meg.';

  @override
  String get legacyUi4e4942337f => 'Jármű és terv';

  @override
  String get legacyUi6ec60a25f7 => 'A járművet kiosztották.';

  @override
  String get legacyUia31471cef9 =>
      'A járművek felosztása vagy a jármű frissítése itt jelenik meg.';

  @override
  String get legacyUib7975a2537 => 'Jármű törölve.';

  @override
  String get legacyUiff47117f38 => 'Jármű adatai';

  @override
  String get legacyUia1fbfba50c =>
      'A járművek részletei nem állnak rendelkezésre.';

  @override
  String get legacyUi79c500fa20 => 'Autó esemény dátum Range';

  @override
  String get legacyUie981db4fa0 => 'A járművek eseményei itt jelennek meg.';

  @override
  String get legacyUi7eefc642f4 => 'járműcsoport';

  @override
  String get legacyUi5cd0230ee5 => 'A jármű azonosítója hiányzik.';

  @override
  String get legacyUi39ea43c097 => 'Jármű azonosító száma';

  @override
  String get legacyUida83429197 => 'Jármű Név';

  @override
  String get legacyUi750a5503ac => 'jármű pozíció';

  @override
  String get legacyUi40a1e7dd80 =>
      'A jármű nyilvántartása nem áll rendelkezésre.';

  @override
  String get legacyUi686853d97d => 'A jármű megújításának kifizetése';

  @override
  String get legacyUie1071916e2 => 'A jármű felújítása regisztrált.';

  @override
  String get legacyUibf31403ac2 => 'járművek terjedelme';

  @override
  String get legacyUi3c760a5151 => 'járműszolgálat';

  @override
  String get legacyUi9aafada9ec =>
      'A jármű átvizsgálása nem elérhető. A szerkesztés előtti újratöltés.';

  @override
  String get legacyUia0d9ad9324 => 'Autószolgáltatás frissítése';

  @override
  String get legacyUi97d4120359 => 'járműszolgáltatások';

  @override
  String get legacyUif9709ba7c4 =>
      'A jármű telemetriai frissítése automatikusan halad. A kézi befejezés csak az aktuális megállónál érhető el.';

  @override
  String get legacyUi9644381920 => 'Járműtípus';

  @override
  String get legacyUi8b26242493 => 'Jármű típusú szűrő';

  @override
  String get legacyUi2a37343d0a => 'A jármű nem rendelhető.';

  @override
  String get legacyUif28657d034 => 'Nem elérhető járművek';

  @override
  String get legacyUi917981e400 => 'A jármű frissítése.';

  @override
  String get legacyUi02236966b5 => 'érintett járművek';

  @override
  String get legacyUi776abb6631 => 'Járművek assigned';

  @override
  String get legacyUi433457e28d => 'A járművek nem lehetnek feltöltve.';

  @override
  String get legacyUi03128bed90 => 'Ellenőrzés';

  @override
  String get legacyUiaed3b8c6a7 => 'Ellenőrzött';

  @override
  String get legacyUidda6ac27b9 => 'Ellenőrizni';

  @override
  String get legacyUi69bd4ef9fb => 'Megtekintés';

  @override
  String get legacyUi5b9306d29c => 'Fizetések megtekintése';

  @override
  String get legacyUie3c9374cd6 => 'Összes trips megtekintése';

  @override
  String get legacyUib1614cb4e6 => 'Megtekintés / Download';

  @override
  String get legacyUi1b6cc58781 => 'súlyosságú jogsértések';

  @override
  String get legacyUi1fe59390ac => 'Látható';

  @override
  String get legacyUi4fc5a421da => 'Látnivaló admin';

  @override
  String get legacyUi1448afee1d => 'Látható a sofőrnek';

  @override
  String get legacyUib60862f485 => 'pénztárca';

  @override
  String get legacyUic4fe2a7498 => 'Webes push';

  @override
  String get legacyUi2e8a57cc5c => 'Weboldal';

  @override
  String get legacyUib32233ad82 => 'Weboldal URL';

  @override
  String get legacyUica976c5dc6 => 'Heti összehasonlítás';

  @override
  String get legacyUidd322f2dc7 => 'Nyugati';

  @override
  String get legacyUib336fc5587 => 'WhatsApp';

  @override
  String get legacyUi16ec75e229 => 'A címzettek látják a beérkezett dobozban.';

  @override
  String get legacyUi682d44be54 => 'eszközökkel';

  @override
  String get legacyUi0a58e1d0a2 => 'Írj egy válaszot';

  @override
  String get legacyUi126cd2cd36 => 'Írj egy válaszot…';

  @override
  String get legacyUib58c0082b4 => 'Mindannyian elfogtak vagytok.';

  @override
  String get legacyUi558865a16f => 'YouTube - Személyi';

  @override
  String get legacyUid3639ca4df =>
      'Az Ön fiókja nem rendelkezik a jelen szakasz megtekintéséhez szükséges engedélyekkel.';

  @override
  String get legacyUice100fe123 =>
      'A változások el fognak veszni. Ezt a cselekvést nem lehet elhárítani.';

  @override
  String get legacyUi9b3cbed5c4 => 'Nagyítás';

  @override
  String get legacyUi4fc05f2763 => 'Zoom a';

  @override
  String get legacyUia4ae4b24a1 => 'Zoom ki';

  @override
  String get legacyUib6958e3c52 => 'Apikey vagy felhasználónév';

  @override
  String get legacyUib5f203a910 => 'Csehország';

  @override
  String get legacyUif05135d639 => 'biztosítás, engedély';

  @override
  String get legacyUid127ec8ef2 => 'jane@company.com';

  @override
  String get legacyUi216fb6179a => 'km/h, C, V';

  @override
  String get legacyUi7252f9e8d5 => 'Utolsó 7 nap';

  @override
  String get legacyUibbdead93fb => 'Személyazonosság, engedély és engedély';

  @override
  String get legacyUid7cb0327fd => 'engedély, biztosítás';

  @override
  String get legacyUica62660225 => 'noreply@example.com';

  @override
  String get legacyUid043e53c7d => 'Kövér';

  @override
  String get legacyUi11c8ce1244 => 'recipient@example.com';

  @override
  String get legacyUi4b329f8934 => 'Gyorsítás, üzemanyag';

  @override
  String get legacyUi65e012062c => 'support@example.com';

  @override
  String get legacyUi0bd41b4761 => 'Ebben a hónapban';

  @override
  String get legacyUie92d4d638a => 'K/Mó és';

  @override
  String get legacyUia126722ec0 => 'Figyelemre szorul';

  @override
  String get legacyUi51eab2420d => 'Dispatcher akciók';

  @override
  String get legacyUi8bdea32153 => 'Még nincs aktivitás.';

  @override
  String get legacyUi05e3a866c3 =>
      'Az ütemtervet mentették, de néhány utazást nem lehetett generálni.';

  @override
  String get legacyUi2924d70976 => 'Csak dátum';

  @override
  String get legacyUi63f39eeeb7 => 'fix idő';

  @override
  String get legacyUi6930391c64 => 'idő zár';

  @override
  String get legacyUi601d153162 => 'Sok nap';

  @override
  String get legacyUif61eadaf15 => 'Folyamatban';

  @override
  String get legacyUia1bf92eff4 => 'törölt';

  @override
  String get legacyUic7dfb6f1d9 => 'szünetelt';

  @override
  String get legacyUi90303d8df2 => 'befejeződött';

  @override
  String get legacyUi59f1111618 => 'A Trip';

  @override
  String get legacyUi2b613fb829 => 'Nem rendelhető';

  @override
  String get legacyUib564001a58 => 'Elveszett';

  @override
  String get legacyUi736d1eee8e => 'Inaktív jármű';

  @override
  String get legacyUif4330844fd => 'Járműengedélyt zártak be';

  @override
  String get legacyUiabf81c35d4 => 'Vezetőre van szükség';

  @override
  String get legacyUi2c9c1f7914 => 'nem elérhető';

  @override
  String get legacyUi8e9f1d6e54 => 'Nem indult';

  @override
  String get legacyUi4310ed540c => 'Későn';

  @override
  String get legacyUiaccac60339 => 'Kivételt képeznek a sofőrök';

  @override
  String get legacyUi6b535fa681 => 'Nincs Telemetria';

  @override
  String get legacyUi38a9e21ed9 => 'útvonal eltérése';

  @override
  String get legacyUi1f5a1abf2f => 'Teljesen';

  @override
  String get legacyUi5a436b7939 => 'Hozzászólás megjegyzés';

  @override
  String get legacyUi65c821a596 => 'Élő';

  @override
  String get legacyUi189cc40c22 => 'állandó';

  @override
  String get legacyUi41c8e43d9e => 'Gps gépjármű';

  @override
  String get legacyUic1220e845b => 'Flotta menedzser';

  @override
  String get legacyUi601f5ff70b => 'Rendszer automatizálás';

  @override
  String get legacyUi8b57ec8c92 => 'létrehozott feladat';

  @override
  String get legacyUi368e5b125f => 'Elismert feladatok';

  @override
  String get legacyUid00c8926f5 => 'Autószalagok indultak';

  @override
  String get legacyUic4b75c3924 => 'Autóút befejeződött';

  @override
  String get legacyUif98c835c4f => 'A Trip Driver befejeződött';

  @override
  String get legacyUi4bb573b356 => 'Megállt az autó';

  @override
  String get legacyUi52cd528ad4 => 'Autó megállás befejezés';

  @override
  String get legacyUicf338ebe5c => 'A sofőr megállítása befejeződött';

  @override
  String get legacyUi7ef2940c95 => 'Elindult az útvonal elvonása';

  @override
  String get legacyUi55d93aed45 => 'Az útvonal tisztítása';

  @override
  String get legacyUi654c568718 => 'Telemetria nem indult';

  @override
  String get legacyUi66676d64b0 => 'Telemetria nem tisztítható';

  @override
  String get legacyUi2a398797b5 => 'Gyorsítás kezdődött';

  @override
  String get legacyUif7d315eb62 => 'Gyors tisztítás';

  @override
  String get legacyUia22d66c857 => 'Megérkezett';

  @override
  String get legacyUi5a000ad7bd => 'Skipperek';

  @override
  String get legacyUi4028c0c8b4 => 'nem elérhető';

  @override
  String get legacyUi5f174de1cc => 'bizonyíték';

  @override
  String get legacyUi4e91ee6122 => 'Számla időzónák';

  @override
  String get legacyUi4dda6a4505 => 'Összes trips';

  @override
  String get legacyUi523baab918 => 'Jövő';

  @override
  String get legacyUicc6e7b6a29 => 'Késleltetett';

  @override
  String get legacyUie9fab1cf3a => 'Időben befejezett trips';

  @override
  String get legacyUibbb47a7157 => 'Idő százalékos';

  @override
  String get legacyUi944b223791 => 'Távolság km';

  @override
  String get legacyUi7c9352eed6 =>
      'A rövid üzenet az aktuális SMTP config használatával kerül elküldésre.';

  @override
  String get legacyUid173234df0 =>
      'Az ACC a wire/ACC jelentése. Motion = mozgásvesztés.';

  @override
  String get legacyUi598ed2889b => 'Hozzáférési engedélyek';

  @override
  String get legacyUi9a6d95b0c5 => 'Aktív számla';

  @override
  String get legacyUi8d00c06a55 =>
      'Tevékenység, jármű esemény és telemetria naplók';

  @override
  String get legacyUi61cc55aa04 => 'Hozzáadás';

  @override
  String get legacyUiee01d7c402 => 'Hozzáad egy új adminisztrátort';

  @override
  String get legacyUib9b1e23f27 => 'Hozzáad egy új felhasználót';

  @override
  String get legacyUif2f8674f8a => 'Hozzon létre új járművet';

  @override
  String get legacyUi23a75918ab => 'Adopció és növekedés';

  @override
  String get legacyUi80643ec204 => 'előrehaladott tisztítás';

  @override
  String get legacyUicf963e5241 => 'Fejlett szűrők';

  @override
  String get legacyUi3aea7b29d9 =>
      'A fejlett jelentési funkciók nem érhetők el a nyilvános demo-ban. Jelentkezzen be egy OpenVTS fiókkal a flotta jelentések futtatásához, lapjához, megjelenítéséhez és exportálásához.';

  @override
  String get legacyUi056677c12f => 'Súlyos figyelmeztetés';

  @override
  String get legacyUif89ae580e8 => 'Minden szereplő';

  @override
  String get legacyUiaeae2d71be => 'Minden riasztás';

  @override
  String get legacyUic0e8e58c1a => 'Minden forrás';

  @override
  String get legacyUic1cbbe0c5d => 'Engedélyezett eltérés';

  @override
  String get legacyUi826499f6b1 =>
      'Az éves lefedettség és az ügyfélszolgálat különálló.';

  @override
  String get legacyUi40e69b5db3 => 'Elosztott jármű';

  @override
  String get legacyUi6771ade6e8 => 'Mellékletek';

  @override
  String get legacyUi52b258c824 =>
      'Röviden leírja a problémát, és szükség esetén csatolja a fájlokat.';

  @override
  String get legacyUi2f3b5c55bc => 'Browse';

  @override
  String get legacyUi00189ab9b2 => 'CSV templom';

  @override
  String get legacyUi19db82215d =>
      'Változtassa meg a jelszavát, hogy biztonságos hozzáférést biztosítson a fiókjához.';

  @override
  String get legacyUi3f657f29e6 => 'Válasszon új jelszót';

  @override
  String get legacyUicbd1538094 =>
      'Válassza ki, hogy a jármű figyelmeztetések, túlzott sebességű események és geofence események hogyan érnek el Önt.';

  @override
  String get legacyUic7cd13c042 =>
      'Válassza ki a felhasználó számára elérhető oldalakat és jelentéseket. A módosítások korlátozzák azt a hozzáférést is, amelyet az alfelhasználóknak adhatnak.';

  @override
  String get legacyUibe10f5c042 =>
      'Válassza ki, hogy ez a tag mit láthat, szerkeszthet és törölhet. Saját vonatkozik a rekordok; Globális vonatkozik az egész fiókot.';

  @override
  String get legacyUi7834f4a6f4 =>
      'Válassza ki, hogy hol érhető el a figyelmeztetés az értesítési csoporthoz.';

  @override
  String get legacyUic23350ccde => 'Részletek parancsnokság';

  @override
  String get legacyUib2c253ba1c =>
      'Töltse ki az alábbi szakaszokat. A kötelező mezőket csillaggal (*) jelölték meg.';

  @override
  String get legacyUia2b4ac96b2 =>
      'Teljesített utazások szolgáltatási dátum szerint. A következő feladatok Trips-ben érhetők el.';

  @override
  String get legacyUib3feb31fcb => 'Konfigurálja jelentését';

  @override
  String get legacyUi878b163022 => 'Megerősítse a tisztítást';

  @override
  String get legacyUi9041d3c666 =>
      'Vegye fel a kapcsolatot a rendszergazdával, hogy járműveket rendeljen.';

  @override
  String get legacyUi8e2fc0ffdc =>
      'Hozzon létre egy kompakt bejelentkezési profilt ellenőrzött hozzáféréssel.';

  @override
  String get legacyUi93c1ed632d =>
      'Geofence, érdekes pontok és útvonalak létrehozása és kezelése.';

  @override
  String get legacyUie4781f0bde => 'Az útvonalak létrehozása és kezelése.';

  @override
  String get legacyUi6571e94148 =>
      'Biztonságos nyilvános linkek létrehozása az élő járműkövetéshez.';

  @override
  String get legacyUie09271eeb7 => 'Megalakultak a : ';

  @override
  String get legacyUidb0d2488de => 'Jelenlegi megbízás';

  @override
  String get legacyUif8ece934c7 => 'Napi teljes távolság';

  @override
  String get legacyUicb47dca7e3 =>
      'Napi összértékek a kiválasztott tartományhoz';

  @override
  String get legacyUi71d6e89bcc => 'Éjszakai vs. nappali vezetés';

  @override
  String get legacyUi2f3c38363d => 'POI törlése';

  @override
  String get legacyUi30c6c6352a => 'Geokerítés törlése';

  @override
  String get legacyUic6f82fca90 => 'Útvonal törlése';

  @override
  String get legacyUie543c4fd0c => 'Demo Workspace • Read-only';

  @override
  String get legacyUi50dd7fb720 => 'Konfiguráció eszköz';

  @override
  String get legacyUi0cf40756a6 => 'Működési határok megtervezése és kezelése.';

  @override
  String get legacyUi243f6cfeec => 'Kilométerek vezetése';

  @override
  String get legacyUie30d463652 =>
      'A sofőr részletei nem állnak rendelkezésre.';

  @override
  String get legacyUi251b80c58c => 'E-mail előfizetés';

  @override
  String get legacyUibe482973b9 => 'Lehetőség SMTP';

  @override
  String get legacyUi21685f000f =>
      'Végezze el a munkamenetet ezen az eszközön.';

  @override
  String get legacyUide4f0c9387 => 'Események szűrő';

  @override
  String get legacyUi6e74f5ccbd => 'Események típusok szerint';

  @override
  String get legacyUi74bbe75120 => 'Hamarosan lejár';

  @override
  String get legacyUi8d00705083 => 'Expiry dátum';

  @override
  String get legacyUi0da7bfa1a0 => 'Érkezési dátum (opcionális)';

  @override
  String get legacyUi86baf678e1 => 'Kudarcok a Rózsában';

  @override
  String get legacyUi2b1d93a2c6 => 'Szűrő Tevékenységi naplók';

  @override
  String get legacyUi9a4184cef3 =>
      'Szűrő adminisztrátor és dátumtartomány szerint.';

  @override
  String get legacyUi96e578211a => 'Szűrők';

  @override
  String get legacyUi5360d40661 => 'Flotta OS';

  @override
  String get legacyUi03d25e01e5 => 'Keresésből generálva';

  @override
  String get legacyUi4d8abbdc5d => 'Generált jelentés';

  @override
  String get legacyUie16305f8b0 => 'A nemzedék kudarc';

  @override
  String get legacyUid81feb6ae1 => 'Kapjon történelmet';

  @override
  String get legacyUi6fa6308619 =>
      'Értesítse, ha a kijelölt járművek eltérnek.';

  @override
  String get legacyUi4b6d6a3015 => 'Fontos';

  @override
  String get legacyUic5288872fd =>
      'Az inaktív útvonalak archiválva maradnak, de láthatóak.';

  @override
  String get legacyUi44caf74675 => 'Inbox beállítások';

  @override
  String get legacyUi3f33f2e865 =>
      'A teljes útvonalat is bele kell foglalni, pl. http://192.168.1.10:3000/api';

  @override
  String get legacyUi1919090902 => 'Utolsó login: ';

  @override
  String get legacyUi1c747b4f98 => 'Legújabb szerver akciók';

  @override
  String get legacyUi9e1bba7129 => 'Legutóbbi időszak';

  @override
  String get legacyUi72da77c7b7 =>
      'Az élő koordináták nem állnak rendelkezésre a jármű számára.';

  @override
  String get legacyUi3e893cdfd5 => 'A készülékek típusai és szolgáltatói…';

  @override
  String get legacyUi93fe7c05af => 'Betöltés: Dokumentum types…';

  @override
  String get legacyUi75e940ee30 => 'Történelem rakodás';

  @override
  String get legacyUi59c3981787 => 'Történelem töltés…';

  @override
  String get legacyUibbe4cbd55c => 'Betöltés: Profil';

  @override
  String get legacyUica88017dfa => 'A feliratkozás állapotának feltöltése…';

  @override
  String get legacyUid1ccf4c3e4 => 'Betöltés: Járművek…';

  @override
  String get legacyUif4e14815b1 => 'Login mint admin';

  @override
  String get legacyUi353bd1ef01 => 'Kategória szerinti naplózás';

  @override
  String get legacyUib2af2f11de => 'Logó a szinten';

  @override
  String get legacyUi8c97e4f07d =>
      'Kezelje a flottahoz kapcsolódó illesztőprogramokat és alfelhasználókat.';

  @override
  String get legacyUi41948edc3a =>
      'Kezelje a vezetőket, feladatok, dokumentumok és tevékenységek.';

  @override
  String get legacyUi93b23afae0 =>
      'Fontos helyszínek és operatív pontok kezelése.';

  @override
  String get legacyUi68669149c0 =>
      'A felhasználók és a jármű hozzáférésének kezelése.';

  @override
  String get legacyUi9fcd87c64d => 'Az előfizetési árképzési tervek kezelése.';

  @override
  String get legacyUi274ef56d8e =>
      'Transzferek kezelése és jármű-előfizetések megújítása';

  @override
  String get legacyUiff92dafaaf =>
      'A felhasználók, a bejelentkezési hozzáférés, a kapcsolatok és a hozzárendelt járművek kezelése.';

  @override
  String get legacyUib42578bf99 =>
      'A kézi kifizetések sikeres benyújtás után frissítik a tranzakciókat és az elemzéseket.';

  @override
  String get legacyUi421878a774 => 'Térkép adatai © Google';

  @override
  String get legacyUi2cf55e0f5b => 'Térkép részletek';

  @override
  String get legacyUi9a3aa11de5 => 'Térkép típusa';

  @override
  String get legacyUi09d3670056 => 'Max 10 MB. Blokkolva: exe, js, html, htm';

  @override
  String get legacyUife0c6bc7dd => 'Push diagnosztika mobil';

  @override
  String get legacyUif6f444180f =>
      'Az üzemidő, a függőségek és a biztonságos szolgáltatási műveletek nyomon követése';

  @override
  String get legacyUi1a63cbf994 => 'Új link';

  @override
  String get legacyUia40ad15529 => 'Új támogatási jegyek';

  @override
  String get legacyUi9f2d2d7331 =>
      'Nincs konfigurált felhasználói dokumentumtípus.';

  @override
  String get legacyUi9ec5ec0752 =>
      'Nincs aktív geofence - minden geofence beleértve.';

  @override
  String get legacyUi0a181de203 =>
      'Nincs elérhető adminisztrátor. Húzza fel a frissítést, és próbálja meg újra.';

  @override
  String get legacyUi43f32b9b9d => 'Nincs kapcsolattartási információ';

  @override
  String get legacyUie55a0728f0 => 'Nem várható előrejelzés';

  @override
  String get legacyUi115fe0fac7 => 'Nincsenek csoportok találhatók';

  @override
  String get legacyUida501f43fd => 'Növekedési adatok még nincsenek.';

  @override
  String get legacyUi454fe267a7 => 'Nem metafizikai';

  @override
  String get legacyUi2540cc1f1a => 'Nincs megújítási kérelem.';

  @override
  String get legacyUi7cd1d44b3c => 'Nem talált rekordot.';

  @override
  String get legacyUi658e79f9dc => 'Nincsenek találatok';

  @override
  String get legacyUif018f94f6e =>
      'A kiválasztott jelentésszűrőkkel nem egyeztek meg a sorok.';

  @override
  String get legacyUibddbb17fc4 => 'Nincs kiválasztás = Minden';

  @override
  String get legacyUi9aba7bbe44 => 'Nincs kiválasztás = minden geofence.';

  @override
  String get legacyUifd548f1c32 =>
      'Nincs érzékelő konfigurálva ehhez a járműhöz';

  @override
  String get legacyUi162d1ddec0 => 'Csapat tevékenység nem található.';

  @override
  String get legacyUi8f91f15684 => 'GPS helyezési pont';

  @override
  String get legacyUi74ac3b3d0d => 'Nem rendelhető jármű.';

  @override
  String get legacyUia26d9edac3 => 'Nincs jármű, amelyet a fiókjába rendelt';

  @override
  String get legacyUie4b1dbf423 => 'Nem található Járművek';

  @override
  String get legacyUi6eef664840 => 'Egyik sem';

  @override
  String get legacyUif8ae6c8bbe => 'Nem elismerik';

  @override
  String get legacyUia92e15bc0a => 'Értesítés preferenciák';

  @override
  String get legacyUic71ffe5d22 => 'Cooldown bejelentés';

  @override
  String get legacyUicb88cbc310 => 'Értesítés, ha a jármű elhagyja az utat';

  @override
  String get legacyUi0049196b0b => 'Meztelen 10 m';

  @override
  String get legacyUia49d76ddc1 => 'Egy jármű';

  @override
  String get legacyUi0080aaa977 => 'Open VTS';

  @override
  String get legacyUi032a6dcfd8 =>
      'Nyissa meg a támogatási jegyet, hogy áttekintse a teljes beszélgetést.';

  @override
  String get legacyUi50f8c47b2b => 'Nyitott a navigációban';

  @override
  String get legacyUi89202c7fd8 => 'Egyéb dokumentumok';

  @override
  String get legacyUi27b4bf6d1b =>
      'A kiszolgáló ezt a szolgáltatást használja, ha aktív.';

  @override
  String get legacyUi619d7adc2c =>
      'A fizetési mód azonnal megjelenik a tranzakciós listán.';

  @override
  String get legacyUidc32a816e9 =>
      'A megőrzési időszaknál régebbi történelmi sorok véglegesen eltávolítása.';

  @override
  String get legacyUic2ff2762ca => 'Válassza ki: a Fájl';

  @override
  String get legacyUi3585d74456 => 'Aktuális lejárati idő megőrzése';

  @override
  String get legacyUia9a96ec019 => 'Elsődleges';

  @override
  String get legacyUi668c4636aa => 'A kézbesítés bizonyítéka';

  @override
  String get legacyUif702b26481 => 'tranzakciószám szerint számlázva';

  @override
  String get legacyUid03c65244f => 'Újraszámlálás a tervből';

  @override
  String get legacyUi72d5617f3f => 'Legutóbbi tevékenységek';

  @override
  String get legacyUi255e5788a2 => 'Visszaállítsa a számláját';

  @override
  String get legacyUi505dddc915 => 'Frissítés';

  @override
  String get legacyUi54dd5046d0 =>
      'A frissítés a megőrzött értesítési módosításokat a legújabb szerverbeállításokkal helyettesíti.';

  @override
  String get legacyUi199ed09ba9 => 'Hozzáférési jelentés';

  @override
  String get legacyUibd7b4f006d => 'Jelentés egy témáról';

  @override
  String get legacyUi8115c55b47 => 'A jelentések korlátozottak a demo módban';

  @override
  String get legacyUi6b5890ba0b =>
      'Kérje és erősítse meg a OTP-et az e-mail és a WhatsApp szám ellenőrzéséhez.';

  @override
  String get legacyUif7194e6a0d => 'kérések';

  @override
  String get legacyUif25bbab45d => 'Bevételi előrejelzés';

  @override
  String get legacyUiec40affa3e => 'Bevételi trend';

  @override
  String get legacyUic53c3605a0 =>
      'Ügyfél megújítási kérelmek felülvizsgálata. Csak az alkalmazáson kívül ténylegesen kapott kifizetéseket erősítse meg.';

  @override
  String get legacyUiffbfe1e822 => 'Az út megáll';

  @override
  String get legacyUi50eec1a359 => 'futás eredmény';

  @override
  String get legacyUi339225895f =>
      'A tisztítás véglegesen törli az adatokat. Mindig előzetesen látni.';

  @override
  String get legacyUifee1dff0c6 => 'Futás vs megállás';

  @override
  String get legacyUi0fb59422f6 => 'minták';

  @override
  String get legacyUide6472b8d3 => 'Válassza ki: Dátumtartomány';

  @override
  String get legacyUia35cfe395a => 'Válasszon csoportot';

  @override
  String get legacyUi2564e1a2c5 => 'Válasszon szenzort';

  @override
  String get legacyUifea7a520f3 => 'Jármű kiválasztása';

  @override
  String get legacyUi70037936c0 => 'Válassz jegyet';

  @override
  String get legacyUieeaf903bb8 => 'Válasszunk ki először egy járművet';

  @override
  String get legacyUiad7a8a1750 =>
      'Válasszon ki egy rendszergazdát, írja le a problémát, és szükség esetén csatolja a fájlokat.';

  @override
  String get legacyUi9bb7b69035 => 'Válasszon legalább egy országot';

  @override
  String get legacyUifcfe92e583 => 'Válasszon Dashboard';

  @override
  String get legacyUif9f50c1c30 =>
      'Válassza ki a járműveket, a dátumtartományt és a szűrőket, majd generáljon az eredmények megtekintéséhez.';

  @override
  String get legacyUi0e40d8b0bf => 'Válogatott járművek';

  @override
  String get legacyUi43e146fb62 => 'Server egészségügyi monitoring';

  @override
  String get legacyUi644899c565 =>
      'A szolgáltatás lejárati ellenőrzése Live Tracking. Vegye fel a kapcsolatot az adminisztrátorával a megújítás érdekében. A megújítási kérelem nem hosszabbítja meg a szolgáltatást, amíg a kifizetést meg nem erősítik.';

  @override
  String get legacyUi5cbd584046 => 'szolgáltatások';

  @override
  String get legacyUi758d7f7281 => 'Set Aktív';

  @override
  String get legacyUi7c9275ee4b => 'Set Inaktív';

  @override
  String get legacyUiddbe3ed1a3 => 'A szokásos expired';

  @override
  String get legacyUi7b53693e94 => 'Megosztás linken';

  @override
  String get legacyUidc1649a16c => 'Kijelentkezés';

  @override
  String get legacyUi2f32be1dc7 => 'aláírás';

  @override
  String get legacyUi51070e69d1 => 'weboldal fotó';

  @override
  String get legacyUi93773568cf => 'sebességkorlátozás';

  @override
  String get legacyUicb672694bb => 'Állami szűrő';

  @override
  String get legacyUi511404ce3b => 'Státusz elosztás';

  @override
  String get legacyUie54e98e0cb => 'megállás';

  @override
  String get legacyUie48d04b2b6 =>
      'A Frontend/Backend/Listener leállítása kikapcsolhatja Önt az alkalmazásból. Ez az oldal lehetővé teszi a Start és újraindítást ezeken a szolgáltatásokon, de a Stop le van tiltva.';

  @override
  String get legacyUi16b45ef102 => 'Sikerek, várakozások és kudarcok';

  @override
  String get legacyUi12b71c3e0f => 'Összefoglaló';

  @override
  String get legacyUied9177cab1 => 'Metrikus rendszer';

  @override
  String get legacyUie20a879f45 =>
      'Kattintson a Geofence értesítések szerkesztésére';

  @override
  String get legacyUiac8b906fca => 'Céljármű';

  @override
  String get legacyUib644561145 => 'Telemetriai naplózás';

  @override
  String get legacyUi7840676a23 => 'Telemetriai naplózás';

  @override
  String get legacyUi4ee3736ca6 =>
      'Ezt a cselekvést nem lehet elhárítani. A sofőr és a kapcsolódó feladatok eltávolításra kerülnek.';

  @override
  String get legacyUi3575c0aec8 =>
      'Ez a művelet véglegesen eltávolítja az alfelhasználót és visszavonja a jármű hozzáférését. Ezt nem lehet eltávolítani.';

  @override
  String get legacyUi7f3d98b829 =>
      'A linket nem lehet törölni, mert hiányzik az azonosítója.';

  @override
  String get legacyUi4e81e87c37 =>
      'Ezzel véglegesen törli a megőrzési időnél régebbi adatokat. Nem lehet elhagyni.';

  @override
  String get legacyUid8b029df5c =>
      'Ez a nyilvános követési link azonnal leáll. Ezt a cselekvést nem lehet elhárítani.';

  @override
  String get legacyUida735ce16c =>
      'Ez a jelentés nem érhető el az Ön fiókjához.';

  @override
  String get legacyUidf3e8a5fdd =>
      'Ez a jegy lezárult vagy megoldódott. A válaszok fogyatékkal élnek.';

  @override
  String get legacyUif9c732c3c6 =>
      'Ez a jegyet lezárták. A Válasz újra megnyithatja vagy áthelyezheti az In Progresszba a háttérbeállítási viselkedés alapján.';

  @override
  String get legacyUif3a8370f38 => 'Összes bevétel';

  @override
  String get legacyUie273941b29 => 'Összes valuta';

  @override
  String get legacyUiaa7d3d7dd9 => 'tranzakciók története';

  @override
  String get legacyUib174443b0e => 'tranzakciók és bevételek';

  @override
  String get legacyUi9dda9aa776 => 'Trip';

  @override
  String get legacyUic948ed8076 => 'Triple bizonyítékok';

  @override
  String get legacyUid67a44f68d =>
      'Próbálja ki a szűrőket vagy a dátumtartományt.';

  @override
  String get legacyUi078f02fe7b => 'Nem tudok dokumentumokat feltölteni';

  @override
  String get legacyUi3b37311cd6 => 'Nem tudják megírni a történelmet';

  @override
  String get legacyUicaa5bd27e5 => 'Nem tudjuk a logót betölteni';

  @override
  String get legacyUi92078d350e => 'Nem tudják a kifizetéseket';

  @override
  String get legacyUi5db77ece1a => 'Nem tudok profilot feltölteni';

  @override
  String get legacyUi081863e321 => 'Nem tudják megrendelni a jegyek';

  @override
  String get legacyUi11f14b7638 =>
      'A cég identitásának és a közösségi linkeknek a frissítése.';

  @override
  String get legacyUieb58c61a89 =>
      'Személyes és címadatok frissítése. A módosítások csak akkor kerülnek mentésre, ha megerősíti.';

  @override
  String get legacyUid19cf73ae1 => 'frissítve ';

  @override
  String get legacyUi9db8e8ec0b =>
      'Használja az élő térkép jármű listáját, majd válassza ki a megállási küszöböt és a dátum időtartamát.';

  @override
  String get legacyUid337d1a0d6 => 'Variációk előzetes';

  @override
  String get legacyUi63dfad55e0 => 'Járműinformációk';

  @override
  String get legacyUi7f4567c8c2 => 'Jármű élő állapot';

  @override
  String get legacyUiceedc505bd => 'Jármű Állapot';

  @override
  String get legacyUi1f41948d84 => 'jármű esemény';

  @override
  String get legacyUid3aee04e65 => 'Geofence Matrix gépjárművek';

  @override
  String get legacyUiefd8355920 => 'Megtekintés Összes';

  @override
  String get legacyUi50ad3280e1 => 'Jármű megtekintése';

  @override
  String get legacyUi2c3c7c93f8 =>
      'A fizetések, hitelek, terhek és számlázási nyilvántartások megtekintése.';

  @override
  String get legacyUi7d9ff4f0de => 'láthatóság';

  @override
  String get legacyUi79c6a6033a => 'Látnivalók admin';

  @override
  String get legacyUied0069155f => 'A felhasználó számára látható';

  @override
  String get legacyUia56d85fb20 =>
      'A webes böngészők megkövetelik, hogy a kiszolgáló engedélyezze a kereszt-eredetű kéréseket (CORS). Ha a bejelentkezés nem sikerül csatlakozási hiba miatt, engedélyezze a CORS funkciót a kiszolgálón.';

  @override
  String get legacyUi4dd079044f => 'Egész utazás';

  @override
  String get legacyUi4515b6c7b7 => 'Az Ön napja';

  @override
  String get legacyUi50f19ac0b4 =>
      'A dokumentumok és a flotta menedzser által megosztott dokumentumok.';

  @override
  String get legacyUi4e697d55ce =>
      'A szoftver tulajdonosával kötött tranzakciók.';

  @override
  String get legacyUi678830983a => '- a payload a megjelenítéshez szűkített -';

  @override
  String legacyUi1e22f79cd9(Object value1) {
    return 'Forgatás $value1';
  }

  @override
  String legacyUi57fdb35e30(Object value1) {
    return '$value1 Nem elérhető';
  }

  @override
  String legacyUi1fd3e5084a(Object value1) {
    return '$value1 találat';
  }

  @override
  String get legacyUie16f97dcfd => 'Tisztán történelem';

  @override
  String legacyUiabd4cd39b9(Object value1) {
    return '$value1 pont';
  }

  @override
  String legacyUi90eaac7e8b(Object value1) {
    return '$value1 megálló';
  }

  @override
  String legacyUi865d65baea(Object value1) {
    return '$value1 Gyorsítás';
  }

  @override
  String legacyUi7326be7e87(Object value1, Object value2) {
    return '$value1 $value2 max';
  }

  @override
  String legacyUi5fd7f54937(Object value1, Object value2) {
    return '$value1 $value2 sz.';
  }

  @override
  String legacyUi5f2ee53a4c(Object value1) {
    return '$value1 futás';
  }

  @override
  String legacyUi5c24a04874(Object value1) {
    return '$value1 Megszűnt';
  }

  @override
  String legacyUi2b4b82c8bb(Object value1) {
    return 'Időtartam: $value1';
  }

  @override
  String legacyUi27a82a7136(Object value1) {
    return '$value1 Vezetés';
  }

  @override
  String legacyUi92edf7854b(Object value1) {
    return '${value1}Járművek';
  }

  @override
  String get legacyUi5d12bd5355 => 'Lejátszás';

  @override
  String get legacyUi4e39567064 => 'A megjegyzés (opcionális)';

  @override
  String get legacyUi932fc13e7f => 'Cím (választható)';

  @override
  String legacyUi2c904359f5(Object value1) {
    return 'A fájl túllépte a $value1 MB határértéket';
  }

  @override
  String legacyUi66db457b99(Object value1) {
    return 'Nem támogatott formátumok. Megengedett száma: $value1';
  }

  @override
  String get legacyUia7cf7b25a7 => 'helyettesítő';

  @override
  String legacyUidf1d5f2730(Object value1) {
    return 'E-mail küldés a $value1';
  }

  @override
  String get legacyUi044b852f30 => 'Jelszó megjelenítése';

  @override
  String get legacyUie40123b4e7 => 'Rejtett jelszó';

  @override
  String get legacyUi82f47c3d4d => 'Email ellenőrzés';

  @override
  String get legacyUib1a273086c => 'WhatsApp ellenőrzés';

  @override
  String legacyUi908e5c8ce5(Object value1) {
    return 'A $value1-ből kiindulva';
  }

  @override
  String get legacyUi33ce417454 => 'Betöltés…';

  @override
  String get legacyUi71ae0ec96e => 'Nem sikerült betölteni - retry';

  @override
  String get legacyUi67c4d0506a => 'nem alkalmazható';

  @override
  String get legacyUia0b1fb2afb => 'A jelszó megerősítése';

  @override
  String get legacyUie2196c3942 => 'Hide Confirm Password megerősítése';

  @override
  String get legacyUi7c073937c6 => 'OTP küldeni az e-mailben';

  @override
  String get legacyUi8532209c49 => 'OTP küldött a WhatsApp-on keresztül';

  @override
  String get legacyUi0d455a4e26 => 'Ellenőrizze az e-mailt';

  @override
  String get legacyUi9cb68a6dd3 => 'WhatsApp ellenőrzés';

  @override
  String legacyUi8cf58d99c1(Object value1) {
    return '$value1 részből';
  }

  @override
  String legacyUif41a1a65a6(Object value1) {
    return 'Az $value1';
  }

  @override
  String legacyUia801634da8(Object value1) {
    return '$value1 törölve.';
  }

  @override
  String legacyUi73f15343e6(Object value1) {
    return 'A $value1. számban megjelentetett';
  }

  @override
  String get legacyUi48138f08cd => 'Adminisztrátor deaktiválása';

  @override
  String get legacyUif9494a277e => 'Aktív adminisztrátor';

  @override
  String get legacyUi13a84a7390 => 'Adminisztrátor aktiválva van.';

  @override
  String get legacyUi8181bbb7c7 => 'Adminisztrátor deaktiválva';

  @override
  String get legacyUid65ded9428 => 'Deaktiválás';

  @override
  String get legacyUi92ef08325a => 'Aktiválás';

  @override
  String get legacyUiacfd05ab80 => 'E-mail nem ellenőrzött';

  @override
  String get legacyUi23c9dd8809 =>
      'Nem tudjuk a járműveket feltölteni. Visszatérő';

  @override
  String legacyUib089c07088(Object value1) {
    return 'GMT $value1';
  }

  @override
  String legacyUi73585fdb6f(Object value1) {
    return 'Hozzáadás $value1';
  }

  @override
  String get legacyUi410bebb5ea =>
      'Nem tudok dokumentumokat feltölteni. Visszatérő';

  @override
  String get legacyUi7f10270c45 =>
      'Nem tudjuk a dokumentumok típusát feltölteni. Visszatérő';

  @override
  String get legacyUid4c2792a72 => 'rejtőzködő';

  @override
  String get legacyUi1b7cd8a9bf => 'Dokumentum frissítve.';

  @override
  String get legacyUi895a77b095 => 'Dokumentum feltöltve.';

  @override
  String get legacyUief6604a13d => 'Dokumentum szerkesztése';

  @override
  String get legacyUif6769b696e => 'A hitelek hozzáadása.';

  @override
  String get legacyUib16dd3b790 => 'A hitelek levonása.';

  @override
  String get legacyUie890b12b34 =>
      'Nincs tranzakció, amely megfelelne a szűrőinek';

  @override
  String get legacyUib71113c83a =>
      'Nem találtak kifizetéseket erre admin. Próbálja meg tisztítani a szűrőket.';

  @override
  String get legacyUi472af48c6d => 'Kézi fizetés elkezdéséhez.';

  @override
  String legacyUi46f7e02bd0(Object value1) {
    return '$value1 Kattintson ide';
  }

  @override
  String legacyUi70d9eead51(Object value1) {
    return 'A téma tartalma $value1 karakter vagy kevesebb.';
  }

  @override
  String legacyUifee6584f1b(Object value1) {
    return 'A leírásnak legalább $value1 karakternek kell lennie.';
  }

  @override
  String legacyUi830e676993(Object value1) {
    return 'Legfeljebb $value1 fájlt tölthet fel.';
  }

  @override
  String legacyUi4e5f407ec5(Object value1) {
    return 'Eltávolított fájlok száma: $value1';
  }

  @override
  String legacyUib5d0b873d0(Object value1) {
    return 'Támogatatlan fájlok eltávolítása: $value1';
  }

  @override
  String legacyUid1740cec1d(Object value1) {
    return 'Fájl mérete meghaladja az 5 MB-ot: $value1';
  }

  @override
  String legacyUie33e0ec27a(Object value1) {
    return 'A válasznak legalább $value1 karakternek kell lennie.';
  }

  @override
  String legacyUid9e484645b(Object value1) {
    return 'A jegyek száma már $value1.';
  }

  @override
  String legacyUiebbf66ef0e(Object value1, Object value2) {
    return 'Ettől: $value1$value2';
  }

  @override
  String legacyUi94cf932307(Object value1) {
    return 'Megalakult $value1';
  }

  @override
  String legacyUib5ae5701b9(Object value1) {
    return 'frissítve$value1';
  }

  @override
  String legacyUi1a150ff203(Object value1) {
    return 'Záró $value1';
  }

  @override
  String get legacyUiec6952e09b => 'frissítés';

  @override
  String legacyUi190040d9d3(Object value1) {
    return 'Néhány fájl több mint 5 MB és eltávolították$value1.';
  }

  @override
  String legacyUi2a432bdd06(Object value1) {
    return 'Helyi képviselő: $value1';
  }

  @override
  String get legacyUi3adb8e50db => 'Csapattag létrehozása a kezdéshez.';

  @override
  String legacyUiabad5c010f(Object value1) {
    return '$value1 engedély';
  }

  @override
  String get legacyUifb91e24fa5 => 'Frissítés';

  @override
  String get legacyUia9d4f0d3b6 => 'Nem frissíthető a jogosultságok';

  @override
  String get legacyUi918bffea2f => 'Aktuális jelszó megjelenítése';

  @override
  String get legacyUifa0245c379 => 'Aktuális jelszó elrejtése';

  @override
  String get legacyUi9a569782b5 => 'Új jelszó megjelenítése';

  @override
  String get legacyUiaa10918381 => 'Új jelszó elrejtése';

  @override
  String get legacyUi39b0c83afa => 'Új jelszó megerősítése';

  @override
  String get legacyUiea6f8ea221 => 'Hide - Új jelszó megerősítése';

  @override
  String legacyUie30362677c(Object value1) {
    return '$value1 regisztrált';
  }

  @override
  String legacyUi060250e9ba(Object value1) {
    return '$value1 számlázás';
  }

  @override
  String get legacyUi53e337d44c => 'Mentse a tervet';

  @override
  String get legacyUi4fc636d1bb => 'A program frissítése.';

  @override
  String get legacyUidc5a367e83 => 'Tervek létrehozása .';

  @override
  String get legacyUi2325fc9152 => 'Nincs elérhető járműtípus';

  @override
  String get legacyUi4e4664e8e9 => 'Válassza ki: Járműtípus';

  @override
  String get legacyUi37282b63dd => 'Betöltés: Users…';

  @override
  String get legacyUide2b4561e4 => 'Nem sikerült betölteni a felhasználókat';

  @override
  String get legacyUif1b918acaf =>
      'Elsődleges felhasználó létrehozása vagy kiválasztása';

  @override
  String get legacyUic96ec8c8a6 => 'Nincs eszköz rendelkezésre';

  @override
  String get legacyUieeed87c94b => 'GPS készülék kiválasztása';

  @override
  String get legacyUie5a3dc6c41 => 'Nincs elérhető terv';

  @override
  String get legacyUi509d83b55f => 'Válasszon árképzési tervet';

  @override
  String legacyUi91c69c8c0d(Object value1) {
    return 'A „$value1” gépjármű létrehozása.';
  }

  @override
  String get legacyUi048e2d12ad => 'A járművet deaktiválták.';

  @override
  String get legacyUib042915cc0 => 'A járművet aktiválják.';

  @override
  String get legacyUi3741f56c60 => 'Sensorok létrehozása';

  @override
  String get legacyUi996e719712 => 'Mentse el a szenzort';

  @override
  String get legacyUiaa9bf6a127 => 'A szolgáltatás nem frissíthető';

  @override
  String legacyUif17fe09e18(Object value1) {
    return '$value1 éves lefedettség megújult';
  }

  @override
  String get legacyUid55d13471f => 'Éves megújulás sikertelen';

  @override
  String get legacyUi2caa5892b7 => 'A szavazás státusza…';

  @override
  String get legacyUid56ae084ba => 'Dokumentum szerkesztése';

  @override
  String get legacyUi47396c4fcf => 'Hozzon létre egy sofőr, hogy elkezd.';

  @override
  String get legacyUie4c5584c2a => 'A sofőr aktiválva van.';

  @override
  String get legacyUi255f9b5d50 => 'A sofőr kikapcsolva van.';

  @override
  String legacyUi2c5ad08780(Object value1) {
    return 'Kezdőlap > $value1';
  }

  @override
  String get legacyUifc3606d535 => 'A sofőr kikapcsolása';

  @override
  String get legacyUic82a768102 => 'Aktív sofőr';

  @override
  String legacyUi3c2dd46009(Object value1) {
    return '$value1 (jelenleg a';
  }

  @override
  String get legacyUi9e9d25ea74 => 'Válassz országot először';

  @override
  String get legacyUi789073b300 => 'Válasszunk államot először';

  @override
  String get legacyUie0c7a349f8 => 'Minden szűrő eltávolítása';

  @override
  String get legacyUi30a4c62f4d => 'Minden szűrő kiválasztása';

  @override
  String get legacyUi303e32bfd9 =>
      'Megerősített fizetés és megújított szolgáltatás';

  @override
  String get legacyUiad3c7489f5 => 'A megújítási kérelem törlésre került';

  @override
  String get legacyUi91027c0a9a => 'A kérelem nem frissíthető';

  @override
  String get legacyUi3fb82cbe4b => 'Felhasználói jegyek keresése';

  @override
  String get legacyUi3263ab8929 => 'Keresse meg a jegyeimet';

  @override
  String get legacyUi24cae41f13 => 'A felhasználó aktiválva van.';

  @override
  String get legacyUi48d348ab09 => 'A felhasználó deaktiválva van.';

  @override
  String legacyUi515200de54(Object value1) {
    return 'Minimum $value1 karakter';
  }

  @override
  String get legacyUiea03fca475 => 'Válasszon ki először országot';

  @override
  String get legacyUi01d9797a19 => 'Nincs állami rendelkezésre';

  @override
  String get legacyUic234150a07 => 'Válasszon egy államot';

  @override
  String get legacyUida9ca145a1 => 'Válasszon ki egy államot először';

  @override
  String get legacyUi12fb8b7d21 => 'Nincs elérhető város';

  @override
  String get legacyUia8ab373cf7 => 'Válasszon egy várost';

  @override
  String legacyUi99c1db6636(Object value1) {
    return 'A felhasználó „$value1” létrehozott.';
  }

  @override
  String get legacyUi6ea66e7cf8 => 'Nincs megadott sofőr';

  @override
  String get legacyUi6b4d2e8347 => 'Nincs sofőr, aki megfelelne a keresésnek';

  @override
  String legacyUic7a9755928(Object value1) {
    return 'Engedély $value1';
  }

  @override
  String get legacyUi530530a405 => 'Nincs elérhető sofőr';

  @override
  String legacyUied9f265a0a(Object value1) {
    return 'Keresés $value1…';
  }

  @override
  String get legacyUia269afc99c => 'Jegyek nem találhatók';

  @override
  String get legacyUifd0ab9a284 => 'Nincs jegyet talál a keresés';

  @override
  String legacyUic93cd16b9b(Object value1) {
    return 'Utolsó $value1';
  }

  @override
  String legacyUib68af38cf0(Object value1) {
    return 'A jegyárak száma már $value1.';
  }

  @override
  String get legacyUi9ddc709693 => 'Deaktiváljon felhasználót';

  @override
  String get legacyUiaebaaf50f8 => 'Aktív felhasználó';

  @override
  String get legacyUi8ed321fdf0 => 'Nem tud menteni engedélyeket';

  @override
  String get legacyUi51c4b07667 => 'Nincs jármű, amely megfelelne a keresésnek';

  @override
  String legacyUi83f7990857(Object value1) {
    return 'IMEI $value1';
  }

  @override
  String legacyUid3544dd1fc(Object value1) {
    return 'SIM $value1';
  }

  @override
  String legacyUiaed1ab73c8(Object value1) {
    return 'VIN $value1';
  }

  @override
  String legacyUi20400601e8(Object value1) {
    return 'Kezdőlap $value1';
  }

  @override
  String get legacyUif0dc6b09f8 => 'Nincs elérhető jármű';

  @override
  String get legacyUi39d436aaba => 'Nem végződik';

  @override
  String get legacyUic15c47e4c9 => 'Keresés IMEI, eszköz típusa, SIM szám…';

  @override
  String get legacyUibc139b1c14 => 'Keresés SIM, IMSI, ICCID, szolgáltató…';

  @override
  String get legacyUiaa729739dd => 'Nincs eszköz megtalálható';

  @override
  String get legacyUi679d782d32 => 'SIM találat a kártyán';

  @override
  String get legacyUi613b9215a5 => 'Készítsen leltárt a kezdéshez.';

  @override
  String get legacyUi9f91b0dc33 => 'Betöltés: Eszköz types…';

  @override
  String legacyUi9ba6bfee17(Object value1) {
    return 'A biztonságos elhelyezkedés érdekében. $value1';
  }

  @override
  String get legacyUi2919b3cdf5 => 'Email várakozás';

  @override
  String get legacyUidfd4099c87 => 'WhatsApp letöltés';

  @override
  String legacyUif0dd87cef8(Object value1) {
    return '$value1 táblázathoz kapcsolódó';
  }

  @override
  String legacyUi364cdce6f9(Object value1) {
    return '$value1 hitel';
  }

  @override
  String get legacyUi070e328ec8 => 'Felújítás…';

  @override
  String get legacyUie8d33553f6 => 'Változás avatar';

  @override
  String legacyUi56b3825e50(Object value1) {
    return 'Előzetes előzetes $value1';
  }

  @override
  String get legacyUi28e40daab7 => 'Küldés…';

  @override
  String get legacyUib707b694b2 => 'Szállás OTP';

  @override
  String legacyUia648c7bbe2(Object value1) {
    return '$value1 Pécsi';
  }

  @override
  String get legacyUidd1242a8fc => 'aláíró';

  @override
  String get legacyUibbf5d78203 => 'Nem aláírt';

  @override
  String get legacyUi0e42454279 => 'Összes Járművek';

  @override
  String get legacyUi12e7d6beac => 'Ismeretlen forrás';

  @override
  String get legacyUifb2269d326 => 'Nincs elérhető jármű.';

  @override
  String get legacyUi9dd705b078 => 'Nincs Járművek available';

  @override
  String legacyUi8879fce2e7(Object value1, Object value2) {
    return '$value1 gépjármű $value2 kizárt.';
  }

  @override
  String legacyUif039d146e6(Object value1) {
    return '$value1 járművek';
  }

  @override
  String get legacyUi02b460b2cf => 'Nem egyeztethető járművek';

  @override
  String get legacyUi537da7f70e =>
      'Minden jármű már hozzárendelt erre a felhasználó al.';

  @override
  String get legacyUif614a2e6b5 =>
      'Próbáljon ki egy másik keresési lekérdezést.';

  @override
  String get legacyUi28516f977e => 'A felhasználó deaktiválva van.';

  @override
  String get legacyUi7841e93192 => 'A felhasználó aktiválva van.';

  @override
  String get legacyUi87e328dc94 => 'Törlés Keresés';

  @override
  String get legacyUi72556ffa55 => 'Látható a sofőr';

  @override
  String get legacyUi355f129929 => 'A sofőr elrejtése';

  @override
  String get legacyUib68e795ff9 => 'járműveket változtatni';

  @override
  String get legacyUi0cb329674a => 'A felhasználói dokumentumokban látható';

  @override
  String get legacyUi7ab98ca9b9 => 'A felhasználói dokumentumok elrejtése';

  @override
  String get legacyUi5f22178640 => 'A sofőr megtekintheti a dokumentumot';

  @override
  String get legacyUiaf7ad5ad5c => 'A sofőr nem látja ezt a dokumentumot';

  @override
  String get legacyUib544cc3e95 => 'Nem rendelhető járművek';

  @override
  String get legacyUidf10a27148 => 'Minden jármű már el van rendelve.';

  @override
  String get legacyUic3763af773 => 'Nem frissített';

  @override
  String get legacyUia1f5a8dbd3 => 'Sensorok nem találhatók';

  @override
  String get legacyUi6a3625800c =>
      'A szenzorok erre a járműre nem konfiguráltak.';

  @override
  String get legacyUi5fdd1b0855 => 'Sensor beállítások';

  @override
  String get legacyUi2524c34a0d => 'Új szenzor';

  @override
  String get legacyUiae7e887517 => 'Mentés…';

  @override
  String get legacyUi126eda8b21 => 'Fut…';

  @override
  String get legacyUi7745774c38 => 'Sensorok létrehozása';

  @override
  String get legacyUi2a367dafb5 => 'Sensor frissítés';

  @override
  String get legacyUi4abc320492 => 'Konfigurációk feltöltés';

  @override
  String get legacyUic0ae8f6ea8 => 'Megmentett';

  @override
  String get legacyUif352418f58 => 'Betöltés: types…';

  @override
  String get legacyUi82385d8917 => 'Időzónák betöltése…';

  @override
  String get legacyUi22e6340f2c => 'Időzóna kiválasztása';

  @override
  String get legacyUicc4889261c => 'Történelem Reload';

  @override
  String get legacyUi9e8a1c5b7b => 'Betöltés: Érzékelők…';

  @override
  String legacyUic0a743750e(Object value1) {
    return '$value1 Jelentés kiválasztása';
  }

  @override
  String legacyUi26362a69a0(Object value1) {
    return 'Futás: $value1';
  }

  @override
  String legacyUicbbef93382(Object value1) {
    return 'Megszűnt: $value1';
  }

  @override
  String legacyUic1d252d58b(Object value1) {
    return '$value1 - Gyorsítás';
  }

  @override
  String legacyUidf3ab0c2d9(Object value1) {
    return 'Nap: $value1';
  }

  @override
  String legacyUi20076143b6(Object value1) {
    return 'Éjszakai: $value1';
  }

  @override
  String legacyUie296339b1e(Object value1, Object value2) {
    return '$value1 utazás$value2';
  }

  @override
  String legacyUib4c5c14ddb(Object value1) {
    return 'Max $value1 km/h fő';
  }

  @override
  String legacyUi491fa657c5(Object value1, Object value2) {
    return '$value1: $value2 km';
  }

  @override
  String legacyUia6587e8e7b(Object value1) {
    return 'Távolság járművel (top $value1)';
  }

  @override
  String legacyUi6eca89289b(Object value1) {
    return '$value1 km/h';
  }

  @override
  String legacyUib9a5d6824c(Object value1, Object value2) {
    return 'Geofence $value1 for $value2 - A szigetvilág';
  }

  @override
  String legacyUi4d24bcb058(Object value1, Object value2) {
    return 'A sebességkorlátozás ($value1) $value2';
  }

  @override
  String get legacyUi56a2285c5b => 'Mentés…';

  @override
  String legacyUia1f38b12bb(Object value1) {
    return '$value1 Személyi';
  }

  @override
  String legacyUic3b516d33c(Object value1) {
    return '$value1 földrajzi jelenség';
  }

  @override
  String get legacyUi010f99630a => 'Edit Track link';

  @override
  String get legacyUibb53b1c483 => 'Új linkek a pályán';

  @override
  String legacyUi9287b718c6(Object value1) {
    return '$value1 Válogatott';
  }

  @override
  String get legacyUib948ff19e4 => 'A nyílt tér';

  @override
  String get legacyUi85a3ef0c3f => 'Záróterem tér';

  @override
  String get legacyUi9dd7a6b201 => 'Geofence létrehozása';

  @override
  String get legacyUidccb573a71 => 'Részletes út';

  @override
  String legacyUi4c91961249(Object value1) {
    return '$value1 Részletesebben Régió';
  }

  @override
  String legacyUi0ff9c73519(Object value1) {
    return '$value1 érvényes';
  }

  @override
  String legacyUifa7ec0ed62(Object value1) {
    return '$value1 fogyatékos';
  }

  @override
  String legacyUi1483db1240(Object value1) {
    return '$value1 OK';
  }

  @override
  String legacyUi2c661fac7f(Object value1) {
    return '${value1}Sikertelen';
  }

  @override
  String get legacyUi7e613c0b85 => 'Hely POI';

  @override
  String get legacyUi4405592a72 => 'Mozgás POI';

  @override
  String get legacyUi91fbb41bfb => 'Használja ezt a helyet';

  @override
  String get legacyUif05f282071 => 'Térkép a POI helyszínre';

  @override
  String get legacyUie8f485c68a =>
      'Próbálja ki a szűrőket vagy a dátumtartományt.';

  @override
  String get legacyUia0c0bb9e85 =>
      'Ebben az időszakban nincs elérhető tranzakció.';

  @override
  String legacyUid7d6dade2a(Object value1) {
    return 'Siker: $value1';
  }

  @override
  String legacyUi3a0d457cee(Object value1) {
    return 'Függőben: $value1';
  }

  @override
  String legacyUi07d104432b(Object value1) {
    return 'Sikertelen: $value1';
  }

  @override
  String get legacyUi3fb75e3bfe => 'Jelszó visszaállítása';

  @override
  String get legacyUif99d98e85f => 'Elfelejtette a jelszavát';

  @override
  String get legacyUi0d2afda86b => 'Demo Workspace megnyitása';

  @override
  String get legacyUif06ccf010d => 'Login sikeres';

  @override
  String get legacyUifc45091249 => 'Változás a Light Mode-ra';

  @override
  String get legacyUic29220f958 => 'Átállás sötét módra';

  @override
  String get legacyUi257616b8e4 => 'Nem olvasható értesítések';

  @override
  String get legacyUid2609b6af1 => 'Még nincs Értesítések.';

  @override
  String get legacyUi04d956a670 =>
      'Minden úgy van megjelölve, mint olvasható. Új figyelmeztetések jelennek meg itt, ahogy megérkeznek.';

  @override
  String get legacyUi7fe220bd95 =>
      'A jármű figyelmeztetések, a rendszer eseményei és az operatív frissítések itt jelennek meg.';

  @override
  String get legacyUib2f3a86e84 => 'Minden olvasó';

  @override
  String get legacyUicbf6939e9e => 'Márkázás…';

  @override
  String get legacyUi8958e22c23 => 'Mark Olvasd el';

  @override
  String legacyUicb9ae54e8a(Object value1, Object value2) {
    return 'Megjelenítés: $value1 / $value2';
  }

  @override
  String legacyUie5b28b8ae4(Object value1, Object value2) {
    return '$value1. oldal / $value2';
  }

  @override
  String get legacyUic1d317a815 => 'Nem egyezik a jegyek';

  @override
  String get legacyUiae9e814889 => 'Jegyek nélkül';

  @override
  String get legacyUicc80739f43 =>
      'Próbáljon ki egy másik keresési vagy állapotszűrőt.';

  @override
  String get legacyUib1ac2d29f2 =>
      'Készítsen jegyet, és a csapat itt fogja követni.';

  @override
  String legacyUia6864fdac8(Object value1) {
    return '$value1 Részletesebben RÁSZ';
  }

  @override
  String get legacyUi8f26c6520d => 'Betöltés';

  @override
  String legacyUie7a93c340a(Object value1) {
    return '$value1 esemény';
  }

  @override
  String get legacyUia4ab77ad86 => 'OpenVTS esemény';

  @override
  String get legacyUif55aae5a86 => 'IMEI Nem elérhető';

  @override
  String get legacyUib8eb4a7ee3 => 'A parancsok betöltésével…';

  @override
  String get legacyUif7933da683 => 'Nem kompatibilis parancsok';

  @override
  String get legacyUi4be4430e57 => 'Válasszon parancsot';

  @override
  String legacyUi70ac5dd63e(Object value1) {
    return 'Időjárás ($value1)';
  }

  @override
  String legacyUi24d8fbef9d(Object value1, Object value2) {
    return '$value1 ${value2}x Összes';
  }

  @override
  String legacyUibde2a7e880(Object value1, Object value2, Object value3) {
    return 'Oldal $value1 / $value2 · $value3 utazás';
  }

  @override
  String legacyUi08343b3fe7(Object value1) {
    return '$value1 megmaradt';
  }

  @override
  String legacyUi843b148bbc(Object value1) {
    return 'Érkezés $value1';
  }

  @override
  String legacyUi46d11990c5(Object value1) {
    return 'Aktuális oldal $value1';
  }

  @override
  String legacyUiecd87f34a4(Object value1) {
    return '$value1 A szűkítés?';
  }

  @override
  String legacyUi666b616488(Object value1) {
    return 'Véget ért $value1';
  }

  @override
  String get legacyUic7ac551ef0 => 'Törlés…';

  @override
  String legacyUi27015ac78b(Object value1, Object value2) {
    return '$value1 olvasatlan · Legutóbbi $value2 értesítés';
  }

  @override
  String legacyUi46b0a7d4ca(Object value1, Object value2) {
    return '$value1 / $value2 megállás befejeződött';
  }

  @override
  String get legacyUidc7f2c3785 => 'Nem elérhető dátum';

  @override
  String get legacyUib11b062b52 => 'Upload trip proof - utazási bizonyíték';

  @override
  String get legacyUi8f1a9ca44a => 'PDF, JPG, PNG vagy WebP · Akár 5 MB';

  @override
  String get legacyUi91df716a6b =>
      'PDF, JPG, PNG, WebP, DOC vagy DOCX · Akár 5 MB';

  @override
  String get legacyUid921a79afa => 'Felújítás…';

  @override
  String legacyUiba9b85b92a(Object value1) {
    return 'Legutóbbi frissítés $value1';
  }

  @override
  String legacyUib9f8dfe265(Object value1) {
    return 'A mai távolság: $value1';
  }

  @override
  String legacyUif0ea529a1a(Object value1) {
    return '$value1 nap';
  }

  @override
  String legacyUi387c4ee271(Object value1, Object value2) {
    return '$value1 · $value2 nap';
  }

  @override
  String get legacyUideba3e1d0f => 'Szárazság összefoglaló';

  @override
  String get legacyUia7d0c36803 => 'Utolsó tisztítás';

  @override
  String legacyUia24243eb0c(Object value1) {
    return 'Székesfehérvár ($value1)';
  }

  @override
  String get legacyUic74a3012a0 => 'Állapot ellenőrzése…';

  @override
  String get legacyUie991a76914 => 'Ismeretlen állapot';

  @override
  String get legacyUia722bd6476 =>
      'Platform növekedés a felhasználók, járművek és engedélyek között.';

  @override
  String legacyUi852c487a99(Object value1) {
    return 'A licenc csúcsa $value1';
  }

  @override
  String legacyUic44efcae53(Object value1) {
    return '$value1 A platform eltávolítása? Ezt a cselekvést nem lehet elhárítani.';
  }

  @override
  String legacyUicac4f1ac56(Object value1) {
    return '$value1 Admin';
  }

  @override
  String legacyUi68401f3c9e(Object value1, Object value2) {
    return '$value1 $value2 Ft-os áruház';
  }

  @override
  String get legacyUi526698fef7 => 'Nem tudjuk frissíteni a járműveket.';

  @override
  String legacyUie9b7179dd3(Object value1) {
    return 'A dokumentumok ($value1)';
  }

  @override
  String get legacyUiefd8314874 => 'Nem tudok frissíteni a dokumentumokat.';

  @override
  String get legacyUie214b8a299 => 'Dokumentum';

  @override
  String legacyUidb4675bc22(Object value1) {
    return 'Egyensúly $value1';
  }

  @override
  String legacyUi16be827cb6(Object value1) {
    return 'Jármű$value1';
  }

  @override
  String get legacyUibd5caf1601 =>
      'A nyomon követést a szoftver licenckorlátozás blokkolja.';

  @override
  String get legacyUid8663517be => 'Utolsó ellenőrzés: -';

  @override
  String get legacyUi1be0035c25 => 'Saját';

  @override
  String get legacyUi5f1184f7df => 'Globális';

  @override
  String get legacyUif5f940cfe2 => 'mentse meg az engedélyeket';

  @override
  String legacyUi8a9135d5ad(Object value1) {
    return '$value1 százalékos összegyűjtés';
  }

  @override
  String legacyUi3b0c54fa00(Object value1) {
    return 'Tervezési $value1';
  }

  @override
  String legacyUi16ff2e7fa9(Object value1) {
    return 'A Delta $value1';
  }

  @override
  String legacyUi4956298616(Object value1, Object value2) {
    return '$value1 jármű $value2';
  }

  @override
  String legacyUi120d777276(Object value1) {
    return 'Fizetett $value1';
  }

  @override
  String legacyUi617d0ebe3d(Object value1, Object value2) {
    return '$value1 / $value2 találat';
  }

  @override
  String get legacyUi25422daedb => 'Nem használt jármű';

  @override
  String legacyUicbbe928bb9(Object value1) {
    return 'Éves beszámoló: $value1';
  }

  @override
  String legacyUiec60ebb81f(Object value1) {
    return 'Ügyfélszolgálat: $value1';
  }

  @override
  String legacyUiced28bc228(Object value1) {
    return 'Számlaszámlák száma: $value1';
  }

  @override
  String get legacyUic1a90693df => 'Aktív élő követés';

  @override
  String legacyUi4bdc33e519(Object value1, Object value2) {
    return '$value1 · $value2 nap';
  }

  @override
  String get legacyUi889f282a7d => 'Válasszon dátumot és időt';

  @override
  String get legacyUi83cbbbc297 => 'Mentse el a szolgáltatás változását';

  @override
  String get legacyUi69feaaf8cd => 'Minden dátum';

  @override
  String get legacyUi0c6c4102d4 => 'opcionális';

  @override
  String legacyUic57882f9c9(Object value1) {
    return 'Állapot: $value1';
  }

  @override
  String legacyUiae3c1f8817(Object value1) {
    return 'A parancsot a $value1-asra küldjük.';
  }

  @override
  String legacyUic51f739b4e(Object value1) {
    return 'A felhasználók számára biztosított ( $value1)';
  }

  @override
  String get legacyUibc7819b34f => 'Ismeretlen';

  @override
  String legacyUi46aece3259(Object value1) {
    return '$value1 A gépjárműből való eltávolítás?';
  }

  @override
  String legacyUi3d2bb84b75(Object value1, Object value2) {
    return 'Élő érték: $value1 $value2';
  }

  @override
  String legacyUieb3a3daafa(Object value1) {
    return 'Kód száma: $value1';
  }

  @override
  String legacyUi93aa5178d6(Object value1) {
    return 'Dokumentum típusa: $value1';
  }

  @override
  String legacyUi0e12da1c5e(Object value1) {
    return 'Fájl: $value1';
  }

  @override
  String legacyUi3ce1585208(Object value1) {
    return 'Kiszállás: $value1';
  }

  @override
  String legacyUiaeafae8a12(Object value1) {
    return 'Látnivalók: $value1';
  }

  @override
  String legacyUi39d7217391(Object value1) {
    return 'Időjárás: $value1';
  }

  @override
  String legacyUi4439ddf5a2(Object value1) {
    return 'Megalakult: $value1';
  }

  @override
  String legacyUid5c6adaee3(Object value1) {
    return '$value1 A gépjárművekről való lemondás.';
  }

  @override
  String get legacyUieb7eb7a819 => 'Válassza ki: Fájl';

  @override
  String get legacyUi8f8dd8dbd3 => 'Elrejtve admin';

  @override
  String get legacyUi65d06317e9 =>
      'Admin felhasználók megtekinthetik ezt a dokumentumot';

  @override
  String get legacyUic0e9577a75 => 'Csak a tulajdonos látja';

  @override
  String legacyUi864cf8bc08(Object value1) {
    return 'A képek száma: $value1';
  }

  @override
  String legacyUi90d40c4249(Object value1) {
    return 'Széles: $value1';
  }

  @override
  String get legacyUia4d06ed284 => 'jármű esemény';

  @override
  String legacyUifba61e1a50(Object value1, Object value2, Object value3,
      Object value4, Object value5, Object value6) {
    return '$value1 • $value2 • küldött $value3 • szállított $value4 • retry $value5$value6';
  }

  @override
  String legacyUi9c07a085f8(Object value1, Object value2) {
    return '$value1 / $value2 találat';
  }

  @override
  String legacyUi26b3b5dfb3(Object value1) {
    return '$value1 Visszatérés';
  }

  @override
  String legacyUi05563fda41(Object value1, Object value2, Object value3) {
    return 'Szállodák száma: $value1 • $value2 $value3';
  }

  @override
  String legacyUi26400a7353(Object value1, Object value2) {
    return '$value1 jármű$value2 kiválasztott';
  }

  @override
  String legacyUi8f4ab245d3(Object value1, Object value2) {
    return 'Autó összesen: $value1 $value2';
  }

  @override
  String get legacyUi493de0b548 => 'Időjárás idézet';

  @override
  String legacyUi78218dbd5f(Object value1, Object value2, Object value3) {
    return '$value1 · $value2 · $value3 nap';
  }

  @override
  String legacyUi13e7357d18(Object value1) {
    return '$value1 megszerzett';
  }

  @override
  String get legacyUi7e72a446c4 => 'Rejtett fizetési szűrők';

  @override
  String get legacyUi8f642c1d28 => 'Fizetési szűrők megjelenítése';

  @override
  String legacyUi184c3f0cbb(Object value1) {
    return 'Üzleti azonosító: $value1';
  }

  @override
  String legacyUi281961b9ee(Object value1) {
    return 'Összes szám: $value1';
  }

  @override
  String legacyUib40416c0af(Object value1) {
    return 'Fizetési mód: $value1';
  }

  @override
  String legacyUia0d65517a6(Object value1) {
    return 'Fizetési módok: $value1';
  }

  @override
  String legacyUic2d62e9f71(Object value1) {
    return 'Összes bejegyzés: $value1';
  }

  @override
  String legacyUib0f627962a(Object value1) {
    return 'Szolgáltató: $value1';
  }

  @override
  String legacyUie802a1b0a0(Object value1) {
    return 'REF szolgáltató: $value1';
  }

  @override
  String legacyUi2751887374(Object value1) {
    return 'A következő: $value1';
  }

  @override
  String legacyUi250106ee83(Object value1) {
    return 'Eddig: $value1';
  }

  @override
  String legacyUi5ff8e9357b(Object value1) {
    return 'A felvételeket: $value1';
  }

  @override
  String legacyUi7565bbdff9(Object value1) {
    return 'Jármű$value1';
  }

  @override
  String legacyUi2b542f8050(Object value1) {
    return 'IMEI: $value1';
  }

  @override
  String legacyUi76e24a00cf(Object value1) {
    return 'Tervezés: $value1';
  }

  @override
  String legacyUi972db7d65e(Object value1) {
    return 'Hiba kód: $value1';
  }

  @override
  String legacyUif147c11396(Object value1) {
    return 'Hibaüzenet: $value1';
  }

  @override
  String get legacyUic3146cdbec =>
      'Hozzon létre jegyet a támogatási beszélgetés megkezdéséhez.';

  @override
  String legacyUi2cbdc50885(Object value1) {
    return '$value1 eltávolítása a rendszergazdai fiókból?';
  }

  @override
  String legacyUi073ab8a05c(Object value1, Object value2) {
    return '$value1 rendelés - $value2 elérhető';
  }

  @override
  String legacyUidcc59f9fcf(Object value1) {
    return 'Válassz $value1';
  }

  @override
  String get legacyUi7a19b6deae => 'Nincs elérhető opció';

  @override
  String get legacyUif28cfb8eb0 => '1 Jegyzet';

  @override
  String legacyUidf08f563b7(Object value1) {
    return 'Fájlok választhatóak, legfeljebb $value1.';
  }

  @override
  String get legacyUi5f2b4010d1 => '1 Fizetés';

  @override
  String get legacyUi876081608a => 'Újraépítés - 1 autó';

  @override
  String legacyUia034f3f5e5(Object value1) {
    return 'Összesen $value1';
  }

  @override
  String legacyUic07d143675(Object value1) {
    return 'A járművek megújulása ($value1)';
  }

  @override
  String legacyUiff384c8aa4(Object value1) {
    return '$value1 A felhasználó eltávolítása';
  }

  @override
  String legacyUicb6d241451(Object value1, Object value2) {
    return '$value1 fájl - $value2 felhasználói típus';
  }

  @override
  String get legacyUif63f04564a => 'Felhasználói típusok betöltése';

  @override
  String get legacyUi74b1d89d85 => 'Válasszon egy fájlt';

  @override
  String get legacyUi62783d600b =>
      'A felhasználói dokumentumokban megjelenített';

  @override
  String get legacyUi38fc177e28 => 'Rejtett a felhasználó';

  @override
  String legacyUibce346e856(Object value1, Object value2) {
    return '$value1 felhasználó$value2';
  }

  @override
  String get legacyUi674b652fca => 'Dátumváltozás';

  @override
  String get legacyUi08d0e4f72a => 'Betöltés: transactions…';

  @override
  String get legacyUib3a56d64d2 =>
      'Nincs tranzakció, amely megfelelne ezeknek a szűrőknek.';

  @override
  String get legacyUi049ac820da => 'Munka…';

  @override
  String legacyUie783127bc1(Object value1) {
    return 'Csatlakozás $value1';
  }

  @override
  String legacyUieb587f7802(Object value1) {
    return 'Frissített profilok $value1';
  }

  @override
  String get legacyUi1dfc507715 =>
      'Az ország és a mobil prefix hivatkozások nem érhetők el. Még manuálisan is szerkesztheted.';

  @override
  String get legacyUia7c1498ab2 =>
      'Ön feliratkozik a profil e-mail értesítésekre.';

  @override
  String get legacyUi77653a7db4 =>
      'Regisztráljon, hogy megkapja a profil és a fiók e-mail frissítéseit.';

  @override
  String get legacyUid3b8add13e => 'Nem elérhető opciók';

  @override
  String legacyUi08b544b680(Object value1) {
    return 'Vezetés $value1';
  }

  @override
  String legacyUi6c783ae69f(Object value1) {
    return '$value1 legfrissebb figyelmeztetés közül 10';
  }

  @override
  String get legacyUi45ef37a941 => 'Nem kapott üzenetet.';

  @override
  String get legacyUia2ae39a298 => 'Ismeretlen csatorna';

  @override
  String get legacyUiceafde86d6 => 'Küldés';

  @override
  String get legacyUi46cefb25e2 => 'Küldjön parancsot';

  @override
  String legacyUib3d1704245(Object value1) {
    return 'Ajtószoba: $value1';
  }

  @override
  String legacyUi735f148a9a(Object value1) {
    return 'típus: $value1';
  }

  @override
  String legacyUi828a91effc(Object value1, Object value2, Object value3) {
    return '$value1 a $value2 járműből • $value3 kiválasztott';
  }

  @override
  String legacyUia0ebdc2307(Object value1, Object value2, Object value3) {
    return '$value1 látható • $value2/$value3 feltöltve';
  }

  @override
  String legacyUi1d483a1343(Object value1) {
    return '$value1 eltávolítása a felhasználó alól.';
  }

  @override
  String legacyUi02b84d460d(Object value1) {
    return '$value1 A rendelkezésre álló';
  }

  @override
  String get legacyUi65ad788d45 => 'Nem elérhető díj';

  @override
  String get legacyUi7bb4f2808b =>
      'A felhasználó hozzáférhet a kijelölt járművekhez';

  @override
  String get legacyUi26b21a0d91 => 'A felhasználó fogyatékkal él';

  @override
  String legacyUibceb1630f0(Object value1, Object value2) {
    return '$value1 fájl - $value2 dokumentumtípus';
  }

  @override
  String get legacyUi107b9056eb => 'A járművezető típusok';

  @override
  String legacyUifd7e37cf51(Object value1, Object value2) {
    return '$value1 a $value2 sofőrből';
  }

  @override
  String legacyUi14b274c7ae(Object value1, Object value2) {
    return '$value1 járműből $value2';
  }

  @override
  String legacyUi79a100acf7(Object value1) {
    return '$value1 elhagyása után?';
  }

  @override
  String legacyUi26875fe2e3(Object value1, Object value2) {
    return '$value1 fájl - $value2 járműtípus';
  }

  @override
  String legacyUi7970bd3e0b(Object value1) {
    return '$value1 nem lehetett megközelíteni.';
  }

  @override
  String get legacyUi5eaf2646c3 => 'Töltő járműtípusok';

  @override
  String get legacyUi6ca60537ae => 'A jármű dokumentumaiban megjelenő';

  @override
  String get legacyUi4e3d045a97 => 'A felhasználók elrejtése';

  @override
  String get legacyUid3ce77345e => 'A szenzor története';

  @override
  String legacyUi5aba89cd2f(Object value1) {
    return '$value1 számjegyű';
  }

  @override
  String get legacyUie86a33f16a => 'Minden geofizikai';

  @override
  String legacyUi5321a316d0(Object value1) {
    return 'Forrás: $value1';
  }

  @override
  String legacyUifabeb88d9c(Object value1) {
    return '$value1 Választott';
  }

  @override
  String legacyUi343ceded71(Object value1) {
    return 'Események által Geofence (top $value1)';
  }

  @override
  String legacyUide36170209(Object value1) {
    return 'A legfontosabb (Top $value1)';
  }

  @override
  String legacyUi019e5212ef(Object value1, Object value2) {
    return '$value1 km/h (határ $value2)';
  }

  @override
  String legacyUicaae0add4a(Object value1, Object value2) {
    return '$value1 aktív nap$value2';
  }

  @override
  String legacyUi7911e1ad0c(Object value1, Object value2) {
    return '$value1 eredmények$value2';
  }

  @override
  String legacyUi15b175bbc9(Object value1) {
    return 'A $value1';
  }

  @override
  String legacyUi92a50db48d(Object value1) {
    return '$value1 Jelentés';
  }

  @override
  String legacyUida6472ea1a(Object value1) {
    return '$value1 gépjárművet fognak használni';
  }

  @override
  String get legacyUib0c379b2f8 => 'Válasszon egy járműcsoportot';

  @override
  String get legacyUi23d6943e8b => 'Válogatott járművek';

  @override
  String legacyUi47b7508acb(Object value1) {
    return 'A székelyek ($value1)';
  }

  @override
  String legacyUid495bed9d8(Object value1) {
    return 'Válassza ki az összes látható ($value1)';
  }

  @override
  String legacyUi096909f019(Object value1, Object value2) {
    return '$value1 járművek$value2';
  }

  @override
  String legacyUie003b8a491(Object value1) {
    return 'Max $value1 nap erre a jelentés típusára';
  }

  @override
  String legacyUif386fe6e70(Object value1) {
    return 'A világos ($value1)';
  }

  @override
  String get legacyUi706049c6a9 => 'Válasszon szenzort';

  @override
  String legacyUi2841c7f501(Object value1) {
    return 'Nincs találat a \"$value1\" címre';
  }

  @override
  String legacyUi8002c1aa36(Object value1) {
    return 'Időzítés $value1';
  }

  @override
  String legacyUieaa190f343(Object value1) {
    return '$value1 Megszűnt';
  }

  @override
  String legacyUidc179fe07f(Object value1) {
    return 'A sebességkorlátozásnak legalább 1 $value1 legyen.';
  }

  @override
  String legacyUi11003e8471(Object value1) {
    return '$value1 csatornás szállítás';
  }

  @override
  String legacyUidc7454d672(Object value1) {
    return 'Utolsó megmentés $value1';
  }

  @override
  String get legacyUi7968beb979 => 'Kód -';

  @override
  String legacyUi0528ad37c9(Object value1, Object value2) {
    return '$value1 / $value2 linkek';
  }

  @override
  String get legacyUiac2a036e38 => 'Még nincs aktivitás';

  @override
  String legacyUi3a4361ec75(Object value1) {
    return 'A „$value1” véglegesen eltávolításra kerül.';
  }

  @override
  String get legacyUi50a9e13fce => 'A nem-geofenzív';

  @override
  String legacyUi760cb5d683(Object value1, Object value2) {
    return '$value1 pont$value2';
  }

  @override
  String legacyUifa6e784713(Object value1) {
    return 'Eltávolítás #$value1';
  }

  @override
  String legacyUi27a25269f5(Object value1) {
    return 'Fényes beállítás ($value1 m)';
  }

  @override
  String get legacyUi39706b5a17 => 'Még nincs geometria';

  @override
  String get legacyUi1bf6cb6c45 => 'Geometria kész';

  @override
  String get legacyUi5d437ca98b =>
      'A rendezvények ezt a geofencét fogják kiváltani.';

  @override
  String get legacyUi6d8b4724c6 => 'A geofence szünetelt.';

  @override
  String get legacyUi7e9f5c3026 =>
      'A térképen legalább két pontot kell rajzolni.';

  @override
  String get legacyUi28134edb87 => 'Edit a térképen';

  @override
  String get legacyUi0f873fbc31 => 'Térkép a térképen';

  @override
  String legacyUi48f6c8c8ac(Object value1) {
    return '${value1}m-es';
  }

  @override
  String legacyUicde59da67c(Object value1) {
    return '$value1 perc';
  }

  @override
  String get legacyUi4bd1e22ea7 => 'Címtelen út';

  @override
  String legacyUi198f442dfb(Object value1) {
    return 'A vertex $value1';
  }

  @override
  String legacyUibae08b3767(Object value1, Object value2) {
    return 'A következő oldal: $value1 $value2';
  }

  @override
  String get legacyUi93039e609d => 'Nem állítják';

  @override
  String get legacyUid33a96e366 => 'Pick a térképen';

  @override
  String get legacyUiecd575d434 =>
      'A térképeken és a közelségfigyelmeztetésekben látható.';

  @override
  String get legacyUi92a172ce15 =>
      'Rejtett a figyelmeztetésekből; maradjon a listán.';

  @override
  String get legacyUi8019307fe5 => 'A nem-szokásos POI';

  @override
  String get legacyUid14e0c02a9 => 'Live Tracking elérhető';

  @override
  String legacyUic814ea2b6e(Object value1) {
    return 'Kezdőlap » $value1';
  }

  @override
  String legacyUic926abedfd(Object value1) {
    return 'Ügyfélszolgálat lejár: $value1';
  }

  @override
  String legacyUiae0052da76(Object value1) {
    return 'A szolgáltató lefedettségének lejárt: $value1';
  }

  @override
  String legacyUi633ec01c21(Object value1, Object value2) {
    return '$value1 • $value2 nap';
  }

  @override
  String get legacyUicf765512cc => 'Küldés…';

  @override
  String get legacyUi50756f98a3 => 'Megújítás kérése';

  @override
  String legacyUid52adacef9(Object value1) {
    return 'Kérdés #$value1';
  }

  @override
  String get legacyUicfeb791a76 => 'Késleltetett kérelem';

  @override
  String legacyUif0d8958371(Object value1, Object value2, Object value3,
      Object value4, Object value5) {
    return '$value1\n$value2 • $value3 nap\n$value4 $value5\n\nA rendszergazdának meg kell erősítenie a fizetést, mielőtt a szolgáltatás meghosszabbodik.';
  }

  @override
  String get legacyUifdb17036d5 => 'OpenVTS felhasználó';

  @override
  String legacyUif7e83b3f19(Object value1) {
    return 'A hibaelhárítások visszaállítása ($value1)';
  }

  @override
  String legacyUi54e519da7f(Object value1) {
    return 'Hibaüzenet: $value1';
  }

  @override
  String get legacyUi7eb29d3565 => 'Dátum & Idő';

  @override
  String get legacyUib1deb07e61 => 'Nyitott geofence';

  @override
  String get legacyUi1dce4bf43b => 'Nyitott POI';

  @override
  String get legacyUi4a0d050737 => 'Nyitott út';

  @override
  String get legacyUib6bd42e4e7 => 'Folyamatban';

  @override
  String get legacyUi91edf8aff9 => 'Egy utazás';

  @override
  String get legacyUi20c7c5522f => 'Készülj';

  @override
  String get legacyUi0a2b58e839 => 'Nem rendelhető';

  @override
  String get legacyUi6cf3d41f08 => 'Minden trió';

  @override
  String get legacyUif7a616a336 => 'Hozzáférés blokkolva';

  @override
  String get legacyUiac7b5dd3a8 => 'Elérhető nem kapható';

  @override
  String get legacyUi936d2e8552 => 'Jármű kérdése';

  @override
  String get legacyUi51cea59031 => 'Az út kérdése';

  @override
  String get legacyUia972b55b1a =>
      'A diszpécserhez kapcsolódó problémát írja le.';

  @override
  String get legacyUie0cdc02f99 => '12 órás idő';

  @override
  String get legacyUif910251f7c => '24 órás idő';

  @override
  String get legacyUi34ce147724 => 'A jobboldalra';

  @override
  String get legacyUida502a644e => 'A jobboldal';

  @override
  String get legacyUiec45717e13 =>
      'Részletekért a diszpécserrel kapcsolatba léphetünk.';

  @override
  String get legacyUi8a783eb3d6 => 'A megbízás elismerés.';

  @override
  String get legacyUi00e1e19595 => 'Kezdőlap » Trip';

  @override
  String get legacyUi0015b1903d =>
      'Az utazások általában a jármű telemetria segítségével kezdődnek. Használja ezt a kézi csapdát csak az utazás megkezdésekor.';

  @override
  String get legacyUib20bd98ae2 => 'Hozzászólás hozzáadása';

  @override
  String get legacyUi42477e82cf => 'Nem tudjuk megnyitni a navigációt.';

  @override
  String get legacyUiea0bd6ff3d => 'Teljes körű megállás';

  @override
  String get legacyUi3d93beaa39 =>
      'Válasszon ki egy nem üres fájlt legfeljebb 5 MB-ig.';

  @override
  String get legacyUid2085cce0d => 'Válasszon ki egy fájlt a feltöltéshez.';

  @override
  String get legacyUid0193e6956 => 'Válasszon ki egy dokumentum típusát.';

  @override
  String get legacyUif378218081 => 'Adjon meg legalább 2 karaktert.';

  @override
  String get legacyUi63f72dce85 => 'Válasszon fájlt';

  @override
  String get legacyUi1255774559 => 'A mai feladatok';

  @override
  String get legacyUi3528465759 => 'Befejezett trips';

  @override
  String get legacyUi28793a4155 => 'Befejezett megállók';

  @override
  String get legacyUi1683af6ce8 => 'Várakozás megállás';

  @override
  String mobilePluralTrips(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count út',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralBlockedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count letiltott jármű kizárva.',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralSelectedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jármű kiválasztva',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralUsers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count felhasználó',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralActiveDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktív nap',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralResults(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count találat',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jármű',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pont',
    );
    return '$_temp0';
  }

  @override
  String get relativeJustNow => 'Most éppen';

  @override
  String relativeMinutesAgo(int count) {
    return '${count}m előzetes';
  }

  @override
  String relativeHoursAgo(int count) {
    return '$count órája';
  }

  @override
  String relativeDaysAgo(int count) {
    return '${count}d előzetes';
  }

  @override
  String get relativeYesterday => 'Tegnap';

  @override
  String savingChangesForTab(String tab) {
    return '$tab Változás a változásokban…';
  }

  @override
  String unsavedChangesForTab(String tab) {
    return '$tab változás nem menthető el.';
  }

  @override
  String get saving => 'Mentés…';

  @override
  String validationRequired(String field) {
    return '$field kötelező';
  }

  @override
  String validationAscii(String field) {
    return 'A $field karakternek csak ASCII karaktereket kell tartalmaznia';
  }

  @override
  String validationMinCharacters(String field, int count) {
    return 'A $field karakternek legalább $count karakternek kell lennie';
  }

  @override
  String validationMaxCharacters(String field, int count) {
    return 'A $field karakternek $count vagy annál kevesebb karakternek kell lennie';
  }

  @override
  String validationMinDigits(String field, int count) {
    return 'A $field legalább $count számjegyűnek kell lennie';
  }

  @override
  String validationMaxDigits(String field, int count) {
    return 'A $field legyen $count számjegy vagy kevesebb';
  }

  @override
  String validationNumeric(String field) {
    return '$field számot kell adni';
  }

  @override
  String validationMinimumCharacters(int count) {
    return 'Minimum $count karakter';
  }

  @override
  String get validationValidEmail => 'Adjon meg érvényes e-mail címet';

  @override
  String get validationValidNumber => 'Adjon meg egy érvényes számot';

  @override
  String get validationNonnegativeCredits => 'A hitel nem lehet negatív';

  @override
  String get validationConfirmPassword => 'Kérjük, erősítse meg a jelszót';

  @override
  String get validationPasswordsMismatch => 'A jelszavak nem egyeznek meg';

  @override
  String get validationStandardVin =>
      'A VIN karakternek 17 alfanumerikus karakternek kell lennie (kivéve I, O, Q)';

  @override
  String get validationVinAlphanumeric =>
      'A VIN csak betűket és számokat tartalmazhat';

  @override
  String get validationThisField => 'Ez a mező';

  @override
  String get validationFieldSimNumber => 'SIM-szám';

  @override
  String get mobileDataBackup => 'Adatmentés';

  @override
  String get mobileEffectiveRetention => 'Hatékony megtartás';

  @override
  String get mobileAdministratorLimit => 'Adminisztrátor limit';

  @override
  String get mobilePolicySource => 'Politikai forrás';

  @override
  String mobileUseAdministratorPolicy(String value1) {
    return 'A rendszergazdai szabályzat használata ($value1)';
  }

  @override
  String get mobileRetentionCleanupNotice =>
      'A tárolási időnél régebbi történelmi távméreteket a tervezett tisztítás eltávolítja. A megnövekedett megőrzés nem állítja vissza a törölt adatokat.';

  @override
  String mobileRetentionLimitError(String value1) {
    return 'A megőrzési idő nem haladhatja meg a $value1 napot.';
  }

  @override
  String get mobileRetentionLoadError => 'Nem tudjuk megtartani az adatokat';

  @override
  String get mobileRetentionSaveError => 'Nem tudjuk menteni az adatmegőrzést';

  @override
  String get mobileRetentionSaved => 'Adatmegőrzés frissítése';

  @override
  String get mobileRetentionUnsupported =>
      'A szerver visszaadta a nem támogatott megőrzési politikát. A szerkesztés fogyatékos.';

  @override
  String get mobileDiscardDetailChanges =>
      'A változások el fognak veszni. Folytatás az ?';

  @override
  String get mobileLiveTrackingReconnecting => 'A visszakapcsolt követő…';

  @override
  String get mobileLastConnection => 'Utolsó kapcsolat';

  @override
  String get mobileTeamLoadError => 'A csapat nem tudott betölteni.';

  @override
  String get mobilePermissionsLoadError => 'A jogosítványok nem tölthetők fel.';

  @override
  String get mobileActivityLoadError => 'A tevékenység nem tölthető fel.';

  @override
  String get mobilePermissionsRetryError =>
      'Nem tudja feltölteni vagy menteni az engedélyeket. Kérjük próbálja meg újra!';

  @override
  String get mobilePermissionMaps => 'Térképek';

  @override
  String get mobilePermissionLandmarks => 'Látnivalók';

  @override
  String get mobilePermissionShareTracking => 'Megosztás Tracking link';

  @override
  String get mobilePrivacyPolicyLink => 'Adatvédelmi politika';

  @override
  String get mobilePageLinkError =>
      'Nem tudjuk megnyitni ezt az oldalt. Kérjük próbálja meg újra!';

  @override
  String get mobileInvalidServerQr =>
      'Ez a QR kód nem tartalmaz érvényes URL-os szervert.';

  @override
  String get mobileServerUrlUpdated => 'URL frissítés';

  @override
  String get mobileServerUrlSaveFailed =>
      'Nem tudjuk menteni ezt a szervert URL. Próbáld meg újra!';

  @override
  String get mobileCameraConfigureManually =>
      'Kamerák nem elérhetőek. A szerver URL beállítása manuálisan.';

  @override
  String get mobileScanServerQr => 'QR kód szerver';

  @override
  String get mobileServerQrInstruction =>
      'A fényképezőgépet egy QR kódra mutatja, amely a teljes API URL számot tartalmazza.';

  @override
  String get mobileCameraPermissionManual =>
      'Kamerák nem elérhetőek. Ellenőrizze a fényképezőgép engedélyét, vagy manuálisan konfigurálja.';

  @override
  String get mobileCameraUnavailableDevice =>
      'A fényképezőgép-olvasás nem érhető el ezen a készüléken.';

  @override
  String get mobileConfigureManually => 'Manuálisan konfigurálható';

  @override
  String get mobileScanServerQrAction => 'QR kód szerver';

  @override
  String get mobileTrackingVehicleUnavailable =>
      'Ez a jármű nem elérhető, vagy már nem rendelhető hozzá a fiókjához.';

  @override
  String get mobileClusterSafetyDescription =>
      'A közeli járművek csoportja. A sűrű nézetek automatikusan csoportosulnak, hogy a térkép reagáljon.';

  @override
  String get mobileWaitingForVehicle => 'A járművet várva…';

  @override
  String get mobileLicenseTrackingBlocked =>
      'Nyomon követés nem elérhető: licenc blokkolva';

  @override
  String get mobileServiceTrackingBlocked =>
      'Követés nem elérhető: a szolgáltatás blokkolva';

  @override
  String get mobileNoTrackingDevice => 'Nincs kijelölt nyomkövető eszköz';

  @override
  String get mobileVehicleTracking => 'Jármű nyomon követése';

  @override
  String get mobileLastGps => 'Utolsó GPS';

  @override
  String get mobileCurrentMonthTransactionsEmpty =>
      'Ebben a hónapban nincs tranzakció.';

  @override
  String get mobileViewAllHistory => 'Összes történelem megtekintése';

  @override
  String get mobileTrackVehicle => 'járműveket';

  @override
  String get mobileGpsTimeUnavailable => 'GPS Nem elérhető';

  @override
  String get mobileWaitingGps => 'GPS helyszínt várunk';

  @override
  String get mobileLiveConnectionConnected => 'Élő kapcsolatok kapcsolódnak';

  @override
  String get mobilePauseFollowVehicle => 'Szünet a jármű után';

  @override
  String get mobileFollowVehicle => 'Jármű követése';

  @override
  String get mobileVehicleNoLocation => 'A járműnek még nincs érvényes helye.';

  @override
  String get mobileLoadingVehicle => 'A rakodó jármű…';

  @override
  String get mobileVehicleLoadRetry =>
      'Nem tudjuk feltölteni a járművet. Visszatérő';

  @override
  String get mobileErrorSessionExpired =>
      'Az Ön ülése lejárt. Kérjük, írja alá újra!';

  @override
  String get mobileErrorAccessDenied =>
      'Önnek nincs hozzáférése ezekhez az információkhoz.';

  @override
  String get mobileErrorUnavailable =>
      'Ez az információ már nem áll rendelkezésre.';

  @override
  String get mobileErrorTimeout =>
      'A kérés időzített. Kérjük próbálja meg újra!';

  @override
  String get mobileErrorRateLimit =>
      'Túl sok a kérés. Kérjük, várjon egy pillanatot és próbálkozzon újra.';

  @override
  String get mobileErrorServiceUnavailable =>
      'Ez az információ ideiglenesen nem elérhető. Kérjük, később próbálkozzon újra.';

  @override
  String get mobileErrorConnection =>
      'Nem tudunk összekötni. Ellenőrizze az internetkapcsolatot, és próbálja meg újra.';

  @override
  String get mobileErrorSecureConnection =>
      'Biztonságos kapcsolatot nem lehet létrehozni. Kérjük, később próbálkozzon újra.';

  @override
  String get mobileErrorCancelled =>
      'A kérelmet törölték. Kérjük próbálja meg újra!';

  @override
  String get mobileErrorRequest =>
      'Nem tudta teljesíteni a kérést. Kérjük próbálja meg újra!';

  @override
  String get mobileErrorTimeZone =>
      'Nem tudja felismerni az időzónáját. Indítsa újra az alkalmazást, és próbálja meg újra.';

  @override
  String get adminLogBilling => 'Számlázás';

  @override
  String get adminAddDevice => 'Eszköz hozzáadása';

  @override
  String get mobileBlockedOnPage => 'Blokkolt az oldal';

  @override
  String get mobileExpiringOnPage => 'Az oldalra kattintva';

  @override
  String get validationAccountNameLetter =>
      'A névnek legalább egy betűvel kell rendelkeznie';

  @override
  String get validationAccountNameCharacters =>
      'A név érvénytelen karaktereket tartalmaz';

  @override
  String get validationAccountNameSpaces =>
      'A név nem tartalmazhat egymást követő helyeket';

  @override
  String get validationAccountUsernameLetter =>
      'A felhasználónévnek legalább egy betűvel kell rendelkeznie';

  @override
  String get validationAccountUsernameCharacters =>
      'A felhasználónév érvénytelen karaktereket tartalmaz';

  @override
  String get validationAccountAddressText =>
      'A cím érvénytelen szöveget tartalmaz';

  @override
  String get validationAccountPostal => 'Adjon meg érvényes postaládát';

  @override
  String get mobileCreateDriverError => 'Nem tudnak vezetni a sofőrök.';

  @override
  String get mobileCreateSubuserError =>
      'Nem lehet létrehozni a felhasználói felületet.';

  @override
  String get mobileLabelErrorRetry => 'Újra';

  @override
  String get mobileLabelLoadMore => 'Tovább töltse';

  @override
  String get mobileLabelDateEnd => 'Végső dátum';

  @override
  String get mobileLabelValidationScopeRequired =>
      'Válassza ki: legalább one Jármű';

  @override
  String get mobileLabelFilterAlertSeverity => 'súlyosság';

  @override
  String get mobileLabelFilterAlertAckAcknowledged => 'Elismerés';

  @override
  String get mobileLabelFilterLogsCategory => 'Kategória';

  @override
  String get mobileLabelFilterSensorSensor => 'érzékelő';

  @override
  String get mobileLabelCatalogDetailsTitle => 'Jármű adatai';

  @override
  String get mobileLabelCatalogOverspeedTitle => 'Gyorshajtás';

  @override
  String get mobileLabelCatalogGeofenceTitle => 'Geokerítés';

  @override
  String get mobileLabelCatalogSensorTitle => 'érzékelő';

  @override
  String get mobileLabelKpiEngineHours => 'Motoros órák';

  @override
  String get mobileLabelKpiCritical => 'Kritikus';

  @override
  String get mobileLabelKpiAcknowledged => 'Elismerés';

  @override
  String get mobileLabelDetailCopied => 'Kopírozás';

  @override
  String get mobileLabelDetailCopy => 'Másolás';

  @override
  String get mobileConfigureSensor => 'Konfigurálási szenzor';

  @override
  String get mobileCommandType => 'parancsnoki típus';

  @override
  String get mobileCommandFields =>
      'A parancsfájlok helyettesítése a küldés előtt';

  @override
  String get backendDiskPool => 'Disk Pool háttérkép';

  @override
  String get listenerDiskPool => 'Hallgatás a Disc Pool';

  @override
  String get diskPoolData => 'Disk pool adatbázis';

  @override
  String get poolUnavailable => 'Konténeres nem elérhető';

  @override
  String get poolPending => 'A feldolgozásra váró becsült rekordok';

  @override
  String get jobVehicleId => 'Jármű azonosító';

  @override
  String get jobDistance => 'Távolság';

  @override
  String get jobMoving => 'Mozgásban';

  @override
  String get jobTrips => 'Utak';

  @override
  String get jobStatus => 'Állapot';

  @override
  String get jobVehicle => 'Jármű';

  @override
  String get jobVelocity => 'Sebesség';

  @override
  String get jobEngine => 'motoros';

  @override
  String get jobIdle => 'Alapjárat';

  @override
  String get jobStopped => 'Áll';

  @override
  String get jobAlerts => 'Riasztások';

  @override
  String get jobType => 'Típus';

  @override
  String get jobTop => 'Maximális sebesség';

  @override
  String get jobAverage => 'Átlagos sebesség';

  @override
  String get jobStart => 'Indítás';

  @override
  String get jobEnd => 'Véget ér';

  @override
  String get jobLocation => 'Helyszín';

  @override
  String get jobDriver => 'Sofőr';

  @override
  String get jobTimestamp => 'Dátum és idő';

  @override
  String get jobCreateError => 'Jelentés nem hozható létre.';

  @override
  String get jobSeeSaved => 'Megmentett jelentések megtekintése';

  @override
  String get jobSpeedLimit => 'sebességkorlátozás';

  @override
  String get jobUnavailable => 'A kiválasztás már nem áll rendelkezésre.';

  @override
  String get mobileAcknowledgement => 'elismerés';

  @override
  String get fleetAllLabel => 'Összes';

  @override
  String get fleetTimeline => 'Idővonal';

  @override
  String get homeVersion => 'verzió';

  @override
  String get jobEmptyPlan => 'Ebben az időszakban nincs megrendelés';

  @override
  String get jobEventTime => 'Esemény idő';

  @override
  String get jobLast => 'Utolsó frissítés';

  @override
  String get jobGaps => 'Jelentés hiányosságok';

  @override
  String get jobIgnition => 'Gyújtás';

  @override
  String get jobPacketType => 'csomag típus';

  @override
  String get jobNotes => 'jegyzetek';

  @override
  String get jobLocalTime => 'A helyi eszközök időben megjelenített idő';

  @override
  String get jobZone => 'Időzóna';

  @override
  String get jobYes => 'Igen';

  @override
  String get jobNo => 'Nem';

  @override
  String get jobLoadError => 'A jelentés nem tölthető fel.';

  @override
  String get mapFloat => 'Nyitott lebegő térkép';

  @override
  String get mapFloatError =>
      'Nem lehet megnyitni a lebegő térképet. Ellenőrizze a kép-kép engedélyét az OpenVTS számára az Android beállításaiban.';

  @override
  String get cameraLive => 'Élő videó';

  @override
  String get cameraLiveBadge => 'ÉLŐ';

  @override
  String get cameraOffline =>
      'Tovább offline. Csatlakoztassa újra, hogy élő vagy rögzített videót nézzen.';

  @override
  String get cameraReplayFailed =>
      'Nem tudtam feltölteni a felvételt. Ellenőrizze a kapcsolatot, és próbálja meg újra.';

  @override
  String get cameraMute => 'Némítás';

  @override
  String get cameraUnmute => 'Némítás feloldása';

  @override
  String get cameraVolume => 'Videó hangereje';

  @override
  String get cameraTalk => 'Beszélgetés a sofőrrel';

  @override
  String get cameraStopTalk => 'Mikrofon kikapcsolása';

  @override
  String get cameraMicPermission =>
      'A beállítások alatt engedélyezze a mikrofon hozzáférését, hogy beszéljen a vezetővel.';

  @override
  String get cameraTalkFailed =>
      'Intercom nem elérhető. A mikrofon leállítása.';

  @override
  String get cameraResize => 'Húzza az átméretezéshez';

  @override
  String get cameraMove => 'Húzza a videó áthelyezéséhez';

  @override
  String get cameraSpeed => 'Lejátszási sebesség';

  @override
  String get cameraReconnect => 'Újra összekapcsolva…';

  @override
  String get cameraChannel => 'Csatorna';

  @override
  String get cameraAddWindow => 'Csatorna megnyitása új ablakban';

  @override
  String get cameraFloat => 'Videó megnyitása kép a képben módban';

  @override
  String get cameraFloatError =>
      'Nem tudod megnyitni a lebegő videót. Ellenőrizze a kép-kép engedélyét az OpenVTS számára az Android beállításaiban.';

  @override
  String get cameraShowWindow => 'Az ablakot a frontra';

  @override
  String cameraWindowLimit(int count) {
    return 'Egyszerre akár $count videó ablak is megnyitható. Zárja be az egyik ablakot, hogy megnyissa a másik csatornát.';
  }

  @override
  String get cameraWait => 'A kamera csatlakoztatása…';

  @override
  String get cameraRecordingWait => 'A felvételeket feltöltő…';

  @override
  String get cameraNoFrames =>
      'Nincs videó a Dashcam-ról. Ellenőrizze a kapcsolatot és visszaállítsa.';

  @override
  String get cameraPaused =>
      'A videó megállt, miközben az alkalmazás a háttérben volt.';

  @override
  String get cameraFailed =>
      'Az élő videó nem elérhető. Ellenőrizze a fényképezőgépet és a hozzáférést.';

  @override
  String get cameraReplay => 'Videó visszajátszása';

  @override
  String get cameraRange =>
      'Válasszon egy legfeljebb 24 órás időintervallumot.';

  @override
  String get cameraNoVideo =>
      'Nincs felvétel erre az időre és a minőségre. Próbáljon ki egy másik időt vagy minőséget.';

  @override
  String get cameraBusy =>
      'A kamera elfoglalt vagy offline. Zárja be a többi élő vagy újratöltött ablakot, és próbálja meg újra.';

  @override
  String get cameraReplayEnd => 'A kiválasztott felvétel vége';

  @override
  String get cameraPlay => 'Videó lejátszása';

  @override
  String get cameraExpand => 'Teljes képernyő';

  @override
  String get cameraShrink => 'Kilépés a teljes képernyőből';

  @override
  String get cameraQuality => 'Felvétel minősége';

  @override
  String get cameraOptimized => 'Optimalizálva';

  @override
  String get mapReplayLabel => 'Visszajátszás';

  @override
  String get mapEventsLabel => 'Események';
}
