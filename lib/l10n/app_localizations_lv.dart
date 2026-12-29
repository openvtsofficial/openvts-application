// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String get networkOffline => 'Nav interneta savienojuma';

  @override
  String get shareTrackAction => 'Kopīgot';

  @override
  String get shareTrackFailure => 'Nevarēju dalīties ar šo saiti.';

  @override
  String get fleetRunningFor => 'Braucot uz';

  @override
  String get fleetStoppedFor => 'apturēts par';

  @override
  String get fleetHistoryChooseDay =>
      'Izvēlieties dienu, lai redzētu maršrutu, apstāšanās un laika grafiku.';

  @override
  String get fleetHistorySelectDate => 'Atlasīt Datums';

  @override
  String get fleetHistoryEmptyDay => 'Nav vēstures par šo dienu.';

  @override
  String get fleetHistoryRouteSaved => 'Ceļš glābts';

  @override
  String get fleetHistoryOptions => 'Vēstures iespējas';

  @override
  String get fleetHistoryFilters => 'Stops un pārspīlēts';

  @override
  String get fleetHistorySaveRoute => 'Saglabāt as Maršruts';

  @override
  String get fleetHistoryExports => 'Pilna eksporta vēsture';

  @override
  String get fleetHistoryExportRequestFailed =>
      'Nav iespējams izpildīt eksporta pieprasījumu. Mēģiniet vēlreiz.';

  @override
  String get fleetHistoryCancelExport => 'Atcelts eksports';

  @override
  String get fleetHistoryDownload => 'Lejupielādēt';

  @override
  String get fleetHistoryRows => 'Rindas';

  @override
  String get fleetHistorySaveFailed => 'Ceļu nevarēja glābt.';

  @override
  String get fleetHistoryExportFailed => 'Vēstures eksportu nevarēja veikt.';

  @override
  String get fleetHistoryStartPoint => 'Sākuma punkts';

  @override
  String get fleetHistoryEndPoint => 'Beigu punkts';

  @override
  String get fleetHistoryMinimum => 'Minimālais apstāšanās laiks (min)';

  @override
  String get fleetHistoryData => 'Dati';

  @override
  String get fleetHistoryProvisional => 'Pagaidu';

  @override
  String get fleetHistoryEstimated => 'Novērtēts';

  @override
  String get fleetHistoryAverage => 'Avg Ātrums';

  @override
  String get fleetHistoryMaximum => 'Max Ātrums';

  @override
  String get fleetHistoryDurations => 'ilgums';

  @override
  String get fleetHistoryMinStop => 'Mūsu apstāšanās';

  @override
  String get fleetVehicleDetails => 'Transportlīdzekļa informācija';

  @override
  String get fleetSpeed => 'Ātrums';

  @override
  String get fleetFrom => 'No';

  @override
  String get fleetTo => 'Līdz';

  @override
  String get fleetEventDetails => 'Notikuma detaļas';

  @override
  String get jobR01 => 'Transportlīdzekļu darbība un izmantošana';

  @override
  String get jobR02 => 'Trip ziņojums';

  @override
  String get jobR03 => 'Landmark ziņojums';

  @override
  String get jobR04 => 'Pārspīlēts ziņojums';

  @override
  String get jobR05 => 'Timeline ziņojums';

  @override
  String get jobR06 => 'Sensoru ziņojums';

  @override
  String get jobR07 => 'Alerģijas ziņojums';

  @override
  String get jobR08 => 'Logs ziņojums';

  @override
  String get jobR09 => 'GPS kvalitātes un kvalitātes';

  @override
  String get jobR10 => 'Autovadītāja uzvedība un drošība';

  @override
  String get jobR11 => 'Lietotāja aktivitātes ziņojums';

  @override
  String get jobR12 => 'Plānotais vs faktiskais ziņojums';

  @override
  String get jobR13 => 'Flotes izpilddirektora kopsavilkums';

  @override
  String get jobSaved => 'Glābēji ziņo';

  @override
  String get jobAvailable => 'Pieejamie ziņojumi';

  @override
  String get jobNoSaved => 'Pagaidām nav saglabājušies ziņojumi';

  @override
  String get jobQueued => 'Kāršu';

  @override
  String get jobRunning => 'ģenerēt';

  @override
  String get jobCancelling => 'Atcelšana';

  @override
  String get jobCancelled => 'Atcelts';

  @override
  String get jobFailed => 'Neizdevās';

  @override
  String get jobComplete => 'Pabeigts';

  @override
  String get jobDaily => 'Ikdienas laika logs';

  @override
  String get jobAdvanced => 'Ziņošanas iestatījumi';

  @override
  String get jobMine => 'Mana aktivitāte';

  @override
  String get jobEveryone => 'Visi atļauti lietotāji';

  @override
  String get jobPlaces => 'Ģeofēzes un vietas';

  @override
  String get jobRadius => 'POI radiācijas (m)';

  @override
  String get jobSensor => 'Sensori';

  @override
  String get jobMin => 'Minimālais';

  @override
  String get jobMax => 'Maksimālais';

  @override
  String get jobGap => 'Ziņošanas atšķirības (min)';

  @override
  String get jobDelay => 'Aizkavēšanās (min';

  @override
  String get jobQuiet => 'Nav datu (h)';

  @override
  String get jobJump => 'Iekšējā stāvokļa pārbaude (km/h)';

  @override
  String get jobDrift => 'GPS Drifta (m)';

  @override
  String get jobReview => 'Pārbaudiet izvēli, datumus un ierobežojumus.';

  @override
  String get jobNarrow =>
      'Izveidojiet savu meklēšanu, lai redzētu vairāk spēles.';

  @override
  String get jobJourney => 'Skatīt ceļojumu';

  @override
  String get jobRoute => 'Ceļojums';

  @override
  String get jobDelete => 'Izdzēst šo saglabāto ziņojumu?';

  @override
  String get jobCancel => 'Atcelt ziņojumu paaudzes?';

  @override
  String get jobCheck =>
      'Pārbaudiet saglabātos ziņojumus, pirms to atkal ģenerē.';

  @override
  String get jobFull => 'Eksporta ziņojums';

  @override
  String get jobResults => 'rezultāti';

  @override
  String get jobRecords => 'ierakstu';

  @override
  String get jobSpeed => 'Ātruma ierobežojums (km/h)';

  @override
  String get jobDeviceTime => 'Ierīces laika zona';

  @override
  String get jobPrevious => 'Iepriekšējā lapa';

  @override
  String get jobNext => 'Nākamā lapa';

  @override
  String get jobActive =>
      'Radīt fonā . Jūs varat atgriezties no saglabātiem ziņojumiem.';

  @override
  String get fleetHourUnit => 'h';

  @override
  String get fleetSecondUnit => 's';

  @override
  String get fleetList => 'Saraksts';

  @override
  String get fleetIdle => 'Tukšgaita';

  @override
  String get fleetNoData => 'Nav datu';

  @override
  String get fleetSearch => 'Meklēt nosaukumu vai plāksni';

  @override
  String get fleetRestricted => 'Ierobežots';

  @override
  String get fleetNotReported => 'Pagaidām nav atjauninājumu';

  @override
  String get fleetSpeedUnit => 'km/h';

  @override
  String get fleetDistanceToday => 'Šodienas attālums';

  @override
  String get fleetEngineOn => 'Aizdedze ieslēgta';

  @override
  String get fleetEngineOff => 'Aizdedze izslēgta';

  @override
  String get fleetUpdated => 'Pēdējais atjauninājums';

  @override
  String get fleetAllApps => 'Visi apps';

  @override
  String get fleetOpenMap => 'Atvērta karte';

  @override
  String get fleetResetFilters => 'Skaidri filtri';

  @override
  String get date => 'Datums';

  @override
  String get time => 'Laiks';

  @override
  String get direction => 'virziena';

  @override
  String get units => 'Mērvienības';

  @override
  String get appTitle => 'OpenVTS';

  @override
  String get settings => 'Iestatījumi';

  @override
  String get localization => 'Lokalizācija';

  @override
  String get language => 'Valoda';

  @override
  String get theme => 'Motīvs';

  @override
  String get dateFormat => 'Datuma formāts';

  @override
  String get timeFormat => 'Laika formāts';

  @override
  String get timezone => 'Laika josla';

  @override
  String get use24Hour => '24 stundu laiks';

  @override
  String get save => 'Saglabāt';

  @override
  String get cancel => 'Atcelt';

  @override
  String get edit => 'Rediģēt';

  @override
  String get search => 'Meklēt';

  @override
  String get delete => 'Dzēst';

  @override
  String get reset => 'Atiestatīt';

  @override
  String get close => 'Aizvērt';

  @override
  String get back => 'Atpakaļ';

  @override
  String get next => 'Tālāk';

  @override
  String get prev => 'Iepriekšējais';

  @override
  String get loading => 'Ielādē…';

  @override
  String get error => 'Kļūda';

  @override
  String get success => 'Veiksme';

  @override
  String get warning => 'Brīdinājums';

  @override
  String get light => 'Gaiša';

  @override
  String get dark => 'Tumša';

  @override
  String get system => 'Sistēmas';

  @override
  String get en => 'Angļu';

  @override
  String get hi => 'Indijas';

  @override
  String get ar => 'Arābu';

  @override
  String get es => 'Spāņu';

  @override
  String get fr => 'Franču';

  @override
  String get pt => 'Portugāļu';

  @override
  String get profile => 'Profils';

  @override
  String get logout => 'Izrakstīties';

  @override
  String get login => 'Pieteikties';

  @override
  String get register => 'Reģistrēties';

  @override
  String get administrators => 'Administratori';

  @override
  String get payments => 'Maksājumi';

  @override
  String get support => 'Atbalsts';

  @override
  String get tickets => 'Biļetes';

  @override
  String get home => 'Sākums';

  @override
  String get dashboard => 'Pārskats';

  @override
  String get keepEditing => 'Turpiniet rediģēt';

  @override
  String get discardChanges => 'Izslēgt izmaiņas';

  @override
  String get unsavedChanges => 'Neizsmalcinātas izmaiņas';

  @override
  String get refresh => 'Atsvaidzināt';

  @override
  String get selectLanguage => 'Izvēlieties valodu';

  @override
  String get selectTheme => 'Izvēlies tēmu';

  @override
  String get selectDateFormat => 'Atlasiet datuma formātu';

  @override
  String get selectTimeFormat => 'Izvēlieties laika formātu';

  @override
  String get selectTimezone => 'Atlasiet laika joslu';

  @override
  String previewDate(String date) {
    return 'Skatīt: $date';
  }

  @override
  String previewTime(String time) {
    return 'Skatīt: $time';
  }

  @override
  String get settingsUpdated => 'Iestatījumi atjaunināti';

  @override
  String get profileUpdated => 'Profils atjaunināts.';

  @override
  String get localizationUpdated =>
      'Lokalizācijas iestatījumi tiek atjaunināti';

  @override
  String get failedToUpdate =>
      'Nav bijis iespējams atjaunināt. Lūdzu mēģiniet vēlreiz.';

  @override
  String get noData => 'Nav pieejamu datu';

  @override
  String get retry => 'Mēģināt vēlreiz';

  @override
  String get confirmDiscard => 'Izslēgt neuzglabātās izmaiņas?';

  @override
  String confirmDiscardMessage(String tab) {
    return '$tab ir nesagatavotie izdevumi. Atteikšanās zaudēs šīs izmaiņas.';
  }

  @override
  String get reportsTitle => 'Pārskati';

  @override
  String get reportsSearchHint => 'Meklēšanas ziņojumi…';

  @override
  String reportsNoResultsFor(Object query) {
    return 'Nav atrasts neviens ziņojums par \"$query\"';
  }

  @override
  String get reportsGenerate => 'Izveidojiet ziņojumu';

  @override
  String get reportsGenerating => 'ģenerēt…';

  @override
  String get reportsReset => 'Atiestatīt';

  @override
  String get reportsNoResults =>
      'Nav atrasts neviens rezultāts izvēlētajam filtram.';

  @override
  String get reportsScopeAll => 'Visi Transportlīdzekļi';

  @override
  String get reportsScopeSingle => 'Vienotais transportlīdzeklis';

  @override
  String get reportsScopeMultiple => 'Vairāki transportlīdzekļi';

  @override
  String get reportsScopeGroup => 'Grupas';

  @override
  String get reportsScopeSelectVehicle => 'Izvēlieties transportlīdzekli';

  @override
  String get reportsScopeSelectVehicles => 'Izvēlēties transportlīdzekļus';

  @override
  String get reportsScopeSelectGroup => 'Izvēlēties grupu';

  @override
  String get reportsScopeSearchHint =>
      'Meklēt pēc nosaukuma, plāksnes vai IMEI…';

  @override
  String get reportsScopeDone => 'Gatavs';

  @override
  String reportsScopeNVehiclesSelected(Object count) {
    return '$count izlasītās automašīnas';
  }

  @override
  String get reportsDateFrom => 'Sākt';

  @override
  String get reportsDateTo => 'beigas';

  @override
  String get adminRole => 'Admins';

  @override
  String get users => 'Lietotāji';

  @override
  String get vehicles => 'Transportlīdzekļi';

  @override
  String get drivers => 'Vadītāji';

  @override
  String get team => 'Komanda';

  @override
  String get inventory => 'Inventārs';

  @override
  String get map => 'Karte';

  @override
  String get transactions => 'darījumi';

  @override
  String get calendar => 'Kalendārs';

  @override
  String get logs => 'Žurnāli';

  @override
  String get plans => 'Plānu';

  @override
  String get roles => 'Roles';

  @override
  String get smtp => 'SMTP';

  @override
  String get settingsDescription =>
      'Pārvaldīt profilu, lokalizāciju un SMTP iestatījumus.';

  @override
  String get localizationDescription =>
      'Valoda, datums/laiks, vienības un noklusējuma kartes fokuss.';

  @override
  String get whiteLabel => 'Baltais marķējums';

  @override
  String get saveChanges => 'Saglabāt izmaiņas';

  @override
  String get textDirection => 'Teksta virziens';

  @override
  String get languageAndDirection => 'Valoda un virziens';

  @override
  String get languageAndDirectionSubtitle =>
      'Interfeisu valoda un teksta virziens.';

  @override
  String get dateAndTime => 'Datums & Laiks';

  @override
  String get dateAndTimeSubtitle =>
      'Datuma formāts, laika stils un laika zona.';

  @override
  String get unitsAndTheme => 'Vienības & Tēma';

  @override
  String get unitsAndThemeSubtitle => 'Attāluma vienības un lietotnes izskats.';

  @override
  String get defaultMapFocus => 'Mājas lapa Focus';

  @override
  String get defaultMapFocusSubtitle =>
      'Sākotnējais kartes centrs un zooma līmenis.';

  @override
  String get couldNotLoadLocalization => 'Nav iespējams lokalizēt.';

  @override
  String get localizationSaved => 'Lokalizācija glābšana';

  @override
  String get quickPresets => 'Ātrie priekšlikumi';

  @override
  String get settingsHeaderSubtitle =>
      'Profils, zīmols, pasta, lokalizācija un platformas preferences.';

  @override
  String get localizationPreview => 'Lokalizācijas priekšskatījums';

  @override
  String get latitude => 'Platums';

  @override
  String get longitude => 'Garums';

  @override
  String get mapZoom => 'Zoom karte';

  @override
  String get mapCenter => 'Kartes centrs';

  @override
  String get kilometers => 'Kilometru';

  @override
  String get miles => 'Jūdzes';

  @override
  String get latitudeRequired => 'Latitude ir nepieciešama.';

  @override
  String get validLatitude => 'Ievadiet derīgu platumu.';

  @override
  String get latitudeRange => 'Platums jābūt starp -90 un 90.';

  @override
  String get longitudeRequired => 'Ir nepieciešama garuma.';

  @override
  String get validLongitude => 'Ievadiet derīgu garumu.';

  @override
  String get longitudeRange => 'Garums jābūt starp -180 un 180.';

  @override
  String get mapZoomRequired => 'Nepieciešams kartes zoom.';

  @override
  String get validMapZoom => 'Ievadiet derīgu zoom līmeni.';

  @override
  String get mapZoomRange => 'Kartes zooms ir jābūt no 1 līdz 22.';

  @override
  String get unsupportedLanguageFallback =>
      'Saglabātā valoda nav pieejama lietotnē. Izvēlieties atbalstošu valodu; Angļu valoda pašlaik tiek izmantota.';

  @override
  String homeWorkspace(Object role) {
    return '$role darba vietas';
  }

  @override
  String get homeAccessUnavailable =>
      'Darba telpas piekļuvi nevar atjaunot. Nospiediet uz leju, lai atgrieztos.';

  @override
  String get homeCopyright => '© 2026 Open VTS Visas tiesības aizsargātas.';

  @override
  String get lightMode => 'Gaismas mode';

  @override
  String get darkMode => 'Tumšā mode';

  @override
  String get landmarksStudio => 'Landmarks studijas';

  @override
  String get trackLinks => 'Trase kreisajā pusē';

  @override
  String get messages => 'Ziņojumi';

  @override
  String get accounts => 'Rēķini';

  @override
  String get notifications => 'Paziņojumi';

  @override
  String get operations => 'Operācijas';

  @override
  String get server => 'Serveris';

  @override
  String get trips => 'Braucieni';

  @override
  String get documents => 'Dokumenti';

  @override
  String get userRole => 'Lietotājs';

  @override
  String get subuserRole => 'Subtīkls';

  @override
  String get driverRole => 'Vadītājs';

  @override
  String get superadminRole => 'Superadmin';

  @override
  String get demoReadOnly => 'Demo • Lasīt tikai';

  @override
  String get security => 'Drošība';

  @override
  String get routeBuilderCreate => 'Izveidot Maršruts';

  @override
  String get routeBuilderEdit => 'Rediģēt Maršruts';

  @override
  String get routeBuilderName => 'Maršruts Nosaukums';

  @override
  String get routeBuilderNameHint => 'Piemēram, rīta piegādes';

  @override
  String get routeBuilderNameError =>
      'Ievadiet maršruta nosaukumu, kurā ir vismaz 2 rakstzīmes.';

  @override
  String get routeBuilderStops => 'Stops';

  @override
  String get routeBuilderAddStop => 'Pievienojiet stop';

  @override
  String get routeBuilderEditStop => 'Edit Stop';

  @override
  String get routeBuilderStopName => 'Nosaukums Stop';

  @override
  String get routeBuilderStopNameError =>
      'Ievadiet vārdu, kas ir no 1 līdz 160 rakstzīmēm.';

  @override
  String get routeBuilderAddress => 'Adrese (optional)';

  @override
  String get routeBuilderCoordinates => 'Koordinatūras';

  @override
  String get routeBuilderLatitude => 'Platums';

  @override
  String get routeBuilderLongitude => 'Garums';

  @override
  String get routeBuilderCoordinateError =>
      'Ievadiet derīgu platumu (−90 līdz 90) un garumu (−180 līdz 180).';

  @override
  String get routeBuilderMap => 'Izvēlies kartes';

  @override
  String get routeBuilderMapHint =>
      'Nospiediet kartē, lai izvēlētos apstāšanās vietu.';

  @override
  String get routeBuilderUseLocation => 'Izmantojiet atrašanās vietu';

  @override
  String get routeBuilderPoi => 'Interesējošā vieta';

  @override
  String get routeBuilderGeofence => 'Ģeožogs';

  @override
  String get routeBuilderLandmarkSearch => 'Meklēt glabātus marķierus';

  @override
  String get routeBuilderNoLandmarks =>
      'Nav atbilstības marķieriem ar derīgām koordinātiem.';

  @override
  String get routeBuilderLandmarkError =>
      'Nevar ielādēt saglabātus marķierus. Lūdzu mēģiniet vēlreiz.';

  @override
  String get routeBuilderStopLimit =>
      'Maršruts var saturēt līdz 100 apstāšanās, ieskaitot atgriešanās apstāšanos.';

  @override
  String get routeBuilderMinimumStops =>
      'Pievienojiet vismaz 2 atšķirīgas apstājas.';

  @override
  String get routeBuilderRoundTrip => 'Atpakaļ uz sākumu';

  @override
  String get routeBuilderRoundTripHint =>
      'Ievadiet sākuma punktu kā galīgo galamērķi.';

  @override
  String get routeBuilderOptimize => 'Optimizēt kārtību';

  @override
  String get routeBuilderOptimizeHint =>
      'Reorders apstājas, izmantojot ģeogrāfisko attālumu, saglabājot savu sākuma un galamērķa vietu. Attālums tiek aprēķināts atsevišķi.';

  @override
  String get routeBuilderRoadPath => 'Preview ceļa posms';

  @override
  String get routeBuilderRouting => 'Aprēķinot braukšanas maršrutu…';

  @override
  String get routeBuilderRoutingError =>
      'Braukšanas maršruts nav pieejams. Pārbaudiet apstāšanās vietas vai savienojumu, pēc tam mēģiniet vēlreiz.';

  @override
  String get routeBuilderReady => 'Braukšanas maršruts gatavs';

  @override
  String get routeBuilderChanged =>
      'Pārtraukumi mainās. Pirms ietaupīšanas pārbaudiet jaunu braukšanas maršrutu.';

  @override
  String get routeBuilderSaveError =>
      'Ceļu nevarēja glābt. Lūdzu mēģiniet vēlreiz.';

  @override
  String get routeBuilderAccessDenied =>
      'Jums nav atļaujas izveidot vai rediģēt maršrutus.';

  @override
  String get routeBuilderOrigin => 'Sākt';

  @override
  String get routeBuilderDestination => 'Destinācija';

  @override
  String get routeBuilderWaypoint => 'Apturēt';

  @override
  String get routeBuilderShapePoint => 'Ceļa forma';

  @override
  String get routeBuilderMoveUp => 'Pārvietojas agrāk';

  @override
  String get routeBuilderMoveDown => 'Pārvietojas vēlāk';

  @override
  String get routeBuilderRemove => 'Atbrīvoties no stop';

  @override
  String get routeBuilderNoStops =>
      'Pievienojiet savu sākuma punktu un galamērķi, tad jebkuras apstājas pa ceļu.';

  @override
  String get routeBuilderSavedGeometry => 'Glābts ceļš';

  @override
  String get routeBuilderEditingLoadError =>
      'Nevarēja uzstādīt pilnu maršrutu. Atgriezieties un mēģiniet vēlreiz.';

  @override
  String get routeBuilderDiscardTitle => 'Vai mainīt maršrutu?';

  @override
  String get routeBuilderDiscardMessage =>
      'Jūsu neaizsargātās maršruta izmaiņas tiks zaudētas.';

  @override
  String get routeBuilderDiscard => 'Atbrīvošanās';

  @override
  String get routeBuilderKeepEditing => 'Turpiniet rediģēt';

  @override
  String get routeBuilderClose => 'Aizvērt';

  @override
  String get routeBuilderRetry => 'Mēģiniet vēlreiz';

  @override
  String get routeBuilderMapAttribution =>
      '© OpenStreetMap līdzdalībnieki · Routing: OSRM';

  @override
  String get routeBuilderRouteDetails => 'Ceļa detaļas';

  @override
  String get routeBuilderMinutes => 'Minētais';

  @override
  String get routeBuilderDistanceUnit => 'km';

  @override
  String get routeBuilderChooseSource => 'Pievienojiet apstāšanos no';

  @override
  String get routeBuilderLandmarksPermission =>
      'Ievērojamām vietām nepieciešama atļauja.';

  @override
  String get routeBuilderShapeHint =>
      'Veida punkti vada ceļa maršrutu. Tie nav piegādes pārtraukumi. Optimizācija novērš formas punktus.';

  @override
  String get routeBuilderGeofenceHint =>
      'Izmantojiet Geofence centru. Pārliecinieties, ka tas ir pieejams pa ceļam.';

  @override
  String selectField(Object field) {
    return 'Izvēle $field';
  }

  @override
  String searchField(Object field) {
    return 'Meklēšana $field';
  }

  @override
  String noMatchingField(Object field) {
    return 'Nav spēlē $field';
  }

  @override
  String fieldRequired(Object field) {
    return '$field ir obligāts';
  }

  @override
  String get clearSelection => 'Notīrīt';

  @override
  String get clearSearch => 'Notīrīt Meklēt';

  @override
  String get noResults => 'Nav rezultātu';

  @override
  String get select => 'Atlasīt';

  @override
  String get unableToLoad => 'nespēj uzstādīt';

  @override
  String get mobileApiToken => 'API Tēviņi';

  @override
  String get mobileTokenOnce =>
      'Šis žetons tiek parādīts tikai vienu reizi. Saglabājiet to droši. Ikviens, kas to izmanto, var piekļūt izvēlētajām API atļaujām.';

  @override
  String get mobileSaveRecovery => 'Saglabājiet savu atgūšanas kodu';

  @override
  String get mobileRecoveryHelp =>
      'Katrs kods darbojas vienu reizi, ja jūs zaudējat savu autentifikatoru. Tie aizstāj iepriekšējos atgūšanas kodus. Saglabājiet tos drošā vietā.';

  @override
  String get mobileCopiedSecurely => 'Kopēt. Saglabājiet to droši.';

  @override
  String get mobileSavedSecurely => 'Es to droši glabāju';

  @override
  String get mobileDone => 'Gatavs';

  @override
  String get mobileRevokeTokenQuestion => 'API Atcelt Token?';

  @override
  String mobileTokenStops(Object name) {
    return '$name nekavējoties pārtrauks darbu.';
  }

  @override
  String get mobileRevoke => 'Atsauc';

  @override
  String get mobileMfa => 'Daudzfaktoru autentifikācija';

  @override
  String get mobileMfaOn => 'MFA ir';

  @override
  String get mobileMfaOff => 'MFA ir izslēgts';

  @override
  String get mobileMfaHelp =>
      'Aizsargājiet pieteikšanos ar savu autentificēšanas lietotni.';

  @override
  String get mobileSecuritySessions =>
      'Drošības izmaiņas izslēdz citas sesijas un anulē esošos API žetonus.';

  @override
  String mobileAddedDate(Object date) {
    return 'Pievienot $date';
  }

  @override
  String get mobileRemoveAuthenticator => 'Atbrīvoties no autentiskuma';

  @override
  String get mobileAddAuthenticator => 'Pievienot autentiskumu';

  @override
  String get mobileSetupMfa => 'Izveidojiet MFA';

  @override
  String mobileRecoveryRemaining(Object count) {
    return '$count neizmantoto atgūšanas kodu';
  }

  @override
  String get mobileReplaceRecovery => 'Atgūšanas kodu aizstāšana';

  @override
  String get mobileTurnOffMfa => 'Atvērt MFA';

  @override
  String get mobileApiAccess => 'API Iepazīšanās';

  @override
  String get mobileApiHelp =>
      'Izveidojiet integrācijas sertifikātus ar jūsu konta atļaujām.';

  @override
  String get mobileReadWrite => 'Lasīt un rakstīt';

  @override
  String get mobileReadOnly => 'Lasīt tikai';

  @override
  String get mobileExpires => 'Izbeigšanās';

  @override
  String get mobileInactive => 'Neaktīvs';

  @override
  String get mobileRevokeToken => 'Atcelt Token';

  @override
  String get mobileCreateToken => 'API Izveidojiet savu karti';

  @override
  String get mobileDeleteAccount => 'Izslēgt kontu';

  @override
  String get mobileDeleteWorkspaceHelp =>
      'Izdzēsiet savu kontu un piekļuvi tās darba telpai, ieskaitot apakšlietotājiem. Visas sesijas beidzas. Šo darbību nevar atcelt lietotnē.';

  @override
  String get mobileDeleteSelfHelp =>
      'Izdzēsiet savu kontu un pārtrauciet tās sesijas. Šo darbību nevar atcelt lietotnē.';

  @override
  String get mobileDeleteMyAccount => 'Izdzēsiet manu kontu';

  @override
  String get mobilePasswordOnly =>
      'Nākotnes pieteikšanās būs nepieciešama tikai jūsu paroli.';

  @override
  String get mobileRecoveryReplaced =>
      'Jūsu iepriekšējie atgūšanas kodi vairs nedarbosies.';

  @override
  String get mobileTokenName => 'Toksīns Nosaukums';

  @override
  String get mobileAuthenticatorName => 'Autentificētāja vārds';

  @override
  String get mobileEnterName => 'Ievadiet savu vārdu.';

  @override
  String get mobileAccess => 'Pieejamība';

  @override
  String get mobileExpiresAfter => 'Izbeidzas pēc';

  @override
  String mobileDays(Object count) {
    return '$count dienas';
  }

  @override
  String get mobileCurrentPassword => 'Pašreizējā parole';

  @override
  String get mobileEnterPassword => 'Ievadiet savu paroli.';

  @override
  String get mobileAuthenticatorOrRecovery =>
      'Autentificētājs vai atgūšanas kods';

  @override
  String get mobileEnterVerification => 'Ievadiet savu verifikācijas kodu.';

  @override
  String get mobileDeleteConfirmation =>
      'Es saprotu, ka mans konts un darba vietas piekļuve tiks dzēsta.';

  @override
  String get mobileContinue => 'Turpināt';

  @override
  String get mobileSixDigits => 'Ievadiet visus 6 ciparus.';

  @override
  String get mobileConnectAuthenticator => 'Pievienojiet savu autentisko';

  @override
  String get mobileScanQrHelp =>
      'Skenējiet QR kodu ar citu ierīci vai kopējiet iestatīšanas atslēgu autentifikācijas lietotnē. Iestatīšanas sesija beigsies pēc 10 minūtēm.';

  @override
  String get mobileCopySetup => 'Kopēt iestatīšanas atslēgu';

  @override
  String get mobileNewAuthenticatorCode =>
      'Jaunais autentiskās informācijas kods';

  @override
  String get mobileVerifying => 'Pārbaudīt…';

  @override
  String get mobileConfirm => 'Apstiprināt';

  @override
  String get mobileVerifySignIn => 'Apstipriniet pieteikšanos';

  @override
  String get mobileUnusedRecovery =>
      'Ievadiet vienu no jūsu neizmantoto atgūšanas kodiem.';

  @override
  String get mobileAuthenticatorInstructions =>
      'Ievadiet sešu ciparu kodu no jūsu autentificēšanas lietojumprogrammas.';

  @override
  String get mobileRecoveryCode => 'Atkopšanas kods';

  @override
  String get mobileAuthenticatorCode => 'Autentifikācijas lietotnes kods';

  @override
  String get mobileCompleteRecovery => 'Ievadiet pilnu atgūšanas kodu.';

  @override
  String get mobileVerifyAndSignIn => 'Apstiprināt un pieteikties';

  @override
  String get mobileUseAuthenticator => 'Izmantojiet autentifikācijas kodu';

  @override
  String get mobileUseRecovery => 'Izmantot atkopšanas kodu';

  @override
  String get mobileBackSignIn => 'Atpakaļ uz pieteikšanos';

  @override
  String get mobileName => 'Nosaukums';

  @override
  String get mobileCallingCode => 'Valsts kods';

  @override
  String get mobileMobileNumber => 'Mobilā tālruņa numurs';

  @override
  String get mobileAddress => 'Adrese';

  @override
  String get mobileCountry => 'Valsts';

  @override
  String get mobileState => 'Valsts / Provinces';

  @override
  String get mobileCity => 'Pilsēta';

  @override
  String get mobilePostcode => 'Pasta kods';

  @override
  String get mobileChangePassword => 'Mainīt paroli';

  @override
  String get mobileRequired => 'Šī lauka nepieciešamība.';

  @override
  String get mobileValidEmail => 'Ievadiet derīgu angļu e-pasta adresi.';

  @override
  String get mobilePasswordSessions =>
      'Mainot savu paroli, jūs izslēdzat no visām sesijām.';

  @override
  String get mobileNewPassword => 'Jauna parole';

  @override
  String get mobilePasswordCharacters => 'Izmantojiet 6–72 angļu rakstzīmes.';

  @override
  String get mobileDifferentPassword => 'Izvēlieties citu paroli.';

  @override
  String get mobileConfirmPassword => 'Apstiprināt Jauna parole';

  @override
  String get mobilePasswordMismatch => 'Paroles neatbilst.';

  @override
  String get mobileChangesSaved => 'Izmaiņas glābj';

  @override
  String get mobileLanguageCodeHelp =>
      'Ievadiet valodas kodu, piemēram, en vai hi.';

  @override
  String get mobileReload => 'Reload';

  @override
  String get mobileEnterYourName => 'Ievadiet savu vārdu.';

  @override
  String get mobileEnterCallingCode => 'Ievadiet zvanīšanas kodu.';

  @override
  String get mobileValidMobile => 'Ievadiet derīgu mobilo tālruņa numuru.';

  @override
  String get mobileSaveProfile => 'Saglabāt profilu';

  @override
  String get mobileDisplayPreferences => 'Rādīt preferences';

  @override
  String get mobileDateFormat => 'Datuma formāts';

  @override
  String get mobileTimeFormat => 'Laika formāts';

  @override
  String get mobileDistanceUnit => 'Attāluma vienība';

  @override
  String get mobileTextDirection => 'Teksta virziens';

  @override
  String get mobileTimeOffset => 'Laika zona offset';

  @override
  String get mobileLanguageCode => 'Valodas kods';

  @override
  String get mobileSavePreferences => 'Saglabāt preferences';

  @override
  String get mobileProofAccountChanged =>
      'Konta piekļuve mainījusies. Atkārtoti atveriet šo ceļojuma pierādījumu.';

  @override
  String get mobileActivity => 'Aktivitātes';

  @override
  String get mobileAllStatuses => 'Visi statūti';

  @override
  String get mobileApproximateRoute =>
      'Aptuvenā stop secība • numurēti apstājas';

  @override
  String get mobileAttention => 'Uzmanība';

  @override
  String get mobileChooseRoute => 'Izvēlies maršrutu';

  @override
  String get mobileValidSchedule => 'Izvēlieties derīgu grafiku.';

  @override
  String get mobileValidStartTime => 'Izvēlieties derīgu sākuma laiku.';

  @override
  String get mobileChooseVehicle => 'Izvēlies transportlīdzekli';

  @override
  String get mobileChooseVehicleRoute =>
      'Izvēlies maršrutu un transportlīdzekli.';

  @override
  String get mobileChooseEligibleVehicle =>
      'Izvēlies atbilstošu transportlīdzekli';

  @override
  String get mobileEndDateAfterStart =>
      'Izvēlieties beigu datumu sākuma datumā vai pēc tā.';

  @override
  String get mobileChooseWeekday => 'Izvēlieties vismaz vienu nedēļas dienu.';

  @override
  String get mobileChooseDate => 'Izvēlies datumu';

  @override
  String get mobileChooseDateRange => 'Izvēlies datumu Range';

  @override
  String get mobileChooseDay => 'Izvēlies dienu';

  @override
  String get mobileMultiDayHelp =>
      'Izvēlieties sākuma un beigu datumu un laiku daudzdienu ceļojumam.';

  @override
  String get mobileFutureDate => 'Izvēlieties šodien vai vēlāk.';

  @override
  String get mobileCompleted => 'Pabeigts';

  @override
  String get mobileCompletionAfterStart => 'Pabeigšana ir jāveic pēc sākuma.';

  @override
  String get mobileCreateRouteFirst =>
      'Izveidojiet maršrutu, lai sāktu plānošanu.';

  @override
  String get mobileCreateSchedule => 'Izveidot grafiku';

  @override
  String get mobileCreateTrip => 'Izveidot Trip';

  @override
  String get mobileDeleteSchedule => 'Izslēgt grafiku';

  @override
  String get mobileDiscardChanges => 'Izslēgt izmaiņas';

  @override
  String get mobileDiscardTrip => 'Vai mainīt ceļojumu?';

  @override
  String get mobileEditRecurring => 'Edit Atkārtota grafika';

  @override
  String get mobileEditSchedule => 'Edit grafiks';

  @override
  String get mobileEndDate => 'Beigu datums';

  @override
  String get mobileEndSchedule => 'Beigu grafiks';

  @override
  String get mobileEndTime => 'End Laiks';

  @override
  String get mobileEndTimeAfterStart =>
      'Beigu laiks ir vēlāk nekā sākuma laiks.';

  @override
  String get mobileEndsOptional => 'Pabeigta (vēlams no';

  @override
  String get mobileTripTitleLength =>
      'Ievadiet nosaukumu no 2 līdz 120 rakstzīmēm.';

  @override
  String get mobileAtLeastTwo => 'Ievadiet vismaz 2 rakstzīmes';

  @override
  String get mobileAtLeastThree => 'Ievadiet vismaz 3 rakstzīmes';

  @override
  String get mobileExpandRoute => 'Paplašināt maršrutu karti';

  @override
  String get mobileFitRoute => 'Pareizais ceļš';

  @override
  String get mobileNoGpsPlanning =>
      'GPS nav saistīts. Ceļojumu var plānot, bet tiešraidi nebūs pieejami.';

  @override
  String get mobileKeepEditing => 'Turpiniet rediģēt';

  @override
  String get mobileKeepSchedule => 'Saglabājiet grafiku';

  @override
  String get mobileLastKnownPosition =>
      'Pēdējā zināma transportlīdzekļa atrašanās vieta';

  @override
  String get mobileLatestStart => 'Pēdējais sākuma laiks';

  @override
  String get mobileNextMonth => 'Nākamais mēnesis';

  @override
  String get mobileNoEligible => 'Nav pieejams atbilstīgs transportlīdzeklis.';

  @override
  String get mobileNoEligibleHelp =>
      'Nav pieejams atbilstīgs transportlīdzeklis. Pirms plānošanas aktivizējiet aktīvo transportlīdzekli ar aktīvu vadītāju.';

  @override
  String get mobileNoRecordsView => 'Nav ierakstu par šo viedokli.';

  @override
  String get mobileNoRouteGps =>
      'Šajā braucienā nav pieejamas ne maršruta, ne GPS koordinātas.';

  @override
  String get mobileStopsWithoutGeometry =>
      'Numurēti apstāšanās • maršruta ģeometrija nav pieejama';

  @override
  String get mobilePause => 'Pauzēt';

  @override
  String get mobilePlanTrip => 'Trip plāns';

  @override
  String get mobilePlannedNumbered =>
      'Plānotais maršruts • numurēti apstāšanās';

  @override
  String get mobilePreviousMonth => 'Iepriekšējais mēnesis';

  @override
  String get mobileReasonRemark => 'Iemesls / piezīme';

  @override
  String get mobileRecurring => 'Atkārtojas';

  @override
  String get mobileRecurringSchedule => 'Atkārtota grafika';

  @override
  String get mobileRecurringActions => 'Atkārtoti rīkojoties grafiks';

  @override
  String get mobileRefreshPlanning => 'Atjaunošanas plānošanas iespējas';

  @override
  String get mobileRefreshSchedule =>
      'Atjauniniet šo grafiku pirms to rediģēšanas.';

  @override
  String get mobileRemarkOptional => 'Iepazīšanās ar (vēlams)';

  @override
  String get mobileRemoveEndDate => 'Izdzēst beigu datumu';

  @override
  String get mobileRepeatOn => 'Atkārtojiet';

  @override
  String get mobileResume => 'Rezumē';

  @override
  String get mobileRoute => 'Maršruts';

  @override
  String get mobileRunning => 'Kustībā';

  @override
  String get mobileSaveShareProof => 'Saglabāt vai koplietot pierādījumu';

  @override
  String get mobileSaveSchedule => 'Saglabājiet grafiku';

  @override
  String get mobileSchedule => 'grafiks';

  @override
  String get mobileScheduleSaved => 'Glābšanas grafiks';

  @override
  String get mobileSearchRoutes => 'Meklēt maršrutus';

  @override
  String get mobileSearchVehicleDriver =>
      'Meklēt transportlīdzekli, plāksni vai vadītāja';

  @override
  String get mobileSkipDates => 'Skip datumi (vēlams)';

  @override
  String get mobileSkipDatesRange =>
      'Pārejas datumiem jābūt plānotās datumu diapazonā.';

  @override
  String get mobileStartTime => 'Sākt Laiks';

  @override
  String get mobileStarts => 'Sākums';

  @override
  String get mobileStatus => 'Statuss';

  @override
  String get mobileSubmittedProofs => 'Iesniegtie pierādījumi';

  @override
  String get mobileAnyTimeDay =>
      'Autovadītājs var sākt braukt jebkurā laikā izvēlētajā dienā.';

  @override
  String get mobileStartWindowHelp =>
      'Autovadītājs var sākt šajā laika logā. Logu beigas nav ceļojuma pabeigšanas laiks.';

  @override
  String get mobileRequestFailed =>
      'Pieprasījumu nevarēja pabeigt. Lūdzu, atdzesējiet un mēģiniet vēlreiz.';

  @override
  String get mobileRouteUnavailable =>
      'Saglabātais maršruts nav pieejams plānošanai. Atjauniniet maršrutus un mēģiniet vēlreiz.';

  @override
  String get mobileAccountTimeHelp =>
      'Ceļojums sākas konkrētā laikā konta laika zonā.';

  @override
  String get mobilePdfPreviewFailed =>
      'Šo PDF nevarēja iepriekš skatīt. Izmantojiet glabāt vai koplietot, lai atvērtu to citā lietotnē.';

  @override
  String get mobileImagePreviewFailed =>
      'Šo attēlu nevarēja iepriekš apskatīt. Izmantojiet glabāt vai koplietot, lai atvērtu to citā lietotnē.';

  @override
  String get mobileToday => 'Šodien';

  @override
  String get mobileTripCreated => 'Trips izveidots';

  @override
  String get mobileTripDetails => 'Trip detaļas';

  @override
  String get mobileTripRoute => 'Triple maršruts';

  @override
  String get mobileTripTitle => 'Trip nosaukums';

  @override
  String get mobileProofShareFailed =>
      'Es nespēju dalīties ar šiem pierādījumiem. Lūdzu mēģiniet vēlreiz.';

  @override
  String get mobileUnavailableVehicles => 'Nepieejami transportlīdzekļi';

  @override
  String get mobileMaxSkipDates => 'Izmantojiet ne vairāk kā 100 skip datumus';

  @override
  String get mobileRemarkLength =>
      'Izmantojiet ne vairāk kā 600 rakstzīmes komentāram.';

  @override
  String get mobileValidDates =>
      'Izmantojiet derīgos datumus YYY-MM-DD formātā';

  @override
  String get mobileVehicleGpsPosition => 'GPS Automašīnas';

  @override
  String get mobileVehicleDriver => 'Transportlīdzeklis un vadītājs';

  @override
  String get mobileVehicleRoute => 'Transportlīdzeklis un maršruts';

  @override
  String get mobileViewTrip => 'Skatīt Trip';

  @override
  String get mobileDatesPerLine => 'YYYY-MM-DD, viena datuma uz līnijas';

  @override
  String get mobileDiscardPlanningHelp =>
      'Jūsu neuzglabātās plānošanas izmaiņas tiks zaudētas. Ietaupītie maršruti paliks pieejami.';

  @override
  String mobileTimesTimezone(Object timezone) {
    return 'Laika apstākļi $timezone.';
  }

  @override
  String mobileStopsCount(Object count) {
    return '$count apstāšanās';
  }

  @override
  String mobileTripsCount(Object count) {
    return '$count trīskārši';
  }

  @override
  String mobileLoadMoreCount(Object loaded, Object total) {
    return 'Lejupielādēt vairāk ($loaded no $total)';
  }

  @override
  String mobileScheduledDate(Object date) {
    return 'Iesniegums: $date';
  }

  @override
  String mobileEndsDate(Object date) {
    return 'Pabeigta: $date';
  }

  @override
  String mobileNextDate(Object date) {
    return 'Nākamais: $date';
  }

  @override
  String mobileGpsStatus(Object status) {
    return 'Automašīnas GPS: $status';
  }

  @override
  String mobileLastPosition(Object date) {
    return 'Pēdējā vieta: $date';
  }

  @override
  String mobileActualDistance(Object distance) {
    return 'Pašreizējais attālums: $distance km';
  }

  @override
  String mobileTripScore(Object value) {
    return 'Ceļojuma rezultāti: $value';
  }

  @override
  String mobileStopsProgress(Object completed, Object total) {
    return '$completed/$total apstāšanās';
  }

  @override
  String mobileScheduleAction(Object action) {
    return '$action Atkārtota grafika?';
  }

  @override
  String get dateRangeSelect => 'Atlasīt Datumu diapazons';

  @override
  String get dateRangeChoose => 'Izvēlies datumu Range';

  @override
  String get dateTimeRangeChoose => 'Izvēlieties datumu un laika diapazonu';

  @override
  String get dateRangeFrom => 'No';

  @override
  String get dateRangeTo => 'Līdz';

  @override
  String get dateRangeSelected => 'Izvēlētais diapazons';

  @override
  String get dateRangeStartTime => 'Sākt Laiks';

  @override
  String get dateRangeEndTime => 'End Laiks';

  @override
  String get dateRangeSelectStartTime => 'Izvēlieties sākuma laiku';

  @override
  String get dateRangeSelectEndTime => 'Izvēlieties beigu laiku';

  @override
  String get dateRangeInvalidTime => 'Pabeigšanas laiks ir pēc sākuma laika.';

  @override
  String get dateRangeCustom => 'Custom';

  @override
  String get dateRangeLastHour => 'Pēdējā stunda';

  @override
  String get dateRangeLast3Hours => 'Pēdējās 3 stundas';

  @override
  String get dateRangeLast6Hours => 'Pēdējās 6 stundas';

  @override
  String get dateRangeLast12Hours => 'Pēdējās 12 stundas';

  @override
  String get dateRangeLast24Hours => 'Pēdējās 24 stundas';

  @override
  String get dateRangeToday => 'Šodien';

  @override
  String get dateRangeYesterday => 'Vakar';

  @override
  String get dateRangeThisWeek => 'Šonedēļ';

  @override
  String get dateRangeLastWeek => 'Pagājušā nedēļa';

  @override
  String get dateRangeLast7Days => 'Pēdējās 7 dienas';

  @override
  String get dateRangeLast30Days => 'Pēdējās 30 dienas';

  @override
  String get apply => 'Lietot';

  @override
  String get calendarToday => 'Šodien';

  @override
  String get calendarPreviousMonth => 'Iepriekšējais mēnesis';

  @override
  String get calendarNextMonth => 'Nākamais mēnesis';

  @override
  String get calendarExpiry => 'Expiry';

  @override
  String get legacyUi869d62ddcd => ' Lai atvieglotu pogu.';

  @override
  String get legacyUi7f4f41c8c3 => '#RRGGBB';

  @override
  String get legacyUi9515360684 => '+ Pievienot jaunu ierīci';

  @override
  String get legacyUi6116c134de => '+ Izveidojiet jaunu plānu';

  @override
  String get legacyUic10e9a1c41 => '+ Izveidojiet jaunu lietotāju';

  @override
  String get legacyUi5e9a7040e4 => '2 skaitļi';

  @override
  String get legacyUia0483eec37 => '3 skaitļi';

  @override
  String get legacyUi3994dbd48e => '6–35 rakstzīmes';

  @override
  String get legacyUi250e268e83 => '7 līdz 15 skaitļi';

  @override
  String get legacyUie69a9a5ee9 => '7 dienu lietošana';

  @override
  String get legacyUib8cee60c75 =>
      'Apakšlietotājs var izmantot tikai funkcijas un ziņojumus, kas pieejami jūsu kontam. Iestatījumi un konta drošība joprojām ir pieejama.';

  @override
  String get legacyUif0ee13e963 => 'Ierobežota piekļuve';

  @override
  String get legacyUi6e702cb4e0 => 'Konta statuss';

  @override
  String get legacyUi6d6eba9279 => 'Konta piekļuve';

  @override
  String get legacyUi82cf8a5fc7 => 'Konta iestatījumi';

  @override
  String get legacyUi9beb96dac8 => 'Atzīšana';

  @override
  String get legacyUibf539b1d10 => 'Acme Logistics Pvt. Ltd.';

  @override
  String get legacyUic3cd636a58 => 'Darbības';

  @override
  String get legacyUia733b809d2 => 'Aktīvs';

  @override
  String get legacyUi15cf579b89 => 'Aktīvā ilgums';

  @override
  String get legacyUifaa171bc07 => 'Aktīvs Transportlīdzeklis';

  @override
  String get legacyUibde34d0278 => 'Aktīvs Statuss';

  @override
  String get legacyUi14c5b09cd4 => 'Aktivitātes detaļas';

  @override
  String get legacyUifbed23bc25 => 'Darbību žurnāli';

  @override
  String get legacyUie35effbf63 => 'Aktivitātes datums Range';

  @override
  String get legacyUicbd19b5c39 => 'Aktieris';

  @override
  String get legacyUi7980ca2475 => 'Lietotājs Aktieris';

  @override
  String get legacyUi4ac5084db4 => 'Iekļaut ierīci vai SIM';

  @override
  String get legacyUiaa752d14b8 => 'Pievienot Vadītājs';

  @override
  String get legacyUi224f2486e6 => 'Pievienot inventāru';

  @override
  String get legacyUi1836b111cd => 'Pievienot Meta Row';

  @override
  String get legacyUi31dd5bb29e => 'Pievienot jaunu komandu';

  @override
  String get legacyUi47b2149c9c => 'Pievienojiet plānu';

  @override
  String get legacyUic08d1e9d3f => 'Pievienojiet sensoru';

  @override
  String get legacyUi12071f1c87 =>
      'Pievienojiet jaunu plānu vai mainiet meklēšanu.';

  @override
  String get legacyUic0c181937e => 'Pievienot atribūtu';

  @override
  String get legacyUi5367d642e2 => 'Pievienot kredītus';

  @override
  String get legacyUi1fa55e4562 => 'Pievienot metadatu row';

  @override
  String get legacyUi7be087b7a7 => 'Pievienojiet pierādījumus';

  @override
  String get legacyUib68734c259 => 'Pievienot';

  @override
  String get legacyUi41b5f2e6ae => 'Papildu piezīmes';

  @override
  String get legacyUid5e920a5cb => 'Adreses līnija';

  @override
  String get legacyUi7748043229 => 'Atbilstība adresei un ģeogrāfijas datiem.';

  @override
  String get legacyUi4faa35048a => 'Admin login pieprasījums ir pabeigts.';

  @override
  String get legacyUi1eda23758b => 'Administrators';

  @override
  String get legacyUi3df513225f => 'Administrators ir izveidojis.';

  @override
  String get legacyUif981236722 => 'Ietekmētās transportlīdzekļu';

  @override
  String get legacyUib7fb586ff2 => 'lidostā';

  @override
  String get legacyUi25f8c55de8 => 'Alarmēt';

  @override
  String get legacyUib5faca3a78 => 'Brīdinājuma veids';

  @override
  String get legacyUic03d80790d => 'Visi atzīst';

  @override
  String get legacyUi0b313a76be => 'Visas valstis';

  @override
  String get legacyUiffeed47b5a => 'Visi piegādātāji';

  @override
  String get legacyUi4745c5dce5 => 'Visu laiku';

  @override
  String get legacyUieb672cb3ba => 'Visi veidi';

  @override
  String get legacyUib4f25a1426 => 'Visi lietotāji';

  @override
  String get legacyUidd9eb32418 => 'Visi Transportlīdzekļi';

  @override
  String get legacyUi060be00f4f => 'Visas kategorijas';

  @override
  String get legacyUi0aaede0bb1 => 'Visi paziņojumi ir atzīmēti kā lasīti.';

  @override
  String get legacyUi30c8a0fc9c => 'Visiem tipiem';

  @override
  String get legacyUice832d9b31 => 'Visi lietotāji';

  @override
  String get legacyUie512a2f10a => 'Atļaut vēsturi';

  @override
  String get legacyUif8f993b052 => 'Atļaut piekļuvi vēstures maršrutu.';

  @override
  String get legacyUi1ffee134b1 =>
      'Ļauj apmeklētājiem pierakstīties demo darba telpā.';

  @override
  String get legacyUie5d30dc481 => 'Pieļaujamais diapazons: 10–300';

  @override
  String get legacyUi22786d42cc => 'Augstums';

  @override
  String get legacyUi43dc8532f7 => 'Summas';

  @override
  String get legacyUi76aa32f207 => 'Summas *';

  @override
  String get legacyUia01154a861 => 'Apjoms pārsniedz';

  @override
  String get legacyUi7d66157b06 => 'Summai jābūt starp 0.01 un 9999999.99';

  @override
  String get legacyUib34440b2cd => 'Apjoms pārsniedz';

  @override
  String get legacyUib757c50159 => 'Atbalsta līdz 2 decimāldaļām';

  @override
  String get legacyUic8c3ba95bb =>
      'Analīze parādīsies, kad maksājumi ir pieejami.';

  @override
  String get legacyUif6c665f4fe =>
      'Analīze parādīsies, kad darījumi būs pieejami.';

  @override
  String get legacyUi6b2a78a8f7 => 'Lietot Filtri';

  @override
  String get legacyUi2444928438 => 'piešķiršana';

  @override
  String get legacyUi561f6317fe => 'Atzīmēt autovadītāju';

  @override
  String get legacyUi3d2183f9ae => 'Atvēlētais uzdevums';

  @override
  String get legacyUi5e97289597 => 'Izvēlies lietotāju';

  @override
  String get legacyUib8db201262 => 'Automašīnas piešķiršana';

  @override
  String get legacyUi20b5675c39 => 'Automašīnu piešķiršana';

  @override
  String get legacyUic403a13c66 =>
      'Atvēliet vienu vai vairākus transportlīdzekļus šim apakšlietotājam.';

  @override
  String get legacyUie12261bf18 =>
      'Izvēlieties šo lietotāju, lai izmantotu šo vadītāju.';

  @override
  String get legacyUi41c90cdeef =>
      'Izvēlieties lietotājus, kas ir piesaistīti šim transportlīdzeklim.';

  @override
  String get legacyUi32265d6dad =>
      'Atvēliet transportlīdzekļiem konfigurēt pamatpaziņojumus.';

  @override
  String get legacyUi117326ffd2 =>
      'Atvēliet transportlīdzekļiem konfigurēt ilguma paziņojumus.';

  @override
  String get legacyUi74dfd6593f =>
      'Atzīmējiet transportlīdzekļus, lai konfigurētu ģeofence paziņojumus.';

  @override
  String get legacyUi8c6586176a =>
      'Izvēlieties transportlīdzekļus, lai konfigurētu pārspīlētu paziņojumus.';

  @override
  String get legacyUi086854873d =>
      'Izvēlieties transportlīdzekļus, lai konfigurētu maršruta paziņojumus.';

  @override
  String get legacyUie24e824b68 => 'piešķirta';

  @override
  String get legacyUie94ba984c3 => 'Atvēlētie transportlīdzekļi';

  @override
  String get legacyUie55df441e8 => 'Atvēlētais';

  @override
  String get legacyUi0c686b74d7 =>
      'Vismaz 5 rakstzīmes. Izmaiņas tiek pārbaudītas.';

  @override
  String get legacyUi1afff0157c => 'Attiecības';

  @override
  String get legacyUi0c431f4969 => 'Attiecības ar failu';

  @override
  String get legacyUi137135dbf6 => 'Attiecības ar failiem';

  @override
  String get legacyUi2286866966 => 'URL nav pieejams.';

  @override
  String get legacyUib6b6277691 => 'Attiecības ceļa nav pieejamas.';

  @override
  String get legacyUi1b30607d41 => 'Atribūts atslēgām jābūt unikālas.';

  @override
  String get legacyUia6652617f2 => 'Atribūts';

  @override
  String get legacyUi7c62a14244 => 'pieejamība';

  @override
  String get legacyUicdc93143c6 => 'Avg';

  @override
  String get legacyUib1ff8731de => 'Avg Ātrums';

  @override
  String get legacyUi3e6e9b59e4 => 'Atpakaļ Tokens';

  @override
  String get legacyUib15950ccc9 => 'Atpakaļ Tokens';

  @override
  String get legacyUief5c48114b => 'Pārbaudīts aizmugurējais';

  @override
  String get legacyUidd96994d01 => 'Backup';

  @override
  String get legacyUi775fe0e609 => 'Datu saglabāšana / Backup';

  @override
  String get legacyUi17ef50d8f8 => 'Bankas pārskaitījums';

  @override
  String get legacyUi1007a1a728 => 'Bank ref / UTR / darījuma ID';

  @override
  String get legacyUi5be1ae92e8 => 'Bankas pārskaitījums / UTR / darījumu ref';

  @override
  String get legacyUi6b57349e97 => 'URL iestatījumi';

  @override
  String get legacyUiaa2c96dacf => 'Bāzes';

  @override
  String get legacyUic73c27be48 => 'Datoru konta autentifikācijas pamats.';

  @override
  String get legacyUi904d23cb6a => 'Jaunas automašīnas identifikācijas pamats.';

  @override
  String get legacyUi99613c74ce => 'Bloķēts';

  @override
  String get legacyUi584522b903 => 'Preču zīme un kontaktinformācija';

  @override
  String get legacyUibfc8921ede => 'Krāsu zīmols';

  @override
  String get legacyUi54a2cf5e63 => 'Browsers';

  @override
  String get legacyUi73e0b16797 =>
      'Browsera tab ikonā. ICO, PNG vai SVG. Maksimālais izmērs 2 MB.';

  @override
  String get legacyUicfadbd7a57 => 'par';

  @override
  String get legacyUi42878ce3fa => 'CPU lietošana';

  @override
  String get legacyUi37efa8a990 => 'Kafijas';

  @override
  String get legacyUi26b937c51d => 'Atcelt pieteikumu par atjaunošanu?';

  @override
  String get legacyUi84837a2168 => 'Atcelt pieprasījumu';

  @override
  String get legacyUi2738a0a1db =>
      'Nav iespējams ielādēt komandas bez transportlīdzekļa detaļām.';

  @override
  String get legacyUi4d4ce73b15 => 'Kartes';

  @override
  String get legacyUi758ec54e43 => 'Cash';

  @override
  String get legacyUi6ccb60071b => 'Kategorijas';

  @override
  String get legacyUi49289db43e => 'Mainīt paroli';

  @override
  String get legacyUi6fc0529f2d => 'Mainīt statusu';

  @override
  String get legacyUica5df1dad1 => 'Izvēlieties datumu laika diapazonu';

  @override
  String get legacyUid2174d8075 => 'Izvēlies Replay Range';

  @override
  String get legacyUi66542fe55c =>
      'Izvēlieties plānu, reģistrācijas datumu un iemeslu no 5 līdz 500 rakstzīmēm.';

  @override
  String get legacyUi7db804aa37 =>
      'Izvēlieties transportlīdzekļus, derīguma termiņa beigām un koplietošanas iespējas.';

  @override
  String get legacyUi037c5eba86 => 'Pilsēta (optional)';

  @override
  String get legacyUief153831d1 => 'Pilsēta ir obligāts';

  @override
  String get legacyUi8da6bb0466 => 'Tīrīšana pabeigta';

  @override
  String get legacyUi381c4bf1d4 => 'Skaidri filtri';

  @override
  String get legacyUicdb64ef80e => 'Notīrīt datumu diapazonu';

  @override
  String get legacyUid3c69afc35 => 'Skaidri datumi';

  @override
  String get legacyUi1bf7452cd6 => 'skaidrs iznākums';

  @override
  String get legacyUi40b66a41b8 => 'Skaidrs izbeigšanās datums';

  @override
  String get legacyUi92e60a4db3 => 'Notīrīt Atkārtojums';

  @override
  String get legacyUi53dde4f2c0 =>
      'Klientu ieņēmumi parādīsies pēc maksājumu ierakstīšanas.';

  @override
  String get legacyUide4e7f6fad => 'Aizvērtā kastīte';

  @override
  String get legacyUi3dc631324c => 'Tuvākā karte';

  @override
  String get legacyUid75dc68bbd => 'Klusēšanas';

  @override
  String get legacyUiadac69379a => 'Kodu';

  @override
  String get legacyUiea6ac41a6a => 'Kodei ir nepieciešama';

  @override
  String get legacyUi5b0f7590d0 => 'Savākti';

  @override
  String get legacyUi8901895fb1 => 'Komandas';

  @override
  String get legacyUif7e08456d0 => 'Komandas detaļas';

  @override
  String get legacyUi6c4cb3de03 => 'Komandas teksts';

  @override
  String get legacyUibfed234d46 => 'Komandas nav pieejamas';

  @override
  String get legacyUi45e5f3f72e => 'komandas';

  @override
  String get legacyUi7a1994999d => 'Uzņēmums';

  @override
  String get legacyUi8599f5cc48 => 'Uzņēmuma nosaukums';

  @override
  String get legacyUi1e5f7dc45c => 'Uzņēmuma nosaukums';

  @override
  String get legacyUib55887f633 => 'Uzņēmums atjaunināts';

  @override
  String get legacyUi657063c67c => 'Uzņēmums ir atjaunināts.';

  @override
  String get legacyUif1ab0a6f4e => 'Manuāli pilnībā';

  @override
  String get legacyUif14ebb39ce => 'Konfigurācijas versija';

  @override
  String get legacyUi755bea99c0 => 'Konfigurācija ir atjaunināta.';

  @override
  String get legacyUic69463a5a9 => 'Izveidojiet izejošo pasta piegādi.';

  @override
  String get legacyUic2d404cb7b => 'Apstiprināt paroli';

  @override
  String get legacyUiea3723a45c => 'Palielināta piekļuve';

  @override
  String get legacyUi4a7c565d4c => 'Apstiprināt paroli';

  @override
  String get legacyUi5febc18b54 => 'Paziņot par maksājumu';

  @override
  String get legacyUi05a7fffae1 => 'apstiprināt saņemto maksājumu';

  @override
  String get legacyUi90d96c7cec => 'Konfirmācijas frāze';

  @override
  String get legacyUic2f9b7b489 => 'savienots';

  @override
  String get legacyUib37456c453 => 'Kontaktinformācija';

  @override
  String get legacyUicc11b3a28f => 'Konteksts';

  @override
  String get legacyUi3cf29aa7f5 => 'Nepārtraukta idle';

  @override
  String get legacyUic352b92e1f => 'Nepārtraukta skriešana';

  @override
  String get legacyUi347d3dbf17 => 'Nepārtraukta apstāšanās';

  @override
  String get legacyUi49fdb038f4 => 'Kontrolēt to, ko skatītāji var redzēt.';

  @override
  String get legacyUi02c6c04dec => 'Kopā KML';

  @override
  String get legacyUi44fe06869f => 'Kopēt header';

  @override
  String get legacyUi3a9d77c901 => 'Nevarēja atvērt URL';

  @override
  String get legacyUi0c09a7eccc => 'Nevarēja atvērt piesaisti.';

  @override
  String get legacyUif2344997aa => 'Dokumentu nevar atvērt.';

  @override
  String get legacyUi2209ab63ce => 'Nevarēja atvērt failu.';

  @override
  String get legacyUi5905ce4109 => 'Nevarēja atvērt failu. Kopija no kopijas.';

  @override
  String get legacyUi9b09f53bdd => 'Nevarēja atvērt saiti.';

  @override
  String get legacyUi72be0e8616 => 'Nevarēja noņemt failu';

  @override
  String get legacyUi76e835f8c3 => 'Nevarēja izņemt failu.';

  @override
  String get legacyUiaef46d6729 => 'Nevarēja izlasīt izvēlēto failu';

  @override
  String get legacyUi280c98ccef => 'Valsts filtri';

  @override
  String get legacyUi1c9a9315c9 => 'Valsts ir obligāts';

  @override
  String get legacyUid82b56cad9 => 'Kurss';

  @override
  String get legacyUi6e157c5da4 => 'Izveidot';

  @override
  String get legacyUi318d1da4e0 => 'Izveidot Admin';

  @override
  String get legacyUi0a62dd4d37 => 'Izveidot Vadītājs';

  @override
  String get legacyUie3429ab78d => 'Izveidojiet ģeofēniju';

  @override
  String get legacyUidb7c457634 => 'Izveidojiet POI';

  @override
  String get legacyUicdd060d443 => 'Izveidojiet cenu plānu';

  @override
  String get legacyUi5d16c5ffd7 => 'Izveidot lietotāja apakšlīgumu';

  @override
  String get legacyUiafe9a7ae15 => 'Izveidot biļeti';

  @override
  String get legacyUib25c91fe61 => 'Izveidot lietotāju';

  @override
  String get legacyUi705b0946b2 => 'Izveidot transportlīdzekli';

  @override
  String get legacyUi22a6b9d964 =>
      'Izveidojiet vadības paneli no tīmekļa lietojumprogrammas, lai to apskatītu šeit.';

  @override
  String get legacyUi769479a4d5 =>
      'Izveidojiet publisku satiksmes saiti, lai kopīgotu automobiļu izsekošanu.';

  @override
  String get legacyUi50aab1f7b5 =>
      'Izveidojiet sensoru šim transportlīdzeklim.';

  @override
  String get legacyUi0d2cd08b59 => 'Izveidot administratoru';

  @override
  String get legacyUi6f876ff9c0 =>
      'Pirms eksporta izveidojiet vismaz vienu elementu.';

  @override
  String get legacyUic42adee4d7 => 'Izveidojiet ierīci, neatstājot šo formu';

  @override
  String get legacyUiaba922c9b5 => 'Izveidot Vadītājs';

  @override
  String get legacyUi6efd8652f4 =>
      'Izveidot autovadītājus, pārvaldīt piešķirtos transportlīdzekļus, dokumentus un vadītāja aktivitāti.';

  @override
  String get legacyUiba98384ac3 =>
      'Izveidojiet ģeofences, lai konfigurētu ģeofences paziņojumus.';

  @override
  String get legacyUif7b868f7d4 =>
      'Izveidojiet interešu punktus ar kategoriju, ikonu, krāsu un tolerances rādiusu.';

  @override
  String get legacyUie42ed33e33 =>
      'Izveidojiet cenu plānu, neatstājot šo veidlapu';

  @override
  String get legacyUie40f966076 =>
      'Rutīšu izveide manuāli vai no avota un galamērķa, ja to atbalsta.';

  @override
  String get legacyUi567e040ce2 =>
      'Izveidot maršrutus, lai konfigurētu maršruta novirzes paziņojumus.';

  @override
  String get legacyUica09bbf34d =>
      'Izveidojiet apakšlietotājus un kontrolējiet, kādām transportlīdzekļiem viņi var piekļūt.';

  @override
  String get legacyUi3afcbed7e6 => 'Izveidot biļeti';

  @override
  String get legacyUibdbcfa0af0 => 'Izveidot lietotāju';

  @override
  String get legacyUie7358de58e =>
      'Izveidot lietotāju, neatstājot šo transportlīdzekļa veidlapu';

  @override
  String get legacyUi505a950fbb => 'Izveidot transportlīdzekli';

  @override
  String get legacyUi1ef0c932b3 =>
      'Izveidojiet savu pirmo vadītāja, lai sāktu uzdevumus.';

  @override
  String get legacyUi7d3ca14313 =>
      'Izveidojiet savu pirmo ģeofence, lai definētu darbības robežas.';

  @override
  String get legacyUi60a39e1fde =>
      'Izveidojiet savu pirmo vietu, lai izsekotu darbības punktus.';

  @override
  String get legacyUi4fbf4f09cd =>
      'Izveidojiet savu pirmo apakšlietotāju, lai kopīgotu izvēlēto piekļuvi.';

  @override
  String get legacyUiaccf40c89b => 'Izveidota';

  @override
  String get legacyUia5682ef199 => 'Izveidojuši : ';

  @override
  String get legacyUi5db1542e68 => 'Izveidota uz';

  @override
  String get legacyUif1c69716be => 'Izveidots at';

  @override
  String get legacyUidd097a2297 => 'Credentials';

  @override
  String get legacyUi9f58b9e39b =>
      'Administrators varēs izmantot konfidencialitātes datus, lai reģistrētos OpenVTS.';

  @override
  String get legacyUiec535bab6f =>
      'Lietotājam ir jāizmanto autentiskās informācijas līdzekļi, lai reģistrētos OpenVTS.';

  @override
  String get legacyUi8a45d339a6 => 'Kredīts';

  @override
  String get legacyUic3dc6e3ef9 =>
      'Kredīts, maksājumi vai rēķinu atjauninājumi parādīsies šeit.';

  @override
  String get legacyUibfac50d642 => 'kredītu';

  @override
  String get legacyUie070de2244 => 'Monētas';

  @override
  String get legacyUiea4b114ac6 => 'Pašreizējā valsts';

  @override
  String get legacyUieeed986410 => 'Pašreizējais kredīts';

  @override
  String get legacyUibe1ac4e322 => 'Pašreizējais solis';

  @override
  String get legacyUi9c378938cd => 'Custom komandas';

  @override
  String get legacyUi28be3fd018 => 'Custom domēna';

  @override
  String get legacyUif130609dfc => 'Custom diapazons';

  @override
  String get legacyUia9d9e61bf2 =>
      'Pielāgota kategorija (piemēram, “pārdevējs”)';

  @override
  String get legacyUi0354c8896b => 'Custom domēna';

  @override
  String get legacyUi3a55eba66f => 'Pielāgotais domēns un zīmola krāsa.';

  @override
  String get legacyUi9f1d0368da => 'Klientu izbeigšanās';

  @override
  String get legacyUi1588fe44aa => 'Klientu izbeigšanās datums';

  @override
  String get legacyUib13a49701d => 'Klientu atjaunošanas pieprasījumi';

  @override
  String get legacyUi0c919bd08d => 'Klientu apkalpošanas pakalpojumi beidzas';

  @override
  String get legacyUidce04fd315 => 'Custom…';

  @override
  String get legacyUi118de3988f => 'Cutoff';

  @override
  String get legacyUi5c487cb2d8 =>
      'Dienas ienākumu punkti nav pieejami šajā diapazonā.';

  @override
  String get legacyUi99c0019cc6 => 'Tumšā logo';

  @override
  String get legacyUia167278399 => 'Tumšā logo atjauninājums';

  @override
  String get legacyUi2b197ef6be =>
      'Datu bāzes un dzīvo telemetrijas žurnāli parādīsies šeit.';

  @override
  String get legacyUi6bb4b674b3 => 'Datumu diapazons';

  @override
  String get legacyUie3d06ca6a1 => 'Datums Laika diapazons';

  @override
  String get legacyUic65ea4ae01 => 'Datumu diapazons';

  @override
  String get legacyUi853aab7f56 => 'Datums / Laiks';

  @override
  String get legacyUi842b7b5d71 => 'Datumi';

  @override
  String get legacyUi987b9ced08 => 'Diena';

  @override
  String get legacyUi82c29dd5fa => 'Dienas / nakts salīdzinājums';

  @override
  String get legacyUibfb1ba6e3e => 'Dienas / nakts diapazons';

  @override
  String get legacyUicf558941e0 => 'Parādi';

  @override
  String get legacyUibb3cec5175 => 'Deduce kredīti';

  @override
  String get legacyUi6bccca646f => 'dedukcija';

  @override
  String get legacyUi1dcab135ef => 'Dēls';

  @override
  String get legacyUi15462a4954 => 'Dublētie notikumi';

  @override
  String get legacyUi6184deb041 => 'Default plāns';

  @override
  String get legacyUiee1b9a9f23 => 'Izslēgt kontu';

  @override
  String get legacyUie81c14c990 => 'Dzēst Vadītājs';

  @override
  String get legacyUi749f8e14e3 => 'Izdzēst lietotāja zemāk';

  @override
  String get legacyUi0a0a90f6c5 => 'Izdzēst lietotāju';

  @override
  String get legacyUi4bcd1233a1 => 'Izslēgt admin';

  @override
  String get legacyUi6fd38c1fb9 => 'Izslēgt administratoru';

  @override
  String get legacyUie8df0b7902 => 'Dzēst Dokuments?';

  @override
  String get legacyUi4ecae3e148 => 'Dzēst Dokuments?';

  @override
  String get legacyUid1571af327 => 'Autovadītāja konta dzēšana';

  @override
  String get legacyUia34ada32da => 'Izslēgt sensoru';

  @override
  String get legacyUi1ce5593800 => 'Izdzēst šo dokumentu?';

  @override
  String get legacyUi6a58093cab => 'Trajektorijas savienojums';

  @override
  String get legacyUi9afe6c7b95 => 'Izdzēst lietotāju';

  @override
  String get legacyUif7ff7065a9 => 'Dzēst Transportlīdzeklis';

  @override
  String get legacyUi441bda6cd8 => 'Izslēgts';

  @override
  String get legacyUif7c094a571 => 'Izslēgti riteņi';

  @override
  String get legacyUic6bdaac949 => 'Delīnas';

  @override
  String get legacyUibc4f986ecb => 'Piegādes';

  @override
  String get legacyUi921a6f6b55 => 'Piegādes logs';

  @override
  String get legacyUib2c4e6cb46 => 'Demo Login';

  @override
  String get legacyUi4675a25777 => 'Demo login';

  @override
  String get legacyUi59013d16af => 'Aprakstiet pieprasījumu vai problēmu';

  @override
  String get legacyUi55f8ebc805 => 'Apraksts';

  @override
  String get legacyUi388de6fa3a => 'Apraksts (optional)';

  @override
  String get legacyUi763630a9ce => 'Apraksts ir nepieciešams.';

  @override
  String get legacyUi8a96cce5e5 =>
      'Apraksts jāietver vismaz vienā burtā vai ciparā.';

  @override
  String get legacyUidc3decbb93 => 'Detaļas';

  @override
  String get legacyUia5a74a6df0 => 'Ierīce';

  @override
  String get legacyUid69ba8a9eb => 'Dzīvoklis + SIM';

  @override
  String get legacyUic587837fda => 'Ierīce IMEI';

  @override
  String get legacyUif59a7a21bb => 'Ierīces instalācijas';

  @override
  String get legacyUi219288726d => 'Tikai šajā ierīcē';

  @override
  String get legacyUi554dd558bd => 'Ierīces kopsavilkums';

  @override
  String get legacyUi20d5df8b4a => 'Ierīces tips';

  @override
  String get legacyUi30de920ef1 => 'Ierīce izveidota un izvēlēta';

  @override
  String get legacyUi3c47b57c83 => 'Ierīces atbilde';

  @override
  String get legacyUi6d2870160a => 'Ierīce Laiks';

  @override
  String get legacyUi21fe5a18d0 => 'Ierīce atjaunināts.';

  @override
  String get legacyUidf485c8713 => 'Ierīces';

  @override
  String get legacyUibb73469225 => 'Izslēgt bez izdzēšot saiti.';

  @override
  String get legacyUid3e4b30e10 => 'Atbrīvošanās & Refresh';

  @override
  String get legacyUi427dc4f0cd => 'Atlaist jaunu administratoru?';

  @override
  String get legacyUid1b8679c63 => 'Atbrīvoties no jauniem lietotājiem?';

  @override
  String get legacyUi6012a2d760 => 'Izslēgt jaunu transportlīdzekli?';

  @override
  String get legacyUifb0a3e6787 => 'Disk izmantošana';

  @override
  String get legacyUi70afe9eff3 => 'Atteikšanās';

  @override
  String get legacyUi515aa7ad86 => 'Rādīt piešķirto ģeofence kontekstu.';

  @override
  String get legacyUi37bbdde1a6 => 'Rādīt ģeofenzijas robežas kartē';

  @override
  String get legacyUi2eebf5225a => 'Rādīt saglabātos maršrutus kartē';

  @override
  String get legacyUifb71a3779e => 'Attāluma multiplikators';

  @override
  String get legacyUib3262ecb53 => 'Attāluma variācijas';

  @override
  String get legacyUiac3f0eb0ea => 'Attālums / stundas';

  @override
  String get legacyUi2c21f68832 => 'Dokuments Tips';

  @override
  String get legacyUi7615530d7a => 'URL nav pieejams.';

  @override
  String get legacyUi6dad05c10e => 'Dokumentu darbības';

  @override
  String get legacyUibd9a0f027e => 'Dokuments dzēsts.';

  @override
  String get legacyUi3859bdaa8c => 'Dokumenta nosaukums';

  @override
  String get legacyUi300b6ef0cd => 'Dokuments Tips';

  @override
  String get legacyUi9b10914d8b => 'Domēna';

  @override
  String get legacyUifb349182fc => 'Domēns un krāsa';

  @override
  String get legacyUi8b58eea04e => 'Domēna un zīmola krāsa saglabāta';

  @override
  String get legacyUi0ec2ae5cda => 'Domēna, logotipu, favicon un zīmola krāsu.';

  @override
  String get legacyUibfa50c7a38 => 'Draw';

  @override
  String get legacyUi2e617aeb36 =>
      'Izveidojiet apļus, poligonus, taisnstūrus un līnijas robežas kartē.';

  @override
  String get legacyUid952b9d3da =>
      'Izveidojiet savu pirmo maršruta koridoru, lai sāktu izsekot.';

  @override
  String get legacyUi0ecf1d5bc0 => 'Driving';

  @override
  String get legacyUi845a6bd3ab => 'Autovadītāja profils';

  @override
  String get legacyUi450d68e4fe => 'Autovadītāja darbības';

  @override
  String get legacyUid1ba6aea38 => 'Autovadītājs ir iecelts.';

  @override
  String get legacyUifbaa386fbc =>
      'Autovadītāja uzdevums un profila aktivitāte parādīsies šeit.';

  @override
  String get legacyUi017bb97653 => 'Autovadītājs ir izveidots.';

  @override
  String get legacyUif8acdd5348 =>
      'Driver Creation vai driver updates parādīsies šeit.';

  @override
  String get legacyUib057fefdc2 => 'Vadītājs dzēsts.';

  @override
  String get legacyUi63a7342acd => 'Vadītājs Nosaukums';

  @override
  String get legacyUi8d30cc59a1 => 'Autovadītājs nav reģistrēts.';

  @override
  String get legacyUia010b0a25f => 'Autovadītājs ir atjaunināts.';

  @override
  String get legacyUifdd68e9960 => 'Autovadītāja darba telpa';

  @override
  String get legacyUi3d14659ca9 => 'Dry-run';

  @override
  String get legacyUi87bd16c150 => 'Dry-run pabeigta';

  @override
  String get legacyUi91310be76f => 'Dubaijā';

  @override
  String get legacyUi1370004da7 => 'ilgums';

  @override
  String get legacyUia051787af6 => 'Katram pielikumam jābūt 5 MB vai mazākam.';

  @override
  String get legacyUi9bb58b2d1b => 'Austrumu';

  @override
  String get legacyUi7de491bedc => 'Edit uzņēmums';

  @override
  String get legacyUi5b7faa9d61 => 'Edit ierīce';

  @override
  String get legacyUicf5ddc10b3 => 'Rediģēt Vadītājs';

  @override
  String get legacyUi13a7a7c3a7 => 'Edit plāns';

  @override
  String get legacyUicd280a41f7 => 'Rediģēt Profils';

  @override
  String get legacyUi19d57bd021 => 'Edit SIM izstāde';

  @override
  String get legacyUi4a0fe224b9 => 'Edit sensors';

  @override
  String get legacyUic8e262db5b => 'Edit Sub lietotājs';

  @override
  String get legacyUi38a1cb0f89 => 'Edit komandas biedrs';

  @override
  String get legacyUi0e457253ad => 'Edit lietotājs';

  @override
  String get legacyUib213eb6d7b => 'Edit transportlīdzeklis';

  @override
  String get legacyUid03750ccbf => 'Edit uzņēmums';

  @override
  String get legacyUi15141eab3a => 'Rediģēt Profils';

  @override
  String get legacyUi84add5b295 => 'E-pasts';

  @override
  String get legacyUi5c10b588a9 => 'E-pasts (optional)';

  @override
  String get legacyUi094f6a5934 => 'E-pasts vai lietotājvārds';

  @override
  String get legacyUi79d1feaf62 => 'E-pasta statuss';

  @override
  String get legacyUia674e88b73 => 'E-pasta pārbaude';

  @override
  String get legacyUic1feb155ec => 'Iespēja veikt demo login';

  @override
  String get legacyUi7cf7a0d02a => 'Iespēja publicēt parakstu';

  @override
  String get legacyUif6321257f1 => 'Izmantojiet šo publisko saiti.';

  @override
  String get legacyUid093b28018 => 'Atjaunināt / Refrigerate';

  @override
  String get legacyUi0af149c2ed => 'Šifrēšana';

  @override
  String get legacyUic1f65ddb75 => 'Motors';

  @override
  String get legacyUi49dda3d71a => 'Dzinēja stundas';

  @override
  String get legacyUi4c9c7856d1 => 'Ievadiet 6 ciparu kodu';

  @override
  String get legacyUibc96ad8350 =>
      'Ievadiet decimālo summu ar ne vairāk kā 2 decimālām vietām';

  @override
  String get legacyUib0e59c93d7 => 'Ievadiet derīgu summu.';

  @override
  String get legacyUi6d59e6aee7 => 'Ievadiet 5–500 rakstzīmju pārrunu iemeslu';

  @override
  String get legacyUi571c7347b7 => 'Ievadiet 5–500 rakstzīmju pārrunu iemeslu.';

  @override
  String get legacyUi18b809c9fb => 'Ievadiet komandas tekstu';

  @override
  String get legacyUid5cd51c7b9 => 'Ievadiet kredīta summu';

  @override
  String get legacyUibe7572b6c5 => 'Ieeja valstī vai teritorijā';

  @override
  String get legacyUid148321ad7 => 'Ievadiet 6 ciparu kodu';

  @override
  String get legacyUi0d639c50f1 =>
      'Ievadiet 6 ciparu kodu, ko mēs jums nosūtījām';

  @override
  String get legacyUi6d1e849865 => 'OTP ierakstiet savu reģistrēto kontaktu.';

  @override
  String get legacyUied634c4edc =>
      'Ievadiet e-pasta adresi vai lietotājvārdu, ko izmantojāt, lai pieteiktos. Ja konts pastāv, mēs nosūtīsim laiku ierobežotu atkārtot saiti.';

  @override
  String get legacyUi1378167d52 => 'Ievadiet savu paroli';

  @override
  String get legacyUib6334ab817 => 'Ievadiet savu lietotājvārdu vai e-pastu';

  @override
  String get legacyUic7fb317725 => 'Entitātes';

  @override
  String get legacyUi04d694e298 => 'Entitātes ID';

  @override
  String get legacyUi948542c1d6 => 'Kļūda / Kritiska';

  @override
  String get legacyUic250d77524 => 'Notikuma detaļas';

  @override
  String get legacyUi894b1c749d => 'Notikuma ID';

  @override
  String get legacyUif8e451a5d0 => 'Neiespējami notikumi';

  @override
  String get legacyUief09596668 => 'Izbraukšana Demo';

  @override
  String get legacyUia689a999a5 => 'Izbeigta';

  @override
  String get legacyUib98d67213b => 'Izdzīvošana';

  @override
  String get legacyUi57fe01159c => 'Izbeigšanās datums (vēlams)';

  @override
  String get legacyUi1275b51587 => 'Izbeigšanās datums / laiks';

  @override
  String get legacyUi6b440cd506 => 'Izbeigšanās datums';

  @override
  String get legacyUic9f6710324 => 'Izteikums ir jāveic nākotnē.';

  @override
  String get legacyUif3e4fadb9e => 'Eksportēt';

  @override
  String get legacyUi416a52a386 => 'Eksportēt KML';

  @override
  String get legacyUi09b28aeb8d => 'FCM Token';

  @override
  String get legacyUic2bf1a9df5 => 'FCM pēdējais token 10';

  @override
  String get legacyUi82da67b211 => 'Facebook Facebook';

  @override
  String get legacyUi09fef5d8d9 => 'Neizdevās';

  @override
  String get legacyUid68666787d => 'Nepareizie galdi';

  @override
  String get legacyUi706b9a59b6 => 'Pilsētas nespēj pārvietot';

  @override
  String get legacyUi6eb9516fdf => 'Nepietiekami uzkrātas valstis';

  @override
  String get legacyUi4bc4b2e555 => 'Neizdevās uzstādīt detaļas';

  @override
  String get legacyUia7bc426a05 =>
      'Nav iespējams uzstādīt pilnu transportlīdzekļa detaļu.';

  @override
  String get legacyUia17267ffa7 => 'Neveiksmīgi pārkāpj valsts';

  @override
  String get legacyUi6bb1f1d9fb => 'Neizdevās Atjaunināt Statuss';

  @override
  String get legacyUi1656649117 => 'neveiksmes';

  @override
  String get legacyUib7ef43c84d => 'Koda neveiksme';

  @override
  String get legacyUi41510b1b21 => 'Nepareizais vēstījums';

  @override
  String get legacyUi8db6a2f1d3 => 'Ātrā';

  @override
  String get legacyUiadc7ac2ae5 => 'Ātrāk';

  @override
  String get legacyUib0f47aaf77 => 'Favicon';

  @override
  String get legacyUi7d9baea15f => 'Favicon atjauninājums';

  @override
  String get legacyUi2c3cafa4db => 'Fails';

  @override
  String get legacyUi55fee60744 => 'URLDokuments nav pieejams.';

  @override
  String get legacyUif76f22f075 => 'failu skaits pārsniedz 10 MB.';

  @override
  String get legacyUi7e184124be => 'Fails ir nepieciešams.';

  @override
  String get legacyUi36f2202687 => 'Failam jābūt 10 MB vai mazākam.';

  @override
  String get legacyUi937fd74b36 => 'SIM kartes filtri';

  @override
  String get legacyUi15db08d15e => 'Filtrs Darbību žurnāli';

  @override
  String get legacyUi582198fab2 => 'Filtru administratori';

  @override
  String get legacyUi9911a4c0ed => 'Filtru ierīces';

  @override
  String get legacyUi6a7fe2dc2c => 'Filtrē autovadītājus';

  @override
  String get legacyUi5439ccf95d => 'Filtrēt ģeofenzīmu';

  @override
  String get legacyUif1fe9835a2 => 'Filtru komanda';

  @override
  String get legacyUi8cfc14a859 => 'Filtrēt lietotājus';

  @override
  String get legacyUia9d1432d0d => 'Filtrē transportlīdzekļus';

  @override
  String get legacyUiaa234fb61d => 'Ugunsbīstamība';

  @override
  String get legacyUib15839eae8 => 'Sākums » Ugunsgrēki';

  @override
  String get legacyUi916a78d701 => 'Pirmā';

  @override
  String get legacyUic617ebad3b => 'Novērst validācijas problēmas pirms testa';

  @override
  String get legacyUi4d4e9621c4 => 'Autoparks Statuss';

  @override
  String get legacyUi1cc8d18151 => 'Aizmirsāt paroli?';

  @override
  String get legacyUibaa0e2872d => 'Bezmaksas kredītu parakstīšana';

  @override
  String get legacyUi236ddee138 => 'no admin';

  @override
  String get legacyUi19fe826cc8 => 'No e-pasta';

  @override
  String get legacyUi64346b483c => 'Pilns vārds';

  @override
  String get legacyUi9f8ce19bf4 => 'Pilna adrese';

  @override
  String get legacyUieeb692087d => 'Pilns vārds';

  @override
  String get legacyUifcee5b52cc => 'GMT Atbrīvošanās';

  @override
  String get legacyUi590df4df1f => 'GMT offset jāizmanto +05:30 formāts.';

  @override
  String get legacyUi0933ed5657 => 'GPS modeļi';

  @override
  String get legacyUicbb0014411 => 'Gāzes stacija';

  @override
  String get legacyUifc45f9b7a9 => 'ģenerē';

  @override
  String get legacyUi549f31c53e => 'Izveidojiet maršrutu';

  @override
  String get legacyUidfde035f40 => 'Ģeokodēšana';

  @override
  String get legacyUi5cdf1dbd7e => 'ģeofenzīms';

  @override
  String get legacyUic09b487feb => 'Iegūstiet replay';

  @override
  String get legacyUi5442e2b64f => 'GitHub';

  @override
  String get legacyUi1efbf15894 =>
      'Apkārtējo transportlīdzekļu grupēšana klasteros ar zemāku zoomu';

  @override
  String get legacyUiac69db7d02 => 'Augšanas grafiks';

  @override
  String get legacyUibc4359231d => 'Gyms';

  @override
  String get legacyUifa8a6b01e3 => 'Kopija Header';

  @override
  String get legacyUi071c1366b0 => 'Augstāks precizitāte izmanto vairāk skati.';

  @override
  String get legacyUi90ccd64974 => 'Vēsture';

  @override
  String get legacyUic3669ffe53 =>
      'Vēsturei ir vajadzīgs transportlīdzeklis ar IMEI no tiešās telemetrijas.';

  @override
  String get legacyUi8d4a22ea2b => 'Vēsturiskās vērtības nav skaitliskas.';

  @override
  String get legacyUidbb927867e => 'Slimnīca';

  @override
  String get legacyUi3960ec4ca5 => 'Viesu nams';

  @override
  String get legacyUiadd03be31a => 'Host, ports un šifrēšana.';

  @override
  String get legacyUi9c4ba7d047 => 'Viesnīca';

  @override
  String get legacyUi1e3beed01c =>
      'Cik ilgi vēsturiskie dati tiek saglabāti pirms tīrīšanas.';

  @override
  String get legacyUi2635a51635 =>
      'Kā administrators tiks identificēts platformā.';

  @override
  String get legacyUi0f053057ee => 'Kā lietotājam tiks identificēta platforma.';

  @override
  String get legacyUi077f5f9dad => 'Man jau ir atkārtots saikne';

  @override
  String get legacyUibff7cfa991 => 'ICCID (neatkarīgi no izvēles)';

  @override
  String get legacyUidc7458a51a =>
      'IMEI ir nepieciešams, lai ielādētu telemetrijas žurnālus.';

  @override
  String get legacyUif4c88fb92e =>
      'IMEI ir nepieciešams, lai ielādētu transportlīdzekļa notikumus.';

  @override
  String get legacyUi7e77081c51 =>
      'IMEI ir nepieciešams, lai nosūtītu komandas.';

  @override
  String get legacyUif44426c787 =>
      'IMEI nav pieejams šim transportlīdzeklim. Rādīt tikai dzīvo kartes kopsavilkumu.';

  @override
  String get legacyUi8a4b9cf4a9 => 'IMEI pazudušie';

  @override
  String get legacyUi11da2cb7f0 => 'IMSI (neobligāti)';

  @override
  String get legacyUi716f63b96e => 'Ikonā';

  @override
  String get legacyUi7e5a975b6a => 'Identitāte';

  @override
  String get legacyUi2d40c36445 => 'Aizdedze';

  @override
  String get legacyUif2d738d99c => 'Iegūšanas avots';

  @override
  String get legacyUi4157fc56ab =>
      'Attēls pārāk plašs. Maksimālais izmērs 2 MB.';

  @override
  String get legacyUifcf7141427 =>
      'Attēls pārāk plašs. Maksimālais skaits 5 MB.';

  @override
  String get legacyUieeec98db23 => 'Imports CSV';

  @override
  String get legacyUieebd26ef51 => 'Neaktīvs - 48h';

  @override
  String get legacyUi4b631f6984 => 'Info';

  @override
  String get legacyUi29981bf033 =>
      'Sākotnējais kredīta atlikums, kas piešķirts šim administratora kontam.';

  @override
  String get legacyUi58984ab1ac => 'Sākotnējie kredīti';

  @override
  String get legacyUi5721bbef40 => 'Instagrams';

  @override
  String get legacyUi9b5ca633e8 => 'Nepietiekami kredīti';

  @override
  String get legacyUi2ab95a4afe => 'Neatbilstošs administrators ID.';

  @override
  String get legacyUicfa3e9c7e1 => 'Izveidots inventāra objekts.';

  @override
  String get legacyUi32091e3797 => 'Inventāra statuss';

  @override
  String get legacyUia430dcf58c => 'Džons Smits';

  @override
  String get legacyUi049874e4f7 => 'KML kopijas no klipu lapas';

  @override
  String get legacyUi62fc561458 => 'Turpiniet pieprasījumu';

  @override
  String get legacyUic67dd20ee8 => 'Atslēgas';

  @override
  String get legacyUi52c4afe84f => 'Landmark studijas';

  @override
  String get legacyUid1c69a859a => 'Pēdējā';

  @override
  String get legacyUi43df3046ba => 'Pēdējās izmaiņas';

  @override
  String get legacyUi7a78ad49d8 => 'Ieņēmumi no pagājušā mēneša';

  @override
  String get legacyUicec3d948d9 => 'Pēdējais maksājums';

  @override
  String get legacyUiada1b72559 => 'Pēdējā pārbaude';

  @override
  String get legacyUi43dab84ff6 => 'Pēdējais login';

  @override
  String get legacyUib916a123cc => 'Pagājušā mēneša ieņēmumi';

  @override
  String get legacyUi76c1ed9309 => 'Pagājušā nedēļa';

  @override
  String get legacyUieb3a622ae8 => 'Lāčplēša / Long';

  @override
  String get legacyUi1e5421b5bc => 'Lat / Lng';

  @override
  String get legacyUidecd7ca800 => 'Pēdējā';

  @override
  String get legacyUiefaed3a1b0 =>
      'Atstājiet tukšu, lai saglabātu pašreizējo paroli';

  @override
  String get legacyUib8100f5ba8 => 'Bibliotēka';

  @override
  String get legacyUi3229609e15 => 'Licences';

  @override
  String get legacyUi99929a05d8 => 'Licences bloķēšana';

  @override
  String get legacyUi7452738cf9 => 'Licence izsniegta';

  @override
  String get legacyUibbe96bcfaa => 'Licence izmantota';

  @override
  String get legacyUib957e7bd7b => 'Licences bloķēšana';

  @override
  String get legacyUiee92c8a4b6 => 'Licences';

  @override
  String get legacyUi6731d7cd1a => 'Gaismas logo';

  @override
  String get legacyUi6a1c6c8807 => 'Logu atjaunināšana';

  @override
  String get legacyUi24d948e4bd => 'Limits';

  @override
  String get legacyUied1ed2b68d => 'Kopija no kopijas.';

  @override
  String get legacyUi36d1b59b88 =>
      'Automašīnu savieno ar primāro lietotāju, GPS ierīci un cenu plānu.';

  @override
  String get legacyUi6b6390a441 => 'Linkolns';

  @override
  String get legacyUi4ac08d16b8 => 'Ieslēdz iepriekšējos ziņojumus';

  @override
  String get legacyUidfe60ca92e => 'Load vairāk';

  @override
  String get legacyUifc53db81a0 => 'Vairāk lejupielādēt no servera';

  @override
  String get legacyUi949d7ee41c => 'Vecākajam lādēt';

  @override
  String get legacyUi6db90a0ab6 => 'Loaded';

  @override
  String get legacyUi326ad2f9f8 => 'Uzstādītās transportlīdzekļu kravas';

  @override
  String get legacyUi8936529136 => 'Pieejamo transportlīdzekļu uzlāde';

  @override
  String get legacyUi9f1e0ce448 => 'Dokumentu iekraušana';

  @override
  String get legacyUide261e9b89 => 'Loading logs';

  @override
  String get legacyUi324989adf0 => 'Notiek Sensori ielāde';

  @override
  String get legacyUid219c68101 => 'atrašanās vieta';

  @override
  String get legacyUi2350df02c2 => 'Log Informācija';

  @override
  String get legacyUiaacbd6aa68 => 'ID reģistrācija';

  @override
  String get legacyUia3d749050e => 'Login kā lietotājs';

  @override
  String get legacyUi31a519ee99 =>
      'Login, paroli vai konta statusa izmaiņas parādīsies šeit.';

  @override
  String get legacyUi16b583cf21 => 'Logu nav pieejams';

  @override
  String get legacyUi4c57f0c88d => 'Londona';

  @override
  String get legacyUi3bf98fa618 => 'Mark lasīt';

  @override
  String get legacyUia95e85aed5 => 'Max ir';

  @override
  String get legacyUi35f72dc38d => 'Max Ātrums';

  @override
  String get legacyUi03a68b7d8b => 'Atmiņas izmantošana';

  @override
  String get legacyUi68f4145fee => 'Ziņojums';

  @override
  String get legacyUi54a144c1dd => 'Ziņojums dispatch';

  @override
  String get legacyUi23b9e4546e => 'Sūtiet ziņu savam flotes vadītājam šeit.';

  @override
  String get legacyUi8d546a6dea => 'Mērķis';

  @override
  String get legacyUi251edc0eb5 => 'Metadati';

  @override
  String get legacyUic0b8960edf => 'Metadatu kopēšana';

  @override
  String get legacyUi7eb0cee888 => 'Minētais';

  @override
  String get legacyUib6bcd4535a => 'Vismaz 3 rakstzīmes…';

  @override
  String get legacyUi925c181c00 => 'Minimālais 6 rakstzīmes';

  @override
  String get legacyUi092f99ea11 => 'Minūtes';

  @override
  String get legacyUib1d7024593 => 'Mobilā';

  @override
  String get legacyUia0d9c28a1e => 'Mobilā (vēlams)';

  @override
  String get legacyUi5968acfb01 => 'Mobilā tālruņa numurs';

  @override
  String get legacyUic242b24d94 => 'Mobilā prefiksa';

  @override
  String get legacyUi802cdad736 => 'Mobilā push';

  @override
  String get legacyUi00618b3856 =>
      'Mobilā un e-pasta izmantošana komunikācijai.';

  @override
  String get legacyUi5d96299833 => 'Mobilā telefona numurs (vēlams)';

  @override
  String get legacyUi2ab961738f => 'Mobilā prefiksa';

  @override
  String get legacyUi90ee975346 => 'Mobilā prefikss (vēlams)';

  @override
  String get legacyUiaa6630b79b => 'Push reģistrācija ir atcelta.';

  @override
  String get legacyUia1e34f9157 => 'Vairāk pasākumu';

  @override
  String get legacyUi86c0a35ec8 => 'Vairāk iespēju';

  @override
  String get legacyUi69d9f3e5ae => 'Muzejs';

  @override
  String get legacyUi4ff2aa7688 => 'Mūsu biļetes';

  @override
  String get legacyUi2e65b706ae => 'Vajadzīgs vārds un kods.';

  @override
  String get legacyUi1eee3afea2 => 'Navigācija';

  @override
  String get legacyUiccfb5f0286 => 'Jaunā POI';

  @override
  String get legacyUi4894cb39ee => 'Jauna parole';

  @override
  String get legacyUidcaa5db473 => 'Jaunā biļete';

  @override
  String get legacyUib85e445f60 => 'Jauns lietotājs';

  @override
  String get legacyUia273c96341 => 'Jaunais transportlīdzeklis';

  @override
  String get legacyUie0725b6664 => 'New Ģeožogs';

  @override
  String get legacyUif39fa269a9 => 'New Maršruts';

  @override
  String get legacyUi395e182389 => 'Jauni lietotāji parādīsies šeit.';

  @override
  String get legacyUi2213317245 => 'Tur parādīsies jauni transportlīdzekļi.';

  @override
  String get legacyUi4bfc194b68 => 'Nākamā lapa';

  @override
  String get legacyUi1097b553dc => 'Nakts';

  @override
  String get legacyUi4276e6ab2a => 'Nav datu';

  @override
  String get legacyUi3de93f521b => 'Nav Ierīce';

  @override
  String get legacyUi79858167e6 => 'Pagaidām nav';

  @override
  String get legacyUia434e9985c => 'Nav piegādātāja';

  @override
  String get legacyUi7094ba4f01 =>
      'Nav aktīvas uzņemšanas. Jauni braucieni parādās šeit, kad dispatch tos piešķir.';

  @override
  String get legacyUia9206f399a => 'Nav Darbību žurnāli';

  @override
  String get legacyUi8bd5b910e5 => 'Darbību žurnāli nav atrasts';

  @override
  String get legacyUic38a37a193 =>
      'Nav aktivitātes, kas atbilstu jūsu filtriem.';

  @override
  String get legacyUibff9905096 =>
      'Līdz šim nav reģistrētas nekādas aktivitātes.';

  @override
  String get legacyUi0f5cca70f8 => 'Administrators nav atrasts';

  @override
  String get legacyUi31d3df94ab => 'Administrators nav atrasts.';

  @override
  String get legacyUic0d322c2b0 => 'Nav adopcijas datu';

  @override
  String get legacyUie5d64448e5 => 'Bez brīdinājuma';

  @override
  String get legacyUi501176c9f8 => 'Nav analītisko datu';

  @override
  String get legacyUi63f5349bb8 => 'Nav piešķirta lietotājiem';

  @override
  String get legacyUi852751d61f => 'Nav piešķirtas transportlīdzekļu';

  @override
  String get legacyUi7546829892 => 'Nav atrasts neviens rēķinu aktivitātes.';

  @override
  String get legacyUi657275c0c1 => 'Nav pilsētu, kas pieejamas šajā valstī';

  @override
  String get legacyUia130e0f01b => 'Nav vēstures komandas';

  @override
  String get legacyUi92db635f14 => 'Nav komandas vēl';

  @override
  String get legacyUi14a4bfc72c => 'Šomēnes nav pabeigti braucieni.';

  @override
  String get legacyUiee9c2e1df0 => 'Nav konfigūra';

  @override
  String get legacyUic3017a3316 => 'Sarunas vēl nav';

  @override
  String get legacyUic140165b8f => 'Kredītvēsture vēl nav.';

  @override
  String get legacyUic8114767e8 => 'Nav konfigurētas Dashboard';

  @override
  String get legacyUi7be70212b0 =>
      'Nav dienas vai nakts datu par šo diapazonu.';

  @override
  String get legacyUi2a4eb69350 => 'Nav detaļu';

  @override
  String get legacyUi03ca0261ac => 'Nav Ierīce';

  @override
  String get legacyUi893d388d16 =>
      'Nav ierīces, kas piešķirta šim transportlīdzeklim.';

  @override
  String get legacyUi8386fe15ef => 'Nav dokumentu';

  @override
  String get legacyUi017ce6604c => 'Nav augšupielādētu dokumentu';

  @override
  String get legacyUiec7eb3c93e => 'Nav Dokumenti augšupielādēts yet.';

  @override
  String get legacyUi54e1079e44 =>
      'Dokumenti vēl nav. Augšupielādējiet savu pirmo dokumentu, izmantojot augšupielādes pogu.';

  @override
  String get legacyUia419748e62 => 'Nekādas vadītāja aktivitātes nav atrastas.';

  @override
  String get legacyUi98e6629503 =>
      'Nav konfigurēti vadītāja dokumentu tipi. Lūdzu administratoram pievienot vienu.';

  @override
  String get legacyUi36f5cbf894 => 'Nav autovadītāja apliecību';

  @override
  String get legacyUic5dc9718a6 => 'Nav Vadītāji';

  @override
  String get legacyUi7a127d70b3 => 'Nav pieejami autovadītāji';

  @override
  String get legacyUi9c8198d34d => 'Autovadītāji nav atrasti';

  @override
  String get legacyUi208ffc64d1 => 'Nav notikuma detaļu atrast';

  @override
  String get legacyUiec11a02374 =>
      'Nav notikumu izvēlētajā datuma diapazonā un filtros.';

  @override
  String get legacyUia48cbba615 => 'Nav atrasts nekāds notikums';

  @override
  String get legacyUi81ab95b9f0 => 'Līdz šim notikumi nav';

  @override
  String get legacyUi774a252215 => 'Nav pieejams fails.';

  @override
  String get legacyUi35f65e1e57 => 'Nav pieejami ģeofensijas.';

  @override
  String get legacyUi019549899f => 'Ne jau ģeogrāfiskās';

  @override
  String get legacyUi5358cec56d => 'Nav vēsturisku punktu';

  @override
  String get legacyUia0ed9c8031 => 'Nav vēsturisku punktu šajā diapazonā.';

  @override
  String get legacyUi8bf09d954a => 'Nav pieejami savienoti transportlīdzekļi';

  @override
  String get legacyUif48787eb30 => 'Nav atrasts logs';

  @override
  String get legacyUi6b68d448a0 =>
      'Nav atrasts neviens logs šim transportlīdzeklim';

  @override
  String get legacyUic7462a9dac => 'Nav vēl logs';

  @override
  String get legacyUi1db215fbaa => 'Nav spēļu jūsu meklēšanai.';

  @override
  String get legacyUia734fde29a => 'Nav atbilstības punkti';

  @override
  String get legacyUi2d928306c1 => 'Nav piemēroti autovadītāji';

  @override
  String get legacyUid6e8839481 => 'Nav ģeofenzīvu';

  @override
  String get legacyUif6830db2e7 => 'Nav savienojami logotipi';

  @override
  String get legacyUi748bd377da => 'Nav ierakstu kopas';

  @override
  String get legacyUi6590e5eab8 => 'Nav savienojami maršruti';

  @override
  String get legacyUid17e9558cf => 'Nav atbilstības sub lietotājiem';

  @override
  String get legacyUif1d8690cd7 =>
      'Atbilstoši transportlīdzekļi netika atrasti. Mēģiniet meklēt vai filtrēt citādi.';

  @override
  String get legacyUic04921f8d9 => 'Pagaidām nav ziņu';

  @override
  String get legacyUi2449a03436 => 'Nav modeļu datu';

  @override
  String get legacyUi50806db52e => 'Nav atrasts nekāds paziņojuma iestatījums';

  @override
  String get legacyUic1f531f996 => 'Nav atrasts maksājums';

  @override
  String get legacyUiaf4a7f06d0 => 'Nav atrasts plāns';

  @override
  String get legacyUi4ae157aff3 => 'Nav nesenās brīdināšanas.';

  @override
  String get legacyUi26776d0320 => 'Nav nesen lietoto lietotāju';

  @override
  String get legacyUi42ec1ecf96 => 'Nav jaunāko transportlīdzekļu';

  @override
  String get legacyUi9833364a35 => 'Nav pieejamu maršrutu.';

  @override
  String get legacyUid233dd5d9f => 'Ceļi vēl nav';

  @override
  String get legacyUic9bfb1492b => 'Drošības aktivitāte nav atrasta.';

  @override
  String get legacyUid07b6b93d6 => 'Nav izvēlētu transportlīdzekļu';

  @override
  String get legacyUi5653bf7251 => 'Nav sensoru punktu šajā diapazonā.';

  @override
  String get legacyUi1ef59c9c2b => 'Nav Sensori';

  @override
  String get legacyUi3c30b80f16 =>
      'Nav sensoru, kas konfigurēti šim transportlīdzeklim.';

  @override
  String get legacyUicbae766d34 =>
      'Nav atrasts nekāds aktivitātes iestatījums.';

  @override
  String get legacyUicd0c79d188 => 'Bez kopīgām kreisajām';

  @override
  String get legacyUi9eac2f6695 => 'Nav pieejamas valstis šajā valstī';

  @override
  String get legacyUid05ab60501 => 'Nav statusa datu';

  @override
  String get legacyUi4b78e836ec => 'Nav zemāk lietotājiem';

  @override
  String get legacyUib30adf9758 => 'Nav pieejams lietotājiem';

  @override
  String get legacyUi3a1fa8f145 => 'Neviens komandas biedrs nav atrasts';

  @override
  String get legacyUi12c6f10a41 => 'Telemetrijas detaļas nav atrastas';

  @override
  String get legacyUi429d6e6ece => 'Telemetriskā logs nav atrodams';

  @override
  String get legacyUiea04e18b66 => 'Nav augstāko aktīvu šajā diapazonā.';

  @override
  String get legacyUi48d2d8da35 => 'Nekādi darījumi';

  @override
  String get legacyUid60c045dd2 => 'Neviens darījums nav atrasts';

  @override
  String get legacyUif794b6c6d1 => 'Darījumu vēl nav.';

  @override
  String get legacyUi8d92589518 => 'Nav tendenču datu';

  @override
  String get legacyUi7d3e5f72b8 => 'Nekādas trīce šajā skatījumā.';

  @override
  String get legacyUib4c96ae04e => 'Nav neviena neatkarīga lietotāja.';

  @override
  String get legacyUi4b3155e704 =>
      'Nav neviena lietotāju, kas atbilstu jūsu meklējumiem.';

  @override
  String get legacyUid9c71203a5 =>
      'Nav izmantošanas datu par izvēlēto diapazonu.';

  @override
  String get legacyUic4b060bd59 => 'Neizmanto';

  @override
  String get legacyUi5cc2b29f54 => 'Nav piešķirts lietotājs';

  @override
  String get legacyUi3b614a59c7 => 'Nav pieejams lietotājiem';

  @override
  String get legacyUi612eb3c64c => 'Lietotāji nav atrasti';

  @override
  String get legacyUie611ef5702 => 'Lietotāji nav atrasti.';

  @override
  String get legacyUif800dfd722 =>
      'Nav atgriezti derīgi GPS ceļa vai apstāšanās marķieri.';

  @override
  String get legacyUib96ee669b0 =>
      'Nav konstatēta transportlīdzekļa aktivitāte.';

  @override
  String get legacyUi748eafd21d => 'Nav Transportlīdzekļi';

  @override
  String get legacyUi8fbc8deb7a =>
      'Pašlaik kartē nav redzamas nevienas automašīnas.';

  @override
  String get legacyUi72ed5bbcdf => 'Vēl nav piešķirta transportlīdzekļa.';

  @override
  String get legacyUi7223e6b8cb => 'Nav Transportlīdzekļi assigned.';

  @override
  String get legacyUiac0e4dbd5b => 'Nav pieejami transportlīdzekļi';

  @override
  String get legacyUic578cfdbd5 => 'Transportlīdzekļi nav atrasts';

  @override
  String get legacyUie1de5f8ce2 =>
      'Nav transportlīdzekļu, kas atbilstu jūsu meklējumiem.';

  @override
  String get legacyUia41b297cf1 => 'Nedēļas salīdzināšanas dati.';

  @override
  String get legacyUi35163920f3 => 'Nav konfigurētas widgets';

  @override
  String get legacyUi45e118d056 => 'Normāls';

  @override
  String get legacyUif8e45b2be2 => 'Ziemeļvalstu';

  @override
  String get legacyUi2c924e3088 => 'Noteikumi';

  @override
  String get legacyUi2fd5716446 => 'Iepirkšanās (Opcionālā)';

  @override
  String get legacyUicf62dbc83d => 'Atsauksmes / Apraksts';

  @override
  String get legacyUi3e56dbb775 => 'Piezīmes par šo dokumentu';

  @override
  String get legacyUi7faf33fcca => 'Nekas nav jāeksportē';

  @override
  String get legacyUi76544814eb => 'Paziņošanas darbības';

  @override
  String get legacyUi4eb32de6c9 =>
      'Paziņojumu iestatījumi ir veiksmīgi saglabāti.';

  @override
  String get legacyUi8ca2cb9290 => 'Odometrs';

  @override
  String get legacyUi6c3a72eaf6 => 'Birojs';

  @override
  String get legacyUi63f34dd211 => 'Vecāka';

  @override
  String get legacyUi35c5d4307a => 'Vecāki riteņi';

  @override
  String get legacyUi9f8f7411e8 =>
      'Viens vai vairāki atlasītie transportlīdzekļi ir invalīdi.';

  @override
  String get legacyUie81cd61ea1 =>
      'Kopīgošanai var izmantot tikai piešķirtos lietotāja transportlīdzekļus.';

  @override
  String get legacyUicf9b77061f => 'Atvērts';

  @override
  String get legacyUi8f5f529938 => 'Atvērt / saglabāt';

  @override
  String get legacyUi55d00c31ab => 'Atvērts Transportlīdzekļi';

  @override
  String get legacyUicc6b7ec50c => 'Atvērtās neveiksmīgās rindas CSV';

  @override
  String get legacyUi99bd9c01d7 => 'OpenVTS Ziņojumi';

  @override
  String get legacyUic1b94f880c => 'Opcionālā summa';

  @override
  String get legacyUi7afdcf3257 => 'Opcionālais e-pasts';

  @override
  String get legacyUic553137ef5 => 'Opcionālais mobilais';

  @override
  String get legacyUi410d481882 => 'Opcionālas zīmes';

  @override
  String get legacyUi4f8f9c2bba => 'Opcionāls kvīts vai piezīme';

  @override
  String get legacyUi3494a60f96 => 'Opcionālais lietotāja vārds';

  @override
  String get legacyUia493c04fb5 => 'Nepieciešams: ievadiet vismaz 3 rakstzīmes';

  @override
  String get legacyUi6bf5da9c08 => 'Opcijas';

  @override
  String get legacyUidefe0db589 => 'Pasūtījums pēc';

  @override
  String get legacyUi6e6a6f2086 => 'Cits';

  @override
  String get legacyUi4bed336194 => 'Izlaide';

  @override
  String get legacyUi9e339da256 => 'Pārspīlēta iespēja';

  @override
  String get legacyUi0efc2e6be4 => 'Pārskats';

  @override
  String get legacyUi3e90e4cbf4 => 'Īpašums';

  @override
  String get legacyUi07afcc61d8 => 'Pakete tipa';

  @override
  String get legacyUif92c24e8df => 'Parka';

  @override
  String get legacyUi07ba1bef85 => 'partijas';

  @override
  String get legacyUi8be3c943b1 => 'Parole';

  @override
  String get legacyUi408255ed02 => 'Paroles (vēlams no izvēles)';

  @override
  String get legacyUi092a16e7af => 'Paroles maiņa';

  @override
  String get legacyUi47fa528931 => 'Paroles ir mainījušās.';

  @override
  String get legacyUi3efdbb2011 => 'Parole atjaunināts!';

  @override
  String get legacyUi8ac0c75d5e =>
      'Ievietojiet pilnīgu atkārtot saiti vai tokenu no jūsu e-pasta. Atkārtota saites ir vienreizējas lietošanas un beidzas automātiski.';

  @override
  String get legacyUi5616b61bb7 => 'Pērkona JSON';

  @override
  String get legacyUif8c3596eab => 'Payload ir derīgs JSON objekts.';

  @override
  String get legacyUi23b35c414a => 'Maksājuma veids';

  @override
  String get legacyUi670d2a76c7 => 'Maksājuma veids *';

  @override
  String get legacyUi662210d869 => 'Maksājuma veids Breakdown';

  @override
  String get legacyUia629fd8a2e => 'Maksājuma veids';

  @override
  String get legacyUi43f8c9c90f => 'Maksājumu aktivitāte parādīsies šeit.';

  @override
  String get legacyUi8fbf2ec0dd => 'Maksājuma veids';

  @override
  String get legacyUi653c04fc42 =>
      'Maksājumu režīma sadalījums nav pieejams šajā diapazonā.';

  @override
  String get legacyUidbc3c0ca72 => 'Maksājums reģistrēts';

  @override
  String get legacyUi197b45d161 => 'Atsauces maksājums';

  @override
  String get legacyUi96f608c16c => 'Gaida';

  @override
  String get legacyUid1240d2832 => 'Neveiksmīgi / Failed';

  @override
  String get legacyUi9126c119ae => 'Gaidāmā maksājuma';

  @override
  String get legacyUib4ebfb2f75 => 'Gaidāmā maksājuma';

  @override
  String get legacyUi167a47ff3e => 'Izpildīts ar';

  @override
  String get legacyUi1785713451 => 'Atļaujas';

  @override
  String get legacyUid06d555709 => 'Atļaujas';

  @override
  String get legacyUi1e99c04657 => 'Atļaujas atjauninātas';

  @override
  String get legacyUi0219adf447 => 'Personīgā informācija un adrese';

  @override
  String get legacyUib1b9e59387 => 'Personiskā informācija';

  @override
  String get legacyUi77064d5265 => 'Telefons';

  @override
  String get legacyUi26730cddc4 => 'Pīlādži CSV';

  @override
  String get legacyUif2c5ca7b8c => 'Pasta indekss';

  @override
  String get legacyUifd25c49d56 => 'Pasta indekss (optional)';

  @override
  String get legacyUiae2f98a099 => 'Plāns';

  @override
  String get legacyUiec0632cbbf => 'Plāna nosaukums';

  @override
  String get legacyUi2b366a2f95 => 'Plānošanas cena';

  @override
  String get legacyUi7f97f6a268 => 'Izveidots un izvēlēts projekts';

  @override
  String get legacyUi2db331cefa => 'Plāno';

  @override
  String get legacyUi7d86677521 => 'Plānojiet numuru';

  @override
  String get legacyUia6b7aa4d9c => 'Plīts numurs (vēlams)';

  @override
  String get legacyUif2ce282e2d => 'Plānojiet numuru';

  @override
  String get legacyUi09d9c23846 => 'Plānotais numurs (vēlams no';

  @override
  String get legacyUi123a7f2fcc => 'Platformas';

  @override
  String get legacyUi16596c477e =>
      'Platformas uzvedība, reģistrācija, ģeokodēšana un saglabāšana.';

  @override
  String get legacyUid095e279b3 =>
      'Lūdzu, pirms turpināšanas izlabojiet izcelto lauku.';

  @override
  String get legacyUi51668149ea => 'Lūdzu, izvēlieties administratoru';

  @override
  String get legacyUife035157cd => 'Ports';

  @override
  String get legacyUi16c2eb4dbb => 'ostas';

  @override
  String get legacyUib629d4165b => 'ZIP / ZIP kods';

  @override
  String get legacyUib86b6a2b3b => 'Pasta kods (vēlams no';

  @override
  String get legacyUi90eceb016c => 'Prefiksē';

  @override
  String get legacyUif1fbb2b43d => 'Preview';

  @override
  String get legacyUiba3e0b4a86 => 'Aktualizēts Preview';

  @override
  String get legacyUi81f547195b => 'Iepriekšējā lapa';

  @override
  String get legacyUi3e8248e32e => 'Cena';

  @override
  String get legacyUi15ac0c0a27 => 'Cenu plāns';

  @override
  String get legacyUid3dcce7d10 => 'Primārās krāsas';

  @override
  String get legacyUi170f443f36 => 'Galvenais lietotājs';

  @override
  String get legacyUia1055f11a9 => 'Primārās krāsas';

  @override
  String get legacyUic1ee865b42 => 'Primārās krāsas (hex)';

  @override
  String get legacyUi0554f68465 => 'Galvenais lietotājs';

  @override
  String get legacyUi1e5947a051 =>
      'Nepieciešams primārais lietotājs, ierīce, transportlīdzekļa tips un cenu plāns.';

  @override
  String get legacyUi886cbff9d9 => 'Prioritāte';

  @override
  String get legacyUi7e7302bb73 => 'Profilā vēl nav iekļauts.';

  @override
  String get legacyUi5049e8f42b => 'Profilā attēls atjaunināts';

  @override
  String get legacyUi49ba5b4d7b => 'Profilēšanas iestatījumi nav pieejami';

  @override
  String get legacyUibcf7629607 => 'Profils atjaunināts.';

  @override
  String get legacyUibda244507b =>
      'Profila, uzņēmuma vai konfigurācijas izmaiņas parādīsies šeit.';

  @override
  String get legacyUi204be1a53a => 'Projektu';

  @override
  String get legacyUi5c620cdb78 => 'Pierādījums tipa';

  @override
  String get legacyUi1ed77c3f7f => 'Protokolā';

  @override
  String get legacyUi7ceee3f361 => 'Piegādātājs';

  @override
  String get legacyUi767359109d => 'Piegādātājs Ref';

  @override
  String get legacyUi8d80f9c731 => 'Piegādātāja segums beidzas';

  @override
  String get legacyUi8a87202949 => 'URL nav pieejams.';

  @override
  String get legacyUi411c13db3b => 'Publicēt un laipni aicināt kredītus.';

  @override
  String get legacyUicf0a64d03d =>
      'Izvelciet, lai atjauninātu un mēģiniet ielādēt savu profilu vēlreiz.';

  @override
  String get legacyUic8f58b21ae =>
      'Izvelciet, lai atjauninātu vai pievienotu jaunu vadītāju.';

  @override
  String get legacyUi011bc421c2 =>
      'Izvelciet, lai atjauninātu vai izveidotu jaunu sub lietotāju.';

  @override
  String get legacyUi6a599877d7 => 'Kāršu';

  @override
  String get legacyUia16c5bbe4b => 'Range';

  @override
  String get legacyUida433cd41e => 'RAW';

  @override
  String get legacyUice09c15f57 => 'Raw pakete';

  @override
  String get legacyUia3ccb33027 => 'Izmaksā';

  @override
  String get legacyUi2af51c3e17 => 'Atkārtoti ievadiet paroli';

  @override
  String get legacyUi852b438f91 => 'Lasīt';

  @override
  String get legacyUid14d593883 => 'Lasīt visu';

  @override
  String get legacyUi00db810078 => 'Pielāgošanās iemesls';

  @override
  String get legacyUid4835a2d13 =>
      'Iemesls, kāpēc summa ir pārrāvusi (5–500 rakstzīmes)';

  @override
  String get legacyUi03c3ccd3ff => 'Nesenie brīdinājumi';

  @override
  String get legacyUi3abf211c93 => 'Nesenās maksājumi';

  @override
  String get legacyUi93c62de33f => 'Nesenie lietotāji';

  @override
  String get legacyUi6b33999078 => 'Jaunākie transportlīdzekļi';

  @override
  String get legacyUi790a1b9e7b =>
      'Nesenā darbība šeit parādīsies, kad backend to atgriež.';

  @override
  String get legacyUic1541851a1 => 'Nesenās pakalpojumu aktivitātes';

  @override
  String get legacyUi204110a010 =>
      'Jaunākie lietotāji šeit parādīsies, kad to atgriezīs instrumentu plāksnes pārskats.';

  @override
  String get legacyUida67fde0f7 => 'Nesenā';

  @override
  String get legacyUi7df7c0bb40 => 'Saņēmēja e-pasts';

  @override
  String get legacyUi8ee92c936a => 'Lietotājs / Recipient';

  @override
  String get legacyUi6577ced3c0 => 'Rekordā maksājumi';

  @override
  String get legacyUib19313692e => 'ierakstīts';

  @override
  String get legacyUi471b94d402 => 'Atcelt atsaukšanu';

  @override
  String get legacyUidb1c784524 => 'Atsauce';

  @override
  String get legacyUic9dc8442d5 => 'Atsauce (optional)';

  @override
  String get legacyUie3039b8476 => 'Atsauce (optional)';

  @override
  String get legacyUid8b2ee1dcd => 'Maksimālais atsauces garums ir 200';

  @override
  String get legacyUi7a8e2a362c => 'Atsaucei jābūt 100 rakstzīmēm vai mazāk.';

  @override
  String get legacyUi483e715402 => 'Atjaunināt administratoru';

  @override
  String get legacyUif2b5787c06 => 'Atsvaidzināt Informācijas panelis';

  @override
  String get legacyUie75f05fced => 'Atjaunojamie autovadītāji';

  @override
  String get legacyUiebbc55f9ce => 'Atjaunināt vēsturi';

  @override
  String get legacyUid0512701b2 => 'Atjaunināt inventāru';

  @override
  String get legacyUif6cf59106a => 'Atjaunināt ziņas';

  @override
  String get legacyUid7cb2b4eea => 'Atjaunošanas ziņojuma iespējas';

  @override
  String get legacyUi323540a087 => 'Atjaunošanas iestatījumi';

  @override
  String get legacyUiade15a52e2 => 'Atjaunināt statusu';

  @override
  String get legacyUie4d3b8b5ff => 'Atdzesēšanas komanda';

  @override
  String get legacyUi12f92ceb6e => 'Atjaunojam biļetes';

  @override
  String get legacyUi3367ca735f => 'Atjaunināt darījumus';

  @override
  String get legacyUi892f6f322d => 'Atjaunināt lietotājus';

  @override
  String get legacyUidf50facb6a => 'Atdzesē transportlīdzekļus';

  @override
  String get legacyUid42d9c1932 => 'Atjaunināt widget';

  @override
  String get legacyUia844fcf834 => 'Reģistrēts';

  @override
  String get legacyUi9aba73febb => 'Pēdējā reģistrētā koda 10';

  @override
  String get legacyUic498221a5a => 'Reģistrācijas datums';

  @override
  String get legacyUi20e264f6a1 => 'Saistītie apstāšanās';

  @override
  String get legacyUi62d14389b3 => 'Pārlādēt dokumentu veidus';

  @override
  String get legacyUia2653dac4a => 'Piezīmes';

  @override
  String get legacyUie963907dac => 'Noņemt';

  @override
  String get legacyUi0fcc6594fc => 'Noņem piestiprināšanu';

  @override
  String get legacyUi48666118ca => 'Metadatu row noņemšana';

  @override
  String get legacyUif96ba1e583 =>
      'Vai šo transportlīdzekļu vadītāja atļauju noņemt?';

  @override
  String get legacyUi0165f7088a => 'Atjaunošana';

  @override
  String get legacyUib219a06163 => 'Atjaunota transportlīdzekļa';

  @override
  String get legacyUi4913250b6c => 'Atjaunota gada seguma';

  @override
  String get legacyUif192fe3e94 => 'Atjaunota ikgadējā seguma apraksts.';

  @override
  String get legacyUi1cce449350 =>
      'Vienlaikus atjaunojam līdz pat 100 transportlīdzekļiem';

  @override
  String get legacyUi714c2b126f =>
      'Vienlaikus atjaunojam līdz pat 100 transportlīdzekļiem.';

  @override
  String get legacyUibb47b991fe => 'Atjaunojamie pieprasījumi';

  @override
  String get legacyUiac2377c0dd => 'Atkārtoti ātrums';

  @override
  String get legacyUi5cc45fda55 =>
      'Atbildes parādīsies šeit, kad saruna sākas.';

  @override
  String get legacyUid7a41420c8 =>
      'Atbildes parādīsies šeit, kad biļetes saruna sākas.';

  @override
  String get legacyUi1f21d9edca => 'Atbilde ir pārāk garš.';

  @override
  String get legacyUi4c7c79f6a9 => 'Atbildes vēstījums ir nepieciešams.';

  @override
  String get legacyUic9e8dd4159 => 'Atbildes nosūtītas veiksmīgi.';

  @override
  String get legacyUi5ce1bacd48 => 'Atbildes nosūtītas .';

  @override
  String get legacyUi49072e5767 => 'Atbildēt uz jautājumu (vēlams)';

  @override
  String get legacyUi6e2c712363 => 'Ziņojuma jautājums';

  @override
  String get legacyUi0ca4fce136 => 'Ziņojuma tips';

  @override
  String get legacyUi4857497af3 => 'Pieprasīt jaunu atkārtotu saiti';

  @override
  String get legacyUida30a140cc =>
      'Vai ir nepieciešams transportlīdzekļa atjaunošana?';

  @override
  String get legacyUic26bf60fed => 'Pieprasīts';

  @override
  String get legacyUi1d3cb8a962 => 'Atgriež kodu';

  @override
  String get legacyUi56553100b0 => 'Atjaunināt filtru';

  @override
  String get legacyUibb02ea158c => 'Atjaunināt saiti vai tokenu';

  @override
  String get legacyUi3ddc852b26 => 'Atjaunojiet ziemeļu';

  @override
  String get legacyUi5c4bc97ee5 => 'Atiestatīt paroli';

  @override
  String get legacyUi4f21821190 => 'Atbildēja';

  @override
  String get legacyUi966ea65ee9 => 'Atbilde Hex';

  @override
  String get legacyUi3585d7553d => 'Restorāns';

  @override
  String get legacyUiab6d02bfbb => 'Ierobežots ar jūsu administratoru';

  @override
  String get legacyUic7199d9e95 => 'aizturēšana';

  @override
  String get legacyUi9393bfa8e2 => 'Aizturēšanas periods';

  @override
  String get legacyUibf1c27deea => 'Retry Loading valūtas';

  @override
  String get legacyUi2e84dd3c7d => 'Reģistrācija';

  @override
  String get legacyUic507a566fc => 'Atgriezeniskā ģeokodēšanas precizitāte';

  @override
  String get legacyUi7148d08646 => 'Ripple pārdošana';

  @override
  String get legacyUic3f104d136 => 'Role';

  @override
  String get legacyUib1b392607d => 'Runā';

  @override
  String get legacyUi26c35575bf => 'Run Sensor';

  @override
  String get legacyUiba51f0a9fa => 'Izpildiet vēstures meklēšanu';

  @override
  String get legacyUia84c30c93c => 'Run tīrīšana';

  @override
  String get legacyUibd4e4bc9f2 => 'SIM numurs';

  @override
  String get legacyUi135447fb8f => 'SIM vienīgi';

  @override
  String get legacyUi3454bbef7f => 'SIM pakalpojumu sniedzējs';

  @override
  String get legacyUi0366e95ddf => 'SIM Pakalpojuma sniedzējs (vēlams)';

  @override
  String get legacyUi4636ab9e9a => 'SIM kartes atjaunināts.';

  @override
  String get legacyUi12897d0b88 => 'SIM statuss';

  @override
  String get legacyUi1f4f5e7e3c => 'SMTP Līguma parakstīšana.';

  @override
  String get legacyUi7d08205aa6 => 'SMTP iestatījumi saglabāti';

  @override
  String get legacyUia70c3bcf1d => 'San Francisco';

  @override
  String get legacyUi340bbc7875 => 'Satelīti';

  @override
  String get legacyUidb95397447 => 'Ievadiet .km';

  @override
  String get legacyUifa2984b367 => 'Saglabāt izmaiņas';

  @override
  String get legacyUi78fe0922d6 => 'Glābj uzņēmumu';

  @override
  String get legacyUic6606cd51c => 'Saglabāt konfigūru';

  @override
  String get legacyUi909bf3e807 => 'Saglabāt profilu';

  @override
  String get legacyUif2f3d66a79 => 'Skola';

  @override
  String get legacyUid09c8bca28 => 'Meklēt SIM numuri…';

  @override
  String get legacyUiabddbf1811 => 'Meklēt aktivitātes žurnālus…';

  @override
  String get legacyUi9a99566535 => 'Meklēšanas aktivitātes…';

  @override
  String get legacyUi1321daf435 => 'Meklēt piešķirtos autovadītājus';

  @override
  String get legacyUie6ac2b6800 => 'Meklēt piešķirtās transportlīdzekļus';

  @override
  String get legacyUi3a97577679 => 'Meklēt pieejamos autovadītājus';

  @override
  String get legacyUiacd1382ab4 => 'Meklēt pieejamos transportlīdzekļus';

  @override
  String get legacyUi03ef7546a9 => 'Meklēt by IMEI…';

  @override
  String get legacyUia8854d5f97 => 'Meklēt pēc koda…';

  @override
  String get legacyUi411482b8e7 =>
      'Meklēt pēc datuma, aktivitātes, kredītu, transportlīdzekļa…';

  @override
  String get legacyUi28abc0313d => 'Meklēt pēc nosaukuma';

  @override
  String get legacyUi28f3d064ea => 'Meklēt pēc nosaukuma vai kategorijas';

  @override
  String get legacyUi4120e178da => 'Meklēt pēc nosaukuma vai plāksnes…';

  @override
  String get legacyUibb6cfd804d => 'Meklēt pēc vārda, e-pasta adreses…';

  @override
  String get legacyUi1c1d641fe8 => 'Meklēt pēc vārda, plāksnes, IMEI, vai VIN';

  @override
  String get legacyUife32b8f32a => 'Meklēt pēc nosaukuma, platība, IMEI…';

  @override
  String get legacyUibdc6551409 =>
      'Meklēt pēc nosaukuma, plāksnes, VIN, IMEI, SIM…';

  @override
  String get legacyUiba20cfd893 => 'Meklēt pēc atsauces vai admin…';

  @override
  String get legacyUi45b6baaad3 => 'Ikdienas ierakstu meklēšana…';

  @override
  String get legacyUie43926680a => 'Meklēt ierīces logs';

  @override
  String get legacyUi26eb1d222b => 'Meklēšanas ierīces tips…';

  @override
  String get legacyUi98110e65a0 => 'Meklēt loading logs';

  @override
  String get legacyUi48225af1f4 => 'Meklēt logs';

  @override
  String get legacyUi20f28ed35b => 'Meklēšanas vārds, IMEI, SIM, tipa';

  @override
  String get legacyUic60723c651 => 'Meklēt vārdu, uzrakstu vai IMEI';

  @override
  String get legacyUi3dadc5cddf =>
      'Meklēt vārdu, lietotājvārdu, e-pastu, mobilo telefonu, transportlīdzekli, platību…';

  @override
  String get legacyUi0417c5f97b =>
      'Meklēt vārdu, lietotājvārdu, e-pastu, mobilo tālruni…';

  @override
  String get legacyUi5196e5c8da => 'Meklēt vietu vai adresi…';

  @override
  String get legacyUic3290fb221 => 'Meklēt vietas…';

  @override
  String get legacyUi60c8ce351b => 'Meklēšanas plāni, valūta, ilgums, cena…';

  @override
  String get legacyUie5483c71e7 => 'Meklētājam ir…';

  @override
  String get legacyUi98e27d7b41 => 'Meklēt reference, piegādātājs, pretinieks…';

  @override
  String get legacyUidd77f6ecc1 =>
      'Meklēt reference, pakalpojumu sniedzējs, lietotājs, transportlīdzeklis';

  @override
  String get legacyUi0066a752cb => 'Meklēt maršrutus pēc nosaukuma';

  @override
  String get legacyUi502e6eaf2c => 'Meklēt Sensori';

  @override
  String get legacyUi0cfffb61af => 'Meklēt Sensori…';

  @override
  String get legacyUi233ad2b14f => 'Meklēt tēmu, numuru, statusu';

  @override
  String get legacyUid320d41a03 => 'Meklēt biļetes';

  @override
  String get legacyUi65da39d5f0 => 'Meklēt darījumus…';

  @override
  String get legacyUi25dfae4e3a => 'Meklēt trips';

  @override
  String get legacyUida80ead473 => 'Meklēt bezsaistē lietotāji…';

  @override
  String get legacyUie5b2404515 => 'Meklēt lietotāji, transportlīdzekļi…';

  @override
  String get legacyUi8cdc4c0930 => 'Meklēt Users…';

  @override
  String get legacyUi2e4b72c10c => 'Meklēt transportlīdzekļus';

  @override
  String get legacyUi1bd54471c2 => 'Meklēt transportlīdzekļu notikumi…';

  @override
  String get legacyUiba537c59ae =>
      'Meklēt transportlīdzeklis, plāksne, VIN, IMEI, SIM, lietotājs…';

  @override
  String get legacyUi4a54a9e6db =>
      'Meklēt transportlīdzeklis, plāksne, VIN, IMEI, SIM…';

  @override
  String get legacyUi5780b5d6bf => 'Meklēt Transportlīdzekļi';

  @override
  String get legacyUi50efae1b5f =>
      'Meklēt transportlīdzekļus pēc nosaukuma, plāna, plāna…';

  @override
  String get legacyUib09b43245d => 'Meklēt Transportlīdzekļi…';

  @override
  String get legacyUif54fbca187 => 'Meklēt…';

  @override
  String get legacyUifaaee5e23e => 'Atlasīt SIM';

  @override
  String get legacyUi69cc521201 => 'Izvēlies valsti';

  @override
  String get legacyUi400a58f1cc =>
      'Izvēlieties diapazonu, lai ielādētu vēsturi.';

  @override
  String get legacyUie216b735f0 => 'Vispirms izvēlieties lietotāju.';

  @override
  String get legacyUie965317576 => 'Vispirms izvēlieties transportlīdzekli.';

  @override
  String get legacyUia72bd23c12 =>
      'Izvēlieties transportlīdzekli, apstāšanās slieksni un datuma laika diapazonu.';

  @override
  String get legacyUi29c9360313 => 'Izvēlies administratoru';

  @override
  String get legacyUi8a152d2c3f =>
      'Izvēlieties vismaz vienu atjaunojamo energoresursu transportlīdzekli';

  @override
  String get legacyUi5573da8514 => 'Atlasīt vismaz one Transportlīdzeklis';

  @override
  String get legacyUi42303635fc => 'Atlasīt Pilsēta';

  @override
  String get legacyUi9915f6e5c2 => 'Izvēlies krāsu';

  @override
  String get legacyUia96ce92893 => 'Izvēlieties templis komandas';

  @override
  String get legacyUi59ee76bad1 => 'Atlasīt Valsts';

  @override
  String get legacyUi74c388ab91 => 'Izvēlieties datuma laika diapazonu';

  @override
  String get legacyUi46bfa11b12 => 'Atlasīt Ierīces tips';

  @override
  String get legacyUidba2e6bd04 => 'Izvēlieties dokumentu tipu';

  @override
  String get legacyUi386f8ba9d0 => 'Izvēlieties primāro lietotāju';

  @override
  String get legacyUic7a9e8ea6a => 'Izvēlies piegādātāju';

  @override
  String get legacyUib350802ae1 => 'Atlasīt Štats';

  @override
  String get legacyUi905d012288 => 'Atlasīt Tips';

  @override
  String get legacyUib8a1d9de7d => 'Izvēlies lietotāju';

  @override
  String get legacyUie574e3a29d =>
      'Izvēlieties transportlīdzekļus ar tādu pašu plāna valūtu';

  @override
  String get legacyUi07f0f61db9 => 'Izvēlētais fails ir tukšs.';

  @override
  String get legacyUi9bc2575c39 => 'Sūtīt';

  @override
  String get legacyUi0ad7c21624 => 'Sūtīt komandējumu';

  @override
  String get legacyUi9b48248439 => 'Nosūtiet komandas, lai apskatītu vēsturi.';

  @override
  String get legacyUi724aa54b02 => 'Sūtīt komandas uz transportlīdzekli?';

  @override
  String get legacyUic70a890d14 => 'Nosūtiet ziņu';

  @override
  String get legacyUia89d641794 => 'Nosūtiet pieprasījumu';

  @override
  String get legacyUib8ec554332 => 'Nosūtīt atpakaļ saiti';

  @override
  String get legacyUi1aba33d6c2 => 'Nosūtiet testu';

  @override
  String get legacyUifc552c754d => 'Nosūtiet testēšanas e-pastu';

  @override
  String get legacyUi17b874d289 => 'nosūtīt';

  @override
  String get legacyUi679e8f61b9 => 'Nosūtīt nosaukumu';

  @override
  String get legacyUi73dcba5635 => 'Sensoru vēsture';

  @override
  String get legacyUia14460cfb3 => 'Sensoru vēstures diapazons';

  @override
  String get legacyUia9bc44292f => 'Sensoru darbības';

  @override
  String get legacyUi18d80b838f => 'Sensors ir izslēgts.';

  @override
  String get legacyUi711bf35988 => 'Sensori';

  @override
  String get legacyUi48380dd0e2 => 'Sensori nav pieejami';

  @override
  String get legacyUi35f49dcfbf => 'Sūtīt';

  @override
  String get legacyUi2d7bb03171 =>
      'Nosūtītās komandas un ierīces atbildes parādās šeit.';

  @override
  String get legacyUi1d5d1effa9 => 'Serveris URL';

  @override
  String get legacyUif85e6f1bdc => 'Serveru darbspēja';

  @override
  String get legacyUi10802e852c => 'Serveris Laiks';

  @override
  String get legacyUi7ef53dd844 =>
      'Pakalpojuma izbeigšanās jāievēro pēc reģistrācijas.';

  @override
  String get legacyUi2ad34ef4cf => 'Pakalpojumu plāns';

  @override
  String get legacyUi2bacd5f581 => 'Pakalpojums sākas';

  @override
  String get legacyUiaa02a8d843 => 'Iestatīt motora stundas';

  @override
  String get legacyUi837c0d47b5 => 'Uzstādīt odometru';

  @override
  String get legacyUiaef97bb06a => 'Iestatījumi glābti';

  @override
  String get legacyUi96a0dc481b => 'iepirkšanās';

  @override
  String get legacyUi5e65ca08ed => 'Īss nosaukums';

  @override
  String get legacyUi4c742d5133 => 'Izstāde Geofence';

  @override
  String get legacyUi5abbf34ba3 => 'Vēstures izstāde';

  @override
  String get legacyUi8268618610 =>
      'Rādīt animētu pulsu ap braucošiem transportlīdzekļiem';

  @override
  String get legacyUi25911d48e0 => 'Rādīt vairāk';

  @override
  String get legacyUi50b47f1483 => 'Rādīt interesējošos marķierus';

  @override
  String get legacyUib7f93469b9 => 'Izstāde “Rota Trail”';

  @override
  String get legacyUi510904927e =>
      'Rādīt transportlīdzekļa nosaukumu blakus ikonai kartē';

  @override
  String get legacyUi6e61e47d5c =>
      'Parādīts uz tumša fona. PNG, JPG, SVG un WEBP. Maksimālais skaits 5 MB.';

  @override
  String get legacyUi39e4052ecf =>
      'Parādīts uz gaismas fonu. PNG, JPG, SVG un WEBP. Maksimālais skaits 5 MB.';

  @override
  String get legacyUi894bc414e6 => 'Paraksts';

  @override
  String get legacyUi69c2037890 => 'Skip beigas';

  @override
  String get legacyUia8522e4c9d => 'Skip starts';

  @override
  String get legacyUi33dcec9ce4 => 'Lēnām';

  @override
  String get legacyUicf606d0913 => 'Lēnāk';

  @override
  String get legacyUi339c1ea94b => 'Sociālās kreisās';

  @override
  String get legacyUi3db7211438 => 'SIM kartes';

  @override
  String get legacyUi66758a74bc => 'Melnās administrators';

  @override
  String get legacyUi3655295cb4 => 'Melnā ierīce';

  @override
  String get legacyUi3a21e72182 => 'Melnās autovadītāji';

  @override
  String get legacyUi1e891a0102 => 'Melnā komanda';

  @override
  String get legacyUi6d1ba980e8 => 'Melnais lietotājs';

  @override
  String get legacyUi2512bda9e7 => 'Melnā automašīna';

  @override
  String get legacyUi6da13addb0 => 'avots';

  @override
  String get legacyUi6ace449732 => 'Dienvidu';

  @override
  String get legacyUi2d2cb022bc => 'Ātrums';

  @override
  String get legacyUi8a14aeec13 => 'Ātruma multiplikators';

  @override
  String get legacyUid6a0aaa660 => 'Ātruma variācija';

  @override
  String get legacyUi09a7707087 => 'Sākums Manuāli';

  @override
  String get legacyUi7e244fee11 =>
      'Sākuma laiks ir jāpabeidz pirms beigu laika.';

  @override
  String get legacyUia725020675 => 'Štats';

  @override
  String get legacyUi4e5c9805af => 'Štats (optional)';

  @override
  String get legacyUic01247416e => 'Štats ir obligāts';

  @override
  String get legacyUiedde30a0b6 => 'Statuss ';

  @override
  String get legacyUia0539c7e7a =>
      'Statusa sadalījums nav pieejams šajā diapazonā.';

  @override
  String get legacyUie4fe064446 => 'Pārtraukt minūtes';

  @override
  String get legacyUif32715a2f1 => 'Stop marķieris';

  @override
  String get legacyUi5ca845e914 => 'Ielas, ēkas, teritorijas…';

  @override
  String get legacyUi4d08ec5874 => 'Stripe';

  @override
  String get legacyUi8de713bd12 => 'Zem lietotājiem';

  @override
  String get legacyUi97a0373212 => 'Lietotājs izveidoja.';

  @override
  String get legacyUi5cae4f427b => 'Lietotājs ir izdzēsts.';

  @override
  String get legacyUi2cc74ff5c3 => 'Lietotāja vārds';

  @override
  String get legacyUie44d50f72d => 'Lietotājs ir atjaunināts.';

  @override
  String get legacyUibd3159ff21 => 'Tēma ir nepieciešama.';

  @override
  String get legacyUi6844979e4f =>
      'Tēma jāietver vismaz vienā burtā vai ciparā.';

  @override
  String get legacyUid6981f7476 => 'Parakstīt';

  @override
  String get legacyUia547aab586 => 'Abonējiet uz e-pasta atjauninājumiem';

  @override
  String get legacyUid7932a2917 => 'Veiksmīgs';

  @override
  String get legacyUib879505819 => 'Biļetes atbalsts';

  @override
  String get legacyUi848eed0fbd => 'Tags';

  @override
  String get legacyUi8c7e01ee22 => 'Tags (komas atdalītas)';

  @override
  String get legacyUi1df356a49e =>
      'Nospiediet kartē vai ievadiet koordinātas, lai ievietotu POI.';

  @override
  String get legacyUi61ad50a9b9 => 'Mērķis';

  @override
  String get legacyUi78560d88ef => 'Komanda ir aktivizējusi.';

  @override
  String get legacyUid8f82f6030 => 'Komandas aktivitāte';

  @override
  String get legacyUi8aef227384 => 'Komandas deaktivizē';

  @override
  String get legacyUi72df525608 => 'Komandas biedrs izveidots.';

  @override
  String get legacyUi07fed9d9b3 => 'Komandas biedrs ir atjaunināts.';

  @override
  String get legacyUi0194c31b6d => 'Aktualizētas komandas atļaujas';

  @override
  String get legacyUi6730423d83 => 'Telemērijas detaļas';

  @override
  String get legacyUieef4095d19 => 'Telemērijas logs';

  @override
  String get legacyUif8d42e6122 => 'Telemetriskā datuma diapazons';

  @override
  String get legacyUi3ec1ae061c => 'Tempļa';

  @override
  String get legacyUi7200f86ae5 => 'Mobilā Push testēšana';

  @override
  String get legacyUi8b9bbdf230 => 'Push tests';

  @override
  String get legacyUi8135cd8fa3 =>
      'Klients var izveidot jaunu pieprasījumu. Automašīnu pakalpojumi netiek pagarināti.';

  @override
  String get legacyUidc46c2859b => 'Saite automātiski beidzas.';

  @override
  String get legacyUic77eaa41ef =>
      'Šī administratora organizācija tiek pārvaldīta OpenVTS';

  @override
  String get legacyUi461197e42e =>
      'Organizācija, kurai pieder šis lietotājs, ir OpenVTS.';

  @override
  String get legacyUia491398fbb =>
      'Pārskata atbilde vēl neiekļauj diagrammas punktus.';

  @override
  String get legacyUi214cddfadb =>
      'Pārskata atbilde vēl neattiecas uz jaunajiem transportlīdzekļiem.';

  @override
  String get legacyUi9e4a7b1c4c =>
      'Atļauju katalogs nav pieejams. Redakcija ir invalīda.';

  @override
  String get legacyUiac4a475bbb =>
      'Serveris atgriezās ar neatbalstītu atļauju katalogu. Redakcija ir invalīda.';

  @override
  String get legacyUi8895c1d4b6 =>
      'Augšupielāde ir pabeigta, bet jaunais profila foto nav atgriezts no servera.';

  @override
  String get legacyUidbc2f6bd85 => 'Pašlaik nav pieejami brīdinājumi.';

  @override
  String get legacyUi9b519b14b9 => 'Šajā dienā nav notikumu';

  @override
  String get legacyUi354cfe028c =>
      'Šīs izmaiņas piešķir globālu vai dzēš piekļuvi. Vai jūs tos pielietojat šim komandas loceklim?';

  @override
  String get legacyUi0f6cc3a89c => 'Šomēnes';

  @override
  String get legacyUi77528c94d9 => 'Šogad';

  @override
  String get legacyUi951f495b34 => 'Šo darbību nevar atcelt.';

  @override
  String get legacyUi9b646010b8 => 'Šāds failu veids nav atļauts.';

  @override
  String get legacyUi1b4785331d => 'Šomēnes';

  @override
  String get legacyUi0e606e3993 =>
      'Šajā saglabātajā dashboard vēl nav widgetu.';

  @override
  String get legacyUi1e191e95f4 => 'Šī biļete ir slēgta.';

  @override
  String get legacyUi8866cb1e0a =>
      'Tas izmanto vienu konta kredītu, kad transportlīdzeklis ir tiesīgs.';

  @override
  String get legacyUi7b72883e07 => 'Šonedēļ';

  @override
  String get legacyUi261bd2f51b => 'Biļešu saruna';

  @override
  String get legacyUie1b858991f => 'Biļete tika izveidota.';

  @override
  String get legacyUi61322c9a86 => 'Biļetes detaļas';

  @override
  String get legacyUif1e8e34245 => 'Biļešu informācija nav pieejama';

  @override
  String get legacyUiaa27494c39 => 'Biļešu statuss tiek atjaunināts.';

  @override
  String get legacyUiedcd363083 => 'Laiks ārā';

  @override
  String get legacyUi768e0c1c69 => 'Virsraksts';

  @override
  String get legacyUie39bf0152d => 'Šodienas attālums';

  @override
  String get legacyUif43482f042 => 'Šodien ir Eng. stundas';

  @override
  String get legacyUi7adacb5405 => 'Toggle statuss';

  @override
  String get legacyUi6d91e0bb03 => 'Tolerance';

  @override
  String get legacyUid1bbcb6c01 => 'Tolerance (metru mērīšanas)';

  @override
  String get legacyUi63cfb27f40 => 'Top klienti';

  @override
  String get legacyUibc6debbc28 => 'Top izpildes aktīvi';

  @override
  String get legacyUib25928c699 => 'Kopumā';

  @override
  String get legacyUia672e7faed => 'Pilnībā uzlikts Eng. stundas';

  @override
  String get legacyUie9511a6560 => 'Kopumā saņemts';

  @override
  String get legacyUia028fce203 => 'Kopējais lietotāju';

  @override
  String get legacyUi5bcce6c936 => 'Visi Transportlīdzekļi';

  @override
  String get legacyUi7b777b27e0 => 'Kopējais motora stundu skaits';

  @override
  String get legacyUi8578188376 => 'Kopējais logs';

  @override
  String get legacyUi0538b10824 => 'Sēdekļa līnija QR';

  @override
  String get legacyUi070fb0b6ea => 'Track link izdzēsts.';

  @override
  String get legacyUief1f899cb2 => 'Darījuma detaļas';

  @override
  String get legacyUi06d8ffe653 => 'Darījumu ID';

  @override
  String get legacyUi105b1510d9 =>
      'Darījumu aktivitāte parādīsies šeit, kad tā būs pieejama.';

  @override
  String get legacyUid016e453e5 => 'Darījuma detaļas';

  @override
  String get legacyUiab39260fea => 'Pārejas';

  @override
  String get legacyUic10d76c9a4 => 'Transports';

  @override
  String get legacyUie82c27ca1d => 'Trip atcelts';

  @override
  String get legacyUi4a9e77914e => 'Izmēģiniet citu nosaukumu vai plāksni.';

  @override
  String get legacyUi4e653834fa => 'Mēģiniet meklēt vai filtrēt citādi.';

  @override
  String get legacyUi39d6420eaa => 'Izmēģiniet citu meklēšanas terminu';

  @override
  String get legacyUi0ba628a33e => 'Izmēģiniet citu meklēšanas terminu.';

  @override
  String get legacyUi10239b38b5 =>
      'Mēģiniet pielāgot pašreizējos filtrus vai meklēšanas vaicājumu.';

  @override
  String get legacyUi2253479cff => 'Mēģiniet pielāgot savus filtrus.';

  @override
  String get legacyUie3f4c649b5 => 'Mēģiniet citu vārdu vai numuru.';

  @override
  String get legacyUi10f570e880 =>
      'Mēģiniet mainīt filtrus vai meklēšanas vaicājumu.';

  @override
  String get legacyUif28432df1f => 'Mēģiniet mainīt filtru.';

  @override
  String get legacyUi3c86b09439 => 'Mēģiniet mainīt meklēšanu vai filtrus.';

  @override
  String get legacyUi0ba0bd18bf =>
      'Mēģiniet tīrīt meklēšanas vai statusa filtru.';

  @override
  String get legacyUi7a2fe508f6 =>
      'Mēģiniet atdzesēt. Ja tas turpinās, jūsu kontam var nebūt paziņojumu preferenču.';

  @override
  String get legacyUia0b470cb00 => 'Twitter / X';

  @override
  String get legacyUi8981df4d6a => 'Twitter/X';

  @override
  String get legacyUi3deb745651 => 'Tips';

  @override
  String get legacyUie298b0ec36 => 'Tips ';

  @override
  String get legacyUi4b3072dd4e => 'Komandas veids Payload';

  @override
  String get legacyUi5712bb4ea1 => 'Manuāli';

  @override
  String get legacyUi968be8d576 => 'Nav iespējams mainīt paroli.';

  @override
  String get legacyUi1da33a6b30 => 'Nevar apdzīt pilsētas.';

  @override
  String get legacyUia4c5468d38 => 'Nevar uzlikt uzņēmuma detaļas.';

  @override
  String get legacyUicbae41853b => 'Nav iespējams ielādēt veidlapas opcijas.';

  @override
  String get legacyUid06763ac1a => 'Nevar pārvietot valsti.';

  @override
  String get legacyUia471ebf750 => 'Nevar ielādēt lietotājus.';

  @override
  String get legacyUibf0bc28bdb => 'Nevar pārvadāt transportlīdzekļus.';

  @override
  String get legacyUid73d7a7c96 => 'Nevar Atvērts Fails.';

  @override
  String get legacyUi8ace6e9280 => 'Nav iespējams atvērt attēla pikera.';

  @override
  String get legacyUidcbaa0588e =>
      'Nav iespējams atvērt navigāciju šim transportlīdzeklim.';

  @override
  String get legacyUi14fdbab84b => 'Nevar atvērt šo pielikumu.';

  @override
  String get legacyUia457295e9f => 'Nav iespējams izlasīt izvēlēto attēlu.';

  @override
  String get legacyUi9e97e5bfed => 'Neiespējami atjaunot lietotājus.';

  @override
  String get legacyUi800f200671 => 'Nav iespējams atjaunināt statusu.';

  @override
  String get legacyUice1c9c972b =>
      'Nav iespējams atjaunināt komandas locekļa statusu.';

  @override
  String get legacyUib5f12c7d4f => 'Nav iespējams atjaunināt komandas locekli.';

  @override
  String get legacyUia046b8ac56 => 'Nav iespējams atjaunināt serveri URL.';

  @override
  String get legacyUi896bfd3a9a => 'Neizsniegtais';

  @override
  String get legacyUi7be6acc7f8 => 'Neatkarīgs lietotājs?';

  @override
  String get legacyUi05027a8753 => 'Neatkarīgais lietotājs';

  @override
  String get legacyUi2d5a96092e => 'Neizsniegtais transportlīdzeklis';

  @override
  String get legacyUi39fc721248 => 'Atsaukt';

  @override
  String get legacyUice77c2f42c => 'Unikāls kods';

  @override
  String get legacyUif6b935ab33 => 'vienība';

  @override
  String get legacyUi07b032b56f => 'Neraugoties';

  @override
  String get legacyUi100cb4d890 => 'Nepieņemts failu veids.';

  @override
  String get legacyUicb9925a338 =>
      'Neatbalstīts formāts. Izmantojiet PNG, JPG, JPEG vai WEBP.';

  @override
  String get legacyUi99974d3476 => 'Nepieejams widget';

  @override
  String get legacyUieb27a190c0 => 'Neapstiprināts';

  @override
  String get legacyUi61dcf34e70 => 'Atjaunināt Parole';

  @override
  String get legacyUieae1f5caf5 => 'Aktualizēts statuss';

  @override
  String get legacyUif2f8570ddd => 'atjaunināts';

  @override
  String get legacyUi22714274a4 => 'Atjaunināts at';

  @override
  String get legacyUi8bdf057f91 => 'Augšupielādēt';

  @override
  String get legacyUi9e2628eec4 => 'Augšupielādēt Dokuments';

  @override
  String get legacyUidcad7d982a => 'Augšupielādējiet dokumentu, lai sāktu.';

  @override
  String get legacyUi73183a7050 => 'Augšupielādēt Dokuments';

  @override
  String get legacyUid714896782 =>
      'Uzlādējiet dokumentus par šo transportlīdzekli.';

  @override
  String get legacyUi4b87ccd949 =>
      'Upload vadītāja failus, piemēram, licences vai identitātes pierādījumus.';

  @override
  String get legacyUi6aafa80cab => 'Uptime';

  @override
  String get legacyUif1f71137de => 'Izmantojiet spēcīgu un unikālu paroli';

  @override
  String get legacyUid81b6af542 => 'Izmantojiet visu';

  @override
  String get legacyUi5895bc72eb =>
      'Izmanto reģionālajiem noklusējuma rādītājiem, piemēram, valūtu, laika zonu un maršrutu.';

  @override
  String get legacyUi81c9245d46 => 'Lietotāju biļetes';

  @override
  String get legacyUi81939432dd => 'Lietotāju darbības';

  @override
  String get legacyUi0abfc13cb8 => 'Lietotājs ir piešķīris.';

  @override
  String get legacyUi6188702f9e => 'Lietotājs izveidots un izvēlēts';

  @override
  String get legacyUi0ba72d0bce => 'Lietotājs ir izdzēsts.';

  @override
  String get legacyUi8fd72dd6f9 => 'Lietotājam ir nepieciešams';

  @override
  String get legacyUi5ed13310cc => 'Lietotājs ir nepieciešams.';

  @override
  String get legacyUib0b238b57a => 'Lietotāja atļaujas atjauninātas';

  @override
  String get legacyUia42cd2f9d5 => 'Lietotājs nav reģistrēts.';

  @override
  String get legacyUi2355aced23 => 'Lietotājs ir atjaunināts.';

  @override
  String get legacyUi84c29015de => 'Lietotājvārds';

  @override
  String get legacyUib1974b83bc => 'Lietotāja vārds (vēlams)';

  @override
  String get legacyUi2c7ab350b3 => 'E-pasts vai lietotājvārds';

  @override
  String get legacyUi73dbef356e => 'VIN (neatkarīgi no izvēles)';

  @override
  String get legacyUi39852971ee => 'VIN numuri';

  @override
  String get legacyUia4aefa35c3 => 'derīgs';

  @override
  String get legacyUi8dce170de2 => 'Vērtība';

  @override
  String get legacyUi7bac966778 => 'Transportlīdzeklis / Plāns';

  @override
  String get legacyUi43188a5960 => 'Transportlīdzekļu detaļas';

  @override
  String get legacyUi2d80c33ed3 => 'Transportlīdzekļu notikumi';

  @override
  String get legacyUi4d461104bf => 'Transportlīdzekļa izbeigšanās';

  @override
  String get legacyUi9e47ccbff4 =>
      'Transporta līdzeklis IMEI ir nepieciešams, lai ielādētu notikumus.';

  @override
  String get legacyUi2b51e72835 =>
      'Transportlīdzeklim IMEI ir nepieciešams uzlādēt sensorus.';

  @override
  String get legacyUief04c2235a =>
      'Transportlīdzeklim IMEI ir nepieciešams ielādēt telemetrijas žurnālus.';

  @override
  String get legacyUi62dc158d0e => 'Transportlīdzekļu marķējums';

  @override
  String get legacyUicb4e4154e4 => 'Mērķa transportlīdzeklis';

  @override
  String get legacyUi92dc53a1bc => 'Transportlīdzeklis Nosaukums';

  @override
  String get legacyUi441399c250 => 'Transportlīdzekļu izvēle';

  @override
  String get legacyUi2d6ca00998 => 'Transportlīdzekļa tips';

  @override
  String get legacyUi5c931770ef => 'Transportlīdzekļu darbības';

  @override
  String get legacyUi6ac26355c9 =>
      'Transportlīdzekļa aktivitātes un sistēmas žurnāli parādīsies šeit.';

  @override
  String get legacyUi4e4942337f => 'Transportlīdzeklis un plāns';

  @override
  String get legacyUi6ec60a25f7 => 'Automašīna ir piešķirta.';

  @override
  String get legacyUia31471cef9 =>
      'Transportlīdzekļa piešķiršana vai transportlīdzekļa atjauninājumi parādīsies šeit.';

  @override
  String get legacyUib7975a2537 => 'Transportlīdzeklis dzēsts.';

  @override
  String get legacyUiff47117f38 => 'Transportlīdzekļa informācija';

  @override
  String get legacyUia1fbfba50c => 'Transportlīdzekļu detaļas nav pieejamas.';

  @override
  String get legacyUi79c500fa20 => 'Transportlīdzekļu datums Riga';

  @override
  String get legacyUie981db4fa0 => 'Automašīnu izstāde tiks apskatīta šeit.';

  @override
  String get legacyUi7eefc642f4 => 'Transportlīdzekļu grupa';

  @override
  String get legacyUi5cd0230ee5 => 'Trūkst transportlīdzekļa ID.';

  @override
  String get legacyUi39ea43c097 => 'Transportlīdzekļa identifikācijas numurs';

  @override
  String get legacyUida83429197 => 'Transportlīdzeklis Nosaukums';

  @override
  String get legacyUi750a5503ac => 'Transportlīdzekļa pozīcija';

  @override
  String get legacyUi40a1e7dd80 => 'Transportlīdzekļa reģistrs nav pieejams.';

  @override
  String get legacyUi686853d97d =>
      'Automašīnas atkārtotā maksājuma iesniegšana';

  @override
  String get legacyUie1071916e2 => 'Automašīnas atjaunošana reģistrēta.';

  @override
  String get legacyUibf31403ac2 => 'Transportlīdzekļu apjoms';

  @override
  String get legacyUi3c760a5151 => 'Transportlīdzekļu pakalpojumi';

  @override
  String get legacyUi9aafada9ec =>
      'Transportlīdzekļa pārbaude nav pieejama. Ielādēt pirms rediģēšanas.';

  @override
  String get legacyUia0d9ad9324 => 'Automobiļu servisa atjauninājumi';

  @override
  String get legacyUi97d4120359 => 'Transportlīdzekļu pakalpojumi';

  @override
  String get legacyUif9709ba7c4 =>
      'Transportlīdzekļa telemetrijas atjauninājumi automātiski. Manuālā pabeigšana ir pieejama tikai pašreizējai apstāšanās vietai.';

  @override
  String get legacyUi9644381920 => 'Transportlīdzekļa tips';

  @override
  String get legacyUi8b26242493 => 'Transportlīdzekļa tipa filtri';

  @override
  String get legacyUi2a37343d0a => 'Transportlīdzeklis nav piešķirts.';

  @override
  String get legacyUif28657d034 => 'Transportlīdzeklis nav pieejams';

  @override
  String get legacyUi917981e400 => 'Automobiļa atjauninājums ir.';

  @override
  String get legacyUi02236966b5 => 'Ietekmētās transportlīdzekļu';

  @override
  String get legacyUi776abb6631 => 'Transportlīdzekļi assigned';

  @override
  String get legacyUi433457e28d => 'Transportlīdzekļus nevarēja iekraut.';

  @override
  String get legacyUi03128bed90 => 'Pārbaude';

  @override
  String get legacyUiaed3b8c6a7 => 'Pārbaudīts';

  @override
  String get legacyUidda6ac27b9 => 'Pārbaudiet';

  @override
  String get legacyUi69bd4ef9fb => 'Skatīt';

  @override
  String get legacyUi5b9306d29c => 'Skatīt maksājumus';

  @override
  String get legacyUie3c9374cd6 => 'Skatīt visus trips';

  @override
  String get legacyUib1614cb4e6 => 'Skatīt / Download';

  @override
  String get legacyUi1b6cc58781 => 'Pārkāpumi pēc smaguma';

  @override
  String get legacyUi1fe59390ac => 'redzams';

  @override
  String get legacyUi4fc5a421da => 'Skatīt: Admin';

  @override
  String get legacyUi1448afee1d => 'redzams autovadītājs';

  @override
  String get legacyUib60862f485 => 'Portfelis';

  @override
  String get legacyUic4fe2a7498 => 'WEB push';

  @override
  String get legacyUi2e8a57cc5c => 'Tīmekļa vietne';

  @override
  String get legacyUib32233ad82 => 'Tīmekļa vietne URL';

  @override
  String get legacyUica976c5dc6 => 'Nedēļas salīdzinājums';

  @override
  String get legacyUidd322f2dc7 => 'Rietumu';

  @override
  String get legacyUib336fc5587 => 'WhatsApp';

  @override
  String get legacyUi16ec75e229 => 'Kurš no saņēmējiem redzēs izejas kastē.';

  @override
  String get legacyUi682d44be54 => 'ar ierīci';

  @override
  String get legacyUi0a58e1d0a2 => 'Rakstīt atbildi';

  @override
  String get legacyUi126cd2cd36 => 'Rakstīt atbildi…';

  @override
  String get legacyUib58c0082b4 => 'Jūs visi esat nozvejotas.';

  @override
  String get legacyUi558865a16f => 'YouTube';

  @override
  String get legacyUid3639ca4df => 'Jūsu kontam nav atļaujas skatīt šo sadaļu.';

  @override
  String get legacyUice100fe123 =>
      'Jūsu izmaiņas tiks zaudētas. Šo darbību nevar atcelt.';

  @override
  String get legacyUi9b3cbed5c4 => 'Tālummaiņa';

  @override
  String get legacyUi4fc05f2763 => 'Zoom uz';

  @override
  String get legacyUia4ae4b24a1 => 'Zoom out';

  @override
  String get legacyUib6958e3c52 => 'Apikey vai lietotāja vārds';

  @override
  String get legacyUib5f203a910 => 'CmdD';

  @override
  String get legacyUif05135d639 => 'Apdrošināšana, atļauja';

  @override
  String get legacyUid127ec8ef2 => 'jane@company.com';

  @override
  String get legacyUi216fb6179a => 'km/h, C, V';

  @override
  String get legacyUi7252f9e8d5 => 'Pēdējās 7 dienas';

  @override
  String get legacyUibbdead93fb => 'Licence, identitāte, atļauja';

  @override
  String get legacyUid7cb0327fd => 'Licence, apdrošināšana';

  @override
  String get legacyUica62660225 => 'noreply@example.com';

  @override
  String get legacyUid043e53c7d => 'Kārlis';

  @override
  String get legacyUi11c8ce1244 => 'recipient@example.com';

  @override
  String get legacyUi4b329f8934 => 'ātrums, degviela';

  @override
  String get legacyUi65e012062c => 'support@example.com';

  @override
  String get legacyUi0bd41b4761 => 'Šomēnes';

  @override
  String get legacyUie92d4d638a => 'VK / MO';

  @override
  String get legacyUia126722ec0 => 'Nepieciešama uzmanība';

  @override
  String get legacyUi51eab2420d => 'Dispatcher darbība';

  @override
  String get legacyUi8bdea32153 => 'Līdz šim nav aktivitātes.';

  @override
  String get legacyUi05e3a866c3 =>
      'Plāns tika saglabāts, bet dažus braucienus nevarēja ģenerēt.';

  @override
  String get legacyUi2924d70976 => 'Datums tikai';

  @override
  String get legacyUi63f39eeeb7 => 'fiksēts laiks';

  @override
  String get legacyUi6930391c64 => 'Laika slēdzis';

  @override
  String get legacyUi601d153162 => 'Daudz dienas';

  @override
  String get legacyUif61eadaf15 => 'Procesā';

  @override
  String get legacyUia1bf92eff4 => 'Atcelts';

  @override
  String get legacyUic7dfb6f1d9 => 'Pārtraukums';

  @override
  String get legacyUi90303d8df2 => 'beidzas';

  @override
  String get legacyUi59f1111618 => 'Uz Trip';

  @override
  String get legacyUi2b613fb829 => 'Nav piešķirts';

  @override
  String get legacyUib564001a58 => 'Izmanto';

  @override
  String get legacyUi736d1eee8e => 'Neaktīvs transportlīdzeklis';

  @override
  String get legacyUif4330844fd => 'Automašīnas licences bloķēšana';

  @override
  String get legacyUiabf81c35d4 => 'Autovadītājs nepieciešama';

  @override
  String get legacyUi2c9c1f7914 => 'Nepieejams';

  @override
  String get legacyUi8e9f1d6e54 => 'Neuzsākta';

  @override
  String get legacyUi4310ed540c => 'vēlu';

  @override
  String get legacyUiaccac60339 => 'Autovadītāja izņēmums';

  @override
  String get legacyUi6b535fa681 => 'Nav Telemetrija';

  @override
  String get legacyUi38a9e21ed9 => 'Ceļa novirze';

  @override
  String get legacyUi1f5a1abf2f => 'Pilnīga';

  @override
  String get legacyUi5a436b7939 => 'Pievienojiet piezīmi';

  @override
  String get legacyUi65c821a596 => 'Tiešraide';

  @override
  String get legacyUi189cc40c22 => 'Stāvoklis';

  @override
  String get legacyUi41c8e43d9e => 'Transportlīdzekļu GPS';

  @override
  String get legacyUic1220e845b => 'Flotes vadītājs';

  @override
  String get legacyUi601f5ff70b => 'Sistēmas automatizācija';

  @override
  String get legacyUi8b57ec8c92 => 'Izveidots uzdevums';

  @override
  String get legacyUi368e5b125f => 'Atzīta atļauja';

  @override
  String get legacyUid00c8926f5 => 'Auto ceļojums sākās';

  @override
  String get legacyUic4b75c3924 => 'Auto ceļojums pabeigts';

  @override
  String get legacyUif98c835c4f => 'Autovadītāja ceļojums pabeigts';

  @override
  String get legacyUi4bb573b356 => 'Auto atgriežas';

  @override
  String get legacyUi52cd528ad4 => 'Automašīnas pabeigšana';

  @override
  String get legacyUicf338ebe5c => 'Autovadītāja pabeigta darbība';

  @override
  String get legacyUi7ef2940c95 => 'Sākas maršruta novirzīšana';

  @override
  String get legacyUi55d93aed45 => 'Ceļa atkāpes izlabo';

  @override
  String get legacyUi654c568718 => 'Telemetrs nav sācies';

  @override
  String get legacyUi66676d64b0 => 'Telemetrs netiek izslēgts';

  @override
  String get legacyUi2a398797b5 => 'Ātrums sākas';

  @override
  String get legacyUif7d315eb62 => 'Ātrums tīrīts';

  @override
  String get legacyUia22d66c857 => 'Ieraudzīja';

  @override
  String get legacyUi5a000ad7bd => 'Skipēda';

  @override
  String get legacyUi4028c0c8b4 => 'Nav pieejams';

  @override
  String get legacyUi5f174de1cc => 'pierādījums';

  @override
  String get legacyUi4e91ee6122 => 'Konta laiks';

  @override
  String get legacyUi4dda6a4505 => 'Kopējais trips';

  @override
  String get legacyUi523baab918 => 'Nākamais';

  @override
  String get legacyUicc6e7b6a29 => 'kavēšanās';

  @override
  String get legacyUie9fab1cf3a => 'Laika gaitā pabeigti trips';

  @override
  String get legacyUibbb47a7157 => 'Procentuāli laika';

  @override
  String get legacyUi944b223791 => 'Attālums km';

  @override
  String get legacyUi7c9352eed6 =>
      'Īss ziņojums tiks nosūtīts, izmantojot pašreizējo SMTP config.';

  @override
  String get legacyUid173234df0 =>
      'ACC nozīmē Wire / ACC. Motion nozīmē motion fallback.';

  @override
  String get legacyUi598ed2889b => 'Piekļuves atļaujas';

  @override
  String get legacyUi9a6d95b0c5 => 'Aktīvs konts';

  @override
  String get legacyUi8d00c06a55 =>
      'Aktivitātes, transportlīdzekļu notikumu un telemetrijas žurnāli';

  @override
  String get legacyUi61cc55aa04 => 'Pievienot';

  @override
  String get legacyUiee01d7c402 => 'Pievienot jaunu administratoru';

  @override
  String get legacyUib9b1e23f27 => 'Pievienot jaunu lietotāju';

  @override
  String get legacyUif2f8674f8a => 'Pievienojiet jaunu transportlīdzekli';

  @override
  String get legacyUi23a75918ab => 'Adopcija un izaugsme';

  @override
  String get legacyUi80643ec204 => 'Progresīvais tīrīšanas līdzeklis';

  @override
  String get legacyUicf963e5241 => 'Advanced filtri';

  @override
  String get legacyUi3aea7b29d9 =>
      'Paplašinātas ziņošanas funkcijas nav pieejamas publiskajā demo. Pierakstieties ar OpenVTS kontu, lai palaistu, lapu, vizualizētu un eksportētu flotes ziņojumus.';

  @override
  String get legacyUi056677c12f => 'Brīdinājums par smagumu';

  @override
  String get legacyUif89ae580e8 => 'Visi aktieri';

  @override
  String get legacyUiaeae2d71be => 'Visi brīdinājumi';

  @override
  String get legacyUic0e8e58c1a => 'Visi avoti';

  @override
  String get legacyUic1cbbe0c5d => 'Atļauts novirzīt';

  @override
  String get legacyUi826499f6b1 =>
      'Ikgadējais segums un klientu apkalpošana ir atsevišķi.';

  @override
  String get legacyUi40e69b5db3 => 'Atvēlētais transportlīdzeklis';

  @override
  String get legacyUi6771ade6e8 => 'Pielikumi';

  @override
  String get legacyUi52b258c824 =>
      'Īsumā aprakstiet problēmu un vajadzības gadījumā pievienojiet failus.';

  @override
  String get legacyUi2f3b5c55bc => 'Browse';

  @override
  String get legacyUi00189ab9b2 => 'CSV templis';

  @override
  String get legacyUi19db82215d =>
      'Mainīt savu paroli, lai nodrošinātu piekļuvi kontam.';

  @override
  String get legacyUi3f657f29e6 => 'Izvēlies jaunu paroli';

  @override
  String get legacyUicbd1538094 =>
      'Izvēlieties, kā transportlīdzekļu brīdinājumi, pārspīlēti notikumi un ģeofenzijas notikumi nonāk pie jums.';

  @override
  String get legacyUic7cd13c042 =>
      'Izvēlieties lapas un ziņojumus, kas ir pieejami šim lietotājam. Izmaiņas arī ierobežo piekļuvi, ko tās var piešķirt apakšlietotājiem.';

  @override
  String get legacyUibe10f5c042 =>
      'Izvēlieties, ko šis dalībnieks var apskatīt, rediģēt un dzēst. Pašu attiecas uz viņu ierakstiem; Globālais attiecas uz jūsu kontu.';

  @override
  String get legacyUi7834f4a6f4 =>
      'Izvēlieties, kur tiek piegādāti brīdinājumi šim paziņojumu grupai.';

  @override
  String get legacyUic23350ccde => 'Komandas detaļas';

  @override
  String get legacyUib2c253ba1c =>
      'Aizpildiet sadaļas zemāk. Nepieciešamie lauki ir atzīmēti ar zvaigznīti (*).';

  @override
  String get legacyUia2b4ac96b2 =>
      'Pabeigti braucieni pēc dienesta datuma. Nākamie uzdevumi ir pieejami Trips.';

  @override
  String get legacyUib3feb31fcb => 'Konfigurējiet savu ziņojumu';

  @override
  String get legacyUi878b163022 => 'Noskaidro tīrīšanas';

  @override
  String get legacyUi9041d3c666 =>
      'Sazinieties ar savu administratoru, lai piešķirtu transportlīdzekļus.';

  @override
  String get legacyUi8e2fc0ffdc =>
      'Izveidojiet kompaktu pieteikšanās profilu ar kontrolētu piekļuvi.';

  @override
  String get legacyUi93c1ed632d =>
      'Izveidot un pārvaldīt ģeofences, interešu punkti un maršrutus.';

  @override
  String get legacyUie4781f0bde =>
      'Izveidot un pārvaldīt operatīvos maršrutu koridori.';

  @override
  String get legacyUi6571e94148 =>
      'Izveidojiet drošas publiskas saites, lai izsekotu dzīviem transportlīdzekļiem.';

  @override
  String get legacyUie09271eeb7 => 'Tika radīti: ';

  @override
  String get legacyUidb0d2488de => 'Pašreizējais uzdevums';

  @override
  String get legacyUif8ece934c7 => 'Dienas attālums kopējais';

  @override
  String get legacyUicb47dca7e3 =>
      'Dienas kopējais apjoms izvēlētajam diapazonam';

  @override
  String get legacyUi71d6e89bcc => 'Dienas vs nakts braukšana';

  @override
  String get legacyUi2f3c38363d => 'Dzēst POI';

  @override
  String get legacyUi30c6c6352a => 'Dzēst Ģeožogs';

  @override
  String get legacyUic6f82fca90 => 'Dzēst Maršruts';

  @override
  String get legacyUie543c4fd0c => 'Demo darba telpa • Read-only';

  @override
  String get legacyUi50dd7fb720 => 'Konfigurācijas ierīce';

  @override
  String get legacyUi0cf40756a6 => 'Izveidojiet un pārvaldīt darbības robežas.';

  @override
  String get legacyUi243f6cfeec => 'Braucam kilometru';

  @override
  String get legacyUie30d463652 => 'Autovadītāja dati nav pieejami.';

  @override
  String get legacyUi251b80c58c => 'E-pasta abonēšana';

  @override
  String get legacyUibe482973b9 => 'Iespēja SMTP';

  @override
  String get legacyUi21685f000f => 'Pabeidziet šo sesiju šajā ierīcē.';

  @override
  String get legacyUide4f0c9387 => 'Filtrēt notikumus';

  @override
  String get legacyUi6e74f5ccbd => 'Notikumi pēc veida';

  @override
  String get legacyUi74bbe75120 => 'Drīzumā izbeigsies';

  @override
  String get legacyUi8d00705083 => 'Izbeigšanās datums';

  @override
  String get legacyUi0da7bfa1a0 => 'Izbeigšanās datums (vēlams)';

  @override
  String get legacyUi86baf678e1 => 'Neveiksmīgi riteņi';

  @override
  String get legacyUi2b1d93a2c6 => 'Filtrs Darbību žurnāli';

  @override
  String get legacyUi9a4184cef3 =>
      'Filtrēt pēc administratora un datuma diapazona.';

  @override
  String get legacyUi96e578211a => 'Filtri';

  @override
  String get legacyUi5360d40661 => 'Autoparks OS';

  @override
  String get legacyUi03d25e01e5 => 'Izveidojiet no meklēšanas';

  @override
  String get legacyUi4d8abbdc5d => 'Dizaina ziņojums';

  @override
  String get legacyUie16305f8b0 => 'Neveiksmīga paaudze';

  @override
  String get legacyUid81feb6ae1 => 'Iegūstiet vēsturi';

  @override
  String get legacyUi6fa6308619 =>
      'Saņemiet paziņojumu, kad piešķirtās transportlīdzekļi novirzās.';

  @override
  String get legacyUi4b6d6a3015 => 'Svarīgi';

  @override
  String get legacyUic5288872fd =>
      'Neaktīvie maršruti paliek arhivēti, bet redzami.';

  @override
  String get legacyUi44caf74675 => 'Inbox iesniegums';

  @override
  String get legacyUi3f33f2e865 =>
      'Iekļaut pilnu ceļu, piemēram, http://192.168.1.10:3000/api';

  @override
  String get legacyUi1919090902 => 'Pēdējais login: ';

  @override
  String get legacyUi1c747b4f98 => 'Jaunākais serveris darbība';

  @override
  String get legacyUi9e1bba7129 => 'Pēdējais periods';

  @override
  String get legacyUi72da77c7b7 =>
      'Dzīvās koordinātas nav pieejamas šim transportlīdzeklim.';

  @override
  String get legacyUi3e893cdfd5 =>
      'Iekārtu un pakalpojumu sniedzēju uzlādes veidi…';

  @override
  String get legacyUi93fe7c05af => 'Notiek Dokuments types ielāde…';

  @override
  String get legacyUi75e940ee30 => 'Loading vēsture';

  @override
  String get legacyUi59c3981787 => 'Vēstures ielādēšana…';

  @override
  String get legacyUibbe4cbd55c => 'Notiek Profils ielāde';

  @override
  String get legacyUica88017dfa => 'Ieslēguma statuss…';

  @override
  String get legacyUid1ccf4c3e4 => 'Notiek Transportlīdzekļi ielāde…';

  @override
  String get legacyUif4e14815b1 => 'Login kā admin';

  @override
  String get legacyUi353bd1ef01 => 'Logu pēc kategorijas';

  @override
  String get legacyUib2af2f11de => 'Logu līmenis pēc līmeņa';

  @override
  String get legacyUi8c97e4f07d =>
      'Pārvaldīt vadītājus un apakšlietotājus, kas saistīti ar jūsu flotu.';

  @override
  String get legacyUi41948edc3a =>
      'Pārvaldīt vadītāji, uzdevumi, dokumenti un darbību.';

  @override
  String get legacyUi93b23afae0 =>
      'Pārvalda svarīgas vietas un darbības punktus.';

  @override
  String get legacyUi68669149c0 =>
      'Pārvaldīt sub lietotājus un transportlīdzekļu piekļuvi.';

  @override
  String get legacyUi9fcd87c64d => 'Pārvaldiet abonēšanas cenu plānus.';

  @override
  String get legacyUi274ef56d8e =>
      'Transakciju pārvaldība un transportlīdzekļu abonēšanas atjaunošana';

  @override
  String get legacyUiff92dafaaf =>
      'Pārvaldīt lietotājus, pieteikšanās piekļuvi, kontaktus un piešķirtās transportlīdzekļus.';

  @override
  String get legacyUib42578bf99 =>
      'Manuālie maksājumi atjaunina darījumus un analīzi pēc veiksmīgas iesniegšanas.';

  @override
  String get legacyUi421878a774 => 'Kartes dati © Google';

  @override
  String get legacyUi2cf55e0f5b => 'Kartes detaļas';

  @override
  String get legacyUi9a3aa11de5 => 'Kartes veids';

  @override
  String get legacyUi09d3670056 =>
      'Maksimālais izmērs 10 MB. Bloķēts: exe, js, html, htm';

  @override
  String get legacyUife0c6bc7dd => 'Mobilā push diagnostika';

  @override
  String get legacyUif6f444180f =>
      'Uzraudzīt darbspēju, atkarības un drošas darbības';

  @override
  String get legacyUi1a63cbf994 => 'Jaunā saite';

  @override
  String get legacyUia40ad15529 => 'Jaunais atbalsta biļete';

  @override
  String get legacyUi9f2d2d7331 => 'Nav konfigurēti lietotāja dokumentu tipi.';

  @override
  String get legacyUi9ec5ec0752 =>
      'Nav aktīvu ģeofēnu - visi ģeofēni ir iekļauti.';

  @override
  String get legacyUi0a181de203 =>
      'Nav pieejami administratori. Atdzesējiet un mēģiniet vēlreiz.';

  @override
  String get legacyUi43f32b9b9d => 'Nav kontaktinformācijas';

  @override
  String get legacyUie55a0728f0 => 'Nav ģeofēnijas, lai skatītu';

  @override
  String get legacyUi115fe0fac7 => 'Grupas nav atrastas';

  @override
  String get legacyUida501f43fd => 'Paaugstināšanas dati vēl nav.';

  @override
  String get legacyUi454fe267a7 => 'Nav metadatu';

  @override
  String get legacyUi2540cc1f1a => 'Nav gaidāmo atjaunošanas pieprasījumu.';

  @override
  String get legacyUi7cd1d44b3c => 'Nav atrasts neviens ieraksts.';

  @override
  String get legacyUi658e79f9dc => 'Nav atrasts rezultāts';

  @override
  String get legacyUif018f94f6e =>
      'Nav rindu, kas atbilstu izvēlētajiem ziņojuma filtriem.';

  @override
  String get legacyUibddbb17fc4 => 'Nav izvēles = viss';

  @override
  String get legacyUi9aba7bbe44 => 'Nav izvēles = visas ģeofēnas.';

  @override
  String get legacyUifd548f1c32 =>
      'Nav sensoru, kas konfigurēti šim transportlīdzeklim';

  @override
  String get legacyUi162d1ddec0 => 'Neviens komandas aktivitāte nav atrasta.';

  @override
  String get legacyUi8f91f15684 => 'GPS vietas nav';

  @override
  String get legacyUi74ac3b3d0d => 'Nav piešķirts transportlīdzeklis.';

  @override
  String get legacyUia26d9edac3 =>
      'Jūsu kontā nav piešķirtas transportlīdzekļu';

  @override
  String get legacyUie4b1dbf423 => 'Transportlīdzekļi nav atrasts';

  @override
  String get legacyUi6eef664840 => 'Neviens';

  @override
  String get legacyUif8ae6c8bbe => 'Neatzīst';

  @override
  String get legacyUia92e15bc0a => 'Paziņošanas preferences';

  @override
  String get legacyUic71ffe5d22 => 'Cooldown paziņojums';

  @override
  String get legacyUicb88cbc310 =>
      'Informēt, kad transportlīdzeklis atstāj maršrutu';

  @override
  String get legacyUi0049196b0b => 'Nudge 10 m';

  @override
  String get legacyUia49d76ddc1 => 'Viena automašīna';

  @override
  String get legacyUi0080aaa977 => 'Open VTS';

  @override
  String get legacyUi032a6dcfd8 =>
      'Atveriet atbalsta biļeti, lai pārskatītu pilnu sarunu.';

  @override
  String get legacyUi50f8c47b2b => 'Atvērts navigācijai';

  @override
  String get legacyUi89202c7fd8 => 'Cits dokuments';

  @override
  String get legacyUi27b4bf6d1b =>
      'Iziešanas pasta izmanto šo serveri, kad tas ir aktīvs.';

  @override
  String get legacyUi619d7adc2c =>
      'Maksājums tiks parādīts nekavējoties darījumu sarakstā.';

  @override
  String get legacyUidc32a816e9 =>
      'Pastāvīgi noņemiet vēsturiskās rindas, kas ir vecākas par saglabāšanas periodu.';

  @override
  String get legacyUic2ff2762ca => 'Atlasiet a Fails';

  @override
  String get legacyUi3585d74456 => 'Izturēt pašreizējo izbeigšanos';

  @override
  String get legacyUia9a96ec019 => 'Primārā';

  @override
  String get legacyUi668c4636aa => 'Piegādes pierādījums';

  @override
  String get legacyUif702b26481 => 'Rādīt pēc darījumu skaita';

  @override
  String get legacyUid03c65244f => 'Pārrēķiniet no plāna';

  @override
  String get legacyUi72d5617f3f => 'Nesenās aktivitātes';

  @override
  String get legacyUi255e5788a2 => 'Atgūt savu kontu';

  @override
  String get legacyUi505dddc915 => 'Atdzesē';

  @override
  String get legacyUi54dd5046d0 =>
      'Atjaunināšana aizstās jūsu pašreizējos nesaglabātos paziņojumu rediģēšanas ar jaunākajiem servera iestatījumiem.';

  @override
  String get legacyUi199ed09ba9 => 'Piekļuves ziņojums';

  @override
  String get legacyUibd7b4f006d => 'Ziņot par jautājumu';

  @override
  String get legacyUi8115c55b47 => 'Atsauksmes ir ierobežotas demo režīmā';

  @override
  String get legacyUi6b5890ba0b =>
      'Pieprasīt un apstiprināt OTP lai pārbaudītu e-pasta adresi un WhatsApp numuru.';

  @override
  String get legacyUif7194e6a0d => 'pieprasījumi';

  @override
  String get legacyUif25bbab45d => 'Ieņēmumu prognoze';

  @override
  String get legacyUiec40affa3e => 'Ienākumu tendence';

  @override
  String get legacyUic53c3605a0 =>
      'Klientu atjaunošanas pieprasījumu pārbaude. Pārbaudiet tikai faktiski saņemtos maksājumus ārpus lietojumprogrammas.';

  @override
  String get legacyUiffbfe1e822 => 'Ceļš apstājas';

  @override
  String get legacyUi50eec1a359 => 'Run rezultāts';

  @override
  String get legacyUi339225895f =>
      'Darbojas tīrīšana dzēš datus pastāvīgi. Vienmēr vispirms skatīties.';

  @override
  String get legacyUifee1dff0c6 => 'Stopējies pret apstāšanos';

  @override
  String get legacyUi0fb59422f6 => 'paraugu';

  @override
  String get legacyUide6472b8d3 => 'Atlasīt Datumu diapazons';

  @override
  String get legacyUia35cfe395a => 'Izvēlēties grupu';

  @override
  String get legacyUi2564e1a2c5 => 'Izvēlies sensoru';

  @override
  String get legacyUifea7a520f3 => 'Izvēlieties transportlīdzekli';

  @override
  String get legacyUi70037936c0 => 'Izvēlies biļeti';

  @override
  String get legacyUieeaf903bb8 => 'Pirmkārt izvēlieties transportlīdzekli';

  @override
  String get legacyUiad7a8a1750 =>
      'Izvēlieties administratoru, aprakstiet problēmu un vajadzības gadījumā pievienojiet failus.';

  @override
  String get legacyUi9bb7b69035 => 'Izvēlieties vismaz vienu valsti';

  @override
  String get legacyUifcfe92e583 => 'Izvēlieties Dashboard';

  @override
  String get legacyUif9f50c1c30 =>
      'Izvēlieties transportlīdzekļus, datuma diapazonu un filtrus, pēc tam izveidojiet, lai apskatītu rezultātus.';

  @override
  String get legacyUi0e40d8b0bf => 'Izvēlētie transportlīdzekļi';

  @override
  String get legacyUi43e146fb62 => 'Serveru veselības uzraudzība';

  @override
  String get legacyUi644899c565 =>
      'Pakalpojuma izbeigšanās kontroles funkcija Live Tracking. Sazinieties ar savu administratoru, lai atjaunotu. Atjaunošanas pieprasījums nepārtrauc pakalpojumu, kamēr nav apstiprināts maksājums.';

  @override
  String get legacyUi5cbd584046 => 'Pakalpojumi';

  @override
  String get legacyUi758d7f7281 => 'Set Aktīvs';

  @override
  String get legacyUi7c9275ee4b => 'Set Neaktīvs';

  @override
  String get legacyUiddbe3ed1a3 => 'Izvēlies Expiry';

  @override
  String get legacyUi7b53693e94 => 'Kopīgojiet ceļu pa kreisi';

  @override
  String get legacyUidc1649a16c => 'Izrakstīties';

  @override
  String get legacyUi2f32be1dc7 => 'Paraksts';

  @override
  String get legacyUi51070e69d1 => 'WEB fotogrāfijas';

  @override
  String get legacyUi93773568cf => 'Ātruma ierobežojums';

  @override
  String get legacyUicb672694bb => 'Valsts filtri';

  @override
  String get legacyUi511404ce3b => 'Statuss sadalījums';

  @override
  String get legacyUie54e98e0cb => 'Stopē';

  @override
  String get legacyUie48d04b2b6 =>
      'Frontend / Backend / Listener apturēšana var bloķēt jūs no pieteikuma. Šajā lapā ir atļauts sākt un restartēt šos pakalpojumus, bet Stop ir atspējota.';

  @override
  String get legacyUi16b45ef102 => 'Veiksme, gaidīšana un neveiksmīga dalība';

  @override
  String get legacyUi12b71c3e0f => 'kopsavilkums';

  @override
  String get legacyUied9177cab1 => 'Sistēmas metroloģija';

  @override
  String get legacyUie20a879f45 => 'Noklikšķiniet uz Edit Geofence paziņojumus';

  @override
  String get legacyUiac8b906fca => 'Mērķa transportlīdzeklis';

  @override
  String get legacyUib644561145 => 'Telemērijas logs';

  @override
  String get legacyUi7840676a23 => 'Telemērijas logs';

  @override
  String get legacyUi4ee3736ca6 =>
      'Šo darbību nevar atcelt. Autovadītājs un ar to saistītie uzdevumi tiks noņemti.';

  @override
  String get legacyUi3575c0aec8 =>
      'Šī darbība pastāvīgi noņem apakšlietotāju un atceļ transportlīdzekļa piekļuvi. To nevar izslēgt.';

  @override
  String get legacyUi7f3d98b829 => 'Šo saiti nevar dzēst, jo tās ID trūkst.';

  @override
  String get legacyUi4e81e87c37 =>
      'Tas pastāvīgi dzēš datus, kas ir vecāki par saglabāšanas periodu. To nevar atcelt.';

  @override
  String get legacyUid8b029df5c =>
      'Šī publiskā izsekošanas saite nekavējoties pārtrauks darbu. Šo darbību nevar atcelt.';

  @override
  String get legacyUida735ce16c => 'Šis ziņojums nav pieejams jūsu kontam.';

  @override
  String get legacyUidf3e8a5fdd =>
      'Šī biļete ir slēgta vai atrisināta. Atbildes ir invalīdi.';

  @override
  String get legacyUif9c732c3c6 =>
      'Šī biļete ir slēgta. Atbildes var atvērt vai pārvietot to uz In Progress, pamatojoties uz aizmugures uzvedību.';

  @override
  String get legacyUif3a8370f38 => 'Kopējie ienākumi';

  @override
  String get legacyUie273941b29 => 'Kopējais vērtējums pēc valūtas';

  @override
  String get legacyUiaa7d3d7dd9 => 'Darījumu vēsture';

  @override
  String get legacyUib174443b0e => 'Darījumi un ieņēmumi';

  @override
  String get legacyUi9dda9aa776 => 'Trip';

  @override
  String get legacyUic948ed8076 => 'Triple pierādījumi';

  @override
  String get legacyUid67a44f68d =>
      'Mēģiniet pielāgot filtrus vai datuma diapazonu.';

  @override
  String get legacyUi078f02fe7b => 'nespēj ielādēt dokumentus';

  @override
  String get legacyUi3b37311cd6 => 'Nevar pārbaudīt vēsturi';

  @override
  String get legacyUicaa5bd27e5 => 'nespēj uzstādīt logus';

  @override
  String get legacyUi92078d350e => 'nespēj veikt maksājumus';

  @override
  String get legacyUi5db77ece1a => 'Nevar ielādēt profilu';

  @override
  String get legacyUi081863e321 => 'Nevarēs izlaist biļetes';

  @override
  String get legacyUi11f14b7638 =>
      'Uzņēmuma identitātes un sociālo saiti atjaunināšana.';

  @override
  String get legacyUieb58c61a89 =>
      'Atjaunināt personīgo un adreses informāciju. Izmaiņas tiek saglabātas tikai tad, kad jūs apstiprināt.';

  @override
  String get legacyUid19cf73ae1 => 'atjaunināts ';

  @override
  String get legacyUi9db8e8ec0b =>
      'Izmantojiet automobiļu sarakstu, pēc tam izvēlieties apstāšanās slieksni un datuma laika diapazonu.';

  @override
  String get legacyUid337d1a0d6 => 'Variācijas Preview';

  @override
  String get legacyUi63dfad55e0 => 'Transportlīdzekļu informācija';

  @override
  String get legacyUi7f4567c8c2 => 'Transportlīdzekļa dzīvais statuss';

  @override
  String get legacyUiceedc505bd => 'Transportlīdzeklis Statuss';

  @override
  String get legacyUi1f41948d84 => 'Transportlīdzekļu notikumi';

  @override
  String get legacyUid3aee04e65 => 'Automašīnas ģeofenču matrica';

  @override
  String get legacyUiefd8355920 => 'Skatīt Visi';

  @override
  String get legacyUi50ad3280e1 => 'Skatīt transportlīdzekli';

  @override
  String get legacyUi2c3c7c93f8 =>
      'Skatīt maksājumus, kredītus, debitus un rēķinu ierakstus.';

  @override
  String get legacyUi7d9ff4f0de => 'redzamība';

  @override
  String get legacyUi79c6a6033a => 'Skatīt: admin';

  @override
  String get legacyUied0069155f => 'redzams lietotājam';

  @override
  String get legacyUia56d85fb20 =>
      'Tīmekļa pārlūkprogrammas pieprasa, lai serveris ļautu šķērsvirziena pieprasījumus (CORS). Ja pieslēgšanās neizdodas ar savienojuma kļūdu, aktivizējiet CORS savā serverī.';

  @override
  String get legacyUi4dd079044f => 'Visa ceļojuma';

  @override
  String get legacyUi4515b6c7b7 => 'Jūsu diena';

  @override
  String get legacyUi50f19ac0b4 =>
      'Jūsu dokumentus un dokumentus kopīgoja jūsu flotes vadītājs.';

  @override
  String get legacyUi4e697d55ce => 'Jūsu darījumi ar programmatūras īpašnieku.';

  @override
  String get legacyUi678830983a => '— payload truncated displeja dēļ —';

  @override
  String legacyUi1e22f79cd9(Object value1) {
    return 'Lādēšana $value1';
  }

  @override
  String legacyUi57fdb35e30(Object value1) {
    return '$value1 Bezmaksas';
  }

  @override
  String legacyUi1fd3e5084a(Object value1) {
    return '$value1 atrasts';
  }

  @override
  String get legacyUie16f97dcfd => 'Skaidra vēsture';

  @override
  String legacyUiabd4cd39b9(Object value1) {
    return '$value1 punkti';
  }

  @override
  String legacyUi90eaac7e8b(Object value1) {
    return '$value1 apstāšanās';
  }

  @override
  String legacyUi865d65baea(Object value1) {
    return '$value1 pārslodze';
  }

  @override
  String legacyUi7326be7e87(Object value1, Object value2) {
    return '$value1 $value2 Max';
  }

  @override
  String legacyUi5fd7f54937(Object value1, Object value2) {
    return '$value1 $value2 Ls';
  }

  @override
  String legacyUi5f2ee53a4c(Object value1) {
    return '$value1 braucieni';
  }

  @override
  String legacyUi5c24a04874(Object value1) {
    return '$value1 izslēgšana';
  }

  @override
  String legacyUi2b4b82c8bb(Object value1) {
    return 'Ilgums: $value1';
  }

  @override
  String legacyUi27a82a7136(Object value1) {
    return '$value1 Automašīnas';
  }

  @override
  String legacyUi92edf7854b(Object value1) {
    return '${value1}Transportlīdzekļi';
  }

  @override
  String get legacyUi5d12bd5355 => 'Atskaņot';

  @override
  String get legacyUi4e39567064 => 'Atsauksmes (nepieciešama izvēle)';

  @override
  String get legacyUi932fc13e7f => 'Nosaukums (neatkarīgi no izvēles)';

  @override
  String legacyUi2c904359f5(Object value1) {
    return 'Fils pārsniedz $value1 MB ierobežojumu';
  }

  @override
  String legacyUi66db457b99(Object value1) {
    return 'Neatbalstīts formāts. Atļauts: $value1';
  }

  @override
  String get legacyUia7cf7b25a7 => 'aizstāt';

  @override
  String legacyUidf1d5f2730(Object value1) {
    return 'Nosūtīt e-pastu uz $value1';
  }

  @override
  String get legacyUi044b852f30 => 'Parādīt paroli';

  @override
  String get legacyUie40123b4e7 => 'Slēpt paroli';

  @override
  String get legacyUi82f47c3d4d => 'E-pasts ir pārbaudīts';

  @override
  String get legacyUib1a273086c => 'WhatsApp pārbaude';

  @override
  String legacyUi908e5c8ce5(Object value1) {
    return 'Izslēgts no $value1';
  }

  @override
  String get legacyUi33ce417454 => 'Notiek ielāde…';

  @override
  String get legacyUi71ae0ec96e => 'Neizdevās ielādēt - retry';

  @override
  String get legacyUi67c4d0506a => 'Nav piemērojams';

  @override
  String get legacyUia0b1fb2afb => 'Pārbaudiet apstiprināt paroli';

  @override
  String get legacyUie2196c3942 => 'Paslēpt apstiprinātu paroli';

  @override
  String get legacyUi7c073937c6 => 'OTP nosūtīts uz jūsu e-pastu';

  @override
  String get legacyUi8532209c49 => 'OTP nosūtīts ar WhatsApp';

  @override
  String get legacyUi0d455a4e26 => 'Pārbaudiet e-pastu';

  @override
  String get legacyUi9cb68a6dd3 => 'Pārbaudiet WhatsApp';

  @override
  String legacyUi8cf58d99c1(Object value1) {
    return 'no $value1';
  }

  @override
  String legacyUif41a1a65a6(Object value1) {
    return '$value1 no 12';
  }

  @override
  String legacyUia801634da8(Object value1) {
    return '$value1 dzēsts.';
  }

  @override
  String legacyUi73f15343e6(Object value1) {
    return 'Parakstīts kā $value1.';
  }

  @override
  String get legacyUi48138f08cd => 'Deaktivizēt administratoru';

  @override
  String get legacyUif9494a277e => 'Aktīvās administratora';

  @override
  String get legacyUi13a84a7390 => 'Administrators ir aktivizējis.';

  @override
  String get legacyUi8181bbb7c7 => 'Administrators ir deaktivizēts.';

  @override
  String get legacyUid65ded9428 => 'Deaktivizēt';

  @override
  String get legacyUi92ef08325a => 'Aktivizēt';

  @override
  String get legacyUiacfd05ab80 => 'Nepārbaudīts e-pasts';

  @override
  String get legacyUi23c9dd8809 => 'Nevar pārvadāt transportlīdzekļus. Atpakaļ';

  @override
  String legacyUib089c07088(Object value1) {
    return 'GMT $value1';
  }

  @override
  String legacyUi73585fdb6f(Object value1) {
    return 'Pievienot $value1';
  }

  @override
  String get legacyUi410bebb5ea => 'Nevar ielādēt dokumentus. Atpakaļ';

  @override
  String get legacyUi7f10270c45 =>
      'Nav iespējams ielādēt dokumentu veidus. Atpakaļ';

  @override
  String get legacyUid4c2792a72 => 'slēpjas';

  @override
  String get legacyUi1b7cd8a9bf => 'Dokuments atjaunināts.';

  @override
  String get legacyUi895a77b095 => 'Dokuments augšupielādēts.';

  @override
  String get legacyUief6604a13d => 'Rediģēt Dokuments';

  @override
  String get legacyUif6769b696e => 'Kredīti ir pievienoti.';

  @override
  String get legacyUib16dd3b790 => 'Kredīti tiek atskaitīti.';

  @override
  String get legacyUie890b12b34 => 'Neviens no jūsu filtriem neatbilst';

  @override
  String get legacyUib71113c83a =>
      'Nav atrasts neviens maksājums par šo admin. Mēģiniet tīrīt filtrus.';

  @override
  String get legacyUi472af48c6d => 'Ierakstīt manuālo maksājumu, lai sāktu.';

  @override
  String legacyUi46f7e02bd0(Object value1) {
    return '$value1 kopijas';
  }

  @override
  String legacyUi70d9eead51(Object value1) {
    return 'Tēma ir jābūt $value1 rakstzīmēm vai mazāk.';
  }

  @override
  String legacyUifee6584f1b(Object value1) {
    return 'Apraksts ir $value1 rakstzīmes vai mazāk.';
  }

  @override
  String legacyUi830e676993(Object value1) {
    return 'Varat augšupielādēt līdz pat $value1 failus.';
  }

  @override
  String legacyUi4e5f407ec5(Object value1) {
    return 'Blokēti faili noņemti: $value1';
  }

  @override
  String legacyUib5d0b873d0(Object value1) {
    return 'Neatbalstītie faili noņemti: $value1';
  }

  @override
  String legacyUid1740cec1d(Object value1) {
    return 'Fīlā lielāks par 5 MB: $value1';
  }

  @override
  String legacyUie33e0ec27a(Object value1) {
    return 'Atbildes jābūt $value1 rakstzīmēm vai mazāk.';
  }

  @override
  String legacyUid9e484645b(Object value1) {
    return 'Biļešu skaits jau ir $value1.';
  }

  @override
  String legacyUiebbf66ef0e(Object value1, Object value2) {
    return 'No: $value1$value2';
  }

  @override
  String legacyUi94cf932307(Object value1) {
    return 'Izveidota $value1';
  }

  @override
  String legacyUib5ae5701b9(Object value1) {
    return 'atjaunināts$value1';
  }

  @override
  String legacyUi1a150ff203(Object value1) {
    return 'Aizvērts $value1';
  }

  @override
  String get legacyUiec6952e09b => 'atjaunināšana';

  @override
  String legacyUi190040d9d3(Object value1) {
    return 'Daži faili ir vairāk nekā 5 MB un tika noņemti$value1.';
  }

  @override
  String legacyUi2a432bdd06(Object value1) {
    return 'Vietējais aģents: $value1';
  }

  @override
  String get legacyUi3adb8e50db => 'Izveidojiet komandas locekli, lai sāktu.';

  @override
  String legacyUiabad5c010f(Object value1) {
    return '$value1 Atļaujas';
  }

  @override
  String get legacyUifb91e24fa5 => 'Atjaunināt';

  @override
  String get legacyUia9d4f0d3b6 => 'Nevar atjaunināt atļaujas';

  @override
  String get legacyUi918bffea2f => 'Rādīt pašreizējo paroli';

  @override
  String get legacyUifa0245c379 => 'Slēpt pašreizējo paroli';

  @override
  String get legacyUi9a569782b5 => 'Parādīt jaunu paroli';

  @override
  String get legacyUiaa10918381 => 'Noslēpties jauno paroli';

  @override
  String get legacyUi39b0c83afa => 'Pārbaudiet jaunu paroli';

  @override
  String get legacyUiea6f8ea221 => 'Atklājiet jaunu paroli';

  @override
  String legacyUie30362677c(Object value1) {
    return '$value1 reģistrēti';
  }

  @override
  String legacyUi060250e9ba(Object value1) {
    return '$value1 izstādes';
  }

  @override
  String get legacyUi53e337d44c => 'Saglabājiet plānu';

  @override
  String get legacyUi4fc636d1bb => 'Plāns ir atjaunināts.';

  @override
  String get legacyUidc5a367e83 => 'Plāns ir izveidots.';

  @override
  String get legacyUi2325fc9152 => 'Nav pieejami transportlīdzekļu tipi';

  @override
  String get legacyUi4e4664e8e9 => 'Atlasīt Transportlīdzekļa tips';

  @override
  String get legacyUi37282b63dd => 'Notiek Users ielāde…';

  @override
  String get legacyUide2b4561e4 => 'Neveiksmīgi ielādē lietotājus';

  @override
  String get legacyUif1b918acaf =>
      'Izvēlieties vai izveidojiet primāro lietotāju';

  @override
  String get legacyUic96ec8c8a6 => 'Nav pieejamas ierīces';

  @override
  String get legacyUieeed87c94b => 'Izvēlieties GPS ierīces';

  @override
  String get legacyUie5a3dc6c41 => 'Nav pieejamu plānu';

  @override
  String get legacyUi509d83b55f => 'Izvēlieties cenu plānu';

  @override
  String legacyUi91c69c8c0d(Object value1) {
    return 'Automašīna “$value1” ir izveidota.';
  }

  @override
  String get legacyUi048e2d12ad => 'Transportlīdzeklis ir deaktivizēts.';

  @override
  String get legacyUib042915cc0 => 'Transportlīdzeklis ir aktivizēts.';

  @override
  String get legacyUi3741f56c60 => 'Izveidojiet sensoru';

  @override
  String get legacyUi996e719712 => 'Iegādājieties sensoru';

  @override
  String get legacyUiaa9bf6a127 => 'Pakalpojumu nevar atjaunināt';

  @override
  String legacyUif17fe09e18(Object value1) {
    return '$value1 gada pārskats par atjaunoto';
  }

  @override
  String get legacyUid55d13471f => 'Gada atjaunošana neizdevās';

  @override
  String get legacyUi2caa5892b7 => 'Vēlēšanu statuss…';

  @override
  String get legacyUid56ae084ba => 'Rediģēt Dokuments';

  @override
  String get legacyUi47396c4fcf => 'Izveidojiet vadītāja, lai sāktu.';

  @override
  String get legacyUie4c5584c2a => 'Autovadītājs ir aktivizēts.';

  @override
  String get legacyUi255f9b5d50 => 'Autovadītājs ir deaktivizēts.';

  @override
  String legacyUi2c5ad08780(Object value1) {
    return 'Eksperts: $value1';
  }

  @override
  String get legacyUifc3606d535 => 'Deaktivizēt autovadītāju';

  @override
  String get legacyUic82a768102 => 'Aktīvās vadītāja';

  @override
  String legacyUi3c2dd46009(Object value1) {
    return '$value1 (pašreizējais)';
  }

  @override
  String get legacyUi9e9d25ea74 => 'Pirmkārt izvēlieties valsti';

  @override
  String get legacyUi789073b300 => 'Pirmkārt izvēlieties valsti';

  @override
  String get legacyUie0c7a349f8 => 'Atbrīvoties no visas filtrētas';

  @override
  String get legacyUi30a4c62f4d => 'Izvēlies visu filtrēto';

  @override
  String get legacyUi303e32bfd9 =>
      'Maksājums apstiprināts un pakalpojums atjaunots';

  @override
  String get legacyUiad3c7489f5 => 'Atjaunināšanas pieteikums atcelts';

  @override
  String get legacyUi91027c0a9a => 'Pieteikumu nevar atjaunināt';

  @override
  String get legacyUi3fb82cbe4b => 'Lietotāju biļetes meklēšana';

  @override
  String get legacyUi3263ab8929 => 'Meklējiet mūsu biļetes';

  @override
  String get legacyUi24cae41f13 => 'Lietotājs ir aktivizējis.';

  @override
  String get legacyUi48d348ab09 => 'Lietotājs ir deaktivizēts.';

  @override
  String legacyUi515200de54(Object value1) {
    return 'Minimālais skaits $value1 simboli';
  }

  @override
  String get legacyUiea03fca475 => 'Pirmkārt izvēlieties valsti';

  @override
  String get legacyUi01d9797a19 => 'Nav pieejamas valstis';

  @override
  String get legacyUic234150a07 => 'Izvēlieties valsti';

  @override
  String get legacyUida9ca145a1 => 'Pirmkārt izvēlieties valsti';

  @override
  String get legacyUi12fb8b7d21 => 'Nav pieejamas pilsētas';

  @override
  String get legacyUia8ab373cf7 => 'Izvēlies pilsētu';

  @override
  String legacyUi99c1db6636(Object value1) {
    return 'Lietotājs \"$value1\" ir izveidojis';
  }

  @override
  String get legacyUi6ea66e7cf8 => 'Nav piešķirta autovadītāja';

  @override
  String get legacyUi6b4d2e8347 =>
      'Neviens autovadītājs neatbilst jūsu meklējumiem';

  @override
  String legacyUic7a9755928(Object value1) {
    return 'Licences $value1';
  }

  @override
  String get legacyUi530530a405 => 'Nav pieejamu autovadītāju';

  @override
  String legacyUied9f265a0a(Object value1) {
    return 'Meklēt $value1…';
  }

  @override
  String get legacyUia269afc99c => 'Biļetes nav atrastas';

  @override
  String get legacyUifd0ab9a284 => 'Nav biļešu, kas atbilstu jūsu meklējumiem';

  @override
  String legacyUic93cd16b9b(Object value1) {
    return 'Pēdējā $value1';
  }

  @override
  String legacyUib68af38cf0(Object value1) {
    return 'Biļetes jau ir $value1.';
  }

  @override
  String get legacyUi9ddc709693 => 'Deaktivizēt lietotāju';

  @override
  String get legacyUiaebaaf50f8 => 'Aktīvās lietotnes';

  @override
  String get legacyUi8ed321fdf0 => 'nespēj saglabāt atļaujas';

  @override
  String get legacyUi51c4b07667 =>
      'Nav automašīnu, kas atbilstu jūsu meklējumam';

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
    return 'Izstāde $value1';
  }

  @override
  String get legacyUif0dc6b09f8 => 'Nav pieejamu transportlīdzekļu';

  @override
  String get legacyUi39d436aaba => 'Nav izbeigšanās';

  @override
  String get legacyUic15c47e4c9 => 'Meklēt IMEI, ierīces tips, SIM numurs…';

  @override
  String get legacyUibc139b1c14 => 'Meklēt SIM, IMSI, ICCID, piegādātājs…';

  @override
  String get legacyUiaa729739dd => 'Nav atrastas ierīces';

  @override
  String get legacyUi679d782d32 => 'SIM kartes, kas atrastas';

  @override
  String get legacyUi613b9215a5 => 'Pievienojiet inventāru, lai sāktu.';

  @override
  String get legacyUi9f91b0dc33 => 'Notiek Ierīce types ielāde…';

  @override
  String legacyUi9ba6bfee17(Object value1) {
    return 'Drošības vārdi, kas tiek izmantoti. $value1';
  }

  @override
  String get legacyUi2919b3cdf5 => 'E-pasts tiek gaidīts';

  @override
  String get legacyUidfd4099c87 => 'WhatsApp atvēršana';

  @override
  String legacyUif0dd87cef8(Object value1) {
    return 'Pārslēgšanās uz $value1 tab';
  }

  @override
  String legacyUi364cdce6f9(Object value1) {
    return '$value1 kredīti';
  }

  @override
  String get legacyUi070e328ec8 => 'Augšupielādēt…';

  @override
  String get legacyUie8d33553f6 => 'Izmaiņas avatārā';

  @override
  String legacyUi56b3825e50(Object value1) {
    return 'Izvēlies $value1';
  }

  @override
  String get legacyUi28e40daab7 => 'Atgriežoties…';

  @override
  String get legacyUib707b694b2 => 'Atgriešanās OTP';

  @override
  String legacyUia648c7bbe2(Object value1) {
    return '$value1 Pīlādži';
  }

  @override
  String get legacyUidd1242a8fc => 'Parakstīts';

  @override
  String get legacyUibbf5d78203 => 'Nav parakstīts';

  @override
  String get legacyUi0e42454279 => 'Visi Transportlīdzekļi';

  @override
  String get legacyUi12e7d6beac => 'Nezināms avots';

  @override
  String get legacyUifb2269d326 => 'Nav pieejami operatīvi transportlīdzekļi.';

  @override
  String get legacyUi9dd705b078 => 'Nav Transportlīdzekļi available';

  @override
  String legacyUi8879fce2e7(Object value1, Object value2) {
    return '$value1 bloķēta transportlīdzekļa$value2 izslēgts.';
  }

  @override
  String legacyUif039d146e6(Object value1) {
    return '$value1 transportlīdzekļi';
  }

  @override
  String get legacyUi02b460b2cf => 'Nav saderīgas automašīnas';

  @override
  String get legacyUi537da7f70e =>
      'Visi transportlīdzekļi jau ir piešķirti šim apakšlietotājam.';

  @override
  String get legacyUif614a2e6b5 => 'Izmēģiniet citu meklēšanas vaicājumu.';

  @override
  String get legacyUi28516f977e => 'Lietotājs ir deaktivizēts.';

  @override
  String get legacyUi7841e93192 => 'Lietotājs ir aktivizēts.';

  @override
  String get legacyUi87e328dc94 => 'Notīrīt Meklēt';

  @override
  String get legacyUi72556ffa55 => 'redzams autovadītājs';

  @override
  String get legacyUi355f129929 => 'Aizslēdzas no vadītāja';

  @override
  String get legacyUib68e795ff9 => 'Maina transportlīdzekli';

  @override
  String get legacyUi0cb329674a => 'redzams lietotāja dokumentos';

  @override
  String get legacyUi7ab98ca9b9 => 'Slēpt no lietotāja dokumentiem';

  @override
  String get legacyUi5f22178640 => 'Autovadītājs var redzēt šo dokumentu';

  @override
  String get legacyUiaf7ad5ad5c => 'Autovadītājs nevar redzēt šo dokumentu';

  @override
  String get legacyUib544cc3e95 => 'Bez neuzticamiem transportlīdzekļiem';

  @override
  String get legacyUidf10a27148 => 'Visi transportlīdzekļi jau ir piešķirti.';

  @override
  String get legacyUic3763af773 => 'Nav atjaunināts';

  @override
  String get legacyUia1f5a8dbd3 => 'Sensors nav atrasts';

  @override
  String get legacyUi6a3625800c =>
      'Šim transportlīdzeklim nav konfigurēti sensori.';

  @override
  String get legacyUi5fdd1b0855 => 'Sensoru iestatījumi';

  @override
  String get legacyUi2524c34a0d => 'Jauns sensors';

  @override
  String get legacyUiae7e887517 => 'Saglabā…';

  @override
  String get legacyUi126eda8b21 => 'Darbojas…';

  @override
  String get legacyUi7745774c38 => 'Sensors ir izveidots.';

  @override
  String get legacyUi2a367dafb5 => 'Sensors ir atjaunināts.';

  @override
  String get legacyUi4abc320492 => 'Konfigurācijas uzlāde';

  @override
  String get legacyUic0ae8f6ea8 => 'Glābēji';

  @override
  String get legacyUif352418f58 => 'Notiek types ielāde…';

  @override
  String get legacyUi82385d8917 => 'Ielādē laika joslas…';

  @override
  String get legacyUi22e6340f2c => 'Atlasiet laika joslu';

  @override
  String get legacyUicc4889261c => 'Atdzesēt vēsturi';

  @override
  String get legacyUi9e8a1c5b7b => 'Notiek Sensori ielāde…';

  @override
  String legacyUic0a743750e(Object value1) {
    return '$value1 Atsauksmes par ziņojumu';
  }

  @override
  String legacyUi26362a69a0(Object value1) {
    return 'Izbraukšana: $value1';
  }

  @override
  String legacyUicbbef93382(Object value1) {
    return 'Iesniegums: $value1';
  }

  @override
  String legacyUic1d252d58b(Object value1) {
    return '$value1 - pārspīlēts';
  }

  @override
  String legacyUidf3ab0c2d9(Object value1) {
    return 'Dienas: $value1';
  }

  @override
  String legacyUi20076143b6(Object value1) {
    return 'Nakts: $value1';
  }

  @override
  String legacyUie296339b1e(Object value1, Object value2) {
    return '$value1 ceļojums$value2';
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
    return 'Attālums pa transportlīdzekli (top $value1)';
  }

  @override
  String legacyUi6eca89289b(Object value1) {
    return '$value1 km/h';
  }

  @override
  String legacyUib9a5d6824c(Object value1, Object value2) {
    return 'Geofence $value1 par $value2';
  }

  @override
  String legacyUi4d24bcb058(Object value1, Object value2) {
    return 'Ātruma ierobežojums ($value1) par $value2';
  }

  @override
  String get legacyUi56a2285c5b => 'Saglabā…';

  @override
  String legacyUia1f38b12bb(Object value1) {
    return '$value1 Tālrunis';
  }

  @override
  String legacyUic3b516d33c(Object value1) {
    return '$value1 ģeogrāfiskās izcelsmes';
  }

  @override
  String get legacyUi010f99630a => 'Edit Track saite';

  @override
  String get legacyUibb53b1c483 => 'Jaunā līnija Link';

  @override
  String legacyUi9287b718c6(Object value1) {
    return '$value1 izvēlētās';
  }

  @override
  String get legacyUib948ff19e4 => 'Atbloķēt laukumu';

  @override
  String get legacyUi85a3ef0c3f => 'Slēgtā laukuma';

  @override
  String get legacyUi9dd7a6b201 => 'Izveidojiet ģeofēniju';

  @override
  String get legacyUidccb573a71 => 'Izveidojiet maršrutu';

  @override
  String legacyUi4c91961249(Object value1) {
    return 'Augšupielādēt $value1 rindas';
  }

  @override
  String legacyUi0ff9c73519(Object value1) {
    return '$value1 vērtība';
  }

  @override
  String legacyUifa7ec0ed62(Object value1) {
    return '$value1 invalīdi';
  }

  @override
  String legacyUi1483db1240(Object value1) {
    return '$value1 OK';
  }

  @override
  String legacyUi2c661fac7f(Object value1) {
    return '${value1}Neizdevās';
  }

  @override
  String get legacyUi7e613c0b85 => 'Vieta POI';

  @override
  String get legacyUi4405592a72 => 'Pārvietošanās POI';

  @override
  String get legacyUi91fbb41bfb => 'Izmantojiet šo atrašanās vietu';

  @override
  String get legacyUif05f282071 => 'Kartes izvēle uz vietas POI';

  @override
  String get legacyUie8f485c68a =>
      'Mēģiniet pielāgot filtru vai datuma diapazonu.';

  @override
  String get legacyUia0c0bb9e85 => 'Šajā periodā nav pieejami darījumi.';

  @override
  String legacyUid7d6dade2a(Object value1) {
    return 'Veiksme: $value1';
  }

  @override
  String legacyUi3a0d457cee(Object value1) {
    return 'Gaida: $value1';
  }

  @override
  String legacyUi07d104432b(Object value1) {
    return 'Neizdevās: $value1';
  }

  @override
  String get legacyUi3fb75e3bfe => 'Atiestatīt paroli';

  @override
  String get legacyUif99d98e85f => 'Aizmirsāt paroli';

  @override
  String get legacyUi0d2afda86b => 'Demo darba vieta atvērta';

  @override
  String get legacyUif06ccf010d => 'Login veiksmīgs';

  @override
  String get legacyUifc45091249 => 'Pārslēdziet uz Light Mode';

  @override
  String get legacyUic29220f958 => 'Pārslēdzieties uz tumšo režīmu';

  @override
  String get legacyUi257616b8e4 => 'Nav neparedzētu paziņojumu';

  @override
  String get legacyUid2609b6af1 => 'Vēl nav Paziņojumi.';

  @override
  String get legacyUi04d956a670 =>
      'Viss ir marķēts kā lasīts. Jauni brīdinājumi parādīsies šeit, kad viņi ieradīsies.';

  @override
  String get legacyUi7fe220bd95 =>
      'Transportlīdzekļu brīdinājumi, sistēmas notikumi un darbības atjauninājumi parādīsies šeit.';

  @override
  String get legacyUib2f3a86e84 => 'Visi lasījumi';

  @override
  String get legacyUicbf6939e9e => 'Marķējums…';

  @override
  String get legacyUi8958e22c23 => 'Marks Lasīt visu';

  @override
  String legacyUicb9ae54e8a(Object value1, Object value2) {
    return 'Rādīt $value1 no $value2';
  }

  @override
  String legacyUie5b28b8ae4(Object value1, Object value2) {
    return '$value1. lapa no $value2';
  }

  @override
  String get legacyUic1d317a815 => 'Nav atbilstības biļetēm';

  @override
  String get legacyUiae9e814889 => 'Biļetes nav';

  @override
  String get legacyUicc80739f43 =>
      'Mēģiniet citu meklēšanas vai statusa filtru.';

  @override
  String get legacyUib1ac2d29f2 => 'Izveidojiet biļeti, un komanda sekos šeit.';

  @override
  String legacyUia6864fdac8(Object value1) {
    return '$value1 rindas';
  }

  @override
  String get legacyUi8f26c6520d => 'Ielādē';

  @override
  String legacyUie7a93c340a(Object value1) {
    return '$value1 notikumi';
  }

  @override
  String get legacyUia4ab77ad86 => 'OpenVTS notikumi';

  @override
  String get legacyUif55aae5a86 => 'IMEI Bezmaksas';

  @override
  String get legacyUib8eb4a7ee3 => 'Loading komandas…';

  @override
  String get legacyUif7933da683 => 'Nav saderīgu komandu';

  @override
  String get legacyUi4be4430e57 => 'Izvēlies komandas';

  @override
  String legacyUi70ac5dd63e(Object value1) {
    return 'Laika apstākļi ($value1)';
  }

  @override
  String legacyUi24d8fbef9d(Object value1, Object value2) {
    return '$value1 ${value2}x';
  }

  @override
  String legacyUibde2a7e880(Object value1, Object value2, Object value3) {
    return 'Page $value1 of $value2 · $value3 ceļojumi';
  }

  @override
  String legacyUi08343b3fe7(Object value1) {
    return '$value1 Atlikušie';
  }

  @override
  String legacyUi843b148bbc(Object value1) {
    return 'EVA $value1';
  }

  @override
  String legacyUi46d11990c5(Object value1) {
    return 'Atjaunota informācija $value1';
  }

  @override
  String legacyUiecd87f34a4(Object value1) {
    return 'Vai $value1?';
  }

  @override
  String legacyUi666b616488(Object value1) {
    return 'Izbeigšanās $value1';
  }

  @override
  String get legacyUic7ac551ef0 => 'Dzēš…';

  @override
  String legacyUi27015ac78b(Object value1, Object value2) {
    return '$value1 neizlasīti · Pēdējie $value2 paziņojumi';
  }

  @override
  String legacyUi46b0a7d4ca(Object value1, Object value2) {
    return '$value1 / $value2 apstāšanās pabeigtas';
  }

  @override
  String get legacyUidc7f2c3785 => 'Datums nav pieejams';

  @override
  String get legacyUib11b062b52 => 'Upload trip pierādījums';

  @override
  String get legacyUi8f1a9ca44a => 'PDF, JPG, PNG vai WebP · Līdz 5 MB';

  @override
  String get legacyUi91df716a6b =>
      'PDF, JPG, PNG, WebP, DOC vai DOCX · Līdz 5 MB';

  @override
  String get legacyUid921a79afa => 'Augšupielādēt…';

  @override
  String legacyUiba9b85b92a(Object value1) {
    return 'Pēdējā atjaunināšana $value1';
  }

  @override
  String legacyUib9f8dfe265(Object value1) {
    return 'Šodienas attālums: $value1';
  }

  @override
  String legacyUif0ea529a1a(Object value1) {
    return '$value1 dienas';
  }

  @override
  String legacyUi387c4ee271(Object value1, Object value2) {
    return '$value1 · $value2 dienas';
  }

  @override
  String get legacyUideba3e1d0f => 'Dry-run kopsavilkums';

  @override
  String get legacyUia7d0c36803 => 'Pēdējais tīrīšanas';

  @override
  String legacyUia24243eb0c(Object value1) {
    return 'Mājas lapas ($value1)';
  }

  @override
  String get legacyUic74a3012a0 => 'Pārbaudiet statusu…';

  @override
  String get legacyUie991a76914 => 'Statuss nezināms';

  @override
  String get legacyUia722bd6476 =>
      'Platformas izaugsme starp lietotājiem, transportlīdzekļiem un licencēm.';

  @override
  String legacyUi852c487a99(Object value1) {
    return 'Licences peak $value1';
  }

  @override
  String legacyUic44efcae53(Object value1) {
    return '$value1 no platformas izņemšana? Šo darbību nevar atcelt.';
  }

  @override
  String legacyUicac4f1ac56(Object value1) {
    return '$value1 admin';
  }

  @override
  String legacyUi68401f3c9e(Object value1, Object value2) {
    return 'Avg $value1 $value2 par darījumu';
  }

  @override
  String get legacyUi526698fef7 => 'Nav iespējams atjaunot transportlīdzekļus.';

  @override
  String legacyUie9b7179dd3(Object value1) {
    return 'Informācija par dokumentiem ($value1)';
  }

  @override
  String get legacyUiefd8314874 => 'Nav iespējams atjaunot dokumentus.';

  @override
  String get legacyUie214b8a299 => 'Dokuments';

  @override
  String legacyUidb4675bc22(Object value1) {
    return 'Balansēts $value1';
  }

  @override
  String legacyUi16be827cb6(Object value1) {
    return 'Transportlīdzeklis$value1';
  }

  @override
  String get legacyUibd5caf1601 =>
      'Sekošana ir bloķēta ar programmatūras licences ierobežojumu.';

  @override
  String get legacyUid8663517be => 'Pēdējā pārbaude: -';

  @override
  String get legacyUi1be0035c25 => 'Pašvaldība';

  @override
  String get legacyUi5f1184f7df => 'Globālā';

  @override
  String get legacyUif5f940cfe2 => 'Saglabāt atļaujas';

  @override
  String legacyUi8a9135d5ad(Object value1) {
    return '$value1% no kopējā';
  }

  @override
  String legacyUi3b0c54fa00(Object value1) {
    return 'Projekta kopējais apjoms $value1';
  }

  @override
  String legacyUi16ff2e7fa9(Object value1) {
    return 'Delejas $value1';
  }

  @override
  String legacyUi4956298616(Object value1, Object value2) {
    return '$value1 automašīnas $value2';
  }

  @override
  String legacyUi120d777276(Object value1) {
    return 'Maksājums $value1';
  }

  @override
  String legacyUi617d0ebe3d(Object value1, Object value2) {
    return '$value1 no $value2 plāniem';
  }

  @override
  String get legacyUi25422daedb => 'Nelietojiet transportlīdzekli';

  @override
  String legacyUicbbe928bb9(Object value1) {
    return 'Ikgadējais apjoms: $value1';
  }

  @override
  String legacyUiec60ebb81f(Object value1) {
    return 'Klientu apkalpošanas centrs: $value1';
  }

  @override
  String legacyUiced28bc228(Object value1) {
    return 'Kredītu konta kredīti: $value1';
  }

  @override
  String get legacyUic1a90693df => 'Aktīvs Live Tracking';

  @override
  String legacyUi4bdc33e519(Object value1, Object value2) {
    return '$value1 · $value2 dienas';
  }

  @override
  String get legacyUi889f282a7d => 'Izvēlies datumu un laiku';

  @override
  String get legacyUi83cbbbc297 => 'Saglabāt izmaiņas pakalpojumā';

  @override
  String get legacyUi69feaaf8cd => 'Visi datumi';

  @override
  String get legacyUi0c6c4102d4 => 'Opcionālā';

  @override
  String legacyUic57882f9c9(Object value1) {
    return 'Statuss: $value1';
  }

  @override
  String legacyUiae3c1f8817(Object value1) {
    return 'Vai šo komandu nosūtīt uz $value1?';
  }

  @override
  String legacyUic51f739b4e(Object value1) {
    return 'Lietotāji, kas ir piešķirti ($value1)';
  }

  @override
  String get legacyUibc7819b34f => 'Nezināms';

  @override
  String legacyUi46aece3259(Object value1) {
    return 'Vai $value1 no šīs automašīnas?';
  }

  @override
  String legacyUi3d2bb84b75(Object value1, Object value2) {
    return 'Dzīvā vērtība: $value1 $value2';
  }

  @override
  String legacyUieb3a3daafa(Object value1) {
    return 'Koda numurs: $value1';
  }

  @override
  String legacyUi93aa5178d6(Object value1) {
    return 'Dokumenta veids: $value1';
  }

  @override
  String legacyUi0e12da1c5e(Object value1) {
    return 'Fīlā: $value1';
  }

  @override
  String legacyUi3ce1585208(Object value1) {
    return 'Izstāde: $value1';
  }

  @override
  String legacyUiaeafae8a12(Object value1) {
    return 'Skatīt: $value1';
  }

  @override
  String legacyUi39d7217391(Object value1) {
    return 'Tagi: $value1';
  }

  @override
  String legacyUi4439ddf5a2(Object value1) {
    return 'Izveidots: $value1';
  }

  @override
  String legacyUid5c6adaee3(Object value1) {
    return 'Vai $value1 no šī vadītāja?';
  }

  @override
  String get legacyUieb7eb7a819 => 'Izvēlēties Fails';

  @override
  String get legacyUi8f8dd8dbd3 => 'Slēptas no admin';

  @override
  String get legacyUi65d06317e9 => 'Admin lietotāji var apskatīt šo dokumentu';

  @override
  String get legacyUic0e9577a75 => 'Tikai īpašnieks var redzēt';

  @override
  String legacyUi864cf8bc08(Object value1) {
    return 'Atribūti: $value1';
  }

  @override
  String legacyUi90d40c4249(Object value1) {
    return 'Riekstiņi: $value1';
  }

  @override
  String get legacyUia4d06ed284 => 'Transportlīdzekļu notikumi';

  @override
  String legacyUifba61e1a50(Object value1, Object value2, Object value3,
      Object value4, Object value5, Object value6) {
    return '$value1 • $value2 • nosūtīts $value3 • piegādāts $value4 • atkārtoti $value5$value6';
  }

  @override
  String legacyUi9c07a085f8(Object value1, Object value2) {
    return '$value1 no $value2 darījumiem';
  }

  @override
  String legacyUi26b3b5dfb3(Object value1) {
    return '$value1 Atpakaļ';
  }

  @override
  String legacyUi05563fda41(Object value1, Object value2, Object value3) {
    return 'Plāns: $value1 • $value2 $value3';
  }

  @override
  String legacyUi26400a7353(Object value1, Object value2) {
    return '$value1 transportlīdzekļi$value2 izvēlēti';
  }

  @override
  String legacyUi8f4ab245d3(Object value1, Object value2) {
    return 'Automašīnas kopējais skaits: $value1 $value2';
  }

  @override
  String get legacyUi493de0b548 => 'Citāts izbeidzas';

  @override
  String legacyUi78218dbd5f(Object value1, Object value2, Object value3) {
    return '$value1 · $value2 · $value3 dienas';
  }

  @override
  String legacyUi13e7357d18(Object value1) {
    return 'Iegūtās $value1';
  }

  @override
  String get legacyUi7e72a446c4 => 'Slēpt maksājumu filtru';

  @override
  String get legacyUi8f642c1d28 => 'Parādīt maksājumu filtru';

  @override
  String legacyUi184c3f0cbb(Object value1) {
    return 'Darījuma ID: $value1';
  }

  @override
  String legacyUi281961b9ee(Object value1) {
    return 'Skaitlis: $value1';
  }

  @override
  String legacyUib40416c0af(Object value1) {
    return 'Maksājuma veids: $value1';
  }

  @override
  String legacyUia0d65517a6(Object value1) {
    return 'Maksājuma veids: $value1';
  }

  @override
  String legacyUic2d62e9f71(Object value1) {
    return 'Atsauces: $value1';
  }

  @override
  String legacyUib0f627962a(Object value1) {
    return 'Piegādātājs: $value1';
  }

  @override
  String legacyUie802a1b0a0(Object value1) {
    return 'Pārdevējs Ref: $value1';
  }

  @override
  String legacyUi2751887374(Object value1) {
    return 'No : $value1';
  }

  @override
  String legacyUi250106ee83(Object value1) {
    return 'Līdz: $value1';
  }

  @override
  String legacyUi5ff8e9357b(Object value1) {
    return 'Ierakstīts: $value1';
  }

  @override
  String legacyUi7565bbdff9(Object value1) {
    return 'Transportlīdzeklis$value1';
  }

  @override
  String legacyUi2b542f8050(Object value1) {
    return 'IMEI: $value1';
  }

  @override
  String legacyUi76e24a00cf(Object value1) {
    return 'Plāns: $value1';
  }

  @override
  String legacyUi972db7d65e(Object value1) {
    return 'Koda kļūda: $value1';
  }

  @override
  String legacyUif147c11396(Object value1) {
    return 'Nepareiza ziņojuma skaits: $value1';
  }

  @override
  String get legacyUic3146cdbec =>
      'Izveidojiet biļeti, lai sāktu atbalsta sarunu.';

  @override
  String legacyUi2cbdc50885(Object value1) {
    return 'Noņemt $value1 no šī administratora konta?';
  }

  @override
  String legacyUi073ab8a05c(Object value1, Object value2) {
    return '$value1 piešķirta - $value2 pieejama';
  }

  @override
  String legacyUidcc59f9fcf(Object value1) {
    return 'Izvēle $value1';
  }

  @override
  String get legacyUi7a19b6deae => 'Nav pieejamu iespēju';

  @override
  String get legacyUif28cfb8eb0 => '1 biļete';

  @override
  String legacyUidf08f563b7(Object value1) {
    return 'Izvēles faili, līdz pat $value1.';
  }

  @override
  String get legacyUi5f2b4010d1 => '1 Maksājums';

  @override
  String get legacyUi876081608a => 'Atjaunota - 1 automašīna';

  @override
  String legacyUia034f3f5e5(Object value1) {
    return 'Kopējais vērtējums $value1';
  }

  @override
  String legacyUic07d143675(Object value1) {
    return 'Automašīnu remonts ($value1)';
  }

  @override
  String legacyUiff384c8aa4(Object value1) {
    return 'Noņemt $value1 no šī lietotāja?';
  }

  @override
  String legacyUicb6d241451(Object value1, Object value2) {
    return '$value1 faili - $value2 lietotāja tipi';
  }

  @override
  String get legacyUif63f04564a => 'Lietotāju veidi Loading';

  @override
  String get legacyUi74b1d89d85 => 'Izvēlies failu';

  @override
  String get legacyUi62783d600b => 'Rādīts lietotāja dokumentos';

  @override
  String get legacyUi38fc177e28 => 'Slēpt no lietotāja';

  @override
  String legacyUibce346e856(Object value1, Object value2) {
    return '$value1 lietotāji$value2';
  }

  @override
  String get legacyUi674b652fca => 'Datumu maiņa';

  @override
  String get legacyUi08d0e4f72a => 'Notiek transactions ielāde…';

  @override
  String get legacyUib3a56d64d2 =>
      'Neviens no šiem filtriem neatbilst šīm darījumiem.';

  @override
  String get legacyUi049ac820da => 'Darbs…';

  @override
  String legacyUie783127bc1(Object value1) {
    return 'Pievienošanās $value1';
  }

  @override
  String legacyUieb587f7802(Object value1) {
    return 'Profilā atjaunināts $value1';
  }

  @override
  String get legacyUi1dfc507715 =>
      'Valsts un mobilo prefiksu atsauces nav pieejamas. Varat arī manuāli rediģēt.';

  @override
  String get legacyUia7c1498ab2 =>
      'Jūs esat abonējis profilus e-pasta paziņojumos.';

  @override
  String get legacyUi77653a7db4 =>
      'Abonējiet, lai saņemtu profila un konta e-pasta atjauninājumus.';

  @override
  String get legacyUid3b8add13e => 'Izvēles iespējas nav pieejamas.';

  @override
  String legacyUi08b544b680(Object value1) {
    return 'Braukšana $value1';
  }

  @override
  String legacyUi6c783ae69f(Object value1) {
    return 'Rādot 10 no $value1 jaunākajiem brīdinājumiem';
  }

  @override
  String get legacyUi45ef37a941 => 'Nav sniegtas ziņas.';

  @override
  String get legacyUia2ae39a298 => 'Nezināms kanāls';

  @override
  String get legacyUiceafde86d6 => 'nosūtīt';

  @override
  String get legacyUi46cefb25e2 => 'Sūtīt komandas';

  @override
  String legacyUib3d1704245(Object value1) {
    return 'Dienas logs: $value1';
  }

  @override
  String legacyUi735f148a9a(Object value1) {
    return 'Veids: $value1';
  }

  @override
  String legacyUi828a91effc(Object value1, Object value2, Object value3) {
    return '$value1 no $value2 transportlīdzekļiem • $value3 izvēlēti';
  }

  @override
  String legacyUia0ebdc2307(Object value1, Object value2, Object value3) {
    return '$value1 redzams • $value2/$value3 ielādēts';
  }

  @override
  String legacyUi1d483a1343(Object value1) {
    return 'Noņemt $value1 no šī sub lietotāja?';
  }

  @override
  String legacyUi02b84d460d(Object value1) {
    return '$value1 pieejami, lai piešķirtu';
  }

  @override
  String get legacyUi65ad788d45 => 'Maksājums nav pieejams';

  @override
  String get legacyUi7bb4f2808b =>
      'Sub lietotājs var piekļūt piešķirtajām transportlīdzekļiem';

  @override
  String get legacyUi26b21a0d91 => 'Lietotājs ir invalīds';

  @override
  String legacyUibceb1630f0(Object value1, Object value2) {
    return '$value1 faili - $value2 dokumentu veidi';
  }

  @override
  String get legacyUi107b9056eb => 'Loading vadītāja veidi';

  @override
  String legacyUifd7e37cf51(Object value1, Object value2) {
    return '$value1 no $value2 autovadītājiem';
  }

  @override
  String legacyUi14b274c7ae(Object value1, Object value2) {
    return '$value1 no $value2 transportlīdzekļiem';
  }

  @override
  String legacyUi79a100acf7(Object value1) {
    return 'Vai $value1 ir izslēgts?';
  }

  @override
  String legacyUi26875fe2e3(Object value1, Object value2) {
    return '$value1 faili - $value2 transportlīdzekļu veidi';
  }

  @override
  String legacyUi7970bd3e0b(Object value1) {
    return '$value1 nevarēja iekļaut.';
  }

  @override
  String get legacyUi5eaf2646c3 => 'Transportlīdzekļu veidu uzlādes';

  @override
  String get legacyUi6ca60537ae => 'Parādīts transportlīdzekļa dokumentos';

  @override
  String get legacyUi4e3d045a97 => 'Slēpt no lietotājiem';

  @override
  String get legacyUid3ce77345e => 'Sensoru vēsture';

  @override
  String legacyUi5aba89cd2f(Object value1) {
    return '$value1 skaitļu punkti';
  }

  @override
  String get legacyUie86a33f16a => 'Visas ģeogrāfiskās';

  @override
  String legacyUi5321a316d0(Object value1) {
    return 'Avots: $value1';
  }

  @override
  String legacyUifabeb88d9c(Object value1) {
    return '$value1 Izvēlēties';
  }

  @override
  String legacyUi343ceded71(Object value1) {
    return 'Notikumi ar Geofence (top $value1)';
  }

  @override
  String legacyUide36170209(Object value1) {
    return 'Alerģiju veidi (top $value1)';
  }

  @override
  String legacyUi019e5212ef(Object value1, Object value2) {
    return '$value1 km/h (līme $value2)';
  }

  @override
  String legacyUicaae0add4a(Object value1, Object value2) {
    return '$value1 aktīva diena$value2';
  }

  @override
  String legacyUi7911e1ad0c(Object value1, Object value2) {
    return '$value1 rezultāti$value2';
  }

  @override
  String legacyUi15b175bbc9(Object value1) {
    return 'Izveidota $value1';
  }

  @override
  String legacyUi92a50db48d(Object value1) {
    return '$value1 Eksporta ziņojums';
  }

  @override
  String legacyUida6472ea1a(Object value1) {
    return 'Visi $value1 transportlīdzekļi tiks iekļauti';
  }

  @override
  String get legacyUib0c379b2f8 => 'Izvēlieties transportlīdzekļa grupu';

  @override
  String get legacyUi23d6943e8b => 'Izvēlieties transportlīdzekļus';

  @override
  String legacyUi47b7508acb(Object value1) {
    return 'Dzīve ($value1)';
  }

  @override
  String legacyUid495bed9d8(Object value1) {
    return 'Izvēlieties visu redzamo ($value1)';
  }

  @override
  String legacyUi096909f019(Object value1, Object value2) {
    return '$value1 transportlīdzeklis$value2';
  }

  @override
  String legacyUie003b8a491(Object value1) {
    return 'Maksimālais laiks $value1 dienas šim ziņojuma veidam';
  }

  @override
  String legacyUif386fe6e70(Object value1) {
    return 'Skaidrs ($value1)';
  }

  @override
  String get legacyUi706049c6a9 => 'Izvēlieties sensoru';

  @override
  String legacyUi2841c7f501(Object value1) {
    return 'Nav atrasts neviens ziņojums par \"$value1\"';
  }

  @override
  String legacyUi8002c1aa36(Object value1) {
    return 'Laika apstākļi $value1.';
  }

  @override
  String legacyUieaa190f343(Object value1) {
    return '$value1 Iespēja';
  }

  @override
  String legacyUidc179fe07f(Object value1) {
    return 'Ātruma ierobežojumam jābūt vismaz 1 $value1';
  }

  @override
  String legacyUi11003e8471(Object value1) {
    return '$value1 Dāvinājuma kanāli';
  }

  @override
  String legacyUidc7454d672(Object value1) {
    return 'Pēdējais glābējs $value1';
  }

  @override
  String get legacyUi7968beb979 => 'Kodu -';

  @override
  String legacyUi0528ad37c9(Object value1, Object value2) {
    return '$value1 no $value2 atslēgvārdiem';
  }

  @override
  String get legacyUiac2a036e38 => 'Nav aktivitātes vēl';

  @override
  String legacyUi3a4361ec75(Object value1) {
    return '“$value1” tiks izdzēsts pastāvīgi.';
  }

  @override
  String get legacyUi50a9e13fce => 'Neuzrakstīta ģeogrāfija';

  @override
  String legacyUi760cb5d683(Object value1, Object value2) {
    return '$value1 punkti$value2';
  }

  @override
  String legacyUifa6e784713(Object value1) {
    return 'Izslēgt #$value1';
  }

  @override
  String legacyUi27a25269f5(Object value1) {
    return 'Smalki pielāgots ($value1 m)';
  }

  @override
  String get legacyUi39706b5a17 => 'Ne jau ģeometrijas';

  @override
  String get legacyUi1bf6cb6c45 => 'Gēla gatavība';

  @override
  String get legacyUi5d437ca98b => 'Šie notikumi izraisīs šo ģeofēniju.';

  @override
  String get legacyUi6d8b4724c6 => 'Geofence ir pārtraukta.';

  @override
  String get legacyUi7e9f5c3026 => 'Uz kartes jāizvelk vismaz 2 punkti.';

  @override
  String get legacyUi28134edb87 => 'Edit uz kartes';

  @override
  String get legacyUi0f873fbc31 => 'Izveidojiet karti';

  @override
  String legacyUi48f6c8c8ac(Object value1) {
    return '${value1}m';
  }

  @override
  String legacyUicde59da67c(Object value1) {
    return '$value1 minūtes';
  }

  @override
  String get legacyUi4bd1e22ea7 => 'Neizsmalcināts maršruts';

  @override
  String legacyUi198f442dfb(Object value1) {
    return 'Vertex $value1 izstāde';
  }

  @override
  String legacyUibae08b3767(Object value1, Object value2) {
    return 'Rotaļlieta $value1: $value2';
  }

  @override
  String get legacyUi93039e609d => 'Nav noteikts';

  @override
  String get legacyUid33a96e366 => 'Pick uz kartes';

  @override
  String get legacyUiecd575d434 =>
      'Iespējams redzēt uz dzīvo karti un tuvuma brīdinājumus.';

  @override
  String get legacyUi92a172ce15 => 'Paslēpt no brīdinājumiem; paliek sarakstā.';

  @override
  String get legacyUi8019307fe5 => 'Bezmaksas POI';

  @override
  String get legacyUid14e0c02a9 => 'Dzīvais izsekojums pieejams';

  @override
  String legacyUic814ea2b6e(Object value1) {
    return 'Sākums > Darbības > $value1';
  }

  @override
  String legacyUic926abedfd(Object value1) {
    return 'Klientu apkalpošanas termiņš beidzas: $value1';
  }

  @override
  String legacyUiae0052da76(Object value1) {
    return 'Piegādātāja segums beidzas: $value1';
  }

  @override
  String legacyUi633ec01c21(Object value1, Object value2) {
    return '$value1 • $value2 dienas';
  }

  @override
  String get legacyUicf765512cc => 'Nosūtīt…';

  @override
  String get legacyUi50756f98a3 => 'Pieteikums atjaunošanai';

  @override
  String legacyUid52adacef9(Object value1) {
    return 'Pieprasījums #$value1';
  }

  @override
  String get legacyUicfeb791a76 => 'Izbeigta pieprasījuma';

  @override
  String legacyUif0d8958371(Object value1, Object value2, Object value3,
      Object value4, Object value5) {
    return '$value1\n$value2 • $value3 dienas\n$value4 $value5\n\nJūsu administratoram ir jāapstiprina maksājums pirms pakalpojuma pagarināšanas.';
  }

  @override
  String get legacyUifdb17036d5 => 'OpenVTS Lietotāji';

  @override
  String legacyUif7e83b3f19(Object value1) {
    return 'Atjaunināt uz noklusējuma ($value1)';
  }

  @override
  String legacyUi54e519da7f(Object value1) {
    return 'Kļūda: $value1';
  }

  @override
  String get legacyUi7eb29d3565 => 'Datums & Laiks';

  @override
  String get legacyUib1deb07e61 => 'Atvērta ģeofonika';

  @override
  String get legacyUi1dce4bf43b => 'Atvērts POI';

  @override
  String get legacyUi4a0d050737 => 'Atvērtais ceļš';

  @override
  String get legacyUib6bd42e4e7 => 'Procesā';

  @override
  String get legacyUi91edf8aff9 => 'Uz ceļojumu';

  @override
  String get legacyUi20c7c5522f => 'gatavs';

  @override
  String get legacyUi0a2b58e839 => 'Bez uzticēšanās';

  @override
  String get legacyUi6cf3d41f08 => 'Visi trips';

  @override
  String get legacyUif7a616a336 => 'Pieejamība bloķēta';

  @override
  String get legacyUiac7b5dd3a8 => 'Saņēmējs nav pieejams';

  @override
  String get legacyUi936d2e8552 => 'Transportlīdzekļu problēma';

  @override
  String get legacyUi51cea59031 => 'Ceļa jautājums';

  @override
  String get legacyUia972b55b1a => 'Aprakstiet jautājumu par dispečeru.';

  @override
  String get legacyUie0cdc02f99 => '12 stundu ilgums';

  @override
  String get legacyUif910251f7c => '24 stundu laiks';

  @override
  String get legacyUi34ce147724 => 'Atstāj uz labo pusi';

  @override
  String get legacyUida502a644e => 'Tiesības uz kreiso';

  @override
  String get legacyUiec45717e13 =>
      'Sazinieties ar dispečeru, lai iegūtu sīkākas ziņas.';

  @override
  String get legacyUi8a783eb3d6 => 'Atļauja ir atzīta.';

  @override
  String get legacyUi00e1e19595 => 'Sākums Trip';

  @override
  String get legacyUi0015b1903d =>
      'Ceļojumi parasti sākas ar transportlīdzekļu telemetriju. Izmantojiet šo manuālo triecienu tikai brauciena sākumā.';

  @override
  String get legacyUib20bd98ae2 => 'Pievienojiet komentāru';

  @override
  String get legacyUi42477e82cf => 'Nav iespējams atvērt navigāciju.';

  @override
  String get legacyUiea0bd6ff3d => 'Pilnīga apstāšanās';

  @override
  String get legacyUi3d93beaa39 => 'Izvēlieties ne-tukšu failu līdz 5 MB.';

  @override
  String get legacyUid2085cce0d => 'Izvēlieties failu, lai augšupielādētu.';

  @override
  String get legacyUid0193e6956 => 'Izvēlieties dokumentu tipu.';

  @override
  String get legacyUif378218081 => 'Ievadiet vismaz 2 rakstzīmes.';

  @override
  String get legacyUi63f72dce85 => 'Izvēlieties failu';

  @override
  String get legacyUi1255774559 => 'Šodienas uzdevumi';

  @override
  String get legacyUi3528465759 => 'Pabeigti trips';

  @override
  String get legacyUi28793a4155 => 'Pabeigta apstāšanās';

  @override
  String get legacyUi1683af6ce8 => 'Gaidīt apstāšanos';

  @override
  String mobilePluralTrips(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count braucieni',
      one: '$count brauciens',
      zero: '$count braucienu',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralBlockedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Izlaisti $count bloķēti transportlīdzekļi.',
      one: 'Izlaists $count bloķēts transportlīdzeklis.',
      zero: 'Izlaisto bloķēto transportlīdzekļu skaits: $count.',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralSelectedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Atlasīti $count transportlīdzekļi',
      one: 'Atlasīts $count transportlīdzeklis',
      zero: 'Atlasīto transportlīdzekļu skaits: $count',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralUsers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lietotāji',
      one: '$count lietotājs',
      zero: '$count lietotāju',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralActiveDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktīvas dienas',
      one: '$count aktīva diena',
      zero: '$count aktīvu dienu',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralResults(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rezultāti',
      one: '$count rezultāts',
      zero: '$count rezultātu',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transportlīdzekļi',
      one: '$count transportlīdzeklis',
      zero: '$count transportlīdzekļu',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punkti',
      one: '$count punkts',
      zero: '$count punktu',
    );
    return '$_temp0';
  }

  @override
  String get relativeJustNow => 'Tikai tagad';

  @override
  String relativeMinutesAgo(int count) {
    return 'pirms ${count}m';
  }

  @override
  String relativeHoursAgo(int count) {
    return 'pirms $count stundām';
  }

  @override
  String relativeDaysAgo(int count) {
    return '${count}d pirms';
  }

  @override
  String get relativeYesterday => 'Vakar';

  @override
  String savingChangesForTab(String tab) {
    return '$tab izmaiņas, kas saglabātas…';
  }

  @override
  String unsavedChangesForTab(String tab) {
    return 'Jūs esat saglabājuši $tab izmaiņas.';
  }

  @override
  String get saving => 'Saglabā…';

  @override
  String validationRequired(String field) {
    return '$field ir obligāts';
  }

  @override
  String validationAscii(String field) {
    return '$field jāietver tikai ASCII rakstzīmes';
  }

  @override
  String validationMinCharacters(String field, int count) {
    return '$field jābūt vismaz $count rakstzīmēm';
  }

  @override
  String validationMaxCharacters(String field, int count) {
    return '$field jābūt $count rakstzīmēm vai mazāk';
  }

  @override
  String validationMinDigits(String field, int count) {
    return '$field jābūt vismaz $count cipariem';
  }

  @override
  String validationMaxDigits(String field, int count) {
    return '$field jābūt $count cipariem vai mazāk';
  }

  @override
  String validationNumeric(String field) {
    return '$field ir skaitlisks';
  }

  @override
  String validationMinimumCharacters(int count) {
    return 'Minimālais skaits $count simboli';
  }

  @override
  String get validationValidEmail => 'Ievadiet derīgu e-pasta adresi';

  @override
  String get validationValidNumber => 'Ievadiet derīgu numuru';

  @override
  String get validationNonnegativeCredits => 'Kredīts nevar būt negatīvs';

  @override
  String get validationConfirmPassword => 'Lūdzu, apstipriniet paroli';

  @override
  String get validationPasswordsMismatch => 'Paroles neatbilst';

  @override
  String get validationStandardVin =>
      'VIN jābūt 17 alfānumeriskajiem rakstzīmēm (izņemot I, O, Q)';

  @override
  String get validationVinAlphanumeric => 'VIN jāietver tikai burti un cipari';

  @override
  String get validationThisField => 'Šī lauka';

  @override
  String get validationFieldSimNumber => 'SIM numurs';

  @override
  String get mobileDataBackup => 'Datu backup';

  @override
  String get mobileEffectiveRetention => 'Efektīva aizturēšana';

  @override
  String get mobileAdministratorLimit => 'Administratora ierobežojums';

  @override
  String get mobilePolicySource => 'Politiskā avota';

  @override
  String mobileUseAdministratorPolicy(String value1) {
    return 'Izmantojiet administratora politiku ($value1)';
  }

  @override
  String get mobileRetentionCleanupNotice =>
      'Vēsturiskā telemetrija, kas ir vecāka par saglabāšanas periodu, tiek noņemta ar plānoto tīrīšanu. Palielināta saglabāšana neatgriež dzēstos datus.';

  @override
  String mobileRetentionLimitError(String value1) {
    return 'Uzglabāšanas termiņš nedrīkst pārsniegt $value1 dienas.';
  }

  @override
  String get mobileRetentionLoadError => 'Nevar ielādēt datu saglabāšanu';

  @override
  String get mobileRetentionSaveError => 'Nevar saglabāt datu saglabāšanu';

  @override
  String get mobileRetentionSaved => 'Datu saglabāšana atjaunināta';

  @override
  String get mobileRetentionUnsupported =>
      'Serveris atgriezās ar neatbalstītu saglabāšanas politiku. Redakcija ir invalīda.';

  @override
  String get mobileDiscardDetailChanges =>
      'Pārmaiņas tiks zaudētas. Vai turpināt?';

  @override
  String get mobileLiveTrackingReconnecting =>
      'Atpakaļsaišu izpilde atpakaļsaišu…';

  @override
  String get mobileLastConnection => 'Pēdējā saikne';

  @override
  String get mobileTeamLoadError => 'Komandu nevarēja iekārtot.';

  @override
  String get mobilePermissionsLoadError => 'Atļaujas nevarēja ielādēt.';

  @override
  String get mobileActivityLoadError => 'Aktivitāti nevarēja ielādēt.';

  @override
  String get mobilePermissionsRetryError =>
      'Nevar ielādēt vai saglabāt atļaujas. Lūdzu mēģiniet vēlreiz.';

  @override
  String get mobilePermissionMaps => 'Kartes';

  @override
  String get mobilePermissionLandmarks => 'Landmarks';

  @override
  String get mobilePermissionShareTracking => 'Sadalīt tracking link';

  @override
  String get mobilePrivacyPolicyLink => 'Privātuma politika';

  @override
  String get mobilePageLinkError =>
      'Nav iespējams atvērt šo lapu. Lūdzu mēģiniet vēlreiz.';

  @override
  String get mobileInvalidServerQr => 'Šis QR kods nesatur derīgu serveri URL.';

  @override
  String get mobileServerUrlUpdated => 'Serveris URL atjaunināts';

  @override
  String get mobileServerUrlSaveFailed =>
      'Nevar saglabāt šo serveri URL. Mēģiniet vēlreiz.';

  @override
  String get mobileCameraConfigureManually =>
      'Kamera nav pieejama. Konfigurējiet serveri URL manuāli.';

  @override
  String get mobileScanServerQr => 'Servera QR kods';

  @override
  String get mobileServerQrInstruction =>
      'Norādiet savu kameru uz kodu QR ar pilnu numuru API URL.';

  @override
  String get mobileCameraPermissionManual =>
      'Kamera nav pieejama. Pārbaudiet kameras atļaujas vai konfigurējiet manuāli.';

  @override
  String get mobileCameraUnavailableDevice =>
      'Kameras skenēšana šajā ierīcē nav pieejama.';

  @override
  String get mobileConfigureManually => 'Konfigurēt manuāli';

  @override
  String get mobileScanServerQrAction => 'Servera QR kodu skenēšana';

  @override
  String get mobileTrackingVehicleUnavailable =>
      'Šis transportlīdzeklis nav pieejams vai vairs nav piešķirts jūsu kontam.';

  @override
  String get mobileClusterSafetyDescription =>
      'Blakus esošās transportlīdzekļu grupas. Blīvie skati tiek automātiski grupēti, lai saglabātu karti reaģējošu.';

  @override
  String get mobileWaitingForVehicle => 'Gaidot transportlīdzekli…';

  @override
  String get mobileLicenseTrackingBlocked =>
      'Izsekošana nav pieejama: licences bloķēšana';

  @override
  String get mobileServiceTrackingBlocked =>
      'Sekošana nav pieejama: pakalpojums bloķēts';

  @override
  String get mobileNoTrackingDevice => 'Nav izsekot ierīces piešķirts';

  @override
  String get mobileVehicleTracking => 'Transportlīdzekļu izsekošana';

  @override
  String get mobileLastGps => 'Pēdējā GPS';

  @override
  String get mobileCurrentMonthTransactionsEmpty => 'Šomēnes nav darījumu.';

  @override
  String get mobileViewAllHistory => 'Skatīt visu vēsturi';

  @override
  String get mobileTrackVehicle => 'Traķu transportlīdzeklis';

  @override
  String get mobileGpsTimeUnavailable => 'GPS stundas nav pieejamas';

  @override
  String get mobileWaitingGps => 'GPS atrašanās vietas';

  @override
  String get mobileLiveConnectionConnected =>
      'Dzīvais savienojums, kas savienots';

  @override
  String get mobilePauseFollowVehicle => 'Pārtraukums pēc transportlīdzekļa';

  @override
  String get mobileFollowVehicle => 'Sekot transportlīdzeklim';

  @override
  String get mobileVehicleNoLocation =>
      'Šim transportlīdzeklim vēl nav derīgas atrašanās vietas.';

  @override
  String get mobileLoadingVehicle => 'Automašīnas uzlādes…';

  @override
  String get mobileVehicleLoadRetry =>
      'Nav iespējams iekārtot šo transportlīdzekli. Atpakaļ';

  @override
  String get mobileErrorSessionExpired =>
      'Jūsu sesijas ir beigušās. Lūdzu parakstīties vēlreiz.';

  @override
  String get mobileErrorAccessDenied => 'Jums nav piekļuves šai informācijai.';

  @override
  String get mobileErrorUnavailable => 'Šī informācija vairs nav pieejama.';

  @override
  String get mobileErrorTimeout =>
      'Pieprasījums tika izbeigts. Lūdzu mēģiniet vēlreiz.';

  @override
  String get mobileErrorRateLimit =>
      'Pārāk daudz pieprasījumu. Lūdzu, pagaidiet kādu brīdi un mēģiniet vēlreiz.';

  @override
  String get mobileErrorServiceUnavailable =>
      'Šī informācija uz laiku nav pieejama. Lūdzu mēģiniet vēlāk.';

  @override
  String get mobileErrorConnection =>
      'Nevar savienot ar savienojumu. Pārbaudiet savu interneta savienojumu un mēģiniet vēlreiz.';

  @override
  String get mobileErrorSecureConnection =>
      'Drošs savienojums nav iespējams izveidot. Lūdzu mēģiniet vēlāk.';

  @override
  String get mobileErrorCancelled =>
      'Pieprasījums tika atcelts. Lūdzu mēģiniet vēlreiz.';

  @override
  String get mobileErrorRequest =>
      'Nav iespējams aizpildīt pieprasījumu. Lūdzu mēģiniet vēlreiz.';

  @override
  String get mobileErrorTimeZone =>
      'Nav iespējams noteikt savu laika zonu. Atvērt lietotni un mēģināt vēlreiz.';

  @override
  String get adminLogBilling => 'Norēķini';

  @override
  String get adminAddDevice => 'Pievienot Ierīce';

  @override
  String get mobileBlockedOnPage => 'Blokā uz lapas';

  @override
  String get mobileExpiringOnPage => 'Izsludina uz lapas';

  @override
  String get validationAccountNameLetter => 'Vārdam jābūt vismaz vienai burtai';

  @override
  String get validationAccountNameCharacters =>
      'Nosaukums satur nevainojamus rakstzīmes';

  @override
  String get validationAccountNameSpaces =>
      'Nosaukums nevar saturēt secīgus telpas';

  @override
  String get validationAccountUsernameLetter =>
      'Lietotāja vārdam jābūt vismaz vienai burtai';

  @override
  String get validationAccountUsernameCharacters =>
      'Lietotāja vārds satur nevainojamus rakstzīmes';

  @override
  String get validationAccountAddressText => 'Adreses satur nederīgu tekstu';

  @override
  String get validationAccountPostal => 'Ievadiet derīgu pasta kodu';

  @override
  String get mobileCreateDriverError => 'Nevar izveidot autovadītāju.';

  @override
  String get mobileCreateSubuserError =>
      'Nav iespējams izveidot sub lietotāju.';

  @override
  String get mobileLabelErrorRetry => 'Mēģināt vēlreiz';

  @override
  String get mobileLabelLoadMore => 'Load vairāk';

  @override
  String get mobileLabelDateEnd => 'Beigu datums';

  @override
  String get mobileLabelValidationScopeRequired =>
      'Atlasiet vismaz one Transportlīdzeklis';

  @override
  String get mobileLabelFilterAlertSeverity => 'Severīns';

  @override
  String get mobileLabelFilterAlertAckAcknowledged => 'Atzīst';

  @override
  String get mobileLabelFilterLogsCategory => 'Kategorija';

  @override
  String get mobileLabelFilterSensorSensor => 'Sensors';

  @override
  String get mobileLabelCatalogDetailsTitle => 'Transportlīdzekļa informācija';

  @override
  String get mobileLabelCatalogOverspeedTitle => 'Ātruma pārsniegšana';

  @override
  String get mobileLabelCatalogGeofenceTitle => 'Ģeožogs';

  @override
  String get mobileLabelCatalogSensorTitle => 'Sensors';

  @override
  String get mobileLabelKpiEngineHours => 'Motora stundas';

  @override
  String get mobileLabelKpiCritical => 'Kritiskā';

  @override
  String get mobileLabelKpiAcknowledged => 'Atzīst';

  @override
  String get mobileLabelDetailCopied => 'Kopēts';

  @override
  String get mobileLabelDetailCopy => 'Kopēt';

  @override
  String get mobileConfigureSensor => 'Konfigurēt sensoru';

  @override
  String get mobileCommandType => 'Komandas veids';

  @override
  String get mobileCommandFields =>
      'Aizstāt komandas vietas turētājus pirms nosūtīšanas';

  @override
  String get backendDiskPool => 'Disk Pool aizmugurējais';

  @override
  String get listenerDiskPool => 'Disk Pool klausīšanās';

  @override
  String get diskPoolData => 'Disk Pool datu bāze';

  @override
  String get poolUnavailable => 'Kontakti nav pieejami';

  @override
  String get poolPending => 'Aprēķinātie ieraksti, kas gaida apstrādi';

  @override
  String get jobVehicleId => 'Transportlīdzekļa ID';

  @override
  String get jobDistance => 'Attālums';

  @override
  String get jobMoving => 'Kustībā';

  @override
  String get jobTrips => 'Braucieni';

  @override
  String get jobStatus => 'Statuss';

  @override
  String get jobVehicle => 'Transportlīdzeklis';

  @override
  String get jobVelocity => 'Ātrums';

  @override
  String get jobEngine => 'Motors';

  @override
  String get jobIdle => 'Tukšgaita';

  @override
  String get jobStopped => 'Apstājies';

  @override
  String get jobAlerts => 'Brīdinājumi';

  @override
  String get jobType => 'Tips';

  @override
  String get jobTop => 'Maksimālais ātrums';

  @override
  String get jobAverage => 'Vidējais ātrums';

  @override
  String get jobStart => 'Sākt';

  @override
  String get jobEnd => 'beigas';

  @override
  String get jobLocation => 'atrašanās vieta';

  @override
  String get jobDriver => 'Vadītājs';

  @override
  String get jobTimestamp => 'Datums un laiks';

  @override
  String get jobCreateError => 'Ziņojumu nevarēja ģenerēt.';

  @override
  String get jobSeeSaved => 'Skatīt glabātos ziņojumus';

  @override
  String get jobSpeedLimit => 'Ātruma ierobežojums';

  @override
  String get jobUnavailable => 'Atlases sistēma vairs nav pieejama.';

  @override
  String get mobileAcknowledgement => 'Atzīšana';

  @override
  String get fleetAllLabel => 'Visi';

  @override
  String get fleetTimeline => 'Timeline';

  @override
  String get homeVersion => 'Versija';

  @override
  String get jobEmptyPlan => 'Šajā periodā nav atļauju';

  @override
  String get jobEventTime => 'Notikuma laiks';

  @override
  String get jobLast => 'Pēdējais atjauninājums';

  @override
  String get jobGaps => 'Ziņošanas trūkumi';

  @override
  String get jobIgnition => 'Aizdedze';

  @override
  String get jobPacketType => 'Pakete tipa';

  @override
  String get jobNotes => 'Notes';

  @override
  String get jobLocalTime => 'Laiks, kas parādīts vietējā ierīces laikā';

  @override
  String get jobZone => 'Laika zona';

  @override
  String get jobYes => 'Jā';

  @override
  String get jobNo => 'Nē';

  @override
  String get jobLoadError => 'Ziņojumu nevarēja ielādēt.';

  @override
  String get mapFloat => 'Atvērta peldoša karte';

  @override
  String get mapFloatError =>
      'Nav iespējams atvērt plūstošo karti. Pārbaudiet atļauju attēla attēlā OpenVTS Android iestatījumos.';

  @override
  String get cameraLive => 'Video tiešraide';

  @override
  String get cameraLiveBadge => 'TIEŠRAIDE';

  @override
  String get cameraOffline =>
      'Dzīvoklis Offline. Atkārtoti pieslēdziet to, lai skatītu dzīvu vai ierakstītu video.';

  @override
  String get cameraReplayFailed =>
      'Nevarēja ielādēt ierakstu. Pārbaudiet savienojumu un mēģiniet vēlreiz.';

  @override
  String get cameraMute => 'Izslēgt skaņu';

  @override
  String get cameraUnmute => 'Ieslēgt skaņu';

  @override
  String get cameraVolume => 'Video skaļums';

  @override
  String get cameraTalk => 'Runāt ar vadītāju';

  @override
  String get cameraStopTalk => 'Izslēgt mikrofonu';

  @override
  String get cameraMicPermission =>
      'Atļaut mikrofonu piekļuvi iestatījumos, lai runātu ar vadītāju.';

  @override
  String get cameraTalkFailed => 'Intercom nav pieejams. Mikrofonu izslēdz';

  @override
  String get cameraResize => 'Velciet, lai mainītu izmēru';

  @override
  String get cameraMove => 'Velciet, lai pārvietotu video';

  @override
  String get cameraSpeed => 'Atskaņošanas ātrums';

  @override
  String get cameraReconnect => 'Atkārtoti savienojot…';

  @override
  String get cameraChannel => 'Kanāls';

  @override
  String get cameraAddWindow => 'Atvērt kanālu jaunā logā';

  @override
  String get cameraFloat => 'Atvērt video režīmā attēls attēlā';

  @override
  String get cameraFloatError =>
      'Nav iespējams atvērt peldošo video. Pārbaudiet atļauju attēla attēlā OpenVTS Android iestatījumos.';

  @override
  String get cameraShowWindow => 'Ievietojiet logu uz priekšu';

  @override
  String cameraWindowLimit(int count) {
    return 'Vienlaikus var atvērt līdz pat $count video logus. Aizveriet logu, lai atvērtu citu kanālu.';
  }

  @override
  String get cameraWait => 'Pievienojiet kameru…';

  @override
  String get cameraRecordingWait => 'Ierakstīt ierakstus…';

  @override
  String get cameraNoFrames =>
      'Nav video no dashcam. Pārbaudiet savienojumu un atgriezieties.';

  @override
  String get cameraPaused => 'Video pārtrauca, kamēr lietotne bija fonā.';

  @override
  String get cameraFailed =>
      'Dzīvais video nav pieejams. Pārbaudiet kameru un savu piekļuvi.';

  @override
  String get cameraReplay => 'Video atskaņošana';

  @override
  String get cameraRange => 'Izvēlieties pagātnes intervālu līdz 24 stundām.';

  @override
  String get cameraNoVideo =>
      'Nav ierakstu par šo laiku un kvalitāti. Izmēģiniet citu laiku vai kvalitāti.';

  @override
  String get cameraBusy =>
      'Kamera aizņemta vai offline. Aizveriet citus dzīvo vai atskaņošanas logus un mēģiniet vēlreiz.';

  @override
  String get cameraReplayEnd => 'Izvēlētā ieraksta beigas';

  @override
  String get cameraPlay => 'Atskaņot video';

  @override
  String get cameraExpand => 'Pilnekrāns';

  @override
  String get cameraShrink => 'Iziet no pilnekrāna';

  @override
  String get cameraQuality => 'Ieraksta kvalitāte';

  @override
  String get cameraOptimized => 'Optimizē';

  @override
  String get mapReplayLabel => 'Atskaņošana';

  @override
  String get mapEventsLabel => 'Notikumi';
}
