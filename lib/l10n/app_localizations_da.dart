// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get networkOffline => 'Ingen internetforbindelse';

  @override
  String get shareTrackAction => 'Del';

  @override
  String get shareTrackFailure => 'Kan ikke dele denne link.';

  @override
  String get fleetRunningFor => 'Løber for';

  @override
  String get fleetStoppedFor => 'Stoppet for';

  @override
  String get fleetHistoryChooseDay =>
      'Vælg en dag for at se ruten, stop og timeline.';

  @override
  String get fleetHistorySelectDate => 'Vælg Dato';

  @override
  String get fleetHistoryEmptyDay => 'Ingen historie for denne dag.';

  @override
  String get fleetHistoryRouteSaved => 'Vejen reddes';

  @override
  String get fleetHistoryOptions => 'Historiske muligheder';

  @override
  String get fleetHistoryFilters => 'Stop og overspeed';

  @override
  String get fleetHistorySaveRoute => 'gem as Rute';

  @override
  String get fleetHistoryExports => 'Fuld historie med eksport';

  @override
  String get fleetHistoryExportRequestFailed =>
      'Det er ikke muligt at udfylde eksportanmodningen. Prøv igen';

  @override
  String get fleetHistoryCancelExport => 'Afbestil eksport';

  @override
  String get fleetHistoryDownload => 'Download af';

  @override
  String get fleetHistoryRows => 'Rækker';

  @override
  String get fleetHistorySaveFailed => 'Kan ikke redde vejen.';

  @override
  String get fleetHistoryExportFailed => 'Man kan ikke eksportere historie.';

  @override
  String get fleetHistoryStartPoint => 'Startpunkt';

  @override
  String get fleetHistoryEndPoint => 'Endelig punkt';

  @override
  String get fleetHistoryMinimum => 'Minimum af stands (min)';

  @override
  String get fleetHistoryData => 'Data er';

  @override
  String get fleetHistoryProvisional => 'Provisorisk';

  @override
  String get fleetHistoryEstimated => 'Anslået';

  @override
  String get fleetHistoryAverage => 'Avg Hastighed';

  @override
  String get fleetHistoryMaximum => 'Max Hastighed';

  @override
  String get fleetHistoryDurations => 'Varighed';

  @override
  String get fleetHistoryMinStop => 'Min stop';

  @override
  String get fleetVehicleDetails => 'Køretøjsoplysninger';

  @override
  String get fleetSpeed => 'Hastighed';

  @override
  String get fleetFrom => 'Fra';

  @override
  String get fleetTo => 'Til';

  @override
  String get fleetEventDetails => 'hændelsedetaljer';

  @override
  String get jobR01 => 'Køretøjsaktivitet og brug';

  @override
  String get jobR02 => 'Trip rapport';

  @override
  String get jobR03 => 'Landmark rapport';

  @override
  String get jobR04 => 'Overspeed rapport';

  @override
  String get jobR05 => 'Timeline rapport';

  @override
  String get jobR06 => 'Sensorrapportering';

  @override
  String get jobR07 => 'Advarselsrapporter';

  @override
  String get jobR08 => 'Logs rapport';

  @override
  String get jobR09 => 'GPS Kvalitet og kvalitet';

  @override
  String get jobR10 => 'Kørernes adfærd & sikkerhed';

  @override
  String get jobR11 => 'Brugeraktivitetsrapport';

  @override
  String get jobR12 => 'Planlagt vs aktuel rapport';

  @override
  String get jobR13 => 'Flådeudvalgets sammendrag';

  @override
  String get jobSaved => 'Redningsrapporterne';

  @override
  String get jobAvailable => 'Tilgængelige rapporter';

  @override
  String get jobNoSaved => 'Ingen gemte rapporter endnu';

  @override
  String get jobQueued => 'Sat i kø';

  @override
  String get jobRunning => 'Genererer';

  @override
  String get jobCancelling => 'aflysning';

  @override
  String get jobCancelled => 'aflyst';

  @override
  String get jobFailed => 'Mislykket';

  @override
  String get jobComplete => 'Fuldført';

  @override
  String get jobDaily => 'Dagligt vindue';

  @override
  String get jobAdvanced => 'Rapportering af indstillinger';

  @override
  String get jobMine => 'Min aktivitet';

  @override
  String get jobEveryone => 'Alle tilladte brugere';

  @override
  String get jobPlaces => 'Geofællesskaber og steder';

  @override
  String get jobRadius => 'POI radius (m) af';

  @override
  String get jobSensor => 'Sensorer';

  @override
  String get jobMin => 'Minimum af';

  @override
  String get jobMax => 'Maksimalt';

  @override
  String get jobGap => 'Indberetning af tab (min)';

  @override
  String get jobDelay => 'Forsinkelse (min)';

  @override
  String get jobQuiet => 'Ingen data (h)';

  @override
  String get jobJump => 'Højrefløjen (km/h)';

  @override
  String get jobDrift => 'GPS afgang (m)';

  @override
  String get jobReview => 'Se valg, datoer og grænser.';

  @override
  String get jobNarrow => 'Færdiggør din søgning for at se flere kampe.';

  @override
  String get jobJourney => 'Se rejsen';

  @override
  String get jobRoute => 'Rejse';

  @override
  String get jobDelete => 'Fjern denne gemte rapport?';

  @override
  String get jobCancel => 'Annullering af rapportgeneration?';

  @override
  String get jobCheck => 'Tjek gemte rapporter, før du genererer igen.';

  @override
  String get jobFull => 'Fuld eksportrapport';

  @override
  String get jobResults => 'Resultater';

  @override
  String get jobRecords => 'Rekordlister';

  @override
  String get jobSpeed => 'Hastighedsgrænse (km/h)';

  @override
  String get jobDeviceTime => 'Tidszonen af enheden';

  @override
  String get jobPrevious => 'Forrige side';

  @override
  String get jobNext => 'Næste side';

  @override
  String get jobActive =>
      'Genererer i baggrunden. Du kan vende tilbage fra gemte rapporter.';

  @override
  String get fleetHourUnit => 'h';

  @override
  String get fleetSecondUnit => 's';

  @override
  String get fleetList => 'Liste';

  @override
  String get fleetIdle => 'Tomgang';

  @override
  String get fleetNoData => 'Ingen data';

  @override
  String get fleetSearch => 'Søg efter navn eller plade';

  @override
  String get fleetRestricted => 'Begrænset';

  @override
  String get fleetNotReported => 'Ingen opdateringer endnu';

  @override
  String get fleetSpeedUnit => 'km/h';

  @override
  String get fleetDistanceToday => 'Dagens afstand';

  @override
  String get fleetEngineOn => 'Tænding til';

  @override
  String get fleetEngineOff => 'Tænding fra';

  @override
  String get fleetUpdated => 'Sidste opdatering';

  @override
  String get fleetAllApps => 'Alle apps';

  @override
  String get fleetOpenMap => 'Åbent kort';

  @override
  String get fleetResetFilters => 'Klare filtre';

  @override
  String get date => 'Dato';

  @override
  String get time => 'Tid';

  @override
  String get direction => 'retning';

  @override
  String get units => 'Enheder';

  @override
  String get appTitle => 'OpenVTS';

  @override
  String get settings => 'Indstillinger';

  @override
  String get localization => 'Lokalisering';

  @override
  String get language => 'Sprog';

  @override
  String get theme => 'Tema';

  @override
  String get dateFormat => 'Datoformat';

  @override
  String get timeFormat => 'Tidsformat';

  @override
  String get timezone => 'Tidszone';

  @override
  String get use24Hour => '24 timers tid';

  @override
  String get save => 'Gem';

  @override
  String get cancel => 'Annuller';

  @override
  String get edit => 'Rediger';

  @override
  String get search => 'Søg';

  @override
  String get delete => 'Slet';

  @override
  String get reset => 'Nulstil';

  @override
  String get close => 'Luk';

  @override
  String get back => 'Tilbage';

  @override
  String get next => 'Næste';

  @override
  String get prev => 'Forrige';

  @override
  String get loading => 'Indlæser…';

  @override
  String get error => 'Fejl';

  @override
  String get success => 'Succes';

  @override
  String get warning => 'Advarsel';

  @override
  String get light => 'Lys';

  @override
  String get dark => 'Mørk';

  @override
  String get system => 'Systemet er';

  @override
  String get en => 'Engelsk';

  @override
  String get hi => 'Hindi er';

  @override
  String get ar => 'Arabisk';

  @override
  String get es => 'Spansk';

  @override
  String get fr => 'fransk';

  @override
  String get pt => 'Portugisisk';

  @override
  String get profile => 'Profil';

  @override
  String get logout => 'Log ud';

  @override
  String get login => 'Log ind';

  @override
  String get register => 'Registrer';

  @override
  String get administrators => 'Administratorer';

  @override
  String get payments => 'Betalinger';

  @override
  String get support => 'Støtte';

  @override
  String get tickets => 'henvendelser';

  @override
  String get home => 'Hjem';

  @override
  String get dashboard => 'Oversigt';

  @override
  String get keepEditing => 'Fortsæt med at redigere';

  @override
  String get discardChanges => 'Afsked med ændringer';

  @override
  String get unsavedChanges => 'Ikke-gemte ændringer';

  @override
  String get refresh => 'Opdater';

  @override
  String get selectLanguage => 'Vælg sprog';

  @override
  String get selectTheme => 'Vælg tema';

  @override
  String get selectDateFormat => 'Vælg datoformat';

  @override
  String get selectTimeFormat => 'Vælg tidsspecifikation';

  @override
  String get selectTimezone => 'Vælg tidszone';

  @override
  String previewDate(String date) {
    return 'Forhåndsvisning: $date';
  }

  @override
  String previewTime(String time) {
    return 'Forhåndsvisning: $time';
  }

  @override
  String get settingsUpdated => 'Opdaterede indstillinger';

  @override
  String get profileUpdated => 'Profil opdateret.';

  @override
  String get localizationUpdated => 'Lokalisering af opdaterede indstillinger';

  @override
  String get failedToUpdate =>
      'Det lykkedes ikke at opdatere. Prøv venligst igen.';

  @override
  String get noData => 'Ingen data tilgængelige';

  @override
  String get retry => 'Prøv igen';

  @override
  String get confirmDiscard => 'Afsked med uberørte ændringer?';

  @override
  String confirmDiscardMessage(String tab) {
    return '$tab har ikke gemt edits. Afvisning vil miste disse ændringer.';
  }

  @override
  String get reportsTitle => 'Rapporter';

  @override
  String get reportsSearchHint => 'Søgningsrapporterne…';

  @override
  String reportsNoResultsFor(Object query) {
    return 'Der er ingen rapporter fundet for \"$query\"';
  }

  @override
  String get reportsGenerate => 'Generer rapport';

  @override
  String get reportsGenerating => 'Genererer…';

  @override
  String get reportsReset => 'Nulstil';

  @override
  String get reportsNoResults =>
      'Der blev ikke fundet resultater for de valgte filtre.';

  @override
  String get reportsScopeAll => 'alle køretøjer';

  @override
  String get reportsScopeSingle => 'Enkel køretøj';

  @override
  String get reportsScopeMultiple => 'Flere køretøjer';

  @override
  String get reportsScopeGroup => 'gruppe';

  @override
  String get reportsScopeSelectVehicle => 'Vælg køretøj';

  @override
  String get reportsScopeSelectVehicles => 'Vælg køretøjer';

  @override
  String get reportsScopeSelectGroup => 'Udvælg gruppe';

  @override
  String get reportsScopeSearchHint => 'Søg efter navn, plade eller IMEI…';

  @override
  String get reportsScopeDone => 'Færdig';

  @override
  String reportsScopeNVehiclesSelected(Object count) {
    return '$count køretøjer valgte';
  }

  @override
  String get reportsDateFrom => 'Start af';

  @override
  String get reportsDateTo => 'Slut';

  @override
  String get adminRole => 'Admin af';

  @override
  String get users => 'brugere';

  @override
  String get vehicles => 'Køretøjer';

  @override
  String get drivers => 'Chauffører';

  @override
  String get team => 'holdet';

  @override
  String get inventory => 'Lager';

  @override
  String get map => 'Kort';

  @override
  String get transactions => 'Transaktioner';

  @override
  String get calendar => 'Kalender';

  @override
  String get logs => 'Logfiler';

  @override
  String get plans => 'Planer';

  @override
  String get roles => 'Rollen';

  @override
  String get smtp => 'SMTP';

  @override
  String get settingsDescription =>
      'Administrer profil, lokalisering og SMTP indstillinger.';

  @override
  String get localizationDescription =>
      'Sprog, dato/tid, enheder og standardkortfokus.';

  @override
  String get whiteLabel => 'Hvid mærkning';

  @override
  String get saveChanges => 'Gem ændringer';

  @override
  String get textDirection => 'Tekstretning';

  @override
  String get languageAndDirection => 'Sprog & retning';

  @override
  String get languageAndDirectionSubtitle => 'Interface sprog og tekstretning.';

  @override
  String get dateAndTime => 'dato & tid';

  @override
  String get dateAndTimeSubtitle => 'Datoformat, tidsstil og tidszone.';

  @override
  String get unitsAndTheme => 'Enheder & tema';

  @override
  String get unitsAndThemeSubtitle => 'Fjernenheder og app-udseende.';

  @override
  String get defaultMapFocus => 'Default Map Fokus';

  @override
  String get defaultMapFocusSubtitle => 'Startkortets centrum og zoomniveau.';

  @override
  String get couldNotLoadLocalization => 'Kan ikke lokalisere.';

  @override
  String get localizationSaved => 'Lokalisering reddet';

  @override
  String get quickPresets => 'Hurtig præstation';

  @override
  String get settingsHeaderSubtitle =>
      'Profil, branding, mail, lokalisering og platformpræferencer.';

  @override
  String get localizationPreview => 'Lokalisering af forhåndsvisning';

  @override
  String get latitude => 'Breddegrad';

  @override
  String get longitude => 'Længdegrad';

  @override
  String get mapZoom => 'Kortet Zoom';

  @override
  String get mapCenter => 'Kortets centrum';

  @override
  String get kilometers => 'Kilometre';

  @override
  String get miles => 'Miles';

  @override
  String get latitudeRequired => 'Latitude er påkrævet.';

  @override
  String get validLatitude => 'Indtast en gyldig breddegrad.';

  @override
  String get latitudeRange => 'Breddegrad skal være mellem -90 og 90.';

  @override
  String get longitudeRequired => 'Langt er nødvendigt.';

  @override
  String get validLongitude => 'Indtast en gyldig længde.';

  @override
  String get longitudeRange => 'Længdegrad skal være mellem -180 og 180.';

  @override
  String get mapZoomRequired => 'Det kræver en zoom.';

  @override
  String get validMapZoom => 'Indtast et gyldigt zoomniveau.';

  @override
  String get mapZoomRange => 'Kortzoom skal være mellem 1 og 22.';

  @override
  String get unsupportedLanguageFallback =>
      'Det gemte sprog er ikke tilgængeligt i appen. Vælg et sprog, der understøttes; Engelsk er i brug for nu.';

  @override
  String homeWorkspace(Object role) {
    return '$role Arbejdspladser';
  }

  @override
  String get homeAccessUnavailable =>
      'Arbejdspladsadgang kunne ikke opfriskes. Træk ned til retry.';

  @override
  String get homeCopyright => '© 2026 Open VTS Alle rettigheder forbeholdes.';

  @override
  String get lightMode => 'Lys mode';

  @override
  String get darkMode => 'Mørk mode';

  @override
  String get landmarksStudio => 'Landmarks Studios værker';

  @override
  String get trackLinks => 'Track til venstre';

  @override
  String get messages => 'Budskaber';

  @override
  String get accounts => 'Konti';

  @override
  String get notifications => 'Notifikationer';

  @override
  String get operations => 'Operationer';

  @override
  String get server => 'Serveren';

  @override
  String get trips => 'Ture';

  @override
  String get documents => 'Dokumenter';

  @override
  String get userRole => 'Bruger';

  @override
  String get subuserRole => 'Underbrugere';

  @override
  String get driverRole => 'Fører';

  @override
  String get superadminRole => 'Superadmin';

  @override
  String get demoReadOnly => 'Demo • Læs-kun';

  @override
  String get security => 'Sikkerhed';

  @override
  String get routeBuilderCreate => 'Opret Rute';

  @override
  String get routeBuilderEdit => 'Rediger Rute';

  @override
  String get routeBuilderName => 'Rute navn';

  @override
  String get routeBuilderNameHint => 'For eksempel morgenleveringer';

  @override
  String get routeBuilderNameError => 'Skriv et navne med mindst 2 tegn.';

  @override
  String get routeBuilderStops => 'Stopperne';

  @override
  String get routeBuilderAddStop => 'Tilføj stop';

  @override
  String get routeBuilderEditStop => 'Edit Stop';

  @override
  String get routeBuilderStopName => 'Stop navnet';

  @override
  String get routeBuilderStopNameError => 'Skriv et navn mellem 1 og 160 tegn.';

  @override
  String get routeBuilderAddress => 'adresse (valgfrit)';

  @override
  String get routeBuilderCoordinates => 'Koordinaterne';

  @override
  String get routeBuilderLatitude => 'Breddegrad';

  @override
  String get routeBuilderLongitude => 'Længdegrad';

  @override
  String get routeBuilderCoordinateError =>
      'Indtast en gyldig breddegrad (−90 til 90) og længdegrad (−180 til 180).';

  @override
  String get routeBuilderMap => 'Vælg på kortet';

  @override
  String get routeBuilderMapHint =>
      'Tryk på kortet for at vælge en stop-position.';

  @override
  String get routeBuilderUseLocation => 'Brug af placering';

  @override
  String get routeBuilderPoi => 'Interessepunkter';

  @override
  String get routeBuilderGeofence => 'Geofællesskab';

  @override
  String get routeBuilderLandmarkSearch => 'Søg efter gemte landemærker';

  @override
  String get routeBuilderNoLandmarks =>
      'Ingen matchende landemærker med gyldige koordinater.';

  @override
  String get routeBuilderLandmarkError =>
      'Kan ikke indlæse gemte landemærker. Prøv venligst igen.';

  @override
  String get routeBuilderStopLimit =>
      'En rute kan indeholde op til 100 stop, herunder returstoppet.';

  @override
  String get routeBuilderMinimumStops => 'Tilføj mindst 2 forskellige stop.';

  @override
  String get routeBuilderRoundTrip => 'Tilbage til start';

  @override
  String get routeBuilderRoundTripHint =>
      'Tilføj startpunktet som den endelige destination.';

  @override
  String get routeBuilderOptimize => 'Optimere ordre';

  @override
  String get routeBuilderOptimizeHint =>
      'Reorders stopper ved hjælp af geografisk afstand, bevarer din start og destination. Afstanden beregnes separat.';

  @override
  String get routeBuilderRoadPath => 'Forhåndsvisning af vejvej';

  @override
  String get routeBuilderRouting => 'Beregning af køretur…';

  @override
  String get routeBuilderRoutingError =>
      'Der er ingen køretur til rådighed. Tjek stop-lokationerne eller din forbindelse, og prøv igen.';

  @override
  String get routeBuilderReady => 'Kørsel af ruten klar';

  @override
  String get routeBuilderChanged =>
      'Stop ændrede sig. Forudsig den nye køreplan, før du sparer.';

  @override
  String get routeBuilderSaveError =>
      'Man kunne ikke redde vejen. Prøv venligst igen.';

  @override
  String get routeBuilderAccessDenied =>
      'Du har ikke tilladelse til at oprette eller redigere ruter.';

  @override
  String get routeBuilderOrigin => 'Start af';

  @override
  String get routeBuilderDestination => 'Destinationerne';

  @override
  String get routeBuilderWaypoint => 'Stoppe op';

  @override
  String get routeBuilderShapePoint => 'Ruteformet vej';

  @override
  String get routeBuilderMoveUp => 'Flyt tidligere';

  @override
  String get routeBuilderMoveDown => 'Flyt senere';

  @override
  String get routeBuilderRemove => 'Fjern stop';

  @override
  String get routeBuilderNoStops =>
      'Tilføj dit startpunkt og destination, så alle stop undervejs.';

  @override
  String get routeBuilderSavedGeometry => 'Redning af vej';

  @override
  String get routeBuilderEditingLoadError =>
      'Jeg kunne ikke lade den fulde rute. Gå tilbage og prøv igen.';

  @override
  String get routeBuilderDiscardTitle => 'Skal der ændres rute?';

  @override
  String get routeBuilderDiscardMessage =>
      'Dine uopbevarede ruteændringer vil blive tabt.';

  @override
  String get routeBuilderDiscard => 'afskedigelse';

  @override
  String get routeBuilderKeepEditing => 'Fortsæt med at redigere';

  @override
  String get routeBuilderClose => 'Luk';

  @override
  String get routeBuilderRetry => 'Prøv igen';

  @override
  String get routeBuilderMapAttribution =>
      '© OpenStreetMap bidragydere · Routing: OSRM';

  @override
  String get routeBuilderRouteDetails => 'Rute detaljer';

  @override
  String get routeBuilderMinutes => 'Min af';

  @override
  String get routeBuilderDistanceUnit => 'km';

  @override
  String get routeBuilderChooseSource => 'Tilføj et stop fra';

  @override
  String get routeBuilderLandmarksPermission =>
      'Gemte landemærker kræver tilladelse fra Landmarks.';

  @override
  String get routeBuilderShapeHint =>
      'Formpunkter guider vejen. De er ikke leveringsstop. Optimering fjerner formpunkter.';

  @override
  String get routeBuilderGeofenceHint =>
      'Brug af Geofence Center. Bekræft, at det er tilgængeligt på vej.';

  @override
  String selectField(Object field) {
    return 'Vælg $field';
  }

  @override
  String searchField(Object field) {
    return 'Søg $field';
  }

  @override
  String noMatchingField(Object field) {
    return 'Ingen match $field';
  }

  @override
  String fieldRequired(Object field) {
    return '$field er påkrævet';
  }

  @override
  String get clearSelection => 'Ryd';

  @override
  String get clearSearch => 'Ryd søg';

  @override
  String get noResults => 'Ingen resultater';

  @override
  String get select => 'vælg';

  @override
  String get unableToLoad => 'Kan ikke lade sig lade';

  @override
  String get mobileApiToken => 'API Tænder';

  @override
  String get mobileTokenOnce =>
      'Denne token vises kun én gang. Opbevar det sikkert. Enhver med det kan få adgang til de valgte API tilladelser.';

  @override
  String get mobileSaveRecovery => 'Gem dine genoprettelseskoder';

  @override
  String get mobileRecoveryHelp =>
      'Hver kode fungerer én gang, hvis du mister din autentiseringsværktøj. Disse erstatter tidligere genoprettelseskoder. Hold dem på et sikkert sted.';

  @override
  String get mobileCopiedSecurely => 'Kopieret af. Gem dette sikkert.';

  @override
  String get mobileSavedSecurely => 'Jeg har gemt det sikkert';

  @override
  String get mobileDone => 'Færdig';

  @override
  String get mobileRevokeTokenQuestion => 'API Tildelingsforslag?';

  @override
  String mobileTokenStops(Object name) {
    return '$name vil straks stoppe med at arbejde.';
  }

  @override
  String get mobileRevoke => 'tilbagekaldt';

  @override
  String get mobileMfa => 'Multi-factor autentisering af';

  @override
  String get mobileMfaOn => 'MFA er på';

  @override
  String get mobileMfaOff => 'MFA er udgået';

  @override
  String get mobileMfaHelp => 'Beskyt login med din autentiseringsapp.';

  @override
  String get mobileSecuritySessions =>
      'Sikkerhedsændringerne underskriver andre sessioner og ugyldiggør eksisterende API tokens.';

  @override
  String mobileAddedDate(Object date) {
    return 'Tilføj $date';
  }

  @override
  String get mobileRemoveAuthenticator => 'Fjern autentiseringsværktøjet';

  @override
  String get mobileAddAuthenticator => 'Tilføj autentiseringsværktøjer';

  @override
  String get mobileSetupMfa => 'Opbygning MFA';

  @override
  String mobileRecoveryRemaining(Object count) {
    return '$count ubrugte genoprettelseskoder';
  }

  @override
  String get mobileReplaceRecovery => 'Udskiftning af genoprettelseskoder';

  @override
  String get mobileTurnOffMfa => 'Sæt dig ned MFA';

  @override
  String get mobileApiAccess => 'API Tilgængelighed';

  @override
  String get mobileApiHelp =>
      'Opret legitimationsoplysninger til integrationer med tilladelserne i din konto.';

  @override
  String get mobileReadWrite => 'Læs og skriv';

  @override
  String get mobileReadOnly => 'Læs kun';

  @override
  String get mobileExpires => 'Udløber:';

  @override
  String get mobileInactive => 'Inaktiv';

  @override
  String get mobileRevokeToken => 'Tilbagekaldelse af token';

  @override
  String get mobileCreateToken => 'API skabte symboler';

  @override
  String get mobileDeleteAccount => 'Slet Konto';

  @override
  String get mobileDeleteWorkspaceHelp =>
      'Slet din konto og adgang til arbejdsområdet, herunder underbrugere. Alle sessioner afsluttes. Denne handling kan ikke fjernes i appen.';

  @override
  String get mobileDeleteSelfHelp =>
      'Slet din konto og afslut dine sessioner. Denne handling kan ikke fjernes i appen.';

  @override
  String get mobileDeleteMyAccount => 'Slet min konto';

  @override
  String get mobilePasswordOnly =>
      'Fremtidige tilmeldinger vil kun have brug for dit password.';

  @override
  String get mobileRecoveryReplaced =>
      'Dine tidligere genoprettelseskoder vil stoppe med at fungere.';

  @override
  String get mobileTokenName => 'Token Navn';

  @override
  String get mobileAuthenticatorName => 'Autentiseringsnavnet';

  @override
  String get mobileEnterName => 'Indtast et navn.';

  @override
  String get mobileAccess => 'Adgang til';

  @override
  String get mobileExpiresAfter => 'Udløber efter';

  @override
  String mobileDays(Object count) {
    return '$count dage';
  }

  @override
  String get mobileCurrentPassword => 'Nuværende adgangskode';

  @override
  String get mobileEnterPassword => 'Indtast dit password.';

  @override
  String get mobileAuthenticatorOrRecovery =>
      'Authenticator eller genoprettelseskode';

  @override
  String get mobileEnterVerification => 'Indtast din verifikationskode.';

  @override
  String get mobileDeleteConfirmation =>
      'Jeg forstår, at min konto og arbejdsområdeadgang vil blive slettet.';

  @override
  String get mobileContinue => 'Fortsæt';

  @override
  String get mobileSixDigits => 'Indtast alle 6 cifre.';

  @override
  String get mobileConnectAuthenticator => 'Tilslut din autentiseringsværktøj';

  @override
  String get mobileScanQrHelp =>
      'Scan QR-koden med en anden enhed, eller kopiér opsætningsnøglen til din godkendelsesapp. Opsætningen udløber om 10 minutter.';

  @override
  String get mobileCopySetup => 'Kopiér oprettelsesnøgle';

  @override
  String get mobileNewAuthenticatorCode => 'Ny autentiseringsskema';

  @override
  String get mobileVerifying => 'Tjekket…';

  @override
  String get mobileConfirm => 'Bekræft';

  @override
  String get mobileVerifySignIn => 'Bekræft login';

  @override
  String get mobileUnusedRecovery =>
      'Indtast en af dine ubrugte genoprettelseskoder.';

  @override
  String get mobileAuthenticatorInstructions =>
      'Indtast den sekscifrede kode fra din autentiseringsapp.';

  @override
  String get mobileRecoveryCode => 'Gendannelseskode';

  @override
  String get mobileAuthenticatorCode => 'Kode fra godkendelsesappen';

  @override
  String get mobileCompleteRecovery => 'Indtast en komplet genopretningskode.';

  @override
  String get mobileVerifyAndSignIn => 'Bekræft og log ind';

  @override
  String get mobileUseAuthenticator => 'Brug af autentiseringscode';

  @override
  String get mobileUseRecovery => 'Brug gendannelseskode';

  @override
  String get mobileBackSignIn => 'Tilbage til login';

  @override
  String get mobileName => 'Navn';

  @override
  String get mobileCallingCode => 'Landets opkaldskode';

  @override
  String get mobileMobileNumber => 'Mobilnummer';

  @override
  String get mobileAddress => 'Adresse';

  @override
  String get mobileCountry => 'Land';

  @override
  String get mobileState => 'Land / provins';

  @override
  String get mobileCity => 'By';

  @override
  String get mobilePostcode => 'Postnummer';

  @override
  String get mobileChangePassword => 'Ændre password';

  @override
  String get mobileRequired => 'Dette felt er påkrævet.';

  @override
  String get mobileValidEmail => 'Indtast en gyldig engelsk e-mail adresse.';

  @override
  String get mobilePasswordSessions =>
      'Ændring af dit password underskriver dig fra alle sessioner.';

  @override
  String get mobileNewPassword => 'Ny adgangskode';

  @override
  String get mobilePasswordCharacters => 'Brug 6-72 engelske tegn.';

  @override
  String get mobileDifferentPassword => 'Vælg et andet password.';

  @override
  String get mobileConfirmPassword => 'Bekræft ny adgangskode';

  @override
  String get mobilePasswordMismatch => 'Passwords matcher ikke.';

  @override
  String get mobileChangesSaved => 'Ændringer reddet';

  @override
  String get mobileLanguageCodeHelp => 'Indtast en sprogkode som en eller hi.';

  @override
  String get mobileReload => 'Reload';

  @override
  String get mobileEnterYourName => 'Indtast dit navn.';

  @override
  String get mobileEnterCallingCode => 'Indtast en opkaldskode.';

  @override
  String get mobileValidMobile => 'Indtast et gyldigt mobilnummer.';

  @override
  String get mobileSaveProfile => 'Sikkerhedsprofil';

  @override
  String get mobileDisplayPreferences => 'Viser præferencer';

  @override
  String get mobileDateFormat => 'Datoformat';

  @override
  String get mobileTimeFormat => 'Tidsformat';

  @override
  String get mobileDistanceUnit => 'Afstandsstyringsenhed';

  @override
  String get mobileTextDirection => 'Tekstretning';

  @override
  String get mobileTimeOffset => 'Tidszone offset';

  @override
  String get mobileLanguageCode => 'Sprogkode';

  @override
  String get mobileSavePreferences => 'Gem dine præferencer';

  @override
  String get mobileProofAccountChanged =>
      'Adgang til kontoen ændres. Genåbner denne rejseproof.';

  @override
  String get mobileActivity => 'Aktivitet';

  @override
  String get mobileAllStatuses => 'Alle statusser';

  @override
  String get mobileApproximateRoute =>
      'Nærmeste stop sekvens • nummererede stop';

  @override
  String get mobileAttention => 'opmærksomhed';

  @override
  String get mobileChooseRoute => 'Vælg en rute';

  @override
  String get mobileValidSchedule => 'Vælg et gyldigt tidsplan.';

  @override
  String get mobileValidStartTime => 'Vælg en gyldig starttid.';

  @override
  String get mobileChooseVehicle => 'Vælg et køretøj';

  @override
  String get mobileChooseVehicleRoute => 'Vælg et køretøj og en rute.';

  @override
  String get mobileChooseEligibleVehicle => 'Vælg et kvalificeret køretøj';

  @override
  String get mobileEndDateAfterStart =>
      'Vælg en slutdato på eller efter startdatoen.';

  @override
  String get mobileChooseWeekday => 'Vælg mindst én dag i ugen.';

  @override
  String get mobileChooseDate => 'Vælg dato';

  @override
  String get mobileChooseDateRange => 'Vælg en række datoer';

  @override
  String get mobileChooseDay => 'Vælg dag';

  @override
  String get mobileMultiDayHelp =>
      'Vælg start- og afslutningsdato og tid for en flerdages rejse.';

  @override
  String get mobileFutureDate => 'Vælg i dag eller en senere dato.';

  @override
  String get mobileCompleted => 'Fuldført';

  @override
  String get mobileCompletionAfterStart =>
      'Afslutningen skal være efter start.';

  @override
  String get mobileCreateRouteFirst =>
      'Skab en rute til at begynde planlægning.';

  @override
  String get mobileCreateSchedule => 'Opret tidsplan';

  @override
  String get mobileCreateTrip => 'Opret en rejse';

  @override
  String get mobileDeleteSchedule => 'Udskyd tidsplanen';

  @override
  String get mobileDiscardChanges => 'Afsked med ændringer';

  @override
  String get mobileDiscardTrip => 'Udskydning af rejser ændrer?';

  @override
  String get mobileEditRecurring => 'Edit gentagende tidsplan';

  @override
  String get mobileEditSchedule => 'Edit tidsplan';

  @override
  String get mobileEndDate => 'Endelig dato';

  @override
  String get mobileEndSchedule => 'Endelig tidsplan';

  @override
  String get mobileEndTime => 'End tid';

  @override
  String get mobileEndTimeAfterStart =>
      'Endetid skal være senere end starttid.';

  @override
  String get mobileEndsOptional => 'Slut med (valgfrit)';

  @override
  String get mobileTripTitleLength => 'Skriv en titel på mellem 2 og 120 tegn.';

  @override
  String get mobileAtLeastTwo => 'Indtast mindst 2 tegn';

  @override
  String get mobileAtLeastThree => 'Indtast mindst 3 tegn';

  @override
  String get mobileExpandRoute => 'Udvidet rute kort';

  @override
  String get mobileFitRoute => 'Fint vej';

  @override
  String get mobileNoGpsPlanning =>
      'GPS er ikke tilgængelig. Rejsen kan planlægges, men live tracking vil ikke være tilgængelig.';

  @override
  String get mobileKeepEditing => 'Fortsæt med at redigere';

  @override
  String get mobileKeepSchedule => 'Hold tidsplanen';

  @override
  String get mobileLastKnownPosition => 'Sidste kendte køretøjsposition';

  @override
  String get mobileLatestStart => 'Seneste starttidspunkt';

  @override
  String get mobileNextMonth => 'Næste måned';

  @override
  String get mobileNoEligible =>
      'Der er ikke tilgængeligt kvalificeret køretøj.';

  @override
  String get mobileNoEligibleHelp =>
      'Der er ikke tilgængeligt kvalificeret køretøj. Tildel en aktiv chauffør til et aktivt køretøj, før du planlægger.';

  @override
  String get mobileNoRecordsView => 'Ingen optegnelser for denne opfattelse.';

  @override
  String get mobileNoRouteGps =>
      'Der er ingen rute eller GPS koordinater til rådighed for denne tur.';

  @override
  String get mobileStopsWithoutGeometry =>
      'Numberede stop • rutegeometri ikke tilgængelig';

  @override
  String get mobilePause => 'Pause';

  @override
  String get mobilePlanTrip => 'Planlægge Trip';

  @override
  String get mobilePlannedNumbered => 'Planlagt rute • nummererede stop';

  @override
  String get mobilePreviousMonth => 'Forrige måned';

  @override
  String get mobileReasonRemark => 'Grund / bemærkninger';

  @override
  String get mobileRecurring => 'gentagne';

  @override
  String get mobileRecurringSchedule => 'Gentagende tidsplan';

  @override
  String get mobileRecurringActions => 'Gentagende tidsplan for aktioner';

  @override
  String get mobileRefreshPlanning => 'Refresh planlægningsmuligheder';

  @override
  String get mobileRefreshSchedule =>
      'Opdater denne tidsplan, før du redigerer den.';

  @override
  String get mobileRemarkOptional => 'Opmærksomhed (valgfrit)';

  @override
  String get mobileRemoveEndDate => 'Fjern slutdato';

  @override
  String get mobileRepeatOn => 'Gentag det';

  @override
  String get mobileResume => 'Resumé af';

  @override
  String get mobileRoute => 'Rute';

  @override
  String get mobileRunning => 'I bevægelse';

  @override
  String get mobileSaveShareProof => 'Gem eller del bevis';

  @override
  String get mobileSaveSchedule => 'Gem tidsplanen';

  @override
  String get mobileSchedule => 'Tidsplan';

  @override
  String get mobileScheduleSaved => 'Tidslinje gemt';

  @override
  String get mobileSearchRoutes => 'Søg efter Ruter';

  @override
  String get mobileSearchVehicleDriver =>
      'Søg efter køretøj, plade eller chauffør';

  @override
  String get mobileSkipDates => 'Skip datoer (valgfrit)';

  @override
  String get mobileSkipDatesRange =>
      'Skift datoer skal være inden for tidsplanen dato rækkevidde.';

  @override
  String get mobileStartTime => 'Starttidspunkt';

  @override
  String get mobileStarts => 'Startede';

  @override
  String get mobileStatus => 'Status er';

  @override
  String get mobileSubmittedProofs => 'Indsendte beviser';

  @override
  String get mobileAnyTimeDay =>
      'Føreren kan starte på en hvilken som helst tid på den valgte dag.';

  @override
  String get mobileStartWindowHelp =>
      'Føreren kan starte inden for dette tidsvindu. Slutningen af vinduet er ikke færdiggørelsestiden.';

  @override
  String get mobileRequestFailed =>
      'Anmodningen kunne ikke afsluttes. Frisk og prøv igen.';

  @override
  String get mobileRouteUnavailable =>
      'Den gemte rute er ikke tilgængelig for planlægning. Frisk ruter og prøv igen.';

  @override
  String get mobileAccountTimeHelp =>
      'Rejsen starter på et bestemt tidspunkt i kontoens tidszone.';

  @override
  String get mobilePdfPreviewFailed =>
      'PDF kunne ikke forudses. Brug Save eller Share til at åbne den i en anden app.';

  @override
  String get mobileImagePreviewFailed =>
      'Dette billede kunne ikke forhåndsvises. Brug Save eller Share til at åbne den i en anden app.';

  @override
  String get mobileToday => 'I dag';

  @override
  String get mobileTripCreated => 'Trip skabt';

  @override
  String get mobileTripDetails => 'Trip detaljer';

  @override
  String get mobileTripRoute => 'Trip rute';

  @override
  String get mobileTripTitle => 'Trip titel';

  @override
  String get mobileProofShareFailed =>
      'Jeg kan ikke dele denne beviser. Prøv venligst igen.';

  @override
  String get mobileUnavailableVehicles => 'Udenforgængelige køretøjer';

  @override
  String get mobileMaxSkipDates => 'Brug på højst 100 skip datoer';

  @override
  String get mobileRemarkLength =>
      'Brug ikke mere end 600 tegn til kommentarerne.';

  @override
  String get mobileValidDates => 'Brug gyldige datoer i YYY-MM-DD-format';

  @override
  String get mobileVehicleGpsPosition => 'GPS Bilens placering';

  @override
  String get mobileVehicleDriver => 'Køretøj og chauffør';

  @override
  String get mobileVehicleRoute => 'Køretøj og rute';

  @override
  String get mobileViewTrip => 'Se rejser';

  @override
  String get mobileDatesPerLine => 'YYYY-MM-DD, en dato pr. linje';

  @override
  String get mobileDiscardPlanningHelp =>
      'Dine ikke gemte planlægningsændringer vil blive tabt. De gemte ruter vil forblive tilgængelige.';

  @override
  String mobileTimesTimezone(Object timezone) {
    return 'Tidspunktet for brug $timezone.';
  }

  @override
  String mobileStopsCount(Object count) {
    return '$count afslutninger';
  }

  @override
  String mobileTripsCount(Object count) {
    return '$count træk';
  }

  @override
  String mobileLoadMoreCount(Object loaded, Object total) {
    return 'Lade mere ($loaded af $total)';
  }

  @override
  String mobileScheduledDate(Object date) {
    return 'Udgivet: $date';
  }

  @override
  String mobileEndsDate(Object date) {
    return 'Slutninger: $date';
  }

  @override
  String mobileNextDate(Object date) {
    return 'Næste: $date';
  }

  @override
  String mobileGpsStatus(Object status) {
    return 'Køretøj GPS: $status';
  }

  @override
  String mobileLastPosition(Object date) {
    return 'Sidste plads: $date';
  }

  @override
  String mobileActualDistance(Object distance) {
    return 'Den aktuelle afstand: $distance km';
  }

  @override
  String mobileTripScore(Object value) {
    return 'Rejse score: $value';
  }

  @override
  String mobileStopsProgress(Object completed, Object total) {
    return '$completed/$total afslutninger';
  }

  @override
  String mobileScheduleAction(Object action) {
    return '$action gentagne tidsplaner.';
  }

  @override
  String get dateRangeSelect => 'Vælg datointerval';

  @override
  String get dateRangeChoose => 'Vælg dato Range';

  @override
  String get dateTimeRangeChoose => 'Vælg dato og tid';

  @override
  String get dateRangeFrom => 'Fra';

  @override
  String get dateRangeTo => 'Til';

  @override
  String get dateRangeSelected => 'Udvalgt rækkevidde';

  @override
  String get dateRangeStartTime => 'Start tid';

  @override
  String get dateRangeEndTime => 'End tid';

  @override
  String get dateRangeSelectStartTime => 'Vælg starttidspunkt';

  @override
  String get dateRangeSelectEndTime => 'Vælg sluttid';

  @override
  String get dateRangeInvalidTime =>
      'Endetid skal være efter starttidspunktet.';

  @override
  String get dateRangeCustom => 'Tilpasset';

  @override
  String get dateRangeLastHour => 'Sidste time';

  @override
  String get dateRangeLast3Hours => 'De sidste 3 timer';

  @override
  String get dateRangeLast6Hours => 'Sidste 6 timer';

  @override
  String get dateRangeLast12Hours => 'De sidste 12 timer';

  @override
  String get dateRangeLast24Hours => 'De sidste 24 timer';

  @override
  String get dateRangeToday => 'I dag';

  @override
  String get dateRangeYesterday => 'I går';

  @override
  String get dateRangeThisWeek => 'Denne uge';

  @override
  String get dateRangeLastWeek => 'Sidste uge';

  @override
  String get dateRangeLast7Days => 'Sidste 7 dage';

  @override
  String get dateRangeLast30Days => 'Sidste 30 dage';

  @override
  String get apply => 'Anvend';

  @override
  String get calendarToday => 'I dag';

  @override
  String get calendarPreviousMonth => 'Forrige måned';

  @override
  String get calendarNextMonth => 'Næste måned';

  @override
  String get calendarExpiry => 'Udløb';

  @override
  String get legacyUi869d62ddcd => ' For at aktivere knappen.';

  @override
  String get legacyUi7f4f41c8c3 => '#RRGGBB';

  @override
  String get legacyUi9515360684 => '+ Tilføj nyt udstyr';

  @override
  String get legacyUi6116c134de => '+ Skab en ny plan';

  @override
  String get legacyUic10e9a1c41 => '+ Opret ny bruger';

  @override
  String get legacyUi5e9a7040e4 => '2 Digitale';

  @override
  String get legacyUia0483eec37 => '3 Digitale';

  @override
  String get legacyUi3994dbd48e => '6 - 35 karakterer';

  @override
  String get legacyUi250e268e83 => '7 til 15 tal';

  @override
  String get legacyUie69a9a5ee9 => '7 dages brug';

  @override
  String get legacyUib8cee60c75 =>
      'En underbruger kan kun bruge funktioner og rapporter, der er tilgængelige for din konto. Indstillinger og konto sikkerhed forbliver tilgængelige.';

  @override
  String get legacyUif0ee13e963 => 'Begrænset adgang';

  @override
  String get legacyUi6e702cb4e0 => 'Konto status';

  @override
  String get legacyUi6d6eba9279 => 'Kontoadgang';

  @override
  String get legacyUi82cf8a5fc7 => 'Kontoindstillinger';

  @override
  String get legacyUi9beb96dac8 => 'Anerkendelse';

  @override
  String get legacyUibf539b1d10 => 'Acme Logistics Pvt. Ltd.';

  @override
  String get legacyUic3cd636a58 => 'Handlinger';

  @override
  String get legacyUia733b809d2 => 'Aktiv';

  @override
  String get legacyUi15cf579b89 => 'Aktiv varighed';

  @override
  String get legacyUifaa171bc07 => 'aktiv køretøj';

  @override
  String get legacyUibde34d0278 => 'Aktiv status';

  @override
  String get legacyUi14c5b09cd4 => 'Aktivitetens detaljer';

  @override
  String get legacyUifbed23bc25 => 'Aktivitetslogfiler';

  @override
  String get legacyUie35effbf63 => 'Aktivitetsdato rækkevidde';

  @override
  String get legacyUicbd19b5c39 => 'skuespiller';

  @override
  String get legacyUi7980ca2475 => 'Brugeren af skuespilleren';

  @override
  String get legacyUi4ac5084db4 => 'Tilføj enhed eller SIM';

  @override
  String get legacyUiaa752d14b8 => 'Tilføj Chauffør';

  @override
  String get legacyUi224f2486e6 => 'Tilføj inventor';

  @override
  String get legacyUi1836b111cd => 'Tilføj Meta Row';

  @override
  String get legacyUi31dd5bb29e => 'Tilføj nyt hold';

  @override
  String get legacyUi47b2149c9c => 'Tilføj plan';

  @override
  String get legacyUic08d1e9d3f => 'Tilføj sensor';

  @override
  String get legacyUi12071f1c87 => 'Tilføj en ny plan eller ændre din søgning.';

  @override
  String get legacyUic0c181937e => 'Tilføj atribut';

  @override
  String get legacyUi5367d642e2 => 'Tilføj kreditter';

  @override
  String get legacyUi1fa55e4562 => 'Tilføj metadata row';

  @override
  String get legacyUi7be087b7a7 => 'Tilføj bevis';

  @override
  String get legacyUib68734c259 => 'Tilføjet';

  @override
  String get legacyUi41b5f2e6ae => 'Yderligere noter';

  @override
  String get legacyUid5e920a5cb => 'Adresse linje';

  @override
  String get legacyUi7748043229 => 'Adresse og geografiske detaljer.';

  @override
  String get legacyUi4faa35048a => 'Admin login anmodning er færdig.';

  @override
  String get legacyUi1eda23758b => 'Administrator';

  @override
  String get legacyUi3df513225f => 'Administrator er skabt.';

  @override
  String get legacyUif981236722 => 'Berørte køretøjer';

  @override
  String get legacyUib7fb586ff2 => 'Lufthavnen';

  @override
  String get legacyUi25f8c55de8 => 'Alarm af';

  @override
  String get legacyUib5faca3a78 => 'Advarselstype';

  @override
  String get legacyUic03d80790d => 'Alle administratorer';

  @override
  String get legacyUi0b313a76be => 'Alle lande';

  @override
  String get legacyUiffeed47b5a => 'Alle udbydere';

  @override
  String get legacyUi4745c5dce5 => 'hele tiden';

  @override
  String get legacyUieb672cb3ba => 'Alle typer';

  @override
  String get legacyUib4f25a1426 => 'Alle brugere';

  @override
  String get legacyUidd9eb32418 => 'alle køretøjer';

  @override
  String get legacyUi060be00f4f => 'Alle kategorier';

  @override
  String get legacyUi0aaede0bb1 => 'Alle meddelelser er markeret som læst.';

  @override
  String get legacyUi30c8a0fc9c => 'Alle typer';

  @override
  String get legacyUice832d9b31 => 'Alle brugere';

  @override
  String get legacyUie512a2f10a => 'Tillad historie';

  @override
  String get legacyUif8f993b052 => 'Tillad historisk adgang til ruten.';

  @override
  String get legacyUi1ffee134b1 =>
      'Tillad besøgende at logge ind i et demo-arbejdsområde.';

  @override
  String get legacyUie5d30dc481 => 'Tilladte rækkevidde: 10–300';

  @override
  String get legacyUi22786d42cc => 'Højde';

  @override
  String get legacyUi43dc8532f7 => 'Beløb';

  @override
  String get legacyUi76aa32f207 => 'Mængde *';

  @override
  String get legacyUia01154a861 => 'Beløb override';

  @override
  String get legacyUi7d66157b06 =>
      'Beløbet skal være mellem 0.01 og 9999999.99';

  @override
  String get legacyUib34440b2cd => 'Beløb override';

  @override
  String get legacyUib757c50159 => 'Støtter op til 2 decimaler';

  @override
  String get legacyUic8c3ba95bb =>
      'Analyse vil blive vist, når betalinger er tilgængelige.';

  @override
  String get legacyUif6c665f4fe =>
      'Analytics vil blive vist, når transaktioner er tilgængelige.';

  @override
  String get legacyUi6b2a78a8f7 => 'Anvend filtre';

  @override
  String get legacyUi2444928438 => 'Tildeler';

  @override
  String get legacyUi561f6317fe => 'tildel chauffør';

  @override
  String get legacyUi3d2183f9ae => 'Udvalgt tildeling';

  @override
  String get legacyUi5e97289597 => 'Tildeler bruger';

  @override
  String get legacyUib8db201262 => 'tildel køretøj';

  @override
  String get legacyUi20b5675c39 => 'Uddelegér køretøjer';

  @override
  String get legacyUic403a13c66 =>
      'Tildel en eller flere køretøjer til denne underbruger.';

  @override
  String get legacyUie12261bf18 => 'Tildel brugere til denne driver.';

  @override
  String get legacyUi41c90cdeef => 'Tildel brugere til dette køretøj.';

  @override
  String get legacyUi32265d6dad =>
      'Tildel køretøjer til at konfigurere grundlæggende meddelelser.';

  @override
  String get legacyUi117326ffd2 =>
      'Tildel køretøjer til at konfigurere varighed meddelelser.';

  @override
  String get legacyUi74dfd6593f =>
      'Tildel køretøjer til at konfigurere geofence-meddelelser.';

  @override
  String get legacyUi8c6586176a =>
      'Tildel køretøjer til at konfigurere overhastighedsmeddelelser.';

  @override
  String get legacyUi086854873d =>
      'Tildel køretøjer til at konfigurere ruteanmeldelser.';

  @override
  String get legacyUie24e824b68 => 'Tildelt';

  @override
  String get legacyUie94ba984c3 => 'tildelt køretøjer';

  @override
  String get legacyUie55df441e8 => 'Tildelinger';

  @override
  String get legacyUi0c686b74d7 =>
      'Mindst 5 karakterer. Ændringerne bliver revideret.';

  @override
  String get legacyUi1afff0157c => 'Tilføj';

  @override
  String get legacyUi0c431f4969 => 'Tilføj filen';

  @override
  String get legacyUi137135dbf6 => 'Vedhæft filer';

  @override
  String get legacyUi2286866966 => 'URL er ikke tilgængelig.';

  @override
  String get legacyUib6b6277691 => 'Vedhæftningsvej er ikke tilgængelig.';

  @override
  String get legacyUi1b30607d41 => 'Atributnøgler skal være unikke.';

  @override
  String get legacyUia6652617f2 => 'Attributter';

  @override
  String get legacyUi7c62a14244 => 'Tilgængelig';

  @override
  String get legacyUicdc93143c6 => 'afg';

  @override
  String get legacyUib1ff8731de => 'Avg Hastighed';

  @override
  String get legacyUi3e6e9b59e4 => 'Baggrundsbetjening Tokens';

  @override
  String get legacyUib15950ccc9 => 'Baggrundsbetjening tokens';

  @override
  String get legacyUief5c48114b => 'Backend verificeret';

  @override
  String get legacyUidd96994d01 => 'Backup af';

  @override
  String get legacyUi775fe0e609 => 'Backup / Dataopbevaring';

  @override
  String get legacyUi17ef50d8f8 => 'Bankoverførsel';

  @override
  String get legacyUi1007a1a728 => 'Bank ref / UTR / transaktions-id';

  @override
  String get legacyUi5be1ae92e8 =>
      'Bankoverførselsnotat / UTR / transaktionsreference';

  @override
  String get legacyUi6b57349e97 => 'URL Sætninger';

  @override
  String get legacyUiaa2c96dacf => 'Basis';

  @override
  String get legacyUic73c27be48 =>
      'Grundlæggende kontooplysninger for driver login.';

  @override
  String get legacyUi904d23cb6a =>
      'Grundlæggende identifikationsoplysninger for det nye køretøj.';

  @override
  String get legacyUi99613c74ce => 'Blokeret';

  @override
  String get legacyUi584522b903 => 'Brand og kontaktoplysninger';

  @override
  String get legacyUibfc8921ede => 'Brand farve';

  @override
  String get legacyUi54a2cf5e63 => 'Browser af';

  @override
  String get legacyUi73e0b16797 =>
      'Browser Tab ikon. ICO, PNG eller SVG. Max 2 MB.';

  @override
  String get legacyUicfadbd7a57 => 'af';

  @override
  String get legacyUi42878ce3fa => 'CPU brug';

  @override
  String get legacyUi37efa8a990 => 'Kaffe';

  @override
  String get legacyUi26b937c51d => 'Annullering af fornyelsesanmodning?';

  @override
  String get legacyUi84837a2168 => 'Annullering af anmodning';

  @override
  String get legacyUi2738a0a1db =>
      'Kan ikke indlæse kommandoer uden køretøjsoplysninger.';

  @override
  String get legacyUi4d4ce73b15 => 'Kort';

  @override
  String get legacyUi758ec54e43 => 'Kontant';

  @override
  String get legacyUi6ccb60071b => 'Kategorierne';

  @override
  String get legacyUi49289db43e => 'Ændre adgangskode';

  @override
  String get legacyUi6fc0529f2d => 'Ændre status';

  @override
  String get legacyUica5df1dad1 => 'Vælg en tidsbegrænsning';

  @override
  String get legacyUid2174d8075 => 'Vælg Replay Range';

  @override
  String get legacyUi66542fe55c =>
      'Vælg en plan, registreringsdato og årsag på 5-500 tegn.';

  @override
  String get legacyUi7db804aa37 =>
      'Vælg køretøjer, udløb og delingsmuligheder.';

  @override
  String get legacyUi037c5eba86 => 'by (valgfrit)';

  @override
  String get legacyUief153831d1 => 'By er påkrævet';

  @override
  String get legacyUi8da6bb0466 => 'Rengøring afsluttet';

  @override
  String get legacyUi381c4bf1d4 => 'Klare filtre';

  @override
  String get legacyUicdb64ef80e => 'Klart datastykke';

  @override
  String get legacyUid3c69afc35 => 'Tydelige datoer';

  @override
  String get legacyUi1bf7452cd6 => 'Klar udløb';

  @override
  String get legacyUi40b66a41b8 => 'Klar udløbsdato';

  @override
  String get legacyUi92e60a4db3 => 'Ryd afspilning';

  @override
  String get legacyUi53dde4f2c0 =>
      'Kundernes indtægter vil blive vist, når betalingerne er registreret.';

  @override
  String get legacyUide4e7f6fad => 'Tæt på låge';

  @override
  String get legacyUi3dc631324c => 'Nærmeste kort';

  @override
  String get legacyUid75dc68bbd => 'Kluster';

  @override
  String get legacyUiadac69379a => 'Kode';

  @override
  String get legacyUiea6ac41a6a => 'Kode er påkrævet.';

  @override
  String get legacyUi5b0f7590d0 => 'Indsamlet';

  @override
  String get legacyUi8901895fb1 => 'kommando';

  @override
  String get legacyUif7e08456d0 => 'Kommandoplysninger';

  @override
  String get legacyUi6c4cb3de03 => 'Kommando tekst';

  @override
  String get legacyUibfed234d46 => 'Kommandotilgængelig';

  @override
  String get legacyUi45e5f3f72e => 'Kommandoer';

  @override
  String get legacyUi7a1994999d => 'Firma';

  @override
  String get legacyUi8599f5cc48 => 'Firmanavn';

  @override
  String get legacyUi1e5f7dc45c => 'Firmanavn';

  @override
  String get legacyUib55887f633 => 'Firma opdateret.';

  @override
  String get legacyUi657063c67c => 'Firma opdateret.';

  @override
  String get legacyUif1ab0a6f4e => 'Fuldstændig manuelt';

  @override
  String get legacyUif14ebb39ce => 'Konfiguration af version';

  @override
  String get legacyUi755bea99c0 => 'Konfiguration opdateret på.';

  @override
  String get legacyUic69463a5a9 => 'Konfigurer udgående mail levering.';

  @override
  String get legacyUic2d404cb7b => 'Bekræft adgangskode';

  @override
  String get legacyUiea3723a45c => 'Bekræft øget adgang';

  @override
  String get legacyUi4a7c565d4c => 'Bekræft adgangskode';

  @override
  String get legacyUi5febc18b54 => 'Bekræft betaling';

  @override
  String get legacyUi05a7fffae1 => 'Bekræft modtaget betaling';

  @override
  String get legacyUi90d96c7cec => 'Bekræftelsesfraser';

  @override
  String get legacyUic2f9b7b489 => 'Forbundet';

  @override
  String get legacyUib37456c453 => 'Kontakt';

  @override
  String get legacyUicc11b3a28f => 'Kontekst';

  @override
  String get legacyUi3cf29aa7f5 => 'Den fortsatte idle';

  @override
  String get legacyUic352b92e1f => 'Kontinuerlig løb';

  @override
  String get legacyUi347d3dbf17 => 'Kontinuerlig stop';

  @override
  String get legacyUi49fdb038f4 => 'Kontroller, hvad seerne kan se.';

  @override
  String get legacyUi02c6c04dec => 'Kopi KML';

  @override
  String get legacyUi44fe06869f => 'Kopi af header';

  @override
  String get legacyUi3a9d77c901 => 'Kan ikke åbne URL';

  @override
  String get legacyUi0c09a7eccc => 'Kan ikke åbne vedhæftede filer.';

  @override
  String get legacyUif2344997aa => 'Kan ikke åbne dokumentet.';

  @override
  String get legacyUi2209ab63ce => 'Kan ikke åbne filen.';

  @override
  String get legacyUi5905ce4109 => 'Kan ikke åbne filen. Link til kopiering.';

  @override
  String get legacyUi9b09f53bdd => 'Kan ikke åbne link.';

  @override
  String get legacyUi72be0e8616 => 'Kan ikke hente filer';

  @override
  String get legacyUi76e835f8c3 => 'Kan ikke hente filer.';

  @override
  String get legacyUiaef46d6729 => 'Kan ikke læse den valgte fil';

  @override
  String get legacyUi280c98ccef => 'Land filter';

  @override
  String get legacyUi1c9a9315c9 => 'Land er påkrævet';

  @override
  String get legacyUid82b56cad9 => 'Kurs';

  @override
  String get legacyUi6e157c5da4 => 'Opret';

  @override
  String get legacyUi318d1da4e0 => 'Skab Admin';

  @override
  String get legacyUi0a62dd4d37 => 'Opret Chauffør';

  @override
  String get legacyUie3429ab78d => 'Skab Geofence';

  @override
  String get legacyUidb7c457634 => 'Skab POI';

  @override
  String get legacyUicdd060d443 => 'Opret en prisplan';

  @override
  String get legacyUi5d16c5ffd7 => 'Opret Sub bruger';

  @override
  String get legacyUiafe9a7ae15 => 'Opret henvendelse';

  @override
  String get legacyUib25c91fe61 => 'Opret Bruger';

  @override
  String get legacyUi705b0946b2 => 'Skab et køretøj';

  @override
  String get legacyUi22a6b9d964 =>
      'Opret et dashboard fra webapplikationen for at se det her.';

  @override
  String get legacyUi769479a4d5 =>
      'Opret et offentligt sporlink til at dele live køretøjssporing.';

  @override
  String get legacyUi50aab1f7b5 => 'Skab en sensor til dette køretøj.';

  @override
  String get legacyUi0d2cd08b59 => 'Opret administrator';

  @override
  String get legacyUi6f876ff9c0 =>
      'Opret mindst et element, før du eksporterer.';

  @override
  String get legacyUic42adee4d7 => 'Opret enhed uden at forlade denne formular';

  @override
  String get legacyUiaba922c9b5 => 'Opret Chauffør';

  @override
  String get legacyUi6efd8652f4 =>
      'Opret chauffører, administrer tildelte køretøjer, dokumenter og driveraktivitet.';

  @override
  String get legacyUiba98384ac3 =>
      'Opret geofencing til at konfigurere geofencing-meddelelser.';

  @override
  String get legacyUif7b868f7d4 =>
      'Opret interessepunkter med kategori, ikon, farve og tolerance radius.';

  @override
  String get legacyUie42ed33e33 =>
      'Opret en prisplan uden at forlade denne formular';

  @override
  String get legacyUie40f966076 =>
      'Opret ruter manuelt eller fra kilde og destination, hvor det understøttes.';

  @override
  String get legacyUi567e040ce2 =>
      'Opret ruter til at konfigurere meddelelser om vejafvigelse.';

  @override
  String get legacyUica09bbf34d =>
      'Opret underbrugere og styr hvilke køretøjer, de kan få adgang til.';

  @override
  String get legacyUi3afcbed7e6 => 'Opret henvendelse';

  @override
  String get legacyUibdbcfa0af0 => 'Opret Bruger';

  @override
  String get legacyUie7358de58e =>
      'Opret en bruger uden at forlade denne formular';

  @override
  String get legacyUi505a950fbb => 'Skab et køretøj';

  @override
  String get legacyUi1ef0c932b3 =>
      'Opret din første driver til at starte opgaver.';

  @override
  String get legacyUi7d3ca14313 =>
      'Opret din første geofence til at definere operationelle grænser.';

  @override
  String get legacyUi60a39e1fde =>
      'Opret din første placering for at spore operationelle punkter.';

  @override
  String get legacyUi4fbf4f09cd =>
      'Opret din første underbruger til at dele den valgte adgang.';

  @override
  String get legacyUiaccf40c89b => 'Oprettet';

  @override
  String get legacyUia5682ef199 => 'Oprettet ';

  @override
  String get legacyUi5db1542e68 => 'Oprettet den';

  @override
  String get legacyUif1c69716be => 'Oprettet den';

  @override
  String get legacyUidd097a2297 => 'Legitimationsoplysninger';

  @override
  String get legacyUi9f58b9e39b =>
      'Det er den type, som administratoren bruger til at logge ind på OpenVTS.';

  @override
  String get legacyUiec535bab6f =>
      'Brugeren vil bruge de legitimationsoplysninger, der skal bruges til at logge ind OpenVTS.';

  @override
  String get legacyUi8a45d339a6 => 'Kredit til';

  @override
  String get legacyUic3dc6e3ef9 =>
      'Kredit, betaling eller fakturering opdateringer vil blive vist her.';

  @override
  String get legacyUibfac50d642 => 'Kreditter';

  @override
  String get legacyUie070de2244 => 'Valuta';

  @override
  String get legacyUiea4b114ac6 => 'Nuværende stat';

  @override
  String get legacyUieeed986410 => 'Nuværende kreditter';

  @override
  String get legacyUibe1ac4e322 => 'Nuværende trin';

  @override
  String get legacyUi9c378938cd => 'Custom kommando';

  @override
  String get legacyUi28be3fd018 => 'Custom domæne';

  @override
  String get legacyUif130609dfc => 'Custom rækkevidde';

  @override
  String get legacyUia9d9e61bf2 => 'Personlig kategori (f. eks. ”sælger”)';

  @override
  String get legacyUi0354c8896b => 'Custom domæne';

  @override
  String get legacyUi3a55eba66f => 'Custom domain og brand farve.';

  @override
  String get legacyUi9f1d0368da => 'Kundens udløb';

  @override
  String get legacyUi1588fe44aa => 'Kundens udløbsdato';

  @override
  String get legacyUib13a49701d => 'Kundens fornyelsesanmodning';

  @override
  String get legacyUi0c919bd08d => 'Kundeservice udløber';

  @override
  String get legacyUidce04fd315 => 'Tilpasset…';

  @override
  String get legacyUi118de3988f => 'Cutoff';

  @override
  String get legacyUi5c487cb2d8 =>
      'Daglige indtægtspunkter er ikke tilgængelige for dette område.';

  @override
  String get legacyUi99c0019cc6 => 'Mørk logo';

  @override
  String get legacyUia167278399 => 'Dark Logo opdateret';

  @override
  String get legacyUi2b197ef6be =>
      'Database og live telemetri logs vil blive vist her.';

  @override
  String get legacyUi6bb4b674b3 => 'datointerval';

  @override
  String get legacyUie3d06ca6a1 => 'Tid Range';

  @override
  String get legacyUic65ea4ae01 => 'Datointerval';

  @override
  String get legacyUi853aab7f56 => 'Dato / Tid';

  @override
  String get legacyUi842b7b5d71 => 'datoer';

  @override
  String get legacyUi987b9ced08 => 'Dag af';

  @override
  String get legacyUi82c29dd5fa => 'Dag / nat sammenligning';

  @override
  String get legacyUibfb1ba6e3e => 'Dag / nat rækkevidde';

  @override
  String get legacyUicf558941e0 => 'Gæld';

  @override
  String get legacyUibb3cec5175 => 'Deduce kreditter';

  @override
  String get legacyUi6bccca646f => 'Deduceret';

  @override
  String get legacyUi1dcab135ef => 'Dæmpede';

  @override
  String get legacyUi15462a4954 => 'Dobbeltduplikation af begivenheder';

  @override
  String get legacyUi6184deb041 => 'Default planlægning';

  @override
  String get legacyUiee1b9a9f23 => 'Slet Konto';

  @override
  String get legacyUie81c14c990 => 'Slet Chauffør';

  @override
  String get legacyUi749f8e14e3 => 'Slet Sub bruger';

  @override
  String get legacyUi0a0a90f6c5 => 'Slet Bruger?';

  @override
  String get legacyUi4bcd1233a1 => 'Slet admin';

  @override
  String get legacyUi6fd38c1fb9 => 'Slet administrationschef';

  @override
  String get legacyUie8df0b7902 => 'Slet Dokument?';

  @override
  String get legacyUi4ecae3e148 => 'Slet Dokument?';

  @override
  String get legacyUid1571af327 => 'Slet chaufførkonto';

  @override
  String get legacyUia34ada32da => 'Sænk sensoren';

  @override
  String get legacyUi1ce5593800 => 'Fjernet af dette dokument?';

  @override
  String get legacyUi6a58093cab => 'Slet track link';

  @override
  String get legacyUi9afe6c7b95 => 'Slet Bruger?';

  @override
  String get legacyUif7ff7065a9 => 'Slet Køretøj';

  @override
  String get legacyUi441bda6cd8 => 'Udslettet';

  @override
  String get legacyUif7c094a571 => 'Rødslåede ruter';

  @override
  String get legacyUic6bdaac949 => 'Delhi af';

  @override
  String get legacyUibc4f986ecb => 'Leveringerne';

  @override
  String get legacyUi921a6f6b55 => 'Levering af logs';

  @override
  String get legacyUib2c4e6cb46 => 'Demo af login';

  @override
  String get legacyUi4675a25777 => 'Demo af login';

  @override
  String get legacyUi59013d16af => 'Beskriv anmodningen eller problemet';

  @override
  String get legacyUi55f8ebc805 => 'Beskrivelse';

  @override
  String get legacyUi388de6fa3a => 'beskrivelse (valgfrit)';

  @override
  String get legacyUi763630a9ce => 'Beskrivelse er påkrævet.';

  @override
  String get legacyUi8a96cce5e5 =>
      'Beskrivelse skal indeholde mindst én bogstav eller et tal.';

  @override
  String get legacyUidc3decbb93 => 'Detaljer';

  @override
  String get legacyUia5a74a6df0 => 'Enhed';

  @override
  String get legacyUid69ba8a9eb => 'Skærm + SIM';

  @override
  String get legacyUic587837fda => 'Udstyr IMEI';

  @override
  String get legacyUif59a7a21bb => 'Enheder installerer';

  @override
  String get legacyUi219288726d => 'Kun på denne enhed';

  @override
  String get legacyUi554dd558bd => 'Device Samlet';

  @override
  String get legacyUi20d5df8b4a => 'Enhedstype';

  @override
  String get legacyUi30de920ef1 => 'Enheden er skabt og valgt';

  @override
  String get legacyUi3c47b57c83 => 'Device svar';

  @override
  String get legacyUi6d2870160a => 'Enhedstid';

  @override
  String get legacyUi21fe5a18d0 => 'Enhed opdateret.';

  @override
  String get legacyUidf485c8713 => 'Enheder';

  @override
  String get legacyUibb73469225 => 'Deaktiver uden at slette linket.';

  @override
  String get legacyUid3e4b30e10 => 'Udskiftning & Refresh';

  @override
  String get legacyUi427dc4f0cd => 'Udskydelse af ny bestyrelsesmedlem?';

  @override
  String get legacyUid1b8679c63 => 'Udskydelse af nye brugere?';

  @override
  String get legacyUi6012a2d760 => 'Udskydning af nyt køretøj?';

  @override
  String get legacyUifb0a3e6787 => 'Disk brug';

  @override
  String get legacyUi70afe9eff3 => 'Afskedigelse';

  @override
  String get legacyUi515aa7ad86 => 'Visning af tildelt geofence kontekst.';

  @override
  String get legacyUi37bbdde1a6 => 'Vis geofence grænser på kortet';

  @override
  String get legacyUi2eebf5225a => 'Vis gemte ruter på kortet';

  @override
  String get legacyUifb71a3779e => 'Multiplikator af afstand';

  @override
  String get legacyUib3262ecb53 => 'Afstandsvariation';

  @override
  String get legacyUiac3f0eb0ea => 'Afstand / timer';

  @override
  String get legacyUi2c21f68832 => 'Dokumenttype';

  @override
  String get legacyUi7615530d7a => 'URL er ikke tilgængelig.';

  @override
  String get legacyUi6dad05c10e => 'Dokumenter til handling';

  @override
  String get legacyUibd9a0f027e => 'Dokument slettet.';

  @override
  String get legacyUi3859bdaa8c => 'Dokumentets titel';

  @override
  String get legacyUi300b6ef0cd => 'Dokumenttype';

  @override
  String get legacyUi9b10914d8b => 'Domæne';

  @override
  String get legacyUifb349182fc => 'Domæne & Farve';

  @override
  String get legacyUi8b58eea04e => 'Domæne og brandfarve gemt';

  @override
  String get legacyUi0ec2ae5cda => 'Domæne, logoer, favicon og brandfarve.';

  @override
  String get legacyUibfa50c7a38 => 'Træk';

  @override
  String get legacyUi2e617aeb36 =>
      'Tegne cirkler, polygoner, rektangler og linje grænser på kortet.';

  @override
  String get legacyUid952b9d3da =>
      'Draw din første rute korridor for at begynde sporing.';

  @override
  String get legacyUi0ecf1d5bc0 => 'Drives af';

  @override
  String get legacyUi845a6bd3ab => 'Kørers profil';

  @override
  String get legacyUi450d68e4fe => 'Driverens handlinger';

  @override
  String get legacyUid1ba6aea38 => 'Chauffør er udpeget.';

  @override
  String get legacyUifbaa386fbc =>
      'Driveropgave og profilaktivitet vil blive vist her.';

  @override
  String get legacyUi017bb97653 => 'Driveren er skabt.';

  @override
  String get legacyUif8acdd5348 =>
      'Driveroprettelse eller driveropdateringer vil blive vist her.';

  @override
  String get legacyUib057fefdc2 => 'Chauffør slettet.';

  @override
  String get legacyUi63a7342acd => 'chauffør navn';

  @override
  String get legacyUi8d30cc59a1 => 'Bilist uden tildeling.';

  @override
  String get legacyUia010b0a25f => 'Chauffør opdateret';

  @override
  String get legacyUifdd68e9960 => 'Arbejdsplads for chauffør';

  @override
  String get legacyUi3d14659ca9 => 'Tør-løber';

  @override
  String get legacyUi87bd16c150 => 'Dry-run færdig';

  @override
  String get legacyUi91310be76f => 'Dubai er';

  @override
  String get legacyUi1370004da7 => 'Varighed';

  @override
  String get legacyUia051787af6 => 'Hver fil skal være 5 MB eller mindre.';

  @override
  String get legacyUi9bb58b2d1b => 'Østen';

  @override
  String get legacyUi7de491bedc => 'Rediger Firma';

  @override
  String get legacyUi5b7faa9d61 => 'Edit udstyr';

  @override
  String get legacyUicf5ddc10b3 => 'Rediger Chauffør';

  @override
  String get legacyUi13a7a7c3a7 => 'Edit Planlægning';

  @override
  String get legacyUicd280a41f7 => 'Rediger Profil';

  @override
  String get legacyUi19d57bd021 => 'Udgivelse SIM';

  @override
  String get legacyUi4a0fe224b9 => 'Edit Sensor';

  @override
  String get legacyUic8e262db5b => 'Rediger Sub bruger';

  @override
  String get legacyUi38a1cb0f89 => 'Edit Team Medlemmer';

  @override
  String get legacyUi0e457253ad => 'Rediger Bruger';

  @override
  String get legacyUib213eb6d7b => 'Edit køretøj';

  @override
  String get legacyUid03750ccbf => 'Rediger Firma';

  @override
  String get legacyUi15141eab3a => 'Rediger Profil';

  @override
  String get legacyUi84add5b295 => 'E-mail';

  @override
  String get legacyUi5c10b588a9 => 'e-mail (valgfrit)';

  @override
  String get legacyUi094f6a5934 => 'E-mail eller brugernavn';

  @override
  String get legacyUi79d1feaf62 => 'E-mail status';

  @override
  String get legacyUia674e88b73 => 'E-mail verifikation';

  @override
  String get legacyUic1feb155ec => 'Få demo login';

  @override
  String get legacyUi7cf7a0d02a => 'Gør det muligt at offentliggøre';

  @override
  String get legacyUif6321257f1 => 'Få adgang til dette offentlige link.';

  @override
  String get legacyUid093b28018 => 'Tilbage til / Refresh';

  @override
  String get legacyUi0af149c2ed => 'Kryptering af';

  @override
  String get legacyUic1f65ddb75 => 'motorer';

  @override
  String get legacyUi49dda3d71a => 'Motortimer';

  @override
  String get legacyUi4c9c7856d1 => 'Indtast 6-cifret kode';

  @override
  String get legacyUibc96ad8350 =>
      'Indtast et decimalbeløb med højst 2 decimaler';

  @override
  String get legacyUib0e59c93d7 => 'Indtast et gyldigt beløb.';

  @override
  String get legacyUi6d59e6aee7 => 'Indtast en override årsag på 5-500 tegn';

  @override
  String get legacyUi571c7347b7 => 'Indtast en override årsag på 5-500 tegn.';

  @override
  String get legacyUi18b809c9fb => 'Indtast kommandoen tekst';

  @override
  String get legacyUid5cd51c7b9 => 'Indtast kreditbeløb';

  @override
  String get legacyUibe7572b6c5 => 'Indtast land eller område';

  @override
  String get legacyUid148321ad7 => 'Indtast 6-cifret kode';

  @override
  String get legacyUi0d639c50f1 =>
      'Indtast den 6-cifrede kode, vi har sendt dig';

  @override
  String get legacyUi6d1e849865 => 'Skriv OTP til din registrerede kontakt.';

  @override
  String get legacyUied634c4edc =>
      'Indtast den e-mailadresse eller brugernavn, der blev brugt til at logge ind. Hvis kontoen eksisterer, sender vi et tidsbegrænset genoprettelseslink.';

  @override
  String get legacyUi1378167d52 => 'Indtast dit password';

  @override
  String get legacyUib6334ab817 => 'Indtast dit brugernavn eller e-mail';

  @override
  String get legacyUic7fb317725 => 'Entitet';

  @override
  String get legacyUi04d694e298 => 'Enhedens id';

  @override
  String get legacyUi948542c1d6 => 'Fejl / Kritisk';

  @override
  String get legacyUic250d77524 => 'hændelsedetaljer';

  @override
  String get legacyUi894b1c749d => 'Begivenhedens id';

  @override
  String get legacyUif8e451a5d0 => 'Begivenheder ikke tilgængelige';

  @override
  String get legacyUief09596668 => 'Udflugt Demo';

  @override
  String get legacyUia689a999a5 => 'Udløbet';

  @override
  String get legacyUib98d67213b => 'udløber';

  @override
  String get legacyUi57fe01159c => 'Udløbsdato (valgfrit)';

  @override
  String get legacyUi1275b51587 => 'Udløbsdato / Tid';

  @override
  String get legacyUi6b440cd506 => 'Udløbsdato';

  @override
  String get legacyUic9f6710324 => 'Udløbet skal være i fremtiden.';

  @override
  String get legacyUif3e4fadb9e => 'Eksportér';

  @override
  String get legacyUi416a52a386 => 'Eksportér KML';

  @override
  String get legacyUi09b28aeb8d => 'FCM Token';

  @override
  String get legacyUic2bf1a9df5 => 'FCM token sidste 10';

  @override
  String get legacyUi82da67b211 => 'Facebooks';

  @override
  String get legacyUi09fef5d8d9 => 'Mislykket';

  @override
  String get legacyUid68666787d => 'Fejlede bord';

  @override
  String get legacyUi706b9a59b6 => 'Faldt ikke i byerne';

  @override
  String get legacyUi6eb9516fdf => 'Undlader at indføre landesystem';

  @override
  String get legacyUi4bc4b2e555 => 'Fandt ikke detaljer';

  @override
  String get legacyUia7bc426a05 =>
      'Det lykkedes ikke at indlæse alle bilens detaljer.';

  @override
  String get legacyUia17267ffa7 => 'Undlader at indføre statskasser';

  @override
  String get legacyUi6bb1f1d9fb => 'Kunne ikke opdatere status';

  @override
  String get legacyUi1656649117 => 'Fejl';

  @override
  String get legacyUib7ef43c84d => 'Fejlkoder';

  @override
  String get legacyUi41510b1b21 => 'Mislykkede budskaber';

  @override
  String get legacyUi8db6a2f1d3 => 'Hurtig';

  @override
  String get legacyUiadc7ac2ae5 => 'Hurtigere';

  @override
  String get legacyUib0f47aaf77 => 'Favicon er';

  @override
  String get legacyUi7d9baea15f => 'Favicon opdateret';

  @override
  String get legacyUi2c3cafa4db => 'Fil';

  @override
  String get legacyUi55fee60744 => 'URL er ikke tilgængelig.';

  @override
  String get legacyUif76f22f075 => 'Filen overstiger 10 MB grænse.';

  @override
  String get legacyUi7e184124be => 'Filen er påkrævet.';

  @override
  String get legacyUi36f2202687 => 'Filen skal være 10 MB eller mindre.';

  @override
  String get legacyUi937fd74b36 => 'Filter SIM kort';

  @override
  String get legacyUi15db08d15e => 'Filteraktivitetslogs';

  @override
  String get legacyUi582198fab2 => 'Filteradministratorer';

  @override
  String get legacyUi9911a4c0ed => 'Filterudstyr';

  @override
  String get legacyUi6a7fe2dc2c => 'Filterbiler';

  @override
  String get legacyUi5439ccf95d => 'Filter til geofencing';

  @override
  String get legacyUif1fe9835a2 => 'Filterholdet';

  @override
  String get legacyUi8cfc14a859 => 'Filter brugere';

  @override
  String get legacyUia9d1432d0d => 'Filterbiler';

  @override
  String get legacyUiaa234fb61d => 'Brændstof';

  @override
  String get legacyUib15839eae8 => 'Firebase initialiseret';

  @override
  String get legacyUi916a78d701 => 'Først';

  @override
  String get legacyUic617ebad3b => 'Fjern valideringsproblemer før test';

  @override
  String get legacyUi4d4e9621c4 => 'Flåde status';

  @override
  String get legacyUi1cc8d18151 => 'Glemt adgangskode?';

  @override
  String get legacyUibaa0e2872d => 'Gratis signup kreditter';

  @override
  String get legacyUi236ddee138 => 'af admin';

  @override
  String get legacyUi19fe826cc8 => 'Fra e-mail';

  @override
  String get legacyUi64346b483c => 'Fulde navn';

  @override
  String get legacyUi9f8ce19bf4 => 'Fuld adresse';

  @override
  String get legacyUieeb692087d => 'Fulde navn';

  @override
  String get legacyUifcee5b52cc => 'GMT-forskydning';

  @override
  String get legacyUi590df4df1f => 'GMT offset skal bruge +05:30 format.';

  @override
  String get legacyUi0933ed5657 => 'GPS Modeller';

  @override
  String get legacyUicbb0014411 => 'Gasstationerne';

  @override
  String get legacyUifc45f9b7a9 => 'Generere';

  @override
  String get legacyUi549f31c53e => 'Genererer rute';

  @override
  String get legacyUidfde035f40 => 'Geokodning';

  @override
  String get legacyUi5cdf1dbd7e => 'Geofællesskaberne';

  @override
  String get legacyUic09b487feb => 'Få genoptaget';

  @override
  String get legacyUi5442e2b64f => 'GitHub';

  @override
  String get legacyUi1efbf15894 =>
      'Gruppere nærliggende køretøjer i kluster ved lavere zoom';

  @override
  String get legacyUiac69db7d02 => 'Vækstkarakter';

  @override
  String get legacyUibc4359231d => 'Gymnastiksæt';

  @override
  String get legacyUifa8a6b01e3 => 'Header kopieret';

  @override
  String get legacyUi071c1366b0 => 'Højere præcision bruger flere lookups.';

  @override
  String get legacyUi90ccd64974 => 'Historik';

  @override
  String get legacyUic3669ffe53 =>
      'Historien har brug for et køretøj med en IMEI fra live telemetri.';

  @override
  String get legacyUi8d4a22ea2b => 'Historiske værdier er ikke talrige.';

  @override
  String get legacyUidbb927867e => 'Sygehus';

  @override
  String get legacyUi3960ec4ca5 => 'Vært';

  @override
  String get legacyUiadd03be31a => 'Host, port og kryptering.';

  @override
  String get legacyUi9c4ba7d047 => 'Hotelværelse';

  @override
  String get legacyUi1e3beed01c =>
      'Hvor længe historiske data opbevares før rengøring.';

  @override
  String get legacyUi2635a51635 =>
      'Hvordan administratoren vil blive identificeret på platformen.';

  @override
  String get legacyUi0f053057ee =>
      'Hvordan brugeren vil blive identificeret på platformen.';

  @override
  String get legacyUi077f5f9dad => 'Jeg har allerede et reset link';

  @override
  String get legacyUibff7cfa991 => 'ICCID (valgfrit)';

  @override
  String get legacyUidc7458a51a =>
      'IMEI er påkrævet for at indlæse telemetri logs.';

  @override
  String get legacyUif4c88fb92e =>
      'IMEI er påkrævet for at indlæse køretøjsbegivenheder.';

  @override
  String get legacyUi7e77081c51 => 'IMEI skal sendes til at sende kommandoer.';

  @override
  String get legacyUif44426c787 =>
      'IMEI er ikke tilgængelig for denne bil. Viser kun live kortoversigten.';

  @override
  String get legacyUi8a4b9cf4a9 => 'IMEI forsvundne';

  @override
  String get legacyUi11da2cb7f0 => 'IMSI (valgfrit)';

  @override
  String get legacyUi716f63b96e => 'Ikon';

  @override
  String get legacyUi7e5a975b6a => 'Identitet';

  @override
  String get legacyUi2d40c36445 => 'Tænding';

  @override
  String get legacyUif2d738d99c => 'Tænding kilde';

  @override
  String get legacyUi4157fc56ab => 'Billedet er for stort. Max 2 MB.';

  @override
  String get legacyUifcf7141427 => 'Billedet er for stort. Max 5 MB.';

  @override
  String get legacyUieeec98db23 => 'Import CSV';

  @override
  String get legacyUieebd26ef51 => 'Inaktiv - 48 timer';

  @override
  String get legacyUi4b631f6984 => 'Info af';

  @override
  String get legacyUi29981bf033 =>
      'Den oprindelige kreditbalance, der er tildelt denne administratorkonto.';

  @override
  String get legacyUi58984ab1ac => 'De oprindelige kreditter';

  @override
  String get legacyUi5721bbef40 => 'Instagram er';

  @override
  String get legacyUi9b5ca633e8 => 'Utilstrækkelig kredit på kontoen';

  @override
  String get legacyUi2ab95a4afe => 'Ugyldigt administrator-id.';

  @override
  String get legacyUicfa3e9c7e1 => 'Opbygget inventory element.';

  @override
  String get legacyUi32091e3797 => 'Inventariseringsstatus';

  @override
  String get legacyUia430dcf58c => 'af Jane Smith';

  @override
  String get legacyUi049874e4f7 => 'KML kopieret til Clipboard';

  @override
  String get legacyUi62fc561458 => 'Hold anmodningen';

  @override
  String get legacyUic67dd20ee8 => 'nøgle';

  @override
  String get legacyUi52c4afe84f => 'Landmark Studios værker';

  @override
  String get legacyUid1c69a859a => 'Sidste';

  @override
  String get legacyUi43df3046ba => 'Sidste ændring';

  @override
  String get legacyUi7a78ad49d8 => 'Sidste måned indtægter';

  @override
  String get legacyUicec3d948d9 => 'Sidste betaling';

  @override
  String get legacyUiada1b72559 => 'Sidste tjek';

  @override
  String get legacyUi43dab84ff6 => 'Sidste login';

  @override
  String get legacyUib916a123cc => 'Sidste måned indtægter';

  @override
  String get legacyUi76c1ed9309 => 'Forrige uge';

  @override
  String get legacyUieb3a622ae8 => 'Længe / Lang';

  @override
  String get legacyUi1e5421b5bc => 'Læse / Lng';

  @override
  String get legacyUidecd7ca800 => 'Sidste';

  @override
  String get legacyUiefaed3a1b0 =>
      'Lad blank for at beholde det aktuelle password';

  @override
  String get legacyUib8100f5ba8 => 'Biblioteket';

  @override
  String get legacyUi3229609e15 => 'Licens til';

  @override
  String get legacyUi99929a05d8 => 'Tilladelse blokeret';

  @override
  String get legacyUi7452738cf9 => 'Licens udstedt';

  @override
  String get legacyUibbe96bcfaa => 'Licens brugt';

  @override
  String get legacyUib957e7bd7b => 'Tilladelse blokeret';

  @override
  String get legacyUiee92c8a4b6 => 'Licenser';

  @override
  String get legacyUi6731d7cd1a => 'Lys Logo';

  @override
  String get legacyUi6a1c6c8807 => 'Light logo opdateret';

  @override
  String get legacyUi24d948e4bd => 'Grænseværdi';

  @override
  String get legacyUied1ed2b68d => 'Link til kopiering.';

  @override
  String get legacyUi36d1b59b88 =>
      'Forbind køretøjet til en primær bruger, GPS enhed og prisplan.';

  @override
  String get legacyUi6b6390a441 => 'Linkedin er';

  @override
  String get legacyUi4ac08d16b8 => 'Lade tidligere beskeder';

  @override
  String get legacyUidfe60ca92e => 'Indlæs mere';

  @override
  String get legacyUifc53db81a0 => 'Lade mere fra serveren';

  @override
  String get legacyUi949d7ee41c => 'Lade ældre';

  @override
  String get legacyUi6db90a0ab6 => 'Ladepladser';

  @override
  String get legacyUi326ad2f9f8 => 'Lastning af tildelte køretøjer';

  @override
  String get legacyUi8936529136 => 'Tilgængelige køretøjer til rådighed';

  @override
  String get legacyUi9f1e0ce448 => 'Lade dokumenter';

  @override
  String get legacyUide261e9b89 => 'Indlæser logfiler';

  @override
  String get legacyUi324989adf0 => 'Indlæser Sensorer';

  @override
  String get legacyUid219c68101 => 'Lokalisering';

  @override
  String get legacyUi2350df02c2 => 'logdetaljer';

  @override
  String get legacyUiaacbd6aa68 => 'Log ID';

  @override
  String get legacyUia3d749050e => 'Login som bruger';

  @override
  String get legacyUi31a519ee99 =>
      'Logon, adgangskode eller konto status ændringer vil blive vist her.';

  @override
  String get legacyUi16b583cf21 => 'Logs ikke tilgængelige';

  @override
  String get legacyUi4c57f0c88d => 'London er';

  @override
  String get legacyUi3bf98fa618 => 'Mark læser';

  @override
  String get legacyUia95e85aed5 => 'Max af';

  @override
  String get legacyUi35f72dc38d => 'Max Hastighed';

  @override
  String get legacyUi03a68b7d8b => 'hukommelsesbrug';

  @override
  String get legacyUi68f4145fee => 'Besked';

  @override
  String get legacyUi54a144c1dd => 'Besked afsender';

  @override
  String get legacyUi23b9e4546e => 'Send besked til din flådechef her.';

  @override
  String get legacyUi8d546a6dea => 'Målsætningen';

  @override
  String get legacyUi251edc0eb5 => 'Metadata er';

  @override
  String get legacyUic0b8960edf => 'Metadata kopieret';

  @override
  String get legacyUi7eb0cee888 => 'Min af';

  @override
  String get legacyUib6bcd4535a => 'Mindst 3 tegn…';

  @override
  String get legacyUi925c181c00 => 'Minimum 6 tegn';

  @override
  String get legacyUi092f99ea11 => 'Minutter';

  @override
  String get legacyUib1d7024593 => 'Mobil';

  @override
  String get legacyUia0d9c28a1e => 'Mobil (til valg)';

  @override
  String get legacyUi5968acfb01 => 'Mobilnummer';

  @override
  String get legacyUic242b24d94 => 'Mobil præfix';

  @override
  String get legacyUi802cdad736 => 'Mobilt push';

  @override
  String get legacyUi00618b3856 => 'Mobil og e-mail bruges til kommunikation.';

  @override
  String get legacyUi5d96299833 => 'Mobilnummer (valgfrit)';

  @override
  String get legacyUi2ab961738f => 'Mobil præfix';

  @override
  String get legacyUi90ee975346 => 'Mobil præfix (valgfrit)';

  @override
  String get legacyUiaa6630b79b =>
      'Mobil push registrering er blevet tilbagekaldt.';

  @override
  String get legacyUia1e34f9157 => 'Flere aktioner';

  @override
  String get legacyUi86c0a35ec8 => 'Flere muligheder';

  @override
  String get legacyUi69d9f3e5ae => 'Museet';

  @override
  String get legacyUi4ff2aa7688 => 'Mine henvendelser';

  @override
  String get legacyUi2e65b706ae => 'Navn og kode kræves.';

  @override
  String get legacyUi1eee3afea2 => 'Naviger';

  @override
  String get legacyUiccfb5f0286 => 'Ny POI';

  @override
  String get legacyUi4894cb39ee => 'Ny adgangskode';

  @override
  String get legacyUidcaa5db473 => 'Ny henvendelse';

  @override
  String get legacyUib85e445f60 => 'Ny bruger';

  @override
  String get legacyUia273c96341 => 'Ny køretøj';

  @override
  String get legacyUie0725b6664 => 'Ny geofence';

  @override
  String get legacyUif39fa269a9 => 'Ny Rute';

  @override
  String get legacyUi395e182389 => 'Nye brugere vil dukke op her.';

  @override
  String get legacyUi2213317245 => 'Nye biler vil dukke op her.';

  @override
  String get legacyUi4bfc194b68 => 'Næste side';

  @override
  String get legacyUi1097b553dc => 'Natten';

  @override
  String get legacyUi4276e6ab2a => 'Ingen data';

  @override
  String get legacyUi3de93f521b => 'Ingen Enhed';

  @override
  String get legacyUi79858167e6 => 'Ikke endnu et øjeblik';

  @override
  String get legacyUia434e9985c => 'Ingen udbyder';

  @override
  String get legacyUi7094ba4f01 =>
      'Ingen aktiv tildeling. Nye rejser vises her, når dispatch tildeler dem.';

  @override
  String get legacyUia9206f399a => 'Ingen Aktivitetslogfiler';

  @override
  String get legacyUi8bd5b910e5 => 'Ingen Aktivitetslogfiler fundet';

  @override
  String get legacyUic38a37a193 => 'Ingen aktivitet matcher dine filtre.';

  @override
  String get legacyUibff9905096 => 'Ingen aktivitet registreret endnu.';

  @override
  String get legacyUi0f5cca70f8 => 'Ingen administratorer fundet';

  @override
  String get legacyUi31d3df94ab => 'Ingen administratorer fundet.';

  @override
  String get legacyUic0d322c2b0 => 'Ingen adoptionsdata';

  @override
  String get legacyUie5d64448e5 => 'Ingen advarsel';

  @override
  String get legacyUi501176c9f8 => 'Ingen analyse af data';

  @override
  String get legacyUi63f5349bb8 => 'Ingen tildelte brugere';

  @override
  String get legacyUi852751d61f => 'Ingen tildelte køretøjer';

  @override
  String get legacyUi7546829892 => 'Ingen billingaktivitet fundet.';

  @override
  String get legacyUi657275c0c1 => 'Ingen byer tilgængelige for denne stat';

  @override
  String get legacyUia130e0f01b => 'Ingen historiekommando';

  @override
  String get legacyUi92db635f14 => 'Ingen kommandoer yet.';

  @override
  String get legacyUi14a4bfc72c => 'Ingen færdige rejser i denne måned.';

  @override
  String get legacyUiee9c2e1df0 => 'Ikke konfig';

  @override
  String get legacyUic3017a3316 => 'Ikke samtale endnu';

  @override
  String get legacyUic140165b8f => 'Ingen kredit historie endnu.';

  @override
  String get legacyUic8114767e8 => 'Ingen dashboard konfigureret';

  @override
  String get legacyUi7be70212b0 =>
      'Der er ingen dag- eller natdata for dette område.';

  @override
  String get legacyUi2a4eb69350 => 'Ingen detaljer';

  @override
  String get legacyUi03ca0261ac => 'Ingen Enhed';

  @override
  String get legacyUi893d388d16 => 'Ingen enhed tildelt til dette køretøj.';

  @override
  String get legacyUi8386fe15ef => 'Ingen dokumenter';

  @override
  String get legacyUi017ce6604c => 'Ingen dokumenter opladet';

  @override
  String get legacyUiec7eb3c93e => 'Ingen dokumenter er endnu uploadet.';

  @override
  String get legacyUi54e1079e44 =>
      'Ingen dokumenter endnu. Upload dit første dokument ved hjælp af upload knappen.';

  @override
  String get legacyUia419748e62 => 'Ingen driveraktivitet fundet.';

  @override
  String get legacyUi98e6629503 =>
      'Der er ikke konfigureret nogen driverdokumenttyper. Bed din administrator om at tilføje en.';

  @override
  String get legacyUi36f5cbf894 => 'Ingen kørekort';

  @override
  String get legacyUic5dc9718a6 => 'Ingen Chauffører';

  @override
  String get legacyUi7a127d70b3 => 'Ingen chauffører tilgængelig';

  @override
  String get legacyUi9c8198d34d => 'Ingen bilister fundet';

  @override
  String get legacyUi208ffc64d1 => 'Ingen begivenhedsdetaljer fundet';

  @override
  String get legacyUiec11a02374 =>
      'Der findes ingen begivenheder for det valgte datoområde og filtre.';

  @override
  String get legacyUia48cbba615 => 'Ingen begivenheder fundet';

  @override
  String get legacyUi81ab95b9f0 => 'Ingen begivenheder endnu';

  @override
  String get legacyUi774a252215 => 'Ingen filer tilgængelige.';

  @override
  String get legacyUi35f65e1e57 => 'Ingen geofencing tilgængelige.';

  @override
  String get legacyUi019549899f => 'Ingen geofenser endnu';

  @override
  String get legacyUi5358cec56d => 'Ingen historiske punkter';

  @override
  String get legacyUia0ed9c8031 =>
      'Der er ingen historiske punkter for denne rækkevidde.';

  @override
  String get legacyUi8bf09d954a => 'Ingen tilknyttede køretøjer tilgængelige';

  @override
  String get legacyUif48787eb30 => 'Ingen logs fundet';

  @override
  String get legacyUi6b68d448a0 => 'Ingen logs fundet for dette køretøj';

  @override
  String get legacyUic7462a9dac => 'Ikke logget endnu';

  @override
  String get legacyUi1db215fbaa => 'Ingen match til din søgning.';

  @override
  String get legacyUia734fde29a => 'Ingen matchende pointer';

  @override
  String get legacyUi2d928306c1 => 'Ingen matchende chauffører';

  @override
  String get legacyUid6e8839481 => 'Ingen geofencing match';

  @override
  String get legacyUif6830db2e7 => 'Ingen matchende logs';

  @override
  String get legacyUi748bd377da => 'Ingen matchende rekorder';

  @override
  String get legacyUi6590e5eab8 => 'Ingen matchende ruter';

  @override
  String get legacyUid17e9558cf => 'Ingen matching af underbrugere';

  @override
  String get legacyUif1d8690cd7 =>
      'Ingen matchende biler fundet. Prøv en anden søgning eller filter.';

  @override
  String get legacyUic04921f8d9 => 'Ingen beskeder endnu';

  @override
  String get legacyUi2449a03436 => 'Ingen mode data';

  @override
  String get legacyUi50806db52e => 'Ingen meddelelsesindstillinger fundet';

  @override
  String get legacyUic1f531f996 => 'Ingen betalinger fundet';

  @override
  String get legacyUiaf4a7f06d0 => 'Ingen planer fundet';

  @override
  String get legacyUi4ae157aff3 => 'Ingen nylige advarsler.';

  @override
  String get legacyUi26776d0320 => 'Ingen nylige brugere';

  @override
  String get legacyUi42ec1ecf96 => 'Ingen nye køretøjer';

  @override
  String get legacyUi9833364a35 => 'Ingen ruter til rådighed.';

  @override
  String get legacyUid233dd5d9f => 'Ingen ruter endnu';

  @override
  String get legacyUic9bfb1492b => 'Ingen sikkerhedsaktivitet fundet.';

  @override
  String get legacyUid07b6b93d6 => 'Ingen udvalgt køretøj';

  @override
  String get legacyUi5653bf7251 =>
      'Der er ingen sensorpunkter for dette område.';

  @override
  String get legacyUi1ef59c9c2b => 'Ingen Sensorer';

  @override
  String get legacyUi3c30b80f16 =>
      'Der er ingen sensorer konfigureret til dette køretøj.';

  @override
  String get legacyUicbae766d34 => 'Ingen indstillinger aktivitet fundet.';

  @override
  String get legacyUicd0c79d188 => 'Del ikke links';

  @override
  String get legacyUi9eac2f6695 => 'Ingen lande tilgængelige for dette land';

  @override
  String get legacyUid05ab60501 => 'Ingen statusdata';

  @override
  String get legacyUi4b78e836ec => 'Ingen Sub-brugere';

  @override
  String get legacyUib30adf9758 => 'Ingen underbrugere tilgængelige';

  @override
  String get legacyUi3a1fa8f145 => 'Ingen holdmedlemmer fundet';

  @override
  String get legacyUi12c6f10a41 => 'Ingen telemetri detaljer fundet';

  @override
  String get legacyUi429d6e6ece => 'Ingen telemetri logs fundet';

  @override
  String get legacyUiea04e18b66 => 'Ingen top aktiver for denne række.';

  @override
  String get legacyUi48d2d8da35 => 'Ingen transaktioner';

  @override
  String get legacyUid60c045dd2 => 'Ingen transaktioner fundet';

  @override
  String get legacyUif794b6c6d1 => 'Ingen Transaktioner endnu';

  @override
  String get legacyUi8d92589518 => 'Ingen data om tendenser';

  @override
  String get legacyUi7d3e5f72b8 => 'Ingen træk i denne opfattelse.';

  @override
  String get legacyUib4c96ae04e => 'Ingen uafhængige brugere fundet.';

  @override
  String get legacyUi4b3155e704 =>
      'Ingen uafhængige brugere matcher din søgning.';

  @override
  String get legacyUid9c71203a5 => 'Ingen brugsdata for det valgte område.';

  @override
  String get legacyUic4b060bd59 => 'Ingen brugere';

  @override
  String get legacyUi5cc2b29f54 => 'Ingen brugere tildelt';

  @override
  String get legacyUi3b614a59c7 => 'Ingen brugere tilgængelig';

  @override
  String get legacyUi612eb3c64c => 'Ingen brugere fundet';

  @override
  String get legacyUie611ef5702 => 'Ingen brugere fundet';

  @override
  String get legacyUif800dfd722 =>
      'Der blev ikke returneret nogen gyldige GPS-vej- eller stopmarkører.';

  @override
  String get legacyUib96ee669b0 => 'Ingen køretøjsaktivitet fundet.';

  @override
  String get legacyUi748eafd21d => 'Ingen Køretøjer';

  @override
  String get legacyUi8fbc8deb7a => 'Der er ingen biler på kortet lige nu.';

  @override
  String get legacyUi72ed5bbcdf => 'Ingen køretøjer er tildelt endnu.';

  @override
  String get legacyUi7223e6b8cb => 'Ingen køretøjer tildelt.';

  @override
  String get legacyUiac0e4dbd5b => 'Ingen køretøjer tilgængelig';

  @override
  String get legacyUic578cfdbd5 => 'Ingen Køretøjer fundet';

  @override
  String get legacyUie1de5f8ce2 => 'Ingen køretøjer matcher din søgning';

  @override
  String get legacyUia41b297cf1 => 'Ingen ugentlige sammenligningsdata.';

  @override
  String get legacyUi35163920f3 => 'Ingen konfigurerede widgets';

  @override
  String get legacyUi45e118d056 => 'Normalt er';

  @override
  String get legacyUif8e45b2be2 => 'Nordisk';

  @override
  String get legacyUi2c924e3088 => 'Noter';

  @override
  String get legacyUi2fd5716446 => 'Noter (valgfrit)';

  @override
  String get legacyUicf62dbc83d => 'Beskrivelse / Beskrivelse';

  @override
  String get legacyUi3e56dbb775 => 'Bemærkninger til dette dokument';

  @override
  String get legacyUi7faf33fcca => 'Der er ikke noget at eksportere';

  @override
  String get legacyUi76544814eb => 'Notifikationshandlinger';

  @override
  String get legacyUi4eb32de6c9 =>
      'Indstillingerne for meddelelser blev gemt med succes.';

  @override
  String get legacyUi8ca2cb9290 => 'Kilometertæller';

  @override
  String get legacyUi6c3a72eaf6 => 'Kontor';

  @override
  String get legacyUi63f34dd211 => 'Ældre';

  @override
  String get legacyUi35c5d4307a => 'Ældre ruter';

  @override
  String get legacyUi9f8f7411e8 =>
      'Et eller flere udvalgte køretøjer er ugyldige.';

  @override
  String get legacyUie81cd61ea1 => 'Kun tildelte brugerbiler kan deles.';

  @override
  String get legacyUicf9b77061f => 'Åben';

  @override
  String get legacyUi8f5f529938 => 'Åbne / gemme';

  @override
  String get legacyUi55d00c31ab => 'åben køretøjer';

  @override
  String get legacyUicc6b7ec50c => 'Åbne fejlslåede rækker CSV';

  @override
  String get legacyUi99bd9c01d7 => 'OpenVTS anmeldelser';

  @override
  String get legacyUic1b94f880c => 'Valgfrit beløb';

  @override
  String get legacyUi7afdcf3257 => 'Valgfri e-mail';

  @override
  String get legacyUic553137ef5 => 'valgfri mobil';

  @override
  String get legacyUi410d481882 => 'valgfri Noter';

  @override
  String get legacyUi4f8f9c2bba => 'Valgfri kvittering eller note';

  @override
  String get legacyUi3494a60f96 => 'Valgfrit brugernavn';

  @override
  String get legacyUia493c04fb5 => 'Valgfrit: Indtast mindst 3 tegn';

  @override
  String get legacyUi6bf5da9c08 => 'Valgmuligheder';

  @override
  String get legacyUidefe0db589 => 'Ordre af';

  @override
  String get legacyUi6e6a6f2086 => 'Andet';

  @override
  String get legacyUi4bed336194 => 'Udgang';

  @override
  String get legacyUi9e339da256 => 'Overhastighed muliggjort';

  @override
  String get legacyUi0efc2e6be4 => 'Overblik over';

  @override
  String get legacyUi3e90e4cbf4 => 'Ejerskab';

  @override
  String get legacyUi07afcc61d8 => 'Pakketype';

  @override
  String get legacyUif92c24e8df => 'Parkvej';

  @override
  String get legacyUi07ba1bef85 => 'partierne';

  @override
  String get legacyUi8be3c943b1 => 'Adgangskode';

  @override
  String get legacyUi408255ed02 => 'Password (valgfrit)';

  @override
  String get legacyUi092a16e7af => 'Password ændret';

  @override
  String get legacyUi47fa528931 => 'Password ændret';

  @override
  String get legacyUi3efdbb2011 => 'adgangskode updated!';

  @override
  String get legacyUi8ac0c75d5e =>
      'Sæt det fulde reset link eller token fra din e-mail. Reset links er engangsbrug og udløber automatisk.';

  @override
  String get legacyUi5616b61bb7 => 'Plads JSON';

  @override
  String get legacyUif8c3596eab => 'Payload skal være gyldig JSON objekt.';

  @override
  String get legacyUi23b35c414a => 'Betalingsmåde';

  @override
  String get legacyUi670d2a76c7 => 'Betalingstilstand *';

  @override
  String get legacyUi662210d869 => 'Betalingstilstand nedbrydes';

  @override
  String get legacyUia629fd8a2e => 'Betalingstype';

  @override
  String get legacyUi43f8c9c90f => 'Betalingsaktivitet vil blive vist her.';

  @override
  String get legacyUi8fbf2ec0dd => 'Betalingsmåde';

  @override
  String get legacyUi653c04fc42 =>
      'Betalingsmodusopdeling er ikke tilgængelig for dette område.';

  @override
  String get legacyUidbc3c0ca72 => 'Betaling registreret';

  @override
  String get legacyUi197b45d161 => 'Betaling af reference';

  @override
  String get legacyUi96f608c16c => 'Afventer';

  @override
  String get legacyUid1240d2832 => 'Venter / fejler';

  @override
  String get legacyUi9126c119ae => 'Ventende betalinger';

  @override
  String get legacyUib4ebfb2f75 => 'Ventende betalinger';

  @override
  String get legacyUi167a47ff3e => 'Udført af';

  @override
  String get legacyUi1785713451 => 'Tilladelse';

  @override
  String get legacyUid06d555709 => 'Tilladelser';

  @override
  String get legacyUi1e99c04657 => 'Tilladelser opdateret';

  @override
  String get legacyUi0219adf447 => 'Personlige oplysninger og adresse';

  @override
  String get legacyUib1b9e59387 => 'Personlige oplysninger';

  @override
  String get legacyUi77064d5265 => 'Telefon';

  @override
  String get legacyUi26730cddc4 => 'Pick CSV';

  @override
  String get legacyUif2c5ca7b8c => 'Postnummer';

  @override
  String get legacyUifd25c49d56 => 'postnummer (valgfrit)';

  @override
  String get legacyUiae2f98a099 => 'Planlægger';

  @override
  String get legacyUiec0632cbbf => 'Planens navn';

  @override
  String get legacyUi2b366a2f95 => 'Plan Prisen';

  @override
  String get legacyUi7f97f6a268 => 'Plan oprettet og udvalgt';

  @override
  String get legacyUi2db331cefa => 'Nummerplade';

  @override
  String get legacyUi7d86677521 => 'Nummerplade';

  @override
  String get legacyUia6b7aa4d9c => 'Pladsnummer (valgfrit)';

  @override
  String get legacyUif2ce282e2d => 'Nummerplade';

  @override
  String get legacyUi09d9c23846 => 'Nummer på pladen (valgfrit)';

  @override
  String get legacyUi123a7f2fcc => 'Platformen';

  @override
  String get legacyUi16596c477e =>
      'Platform adfærd, registrering, geokodning og opbevaring.';

  @override
  String get legacyUid095e279b3 =>
      'Bemærk venligst de markerede felter, inden du fortsætter.';

  @override
  String get legacyUi51668149ea => 'Vælg en administrator.';

  @override
  String get legacyUife035157cd => 'Havnen';

  @override
  String get legacyUi16c2eb4dbb => 'Havne';

  @override
  String get legacyUib629d4165b => 'Postnummer / ZIP kode';

  @override
  String get legacyUib86b6a2b3b => 'Postnummer (valgfrit)';

  @override
  String get legacyUi90eceb016c => 'Præfix';

  @override
  String get legacyUif1fbb2b43d => 'Forhåndsvisning';

  @override
  String get legacyUiba3e0b4a86 => 'Forhåndsvisning opdateret';

  @override
  String get legacyUi81f547195b => 'Forrige side';

  @override
  String get legacyUi3e8248e32e => 'Pris';

  @override
  String get legacyUi15ac0c0a27 => 'Prissætning Plan';

  @override
  String get legacyUid3dcce7d10 => 'Primærfarve';

  @override
  String get legacyUi170f443f36 => 'Primær bruger';

  @override
  String get legacyUia1055f11a9 => 'Primærfarve';

  @override
  String get legacyUic1ee865b42 => 'Primær farve (Hex)';

  @override
  String get legacyUi0554f68465 => 'Primær bruger';

  @override
  String get legacyUi1e5947a051 =>
      'Primær bruger, enhed, køretøjstype og prisplan er påkrævet.';

  @override
  String get legacyUi886cbff9d9 => 'Prioritet';

  @override
  String get legacyUi7e7302bb73 => 'Profilen er endnu ikke indlæst.';

  @override
  String get legacyUi5049e8f42b => 'Profilbillede opdateret';

  @override
  String get legacyUi49ba5b4d7b => 'Profilindstillinger ikke tilgængelige';

  @override
  String get legacyUibcf7629607 => 'Profil opdateret.';

  @override
  String get legacyUibda244507b =>
      'Profile, firma eller konfigurationsændringer vil blive vist her.';

  @override
  String get legacyUi204be1a53a => 'Projekterede';

  @override
  String get legacyUi5c620cdb78 => 'Bevis type';

  @override
  String get legacyUi1ed77c3f7f => 'Protokol';

  @override
  String get legacyUi7ceee3f361 => 'Udbyder';

  @override
  String get legacyUi767359109d => 'udbyder Ref';

  @override
  String get legacyUi8d80f9c731 => 'Leverandør dækning udløber';

  @override
  String get legacyUi8a87202949 => 'URL er ikke tilgængelig.';

  @override
  String get legacyUi411c13db3b => 'Offentlig signatur og velkomstkreditter.';

  @override
  String get legacyUicf0a64d03d =>
      'Træk til at opdatere og prøv at indlæse din profil igen.';

  @override
  String get legacyUic8f58b21ae =>
      'Træk for at opdatere eller tilføj en ny driver.';

  @override
  String get legacyUi011bc421c2 =>
      'Træk for at opdatere eller opret en ny underbruger.';

  @override
  String get legacyUi6a599877d7 => 'Sat i kø';

  @override
  String get legacyUia16c5bbe4b => 'Range af';

  @override
  String get legacyUida433cd41e => 'Rå';

  @override
  String get legacyUice09c15f57 => 'Rå pakke';

  @override
  String get legacyUia3ccb33027 => 'Rørlån';

  @override
  String get legacyUi2af51c3e17 => 'Indtast password igen';

  @override
  String get legacyUi852b438f91 => 'Læs';

  @override
  String get legacyUid14d593883 => 'Læs alle';

  @override
  String get legacyUi00db810078 => 'Årsag til justering';

  @override
  String get legacyUid4835a2d13 => 'Årsag til override (fra 5 til 500 tegn)';

  @override
  String get legacyUi03c3ccd3ff => 'Seneste advarsler';

  @override
  String get legacyUi3abf211c93 => 'Seneste betalinger';

  @override
  String get legacyUi93c62de33f => 'Nylige brugere';

  @override
  String get legacyUi6b33999078 => 'Nylige køretøjer';

  @override
  String get legacyUi790a1b9e7b =>
      'Nylig aktivitet vil blive vist her, når backend returnerer det.';

  @override
  String get legacyUic1541851a1 => 'Nylige serviceaktiviteter';

  @override
  String get legacyUi204110a010 =>
      'Nylige brugere vises her, når dashboardoversigten returnerer dem.';

  @override
  String get legacyUida67fde0f7 => 'For nylig';

  @override
  String get legacyUi7df7c0bb40 => 'Modtageren af e-mail';

  @override
  String get legacyUi8ee92c936a => 'Modtager / bruger';

  @override
  String get legacyUi6577ced3c0 => 'Rekordbetaling';

  @override
  String get legacyUib19313692e => 'Registreret af';

  @override
  String get legacyUi471b94d402 => 'Gentag';

  @override
  String get legacyUidb1c784524 => 'Referencer';

  @override
  String get legacyUic9dc8442d5 => 'Reference (valgfrit)';

  @override
  String get legacyUie3039b8476 => 'Reference (valgfrit) til';

  @override
  String get legacyUid8b2ee1dcd => 'Reference max længde er 200';

  @override
  String get legacyUi7a8e2a362c =>
      'Referencen skal være 100 tegn eller mindre.';

  @override
  String get legacyUi483e715402 => 'Friskadministratorer';

  @override
  String get legacyUif2b5787c06 => 'Frisk dashboard';

  @override
  String get legacyUie75f05fced => 'Frisk kørsel';

  @override
  String get legacyUiebbc55f9ce => 'Forfriskning af historien';

  @override
  String get legacyUid0512701b2 => 'Refresh Inventariser';

  @override
  String get legacyUif6cf59106a => 'Frisk beskeder';

  @override
  String get legacyUid7cb2b4eea => 'Refresh rapport muligheder';

  @override
  String get legacyUi323540a087 => 'Refresh indstillinger';

  @override
  String get legacyUiade15a52e2 => 'Refresh status';

  @override
  String get legacyUie4d3b8b5ff => 'Frisk hold';

  @override
  String get legacyUi12f92ceb6e => 'Frisk billetter';

  @override
  String get legacyUi3367ca735f => 'Refresh transaktioner';

  @override
  String get legacyUi892f6f322d => 'Frisk brugere';

  @override
  String get legacyUidf50facb6a => 'Frisk køretøjer';

  @override
  String get legacyUid42d9c1932 => 'Forkæl widget';

  @override
  String get legacyUia844fcf834 => 'Registreret';

  @override
  String get legacyUi9aba73febb => 'Registreret token sidste 10';

  @override
  String get legacyUic498221a5a => 'Registreringsdato';

  @override
  String get legacyUi20e264f6a1 => 'Relaterede stop';

  @override
  String get legacyUi62d14389b3 => 'Reload dokumenttyper';

  @override
  String get legacyUia2653dac4a => 'Bemærkninger';

  @override
  String get legacyUie963907dac => 'Fjern';

  @override
  String get legacyUi0fcc6594fc => 'Fjern vedhæftede';

  @override
  String get legacyUi48666118ca => 'Fjern metadata row';

  @override
  String get legacyUif96ba1e583 =>
      'Fjerner du køretøjets tildeling fra denne chauffør?';

  @override
  String get legacyUi0165f7088a => 'Renovering';

  @override
  String get legacyUib219a06163 => 'Fornyet køretøj';

  @override
  String get legacyUi4913250b6c => 'Fornyet årlig dækning';

  @override
  String get legacyUif192fe3e94 => 'Ny årlig dækning?';

  @override
  String get legacyUi1cce449350 => 'Op til 100 biler ad gangen';

  @override
  String get legacyUi714c2b126f => 'Op til 100 biler ad gangen.';

  @override
  String get legacyUibb47b991fe => 'Fornyelse af anmodninger';

  @override
  String get legacyUiac2377c0dd => 'Replay hastighed';

  @override
  String get legacyUi5cc45fda55 =>
      'Svarene vil blive vist her, når samtalen starter.';

  @override
  String get legacyUid7a41420c8 =>
      'Svarene vil blive vist her, når billetsamtalen starter.';

  @override
  String get legacyUi1f21d9edca => 'Svaret er for langt.';

  @override
  String get legacyUi4c7c79f6a9 => 'Svar budskab er påkrævet.';

  @override
  String get legacyUic9e8dd4159 => 'Svaret er sendt med succes.';

  @override
  String get legacyUi5ce1bacd48 => 'Svaret er sendt.';

  @override
  String get legacyUi49072e5767 => 'Svar til (valgfrit)';

  @override
  String get legacyUi6e2c712363 => 'Rapport emne';

  @override
  String get legacyUi0ca4fce136 => 'Rapporttype';

  @override
  String get legacyUi4857497af3 => 'Anmod om et nyt reset link';

  @override
  String get legacyUida30a140cc => 'Ønsker du fornyelse af bilen?';

  @override
  String get legacyUic26bf60fed => 'anmodet';

  @override
  String get legacyUi1d3cb8a962 => 'Tilføj kode';

  @override
  String get legacyUi56553100b0 => 'Tilbagestilling af filter';

  @override
  String get legacyUibb02ea158c => 'Reset link eller token';

  @override
  String get legacyUi3ddc852b26 => 'Gendanne nord';

  @override
  String get legacyUi5c4bc97ee5 => 'Nulstil adgangskode';

  @override
  String get legacyUi4f21821190 => 'Svarede';

  @override
  String get legacyUi966ea65ee9 => 'Svaret hex';

  @override
  String get legacyUi3585d7553d => 'Restaurant af';

  @override
  String get legacyUiab6d02bfbb => 'Begrænset af din administrator';

  @override
  String get legacyUic7199d9e95 => 'tilbageholdelse';

  @override
  String get legacyUi9393bfa8e2 => 'Opbevaringsperiode';

  @override
  String get legacyUibf1c27deea => 'Retry ladning af valutaer';

  @override
  String get legacyUi2e84dd3c7d => 'Retry registrering';

  @override
  String get legacyUic507a566fc => 'Omvendt geokodning præcision';

  @override
  String get legacyUi7148d08646 => 'Ripple er';

  @override
  String get legacyUic3f104d136 => 'Rolle';

  @override
  String get legacyUib1b392607d => 'Kør';

  @override
  String get legacyUi26c35575bf => 'Kør sensoren';

  @override
  String get legacyUiba51f0a9fa => 'Kør en historie søgning';

  @override
  String get legacyUia84c30c93c => 'Løb renovering';

  @override
  String get legacyUibd4e4bc9f2 => 'SIM-nummer';

  @override
  String get legacyUi135447fb8f => 'Kun SIM';

  @override
  String get legacyUi3454bbef7f => 'SIM-udbyder';

  @override
  String get legacyUi0366e95ddf => 'SIM Udbyder (valgfri)';

  @override
  String get legacyUi4636ab9e9a => 'SIM kort opdateret.';

  @override
  String get legacyUi12897d0b88 => 'SIM Status for';

  @override
  String get legacyUi1f4f5e7e3c => 'SMTP login konto.';

  @override
  String get legacyUi7d08205aa6 => 'SMTP indstillinger gemt';

  @override
  String get legacyUia70c3bcf1d => 'San Francisco';

  @override
  String get legacyUi340bbc7875 => 'Satellitter';

  @override
  String get legacyUidb95397447 => 'Søg efter .km';

  @override
  String get legacyUifa2984b367 => 'Gem ændringer';

  @override
  String get legacyUi78fe0922d6 => 'Red selskabet';

  @override
  String get legacyUic6606cd51c => 'Save konfig';

  @override
  String get legacyUi909bf3e807 => 'Gem profil';

  @override
  String get legacyUif2f3d66a79 => 'Skolen';

  @override
  String get legacyUid09c8bca28 => 'Søg SIM nummer…';

  @override
  String get legacyUiabddbf1811 => 'Søgning af aktivitetslogger…';

  @override
  String get legacyUi9a99566535 => 'Søgningsaktivitet…';

  @override
  String get legacyUi1321daf435 => 'Søg efter tildelte chauffører';

  @override
  String get legacyUie6ac2b6800 => 'Søg efter tildelte køretøjer';

  @override
  String get legacyUi3a97577679 => 'Søg efter tilgængelige drivere';

  @override
  String get legacyUiacd1382ab4 => 'Søg efter tilgængelige køretøjer';

  @override
  String get legacyUi03ef7546a9 => 'Søg efter by IMEI…';

  @override
  String get legacyUia8854d5f97 => 'Søg efter kode…';

  @override
  String get legacyUi411482b8e7 =>
      'Søg efter dato, aktivitet, kreditter, køretøj…';

  @override
  String get legacyUi28abc0313d => 'Søg efter navn';

  @override
  String get legacyUi28f3d064ea => 'Søg efter navn eller kategori';

  @override
  String get legacyUi4120e178da => 'Søg efter navn eller plade…';

  @override
  String get legacyUibb6cfd804d => 'Søg efter navn, email…';

  @override
  String get legacyUi1c1d641fe8 => 'Søg efter navn, plade, IMEI eller VIN';

  @override
  String get legacyUife32b8f32a => 'Søg efter navn, plade, IMEI…';

  @override
  String get legacyUibdc6551409 => 'Søg efter navn, plade, VIN, IMEI, SIM…';

  @override
  String get legacyUiba20cfd893 => 'Søg efter reference eller admin…';

  @override
  String get legacyUi45b6baaad3 => 'Søger daglige rekorder…';

  @override
  String get legacyUie43926680a => 'Søgning af enhedslogger';

  @override
  String get legacyUi26eb1d222b => 'Søgning af type enhed…';

  @override
  String get legacyUi98110e65a0 => 'Søg efter indlæst logs';

  @override
  String get legacyUi48225af1f4 => 'Søg logs';

  @override
  String get legacyUi20f28ed35b => 'Søg navn, IMEI, SIM, type';

  @override
  String get legacyUic60723c651 => 'Søg navn, plade eller IMEI';

  @override
  String get legacyUi3dadc5cddf =>
      'Søg navn, brugernavn, e-mail, mobil, køretøj, plade…';

  @override
  String get legacyUi0417c5f97b => 'Søg navn, brugernavn, e-mail, mobil…';

  @override
  String get legacyUi5196e5c8da => 'Søg efter adresse eller sted…';

  @override
  String get legacyUic3290fb221 => 'Søg sted…';

  @override
  String get legacyUi60c8ce351b => 'Søgning planer, valuta, varighed, pris…';

  @override
  String get legacyUie5483c71e7 => 'Søg udbyder…';

  @override
  String get legacyUi98e27d7b41 => 'Søg reference, leverandør, modpart…';

  @override
  String get legacyUidd77f6ecc1 => 'Søg reference, udbyder, bruger, køretøj';

  @override
  String get legacyUi0066a752cb => 'Søg ruter efter navn';

  @override
  String get legacyUi502e6eaf2c => 'Søg efter Sensorer';

  @override
  String get legacyUi0cfffb61af => 'Søg efter Sensorer…';

  @override
  String get legacyUi233ad2b14f => 'Søgning efter emne, nummer, status';

  @override
  String get legacyUid320d41a03 => 'Søg efter henvendelser';

  @override
  String get legacyUi65da39d5f0 => 'Søgning af transaktioner…';

  @override
  String get legacyUi25dfae4e3a => 'Søgning Trips';

  @override
  String get legacyUida80ead473 => 'Søg uafhængige brugere…';

  @override
  String get legacyUie5b2404515 => 'Søg brugere, køretøjer…';

  @override
  String get legacyUi8cdc4c0930 => 'Søg efter brugere…';

  @override
  String get legacyUi2e4b72c10c => 'Søgning af køretøj';

  @override
  String get legacyUi1bd54471c2 => 'Søg efter køretøjer begivenheder…';

  @override
  String get legacyUiba537c59ae => 'Søg bil, plade, VIN, IMEI, SIM, bruger…';

  @override
  String get legacyUi4a54a9e6db => 'Søgning køretøj, plade, VIN, IMEI, SIM…';

  @override
  String get legacyUi5780b5d6bf => 'søg efter køretøjer';

  @override
  String get legacyUi50efae1b5f =>
      'Søg efter køretøjer efter navn, plade, plan…';

  @override
  String get legacyUib09b43245d => 'Søg efter køretøjer…';

  @override
  String get legacyUif54fbca187 => 'søg…';

  @override
  String get legacyUifaaee5e23e => 'Vælg SIM';

  @override
  String get legacyUi69cc521201 => 'Vælg et land';

  @override
  String get legacyUi400a58f1cc => 'Vælg et område for at indlæse historie.';

  @override
  String get legacyUie216b735f0 => 'Vælg en bruger først.';

  @override
  String get legacyUie965317576 => 'Vælg først et køretøj.';

  @override
  String get legacyUia72bd23c12 =>
      'Vælg et køretøj, stop tærskel og dato tidslinje.';

  @override
  String get legacyUi29c9360313 => 'Vælg administrator';

  @override
  String get legacyUi8a152d2c3f => 'Vælg mindst én fornybar bil';

  @override
  String get legacyUi5573da8514 => 'Vælg mindst et køretøj.';

  @override
  String get legacyUi42303635fc => 'Vælg by';

  @override
  String get legacyUi9915f6e5c2 => 'Vælg farve';

  @override
  String get legacyUia96ce92893 => 'Vælg kommandoen Template';

  @override
  String get legacyUi59ee76bad1 => 'Vælg land';

  @override
  String get legacyUi74c388ab91 => 'Vælg tidsbegrænsning af dato';

  @override
  String get legacyUi46bfa11b12 => 'Vælg Enhedstype';

  @override
  String get legacyUidba2e6bd04 => 'Vælg dokumenttype';

  @override
  String get legacyUi386f8ba9d0 => 'Vælg primær bruger';

  @override
  String get legacyUic7a9e8ea6a => 'Udvælg leverandør';

  @override
  String get legacyUib350802ae1 => 'Vælg stat';

  @override
  String get legacyUi905d012288 => 'Vælg type';

  @override
  String get legacyUib8a1d9de7d => 'Vælg Bruger';

  @override
  String get legacyUie574e3a29d => 'Vælg køretøjer med samme plan valuta';

  @override
  String get legacyUi07f0f61db9 => 'Den valgte fil er tom.';

  @override
  String get legacyUi9bc2575c39 => 'Send mig';

  @override
  String get legacyUi0ad7c21624 => 'Send kommandoen';

  @override
  String get legacyUi9b48248439 => 'Send en kommando for at se historien.';

  @override
  String get legacyUi724aa54b02 => 'Send kommando til køretøjet.';

  @override
  String get legacyUic70a890d14 => 'Send besked';

  @override
  String get legacyUia89d641794 => 'Send anmodning';

  @override
  String get legacyUib8ec554332 => 'Send link til reset';

  @override
  String get legacyUi1aba33d6c2 => 'Send test';

  @override
  String get legacyUifc552c754d => 'Send test e-mail';

  @override
  String get legacyUi17b874d289 => 'Sendte';

  @override
  String get legacyUi679e8f61b9 => 'Send navn';

  @override
  String get legacyUi73dcba5635 => 'Sensorens historie';

  @override
  String get legacyUia14460cfb3 => 'Sensorens historie';

  @override
  String get legacyUia9bc44292f => 'Sensoraktiviteter';

  @override
  String get legacyUi18d80b838f => 'Sensoren er slettet.';

  @override
  String get legacyUi711bf35988 => 'Sensorer';

  @override
  String get legacyUi48380dd0e2 => 'Sensorer ikke tilgængelige';

  @override
  String get legacyUi35f49dcfbf => 'Sendt';

  @override
  String get legacyUi2d7bb03171 =>
      'Send kommandoer og enhedsrespons vises her.';

  @override
  String get legacyUi1d5d1effa9 => 'Server URL';

  @override
  String get legacyUif85e6f1bdc => 'Server op til tid';

  @override
  String get legacyUi10802e852c => 'Servertid';

  @override
  String get legacyUi7ef53dd844 =>
      'Udløbet af tjenesten skal følge registrering.';

  @override
  String get legacyUi2ad34ef4cf => 'Serviceplanen';

  @override
  String get legacyUi2bacd5f581 => 'Service starter';

  @override
  String get legacyUiaa02a8d843 => 'Motorens timer';

  @override
  String get legacyUi837c0d47b5 => 'Sæt et odometer';

  @override
  String get legacyUiaef97bb06a => 'Sætninger gemt';

  @override
  String get legacyUi96a0dc481b => 'Shopping er';

  @override
  String get legacyUi5e65ca08ed => 'Kort titel';

  @override
  String get legacyUi4c742d5133 => 'Udstilling Geofence';

  @override
  String get legacyUi5abbf34ba3 => 'Vis historie';

  @override
  String get legacyUi8268618610 => 'Vis animeret puls omkring køretøjer';

  @override
  String get legacyUi25911d48e0 => 'Vis mere';

  @override
  String get legacyUi50b47f1483 => 'Vis point af interesse markører';

  @override
  String get legacyUib7f93469b9 => 'Udstilling af Route Trail';

  @override
  String get legacyUi510904927e =>
      'Vis køretøjet ved siden af ikonet på kortet';

  @override
  String get legacyUi6e61e47d5c =>
      'Det viser sig på mørke baggrunde. PNG, JPG, SVG og WEBP. Max 5 MB.';

  @override
  String get legacyUi39e4052ecf =>
      'Udstillet på lys baggrund. PNG, JPG, SVG og WEBP. Max 5 MB.';

  @override
  String get legacyUi894bc414e6 => 'Signaturer';

  @override
  String get legacyUi69c2037890 => 'Skip slut';

  @override
  String get legacyUia8522e4c9d => 'Skip start';

  @override
  String get legacyUi33dcec9ce4 => 'Langsomt';

  @override
  String get legacyUicf606d0913 => 'Langsommere';

  @override
  String get legacyUi339c1ea94b => 'Social venstrefløj';

  @override
  String get legacyUi3db7211438 => 'SIM kort af';

  @override
  String get legacyUi66758a74bc => 'Sort administrator';

  @override
  String get legacyUi3655295cb4 => 'Sort udstyr';

  @override
  String get legacyUi3a21e72182 => 'Sort kørsel';

  @override
  String get legacyUi1e891a0102 => 'Sort hold';

  @override
  String get legacyUi6d1ba980e8 => 'Sort brugere';

  @override
  String get legacyUi2512bda9e7 => 'Sort køretøj';

  @override
  String get legacyUi6da13addb0 => 'Kilde';

  @override
  String get legacyUi6ace449732 => 'Sydlige';

  @override
  String get legacyUi2d2cb022bc => 'Hastighed';

  @override
  String get legacyUi8a14aeec13 => 'Hastighed multiplikator';

  @override
  String get legacyUid6a0aaa660 => 'Variation af hastighed';

  @override
  String get legacyUi09a7707087 => 'Start manuelt';

  @override
  String get legacyUi7e244fee11 => 'Starttidspunktet skal være før sluttiden.';

  @override
  String get legacyUia725020675 => 'Stat';

  @override
  String get legacyUi4e5c9805af => 'stat (valgfrit)';

  @override
  String get legacyUic01247416e => 'Stat er påkrævet';

  @override
  String get legacyUiedde30a0b6 => 'Status af: ';

  @override
  String get legacyUia0539c7e7a =>
      'Statusfordeling er ikke tilgængelig for dette område.';

  @override
  String get legacyUie4fe064446 => 'Stop minutterne';

  @override
  String get legacyUif32715a2f1 => 'Stoppe markering';

  @override
  String get legacyUi5ca845e914 => 'Gade, bygning, område…';

  @override
  String get legacyUi4d08ec5874 => 'Stribe';

  @override
  String get legacyUi8de713bd12 => 'Sub brugere';

  @override
  String get legacyUi97a0373212 => 'Under bruger oprettet.';

  @override
  String get legacyUi5cae4f427b => 'Sub bruger slettet.';

  @override
  String get legacyUi2cc74ff5c3 => 'Under brugernavn';

  @override
  String get legacyUie44d50f72d => 'Under bruger opdateret.';

  @override
  String get legacyUibd3159ff21 => 'Emnet er påkrævet.';

  @override
  String get legacyUi6844979e4f =>
      'Emnet skal indeholde mindst én bogstav eller et tal.';

  @override
  String get legacyUid6981f7476 => 'Underskriver';

  @override
  String get legacyUia547aab586 => 'Abonnere på e-mail opdateringer';

  @override
  String get legacyUid7932a2917 => 'Gennemført';

  @override
  String get legacyUib879505819 => 'Billetstøtte';

  @override
  String get legacyUi848eed0fbd => 'Tager';

  @override
  String get legacyUi8c7e01ee22 => 'Tags (komme adskilt)';

  @override
  String get legacyUi1df356a49e =>
      'Tryk på kortet eller indtast koordinater for at placere POI.';

  @override
  String get legacyUi61ad50a9b9 => 'Mål';

  @override
  String get legacyUi78560d88ef => 'Holdet er aktiveret.';

  @override
  String get legacyUid8f82f6030 => 'Teamaktivitet';

  @override
  String get legacyUi8aef227384 => 'Team er deaktiveret.';

  @override
  String get legacyUi72df525608 => 'Teammedlemmer er skabt.';

  @override
  String get legacyUi07fed9d9b3 => 'Teammedlem opdateret på.';

  @override
  String get legacyUi0194c31b6d => 'Team tilladelser opdateret';

  @override
  String get legacyUi6730423d83 => 'Telemetri detaljer';

  @override
  String get legacyUieef4095d19 => 'Telemetrilogfiler';

  @override
  String get legacyUif8d42e6122 => 'Telemetri dato rækkevidde';

  @override
  String get legacyUi3ec1ae061c => 'Templer';

  @override
  String get legacyUi7200f86ae5 => 'Test af mobil push';

  @override
  String get legacyUi8b9bbdf230 => 'Test af push';

  @override
  String get legacyUi8135cd8fa3 =>
      'Kunden kan oprette en ny anmodning. Der er ikke udvidet køretøjsservice.';

  @override
  String get legacyUidc46c2859b => 'Linket udløber automatisk.';

  @override
  String get legacyUic77eaa41ef =>
      'Den organisation, denne administrator administrerer inden for OpenVTS.';

  @override
  String get legacyUi461197e42e =>
      'Den organisation, denne bruger tilhører, er inden for OpenVTS.';

  @override
  String get legacyUia491398fbb =>
      'Oversigt svar indeholder ikke diagram punkter endnu.';

  @override
  String get legacyUi214cddfadb =>
      'Den overordnede respons omfatter ikke nyere køretøjer endnu.';

  @override
  String get legacyUi9e4a7b1c4c =>
      'Tilladelseskataloget er ikke tilgængeligt. Redigering er handicappede.';

  @override
  String get legacyUiac4a475bbb =>
      'Serveren returnerede en ikke-understøttet tilladelseskatalog. Redigering er handicappede.';

  @override
  String get legacyUi8895c1d4b6 =>
      'Upload er færdig, men det nye profilbillede blev ikke returneret af serveren.';

  @override
  String get legacyUidbc2f6bd85 =>
      'Der er ingen advarsler til rådighed i øjeblikket.';

  @override
  String get legacyUi9b519b14b9 => 'Der er ingen begivenheder på denne dag';

  @override
  String get legacyUi354cfe028c =>
      'Disse ændringer giver global adgang eller sletter adgang. Giver du dem til dette team?';

  @override
  String get legacyUi0f6cc3a89c => 'Denne måned';

  @override
  String get legacyUi77528c94d9 => 'I år';

  @override
  String get legacyUi951f495b34 => 'Denne handling kan ikke afskaffes.';

  @override
  String get legacyUi9b646010b8 => 'Denne filtype er ikke tilladt.';

  @override
  String get legacyUi1b4785331d => 'Denne måned';

  @override
  String get legacyUi0e606e3993 =>
      'Denne gemte dashboard har endnu ingen widgets.';

  @override
  String get legacyUi1e191e95f4 => 'Denne billet er lukket.';

  @override
  String get legacyUi8866cb1e0a =>
      'Dette bruger en konto kredit, når køretøjet er berettiget.';

  @override
  String get legacyUi7b72883e07 => 'Denne uge';

  @override
  String get legacyUi261bd2f51b => 'Billetsamtale';

  @override
  String get legacyUie1b858991f => 'Billet er skabt.';

  @override
  String get legacyUi61322c9a86 => 'Billet detaljer';

  @override
  String get legacyUif1e8e34245 => 'Billetoplysninger er ikke tilgængelige';

  @override
  String get legacyUiaa27494c39 => 'Billetstatus opdateret.';

  @override
  String get legacyUiedcd363083 => 'Timeout';

  @override
  String get legacyUi768e0c1c69 => 'Titel';

  @override
  String get legacyUie39bf0152d => 'Dagens afstand';

  @override
  String get legacyUif43482f042 => 'I dag eng. timer';

  @override
  String get legacyUi7adacb5405 => 'Toggle status';

  @override
  String get legacyUi6d91e0bb03 => 'Tolerance';

  @override
  String get legacyUid1bbcb6c01 => 'Tolerance ( i målere)';

  @override
  String get legacyUi63cfb27f40 => 'Top kunder';

  @override
  String get legacyUibc6debbc28 => 'Top performance aktiver';

  @override
  String get legacyUib25928c699 => 'Totalt set';

  @override
  String get legacyUia672e7faed => 'Det er fuldstændig eng. timer';

  @override
  String get legacyUie9511a6560 => 'Totalt modtaget';

  @override
  String get legacyUia028fce203 => 'Alle brugere';

  @override
  String get legacyUi5bcce6c936 => 'alle køretøjer';

  @override
  String get legacyUi7b777b27e0 => 'Samlede motortimer';

  @override
  String get legacyUi8578188376 => 'Total logs';

  @override
  String get legacyUi0538b10824 => 'Track Link QR - link til';

  @override
  String get legacyUi070fb0b6ea => 'Track link slettet.';

  @override
  String get legacyUief1f899cb2 => 'Transaktiondetaljer';

  @override
  String get legacyUi06d8ffe653 => 'Transaktion ID';

  @override
  String get legacyUi105b1510d9 =>
      'Transaktionsaktivitet vil blive vist her, når den er tilgængelig.';

  @override
  String get legacyUid016e453e5 => 'Transaktiondetaljer';

  @override
  String get legacyUiab39260fea => 'Overgangsordninger';

  @override
  String get legacyUic10d76c9a4 => 'Transporten';

  @override
  String get legacyUie82c27ca1d => 'Trip aflyst';

  @override
  String get legacyUi4a9e77914e => 'Prøv et andet navn eller en anden plade.';

  @override
  String get legacyUi4e653834fa => 'Prøv en anden søgning eller filter.';

  @override
  String get legacyUi39d6420eaa => 'Prøv et andet søgeord';

  @override
  String get legacyUi0ba628a33e => 'Prøv et andet søgeord.';

  @override
  String get legacyUi10239b38b5 =>
      'Prøv at justere de aktuelle filtre eller søgeforespørgsel.';

  @override
  String get legacyUi2253479cff => 'Prøv at justere dine filtre.';

  @override
  String get legacyUie3f4c649b5 => 'Prøv et andet navn eller pladens nummer.';

  @override
  String get legacyUi10f570e880 =>
      'Prøv at ændre filtre eller søgeforespørgsel.';

  @override
  String get legacyUif28432df1f => 'Prøv at ændre filteret.';

  @override
  String get legacyUi3c86b09439 => 'Prøv at ændre søgning eller filtre.';

  @override
  String get legacyUi0ba0bd18bf =>
      'Prøv at rydde søgnings- eller statusfiltre.';

  @override
  String get legacyUi7a2fe508f6 =>
      'Prøv en forfriskning. Hvis dette fortsætter, har din konto muligvis ikke notifikationspræferencer endnu.';

  @override
  String get legacyUia0b470cb00 => 'Twitter / X';

  @override
  String get legacyUi8981df4d6a => 'Twitter/X';

  @override
  String get legacyUi3deb745651 => 'Type af';

  @override
  String get legacyUie298b0ec36 => 'Type af ';

  @override
  String get legacyUi4b3072dd4e => 'Kommandotype Payload';

  @override
  String get legacyUi5712bb4ea1 => 'Type manuelt';

  @override
  String get legacyUi968be8d576 => 'Kan ikke ændre adgangskode.';

  @override
  String get legacyUi1da33a6b30 => 'Kan ikke bære byer.';

  @override
  String get legacyUia4c5468d38 => 'Kan ikke indsamle virksomhedens detaljer.';

  @override
  String get legacyUicbae41853b => 'Kan ikke indsætte formindstillinger.';

  @override
  String get legacyUid06763ac1a => 'Kan ikke lade staterne.';

  @override
  String get legacyUia471ebf750 => 'Kan ikke indlæse brugere.';

  @override
  String get legacyUibf0bc28bdb => 'Kan ikke køre med lastbiler.';

  @override
  String get legacyUid73d7a7c96 => 'Kan ikke åbne fil.';

  @override
  String get legacyUi8ace6e9280 => 'Kan ikke åbne billedpickeren.';

  @override
  String get legacyUidcbaa0588e =>
      'Kan ikke åbne navigation for dette køretøj.';

  @override
  String get legacyUi14fdbab84b => 'Kan ikke åbne denne vedhæftning.';

  @override
  String get legacyUia457295e9f => 'Kan ikke læse det valgte billede.';

  @override
  String get legacyUi9e97e5bfed => 'Kan ikke genopfriske brugerne.';

  @override
  String get legacyUi800f200671 => 'Kan ikke opdatere status.';

  @override
  String get legacyUice1c9c972b => 'Kan ikke opdatere teammedlemsstatus.';

  @override
  String get legacyUib5f12c7d4f => 'Kan ikke opdatere teammedlemmer.';

  @override
  String get legacyUia046b8ac56 => 'Kan ikke opdatere serveren URL.';

  @override
  String get legacyUi896bfd3a9a => 'Udelukket';

  @override
  String get legacyUi7be6acc7f8 => 'Udelukket bruger?';

  @override
  String get legacyUi05027a8753 => 'Udelukket bruger';

  @override
  String get legacyUi2d5a96092e => 'Uforbeholdt køretøj';

  @override
  String get legacyUi39fc721248 => 'Fortryd';

  @override
  String get legacyUice77c2f42c => 'Unik kode';

  @override
  String get legacyUif6b935ab33 => 'Enhed';

  @override
  String get legacyUi07b032b56f => 'Ulæst';

  @override
  String get legacyUi100cb4d890 => 'Ikke-understøttet filtype';

  @override
  String get legacyUicb9925a338 =>
      'Ikke understøttet format. Brug PNG, JPG, JPEG eller WEBP.';

  @override
  String get legacyUi99974d3476 => 'Uden widget-støtte';

  @override
  String get legacyUieb27a190c0 => 'Ukontrolleret';

  @override
  String get legacyUi61dcf34e70 => 'Opdater Adgangskode';

  @override
  String get legacyUieae1f5caf5 => 'Opdatering af status';

  @override
  String get legacyUif2f8570ddd => 'Opdateret';

  @override
  String get legacyUi22714274a4 => 'Opdateret på';

  @override
  String get legacyUi8bdf057f91 => 'Upload af';

  @override
  String get legacyUi9e2628eec4 => 'Upload af dokument';

  @override
  String get legacyUidcad7d982a => 'Upload et dokument for at komme i gang.';

  @override
  String get legacyUi73183a7050 => 'Upload af dokument';

  @override
  String get legacyUid714896782 => 'Udfyld dokumentation for dette køretøj.';

  @override
  String get legacyUi4b87ccd949 =>
      'Upload driverfiler som licens eller identitet beviser.';

  @override
  String get legacyUi6aafa80cab => 'Optid';

  @override
  String get legacyUif1f71137de => 'Brug et stærkt og unikt password';

  @override
  String get legacyUid81b6af542 => 'Brug alle';

  @override
  String get legacyUi5895bc72eb =>
      'Bruges til regionale standardindstillinger som valuta, tidszone og routing.';

  @override
  String get legacyUi81c9245d46 => 'Brugerhenvendelser';

  @override
  String get legacyUi81939432dd => 'Brugernes handlinger';

  @override
  String get legacyUi0abfc13cb8 => 'Brugeren er tildelt.';

  @override
  String get legacyUi6188702f9e => 'Brugeren er oprettet og valgt';

  @override
  String get legacyUi0ba72d0bce => 'Bruger slettet.';

  @override
  String get legacyUi8fd72dd6f9 => 'Brugeren skal';

  @override
  String get legacyUi5ed13310cc => 'Brugeren er påkrævet.';

  @override
  String get legacyUib0b238b57a => 'Brugertilladelser opdateret';

  @override
  String get legacyUia42cd2f9d5 => 'Brugeren er ikke tildelt.';

  @override
  String get legacyUi2355aced23 => 'Brugeren opdateret';

  @override
  String get legacyUi84c29015de => 'Brugernavn';

  @override
  String get legacyUib1974b83bc => 'Brugernavn (valgfrit)';

  @override
  String get legacyUi2c7ab350b3 => 'E-mail eller brugernavn';

  @override
  String get legacyUi73dbef356e => 'VIN (valgfrit)';

  @override
  String get legacyUi39852971ee => 'VIN Antal';

  @override
  String get legacyUia4aefa35c3 => 'Gyldig';

  @override
  String get legacyUi8dce170de2 => 'Værdi';

  @override
  String get legacyUi7bac966778 => 'Bil / Planlægning';

  @override
  String get legacyUi43188a5960 => 'Bilens begivenhed Detaljer';

  @override
  String get legacyUi2d80c33ed3 => 'køretøj hændelser';

  @override
  String get legacyUi4d461104bf => 'Køretøj udløber';

  @override
  String get legacyUi9e47ccbff4 =>
      'IMEI er nødvendigt for at indlæse begivenheder.';

  @override
  String get legacyUi2b51e72835 =>
      'IMEI køretøjet er påkrævet for at indlæse sensorer.';

  @override
  String get legacyUief04c2235a =>
      'Køretøj IMEI er påkrævet for at indlæse telemetri logs.';

  @override
  String get legacyUi62dc158d0e => 'Køretøjsmærkat';

  @override
  String get legacyUicb4e4154e4 => 'Bilens mål';

  @override
  String get legacyUi92dc53a1bc => 'køretøj navn';

  @override
  String get legacyUi441399c250 => 'Vognvalg';

  @override
  String get legacyUi2d6ca00998 => 'Køretøjstype';

  @override
  String get legacyUi5c931770ef => 'Køretøjsaktiviteter';

  @override
  String get legacyUi6ac26355c9 =>
      'Køretøjets aktivitet og systemlogs vises her.';

  @override
  String get legacyUi4e4942337f => 'Køretøj og plan';

  @override
  String get legacyUi6ec60a25f7 => 'Køretøjet er tildelt.';

  @override
  String get legacyUia31471cef9 =>
      'Bilopdateringer eller køretøjsopdateringer vil blive vist her.';

  @override
  String get legacyUib7975a2537 => 'Køretøj slettet.';

  @override
  String get legacyUiff47117f38 => 'Køretøjsoplysninger';

  @override
  String get legacyUia1fbfba50c => 'Køretøjsoplysninger er ikke tilgængelige.';

  @override
  String get legacyUi79c500fa20 => 'Bilens begivenhedsdato';

  @override
  String get legacyUie981db4fa0 => 'Biludlejning vil blive vist her.';

  @override
  String get legacyUi7eefc642f4 => 'Køretøjskategori';

  @override
  String get legacyUi5cd0230ee5 => 'Bilens id er ikke tilgængelig.';

  @override
  String get legacyUi39ea43c097 => 'Køretøjets identifikationsnummer';

  @override
  String get legacyUida83429197 => 'køretøj navn';

  @override
  String get legacyUi750a5503ac => 'Køretøjets position';

  @override
  String get legacyUi40a1e7dd80 =>
      'Køretøjets registrering er ikke tilgængelig.';

  @override
  String get legacyUi686853d97d => 'Køretøj fornyelse betaling indgivet';

  @override
  String get legacyUie1071916e2 => 'Bilen er registreret.';

  @override
  String get legacyUibf31403ac2 => 'Køretøjets rækkevidde';

  @override
  String get legacyUi3c760a5151 => 'Køretøjsservice';

  @override
  String get legacyUi9aafada9ec =>
      'Køretøjsrevision ikke tilgængelig. Reload før redigering.';

  @override
  String get legacyUia0d9ad9324 => 'Biludlejning opdateret';

  @override
  String get legacyUi97d4120359 => 'Køretøjsydelser';

  @override
  String get legacyUif9709ba7c4 =>
      'Bil telemetri opdaterer automatisk. Manuel færdiggørelse er kun tilgængelig for det aktuelle stop.';

  @override
  String get legacyUi9644381920 => 'Køretøjstype';

  @override
  String get legacyUi8b26242493 => 'Filter af køretøjstype';

  @override
  String get legacyUi2a37343d0a => 'Køretøj uden tildeling.';

  @override
  String get legacyUif28657d034 => 'Køretøj ikke tilgængeligt';

  @override
  String get legacyUi917981e400 => 'Bilen er opdateret.';

  @override
  String get legacyUi02236966b5 => 'Køretøjer berørt';

  @override
  String get legacyUi776abb6631 => 'køretøjer tildelt';

  @override
  String get legacyUi433457e28d => 'Køretøjer kunne ikke lastes.';

  @override
  String get legacyUi03128bed90 => 'Verifikation af';

  @override
  String get legacyUiaed3b8c6a7 => 'Verificeret';

  @override
  String get legacyUidda6ac27b9 => 'Tjekker';

  @override
  String get legacyUi69bd4ef9fb => 'Vis';

  @override
  String get legacyUi5b9306d29c => 'Se betalinger';

  @override
  String get legacyUie3c9374cd6 => 'Se alle trips';

  @override
  String get legacyUib1614cb4e6 => 'Se / Download';

  @override
  String get legacyUi1b6cc58781 => 'Overtrædelser af alvorligheden';

  @override
  String get legacyUi1fe59390ac => 'Synlig';

  @override
  String get legacyUi4fc5a421da => 'Synliggør til admin';

  @override
  String get legacyUi1448afee1d => 'Synlig for chaufføren';

  @override
  String get legacyUib60862f485 => 'Tegnebog';

  @override
  String get legacyUic4fe2a7498 => 'WEB Push';

  @override
  String get legacyUi2e8a57cc5c => 'Websted';

  @override
  String get legacyUib32233ad82 => 'websted URL';

  @override
  String get legacyUica976c5dc6 => 'Ugentlig sammenligning';

  @override
  String get legacyUidd322f2dc7 => 'Vesten';

  @override
  String get legacyUib336fc5587 => 'WhatsApp';

  @override
  String get legacyUi16ec75e229 => 'Hvem modtagerne ser i indbakken.';

  @override
  String get legacyUi682d44be54 => 'Med enhed';

  @override
  String get legacyUi0a58e1d0a2 => 'Skriv et svar';

  @override
  String get legacyUi126cd2cd36 => 'Skriv et svar…';

  @override
  String get legacyUib58c0082b4 => 'I er alle fanget op.';

  @override
  String get legacyUi558865a16f => 'YouTube er';

  @override
  String get legacyUid3639ca4df =>
      'Din konto har ikke tilladelse til at se denne sektion.';

  @override
  String get legacyUice100fe123 =>
      'Dine ændringer vil blive tabt. Denne handling kan ikke afskaffes.';

  @override
  String get legacyUi9b3cbed5c4 => 'Zoom af';

  @override
  String get legacyUi4fc05f2763 => 'Zoom i';

  @override
  String get legacyUia4ae4b24a1 => 'Zoom ud';

  @override
  String get legacyUib6958e3c52 => 'Apikey eller brugernavn';

  @override
  String get legacyUib5f203a910 => 'CmDid';

  @override
  String get legacyUif05135d639 => 'Forsikring, tilladelse';

  @override
  String get legacyUid127ec8ef2 => 'jane@company.com';

  @override
  String get legacyUi216fb6179a => 'km/h, C, V';

  @override
  String get legacyUi7252f9e8d5 => 'Sidste 7 dage';

  @override
  String get legacyUibbdead93fb => 'Licens, identitet og tilladelse';

  @override
  String get legacyUid7cb0327fd => 'Licens, forsikring';

  @override
  String get legacyUica62660225 => 'noreply@example.com';

  @override
  String get legacyUid043e53c7d => 'Kæledyr';

  @override
  String get legacyUi11c8ce1244 => 'recipient@example.com';

  @override
  String get legacyUi4b329f8934 => 'Hastighed og brændstof';

  @override
  String get legacyUi65e012062c => 'support@example.com';

  @override
  String get legacyUi0bd41b4761 => 'Denne måned';

  @override
  String get legacyUie92d4d638a => 'VK / MO';

  @override
  String get legacyUia126722ec0 => 'Kræver opmærksomhed';

  @override
  String get legacyUi51eab2420d => 'Dispatcher aktioner';

  @override
  String get legacyUi8bdea32153 => 'Ingen aktivitet endnu.';

  @override
  String get legacyUi05e3a866c3 =>
      'Tidsplanen blev gemt, men nogle ture kunne ikke genereres.';

  @override
  String get legacyUi2924d70976 => 'Kun dato';

  @override
  String get legacyUi63f39eeeb7 => 'Fastlagt tid';

  @override
  String get legacyUi6930391c64 => 'Tidslås';

  @override
  String get legacyUi601d153162 => 'Mange dage';

  @override
  String get legacyUif61eadaf15 => 'I gang';

  @override
  String get legacyUia1bf92eff4 => 'aflyst';

  @override
  String get legacyUic7dfb6f1d9 => 'Pauserede';

  @override
  String get legacyUi90303d8df2 => 'Afslutter';

  @override
  String get legacyUi59f1111618 => 'På Trip';

  @override
  String get legacyUi2b613fb829 => 'Ingen tildeling';

  @override
  String get legacyUib564001a58 => 'Savner';

  @override
  String get legacyUi736d1eee8e => 'Inaktiv køretøj';

  @override
  String get legacyUif4330844fd => 'Køretøjslicens blokeret';

  @override
  String get legacyUiabf81c35d4 => 'Kørsel kræves';

  @override
  String get legacyUi2c9c1f7914 => 'Ikke tilgængelig';

  @override
  String get legacyUi8e9f1d6e54 => 'Ikke startet';

  @override
  String get legacyUi4310ed540c => 'For sent';

  @override
  String get legacyUiaccac60339 => 'Kørestolsudvalg';

  @override
  String get legacyUi6b535fa681 => 'Ingen Telemetri';

  @override
  String get legacyUi38a9e21ed9 => 'Vejen afvigelse';

  @override
  String get legacyUi1f5a1abf2f => 'Komplet af';

  @override
  String get legacyUi5a436b7939 => 'Tilføj bemærkninger';

  @override
  String get legacyUi65c821a596 => 'Live';

  @override
  String get legacyUi189cc40c22 => 'Ståle';

  @override
  String get legacyUi41c8e43d9e => 'Bilen GPS';

  @override
  String get legacyUic1220e845b => 'Flådechef';

  @override
  String get legacyUi601f5ff70b => 'Automatisering af systemer';

  @override
  String get legacyUi8b57ec8c92 => 'Uddelinger oprettet';

  @override
  String get legacyUi368e5b125f => 'Udnævnelse anerkendt';

  @override
  String get legacyUid00c8926f5 => 'Trip Auto er startet';

  @override
  String get legacyUic4b75c3924 => 'Trip Auto færdig';

  @override
  String get legacyUif98c835c4f => 'Trip chauffør færdig';

  @override
  String get legacyUi4bb573b356 => 'Bilen er ankommet';

  @override
  String get legacyUi52cd528ad4 => 'Bilen er færdig';

  @override
  String get legacyUicf338ebe5c => 'Stop chauffør færdig';

  @override
  String get legacyUi7ef2940c95 => 'Ruten afvikles';

  @override
  String get legacyUi55d93aed45 => 'Ruteafvigelse klar';

  @override
  String get legacyUi654c568718 => 'Ingen telemetri startede';

  @override
  String get legacyUi66676d64b0 => 'Ingen telemetri udskrevet';

  @override
  String get legacyUi2a398797b5 => 'Overhastighed starter';

  @override
  String get legacyUif7d315eb62 => 'Overspeed klar';

  @override
  String get legacyUia22d66c857 => 'Kommer';

  @override
  String get legacyUi5a000ad7bd => 'Skibet';

  @override
  String get legacyUi4028c0c8b4 => 'Not tilgængelig';

  @override
  String get legacyUi5f174de1cc => 'Bevis for';

  @override
  String get legacyUi4e91ee6122 => 'Konto timezone';

  @override
  String get legacyUi4dda6a4505 => 'Samlet trips';

  @override
  String get legacyUi523baab918 => 'Fremtidig';

  @override
  String get legacyUicc6e7b6a29 => 'Forsinkede';

  @override
  String get legacyUie9fab1cf3a => 'På tid afslutter trips';

  @override
  String get legacyUibbb47a7157 => 'I procent af tiden';

  @override
  String get legacyUi944b223791 => 'Afstand km';

  @override
  String get legacyUi7c9352eed6 =>
      'En kort besked vil blive sendt ved hjælp af den aktuelle SMTP config.';

  @override
  String get legacyUid173234df0 =>
      'ACC betyder Wire / ACC. Motion betyder motion fallback.';

  @override
  String get legacyUi598ed2889b => 'Adgangstilladelser';

  @override
  String get legacyUi9a6d95b0c5 => 'Aktiv konto';

  @override
  String get legacyUi8d00c06a55 =>
      'Aktivitet, køretøjshændelse og telemetri logs';

  @override
  String get legacyUi61cc55aa04 => 'Tilføj';

  @override
  String get legacyUiee01d7c402 => 'Tilføj en ny administrator';

  @override
  String get legacyUib9b1e23f27 => 'Tilføj en ny bruger';

  @override
  String get legacyUif2f8674f8a => 'Tilføj et nyt køretøj';

  @override
  String get legacyUi23a75918ab => 'Adoption og vækst';

  @override
  String get legacyUi80643ec204 => 'Avanceret rengøring';

  @override
  String get legacyUicf963e5241 => 'Avancerede filtre';

  @override
  String get legacyUi3aea7b29d9 =>
      'Avancerede rapporteringsfunktioner findes ikke i den offentlige demo. Log ind med en OpenVTS konto for at køre, side, visualisere og eksportere flåderapporter.';

  @override
  String get legacyUi056677c12f => 'Advarsel om alvorlighed';

  @override
  String get legacyUif89ae580e8 => 'Alle skuespillere';

  @override
  String get legacyUiaeae2d71be => 'Alle advarsler';

  @override
  String get legacyUic0e8e58c1a => 'Alle kilder';

  @override
  String get legacyUic1cbbe0c5d => 'Tilladte afvigelser';

  @override
  String get legacyUi826499f6b1 => 'Årsdækning og kundeservice er adskilt.';

  @override
  String get legacyUi40e69b5db3 => 'tildelt køretøj';

  @override
  String get legacyUi6771ade6e8 => 'Vedhæftede filer';

  @override
  String get legacyUi52b258c824 =>
      'Beskriv kort problemet og vedhæft filer, hvis det er nødvendigt.';

  @override
  String get legacyUi2f3b5c55bc => 'Browse';

  @override
  String get legacyUi00189ab9b2 => 'CSV templer';

  @override
  String get legacyUi19db82215d =>
      'Skift dit password for at sikre adgang til din konto.';

  @override
  String get legacyUi3f657f29e6 => 'Vælg et nyt password';

  @override
  String get legacyUicbd1538094 =>
      'Vælg, hvordan køretøjsalarmer, overspeed events og geofence events når dig.';

  @override
  String get legacyUic7cd13c042 =>
      'Vælg de sider og rapporter, der er tilgængelige for denne bruger. Ændringerne begrænser også den adgang, de kan give til underbrugere.';

  @override
  String get legacyUibe10f5c042 =>
      'Vælg, hvad dette medlem kan se, redigere og slette. Eget gælder for deres poster; Global gælder for hele din konto.';

  @override
  String get legacyUi7834f4a6f4 =>
      'Vælg, hvor advarsler leveres til denne meddelelsesgruppe.';

  @override
  String get legacyUic23350ccde => 'Kommando detaljer';

  @override
  String get legacyUib2c253ba1c =>
      'Udfyld afsnitene nedenfor. Obligatoriske felter er markeret med en asterisk (*).';

  @override
  String get legacyUia2b4ac96b2 =>
      'Afslutter rejser efter servicedato. De kommende opgaver er tilgængelige i Trips.';

  @override
  String get legacyUib3feb31fcb => 'Konfigurer din rapport';

  @override
  String get legacyUi878b163022 => 'Bekræft rengøring';

  @override
  String get legacyUi9041d3c666 =>
      'Kontakt din administrator for at tildele køretøjer.';

  @override
  String get legacyUi8e2fc0ffdc =>
      'Opret en kompakt login profil med kontrolleret adgang.';

  @override
  String get legacyUi93c1ed632d =>
      'Opret og administrer geofencing, interessepunkter og ruter.';

  @override
  String get legacyUie4781f0bde =>
      'Opbygge og administrere operationelle rute korridorer.';

  @override
  String get legacyUi6571e94148 =>
      'Opret sikre offentlige links til live køretøjspårning.';

  @override
  String get legacyUie09271eeb7 => 'Oprettet ';

  @override
  String get legacyUidb0d2488de => 'Nuværende tildeling';

  @override
  String get legacyUif8ece934c7 => 'Daglige afstande i alt';

  @override
  String get legacyUicb47dca7e3 => 'Daglige samlede for det valgte område';

  @override
  String get legacyUi71d6e89bcc => 'Dag vs nat kørsel';

  @override
  String get legacyUi2f3c38363d => 'Slet POI';

  @override
  String get legacyUi30c6c6352a => 'Slet Geofence';

  @override
  String get legacyUic6f82fca90 => 'Slet Rute';

  @override
  String get legacyUie543c4fd0c => 'Demo workspace • Læs kun';

  @override
  String get legacyUi50dd7fb720 => 'Konfiguration af enheden';

  @override
  String get legacyUi0cf40756a6 => 'Draw og styre operationelle grænser.';

  @override
  String get legacyUi243f6cfeec => 'Kørsel km';

  @override
  String get legacyUie30d463652 =>
      'Detaljer om chaufføren er ikke tilgængelige.';

  @override
  String get legacyUi251b80c58c => 'Email abonnement';

  @override
  String get legacyUibe482973b9 => 'Mulighed SMTP';

  @override
  String get legacyUi21685f000f => 'Afslut denne session på denne enhed.';

  @override
  String get legacyUide4f0c9387 => 'Filtre til begivenheder';

  @override
  String get legacyUi6e74f5ccbd => 'Begivenheder efter type';

  @override
  String get legacyUi74bbe75120 => 'Udløber snart';

  @override
  String get legacyUi8d00705083 => 'Udløbsdato';

  @override
  String get legacyUi0da7bfa1a0 => 'Udløbsdato (valgfrit)';

  @override
  String get legacyUi86baf678e1 => 'Svigtede ruter';

  @override
  String get legacyUi2b1d93a2c6 => 'Filteraktivitetslogger';

  @override
  String get legacyUi9a4184cef3 => 'Filter efter administrator og datoområde.';

  @override
  String get legacyUi96e578211a => 'Filtre';

  @override
  String get legacyUi5360d40661 => 'Flåde OS';

  @override
  String get legacyUi03d25e01e5 => 'Genereret fra søgning';

  @override
  String get legacyUi4d8abbdc5d => 'Generer rapport';

  @override
  String get legacyUie16305f8b0 => 'Generation fejler';

  @override
  String get legacyUid81feb6ae1 => 'Få historie';

  @override
  String get legacyUi6fa6308619 => 'Få besked, når tildelte køretøjer afviger.';

  @override
  String get legacyUi4b6d6a3015 => 'Vigtigt';

  @override
  String get legacyUic5288872fd =>
      'Inaktive ruter forbliver arkiverede, men synlige.';

  @override
  String get legacyUi44caf74675 => 'Inbox er';

  @override
  String get legacyUi3f33f2e865 =>
      'Indsæt den fulde vej, f. eks. http://192.168.1.10:3000/api';

  @override
  String get legacyUi1919090902 => 'Seneste login ';

  @override
  String get legacyUi1c747b4f98 => 'Seneste serveraktiviteter';

  @override
  String get legacyUi9e1bba7129 => 'Seneste periode';

  @override
  String get legacyUi72da77c7b7 =>
      'Live-koordinater er ikke tilgængelige for dette køretøj.';

  @override
  String get legacyUi3e893cdfd5 => 'Ladeapparatstyper og udbydere…';

  @override
  String get legacyUi93fe7c05af => 'Indlæser dokument types…';

  @override
  String get legacyUi75e940ee30 => 'Loading historie';

  @override
  String get legacyUi59c3981787 => 'Lade historie…';

  @override
  String get legacyUibbe4cbd55c => 'Indlæser Profil';

  @override
  String get legacyUica88017dfa => 'Indlæse abonnement status…';

  @override
  String get legacyUid1ccf4c3e4 => 'Indlæser Køretøjer…';

  @override
  String get legacyUif4e14815b1 => 'Login som admin';

  @override
  String get legacyUi353bd1ef01 => 'Logs efter kategori';

  @override
  String get legacyUib2af2f11de => 'Logs efter niveau';

  @override
  String get legacyUi8c97e4f07d =>
      'Administrer drivere og underbrugere, der er knyttet til din flåde.';

  @override
  String get legacyUi41948edc3a =>
      'Administrer drivere, opgaver, dokumenter og aktivitet.';

  @override
  String get legacyUi93b23afae0 =>
      'Styrer vigtige steder og operationelle punkter.';

  @override
  String get legacyUi68669149c0 =>
      'Administrer underbrugere og køretøjsadgang.';

  @override
  String get legacyUi9fcd87c64d => 'Administrer abonnement prissætning planer.';

  @override
  String get legacyUi274ef56d8e =>
      'Administrer transaktioner og forny bilabonnementer';

  @override
  String get legacyUiff92dafaaf =>
      'Administrer brugere, login adgang, kontakter og tildelte køretøjer.';

  @override
  String get legacyUib42578bf99 =>
      'Manuel betaling opdaterer transaktioner og analyser efter vellykket indsendelse.';

  @override
  String get legacyUi421878a774 => 'Kortdata © Google';

  @override
  String get legacyUi2cf55e0f5b => 'Kort detaljer';

  @override
  String get legacyUi9a3aa11de5 => 'Korttype';

  @override
  String get legacyUi09d3670056 => 'Max 10 MB. Blokeret: exe, js, html og htm';

  @override
  String get legacyUife0c6bc7dd => 'Mobil push diagnostik';

  @override
  String get legacyUif6f444180f =>
      'Overvågning af driftstider, afhængigheder og sikker service';

  @override
  String get legacyUi1a63cbf994 => 'Ny link';

  @override
  String get legacyUia40ad15529 => 'Ny supportbillet';

  @override
  String get legacyUi9f2d2d7331 => 'Ingen brugerdokumenttyper konfigureret.';

  @override
  String get legacyUi9ec5ec0752 =>
      'Ingen aktive geofencers – alle geofencers inkluderet.';

  @override
  String get legacyUi0a181de203 =>
      'Ingen administratorer til rådighed. Træk til forfriskning og prøv igen.';

  @override
  String get legacyUi43f32b9b9d => 'Ingen kontaktoplysninger';

  @override
  String get legacyUie55a0728f0 => 'Ingen geofencers til forhåndsvisning';

  @override
  String get legacyUi115fe0fac7 => 'Ingen grupper fundet';

  @override
  String get legacyUida501f43fd => 'Ingen vækstdata endnu.';

  @override
  String get legacyUi454fe267a7 => 'Ingen metadata';

  @override
  String get legacyUi2540cc1f1a => 'Ingen fornyelsesanmodninger.';

  @override
  String get legacyUi7cd1d44b3c => 'Ingen optegnelser fundet.';

  @override
  String get legacyUi658e79f9dc => 'Ingen resultater fundet';

  @override
  String get legacyUif018f94f6e =>
      'Ingen rækker matcher de valgte rapportfiltre.';

  @override
  String get legacyUibddbb17fc4 => 'Ingen udvælgelse = alt';

  @override
  String get legacyUi9aba7bbe44 => 'Ingen udvælgelse = alle geofencers.';

  @override
  String get legacyUifd548f1c32 =>
      'Ingen sensorer konfigureret til dette køretøj';

  @override
  String get legacyUi162d1ddec0 => 'Ingen teamaktivitet fundet.';

  @override
  String get legacyUi8f91f15684 => 'Ingen gyldig GPS placering';

  @override
  String get legacyUi74ac3b3d0d => 'Ingen køretøjer tildelt.';

  @override
  String get legacyUia26d9edac3 => 'Ingen køretøjer tildelt din konto';

  @override
  String get legacyUie4b1dbf423 => 'Ingen Køretøjer fundet';

  @override
  String get legacyUi6eef664840 => 'ingen';

  @override
  String get legacyUif8ae6c8bbe => 'Ikke anerkendt';

  @override
  String get legacyUia92e15bc0a => 'Notifikation præferencer';

  @override
  String get legacyUic71ffe5d22 => 'Anmeldelse af Cooldown';

  @override
  String get legacyUicb88cbc310 => 'Meddel, når bilen forlader ruten';

  @override
  String get legacyUi0049196b0b => 'Nude 10 m';

  @override
  String get legacyUia49d76ddc1 => '1 køretøj';

  @override
  String get legacyUi0080aaa977 => 'Open VTS';

  @override
  String get legacyUi032a6dcfd8 =>
      'Åbn en supportbillet for at gennemgå hele samtalen.';

  @override
  String get legacyUi50f8c47b2b => 'Åbent i navigation';

  @override
  String get legacyUi89202c7fd8 => 'Andre dokumenter';

  @override
  String get legacyUi27b4bf6d1b =>
      'Udgående mail bruger denne server, når den er aktiv.';

  @override
  String get legacyUi619d7adc2c =>
      'Betalingen vil straks blive vist på transaktionslisten.';

  @override
  String get legacyUidc32a816e9 =>
      'Fjern historiske rækker, der er ældre end opbevaringstiden.';

  @override
  String get legacyUic2ff2762ca => 'Vælg Fil';

  @override
  String get legacyUi3585d74456 => 'Bevar den nuværende udløb';

  @override
  String get legacyUia9a96ec019 => 'Primær';

  @override
  String get legacyUi668c4636aa => 'Bevis for levering';

  @override
  String get legacyUif702b26481 => 'Ranking af transaktionstælling';

  @override
  String get legacyUid03c65244f => 'Omregn fra plan';

  @override
  String get legacyUi72d5617f3f => 'Nylige aktiviteter';

  @override
  String get legacyUi255e5788a2 => 'Gendannelse af din konto';

  @override
  String get legacyUi505dddc915 => 'Opdaterer';

  @override
  String get legacyUi54dd5046d0 =>
      'Refreshing vil erstatte dine nuværende ubesvarede meddelelsesredigering med de nyeste serverindstillinger.';

  @override
  String get legacyUi199ed09ba9 => 'Rapport om adgang';

  @override
  String get legacyUibd7b4f006d => 'Rapporter et emne';

  @override
  String get legacyUi8115c55b47 => 'Rapporter er begrænset i demo-tilstand';

  @override
  String get legacyUi6b5890ba0b =>
      'Anmod og bekræft OTP for at verificere e-mail og WhatsApp nummer.';

  @override
  String get legacyUif7194e6a0d => 'Anmodninger';

  @override
  String get legacyUif25bbab45d => 'Indtægtsprognoser';

  @override
  String get legacyUiec40affa3e => 'Indkomststrend';

  @override
  String get legacyUic53c3605a0 =>
      'Gennemgang af kundefornyelsesanmodninger. Bekræft kun faktiske betalinger modtaget uden for appen.';

  @override
  String get legacyUiffbfe1e822 => 'Vejen stopper';

  @override
  String get legacyUi50eec1a359 => 'Run resultat';

  @override
  String get legacyUi339225895f =>
      'Rydning sletter data permanent. Altid forudse først.';

  @override
  String get legacyUifee1dff0c6 => 'Løb vs stoppede';

  @override
  String get legacyUi0fb59422f6 => 'Samler';

  @override
  String get legacyUide6472b8d3 => 'Vælg datointerval';

  @override
  String get legacyUia35cfe395a => 'Udvælg gruppe';

  @override
  String get legacyUi2564e1a2c5 => 'Vælg sensorer';

  @override
  String get legacyUifea7a520f3 => 'Vælg køretøj';

  @override
  String get legacyUi70037936c0 => 'Vælg en henvendelse';

  @override
  String get legacyUieeaf903bb8 => 'Vælg et køretøj først';

  @override
  String get legacyUiad7a8a1750 =>
      'Vælg en administrator, beskriv problemet og vedhæft filer, hvis det er nødvendigt.';

  @override
  String get legacyUi9bb7b69035 => 'Vælg mindst én stat';

  @override
  String get legacyUifcfe92e583 => 'Vælg dashboard';

  @override
  String get legacyUif9f50c1c30 =>
      'Vælg køretøjer, datoer og filtre, og generér for at se resultaterne.';

  @override
  String get legacyUi0e40d8b0bf => 'Udvalgte køretøjer';

  @override
  String get legacyUi43e146fb62 => 'Server Sundhed Overvågning';

  @override
  String get legacyUi644899c565 =>
      'Service expiry controls live tracking. Kontakt din administrator for fornyelse. En fornyelsesanmodning udvider ikke tjenesten, indtil betalingen er bekræftet.';

  @override
  String get legacyUi5cbd584046 => 'Tjenesterne';

  @override
  String get legacyUi758d7f7281 => 'Set aktiv';

  @override
  String get legacyUi7c9275ee4b => 'Set inaktiv';

  @override
  String get legacyUiddbe3ed1a3 => 'Sæt custom expiry';

  @override
  String get legacyUi7b53693e94 => 'Del trail til venstre';

  @override
  String get legacyUidc1649a16c => 'Log ud';

  @override
  String get legacyUi2f32be1dc7 => 'Underskrift';

  @override
  String get legacyUi51070e69d1 => 'Hjemmeside billede';

  @override
  String get legacyUi93773568cf => 'Hastighedsgrænse';

  @override
  String get legacyUicb672694bb => 'Statens filter';

  @override
  String get legacyUi511404ce3b => 'Status fordeling';

  @override
  String get legacyUie54e98e0cb => 'Stoppe';

  @override
  String get legacyUie48d04b2b6 =>
      'Stop Frontend/Backend/Listener kan låse dig ud af applikationen. Denne side tillader Start og Genstart for disse tjenester, men Stop er deaktiveret.';

  @override
  String get legacyUi16b45ef102 => 'Succes, ventet og mislykket deling';

  @override
  String get legacyUi12b71c3e0f => 'Oversigt';

  @override
  String get legacyUied9177cab1 => 'Systemmetriske systemer';

  @override
  String get legacyUie20a879f45 =>
      'Tryk på for at redigere Geofence-meddelelser';

  @override
  String get legacyUiac8b906fca => 'Målkøretøjet';

  @override
  String get legacyUib644561145 => 'Telemetri Log';

  @override
  String get legacyUi7840676a23 => 'Telemetri log';

  @override
  String get legacyUi4ee3736ca6 =>
      'Denne handling kan ikke afskaffes. Føreren og relaterede opgaver fjernes.';

  @override
  String get legacyUi3575c0aec8 =>
      'Denne handling fjerner permanent underbrugeren og tilbagekalder køretøjets adgang. Dette kan ikke afvises.';

  @override
  String get legacyUi7f3d98b829 =>
      'Denne link kan ikke slettes, fordi dens id mangler.';

  @override
  String get legacyUi4e81e87c37 =>
      'Dette sletter permanent data, der er ældre end opbevaringstiden. Den kan ikke afvises.';

  @override
  String get legacyUid8b029df5c =>
      'Denne offentlige tracking link vil stoppe med at fungere straks. Denne handling kan ikke afskaffes.';

  @override
  String get legacyUida735ce16c =>
      'Denne rapport er ikke tilgængelig for din konto.';

  @override
  String get legacyUidf3e8a5fdd =>
      'Denne billet er lukket eller løst. Svarene er handicappet.';

  @override
  String get legacyUif9c732c3c6 =>
      'Denne billet er lukket. Svar kan genåbnes eller flyttes til In Progress baseret på backendadfærd.';

  @override
  String get legacyUif3a8370f38 => 'Samlet indkomst';

  @override
  String get legacyUie273941b29 => 'Samlet antal valutaer';

  @override
  String get legacyUiaa7d3d7dd9 => 'Transaktionshistorie';

  @override
  String get legacyUib174443b0e => 'Transaktioner og indtægter';

  @override
  String get legacyUi9dda9aa776 => 'Trip af';

  @override
  String get legacyUic948ed8076 => 'Trip bevis';

  @override
  String get legacyUid67a44f68d =>
      'Prøv at justere dine filtre eller datoområde.';

  @override
  String get legacyUi078f02fe7b => 'Kan ikke indlæse dokumenter';

  @override
  String get legacyUi3b37311cd6 => 'Kan ikke lade historie';

  @override
  String get legacyUicaa5bd27e5 => 'Kan ikke indlæse logs';

  @override
  String get legacyUi92078d350e => 'Kan ikke betale for betaling';

  @override
  String get legacyUi5db77ece1a => 'Kan ikke indlæse profil';

  @override
  String get legacyUi081863e321 => 'Kan ikke købe billetter';

  @override
  String get legacyUi11f14b7638 =>
      'Opdater virksomhedens identitet og sociale links.';

  @override
  String get legacyUieb58c61a89 =>
      'Opdatering af personlige og adresse detaljer. Ændringer gemmes kun, når du bekræfter.';

  @override
  String get legacyUid19cf73ae1 => 'Opdateret ';

  @override
  String get legacyUi9db8e8ec0b =>
      'Brug listen over køretøjer på live-kortet, og vælg derefter stoptrin og dato tid.';

  @override
  String get legacyUid337d1a0d6 => 'Variable forhåndsvisning';

  @override
  String get legacyUi63dfad55e0 => 'Køretøjsinformation';

  @override
  String get legacyUi7f4567c8c2 => 'Køretøjets live status';

  @override
  String get legacyUiceedc505bd => 'Køretøjsstatus';

  @override
  String get legacyUi1f41948d84 => 'Køretøjets begivenhed';

  @override
  String get legacyUid3aee04e65 => 'Køretøjets Geofence Matrix';

  @override
  String get legacyUiefd8355920 => 'Vis alle';

  @override
  String get legacyUi50ad3280e1 => 'Se køretøjet';

  @override
  String get legacyUi2c3c7c93f8 =>
      'Se betalinger, kreditter, debiteringer og faktureringsoptegnelser.';

  @override
  String get legacyUi7d9ff4f0de => 'synlighed';

  @override
  String get legacyUi79c6a6033a => 'Synliggør admin';

  @override
  String get legacyUied0069155f => 'Synlig for brugeren';

  @override
  String get legacyUia56d85fb20 =>
      'Webbrowsere kræver, at serveren tillader krydsoprindelsesforespørgsler (CORS). Hvis login fejler med en forbindelse fejl, skal du aktivere CORS på din server.';

  @override
  String get legacyUi4dd079044f => 'Hele rejsen';

  @override
  String get legacyUi4515b6c7b7 => 'Din dag';

  @override
  String get legacyUi50f19ac0b4 =>
      'Dine dokumenter og dokumenter, der deles af din flåde manager.';

  @override
  String get legacyUi4e697d55ce => 'dine transaktioner med softwareejeren.';

  @override
  String get legacyUi678830983a => '— payload truncated til display —';

  @override
  String legacyUi1e22f79cd9(Object value1) {
    return 'Læser $value1';
  }

  @override
  String legacyUi57fdb35e30(Object value1) {
    return '$value1 ikke tilgængelig';
  }

  @override
  String legacyUi1fd3e5084a(Object value1) {
    return '$value1 blev fundet';
  }

  @override
  String get legacyUie16f97dcfd => 'Klar historie';

  @override
  String legacyUiabd4cd39b9(Object value1) {
    return '$value1 point på';
  }

  @override
  String legacyUi90eaac7e8b(Object value1) {
    return '$value1 afslutninger';
  }

  @override
  String legacyUi865d65baea(Object value1) {
    return '$value1 udskydning';
  }

  @override
  String legacyUi7326be7e87(Object value1, Object value2) {
    return '$value1 $value2 max';
  }

  @override
  String legacyUi5fd7f54937(Object value1, Object value2) {
    return '$value1 $value2 afv';
  }

  @override
  String legacyUi5f2ee53a4c(Object value1) {
    return '$value1 løb';
  }

  @override
  String legacyUi5c24a04874(Object value1) {
    return '$value1 afslutter';
  }

  @override
  String legacyUi2b4b82c8bb(Object value1) {
    return 'Varighed: $value1';
  }

  @override
  String legacyUi27a82a7136(Object value1) {
    return '$value1 kørsel';
  }

  @override
  String legacyUi92edf7854b(Object value1) {
    return '${value1}Køretøjer';
  }

  @override
  String get legacyUi5d12bd5355 => 'Afspil';

  @override
  String get legacyUi4e39567064 => 'Bemærkninger (valgfrit)';

  @override
  String get legacyUi932fc13e7f => 'Titel (valgfrit) af';

  @override
  String legacyUi2c904359f5(Object value1) {
    return 'Fil overstiger grænsen for $value1 MB';
  }

  @override
  String legacyUi66db457b99(Object value1) {
    return 'Ikke understøttet format. Tilgængelig: $value1';
  }

  @override
  String get legacyUia7cf7b25a7 => 'Erstatter';

  @override
  String legacyUidf1d5f2730(Object value1) {
    return 'Test e-mail sendt til $value1';
  }

  @override
  String get legacyUi044b852f30 => 'Vis password';

  @override
  String get legacyUie40123b4e7 => 'Skjul dit password';

  @override
  String get legacyUi82f47c3d4d => 'E-mail bekræftet';

  @override
  String get legacyUib1a273086c => 'WhatsApp er bekræftet';

  @override
  String legacyUi908e5c8ce5(Object value1) {
    return 'Udgivet af $value1';
  }

  @override
  String get legacyUi33ce417454 => 'Indlæser…';

  @override
  String get legacyUi71ae0ec96e => 'Det lykkedes ikke at indlæse - retry';

  @override
  String get legacyUi67c4d0506a => 'Ikke anvendelig';

  @override
  String get legacyUia0b1fb2afb => 'Bekræft password';

  @override
  String get legacyUie2196c3942 => 'Skjul bekræftelse af password';

  @override
  String get legacyUi7c073937c6 => 'OTP send til din mail';

  @override
  String get legacyUi8532209c49 => 'OTP sendes via WhatsApp';

  @override
  String get legacyUi0d455a4e26 => 'Tjek e-mailen';

  @override
  String get legacyUi9cb68a6dd3 => 'Tjek WhatsApp';

  @override
  String legacyUi8cf58d99c1(Object value1) {
    return 'Fra: $value1';
  }

  @override
  String legacyUif41a1a65a6(Object value1) {
    return 'Til: $value1';
  }

  @override
  String legacyUia801634da8(Object value1) {
    return '$value1 slettet.';
  }

  @override
  String legacyUi73f15343e6(Object value1) {
    return 'Jeg har skrevet under på $value1.';
  }

  @override
  String get legacyUi48138f08cd => 'Deaktiver administrator';

  @override
  String get legacyUif9494a277e => 'Aktivér administrator';

  @override
  String get legacyUi13a84a7390 => 'Administrator aktiveret';

  @override
  String get legacyUi8181bbb7c7 => 'Administrator er deaktiveret.';

  @override
  String get legacyUid65ded9428 => 'Deaktivér';

  @override
  String get legacyUi92ef08325a => 'Aktivér';

  @override
  String get legacyUiacfd05ab80 => 'E-mail ikke verificeret';

  @override
  String get legacyUi23c9dd8809 =>
      'Kan ikke køre med lastbiler. Tilbagetrækning .';

  @override
  String legacyUib089c07088(Object value1) {
    return 'GMT $value1';
  }

  @override
  String legacyUi73585fdb6f(Object value1) {
    return 'Tilføj $value1';
  }

  @override
  String get legacyUi410bebb5ea =>
      'Kan ikke indlæse dokumenter. Tilbagetrækning .';

  @override
  String get legacyUi7f10270c45 =>
      'Kan ikke indlæse dokumenttyper. Tilbagetrækning .';

  @override
  String get legacyUid4c2792a72 => 'Skjulte';

  @override
  String get legacyUi1b7cd8a9bf => 'Dokument opdateret.';

  @override
  String get legacyUi895a77b095 => 'Dokument uploadet.';

  @override
  String get legacyUief6604a13d => 'Rediger Dokument';

  @override
  String get legacyUif6769b696e => 'Kreditterne er tilføjet.';

  @override
  String get legacyUib16dd3b790 => 'Kreditterne er fratrukket.';

  @override
  String get legacyUie890b12b34 => 'Ingen transaktioner matcher dine filtre';

  @override
  String get legacyUib71113c83a =>
      'Der blev ikke fundet nogen betalinger for denne admin. Prøv at rense filteret.';

  @override
  String get legacyUi472af48c6d =>
      'Du skal lave en manuel betaling for at komme i gang.';

  @override
  String legacyUi46f7e02bd0(Object value1) {
    return '$value1 udgivelser';
  }

  @override
  String legacyUi70d9eead51(Object value1) {
    return 'Emnet skal være $value1 tegn eller mindre.';
  }

  @override
  String legacyUifee6584f1b(Object value1) {
    return 'Beskrivelse skal være $value1 tegn eller mindre.';
  }

  @override
  String legacyUi830e676993(Object value1) {
    return 'Du kan oplade op til $value1 filer.';
  }

  @override
  String legacyUi4e5f407ec5(Object value1) {
    return 'Blokeret fil fjernet: $value1';
  }

  @override
  String legacyUib5d0b873d0(Object value1) {
    return 'Filer fjernet uden støtte: $value1';
  }

  @override
  String legacyUid1740cec1d(Object value1) {
    return 'Fil over 5 MB: $value1';
  }

  @override
  String legacyUie33e0ec27a(Object value1) {
    return 'Svaret skal være $value1 tegn eller mindre.';
  }

  @override
  String legacyUid9e484645b(Object value1) {
    return 'Billetstatus er nu $value1.';
  }

  @override
  String legacyUiebbf66ef0e(Object value1, Object value2) {
    return 'Fra: $value1$value2';
  }

  @override
  String legacyUi94cf932307(Object value1) {
    return 'Skabt $value1';
  }

  @override
  String legacyUib5ae5701b9(Object value1) {
    return 'Opdateret $value1';
  }

  @override
  String legacyUi1a150ff203(Object value1) {
    return 'Slut $value1';
  }

  @override
  String get legacyUiec6952e09b => 'Opdatering af';

  @override
  String legacyUi190040d9d3(Object value1) {
    return 'Nogle filer er over 5 MB og blev fjernet$value1.';
  }

  @override
  String legacyUi2a432bdd06(Object value1) {
    return 'Lokal agent: $value1';
  }

  @override
  String get legacyUi3adb8e50db => 'Opret et teammedlem til at komme i gang.';

  @override
  String legacyUiabad5c010f(Object value1) {
    return '$value1 Tilladelser';
  }

  @override
  String get legacyUifb91e24fa5 => 'Opdater';

  @override
  String get legacyUia9d4f0d3b6 => 'Kan ikke opdatere tilladelser';

  @override
  String get legacyUi918bffea2f => 'Vis nuværende password';

  @override
  String get legacyUifa0245c379 => 'Skjul det aktuelle password';

  @override
  String get legacyUi9a569782b5 => 'Vis nyt password';

  @override
  String get legacyUiaa10918381 => 'Skjul nyt password';

  @override
  String get legacyUi39b0c83afa => 'Nyhedsbrev bekræfter nyt password';

  @override
  String get legacyUiea6f8ea221 => 'Hide bekræft nyt password';

  @override
  String legacyUie30362677c(Object value1) {
    return '$value1 registrerede';
  }

  @override
  String legacyUi060250e9ba(Object value1) {
    return '$value1 udgivelser';
  }

  @override
  String get legacyUi53e337d44c => 'Gem plan';

  @override
  String get legacyUi4fc636d1bb => 'Plan opdateret på.';

  @override
  String get legacyUidc5a367e83 => 'Plan skabt af.';

  @override
  String get legacyUi2325fc9152 => 'Ingen køretøjsmodeller tilgængelige';

  @override
  String get legacyUi4e4664e8e9 => 'Vælg Køretøjstype';

  @override
  String get legacyUi37282b63dd => 'Indlæser brugere…';

  @override
  String get legacyUide2b4561e4 => 'Kunne ikke indlæse brugere';

  @override
  String get legacyUif1b918acaf => 'Opret eller vælg primær bruger';

  @override
  String get legacyUic96ec8c8a6 => 'Ingen udstyr tilgængelige';

  @override
  String get legacyUieeed87c94b => 'GPS udstyr';

  @override
  String get legacyUie5a3dc6c41 => 'Ingen planer tilgængelige';

  @override
  String get legacyUi509d83b55f => 'Vælg prisplan';

  @override
  String legacyUi91c69c8c0d(Object value1) {
    return 'Bilen \"$value1\" er skabt af.';
  }

  @override
  String get legacyUi048e2d12ad => 'Bilen er deaktiveret.';

  @override
  String get legacyUib042915cc0 => 'Bilen er aktiveret.';

  @override
  String get legacyUi3741f56c60 => 'Skab en sensor';

  @override
  String get legacyUi996e719712 => 'Sikkerhedssensor';

  @override
  String get legacyUiaa9bf6a127 => 'Tjenesten kunne ikke opdateres';

  @override
  String legacyUif17fe09e18(Object value1) {
    return '$value1 årlig dækning fornyet';
  }

  @override
  String get legacyUid55d13471f => 'Årlig fornyelse mislykkedes';

  @override
  String get legacyUi2caa5892b7 => 'Stemmerstatusen…';

  @override
  String get legacyUid56ae084ba => 'Rediger Dokument';

  @override
  String get legacyUi47396c4fcf => 'Skab en driver til at komme i gang.';

  @override
  String get legacyUie4c5584c2a => 'Bilisten er aktiveret.';

  @override
  String get legacyUi255f9b5d50 => 'Bilisten er deaktiveret.';

  @override
  String legacyUi2c5ad08780(Object value1) {
    return 'Eksempel: $value1';
  }

  @override
  String get legacyUifc3606d535 => 'Deaktiverer chauffør';

  @override
  String get legacyUic82a768102 => 'Aktiviserer chaufføren';

  @override
  String legacyUi3c2dd46009(Object value1) {
    return '$value1 (nuværende)';
  }

  @override
  String get legacyUi9e9d25ea74 => 'Vælg land først';

  @override
  String get legacyUi789073b300 => 'Vælg stat først';

  @override
  String get legacyUie0c7a349f8 => 'Fjern alle filtre';

  @override
  String get legacyUi30a4c62f4d => 'Vælg alle filtre';

  @override
  String get legacyUi303e32bfd9 => 'Betaling bekræftet og service fornyet';

  @override
  String get legacyUiad3c7489f5 => 'Fornyelse af ansøgning annulleret';

  @override
  String get legacyUi91027c0a9a => 'Ansøgningen kunne ikke opdateres';

  @override
  String get legacyUi3fb82cbe4b => 'Søg efter brugerbilletter';

  @override
  String get legacyUi3263ab8929 => 'Søg efter mine billetter';

  @override
  String get legacyUi24cae41f13 => 'Brugeren er aktiveret.';

  @override
  String get legacyUi48d348ab09 => 'Brugeren er deaktiveret.';

  @override
  String legacyUi515200de54(Object value1) {
    return 'Minimum $value1 tegn';
  }

  @override
  String get legacyUiea03fca475 => 'Vælg et land først';

  @override
  String get legacyUi01d9797a19 => 'Ingen stater tilgængelige';

  @override
  String get legacyUic234150a07 => 'Vælg en stat';

  @override
  String get legacyUida9ca145a1 => 'Vælg en stat først';

  @override
  String get legacyUi12fb8b7d21 => 'Ingen byer tilgængelige';

  @override
  String get legacyUia8ab373cf7 => 'Vælg en by';

  @override
  String legacyUi99c1db6636(Object value1) {
    return 'Brugeren \"$value1\" er blevet skabt.';
  }

  @override
  String get legacyUi6ea66e7cf8 => 'Ingen tildelt chauffør';

  @override
  String get legacyUi6b4d2e8347 => 'Ingen drivere matcher din søgning';

  @override
  String legacyUic7a9755928(Object value1) {
    return 'Licens $value1';
  }

  @override
  String get legacyUi530530a405 => 'Ingen tilgængelige chauffører';

  @override
  String legacyUied9f265a0a(Object value1) {
    return 'Søg $value1…';
  }

  @override
  String get legacyUia269afc99c => 'Ingen henvendelser fundet';

  @override
  String get legacyUifd0ab9a284 => 'Ingen billetter matcher din søgning';

  @override
  String legacyUic93cd16b9b(Object value1) {
    return 'Sidste $value1';
  }

  @override
  String legacyUib68af38cf0(Object value1) {
    return 'Billetten er nu $value1.';
  }

  @override
  String get legacyUi9ddc709693 => 'Deaktiverer brugeren';

  @override
  String get legacyUiaebaaf50f8 => 'Aktivér brugeren';

  @override
  String get legacyUi8ed321fdf0 => 'Kan ikke gemme tilladelser';

  @override
  String get legacyUi51c4b07667 => 'Ingen køretøjer matcher din søgning';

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
    return 'Udløbet $value1';
  }

  @override
  String get legacyUif0dc6b09f8 => 'Ingen tilgængelige køretøjer';

  @override
  String get legacyUi39d436aaba => 'Ikke udløbet';

  @override
  String get legacyUic15c47e4c9 => 'Søg IMEI, enheds type, SIM nummer…';

  @override
  String get legacyUibc139b1c14 => 'Søg SIM, IMSI, ICCID, leverandør…';

  @override
  String get legacyUiaa729739dd => 'Ingen udstyr fundet';

  @override
  String get legacyUi679d782d32 => 'SIM kort fundet';

  @override
  String get legacyUi613b9215a5 => 'Tilføj inventory for at komme i gang.';

  @override
  String get legacyUi9f91b0dc33 => 'Indlæser enhedstyper…';

  @override
  String legacyUi9ba6bfee17(Object value1) {
    return 'Brug af sikkerhedsforstyrrelser. $value1';
  }

  @override
  String get legacyUi2919b3cdf5 => 'Email afhænger';

  @override
  String get legacyUidfd4099c87 => 'WhatsApp er i gang';

  @override
  String legacyUif0dd87cef8(Object value1) {
    return 'Skift til $value1 tab';
  }

  @override
  String legacyUi364cdce6f9(Object value1) {
    return '$value1 kreditter';
  }

  @override
  String get legacyUi070e328ec8 => 'Upload…';

  @override
  String get legacyUie8d33553f6 => 'Ændre Avatar';

  @override
  String legacyUi56b3825e50(Object value1) {
    return 'Anvendelse af præfiks $value1';
  }

  @override
  String get legacyUi28e40daab7 => 'Sendt tilbage…';

  @override
  String get legacyUib707b694b2 => 'Tilbage OTP';

  @override
  String legacyUia648c7bbe2(Object value1) {
    return '$value1 Pædagoger';
  }

  @override
  String get legacyUidd1242a8fc => 'Underskrevet';

  @override
  String get legacyUibbf5d78203 => 'Ikke underskrevet';

  @override
  String get legacyUi0e42454279 => 'alle køretøjer';

  @override
  String get legacyUi12e7d6beac => 'Ukendt kilde';

  @override
  String get legacyUifb2269d326 =>
      'Ingen operationelle køretøjer til rådighed.';

  @override
  String get legacyUi9dd705b078 => 'Ingen køretøjer tilgængelig';

  @override
  String legacyUi8879fce2e7(Object value1, Object value2) {
    return '$value1 blokerede køretøjer$value2 udelukket.';
  }

  @override
  String legacyUif039d146e6(Object value1) {
    return '$value1 tildelt køretøjer';
  }

  @override
  String get legacyUi02b460b2cf => 'Ingen matchende køretøjer';

  @override
  String get legacyUi537da7f70e =>
      'Alle biler er allerede tildelt denne underbruger.';

  @override
  String get legacyUif614a2e6b5 => 'Prøv en anden søgeforespørgsel.';

  @override
  String get legacyUi28516f977e => 'Under bruger deaktiveret.';

  @override
  String get legacyUi7841e93192 => 'Under bruger aktiveret.';

  @override
  String get legacyUi87e328dc94 => 'Ryd søg';

  @override
  String get legacyUi72556ffa55 => 'Synlig for chaufføren';

  @override
  String get legacyUi355f129929 => 'Skjulte fra chaufføren';

  @override
  String get legacyUib68e795ff9 => 'Skift køretøj';

  @override
  String get legacyUi0cb329674a => 'Synlig i brugerdokumenter';

  @override
  String get legacyUi7ab98ca9b9 => 'Skjult fra brugerdokumenter';

  @override
  String get legacyUi5f22178640 => 'Bilisterne kan se dette dokument';

  @override
  String get legacyUiaf7ad5ad5c => 'Bilister kan ikke se dette dokument';

  @override
  String get legacyUib544cc3e95 => 'Ingen udstationerede køretøjer';

  @override
  String get legacyUidf10a27148 => 'Alle køretøjer er allerede tildelt.';

  @override
  String get legacyUic3763af773 => 'Ikke opdateret';

  @override
  String get legacyUia1f5a8dbd3 => 'Ingen sensorer fundet';

  @override
  String get legacyUi6a3625800c =>
      'Der er ikke konfigureret sensorer til dette køretøj.';

  @override
  String get legacyUi5fdd1b0855 => 'Sensorindstillinger';

  @override
  String get legacyUi2524c34a0d => 'Ny sensor';

  @override
  String get legacyUiae7e887517 => 'Gemmer…';

  @override
  String get legacyUi126eda8b21 => 'Kører…';

  @override
  String get legacyUi7745774c38 => 'Sensor er skabt.';

  @override
  String get legacyUi2a367dafb5 => 'Sensoren er opdateret.';

  @override
  String get legacyUi4abc320492 => 'Ladeopladning Config';

  @override
  String get legacyUic0ae8f6ea8 => 'Redde';

  @override
  String get legacyUif352418f58 => 'Indlæser types…';

  @override
  String get legacyUi82385d8917 => 'Indlæser tidszoner…';

  @override
  String get legacyUi22e6340f2c => 'Vælg tidszone';

  @override
  String get legacyUicc4889261c => 'Reload historie';

  @override
  String get legacyUi9e8a1c5b7b => 'Indlæser Sensorer…';

  @override
  String legacyUic0a743750e(Object value1) {
    return '$value1 udvælgelsesområde';
  }

  @override
  String legacyUi26362a69a0(Object value1) {
    return 'Løbet: $value1';
  }

  @override
  String legacyUicbbef93382(Object value1) {
    return 'Stoppede: $value1';
  }

  @override
  String legacyUic1d252d58b(Object value1) {
    return '$value1 - Overhastighed';
  }

  @override
  String legacyUidf3ab0c2d9(Object value1) {
    return 'Dag: $value1';
  }

  @override
  String legacyUi20076143b6(Object value1) {
    return 'Natteliv: $value1';
  }

  @override
  String legacyUie296339b1e(Object value1, Object value2) {
    return '$value1 træk$value2';
  }

  @override
  String legacyUib4c5c14ddb(Object value1) {
    return 'Max $value1 km/h';
  }

  @override
  String legacyUi491fa657c5(Object value1, Object value2) {
    return '$value1: $value2 km';
  }

  @override
  String legacyUia6587e8e7b(Object value1) {
    return 'Afstand til køretøj (top $value1)';
  }

  @override
  String legacyUi6eca89289b(Object value1) {
    return '$value1 km/h';
  }

  @override
  String legacyUib9a5d6824c(Object value1, Object value2) {
    return 'Geofence $value1 til $value2';
  }

  @override
  String legacyUi4d24bcb058(Object value1, Object value2) {
    return 'Overspejlet grænse ($value1) for $value2';
  }

  @override
  String get legacyUi56a2285c5b => 'Gemmer…';

  @override
  String legacyUia1f38b12bb(Object value1) {
    return '$value1 Tønder';
  }

  @override
  String legacyUic3b516d33c(Object value1) {
    return '$value1 Geoforestillinger';
  }

  @override
  String get legacyUi010f99630a => 'Edit Track Link tilgængelig';

  @override
  String get legacyUibb53b1c483 => 'Ny trailer link';

  @override
  String legacyUi9287b718c6(Object value1) {
    return '${value1}Valgt';
  }

  @override
  String get legacyUib948ff19e4 => 'Unlock Square afspærring';

  @override
  String get legacyUi85a3ef0c3f => 'Lock Square -pladsen';

  @override
  String get legacyUi9dd7a6b201 => 'Skab geofence';

  @override
  String get legacyUidccb573a71 => 'Træk ruten';

  @override
  String legacyUi4c91961249(Object value1) {
    return '$value1 Røgen op';
  }

  @override
  String legacyUi0ff9c73519(Object value1) {
    return '$value1 Gyldig';
  }

  @override
  String legacyUifa7ec0ed62(Object value1) {
    return '$value1 Udelukkende';
  }

  @override
  String legacyUi1483db1240(Object value1) {
    return '$value1 Ok til dig';
  }

  @override
  String legacyUi2c661fac7f(Object value1) {
    return '${value1}Mislykket';
  }

  @override
  String get legacyUi7e613c0b85 => 'Sted POI';

  @override
  String get legacyUi4405592a72 => 'Flyt POI';

  @override
  String get legacyUi91fbb41bfb => 'Brug denne placering';

  @override
  String get legacyUif05f282071 => 'Tap kort til placering POI';

  @override
  String get legacyUie8f485c68a => 'Prøv at justere filtre eller datoområde.';

  @override
  String get legacyUia0c0bb9e85 =>
      'Ingen transaktioner til rådighed i denne periode.';

  @override
  String legacyUid7d6dade2a(Object value1) {
    return 'Succes: $value1';
  }

  @override
  String legacyUi3a0d457cee(Object value1) {
    return 'Afventer: $value1';
  }

  @override
  String legacyUi07d104432b(Object value1) {
    return 'Mislykket: $value1';
  }

  @override
  String get legacyUi3fb75e3bfe => 'Nulstil adgangskode';

  @override
  String get legacyUif99d98e85f => 'Glemt adgangskode';

  @override
  String get legacyUi0d2afda86b => 'Demo workspace åbnet';

  @override
  String get legacyUif06ccf010d => 'Login lykkes';

  @override
  String get legacyUifc45091249 => 'Skift til Light Mode';

  @override
  String get legacyUic29220f958 => 'Skift til mørk mode';

  @override
  String get legacyUi257616b8e4 => 'Ingen læste meddelelser';

  @override
  String get legacyUid2609b6af1 => 'Ingen Notifikationer endnu';

  @override
  String get legacyUi04d956a670 =>
      'Alt er markeret som læst. Nye advarsler vil dukke op her, når de ankommer.';

  @override
  String get legacyUi7fe220bd95 =>
      'Køretøjsalarmer, systembegivenheder og driftsopdateringer vises her.';

  @override
  String get legacyUib2f3a86e84 => 'Alle læsere';

  @override
  String get legacyUicbf6939e9e => 'Markør…';

  @override
  String get legacyUi8958e22c23 => 'Mark Alle læsninger';

  @override
  String legacyUicb9ae54e8a(Object value1, Object value2) {
    return 'Viser $value1 af $value2';
  }

  @override
  String legacyUie5b28b8ae4(Object value1, Object value2) {
    return 'Side$value1 of $value2';
  }

  @override
  String get legacyUic1d317a815 => 'Ingen matchende billetter';

  @override
  String get legacyUiae9e814889 => 'Ingen henvendelser';

  @override
  String get legacyUicc80739f43 =>
      'Prøv et andet søgnings- eller statusfilter.';

  @override
  String get legacyUib1ac2d29f2 =>
      'Opret en billet, og holdet vil følge op her.';

  @override
  String legacyUia6864fdac8(Object value1) {
    return '$value1 Røge';
  }

  @override
  String get legacyUi8f26c6520d => 'Indlæser';

  @override
  String legacyUie7a93c340a(Object value1) {
    return '$value1 begivenheder';
  }

  @override
  String get legacyUia4ab77ad86 => 'OpenVTS begivenheder';

  @override
  String get legacyUif55aae5a86 => 'IMEI ikke tilgængelig';

  @override
  String get legacyUib8eb4a7ee3 => 'Ladning af kommandoer…';

  @override
  String get legacyUif7933da683 => 'Ingen kompatible kommandoer';

  @override
  String get legacyUi4be4430e57 => 'Vælg kommando';

  @override
  String legacyUi70ac5dd63e(Object value1) {
    return 'Tidslinje ($value1)';
  }

  @override
  String legacyUi24d8fbef9d(Object value1, Object value2) {
    return '$value1 ${value2}x';
  }

  @override
  String legacyUibde2a7e880(Object value1, Object value2, Object value3) {
    return 'Side $value1 af $value2 · $value3 rejser';
  }

  @override
  String legacyUi08343b3fe7(Object value1) {
    return '$value1 resterende';
  }

  @override
  String legacyUi843b148bbc(Object value1) {
    return 'Etablering $value1';
  }

  @override
  String legacyUi46d11990c5(Object value1) {
    return 'Opdateret $value1';
  }

  @override
  String legacyUiecd87f34a4(Object value1) {
    return 'Er det $value1?';
  }

  @override
  String legacyUi666b616488(Object value1) {
    return 'Udløbet $value1';
  }

  @override
  String get legacyUic7ac551ef0 => 'Sletter…';

  @override
  String legacyUi27015ac78b(Object value1, Object value2) {
    return '$value1 ukendte · Seneste $value2 meddelelser';
  }

  @override
  String legacyUi46b0a7d4ca(Object value1, Object value2) {
    return '$value1 / $value2 stop færdig';
  }

  @override
  String get legacyUidc7f2c3785 => 'Dato ikke tilgængelig';

  @override
  String get legacyUib11b062b52 => 'Uddybende artikel Trip Proof';

  @override
  String get legacyUi8f1a9ca44a => 'PDF, JPG, PNG eller WebP · Op til 5.MB';

  @override
  String get legacyUi91df716a6b =>
      'PDF, JPG, PNG, WebP, DOC eller DOCX · Op til 5.MB';

  @override
  String get legacyUid921a79afa => 'Upload…';

  @override
  String legacyUiba9b85b92a(Object value1) {
    return 'Seneste opdatering $value1';
  }

  @override
  String legacyUib9f8dfe265(Object value1) {
    return 'Afstand i dag: $value1';
  }

  @override
  String legacyUif0ea529a1a(Object value1) {
    return '$value1 dage';
  }

  @override
  String legacyUi387c4ee271(Object value1, Object value2) {
    return '$value1 · $value2 dage';
  }

  @override
  String get legacyUideba3e1d0f => 'Dry-run opsummering';

  @override
  String get legacyUia7d0c36803 => 'Sidste rengøring';

  @override
  String legacyUia24243eb0c(Object value1) {
    return 'Bøgerne ($value1)';
  }

  @override
  String get legacyUic74a3012a0 => 'Undersøgelse af status…';

  @override
  String get legacyUie991a76914 => 'Status ukendt';

  @override
  String get legacyUia722bd6476 =>
      'Platformen vokser på tværs af brugere, køretøjer og licenser.';

  @override
  String legacyUi852c487a99(Object value1) {
    return 'Licens Peak $value1';
  }

  @override
  String legacyUic44efcae53(Object value1) {
    return 'Fjern $value1 fra platformen? Denne handling kan ikke afskaffes.';
  }

  @override
  String legacyUicac4f1ac56(Object value1) {
    return '$value1 Admins';
  }

  @override
  String legacyUi68401f3c9e(Object value1, Object value2) {
    return 'Avg $value1 $value2 pr. transaktion';
  }

  @override
  String get legacyUi526698fef7 => 'Kan ikke køle køretøjer.';

  @override
  String legacyUie9b7179dd3(Object value1) {
    return 'Foredrag ($value1)';
  }

  @override
  String get legacyUiefd8314874 => 'Kan ikke opdatere dokumenter.';

  @override
  String get legacyUie214b8a299 => 'Dokument';

  @override
  String legacyUidb4675bc22(Object value1) {
    return 'Balance $value1';
  }

  @override
  String legacyUi16be827cb6(Object value1) {
    return 'Køretøj$value1';
  }

  @override
  String get legacyUibd5caf1601 =>
      'Sporing er blokeret af softwarelicensgrænsen.';

  @override
  String get legacyUid8663517be => 'Sidste kontrol: -';

  @override
  String get legacyUi1be0035c25 => 'Egen';

  @override
  String get legacyUi5f1184f7df => 'Globalt';

  @override
  String get legacyUif5f940cfe2 => 'Spar tilladelser';

  @override
  String legacyUi8a9135d5ad(Object value1) {
    return '$value1% af indsamlede';
  }

  @override
  String legacyUi3b0c54fa00(Object value1) {
    return 'Planlægning $value1';
  }

  @override
  String legacyUi16ff2e7fa9(Object value1) {
    return 'Deltagelse $value1';
  }

  @override
  String legacyUi4956298616(Object value1, Object value2) {
    return '$value1 kørsel · $value2';
  }

  @override
  String legacyUi120d777276(Object value1) {
    return 'Betalt $value1';
  }

  @override
  String legacyUi617d0ebe3d(Object value1, Object value2) {
    return '$value1 af $value2 projekter';
  }

  @override
  String get legacyUi25422daedb => 'Ubetjent køretøj';

  @override
  String legacyUicbbe928bb9(Object value1) {
    return 'Årlig dækning: $value1';
  }

  @override
  String legacyUiec60ebb81f(Object value1) {
    return 'Kundeservice: $value1';
  }

  @override
  String legacyUiced28bc228(Object value1) {
    return 'Regnskabskreditter: $value1';
  }

  @override
  String get legacyUic1a90693df => 'Live Tracking er aktiv';

  @override
  String legacyUi4bdc33e519(Object value1, Object value2) {
    return '$value1 · $value2 dage';
  }

  @override
  String get legacyUi889f282a7d => 'Vælg dato og tid';

  @override
  String get legacyUi83cbbbc297 => 'Gem ændringer i tjenesten';

  @override
  String get legacyUi69feaaf8cd => 'Alle datoer';

  @override
  String get legacyUi0c6c4102d4 => 'valgfri';

  @override
  String legacyUic57882f9c9(Object value1) {
    return 'Status: $value1';
  }

  @override
  String legacyUiae3c1f8817(Object value1) {
    return 'Send denne kommando til $value1?';
  }

  @override
  String legacyUic51f739b4e(Object value1) {
    return 'Tildelte brugere ($value1)';
  }

  @override
  String get legacyUibc7819b34f => 'Ukendt';

  @override
  String legacyUi46aece3259(Object value1) {
    return '$value1 af denne bil.';
  }

  @override
  String legacyUi3d2bb84b75(Object value1, Object value2) {
    return 'Live værdi: $value1 $value2';
  }

  @override
  String legacyUieb3a3daafa(Object value1) {
    return 'Kode: $value1';
  }

  @override
  String legacyUi93aa5178d6(Object value1) {
    return 'Dokumenttype: $value1';
  }

  @override
  String legacyUi0e12da1c5e(Object value1) {
    return 'Arkiv: $value1';
  }

  @override
  String legacyUi3ce1585208(Object value1) {
    return 'Udløb: $value1';
  }

  @override
  String legacyUiaeafae8a12(Object value1) {
    return 'Se mere: $value1';
  }

  @override
  String legacyUi39d7217391(Object value1) {
    return 'Tidsskrift: $value1';
  }

  @override
  String legacyUi4439ddf5a2(Object value1) {
    return 'Oprettet: $value1';
  }

  @override
  String legacyUid5c6adaee3(Object value1) {
    return '$value1 af denne driver.';
  }

  @override
  String get legacyUieb7eb7a819 => 'Vælg fil';

  @override
  String get legacyUi8f8dd8dbd3 => 'Skjult fra admin';

  @override
  String get legacyUi65d06317e9 => 'Admin-brugere kan se dette dokument';

  @override
  String get legacyUic0e9577a75 => 'Kun ejeren kan se';

  @override
  String legacyUi864cf8bc08(Object value1) {
    return 'Tilgængelige egenskaber: $value1';
  }

  @override
  String legacyUi90d40c4249(Object value1) {
    return 'Rød: $value1';
  }

  @override
  String get legacyUia4d06ed284 => 'Køretøjets begivenhed';

  @override
  String legacyUifba61e1a50(Object value1, Object value2, Object value3,
      Object value4, Object value5, Object value6) {
    return '$value1 • $value2 • sendt $value3 • leveret $value4 • retry $value5$value6';
  }

  @override
  String legacyUi9c07a085f8(Object value1, Object value2) {
    return '$value1 af $value2 transaktioner';
  }

  @override
  String legacyUi26b3b5dfb3(Object value1) {
    return '$value1 tilbagetrækninger';
  }

  @override
  String legacyUi05563fda41(Object value1, Object value2, Object value3) {
    return 'Plan: $value1 • $value2 $value3';
  }

  @override
  String legacyUi26400a7353(Object value1, Object value2) {
    return '$value1 biler$value2 valgt';
  }

  @override
  String legacyUi8f4ab245d3(Object value1, Object value2) {
    return 'Bilstørrelse: $value1 $value2';
  }

  @override
  String get legacyUi493de0b548 => 'Citat udløbet';

  @override
  String legacyUi78218dbd5f(Object value1, Object value2, Object value3) {
    return '$value1 · $value2 · $value3 dage';
  }

  @override
  String legacyUi13e7357d18(Object value1) {
    return 'Jeg har fået $value1';
  }

  @override
  String get legacyUi7e72a446c4 => 'Skjul betalingsfiltre';

  @override
  String get legacyUi8f642c1d28 => 'Vis betalingsfiltre';

  @override
  String legacyUi184c3f0cbb(Object value1) {
    return 'Transaktionsnummer: $value1';
  }

  @override
  String legacyUi281961b9ee(Object value1) {
    return 'Antal: $value1';
  }

  @override
  String legacyUib40416c0af(Object value1) {
    return 'Betalingstype: $value1';
  }

  @override
  String legacyUia0d65517a6(Object value1) {
    return 'Betalingsmetode: $value1';
  }

  @override
  String legacyUic2d62e9f71(Object value1) {
    return 'Referencer: $value1';
  }

  @override
  String legacyUib0f627962a(Object value1) {
    return 'Udbyder: $value1';
  }

  @override
  String legacyUie802a1b0a0(Object value1) {
    return 'Udbyder Ref: $value1';
  }

  @override
  String legacyUi2751887374(Object value1) {
    return 'Fra: $value1';
  }

  @override
  String legacyUi250106ee83(Object value1) {
    return 'Til: $value1';
  }

  @override
  String legacyUi5ff8e9357b(Object value1) {
    return 'Indsendt af: $value1';
  }

  @override
  String legacyUi7565bbdff9(Object value1) {
    return 'Køretøj$value1';
  }

  @override
  String legacyUi2b542f8050(Object value1) {
    return 'IMEI: $value1';
  }

  @override
  String legacyUi76e24a00cf(Object value1) {
    return 'Planlægning: $value1';
  }

  @override
  String legacyUi972db7d65e(Object value1) {
    return 'Kode til fejl: $value1';
  }

  @override
  String legacyUif147c11396(Object value1) {
    return 'Forklaring af fejl: $value1';
  }

  @override
  String get legacyUic3146cdbec =>
      'Opret en billet til at starte en supportsamtale.';

  @override
  String legacyUi2cbdc50885(Object value1) {
    return 'Fjern $value1 fra denne administratorkonto?';
  }

  @override
  String legacyUi073ab8a05c(Object value1, Object value2) {
    return '$value1 tildelt - $value2 tilgængelige';
  }

  @override
  String legacyUidcc59f9fcf(Object value1) {
    return 'Vælg $value1';
  }

  @override
  String get legacyUi7a19b6deae => 'Ingen muligheder tilgængelige';

  @override
  String get legacyUif28cfb8eb0 => '1 billet';

  @override
  String legacyUidf08f563b7(Object value1) {
    return 'Valgfrie filer, op til $value1.';
  }

  @override
  String get legacyUi5f2b4010d1 => '1 Betaling';

  @override
  String get legacyUi876081608a => 'Fornyelse - 1 køretøj';

  @override
  String legacyUia034f3f5e5(Object value1) {
    return 'Det samlede antal $value1';
  }

  @override
  String legacyUic07d143675(Object value1) {
    return 'Køretøjer til brug i Danmark ($value1)';
  }

  @override
  String legacyUiff384c8aa4(Object value1) {
    return 'Fjern $value1 fra denne bruger?';
  }

  @override
  String legacyUicb6d241451(Object value1, Object value2) {
    return '$value1 filer - $value2 brugertyper';
  }

  @override
  String get legacyUif63f04564a => 'Lade brugertyper';

  @override
  String get legacyUi74b1d89d85 => 'Vælg en fil';

  @override
  String get legacyUi62783d600b => 'Vises i brugerdokumenter';

  @override
  String get legacyUi38fc177e28 => 'Skjult fra brugeren';

  @override
  String legacyUibce346e856(Object value1, Object value2) {
    return '$value1 brugere$value2';
  }

  @override
  String get legacyUi674b652fca => 'Ændre datoer';

  @override
  String get legacyUi08d0e4f72a => 'Indlæser transaktioner…';

  @override
  String get legacyUib3a56d64d2 => 'Ingen transaktioner matcher disse filtre.';

  @override
  String get legacyUi049ac820da => 'Arbejdet…';

  @override
  String legacyUie783127bc1(Object value1) {
    return 'Tilslut $value1';
  }

  @override
  String legacyUieb587f7802(Object value1) {
    return 'Profil opdateret $value1';
  }

  @override
  String get legacyUi1dfc507715 =>
      'Land- og mobilprefixreferencer er ikke tilgængelige. Du kan stadig redigere manuelt.';

  @override
  String get legacyUia7c1498ab2 => 'Du er tilmeldt profil e-mail meddelelser.';

  @override
  String get legacyUi77653a7db4 =>
      'Tilmeld dig for at modtage profil- og konto-e-mailopdateringer.';

  @override
  String get legacyUid3b8add13e => 'Muligheder ikke tilgængelige.';

  @override
  String legacyUi08b544b680(Object value1) {
    return 'Kørsel $value1';
  }

  @override
  String legacyUi6c783ae69f(Object value1) {
    return 'Viser 10 af $value1 seneste advarsler';
  }

  @override
  String get legacyUi45ef37a941 => 'Ingen besked leveret.';

  @override
  String get legacyUia2ae39a298 => 'Ukendt kanal';

  @override
  String get legacyUiceafde86d6 => 'Sendt ud';

  @override
  String get legacyUi46cefb25e2 => 'Send kommandoen';

  @override
  String legacyUib3d1704245(Object value1) {
    return 'Dagligt vindue: $value1';
  }

  @override
  String legacyUi735f148a9a(Object value1) {
    return 'Type: $value1';
  }

  @override
  String legacyUi828a91effc(Object value1, Object value2, Object value3) {
    return '$value1 af $value2 køretøjer • $value3 udvalgte';
  }

  @override
  String legacyUia0ebdc2307(Object value1, Object value2, Object value3) {
    return '$value1 synlig • $value2/$value3 indlæst';
  }

  @override
  String legacyUi1d483a1343(Object value1) {
    return 'Fjern $value1 fra denne underbruger?';
  }

  @override
  String legacyUi02b84d460d(Object value1) {
    return '$value1 tilgængelige for at give';
  }

  @override
  String get legacyUi65ad788d45 => 'Betalingsmuligheder ikke tilgængelige';

  @override
  String get legacyUi7bb4f2808b =>
      'Sub-bruger kan få adgang til tildelte køretøjer';

  @override
  String get legacyUi26b21a0d91 => 'Brugeren er handicappet';

  @override
  String legacyUibceb1630f0(Object value1, Object value2) {
    return '$value1 filer - $value2 dokumenttyper';
  }

  @override
  String get legacyUi107b9056eb => 'Lastbiler af typen';

  @override
  String legacyUifd7e37cf51(Object value1, Object value2) {
    return '$value1 af $value2 chauffører';
  }

  @override
  String legacyUi14b274c7ae(Object value1, Object value2) {
    return '$value1 af $value2 køretøjer';
  }

  @override
  String legacyUi79a100acf7(Object value1) {
    return '$value1 afskaffelse af.';
  }

  @override
  String legacyUi26875fe2e3(Object value1, Object value2) {
    return '$value1 filer - $value2 køretøjstyper';
  }

  @override
  String legacyUi7970bd3e0b(Object value1) {
    return '$value1 kunne ikke indlæses.';
  }

  @override
  String get legacyUi5eaf2646c3 => 'Lastning af køretøjer';

  @override
  String get legacyUi6ca60537ae => 'Vises i køretøjsdokumenter';

  @override
  String get legacyUi4e3d045a97 => 'Skjulte fra brugere';

  @override
  String get legacyUid3ce77345e => 'Sensorens historie';

  @override
  String legacyUi5aba89cd2f(Object value1) {
    return '$value1 numre af';
  }

  @override
  String get legacyUie86a33f16a => 'Alle geofancer';

  @override
  String legacyUi5321a316d0(Object value1) {
    return 'kilde: $value1';
  }

  @override
  String legacyUifabeb88d9c(Object value1) {
    return '$value1 udvalgt';
  }

  @override
  String legacyUi343ceded71(Object value1) {
    return 'Begivenheder af Geofence (top $value1)';
  }

  @override
  String legacyUide36170209(Object value1) {
    return 'De bedste (top $value1)';
  }

  @override
  String legacyUi019e5212ef(Object value1, Object value2) {
    return '$value1 km/h (grænse $value2)';
  }

  @override
  String legacyUicaae0add4a(Object value1, Object value2) {
    return '$value1 aktive dag$value2';
  }

  @override
  String legacyUi7911e1ad0c(Object value1, Object value2) {
    return '$value1 resultater$value2';
  }

  @override
  String legacyUi15b175bbc9(Object value1) {
    return 'Udgivet i $value1';
  }

  @override
  String legacyUi92a50db48d(Object value1) {
    return '$value1 Eksportrapport';
  }

  @override
  String legacyUida6472ea1a(Object value1) {
    return 'Alle $value1 biler vil blive inkluderet';
  }

  @override
  String get legacyUib0c379b2f8 => 'Vælg en køretøjskategori';

  @override
  String get legacyUi23d6943e8b => 'Udvalgte køretøjer';

  @override
  String legacyUi47b7508acb(Object value1) {
    return 'Tænk på ($value1)';
  }

  @override
  String legacyUid495bed9d8(Object value1) {
    return 'Vælg alle synlige ($value1)';
  }

  @override
  String legacyUi096909f019(Object value1, Object value2) {
    return '$value1 køretøjer$value2';
  }

  @override
  String legacyUie003b8a491(Object value1) {
    return 'Max $value1 dage for denne type rapport';
  }

  @override
  String legacyUif386fe6e70(Object value1) {
    return 'Det er klart ($value1)';
  }

  @override
  String get legacyUi706049c6a9 => 'Vælg en sensor';

  @override
  String legacyUi2841c7f501(Object value1) {
    return 'Der er ingen rapporter fundet for \"$value1\"';
  }

  @override
  String legacyUi8002c1aa36(Object value1) {
    return 'Tidspunktet for brug $value1.';
  }

  @override
  String legacyUieaa190f343(Object value1) {
    return '$value1 udstillet';
  }

  @override
  String legacyUidc179fe07f(Object value1) {
    return 'Hastighedsgrænsen skal være mindst 1 $value1.';
  }

  @override
  String legacyUi11003e8471(Object value1) {
    return '$value1 leveringskanaler';
  }

  @override
  String legacyUidc7454d672(Object value1) {
    return 'Sidste redning $value1';
  }

  @override
  String get legacyUi7968beb979 => 'Kode -';

  @override
  String legacyUi0528ad37c9(Object value1, Object value2) {
    return '$value1 af $value2 links';
  }

  @override
  String get legacyUiac2a036e38 => 'Ingen aktivitet endnu';

  @override
  String legacyUi3a4361ec75(Object value1) {
    return '$value1 vil blive permanent fjernet.';
  }

  @override
  String get legacyUi50a9e13fce => 'Uafhængig geofence';

  @override
  String legacyUi760cb5d683(Object value1, Object value2) {
    return '$value1 punkt $value2';
  }

  @override
  String legacyUifa6e784713(Object value1) {
    return 'Fjern #$value1';
  }

  @override
  String legacyUi27a25269f5(Object value1) {
    return 'Fine-justering af træ ($value1 m)';
  }

  @override
  String get legacyUi39706b5a17 => 'Ikke geometri endnu';

  @override
  String get legacyUi1bf6cb6c45 => 'Geometri klar';

  @override
  String get legacyUi5d437ca98b =>
      'Begivenheder vil udløse for denne geofence.';

  @override
  String get legacyUi6d8b4724c6 => 'Geofence er i stand til at stoppe.';

  @override
  String get legacyUi7e9f5c3026 => 'Du skal tegne mindst 2 punkter på kortet.';

  @override
  String get legacyUi28134edb87 => 'Edit på kortet';

  @override
  String get legacyUi0f873fbc31 => 'Draw på kortet';

  @override
  String legacyUi48f6c8c8ac(Object value1) {
    return '${value1}m2 af';
  }

  @override
  String legacyUicde59da67c(Object value1) {
    return '$value1 minutter';
  }

  @override
  String get legacyUi4bd1e22ea7 => 'Ubetjent vej';

  @override
  String legacyUi198f442dfb(Object value1) {
    return 'Vertex $value1';
  }

  @override
  String legacyUibae08b3767(Object value1, Object value2) {
    return 'Række $value1: $value2';
  }

  @override
  String get legacyUi93039e609d => 'Ikke angivet';

  @override
  String get legacyUid33a96e366 => 'Pick på kortet';

  @override
  String get legacyUiecd575d434 => 'Synlig på live-kort og nærhedsalarmer.';

  @override
  String get legacyUi92a172ce15 => 'Skjult fra advarsler; forbliver på listen.';

  @override
  String get legacyUi8019307fe5 => 'Udenfor POI';

  @override
  String get legacyUid14e0c02a9 => 'Live Tracking tilgængelig';

  @override
  String legacyUic814ea2b6e(Object value1) {
    return 'Start af service: $value1';
  }

  @override
  String legacyUic926abedfd(Object value1) {
    return 'Kundeservice udløber: $value1';
  }

  @override
  String legacyUiae0052da76(Object value1) {
    return 'Leverandør dækning udløber: $value1';
  }

  @override
  String legacyUi633ec01c21(Object value1, Object value2) {
    return '$value1 • $value2 dage';
  }

  @override
  String get legacyUicf765512cc => 'Send…';

  @override
  String get legacyUi50756f98a3 => 'Anmodning om fornyelse';

  @override
  String legacyUid52adacef9(Object value1) {
    return 'Spørgsmål #$value1';
  }

  @override
  String get legacyUicfeb791a76 => 'Udløbet af anmodningen';

  @override
  String legacyUif0d8958371(Object value1, Object value2, Object value3,
      Object value4, Object value5) {
    return '$value1\n$value2 • $value3 dage\n$value4 $value5\n\nDin administrator skal bekræfte betalingen, før tjenesten forlænges.';
  }

  @override
  String get legacyUifdb17036d5 => 'OpenVTS brugere';

  @override
  String legacyUif7e83b3f19(Object value1) {
    return 'Tilbage til standard ($value1)';
  }

  @override
  String legacyUi54e519da7f(Object value1) {
    return 'Fejl: $value1';
  }

  @override
  String get legacyUi7eb29d3565 => 'dato & tid';

  @override
  String get legacyUib1deb07e61 => 'Åbent Geofence';

  @override
  String get legacyUi1dce4bf43b => 'Åbent POI';

  @override
  String get legacyUi4a0d050737 => 'Åbent vej';

  @override
  String get legacyUib6bd42e4e7 => 'I gang';

  @override
  String get legacyUi91edf8aff9 => 'På en rejse';

  @override
  String get legacyUi20c7c5522f => 'Klar til';

  @override
  String get legacyUi0a2b58e839 => 'Ingen tildeling';

  @override
  String get legacyUi6cf3d41f08 => 'Alle tre træk';

  @override
  String get legacyUif7a616a336 => 'Tilgang blokeret';

  @override
  String get legacyUiac7b5dd3a8 => 'Modtager ikke tilgængelig';

  @override
  String get legacyUi936d2e8552 => 'Køretøjsspørgsmål';

  @override
  String get legacyUi51cea59031 => 'Rute spørgsmål';

  @override
  String get legacyUia972b55b1a => 'Beskriv problemet for dispatch.';

  @override
  String get legacyUie0cdc02f99 => '12 timers tid';

  @override
  String get legacyUif910251f7c => '24 timers tid';

  @override
  String get legacyUi34ce147724 => 'Læst til højre';

  @override
  String get legacyUida502a644e => 'Retten til venstre';

  @override
  String get legacyUiec45717e13 => 'Kontakt dispatch for detaljer.';

  @override
  String get legacyUi8a783eb3d6 => 'Udnævnelse er anerkendt.';

  @override
  String get legacyUi00e1e19595 => 'Start af rejsen';

  @override
  String get legacyUi0015b1903d =>
      'Rejser starter normalt med køretøjet telemetri. Brug kun denne manuelle faldback, når turen starter.';

  @override
  String get legacyUib20bd98ae2 => 'Tilføj kommentar';

  @override
  String get legacyUi42477e82cf => 'Kan ikke åbne navigation.';

  @override
  String get legacyUiea0bd6ff3d => 'Komplet stop';

  @override
  String get legacyUi3d93beaa39 => 'Vælg en ikke-tom fil op til 5 MB.';

  @override
  String get legacyUid2085cce0d => 'Vælg en fil til upload.';

  @override
  String get legacyUid0193e6956 => 'Vælg en dokumenttype.';

  @override
  String get legacyUif378218081 => 'Indtast mindst 2 tegn.';

  @override
  String get legacyUi63f72dce85 => 'Vælg fil';

  @override
  String get legacyUi1255774559 => 'Opgaver i dag';

  @override
  String get legacyUi3528465759 => 'Færdig trips';

  @override
  String get legacyUi28793a4155 => 'Færdigstillede stop';

  @override
  String get legacyUi1683af6ce8 => 'Ventende stop';

  @override
  String mobilePluralTrips(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ture',
      one: '$count tur',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralBlockedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blokerede køretøjer udeladt.',
      one: '$count blokeret køretøj udeladt.',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralSelectedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count køretøjer valgt',
      one: '$count køretøj valgt',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralUsers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count brugere',
      one: '$count bruger',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralActiveDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktive dage',
      one: '$count aktiv dag',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralResults(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resultater',
      one: '$count resultat',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count køretøjer',
      one: '$count køretøj',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punkter',
      one: '$count punkt',
    );
    return '$_temp0';
  }

  @override
  String get relativeJustNow => 'Lige nu';

  @override
  String relativeMinutesAgo(int count) {
    return '${count}m siden';
  }

  @override
  String relativeHoursAgo(int count) {
    return '$count timer siden';
  }

  @override
  String relativeDaysAgo(int count) {
    return '${count}D forrige';
  }

  @override
  String get relativeYesterday => 'I går';

  @override
  String savingChangesForTab(String tab) {
    return '$tab ændringer i forhold til…';
  }

  @override
  String unsavedChangesForTab(String tab) {
    return 'Du har gemt $tab ændringer.';
  }

  @override
  String get saving => 'Gemmer…';

  @override
  String validationRequired(String field) {
    return '$field er påkrævet';
  }

  @override
  String validationAscii(String field) {
    return '$field skal kun indeholde ASCII-tegn';
  }

  @override
  String validationMinCharacters(String field, int count) {
    return '$field skal være mindst $count tegn';
  }

  @override
  String validationMaxCharacters(String field, int count) {
    return '$field skal være $count tegn eller mindre';
  }

  @override
  String validationMinDigits(String field, int count) {
    return '$field skal være mindst $count cifre';
  }

  @override
  String validationMaxDigits(String field, int count) {
    return '$field skal være $count cifre eller mindre';
  }

  @override
  String validationNumeric(String field) {
    return '$field skal være et tal';
  }

  @override
  String validationMinimumCharacters(int count) {
    return 'Minimum $count tegn';
  }

  @override
  String get validationValidEmail => 'Indtast en gyldig e-mail adresse';

  @override
  String get validationValidNumber => 'Indtast et gyldigt nummer';

  @override
  String get validationNonnegativeCredits => 'Kreditter kan ikke være negative';

  @override
  String get validationConfirmPassword => 'Bekræft venligst dit password';

  @override
  String get validationPasswordsMismatch => 'Passwords matcher ikke';

  @override
  String get validationStandardVin =>
      'VIN skal være 17 alfanumeriske tegn (eksklusivt I, O, Q)';

  @override
  String get validationVinAlphanumeric =>
      'VIN må kun indeholde bogstaver og tal';

  @override
  String get validationThisField => 'Dette felt';

  @override
  String get validationFieldSimNumber => 'SIM-nummer';

  @override
  String get mobileDataBackup => 'Data backup';

  @override
  String get mobileEffectiveRetention => 'Effektiv tilbageholdelse';

  @override
  String get mobileAdministratorLimit => 'Administrator grænse';

  @override
  String get mobilePolicySource => 'Politisk kilde';

  @override
  String mobileUseAdministratorPolicy(String value1) {
    return 'Brug af administratorpolitikken ($value1)';
  }

  @override
  String get mobileRetentionCleanupNotice =>
      'Historisk telemetri, der er ældre end opbevaringsperioden, fjernes ved planlagt rengøring. Øget opbevaring genopretter ikke slettede data.';

  @override
  String mobileRetentionLimitError(String value1) {
    return 'Opbevaringsperioden må ikke overstige $value1 dage.';
  }

  @override
  String get mobileRetentionLoadError => 'Kan ikke indlæse dataopbevaring';

  @override
  String get mobileRetentionSaveError => 'Kan ikke gemme dataopbevaring';

  @override
  String get mobileRetentionSaved => 'Dataopbevaring opdateret';

  @override
  String get mobileRetentionUnsupported =>
      'Serveren returnerede en ikke-understøttet opbevaringspolitik. Redigering er handicappede.';

  @override
  String get mobileDiscardDetailChanges =>
      'Ændringer vil blive tabt. Fortsæt med det?';

  @override
  String get mobileLiveTrackingReconnecting => 'Live Tracking genforbindelse…';

  @override
  String get mobileLastConnection => 'Sidste forbindelse';

  @override
  String get mobileTeamLoadError => 'Holdet kunne ikke lade sig lade.';

  @override
  String get mobilePermissionsLoadError => 'Tilladelser kunne ikke indlæses.';

  @override
  String get mobileActivityLoadError => 'Aktivitet kunne ikke indlæses.';

  @override
  String get mobilePermissionsRetryError =>
      'Kan ikke indlæse eller gemme tilladelser. Prøv venligst igen.';

  @override
  String get mobilePermissionMaps => 'Kort';

  @override
  String get mobilePermissionLandmarks => 'Landemærker';

  @override
  String get mobilePermissionShareTracking => 'Del tracking link';

  @override
  String get mobilePrivacyPolicyLink => 'Privatlivspolitik';

  @override
  String get mobilePageLinkError =>
      'Kan ikke åbne denne side. Prøv venligst igen.';

  @override
  String get mobileInvalidServerQr =>
      'Denne QR kode indeholder ikke en gyldig server URL.';

  @override
  String get mobileServerUrlUpdated => 'URL opdateret';

  @override
  String get mobileServerUrlSaveFailed =>
      'Kan ikke gemme denne server URL. Prøv igen';

  @override
  String get mobileCameraConfigureManually =>
      'Kamera ikke tilgængelig. Konfigurer serveren URL manuelt.';

  @override
  String get mobileScanServerQr => 'Scan Server QR kode';

  @override
  String get mobileServerQrInstruction =>
      'Sæt kameraet på en QR kode, der indeholder hele API URL.';

  @override
  String get mobileCameraPermissionManual =>
      'Kamera ikke tilgængelig. Kontroller kameraet tilladelse eller konfigurere manuelt.';

  @override
  String get mobileCameraUnavailableDevice =>
      'Kamera scanning er ikke tilgængelig på denne enhed.';

  @override
  String get mobileConfigureManually => 'Konfigurer manuelt';

  @override
  String get mobileScanServerQrAction => 'Scan server QR kode';

  @override
  String get mobileTrackingVehicleUnavailable =>
      'Dette køretøj er ikke tilgængeligt eller ikke længere tildelt din konto.';

  @override
  String get mobileClusterSafetyDescription =>
      'Gruppe af nærliggende køretøjer. Densive visninger grupperes automatisk for at holde kortet responsivt.';

  @override
  String get mobileWaitingForVehicle => 'Venter på bilen…';

  @override
  String get mobileLicenseTrackingBlocked =>
      'Tracking unavailable: license blocked (Licens blokeret)';

  @override
  String get mobileServiceTrackingBlocked =>
      'Tracking unavailable: Service blokeret';

  @override
  String get mobileNoTrackingDevice => 'Ingen tracking-enhed tildelt';

  @override
  String get mobileVehicleTracking => 'Køretøjets sporing';

  @override
  String get mobileLastGps => 'Sidste GPS';

  @override
  String get mobileCurrentMonthTransactionsEmpty =>
      'Ingen transaktioner i denne måned.';

  @override
  String get mobileViewAllHistory => 'Se hele historien';

  @override
  String get mobileTrackVehicle => 'Track køretøj';

  @override
  String get mobileGpsTimeUnavailable => 'GPS timestamp ikke tilgængelig';

  @override
  String get mobileWaitingGps => 'GPS lejligheder';

  @override
  String get mobileLiveConnectionConnected => 'Live Connection er forbundet';

  @override
  String get mobilePauseFollowVehicle => 'Pause efter køretøjet';

  @override
  String get mobileFollowVehicle => 'Følg køretøj';

  @override
  String get mobileVehicleNoLocation =>
      'Denne bil har endnu ikke en gyldig placering.';

  @override
  String get mobileLoadingVehicle => 'Lastbiler…';

  @override
  String get mobileVehicleLoadRetry =>
      'Det er umuligt at køre denne bil. Tilbagetrækning .';

  @override
  String get mobileErrorSessionExpired =>
      'Din session er udløbet. Signer venligst igen.';

  @override
  String get mobileErrorAccessDenied =>
      'Du har ikke adgang til disse oplysninger.';

  @override
  String get mobileErrorUnavailable =>
      'Denne information er ikke længere tilgængelig.';

  @override
  String get mobileErrorTimeout =>
      'Anmodningen er tidsbestemt. Prøv venligst igen.';

  @override
  String get mobileErrorRateLimit =>
      'For mange anmodninger. Vent et øjeblik og prøv igen.';

  @override
  String get mobileErrorServiceUnavailable =>
      'Disse oplysninger er midlertidigt utilgængelige. Prøv igen senere.';

  @override
  String get mobileErrorConnection =>
      'Kan ikke forbinde. Tjek din internetforbindelse og prøv igen.';

  @override
  String get mobileErrorSecureConnection =>
      'En sikker forbindelse kunne ikke etableres. Prøv igen senere.';

  @override
  String get mobileErrorCancelled =>
      'Anmodningen blev annulleret. Prøv venligst igen.';

  @override
  String get mobileErrorRequest =>
      'Kan ikke udfylde anmodningen. Prøv venligst igen.';

  @override
  String get mobileErrorTimeZone =>
      'Du kan ikke registrere din tidszone. Genstart appen og prøv igen.';

  @override
  String get adminLogBilling => 'Fakturering';

  @override
  String get adminAddDevice => 'Tilføj enhed';

  @override
  String get mobileBlockedOnPage => 'Blokeret på siden';

  @override
  String get mobileExpiringOnPage => 'Udløber på side';

  @override
  String get validationAccountNameLetter =>
      'Navn skal indeholde mindst én bogstav';

  @override
  String get validationAccountNameCharacters => 'Navn indeholder ugyldige tegn';

  @override
  String get validationAccountNameSpaces =>
      'Navn kan ikke indeholde sammenhængende mellemrum';

  @override
  String get validationAccountUsernameLetter =>
      'Brugernavn skal indeholde mindst én bogstav';

  @override
  String get validationAccountUsernameCharacters =>
      'Brugernavn indeholder ugyldige tegn';

  @override
  String get validationAccountAddressText => 'Adresse indeholder ugyldig tekst';

  @override
  String get validationAccountPostal => 'Indtast en gyldig postkode';

  @override
  String get mobileCreateDriverError => 'Kan ikke lave en driver.';

  @override
  String get mobileCreateSubuserError => 'Kan ikke oprette underbrugere.';

  @override
  String get mobileLabelErrorRetry => 'Prøv igen';

  @override
  String get mobileLabelLoadMore => 'Indlæs mere';

  @override
  String get mobileLabelDateEnd => 'Endelig dato';

  @override
  String get mobileLabelValidationScopeRequired => 'Vælg mindst et køretøj.';

  @override
  String get mobileLabelFilterAlertSeverity => 'Alvorlighed';

  @override
  String get mobileLabelFilterAlertAckAcknowledged => 'Anerkendt';

  @override
  String get mobileLabelFilterLogsCategory => 'Kategori';

  @override
  String get mobileLabelFilterSensorSensor => 'Sensorerne';

  @override
  String get mobileLabelCatalogDetailsTitle => 'Køretøjsoplysninger';

  @override
  String get mobileLabelCatalogOverspeedTitle => 'Fartoverskridelse';

  @override
  String get mobileLabelCatalogGeofenceTitle => 'Geofællesskab';

  @override
  String get mobileLabelCatalogSensorTitle => 'Sensorerne';

  @override
  String get mobileLabelKpiEngineHours => 'Motortimer';

  @override
  String get mobileLabelKpiCritical => 'Kritisk';

  @override
  String get mobileLabelKpiAcknowledged => 'Anerkendt';

  @override
  String get mobileLabelDetailCopied => 'Kopieret';

  @override
  String get mobileLabelDetailCopy => 'Kopiér';

  @override
  String get mobileConfigureSensor => 'Konfigurer sensoren';

  @override
  String get mobileCommandType => 'Kommandotype';

  @override
  String get mobileCommandFields => 'Udskift kommandoer før sending';

  @override
  String get backendDiskPool => 'Backend disk pool';

  @override
  String get listenerDiskPool => 'Lyt til disk pool';

  @override
  String get diskPoolData => 'Disk pool data';

  @override
  String get poolUnavailable => 'Kontant ikke tilgængelig';

  @override
  String get poolPending => 'Beregninger, der venter på behandling';

  @override
  String get jobVehicleId => 'Køretøjets id';

  @override
  String get jobDistance => 'Afstand';

  @override
  String get jobMoving => 'I bevægelse';

  @override
  String get jobTrips => 'Ture';

  @override
  String get jobStatus => 'Status er';

  @override
  String get jobVehicle => 'Køretøj';

  @override
  String get jobVelocity => 'Hastighed';

  @override
  String get jobEngine => 'motorer';

  @override
  String get jobIdle => 'Tomgang';

  @override
  String get jobStopped => 'Standset';

  @override
  String get jobAlerts => 'Advarsler';

  @override
  String get jobType => 'Type af';

  @override
  String get jobTop => 'Maksimal hastighed';

  @override
  String get jobAverage => 'Gennemsnitlig hastighed';

  @override
  String get jobStart => 'Start af';

  @override
  String get jobEnd => 'Slut';

  @override
  String get jobLocation => 'Lokalisering';

  @override
  String get jobDriver => 'Fører';

  @override
  String get jobTimestamp => 'Dato og tid';

  @override
  String get jobCreateError => 'Rapporten kunne ikke genereres.';

  @override
  String get jobSeeSaved => 'Se gemte rapporter';

  @override
  String get jobSpeedLimit => 'Hastighedsgrænse';

  @override
  String get jobUnavailable => 'Udvælgelsen er ikke længere tilgængelig.';

  @override
  String get mobileAcknowledgement => 'Anerkendelse';

  @override
  String get fleetAllLabel => 'Alle';

  @override
  String get fleetTimeline => 'Timeline af';

  @override
  String get homeVersion => 'Version af';

  @override
  String get jobEmptyPlan => 'Ingen opgaver i denne periode';

  @override
  String get jobEventTime => 'Begivenhedstid';

  @override
  String get jobLast => 'Sidste opdatering';

  @override
  String get jobGaps => 'Rapportering af huller';

  @override
  String get jobIgnition => 'Tænding';

  @override
  String get jobPacketType => 'Pakketype';

  @override
  String get jobNotes => 'Noter';

  @override
  String get jobLocalTime => 'Tid vist i lokal enhedstid';

  @override
  String get jobZone => 'Tidszone';

  @override
  String get jobYes => 'Ja';

  @override
  String get jobNo => 'Nej';

  @override
  String get jobLoadError => 'Rapporten kunne ikke indlæses.';

  @override
  String get mapFloat => 'Åbent flydende kort';

  @override
  String get mapFloatError =>
      'Kan ikke åbne det flydende kort. Tjek billed-i-billede tilladelse til OpenVTS i Android indstillinger.';

  @override
  String get cameraLive => 'Livevideo';

  @override
  String get cameraLiveBadge => 'LIVE';

  @override
  String get cameraOffline =>
      'Udstyret med Dashcam offline. Tilslut den igen for at se live eller optaget video.';

  @override
  String get cameraReplayFailed =>
      'Kan ikke indlæse optagelsen. Tjek forbindelsen og prøv igen.';

  @override
  String get cameraMute => 'Slå lyden fra';

  @override
  String get cameraUnmute => 'Slå lyden til';

  @override
  String get cameraVolume => 'Videolydstyrke';

  @override
  String get cameraTalk => 'Tal med føreren';

  @override
  String get cameraStopTalk => 'Sluk mikrofonen';

  @override
  String get cameraMicPermission =>
      'Tillad mikrofonadgang i Indstillinger for at tale med chaufføren.';

  @override
  String get cameraTalkFailed =>
      'Intercom ikke tilgængelig. Mikrofonen er slukket';

  @override
  String get cameraResize => 'Træk for at ændre størrelse';

  @override
  String get cameraMove => 'Træk for at flytte videoen';

  @override
  String get cameraSpeed => 'Afspilningshastighed';

  @override
  String get cameraReconnect => 'Genforbindelse…';

  @override
  String get cameraChannel => 'Kanal';

  @override
  String get cameraAddWindow => 'Åbn kanal i nyt vindue';

  @override
  String get cameraFloat => 'Åbn video i billede-i-billede';

  @override
  String get cameraFloatError =>
      'Kan ikke åbne flydende video. Tjek billed-i-billede tilladelse til OpenVTS i Android indstillinger.';

  @override
  String get cameraShowWindow => 'Bring vinduet til fronten';

  @override
  String cameraWindowLimit(int count) {
    return 'Op til $count video-vinduer kan åbnes på én gang. Luk et vindue for at åbne en anden kanal.';
  }

  @override
  String get cameraWait => 'Tilslutning til kameraet…';

  @override
  String get cameraRecordingWait => 'Ladeoptagelse…';

  @override
  String get cameraNoFrames =>
      'Ingen video fra Dashcam. Tjek forbindelsen og retry.';

  @override
  String get cameraPaused =>
      'Videoen blev stoppet, mens appen var i baggrunden.';

  @override
  String get cameraFailed =>
      'Live video er ikke tilgængelig. Tjek kameraet og din adgang.';

  @override
  String get cameraReplay => 'Videoafspilning';

  @override
  String get cameraRange => 'Vælg et tidligere interval på op til 24 timer.';

  @override
  String get cameraNoVideo =>
      'Ingen optagelser for denne tid og kvalitet. Prøv en anden tid eller kvalitet.';

  @override
  String get cameraBusy =>
      'Kameraet er optaget eller offline. Luk andre live- eller genspilningsvinduer og prøv igen.';

  @override
  String get cameraReplayEnd => 'Slutning af den valgte optagelse';

  @override
  String get cameraPlay => 'Afspil video';

  @override
  String get cameraExpand => 'Fuld skærm';

  @override
  String get cameraShrink => 'Afslut fuld skærm';

  @override
  String get cameraQuality => 'Optagelseskvalitet';

  @override
  String get cameraOptimized => 'Optimaliseret';

  @override
  String get mapReplayLabel => 'Afspilning';

  @override
  String get mapEventsLabel => 'Hændelser';
}
