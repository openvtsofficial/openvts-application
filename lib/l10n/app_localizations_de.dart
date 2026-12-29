// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get networkOffline => 'Keine Internetverbindung';

  @override
  String get shareTrackAction => 'Teilen';

  @override
  String get shareTrackFailure => 'Ich kann diesen Link nicht teilen.';

  @override
  String get fleetRunningFor => 'Laufen für';

  @override
  String get fleetStoppedFor => 'gestoppt für';

  @override
  String get fleetHistoryChooseDay =>
      'Wählen Sie einen Tag, um die Route, Haltestellen und Zeitplan zu sehen.';

  @override
  String get fleetHistorySelectDate => 'Datum auswählen';

  @override
  String get fleetHistoryEmptyDay => 'Keine Geschichte für diesen Tag.';

  @override
  String get fleetHistoryRouteSaved => 'Route gerettet';

  @override
  String get fleetHistoryOptions => 'Geschichte Optionen';

  @override
  String get fleetHistoryFilters => 'Stopps und Übergeschwindigkeiten';

  @override
  String get fleetHistorySaveRoute => 'Rettung als Weg';

  @override
  String get fleetHistoryExports => 'Vollständige Geschichte der Exporte';

  @override
  String get fleetHistoryExportRequestFailed =>
      'Es ist nicht möglich, den Exportantrag zu erfüllen. Versuchen Sie es noch einmal.';

  @override
  String get fleetHistoryCancelExport => 'Export abgesagt';

  @override
  String get fleetHistoryDownload => 'Herunterladen';

  @override
  String get fleetHistoryRows => 'Zeilen';

  @override
  String get fleetHistorySaveFailed =>
      'Die Route konnte nicht gerettet werden.';

  @override
  String get fleetHistoryExportFailed =>
      'Sie könnten die Geschichte nicht exportieren.';

  @override
  String get fleetHistoryStartPoint => 'Startpunkt';

  @override
  String get fleetHistoryEndPoint => 'Endpunkt';

  @override
  String get fleetHistoryMinimum => 'Mindeststopp (min)';

  @override
  String get fleetHistoryData => 'Daten';

  @override
  String get fleetHistoryProvisional => 'vorläufiger';

  @override
  String get fleetHistoryEstimated => 'geschätzt';

  @override
  String get fleetHistoryAverage => 'Avg Geschwindigkeit';

  @override
  String get fleetHistoryMaximum => 'Max Geschwindigkeit';

  @override
  String get fleetHistoryDurations => 'Dauerungen';

  @override
  String get fleetHistoryMinStop => 'Mein Stop';

  @override
  String get fleetVehicleDetails => 'Fahrzeugdetails';

  @override
  String get fleetSpeed => 'Geschwindigkeit';

  @override
  String get fleetFrom => 'Von';

  @override
  String get fleetTo => 'Bis';

  @override
  String get fleetEventDetails => 'Veranstaltungsdetails';

  @override
  String get jobR01 => 'Fahrzeugaktivität & Nutzung';

  @override
  String get jobR02 => 'Trip Berichte';

  @override
  String get jobR03 => 'Landmark Bericht';

  @override
  String get jobR04 => 'Überstürzender Bericht';

  @override
  String get jobR05 => 'Timeline Bericht';

  @override
  String get jobR06 => 'Sensorenberichte';

  @override
  String get jobR07 => 'Alarmberichte';

  @override
  String get jobR08 => 'Logs Berichte';

  @override
  String get jobR09 => 'Tracking & GPS Qualität';

  @override
  String get jobR10 => 'Fahrerverhalten & Sicherheit';

  @override
  String get jobR11 => 'Benutzeraktivitätsbericht';

  @override
  String get jobR12 => 'Planbarer vs. Aktueller Bericht';

  @override
  String get jobR13 => 'Flottenführer Zusammenfassung';

  @override
  String get jobSaved => 'Rettungsberichte';

  @override
  String get jobAvailable => 'Verfügbare Berichte';

  @override
  String get jobNoSaved => 'Noch keine geretteten Berichte';

  @override
  String get jobQueued => 'Kissen';

  @override
  String get jobRunning => 'Generieren';

  @override
  String get jobCancelling => 'Annullierung';

  @override
  String get jobCancelled => 'abgesagt';

  @override
  String get jobFailed => 'Fehlgeschlagen';

  @override
  String get jobComplete => 'Abgeschlossen';

  @override
  String get jobDaily => 'Das Tagesfenster';

  @override
  String get jobAdvanced => 'Bericht Settings';

  @override
  String get jobMine => 'Meine Aktivitäten';

  @override
  String get jobEveryone => 'Alle zulässigen Benutzer';

  @override
  String get jobPlaces => 'Geofenzen und Orte';

  @override
  String get jobRadius => 'POI Radius (m)';

  @override
  String get jobSensor => 'Sensoren';

  @override
  String get jobMin => 'Minimum zu';

  @override
  String get jobMax => 'Maximum';

  @override
  String get jobGap => 'Berichterstattungslücke (min)';

  @override
  String get jobDelay => 'Verzögerung (min)';

  @override
  String get jobQuiet => 'Keine Daten (h)';

  @override
  String get jobJump => 'Position Sprung (km/h)';

  @override
  String get jobDrift => 'GPS Einführung (m)';

  @override
  String get jobReview => 'Überprüfen Sie die Auswahl, Termine und Grenzen.';

  @override
  String get jobNarrow =>
      'Verfeinern Sie Ihre Suche, um weitere Spiele zu sehen.';

  @override
  String get jobJourney => 'Reise sehen';

  @override
  String get jobRoute => 'Reisen';

  @override
  String get jobDelete => 'Löschen Sie diesen gespeicherten Bericht?';

  @override
  String get jobCancel => 'Generation Report abgesagt?';

  @override
  String get jobCheck =>
      'Überprüfen Sie gespeicherte Berichte, bevor Sie sie erneut generieren.';

  @override
  String get jobFull => 'Export vollständiger Bericht';

  @override
  String get jobResults => 'Ergebnisse';

  @override
  String get jobRecords => 'Rekorde';

  @override
  String get jobSpeed => 'Geschwindigkeitsbegrenzung (km/h)';

  @override
  String get jobDeviceTime => 'Zeitzone der Geräte';

  @override
  String get jobPrevious => 'Vorherige Seite';

  @override
  String get jobNext => 'Nächste Seite';

  @override
  String get jobActive =>
      'Generieren im Hintergrund. Sie können von den gespeicherten Berichten zurückkehren.';

  @override
  String get fleetHourUnit => 'h';

  @override
  String get fleetSecondUnit => 's';

  @override
  String get fleetList => 'Liste';

  @override
  String get fleetIdle => 'Leerlauf';

  @override
  String get fleetNoData => 'Keine Daten';

  @override
  String get fleetSearch => 'Suche nach Namen oder Platte';

  @override
  String get fleetRestricted => 'eingeschränkt';

  @override
  String get fleetNotReported => 'Noch keine Updates';

  @override
  String get fleetSpeedUnit => 'km/h';

  @override
  String get fleetDistanceToday => 'Die heutige Entfernung';

  @override
  String get fleetEngineOn => 'Zündung ein';

  @override
  String get fleetEngineOff => 'Zündung aus';

  @override
  String get fleetUpdated => 'Letzte Aktualisierung';

  @override
  String get fleetAllApps => 'Alle Apps';

  @override
  String get fleetOpenMap => 'Offene Karte';

  @override
  String get fleetResetFilters => 'Klare Filter';

  @override
  String get date => 'Datum';

  @override
  String get time => 'Uhrzeit';

  @override
  String get direction => 'Richtung';

  @override
  String get units => 'Einheiten';

  @override
  String get appTitle => 'OpenVTS';

  @override
  String get settings => 'Einstellungen';

  @override
  String get localization => 'Lokalisierung';

  @override
  String get language => 'Sprache';

  @override
  String get theme => 'Design';

  @override
  String get dateFormat => 'Datumsformat';

  @override
  String get timeFormat => 'Zeitformat';

  @override
  String get timezone => 'Zeitzone';

  @override
  String get use24Hour => '24 Stunden Zeit';

  @override
  String get save => 'Speichern';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get search => 'Suchen';

  @override
  String get delete => 'Löschen';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get close => 'Schließen';

  @override
  String get back => 'Zurück';

  @override
  String get next => 'Weiter';

  @override
  String get prev => 'Vorherige';

  @override
  String get loading => 'Wird geladen…';

  @override
  String get error => 'Fehler';

  @override
  String get success => 'Erfolg';

  @override
  String get warning => 'Warnung';

  @override
  String get light => 'Hell';

  @override
  String get dark => 'Dunkel';

  @override
  String get system => 'System ist';

  @override
  String get en => 'Englisch';

  @override
  String get hi => 'Hindi';

  @override
  String get ar => 'Arabisch';

  @override
  String get es => 'Spanisch';

  @override
  String get fr => 'Französisch';

  @override
  String get pt => 'Portugiesisch';

  @override
  String get profile => 'Profil';

  @override
  String get logout => 'Abmelden';

  @override
  String get login => 'Anmelden';

  @override
  String get register => 'Registrieren';

  @override
  String get administrators => 'Administratoren';

  @override
  String get payments => 'Zahlungen';

  @override
  String get support => 'Unterstützung';

  @override
  String get tickets => 'Tickets';

  @override
  String get home => 'Startseite';

  @override
  String get dashboard => 'Übersicht';

  @override
  String get keepEditing => 'Weiter bearbeiten';

  @override
  String get discardChanges => 'Abschiebung Änderungen';

  @override
  String get unsavedChanges => 'Unbeachtete Veränderungen';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get selectLanguage => 'Sprache auswählen';

  @override
  String get selectTheme => 'Thema auswählen';

  @override
  String get selectDateFormat => 'Datumsformat auswählen';

  @override
  String get selectTimeFormat => 'Zeit Format auswählen';

  @override
  String get selectTimezone => 'Zeitzone auswählen';

  @override
  String previewDate(String date) {
    return 'Vorheriger Beitrag: $date';
  }

  @override
  String previewTime(String time) {
    return 'Vorheriger Beitrag: $time';
  }

  @override
  String get settingsUpdated => 'Updates Setup aktualisiert';

  @override
  String get profileUpdated => 'Profil aktualisiert.';

  @override
  String get localizationUpdated => 'Lokalisierungs-Einstellungen aktualisiert';

  @override
  String get failedToUpdate =>
      'Aktualisierung fehlte. Bitte versuchen Sie es noch einmal.';

  @override
  String get noData => 'Keine Daten verfügbar';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get confirmDiscard => 'Unbehandelte Veränderungen abschalten?';

  @override
  String confirmDiscardMessage(String tab) {
    return '$tab hat ungesäuerte Edits. Die Entfernung wird diese Veränderungen verlieren.';
  }

  @override
  String get reportsTitle => 'Berichte';

  @override
  String get reportsSearchHint => 'Suchberichte…';

  @override
  String reportsNoResultsFor(Object query) {
    return 'Es wurden keine Berichte für \"$query\" gefunden';
  }

  @override
  String get reportsGenerate => 'Generieren Sie einen Bericht';

  @override
  String get reportsGenerating => 'Generieren…';

  @override
  String get reportsReset => 'Zurücksetzen';

  @override
  String get reportsNoResults =>
      'Für die ausgewählten Filter wurden keine Ergebnisse gefunden.';

  @override
  String get reportsScopeAll => 'alle Fahrzeuge';

  @override
  String get reportsScopeSingle => 'Einheitliches Fahrzeug';

  @override
  String get reportsScopeMultiple => 'Mehrere Fahrzeuge';

  @override
  String get reportsScopeGroup => 'Gruppe';

  @override
  String get reportsScopeSelectVehicle => 'Fahrzeug auswählen';

  @override
  String get reportsScopeSelectVehicles => 'Ausgewählte Fahrzeuge';

  @override
  String get reportsScopeSelectGroup => 'ausgewählte Gruppe';

  @override
  String get reportsScopeSearchHint => 'Suche nach Namen, Platte oder IMEI…';

  @override
  String get reportsScopeDone => 'Fertig';

  @override
  String reportsScopeNVehiclesSelected(Object count) {
    return '$count Fahrzeuge ausgewählt';
  }

  @override
  String get reportsDateFrom => 'Starten';

  @override
  String get reportsDateTo => 'Ende';

  @override
  String get adminRole => 'Admin';

  @override
  String get users => 'Benutzer';

  @override
  String get vehicles => 'Fahrzeuge';

  @override
  String get drivers => 'Fahrer';

  @override
  String get team => 'Team';

  @override
  String get inventory => 'Inventar';

  @override
  String get map => 'Karte';

  @override
  String get transactions => 'Transaktionen';

  @override
  String get calendar => 'Kalender';

  @override
  String get logs => 'Protokolle';

  @override
  String get plans => 'Pläne';

  @override
  String get roles => 'Rollen';

  @override
  String get smtp => 'SMTP';

  @override
  String get settingsDescription =>
      'Verwaltung von Profilen, Lokalisierung und SMTP Einstellungen.';

  @override
  String get localizationDescription =>
      'Sprache, Datum/Zeit, Einheiten und Standardkarte Fokus.';

  @override
  String get whiteLabel => 'Weißes Label';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get textDirection => 'Textrichtung';

  @override
  String get languageAndDirection => 'Sprache & Richtung';

  @override
  String get languageAndDirectionSubtitle =>
      'Schnittstelle Sprache und Textrichtung.';

  @override
  String get dateAndTime => 'Datum & Uhrzeit';

  @override
  String get dateAndTimeSubtitle => 'Datumformat, Zeitstil und Zeitzone.';

  @override
  String get unitsAndTheme => 'Einheiten & Theme';

  @override
  String get unitsAndThemeSubtitle => 'Entfernungsgeräte und App-Aussehen.';

  @override
  String get defaultMapFocus => 'Default Map Focus - Vorsicht';

  @override
  String get defaultMapFocusSubtitle => 'Startkarte mit Zentrum und Zoom.';

  @override
  String get couldNotLoadLocalization => 'Lokalisierung nicht erlaubt.';

  @override
  String get localizationSaved => 'Lokalisierung gerettet';

  @override
  String get quickPresets => 'Schnelle Vorbereitung';

  @override
  String get settingsHeaderSubtitle =>
      'Profil, Branding, Mail, Lokalisierung und Plattformpräferenzen.';

  @override
  String get localizationPreview => 'Lokalisierung Preview';

  @override
  String get latitude => 'Breitengrad';

  @override
  String get longitude => 'Längengrad';

  @override
  String get mapZoom => 'Karte Zoom';

  @override
  String get mapCenter => 'Kartenmittelpunkt';

  @override
  String get kilometers => 'Kilometer';

  @override
  String get miles => 'Meilen';

  @override
  String get latitudeRequired => 'Latitude ist erforderlich.';

  @override
  String get validLatitude => 'Geben Sie eine gültige Breite ein.';

  @override
  String get latitudeRange => 'Breitengrad muss zwischen -90 und 90. liegen';

  @override
  String get longitudeRequired => 'Längschaft ist erforderlich.';

  @override
  String get validLongitude => 'Geben Sie eine gültige Längensetzung ein.';

  @override
  String get longitudeRange => 'Längengrad muss zwischen -180 und 180. liegen';

  @override
  String get mapZoomRequired => 'Hier ist ein Map Zoom erforderlich.';

  @override
  String get validMapZoom => 'Geben Sie eine gültige Zoom-Ebene ein.';

  @override
  String get mapZoomRange => 'Der Kartenzoom muss zwischen 1 und 22 liegen.';

  @override
  String get unsupportedLanguageFallback =>
      'Die gespeicherte Sprache ist in der App nicht verfügbar. Wählen Sie eine unterstützte Sprache aus; Englisch wird derzeit verwendet.';

  @override
  String homeWorkspace(Object role) {
    return '$role Arbeitsplätze';
  }

  @override
  String get homeAccessUnavailable =>
      'Der Arbeitsplatzzugang konnte nicht erneuert werden. Drücken Sie nach unten auf Retriever.';

  @override
  String get homeCopyright => '© 2026 Open VTS Alle Rechte vorbehalten.';

  @override
  String get lightMode => 'Licht Mode';

  @override
  String get darkMode => 'Dunkle Mode';

  @override
  String get landmarksStudio => 'Landmarks Studio';

  @override
  String get trackLinks => 'Links Spur';

  @override
  String get messages => 'Nachrichten';

  @override
  String get accounts => 'Konten';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get operations => 'Operationen';

  @override
  String get server => 'Serverin';

  @override
  String get trips => 'Fahrten';

  @override
  String get documents => 'Dokumente';

  @override
  String get userRole => 'Benutzer';

  @override
  String get subuserRole => 'Untergebraucher';

  @override
  String get driverRole => 'Fahrer';

  @override
  String get superadminRole => 'Superadmin';

  @override
  String get demoReadOnly => 'Demo • Read-Only';

  @override
  String get security => 'Sicherheit';

  @override
  String get routeBuilderCreate => 'Route erstellen';

  @override
  String get routeBuilderEdit => 'Edit Route';

  @override
  String get routeBuilderName => 'Name der Route';

  @override
  String get routeBuilderNameHint => 'Zum Beispiel morgendliche Lieferungen';

  @override
  String get routeBuilderNameError =>
      'Geben Sie einen Routennamen mit mindestens 2 Zeichen ein.';

  @override
  String get routeBuilderStops => 'Stopps an';

  @override
  String get routeBuilderAddStop => 'Hinzufügen Stop';

  @override
  String get routeBuilderEditStop => 'Edit Stoppen';

  @override
  String get routeBuilderStopName => 'Name stoppen';

  @override
  String get routeBuilderStopNameError =>
      'Geben Sie einen Namen zwischen 1 und 160 Zeichen ein.';

  @override
  String get routeBuilderAddress => 'Adresse (optional)';

  @override
  String get routeBuilderCoordinates => 'Koordinaten';

  @override
  String get routeBuilderLatitude => 'Breitengrad';

  @override
  String get routeBuilderLongitude => 'Längengrad';

  @override
  String get routeBuilderCoordinateError =>
      'Geben Sie eine gültige Breite (−90 bis 90) und Längschaft (−180 bis 180) ein.';

  @override
  String get routeBuilderMap => 'Wählen Sie auf der Karte';

  @override
  String get routeBuilderMapHint =>
      'Tippen Sie auf die Karte, um einen Standort zu wählen.';

  @override
  String get routeBuilderUseLocation => 'Benutzen Sie die Location';

  @override
  String get routeBuilderPoi => 'Punkt des Interesses';

  @override
  String get routeBuilderGeofence => 'Geofenz';

  @override
  String get routeBuilderLandmarkSearch =>
      'Suche nach gespeicherten Landmärkten';

  @override
  String get routeBuilderNoLandmarks =>
      'Keine Übereinstimmung von Landmärkten mit gültigen Koordinaten.';

  @override
  String get routeBuilderLandmarkError =>
      'Kann nicht gespeicherte Landmarks laden. Bitte versuchen Sie es noch einmal.';

  @override
  String get routeBuilderStopLimit =>
      'Eine Route kann bis zu 100 Haltestellen enthalten, einschließlich der Rückfahrt.';

  @override
  String get routeBuilderMinimumStops =>
      'Fügen Sie mindestens 2 verschiedene Stopps hinzu.';

  @override
  String get routeBuilderRoundTrip => 'Zurück zum Start';

  @override
  String get routeBuilderRoundTripHint =>
      'Fügen Sie den Ausgangspunkt als Endziel hinzu.';

  @override
  String get routeBuilderOptimize => 'Optimierung der Bestellung';

  @override
  String get routeBuilderOptimizeHint =>
      'Reorders stoppt mit geografischer Entfernung und behält Ihren Start- und Zielort. Die Entfernung wird separat berechnet.';

  @override
  String get routeBuilderRoadPath => 'Vorsicht auf dem Straßenweg';

  @override
  String get routeBuilderRouting => 'Berechnung der Fahrbahnstrecke…';

  @override
  String get routeBuilderRoutingError =>
      'Keine Fahrbahn ist verfügbar. Überprüfen Sie die Haltestellen oder Ihre Verbindung und versuchen Sie es dann erneut.';

  @override
  String get routeBuilderReady => 'Fahrbahnplan bereit';

  @override
  String get routeBuilderChanged =>
      'Stopps ändern sich. Vorhersage der neuen Fahrroute, bevor Sie sparen.';

  @override
  String get routeBuilderSaveError =>
      'Die Strecke konnte nicht gerettet werden. Bitte versuchen Sie es noch einmal.';

  @override
  String get routeBuilderAccessDenied =>
      'Sie haben keine Berechtigung, Routen zu erstellen oder zu bearbeiten.';

  @override
  String get routeBuilderOrigin => 'Starten';

  @override
  String get routeBuilderDestination => 'Destination zu';

  @override
  String get routeBuilderWaypoint => 'Stoppen';

  @override
  String get routeBuilderShapePoint => 'Route Form';

  @override
  String get routeBuilderMoveUp => 'früher bewegen';

  @override
  String get routeBuilderMoveDown => 'Später bewegen';

  @override
  String get routeBuilderRemove => 'Stopp entfernen';

  @override
  String get routeBuilderNoStops =>
      'Fügen Sie Ihren Ausgangspunkt und Ihr Ziel hinzu, dann alle Haltestellen auf dem Weg.';

  @override
  String get routeBuilderSavedGeometry => 'Rettung der Straße';

  @override
  String get routeBuilderEditingLoadError =>
      'Die gesamte Strecke konnte nicht geladen werden. Gehen Sie zurück und versuchen Sie es erneut.';

  @override
  String get routeBuilderDiscardTitle => 'Routenwechsel abschalten?';

  @override
  String get routeBuilderDiscardMessage =>
      'Ihre nicht gespeicherten Routenänderungen werden verloren gehen.';

  @override
  String get routeBuilderDiscard => 'Entlassung';

  @override
  String get routeBuilderKeepEditing => 'Weiter bearbeiten';

  @override
  String get routeBuilderClose => 'Schließen';

  @override
  String get routeBuilderRetry => 'Versuchen Sie noch einmal';

  @override
  String get routeBuilderMapAttribution =>
      '© OpenStreetMap Beiträge · Routing: OSRM';

  @override
  String get routeBuilderRouteDetails => 'Details der Route';

  @override
  String get routeBuilderMinutes => 'Min';

  @override
  String get routeBuilderDistanceUnit => 'km';

  @override
  String get routeBuilderChooseSource => 'Holen Sie einen Stop von';

  @override
  String get routeBuilderLandmarksPermission =>
      'Die gespeicherten Wahrzeichen erfordern die Erlaubnis der Landmarks.';

  @override
  String get routeBuilderShapeHint =>
      'Formpunkte führen den Weg. Es handelt sich nicht um Lieferstopps. Optimierung entfernt Formpunkte.';

  @override
  String get routeBuilderGeofenceHint =>
      'Verwenden Sie das Geofence Center. Bestätigen Sie, dass es auf der Straße erreichbar ist.';

  @override
  String selectField(Object field) {
    return 'Auswählen $field';
  }

  @override
  String searchField(Object field) {
    return 'Suche $field';
  }

  @override
  String noMatchingField(Object field) {
    return 'Keine Übereinstimmung $field';
  }

  @override
  String fieldRequired(Object field) {
    return '$field ist erforderlich';
  }

  @override
  String get clearSelection => 'Löschen';

  @override
  String get clearSearch => 'Löschen Suchen';

  @override
  String get noResults => 'Keine Ergebnisse';

  @override
  String get select => 'Auswählen';

  @override
  String get unableToLoad => 'Unfähig zu laden';

  @override
  String get mobileApiToken => 'API Toten';

  @override
  String get mobileTokenOnce =>
      'Dieses Token wird nur einmal gezeigt. Lagern Sie es sicher. Jeder, der es besitzt, kann auf die ausgewählten API Berechtigungen zugreifen.';

  @override
  String get mobileSaveRecovery => 'Speichern Sie Ihre Recovery Codes';

  @override
  String get mobileRecoveryHelp =>
      'Jeder Code funktioniert einmal, wenn Sie Ihren Authentifizierer verlieren. Diese ersetzen frühere Wiederherstellungscodes. Halten Sie sie an einem sicheren Ort.';

  @override
  String get mobileCopiedSecurely => 'Kopiert wird. Behalten Sie diese sicher.';

  @override
  String get mobileSavedSecurely => 'Ich habe das sicher gerettet';

  @override
  String get mobileDone => 'Fertig';

  @override
  String get mobileRevokeTokenQuestion => 'API Token abrufen?';

  @override
  String mobileTokenStops(Object name) {
    return '$name wird sofort aufhören zu arbeiten.';
  }

  @override
  String get mobileRevoke => 'Rückruf';

  @override
  String get mobileMfa => 'Multi-Faktor Authentifizierung';

  @override
  String get mobileMfaOn => 'MFA ist da';

  @override
  String get mobileMfaOff => 'MFA ist abgeschlossen';

  @override
  String get mobileMfaHelp =>
      'Schützen Sie die Anmeldung mit Ihrer Authentifizierungs-App.';

  @override
  String get mobileSecuritySessions =>
      'Sicherheitsänderungen unterzeichnen andere Sitzungen und deaktivieren bestehende API Token.';

  @override
  String mobileAddedDate(Object date) {
    return 'Zusatz $date';
  }

  @override
  String get mobileRemoveAuthenticator => 'Authenticator entfernen';

  @override
  String get mobileAddAuthenticator => 'Authenticator hinzufügen';

  @override
  String get mobileSetupMfa => 'Erstellen MFA';

  @override
  String mobileRecoveryRemaining(Object count) {
    return '$count ungenutzte Wiederherstellungscodes';
  }

  @override
  String get mobileReplaceRecovery => 'Ersetzen Sie Wiederherstellungscodes';

  @override
  String get mobileTurnOffMfa => 'Abschalten MFA';

  @override
  String get mobileApiAccess => 'API Zugang';

  @override
  String get mobileApiHelp =>
      'Erstellen Sie Anmeldeinformationen für Integrationen mit den Berechtigungen Ihres Kontos.';

  @override
  String get mobileReadWrite => 'Lesen und Schreiben';

  @override
  String get mobileReadOnly => 'Lesen nur';

  @override
  String get mobileExpires => 'Expirieren';

  @override
  String get mobileInactive => 'Inaktiv';

  @override
  String get mobileRevokeToken => 'Token abrufen';

  @override
  String get mobileCreateToken => 'API Token erzeugen';

  @override
  String get mobileDeleteAccount => 'Konto löschen';

  @override
  String get mobileDeleteWorkspaceHelp =>
      'Löschen Sie Ihr Konto und den Zugriff auf seinen Arbeitsbereich, einschließlich Subbenutzer. Alle Sitzungen werden beendet. Diese Aktion kann in der App nicht deaktiviert werden.';

  @override
  String get mobileDeleteSelfHelp =>
      'Löschen Sie Ihr Konto und beenden Sie seine Sitzungen. Diese Aktion kann in der App nicht deaktiviert werden.';

  @override
  String get mobileDeleteMyAccount => 'Löschen Sie mein Konto';

  @override
  String get mobilePasswordOnly =>
      'Zukünftige Anmelder benötigen nur Ihr Passwort.';

  @override
  String get mobileRecoveryReplaced =>
      'Ihre früheren Wiederherstellungscodes werden nicht mehr funktionieren.';

  @override
  String get mobileTokenName => 'Token Name';

  @override
  String get mobileAuthenticatorName => 'Name der Authentifizierung';

  @override
  String get mobileEnterName => 'Geben Sie einen Namen ein.';

  @override
  String get mobileAccess => 'Zugang';

  @override
  String get mobileExpiresAfter => 'Ablauf nach';

  @override
  String mobileDays(Object count) {
    return '$count Tage';
  }

  @override
  String get mobileCurrentPassword => 'Aktuelles Passwort';

  @override
  String get mobileEnterPassword => 'Geben Sie Ihr Passwort ein';

  @override
  String get mobileAuthenticatorOrRecovery =>
      'Authentifizierung oder Wiederherstellungskode';

  @override
  String get mobileEnterVerification =>
      'Geben Sie Ihren Verifizierungscode ein.';

  @override
  String get mobileDeleteConfirmation =>
      'Ich verstehe, dass mein Konto und der Arbeitsplatzzugriff gelöscht werden.';

  @override
  String get mobileContinue => 'Weiter';

  @override
  String get mobileSixDigits => 'Geben Sie alle 6 Ziffern ein.';

  @override
  String get mobileConnectAuthenticator =>
      'Verbinden Sie Ihren Authentifizierer';

  @override
  String get mobileScanQrHelp =>
      'Scannen Sie den QR-Code mit einem anderen Gerät oder kopieren Sie den Einrichtungsschlüssel in Ihre Authenticator-App. Die Einrichtung läuft in 10 Minuten ab.';

  @override
  String get mobileCopySetup => 'Kopieren Sie den Setup Key';

  @override
  String get mobileNewAuthenticatorCode => 'Neuer Authentifizierungscode';

  @override
  String get mobileVerifying => 'Überprüfen…';

  @override
  String get mobileConfirm => 'Bestätigen';

  @override
  String get mobileVerifySignIn => 'Anmeldung bestätigen';

  @override
  String get mobileUnusedRecovery =>
      'Geben Sie einen Ihrer ungenutzten Wiederherstellungscodes ein.';

  @override
  String get mobileAuthenticatorInstructions =>
      'Geben Sie den sechsstelligen Code aus Ihrer Authentifizierungs-App ein.';

  @override
  String get mobileRecoveryCode => 'Wiederherstellungscode';

  @override
  String get mobileAuthenticatorCode => 'Code der Authenticator-App';

  @override
  String get mobileCompleteRecovery =>
      'Geben Sie einen vollständigen Wiederherstellungscode ein.';

  @override
  String get mobileVerifyAndSignIn => 'Bestätigen und anmelden';

  @override
  String get mobileUseAuthenticator =>
      'Benutzen Sie den Authentifizierungscode';

  @override
  String get mobileUseRecovery => 'Wiederherstellungscode verwenden';

  @override
  String get mobileBackSignIn => 'Zurück zur Anmeldung';

  @override
  String get mobileName => 'Name der';

  @override
  String get mobileCallingCode => 'Länder-Calling Code';

  @override
  String get mobileMobileNumber => 'Mobilnummer';

  @override
  String get mobileAddress => 'Adresse';

  @override
  String get mobileCountry => 'Land';

  @override
  String get mobileState => 'Staat / Provinz';

  @override
  String get mobileCity => 'Stadt';

  @override
  String get mobilePostcode => 'Postleitzahl';

  @override
  String get mobileChangePassword => 'Passwort ändern';

  @override
  String get mobileRequired => 'Dieses Feld ist erforderlich.';

  @override
  String get mobileValidEmail =>
      'Geben Sie eine gültige englische E-Mail-Adresse ein.';

  @override
  String get mobilePasswordSessions =>
      'Wenn Sie Ihr Passwort ändern, werden Sie aus allen Sitzungen abgeschlossen.';

  @override
  String get mobileNewPassword => 'Neues Passwort';

  @override
  String get mobilePasswordCharacters =>
      'Verwenden Sie 6-72 englische Zeichen.';

  @override
  String get mobileDifferentPassword => 'Wählen Sie ein anderes Passwort.';

  @override
  String get mobileConfirmPassword => 'Neues Passwort bestätigen';

  @override
  String get mobilePasswordMismatch => 'Passwörter passen nicht zusammen.';

  @override
  String get mobileChangesSaved => 'Veränderungen gerettet';

  @override
  String get mobileLanguageCodeHelp =>
      'Geben Sie einen Sprachcode ein, wie z. B. en oder hi.';

  @override
  String get mobileReload => 'Reload';

  @override
  String get mobileEnterYourName => 'Geben Sie Ihren Namen ein.';

  @override
  String get mobileEnterCallingCode => 'Geben Sie einen Anrufcode ein.';

  @override
  String get mobileValidMobile => 'Geben Sie eine gültige Mobilfunknummer ein.';

  @override
  String get mobileSaveProfile => 'Profile speichern';

  @override
  String get mobileDisplayPreferences => 'Präferenzen anzeigen';

  @override
  String get mobileDateFormat => 'Datumsformat';

  @override
  String get mobileTimeFormat => 'Zeitformat';

  @override
  String get mobileDistanceUnit => 'Entfernungsstufe Einheit';

  @override
  String get mobileTextDirection => 'Textrichtung';

  @override
  String get mobileTimeOffset => 'Zeitzone offset';

  @override
  String get mobileLanguageCode => 'Sprachencode';

  @override
  String get mobileSavePreferences => 'Speichern Sie Präferenzen';

  @override
  String get mobileProofAccountChanged =>
      'Der Zugang zum Konto hat sich geändert. Öffnen Sie diese Reise-Proof erneut.';

  @override
  String get mobileActivity => 'Aktivität';

  @override
  String get mobileAllStatuses => 'Alle Statuten';

  @override
  String get mobileApproximateRoute =>
      'Approximate stop sequence • nummerierte stops';

  @override
  String get mobileAttention => 'Aufmerksamkeit';

  @override
  String get mobileChooseRoute => 'Wählen Sie einen Weg';

  @override
  String get mobileValidSchedule => 'Wählen Sie einen gültigen Zeitplan.';

  @override
  String get mobileValidStartTime => 'Wählen Sie eine gültige Startzeit aus.';

  @override
  String get mobileChooseVehicle => 'Wählen Sie ein Fahrzeug';

  @override
  String get mobileChooseVehicleRoute =>
      'Wählen Sie ein Fahrzeug und eine Route.';

  @override
  String get mobileChooseEligibleVehicle =>
      'Wählen Sie ein qualifiziertes Fahrzeug';

  @override
  String get mobileEndDateAfterStart =>
      'Wählen Sie ein Enddatum auf oder nach dem Startdatum aus.';

  @override
  String get mobileChooseWeekday =>
      'Wählen Sie mindestens einen Wochentag aus.';

  @override
  String get mobileChooseDate => 'Datum wählen';

  @override
  String get mobileChooseDateRange => 'Datum wählen Range';

  @override
  String get mobileChooseDay => 'Tag wählen';

  @override
  String get mobileMultiDayHelp =>
      'Wählen Sie das Start- und Abschlussdatum und die Uhrzeit für eine mehrtägige Reise.';

  @override
  String get mobileFutureDate => 'Wählen Sie heute oder ein späteres Datum.';

  @override
  String get mobileCompleted => 'Abgeschlossen';

  @override
  String get mobileCompletionAfterStart =>
      'Die Fertigstellung muss nach dem Start erfolgen.';

  @override
  String get mobileCreateRouteFirst =>
      'Erstellen Sie einen Weg, um mit der Planung zu beginnen.';

  @override
  String get mobileCreateSchedule => 'Zeitplan erstellen';

  @override
  String get mobileCreateTrip => 'Erstellen Sie Trip';

  @override
  String get mobileDeleteSchedule => 'Zeitplan löschen';

  @override
  String get mobileDiscardChanges => 'Abschiebung Änderungen';

  @override
  String get mobileDiscardTrip => 'Reisen ändern zu lassen?';

  @override
  String get mobileEditRecurring => 'Edit wiederkehrendes Zeitplan';

  @override
  String get mobileEditSchedule => 'Edit Zeitplan';

  @override
  String get mobileEndDate => 'Enddatum';

  @override
  String get mobileEndSchedule => 'Ende des Zeitplans';

  @override
  String get mobileEndTime => 'End Uhrzeit';

  @override
  String get mobileEndTimeAfterStart =>
      'Die Endzeit muss später sein als die Startzeit.';

  @override
  String get mobileEndsOptional => 'Enden (optional zu beenden)';

  @override
  String get mobileTripTitleLength =>
      'Geben Sie einen Titel zwischen 2 und 120 Zeichen ein.';

  @override
  String get mobileAtLeastTwo => 'Geben Sie mindestens 2 Charaktere ein';

  @override
  String get mobileAtLeastThree => 'Mindestens 3 Charaktere eingeben';

  @override
  String get mobileExpandRoute => 'Erweitern Sie die Routenkarte';

  @override
  String get mobileFitRoute => 'Fit Weg';

  @override
  String get mobileNoGpsPlanning =>
      'GPS ist nicht vernetzt. Die Reise kann geplant werden, aber Live-Tracking ist nicht verfügbar.';

  @override
  String get mobileKeepEditing => 'Weiter bearbeiten';

  @override
  String get mobileKeepSchedule => 'Halten Sie den Zeitplan';

  @override
  String get mobileLastKnownPosition => 'Letzte bekannte Fahrzeugposition';

  @override
  String get mobileLatestStart => 'Letzte Startzeit';

  @override
  String get mobileNextMonth => 'Nächster Monat';

  @override
  String get mobileNoEligible => 'Kein qualifiziertes Fahrzeug ist verfügbar.';

  @override
  String get mobileNoEligibleHelp =>
      'Kein qualifiziertes Fahrzeug ist verfügbar. Zuweisen Sie einem aktiven Fahrer ein aktives Fahrzeug, bevor Sie planen.';

  @override
  String get mobileNoRecordsView => 'Keine Aufzeichnungen für diese Ansicht.';

  @override
  String get mobileNoRouteGps =>
      'Keine Route oder GPS Koordinaten sind für diese Reise verfügbar.';

  @override
  String get mobileStopsWithoutGeometry =>
      'Nummerierte Haltestellen • Routengeschichte nicht verfügbar';

  @override
  String get mobilePause => 'Pause';

  @override
  String get mobilePlanTrip => 'Plan Trip';

  @override
  String get mobilePlannedNumbered => 'Planter Weg • Nummerierte Haltestellen';

  @override
  String get mobilePreviousMonth => 'Vorheriger Monat';

  @override
  String get mobileReasonRemark => 'Grund / Anmerkungen';

  @override
  String get mobileRecurring => 'wiederkehrend';

  @override
  String get mobileRecurringSchedule => 'Wiederkehrendes Zeitplan';

  @override
  String get mobileRecurringActions => 'Wiederkehrende Aktionspläne';

  @override
  String get mobileRefreshPlanning => 'Refresh Planungsoptionen';

  @override
  String get mobileRefreshSchedule =>
      'Aktualisieren Sie diesen Zeitplan, bevor Sie ihn bearbeiten.';

  @override
  String get mobileRemarkOptional => 'Anmerkung (optional)';

  @override
  String get mobileRemoveEndDate => 'Enddatum entfernen';

  @override
  String get mobileRepeatOn => 'Wiederholung ist';

  @override
  String get mobileResume => 'Zusammenfassung';

  @override
  String get mobileRoute => 'Route';

  @override
  String get mobileRunning => 'In Fahrt';

  @override
  String get mobileSaveShareProof => 'Save oder Share Beweis';

  @override
  String get mobileSaveSchedule => 'Speichern Sie den Zeitplan';

  @override
  String get mobileSchedule => 'Zeitplan';

  @override
  String get mobileScheduleSaved => 'Zeitplan gerettet';

  @override
  String get mobileSearchRoutes => 'Routen suchen';

  @override
  String get mobileSearchVehicleDriver =>
      'Suche nach Fahrzeug, Platte oder Fahrer';

  @override
  String get mobileSkipDates => 'Skip-Daten (optional für die';

  @override
  String get mobileSkipDatesRange =>
      'Skip-Datumsangaben müssen innerhalb des Zeitplandatumbereichs sein.';

  @override
  String get mobileStartTime => 'Starten Uhrzeit';

  @override
  String get mobileStarts => 'Starts';

  @override
  String get mobileStatus => 'Status zu';

  @override
  String get mobileSubmittedProofs => 'vorgelegte Beweise';

  @override
  String get mobileAnyTimeDay =>
      'Der Fahrer kann jederzeit am gewählten Tag starten.';

  @override
  String get mobileStartWindowHelp =>
      'Der Fahrer kann innerhalb dieses Zeitfensters starten. Das Ende des Fensters ist nicht die Fertigungszeit der Reise.';

  @override
  String get mobileRequestFailed =>
      'Der Antrag konnte nicht abgeschlossen werden. Bitte erfrischen Sie sich und versuchen Sie es erneut.';

  @override
  String get mobileRouteUnavailable =>
      'Die gespeicherte Route ist für die Planung nicht verfügbar. Erfrischen Sie die Routen und versuchen Sie es erneut.';

  @override
  String get mobileAccountTimeHelp =>
      'Die Reise beginnt zu einer bestimmten Zeit in der Konto-Zeitzone.';

  @override
  String get mobilePdfPreviewFailed =>
      'Diese PDF konnte nicht vorgestellt werden. Verwenden Sie Save oder Share, um es in einer anderen App zu öffnen.';

  @override
  String get mobileImagePreviewFailed =>
      'Dieses Bild konnte nicht vorgeführt werden. Verwenden Sie Save oder Share, um es in einer anderen App zu öffnen.';

  @override
  String get mobileToday => 'Heute';

  @override
  String get mobileTripCreated => 'Trip erstellt';

  @override
  String get mobileTripDetails => 'Trip Details';

  @override
  String get mobileTripRoute => 'Trip Route';

  @override
  String get mobileTripTitle => 'Trip Titel';

  @override
  String get mobileProofShareFailed =>
      'Ich kann diesen Beweis nicht teilen. Bitte versuchen Sie es noch einmal.';

  @override
  String get mobileUnavailableVehicles => 'Nicht verfügbare Fahrzeuge';

  @override
  String get mobileMaxSkipDates => 'Benutzen Sie bei maximal 100 Skip-Daten';

  @override
  String get mobileRemarkLength =>
      'Verwenden Sie maximal 600 Zeichen für die Bemerkung.';

  @override
  String get mobileValidDates =>
      'Geltendes Datum im YYY-MM-DD-Format verwenden';

  @override
  String get mobileVehicleGpsPosition => 'GPS Fahrzeugposition';

  @override
  String get mobileVehicleDriver => 'Fahrzeug und Fahrer';

  @override
  String get mobileVehicleRoute => 'Fahrzeug und Route';

  @override
  String get mobileViewTrip => 'Sehen Sie Trip';

  @override
  String get mobileDatesPerLine => 'YYYY-MM-DD, ein Datum pro Zeile';

  @override
  String get mobileDiscardPlanningHelp =>
      'Ihre nicht gespeicherten Planungsänderungen werden verloren gehen. Die geretteten Routen bleiben verfügbar.';

  @override
  String mobileTimesTimezone(Object timezone) {
    return 'Die Zeit ist $timezone';
  }

  @override
  String mobileStopsCount(Object count) {
    return '$count Stoppungen';
  }

  @override
  String mobileTripsCount(Object count) {
    return '$count Trips';
  }

  @override
  String mobileLoadMoreCount(Object loaded, Object total) {
    return 'Mehr laden ($loaded von $total)';
  }

  @override
  String mobileScheduledDate(Object date) {
    return 'Gesamtzahl: $date';
  }

  @override
  String mobileEndsDate(Object date) {
    return 'Endlich: $date';
  }

  @override
  String mobileNextDate(Object date) {
    return 'Nächster Beitrag: $date';
  }

  @override
  String mobileGpsStatus(Object status) {
    return 'Fahrzeugnummer GPS: $status';
  }

  @override
  String mobileLastPosition(Object date) {
    return 'Letzte Position: $date';
  }

  @override
  String mobileActualDistance(Object distance) {
    return 'Aktuelle Entfernung: $distance km';
  }

  @override
  String mobileTripScore(Object value) {
    return 'Trip-Score von $value';
  }

  @override
  String mobileStopsProgress(Object completed, Object total) {
    return '$completed/$total Stoppungen';
  }

  @override
  String mobileScheduleAction(Object action) {
    return '$action wiederkehrende Zeitplan?';
  }

  @override
  String get dateRangeSelect => 'Datumsbereich auswählen';

  @override
  String get dateRangeChoose => 'Datum wählen Range';

  @override
  String get dateTimeRangeChoose => 'Wählen Sie Datum & Zeitbereich';

  @override
  String get dateRangeFrom => 'Von';

  @override
  String get dateRangeTo => 'Bis';

  @override
  String get dateRangeSelected => 'ausgewählte Reichweite';

  @override
  String get dateRangeStartTime => 'Starten Uhrzeit';

  @override
  String get dateRangeEndTime => 'End Uhrzeit';

  @override
  String get dateRangeSelectStartTime => 'Startzeit auswählen';

  @override
  String get dateRangeSelectEndTime => 'Endzeit auswählen';

  @override
  String get dateRangeInvalidTime =>
      'Die Endzeit muss nach der Startzeit liegen.';

  @override
  String get dateRangeCustom => 'Customer';

  @override
  String get dateRangeLastHour => 'Letzte Stunde';

  @override
  String get dateRangeLast3Hours => 'Letzte 3 Stunden';

  @override
  String get dateRangeLast6Hours => 'Letzte 6 Stunden';

  @override
  String get dateRangeLast12Hours => 'Letzte 12 Stunden';

  @override
  String get dateRangeLast24Hours => 'Letzte 24 Stunden';

  @override
  String get dateRangeToday => 'Heute';

  @override
  String get dateRangeYesterday => 'Gestern';

  @override
  String get dateRangeThisWeek => 'Diese Woche';

  @override
  String get dateRangeLastWeek => 'letzten Woche';

  @override
  String get dateRangeLast7Days => 'Letzte 7 Tage';

  @override
  String get dateRangeLast30Days => 'Letzte 30 Tage';

  @override
  String get apply => 'Anwenden';

  @override
  String get calendarToday => 'Heute';

  @override
  String get calendarPreviousMonth => 'Vorheriger Monat';

  @override
  String get calendarNextMonth => 'Nächster Monat';

  @override
  String get calendarExpiry => 'Ablauf';

  @override
  String get legacyUi869d62ddcd => ' Um den Button zu aktivieren.';

  @override
  String get legacyUi7f4f41c8c3 => '#RRGGBB';

  @override
  String get legacyUi9515360684 => '+ Neues Gerät hinzufügen';

  @override
  String get legacyUi6116c134de => '+ Erstellen eines neuen Plans';

  @override
  String get legacyUic10e9a1c41 => '+ Neuer Benutzer erstellen';

  @override
  String get legacyUi5e9a7040e4 => '2 Zähler';

  @override
  String get legacyUia0483eec37 => '3 Zähler';

  @override
  String get legacyUi3994dbd48e => '6 - 35 Charaktere';

  @override
  String get legacyUi250e268e83 => '7 bis 15 Ziffern';

  @override
  String get legacyUie69a9a5ee9 => '7 Tage Nutzung';

  @override
  String get legacyUib8cee60c75 =>
      'Ein Unterbenutzer kann nur Funktionen und Berichte verwenden, die für Ihr Konto verfügbar sind. Einstellungen und Kontosicherheit bleiben verfügbar.';

  @override
  String get legacyUif0ee13e963 => 'Zugang eingeschränkt';

  @override
  String get legacyUi6e702cb4e0 => 'Konto Status';

  @override
  String get legacyUi6d6eba9279 => 'Konto Zugang';

  @override
  String get legacyUi82cf8a5fc7 => 'Kontoeinstellungen';

  @override
  String get legacyUi9beb96dac8 => 'Anerkennung';

  @override
  String get legacyUibf539b1d10 => 'Acme Logistics Pvt. Ltd.';

  @override
  String get legacyUic3cd636a58 => 'Aktionen';

  @override
  String get legacyUia733b809d2 => 'Aktiv';

  @override
  String get legacyUi15cf579b89 => 'Aktive Dauer';

  @override
  String get legacyUifaa171bc07 => 'aktiv Fahrzeug';

  @override
  String get legacyUibde34d0278 => 'Aktiv Status';

  @override
  String get legacyUi14c5b09cd4 => 'Aktivitätsdetails';

  @override
  String get legacyUifbed23bc25 => 'Aktivitätsprotokolle';

  @override
  String get legacyUie35effbf63 => 'Aktivitätsdatum Range';

  @override
  String get legacyUicbd19b5c39 => 'Schauspieler';

  @override
  String get legacyUi7980ca2475 => 'User Schauspieler';

  @override
  String get legacyUi4ac5084db4 => 'Gerät hinzufügen oder SIM';

  @override
  String get legacyUiaa752d14b8 => 'Fahrer hinzufügen';

  @override
  String get legacyUi224f2486e6 => 'Erstellen Sie Inventory';

  @override
  String get legacyUi1836b111cd => 'Meta Row hinzufügen';

  @override
  String get legacyUi31dd5bb29e => 'Neues Team hinzufügen';

  @override
  String get legacyUi47b2149c9c => 'Plan hinzufügen';

  @override
  String get legacyUic08d1e9d3f => 'Sensor hinzufügen';

  @override
  String get legacyUi12071f1c87 =>
      'Fügen Sie einen neuen Plan hinzu oder ändern Sie Ihre Suche.';

  @override
  String get legacyUic0c181937e => 'Hinzufügen von Attributen';

  @override
  String get legacyUi5367d642e2 => 'Kredit hinzufügen';

  @override
  String get legacyUi1fa55e4562 => 'Metadata Roo hinzufügen';

  @override
  String get legacyUi7be087b7a7 => 'Beweis hinzufügen';

  @override
  String get legacyUib68734c259 => 'hinzugefügt';

  @override
  String get legacyUi41b5f2e6ae => 'Zusätzliche Notizen';

  @override
  String get legacyUid5e920a5cb => 'Adresse Linie';

  @override
  String get legacyUi7748043229 => 'Adresse und Geographie Details.';

  @override
  String get legacyUi4faa35048a => 'Admin Login Anfrage abgeschlossen.';

  @override
  String get legacyUi1eda23758b => 'Administrator';

  @override
  String get legacyUi3df513225f => 'Administrator erstellt wurde.';

  @override
  String get legacyUif981236722 => 'Betroffene Fahrzeuge';

  @override
  String get legacyUib7fb586ff2 => 'Flughafen';

  @override
  String get legacyUi25f8c55de8 => 'Alarmierung';

  @override
  String get legacyUib5faca3a78 => 'Alarmtyp';

  @override
  String get legacyUic03d80790d => 'Alle Admins';

  @override
  String get legacyUi0b313a76be => 'Alle Länder';

  @override
  String get legacyUiffeed47b5a => 'Alle Anbieter';

  @override
  String get legacyUi4745c5dce5 => 'Alle Zeit';

  @override
  String get legacyUieb672cb3ba => 'Alle Typen';

  @override
  String get legacyUib4f25a1426 => 'alle Benutzer';

  @override
  String get legacyUidd9eb32418 => 'alle Fahrzeuge';

  @override
  String get legacyUi060be00f4f => 'Alle Kategorien';

  @override
  String get legacyUi0aaede0bb1 =>
      'Alle Benachrichtigungen sind als gelesen markiert.';

  @override
  String get legacyUi30c8a0fc9c => 'Alle Typen';

  @override
  String get legacyUice832d9b31 => 'alle Benutzer';

  @override
  String get legacyUie512a2f10a => 'Geschichte erlauben';

  @override
  String get legacyUif8f993b052 =>
      'Zugang zur Routenverlaufsgeschichte ermöglichen.';

  @override
  String get legacyUi1ffee134b1 =>
      'Erlauben Sie den Besuchern, sich in einen Demo-Workspace anzumelden.';

  @override
  String get legacyUie5d30dc481 => 'Erlaubter Bereich: 10 – 300';

  @override
  String get legacyUi22786d42cc => 'Höhe';

  @override
  String get legacyUi43dc8532f7 => 'Betrag';

  @override
  String get legacyUi76aa32f207 => 'Betrag *';

  @override
  String get legacyUia01154a861 => 'Betrag überholt';

  @override
  String get legacyUi7d66157b06 =>
      'Der Betrag muss zwischen 0.01 und 9999999.99 liegen';

  @override
  String get legacyUib34440b2cd => 'Betrag überholt';

  @override
  String get legacyUib757c50159 => 'Betrag unterstützt bis zu 2 Dezimalstellen';

  @override
  String get legacyUic8c3ba95bb =>
      'Analytics wird angezeigt, sobald Zahlungen verfügbar sind.';

  @override
  String get legacyUif6c665f4fe =>
      'Analytics wird angezeigt, sobald Transaktionen verfügbar sind.';

  @override
  String get legacyUi6b2a78a8f7 => 'Anwenden Filter';

  @override
  String get legacyUi2444928438 => 'Zuweisung';

  @override
  String get legacyUi561f6317fe => 'Zustellungsfahrer';

  @override
  String get legacyUi3d2183f9ae => 'Zuweisung ausgewählt';

  @override
  String get legacyUi5e97289597 => 'Benutzer zugeordnet';

  @override
  String get legacyUib8db201262 => 'Fahrzeug zuweisen';

  @override
  String get legacyUi20b5675c39 => 'Zuweisung von Fahrzeugen';

  @override
  String get legacyUic403a13c66 =>
      'Zuweisen Sie einem oder mehreren Fahrzeugen diesen Sub-Benutzer.';

  @override
  String get legacyUie12261bf18 => 'Benutzer diesem Fahrer zugeordnen.';

  @override
  String get legacyUi41c90cdeef => 'Benutzer zu diesem Fahrzeug zuweisen.';

  @override
  String get legacyUi32265d6dad =>
      'Zuweisen von Fahrzeugen zur Konfiguration grundlegender Benachrichtigungen.';

  @override
  String get legacyUi117326ffd2 =>
      'Zuweisen von Fahrzeugen zur Konfiguration von Dauermeldungen.';

  @override
  String get legacyUi74dfd6593f =>
      'Zuweisen von Fahrzeugen, um Geofence-Benachrichtigungen zu konfigurieren.';

  @override
  String get legacyUi8c6586176a =>
      'Zuweisen von Fahrzeugen zur Konfiguration von Übergeschwindigkeitsbenachrichtigungen.';

  @override
  String get legacyUi086854873d =>
      'Zuweisen von Fahrzeugen, um Routenbenachrichtigungen zu konfigurieren.';

  @override
  String get legacyUie24e824b68 => 'Zugewiesen';

  @override
  String get legacyUie94ba984c3 => 'zugewiesen Fahrzeuge';

  @override
  String get legacyUie55df441e8 => 'Zuweisung';

  @override
  String get legacyUi0c686b74d7 =>
      'Mindestens 5 Charaktere. Änderungen werden auditiert.';

  @override
  String get legacyUi1afff0157c => 'Attachment';

  @override
  String get legacyUi0c431f4969 => 'Datei hinzufügen';

  @override
  String get legacyUi137135dbf6 => 'Dateien anhängen';

  @override
  String get legacyUi2286866966 => 'URL ist nicht verfügbar.';

  @override
  String get legacyUib6b6277691 => 'Der Anschlussweg ist nicht verfügbar.';

  @override
  String get legacyUi1b30607d41 => 'Attribute-Tasten müssen einzigartig sein.';

  @override
  String get legacyUia6652617f2 => 'Attribute';

  @override
  String get legacyUi7c62a14244 => 'verfügbar';

  @override
  String get legacyUicdc93143c6 => 'Avg';

  @override
  String get legacyUib1ff8731de => 'Avg Geschwindigkeit';

  @override
  String get legacyUi3e6e9b59e4 => 'Backend Token';

  @override
  String get legacyUib15950ccc9 => 'Backend Token';

  @override
  String get legacyUief5c48114b => 'Backend überprüft';

  @override
  String get legacyUidd96994d01 => 'Backup';

  @override
  String get legacyUi775fe0e609 => 'Backup / Datenerhaltung';

  @override
  String get legacyUi17ef50d8f8 => 'Banküberweisung';

  @override
  String get legacyUi1007a1a728 => 'Bank ref / UTR / Transaktions-ID';

  @override
  String get legacyUi5be1ae92e8 => 'Banküberweisung / UTR / Transaktion ref';

  @override
  String get legacyUi6b57349e97 => 'URL Standorte';

  @override
  String get legacyUiaa2c96dacf => 'Grundlagen';

  @override
  String get legacyUic73c27be48 =>
      'Grundlegende Konto-Kreditierungen für Fahrer Login.';

  @override
  String get legacyUi904d23cb6a => 'Grundkennzeichnung für das neue Fahrzeug.';

  @override
  String get legacyUi99613c74ce => 'Gesperrt';

  @override
  String get legacyUi584522b903 => 'Marke und Kontaktdetails';

  @override
  String get legacyUibfc8921ede => 'Brand Farbe';

  @override
  String get legacyUi54a2cf5e63 => 'Browser';

  @override
  String get legacyUi73e0b16797 =>
      'Browser Tab Icon. ICO, PNG oder SVG. Max 2 MB.';

  @override
  String get legacyUicfadbd7a57 => 'durch';

  @override
  String get legacyUi42878ce3fa => 'CPU Verwendung';

  @override
  String get legacyUi37efa8a990 => 'Kaffee';

  @override
  String get legacyUi26b937c51d => 'Widerrufsantrag auf Erneuerung?';

  @override
  String get legacyUi84837a2168 => 'Antrag abbrechen';

  @override
  String get legacyUi2738a0a1db =>
      'Es ist nicht möglich, Befehle ohne Fahrzeugdetails zu laden.';

  @override
  String get legacyUi4d4ce73b15 => 'Karte';

  @override
  String get legacyUi758ec54e43 => 'Cash ist';

  @override
  String get legacyUi6ccb60071b => 'Kategorien';

  @override
  String get legacyUi49289db43e => 'Passwort ändern';

  @override
  String get legacyUi6fc0529f2d => 'Status ändern';

  @override
  String get legacyUica5df1dad1 => 'Datum Zeitbereich wählen';

  @override
  String get legacyUid2174d8075 => 'Wählen Sie Replay Range';

  @override
  String get legacyUi66542fe55c =>
      'Wählen Sie einen Plan, das Datum der Registrierung und den Grund von 5–500 Zeichen.';

  @override
  String get legacyUi7db804aa37 =>
      'Wählen Sie Fahrzeuge, Ablauf und Optionen für die Freigabe aus.';

  @override
  String get legacyUi037c5eba86 => 'Stadt (optional)';

  @override
  String get legacyUief153831d1 => 'Stadt ist erforderlich';

  @override
  String get legacyUi8da6bb0466 => 'Reinigung abgeschlossen';

  @override
  String get legacyUi381c4bf1d4 => 'Klare Filter';

  @override
  String get legacyUicdb64ef80e => 'Klarer Datumsbereich';

  @override
  String get legacyUid3c69afc35 => 'Klare Daten';

  @override
  String get legacyUi1bf7452cd6 => 'Klarer Expiration';

  @override
  String get legacyUi40b66a41b8 => 'Klarer Ablaufdatum';

  @override
  String get legacyUi92e60a4db3 => 'Löschen Wiedergabe';

  @override
  String get legacyUi53dde4f2c0 =>
      'Kundenumsätze werden nach der Aufzeichnung von Zahlungen angezeigt.';

  @override
  String get legacyUide4e7f6fad => 'Schließung Schloss';

  @override
  String get legacyUi3dc631324c => 'Nahe Karte';

  @override
  String get legacyUid75dc68bbd => 'Cluster';

  @override
  String get legacyUiadac69379a => 'Code zu';

  @override
  String get legacyUiea6ac41a6a => 'Code ist erforderlich.';

  @override
  String get legacyUi5b0f7590d0 => 'gesammelt';

  @override
  String get legacyUi8901895fb1 => 'Befehl';

  @override
  String get legacyUif7e08456d0 => 'Befehlsdetalye';

  @override
  String get legacyUi6c4cb3de03 => 'Text Befehl';

  @override
  String get legacyUibfed234d46 => 'Befehl nicht verfügbar';

  @override
  String get legacyUi45e5f3f72e => 'Befehls';

  @override
  String get legacyUi7a1994999d => 'Firma';

  @override
  String get legacyUi8599f5cc48 => 'Firmenname';

  @override
  String get legacyUi1e5f7dc45c => 'Firmenname';

  @override
  String get legacyUib55887f633 => 'Unternehmen aktualisiert';

  @override
  String get legacyUi657063c67c => 'Unternehmen aktualisiert werden.';

  @override
  String get legacyUif1ab0a6f4e => 'Vollständig manuell';

  @override
  String get legacyUif14ebb39ce => 'Konfigurationsversion';

  @override
  String get legacyUi755bea99c0 => 'Konfiguration aktualisiert werden.';

  @override
  String get legacyUic69463a5a9 =>
      'Konfigurieren Sie die ausgehende Mail-Zustellung.';

  @override
  String get legacyUic2d404cb7b => 'Passwort bestätigen';

  @override
  String get legacyUiea3723a45c => 'Bestätigen Sie erhöhte Zugang';

  @override
  String get legacyUi4a7c565d4c => 'Passwort bestätigen';

  @override
  String get legacyUi5febc18b54 => 'Zahlung bestätigen';

  @override
  String get legacyUi05a7fffae1 => 'Bestätigung der Zahlung erhalten';

  @override
  String get legacyUi90d96c7cec => 'Bestätigungswort';

  @override
  String get legacyUic2f9b7b489 => 'verbunden';

  @override
  String get legacyUib37456c453 => 'Kontakt zu';

  @override
  String get legacyUicc11b3a28f => 'Kontext';

  @override
  String get legacyUi3cf29aa7f5 => 'Kontinuierliche Idle';

  @override
  String get legacyUic352b92e1f => 'Kontinuierliches Laufen';

  @override
  String get legacyUi347d3dbf17 => 'Kontinuierliche Stopp';

  @override
  String get legacyUi49fdb038f4 =>
      'Kontrollieren Sie, was die Zuschauer sehen können.';

  @override
  String get legacyUi02c6c04dec => 'Kopie KML';

  @override
  String get legacyUi44fe06869f => 'Kopieren Header';

  @override
  String get legacyUi3a9d77c901 => 'nicht geöffnet URL';

  @override
  String get legacyUi0c09a7eccc => 'Kann nicht öffnen Anschluss.';

  @override
  String get legacyUif2344997aa => 'Kann das Dokument nicht öffnen.';

  @override
  String get legacyUi2209ab63ce => 'Ich konnte die Datei nicht öffnen.';

  @override
  String get legacyUi5905ce4109 =>
      'Ich konnte die Datei nicht öffnen. Link kopiert werden.';

  @override
  String get legacyUi9b09f53bdd => 'Link nicht öffnen kann.';

  @override
  String get legacyUi72be0e8616 => 'Kann nicht die Datei abholen';

  @override
  String get legacyUi76e835f8c3 => 'Kann nicht die Datei abholen.';

  @override
  String get legacyUiaef46d6729 => 'Kann die ausgewählte Datei nicht lesen';

  @override
  String get legacyUi280c98ccef => 'Land Filter';

  @override
  String get legacyUi1c9a9315c9 => 'Land ist erforderlich';

  @override
  String get legacyUid82b56cad9 => 'Kurs';

  @override
  String get legacyUi6e157c5da4 => 'Erstellen';

  @override
  String get legacyUi318d1da4e0 => 'Erstellen von Admin';

  @override
  String get legacyUi0a62dd4d37 => 'Fahrer erstellen';

  @override
  String get legacyUie3429ab78d => 'Erstellen Sie Geofence';

  @override
  String get legacyUidb7c457634 => 'Erstellen POI';

  @override
  String get legacyUicdd060d443 => 'Erstellen Sie einen Preisplan';

  @override
  String get legacyUi5d16c5ffd7 => 'Sub Benutzer erstellen';

  @override
  String get legacyUiafe9a7ae15 => 'Tickets erstellen';

  @override
  String get legacyUib25c91fe61 => 'Benutzer erstellen';

  @override
  String get legacyUi705b0946b2 => 'Fahrzeug erstellen';

  @override
  String get legacyUi22a6b9d964 =>
      'Erstellen Sie ein Dashboard aus der Web-Anwendung, um es hier anzuzeigen.';

  @override
  String get legacyUi769479a4d5 =>
      'Erstellen Sie einen öffentlichen Track-Link, um Live-Fahrzeugverfolgung zu teilen.';

  @override
  String get legacyUi50aab1f7b5 =>
      'Erstellen Sie einen Sensor für dieses Fahrzeug.';

  @override
  String get legacyUi0d2cd08b59 => 'Erstellen von Administrator';

  @override
  String get legacyUi6f876ff9c0 =>
      'Erstellen Sie mindestens ein Element, bevor Sie exportieren.';

  @override
  String get legacyUic42adee4d7 =>
      'Erstellen eines Geräts, ohne dieses Formular zu verlassen';

  @override
  String get legacyUiaba922c9b5 => 'Fahrer erstellen';

  @override
  String get legacyUi6efd8652f4 =>
      'Erstellen von Fahrern, verwalten zugewiesene Fahrzeuge, Dokumente und Fahreraktivitäten.';

  @override
  String get legacyUiba98384ac3 =>
      'Erstellen von Geofencen, um Geofencen-Benachrichtigungen zu konfigurieren.';

  @override
  String get legacyUif7b868f7d4 =>
      'Erstellen Sie Interessenspunkte mit Kategorie, Ikonen, Farben und Toleranzradius.';

  @override
  String get legacyUie42ed33e33 =>
      'Erstellen Sie einen Preisplan, ohne dieses Formular zu verlassen';

  @override
  String get legacyUie40f966076 =>
      'Erstellen Sie Routen manuell oder von Quelle und Ziel, wo unterstützt.';

  @override
  String get legacyUi567e040ce2 =>
      'Erstellen von Routen, um Benachrichtigungen über Routenausweichungen zu konfigurieren.';

  @override
  String get legacyUica09bbf34d =>
      'Erstellen Sie Subbenutzer und steuern Sie, zu welchen Fahrzeugen sie Zugriff haben.';

  @override
  String get legacyUi3afcbed7e6 => 'Tickets erstellen';

  @override
  String get legacyUibdbcfa0af0 => 'Benutzer erstellen';

  @override
  String get legacyUie7358de58e =>
      'Benutzer erstellen, ohne dieses Fahrzeugformular zu verlassen';

  @override
  String get legacyUi505a950fbb => 'Fahrzeug erstellen';

  @override
  String get legacyUi1ef0c932b3 =>
      'Erstellen Sie Ihren ersten Treiber, um Aufgaben zu starten.';

  @override
  String get legacyUi7d3ca14313 =>
      'Erstellen Sie Ihre erste Geofence, um operative Grenzen zu definieren.';

  @override
  String get legacyUi60a39e1fde =>
      'Erstellen Sie Ihren ersten Platz, um die operativen Punkte zu verfolgen.';

  @override
  String get legacyUi4fbf4f09cd =>
      'Erstellen Sie Ihren ersten Subbenutzer, um ausgewählte Zugriffe zu teilen.';

  @override
  String get legacyUiaccf40c89b => 'Erstellt';

  @override
  String get legacyUia5682ef199 => 'Erstellt ';

  @override
  String get legacyUi5db1542e68 => 'Erstellt am';

  @override
  String get legacyUif1c69716be => 'Erstellt am';

  @override
  String get legacyUidd097a2297 => 'Anmeldedaten';

  @override
  String get legacyUi9f58b9e39b =>
      'Die Credentials, die der Administrator benutzt, um sich bei OpenVTS anzuschließen.';

  @override
  String get legacyUiec535bab6f =>
      'Die Benutzer-Aufzeichnungen werden verwendet, um sich zu registrieren OpenVTS.';

  @override
  String get legacyUi8a45d339a6 => 'Kredit';

  @override
  String get legacyUic3dc6e3ef9 =>
      'Kredit, Zahlung oder Rechnungsupdates werden hier angezeigt.';

  @override
  String get legacyUibfac50d642 => 'Guthaben';

  @override
  String get legacyUie070de2244 => 'Währung';

  @override
  String get legacyUiea4b114ac6 => 'Derzeitiger Staat';

  @override
  String get legacyUieeed986410 => 'Aktuelle Kredite';

  @override
  String get legacyUibe1ac4e322 => 'Derzeitige Schritte';

  @override
  String get legacyUi9c378938cd => 'Custom Kommando';

  @override
  String get legacyUi28be3fd018 => 'Custom Domain';

  @override
  String get legacyUif130609dfc => 'Custom Bereich';

  @override
  String get legacyUia9d9e61bf2 => 'Custom Kategorie (z. B. „Verkäufer“)';

  @override
  String get legacyUi0354c8896b => 'Custom Domain';

  @override
  String get legacyUi3a55eba66f => 'Custom Domain und Brand Color.';

  @override
  String get legacyUi9f1d0368da => 'Kunden Expiration';

  @override
  String get legacyUi1588fe44aa => 'Kundenlaufdatum';

  @override
  String get legacyUib13a49701d => 'Kundenanfrage Erneuerung';

  @override
  String get legacyUi0c919bd08d => 'Kundenservice läuft aus';

  @override
  String get legacyUidce04fd315 => 'Custom…';

  @override
  String get legacyUi118de3988f => 'Cutoff abschneiden';

  @override
  String get legacyUi5c487cb2d8 =>
      'Tägliche Einnahmepunkte sind für diesen Bereich nicht verfügbar.';

  @override
  String get legacyUi99c0019cc6 => 'Dunkel Logo';

  @override
  String get legacyUia167278399 => 'Dark Logo aktualisiert';

  @override
  String get legacyUi2b197ef6be =>
      'Datenbank- und Live-Telemetrie-Logs werden hier angezeigt.';

  @override
  String get legacyUi6bb4b674b3 => 'Datumsbereich';

  @override
  String get legacyUie3d06ca6a1 => 'Datum Zeitbereich';

  @override
  String get legacyUic65ea4ae01 => 'Datumsbereich';

  @override
  String get legacyUi853aab7f56 => 'Datum / Zeit';

  @override
  String get legacyUi842b7b5d71 => 'Dates';

  @override
  String get legacyUi987b9ced08 => 'Tag';

  @override
  String get legacyUi82c29dd5fa => 'Tag / Nacht Vergleich';

  @override
  String get legacyUibfb1ba6e3e => 'Tag / Nacht Range';

  @override
  String get legacyUicf558941e0 => 'Schulden';

  @override
  String get legacyUibb3cec5175 => 'Deduct Credits abgeben';

  @override
  String get legacyUi6bccca646f => 'abgezogen';

  @override
  String get legacyUi1dcab135ef => 'Dämmerung';

  @override
  String get legacyUi15462a4954 => 'Duplicate Events abschalten';

  @override
  String get legacyUi6184deb041 => 'Default Plan';

  @override
  String get legacyUiee1b9a9f23 => 'Konto löschen';

  @override
  String get legacyUie81c14c990 => 'Fahrer löschen';

  @override
  String get legacyUi749f8e14e3 => 'Sub Benutzer löschen';

  @override
  String get legacyUi0a0a90f6c5 => 'Benutzer löschen?';

  @override
  String get legacyUi4bcd1233a1 => 'Veröffentlichen admin';

  @override
  String get legacyUi6fd38c1fb9 => 'Entfernen Administrator';

  @override
  String get legacyUie8df0b7902 => 'Dokument löschen?';

  @override
  String get legacyUi4ecae3e148 => 'Dokument löschen?';

  @override
  String get legacyUid1571af327 => 'Fahrerkonto löschen';

  @override
  String get legacyUia34ada32da => 'Sensor abschalten';

  @override
  String get legacyUi1ce5593800 => 'Dieses Dokument löschen?';

  @override
  String get legacyUi6a58093cab => 'Track Link löschen';

  @override
  String get legacyUi9afe6c7b95 => 'Benutzer löschen?';

  @override
  String get legacyUif7ff7065a9 => 'Fahrzeug löschen';

  @override
  String get legacyUi441bda6cd8 => 'Entfernt';

  @override
  String get legacyUif7c094a571 => 'Vernichtete Räder';

  @override
  String get legacyUic6bdaac949 => 'Delhi zu';

  @override
  String get legacyUibc4f986ecb => 'Lieferungen';

  @override
  String get legacyUi921a6f6b55 => 'Lieferung Logs';

  @override
  String get legacyUib2c4e6cb46 => 'Demo Login';

  @override
  String get legacyUi4675a25777 => 'Demo Login';

  @override
  String get legacyUi59013d16af =>
      'Beschreiben Sie die Anfrage oder das Problem';

  @override
  String get legacyUi55f8ebc805 => 'Beschreibung';

  @override
  String get legacyUi388de6fa3a => 'Beschreibung (optional)';

  @override
  String get legacyUi763630a9ce => 'Beschreibung ist erforderlich.';

  @override
  String get legacyUi8a96cce5e5 =>
      'Die Beschreibung muss mindestens einen Buchstaben oder eine Zahl enthalten.';

  @override
  String get legacyUidc3decbb93 => 'Details';

  @override
  String get legacyUia5a74a6df0 => 'Gerät';

  @override
  String get legacyUid69ba8a9eb => 'Geräte + SIM';

  @override
  String get legacyUic587837fda => 'Geräte IMEI';

  @override
  String get legacyUif59a7a21bb => 'Geräte installieren';

  @override
  String get legacyUi219288726d => 'Nur auf diesem Gerät';

  @override
  String get legacyUi554dd558bd => 'Geräte Zusammenfassung';

  @override
  String get legacyUi20d5df8b4a => 'Gerätetyp';

  @override
  String get legacyUi30de920ef1 => 'Gerät erstellt und ausgewählt';

  @override
  String get legacyUi3c47b57c83 => 'Gerät Antwort';

  @override
  String get legacyUi6d2870160a => 'Gerätezeit';

  @override
  String get legacyUi21fe5a18d0 => 'Gerät aktualisiert.';

  @override
  String get legacyUidf485c8713 => 'Geräte';

  @override
  String get legacyUibb73469225 => 'Deaktivieren, ohne den Link zu löschen.';

  @override
  String get legacyUid3e4b30e10 => 'Entfernung & Refresh';

  @override
  String get legacyUi427dc4f0cd => 'Neuer Administrator entlassen?';

  @override
  String get legacyUid1b8679c63 => 'Neuer Nutzer abschalten?';

  @override
  String get legacyUi6012a2d760 => 'Neues Fahrzeug absetzen?';

  @override
  String get legacyUifb0a3e6787 => 'Disk Nutzung';

  @override
  String get legacyUi70afe9eff3 => 'Ablehnung';

  @override
  String get legacyUi515aa7ad86 =>
      'Zeige den zugewiesenen geofence-kontext an.';

  @override
  String get legacyUi37bbdde1a6 => 'Geofence Grenzen auf der Karte anzeigen';

  @override
  String get legacyUi2eebf5225a => 'Zeige gespeicherte Routen auf der Karte';

  @override
  String get legacyUifb71a3779e => 'Entfernungsmultiplikator';

  @override
  String get legacyUib3262ecb53 => 'Abstandsvariation';

  @override
  String get legacyUiac3f0eb0ea => 'Entfernung / Stunden';

  @override
  String get legacyUi2c21f68832 => 'Dokumenttyp';

  @override
  String get legacyUi7615530d7a => 'URL ist nicht verfügbar.';

  @override
  String get legacyUi6dad05c10e => 'Dokumenten Aktionen';

  @override
  String get legacyUibd9a0f027e => 'Dokument gelöscht.';

  @override
  String get legacyUi3859bdaa8c => 'Titel des Dokuments';

  @override
  String get legacyUi300b6ef0cd => 'Dokumenttyp';

  @override
  String get legacyUi9b10914d8b => 'Domäne';

  @override
  String get legacyUifb349182fc => 'Domain & Farbe';

  @override
  String get legacyUi8b58eea04e => 'Domain und Brandfarbe gespeichert';

  @override
  String get legacyUi0ec2ae5cda => 'Domain, Logos, Favicon und Markenfarbe.';

  @override
  String get legacyUibfa50c7a38 => 'Draw';

  @override
  String get legacyUi2e617aeb36 =>
      'Zeichnen Sie Kreise, Polygone, Rechtecke und Liniengrenzen auf der Karte.';

  @override
  String get legacyUid952b9d3da =>
      'Zeichnen Sie Ihren ersten Routenkorridor, um zu starten Tracking.';

  @override
  String get legacyUi0ecf1d5bc0 => 'Driving';

  @override
  String get legacyUi845a6bd3ab => 'Fahrerprofil';

  @override
  String get legacyUi450d68e4fe => 'Fahrer Aktionen';

  @override
  String get legacyUid1ba6aea38 => 'Fahrer eingestellt werden.';

  @override
  String get legacyUifbaa386fbc =>
      'Fahrer-Aufgabe und Profilaktivität werden hier angezeigt.';

  @override
  String get legacyUi017bb97653 => 'Fahrer erstellt werden.';

  @override
  String get legacyUif8acdd5348 =>
      'Treiber-Erstellung oder Treiber-Updates werden hier angezeigt.';

  @override
  String get legacyUib057fefdc2 => 'Fahrer gelöscht.';

  @override
  String get legacyUi63a7342acd => 'Fahrer Name';

  @override
  String get legacyUi8d30cc59a1 => 'Fahrer ohne Zuschlag.';

  @override
  String get legacyUia010b0a25f => 'Fahrer aktualisiert';

  @override
  String get legacyUifdd68e9960 => 'Fahrer Arbeitsplatz';

  @override
  String get legacyUi3d14659ca9 => 'Dürre-Run';

  @override
  String get legacyUi87bd16c150 => 'Dry-run abgeschlossen';

  @override
  String get legacyUi91310be76f => 'Dubai zu';

  @override
  String get legacyUi1370004da7 => 'Dauer';

  @override
  String get legacyUia051787af6 => 'Jede Anlage muss 5 MB oder kleiner sein.';

  @override
  String get legacyUi9bb58b2d1b => 'Ost';

  @override
  String get legacyUi7de491bedc => 'Edit Gesellschaft';

  @override
  String get legacyUi5b7faa9d61 => 'Edit Geräte';

  @override
  String get legacyUicf5ddc10b3 => 'Fahrer bearbeiten';

  @override
  String get legacyUi13a7a7c3a7 => 'Edit Plan';

  @override
  String get legacyUicd280a41f7 => 'Profil bearbeiten';

  @override
  String get legacyUi19d57bd021 => 'Edit SIM';

  @override
  String get legacyUi4a0fe224b9 => 'Edit Sensor';

  @override
  String get legacyUic8e262db5b => 'Sub Benutzer bearbeiten';

  @override
  String get legacyUi38a1cb0f89 => 'Edit Team Mitglied';

  @override
  String get legacyUi0e457253ad => 'Benutzer bearbeiten';

  @override
  String get legacyUib213eb6d7b => 'Edit Fahrzeug';

  @override
  String get legacyUid03750ccbf => 'Edit Gesellschaft';

  @override
  String get legacyUi15141eab3a => 'Profil bearbeiten';

  @override
  String get legacyUi84add5b295 => 'E-Mail';

  @override
  String get legacyUi5c10b588a9 => 'E-Mail (optional)';

  @override
  String get legacyUi094f6a5934 => 'E-Mail oder Benutzername';

  @override
  String get legacyUi79d1feaf62 => 'E-Mail Status';

  @override
  String get legacyUia674e88b73 => 'E-Mail Überprüfung';

  @override
  String get legacyUic1feb155ec => 'Demo Login aktivieren';

  @override
  String get legacyUi7cf7a0d02a => 'Öffentliche Signatur ermöglichen';

  @override
  String get legacyUif6321257f1 => 'Aktivieren Sie diesen öffentlichen Link.';

  @override
  String get legacyUid093b28018 => 'Aktivieren / Erfrischen';

  @override
  String get legacyUi0af149c2ed => 'Verschlüsselung';

  @override
  String get legacyUic1f65ddb75 => 'Motorisch';

  @override
  String get legacyUi49dda3d71a => 'Motorstunden';

  @override
  String get legacyUi4c9c7856d1 => '6 Ziffern Code eingeben';

  @override
  String get legacyUibc96ad8350 =>
      'Geben Sie einen Dezimalbetrag mit maximal 2 Dezimalstellen ein';

  @override
  String get legacyUib0e59c93d7 => 'Geben Sie einen gültigen Betrag ein.';

  @override
  String get legacyUi6d59e6aee7 =>
      'Geben Sie eine Überrunde-Rozität von 5–500 Zeichen ein';

  @override
  String get legacyUi571c7347b7 =>
      'Geben Sie einen Überride-Grund von 5–500 Zeichen ein.';

  @override
  String get legacyUi18b809c9fb => 'Eingeben Sie den Befehlstext';

  @override
  String get legacyUid5cd51c7b9 => 'Geben Sie den Kreditbetrag ein';

  @override
  String get legacyUibe7572b6c5 => 'Eingang zu einem Staat oder Territorium';

  @override
  String get legacyUid148321ad7 => 'Geben Sie den 6-stelligen Code ein';

  @override
  String get legacyUi0d639c50f1 =>
      'Geben Sie den 6-stelligen Code ein, den wir Ihnen gesendet haben';

  @override
  String get legacyUi6d1e849865 =>
      'Geben Sie die OTP an Ihren registrierten Kontakt gesendet.';

  @override
  String get legacyUied634c4edc =>
      'Geben Sie die E-Mail-Adresse oder den Benutzernamen ein, der zum Anmelden verwendet wurde. Wenn das Konto vorhanden ist, senden wir Ihnen einen zeitlich begrenzten Reset-Link.';

  @override
  String get legacyUi1378167d52 => 'Geben Sie Ihr Passwort ein';

  @override
  String get legacyUib6334ab817 =>
      'Geben Sie Ihren Benutzernamen oder Ihre E-Mail ein';

  @override
  String get legacyUic7fb317725 => 'Entität';

  @override
  String get legacyUi04d694e298 => 'Entity ID';

  @override
  String get legacyUi948542c1d6 => 'Fehler / Kritisch';

  @override
  String get legacyUic250d77524 => 'Veranstaltung Details';

  @override
  String get legacyUi894b1c749d => 'Veranstaltung ID';

  @override
  String get legacyUif8e451a5d0 => 'Veranstaltungen nicht verfügbar';

  @override
  String get legacyUief09596668 => 'Demo abgeben';

  @override
  String get legacyUia689a999a5 => 'Expired';

  @override
  String get legacyUib98d67213b => 'Expirieren';

  @override
  String get legacyUi57fe01159c => 'Ablaufdatum (optional)';

  @override
  String get legacyUi1275b51587 => 'Ablaufdatum / Zeit';

  @override
  String get legacyUi6b440cd506 => 'Ablauf Datum';

  @override
  String get legacyUic9f6710324 => 'Expiry muss in Zukunft sein.';

  @override
  String get legacyUif3e4fadb9e => 'Exportieren';

  @override
  String get legacyUi416a52a386 => 'Exportieren KML';

  @override
  String get legacyUi09b28aeb8d => 'FCM Token';

  @override
  String get legacyUic2bf1a9df5 => 'FCM Token letzte 10';

  @override
  String get legacyUi82da67b211 => 'Facebook ist';

  @override
  String get legacyUi09fef5d8d9 => 'Fehlgeschlagen';

  @override
  String get legacyUid68666787d => 'Versäumte Tische';

  @override
  String get legacyUi706b9a59b6 => 'Städte nicht geladen';

  @override
  String get legacyUi6eb9516fdf => 'Länder nicht beladen';

  @override
  String get legacyUi4bc4b2e555 => '- nicht geladen Details';

  @override
  String get legacyUia7bc426a05 =>
      'Es ist nicht möglich, die vollständigen Fahrzeugdetails zu laden.';

  @override
  String get legacyUia17267ffa7 => 'Nicht geladen, Staaten zu belasten';

  @override
  String get legacyUi6bb1f1d9fb => 'Fehler beim Status aktualisieren';

  @override
  String get legacyUi1656649117 => 'Scheitern';

  @override
  String get legacyUib7ef43c84d => 'Fehler Code';

  @override
  String get legacyUi41510b1b21 => 'Misserfolg Nachricht';

  @override
  String get legacyUi8db6a2f1d3 => 'schnell';

  @override
  String get legacyUiadc7ac2ae5 => 'schneller';

  @override
  String get legacyUib0f47aaf77 => 'Favicon';

  @override
  String get legacyUi7d9baea15f => 'Favicon aktualisiert';

  @override
  String get legacyUi2c3cafa4db => 'Datei';

  @override
  String get legacyUi55fee60744 => 'Datei URL ist nicht verfügbar.';

  @override
  String get legacyUif76f22f075 => 'Die Datei überschreitet die 10 MB-Grenze.';

  @override
  String get legacyUi7e184124be => 'Datei ist erforderlich.';

  @override
  String get legacyUi36f2202687 => 'Die Datei muss 10 MB oder kleiner sein.';

  @override
  String get legacyUi937fd74b36 => 'Filter SIM Karten';

  @override
  String get legacyUi15db08d15e => 'Filteraktivitätslogs';

  @override
  String get legacyUi582198fab2 => 'Filter Administratoren';

  @override
  String get legacyUi9911a4c0ed => 'Filtergeräte';

  @override
  String get legacyUi6a7fe2dc2c => 'Filterfahrer';

  @override
  String get legacyUi5439ccf95d => 'Filter für Geofenz';

  @override
  String get legacyUif1fe9835a2 => 'Filterteam';

  @override
  String get legacyUi8cfc14a859 => 'Filter Benutzer';

  @override
  String get legacyUia9d1432d0d => 'Filterfahrzeuge';

  @override
  String get legacyUiaa234fb61d => 'Feuerbase';

  @override
  String get legacyUib15839eae8 => 'Firebase initialisiert';

  @override
  String get legacyUi916a78d701 => 'Erstmalig';

  @override
  String get legacyUic617ebad3b =>
      'Beheben von Validierungsproblemen vor dem Testen';

  @override
  String get legacyUi4d4e9621c4 => 'Flottenstatus';

  @override
  String get legacyUi1cc8d18151 => 'Passwort vergessen?';

  @override
  String get legacyUibaa0e2872d => 'Kostenlose Signup Credits';

  @override
  String get legacyUi236ddee138 => 'von Admin';

  @override
  String get legacyUi19fe826cc8 => 'aus Email';

  @override
  String get legacyUi64346b483c => 'Vollständiger Name';

  @override
  String get legacyUi9f8ce19bf4 => 'Vollständige Adresse';

  @override
  String get legacyUieeb692087d => 'Vollständiger Name';

  @override
  String get legacyUifcee5b52cc => 'GMT Offset';

  @override
  String get legacyUi590df4df1f =>
      'GMT Offset muss das Format +05:30 verwenden.';

  @override
  String get legacyUi0933ed5657 => 'GPS Modell';

  @override
  String get legacyUicbb0014411 => 'Gasstation zu';

  @override
  String get legacyUifc45f9b7a9 => 'Generieren';

  @override
  String get legacyUi549f31c53e => 'Generieren Sie Route';

  @override
  String get legacyUidfde035f40 => 'Geocodierung';

  @override
  String get legacyUi5cdf1dbd7e => 'GeoFenzen';

  @override
  String get legacyUic09b487feb => 'Gehen Sie Replay';

  @override
  String get legacyUi5442e2b64f => 'GitHub';

  @override
  String get legacyUi1efbf15894 =>
      'Gruppen Sie nahe gelegene Fahrzeuge in Clustern mit niedrigem Zoom';

  @override
  String get legacyUiac69db7d02 => 'Wachstum Chart';

  @override
  String get legacyUibc4359231d => 'Gymnastika';

  @override
  String get legacyUifa8a6b01e3 => 'Header kopiert';

  @override
  String get legacyUi071c1366b0 => 'Höhere Präzision verwendet mehr Lookups.';

  @override
  String get legacyUi90ccd64974 => 'Verlauf';

  @override
  String get legacyUic3669ffe53 =>
      'Die Geschichte braucht ein Fahrzeug mit einer IMEI von Live-Telemetrie.';

  @override
  String get legacyUi8d4a22ea2b =>
      'Die historischen Werte sind nicht numerisch.';

  @override
  String get legacyUidbb927867e => 'Krankenhaus';

  @override
  String get legacyUi3960ec4ca5 => 'Gastgeber';

  @override
  String get legacyUiadd03be31a => 'Host, Port und Verschlüsselung.';

  @override
  String get legacyUi9c4ba7d047 => 'Hotel ist';

  @override
  String get legacyUi1e3beed01c =>
      'Wie lange werden historische Daten vor dem Reinigen gespeichert?';

  @override
  String get legacyUi2635a51635 =>
      'Wie der Administrator auf der Plattform identifiziert wird.';

  @override
  String get legacyUi0f053057ee =>
      'Wie der Nutzer auf der Plattform identifiziert wird.';

  @override
  String get legacyUi077f5f9dad => 'Ich habe bereits einen Reset Link';

  @override
  String get legacyUibff7cfa991 => 'ICCID (Optional zu wählen)';

  @override
  String get legacyUidc7458a51a =>
      'IMEI ist erforderlich, um Telemetrie-Logs zu laden.';

  @override
  String get legacyUif4c88fb92e =>
      'IMEI ist erforderlich, um Fahrzeugereignisse zu laden.';

  @override
  String get legacyUi7e77081c51 =>
      'IMEI ist erforderlich, um Befehle zu senden.';

  @override
  String get legacyUif44426c787 =>
      'IMEI ist für dieses Fahrzeug nicht verfügbar. Zeige nur die Live-Karte Zusammenfassung.';

  @override
  String get legacyUi8a4b9cf4a9 => 'IMEI Vermisst';

  @override
  String get legacyUi11da2cb7f0 => 'IMSI (optional zu wählen)';

  @override
  String get legacyUi716f63b96e => 'Symbol';

  @override
  String get legacyUi7e5a975b6a => 'Identität';

  @override
  String get legacyUi2d40c36445 => 'Zündung';

  @override
  String get legacyUif2d738d99c => 'Zündung Quelle';

  @override
  String get legacyUi4157fc56ab => 'Bild zu groß. Max 2 MB.';

  @override
  String get legacyUifcf7141427 => 'Bild zu groß. Max 5 MB.';

  @override
  String get legacyUieeec98db23 => 'Importe CSV';

  @override
  String get legacyUieebd26ef51 => 'Inaktivität - 48 Stunden';

  @override
  String get legacyUi4b631f6984 => 'Info';

  @override
  String get legacyUi29981bf033 =>
      'Das anfängliche Kreditguthaben, das diesem Administratorkonto zugewiesen wurde.';

  @override
  String get legacyUi58984ab1ac => 'Erste Kredite';

  @override
  String get legacyUi5721bbef40 => 'Instagram ist';

  @override
  String get legacyUi9b5ca633e8 => 'Unzureichende Konto-Gutschriften';

  @override
  String get legacyUi2ab95a4afe => 'Invalid Administrator ID.';

  @override
  String get legacyUicfa3e9c7e1 => 'Inventory Element erstellt.';

  @override
  String get legacyUi32091e3797 => 'Inventorisches Status';

  @override
  String get legacyUia430dcf58c => 'Jane Smith';

  @override
  String get legacyUi049874e4f7 => 'KML Kopieren auf Clipboard';

  @override
  String get legacyUi62fc561458 => 'Bitte weiter';

  @override
  String get legacyUic67dd20ee8 => 'Schlüssel';

  @override
  String get legacyUi52c4afe84f => 'Landmark Studio';

  @override
  String get legacyUid1c69a859a => 'Letzter';

  @override
  String get legacyUi43df3046ba => 'Letzte Veränderung';

  @override
  String get legacyUi7a78ad49d8 => 'Vormonatliche Einnahmen';

  @override
  String get legacyUicec3d948d9 => 'Letzte Zahlung';

  @override
  String get legacyUiada1b72559 => 'Letzte Überprüfung';

  @override
  String get legacyUi43dab84ff6 => 'Letzter Login';

  @override
  String get legacyUib916a123cc => 'Vormonatliche Einnahmen';

  @override
  String get legacyUi76c1ed9309 => 'letzten Woche';

  @override
  String get legacyUieb3a622ae8 => 'Late / Lang';

  @override
  String get legacyUi1e5421b5bc => 'Latein / Lng';

  @override
  String get legacyUidecd7ca800 => 'Letzter';

  @override
  String get legacyUiefaed3a1b0 =>
      'Leere Seite lassen, um das aktuelle Passwort zu behalten';

  @override
  String get legacyUib8100f5ba8 => 'Bibliothek';

  @override
  String get legacyUi3229609e15 => 'Lizenzierung';

  @override
  String get legacyUi99929a05d8 => 'Lizenz blockiert';

  @override
  String get legacyUi7452738cf9 => 'Lizenz ausgestellt';

  @override
  String get legacyUibbe96bcfaa => 'Lizenz verwendet';

  @override
  String get legacyUib957e7bd7b => 'Lizenz blockiert';

  @override
  String get legacyUiee92c8a4b6 => 'Lizenzierung';

  @override
  String get legacyUi6731d7cd1a => 'Licht Logo';

  @override
  String get legacyUi6a1c6c8807 => 'Logo Update erweitert';

  @override
  String get legacyUi24d948e4bd => 'Grenze';

  @override
  String get legacyUied1ed2b68d => 'Link kopiert werden.';

  @override
  String get legacyUi36d1b59b88 =>
      'Verbinden Sie das Fahrzeug mit einem primären Benutzer, GPS Geräten und einem Preisplan.';

  @override
  String get legacyUi6b6390a441 => 'Linkedin zu';

  @override
  String get legacyUi4ac08d16b8 => 'Laden Sie frühere Nachrichten';

  @override
  String get legacyUidfe60ca92e => 'Laden mehr';

  @override
  String get legacyUifc53db81a0 => 'Mehr von einem Server laden';

  @override
  String get legacyUi949d7ee41c => 'Laden älter';

  @override
  String get legacyUi6db90a0ab6 => 'Laden';

  @override
  String get legacyUi326ad2f9f8 => 'Ladeaufträge für zugewiesene Fahrzeuge';

  @override
  String get legacyUi8936529136 => 'Ladefahrzeuge zur Verfügung';

  @override
  String get legacyUi9f1e0ce448 => 'Laden von Dokumenten';

  @override
  String get legacyUide261e9b89 => 'Protokolle werden geladen';

  @override
  String get legacyUi324989adf0 => 'Sensoren werden geladen';

  @override
  String get legacyUid219c68101 => 'Standort';

  @override
  String get legacyUi2350df02c2 => 'Log Details';

  @override
  String get legacyUiaacbd6aa68 => 'Protokoll ID';

  @override
  String get legacyUia3d749050e => 'Login als Benutzer';

  @override
  String get legacyUi31a519ee99 =>
      'Login, Passwort oder Kontostatusänderungen werden hier angezeigt.';

  @override
  String get legacyUi16b583cf21 => 'Logs nicht verfügbar';

  @override
  String get legacyUi4c57f0c88d => 'London zu';

  @override
  String get legacyUi3bf98fa618 => 'Mark Lesen';

  @override
  String get legacyUia95e85aed5 => 'Max ist';

  @override
  String get legacyUi35f72dc38d => 'Max Geschwindigkeit';

  @override
  String get legacyUi03a68b7d8b => 'Gebrauch des Gedächtnisses';

  @override
  String get legacyUi68f4145fee => 'Nachricht';

  @override
  String get legacyUi54a144c1dd => 'Nachricht Dispatch';

  @override
  String get legacyUi23b9e4546e => 'Schreiben Sie Ihren Flottenmanager hier.';

  @override
  String get legacyUi8d546a6dea => 'Ziel ist';

  @override
  String get legacyUi251edc0eb5 => 'Metadaten';

  @override
  String get legacyUic0b8960edf => 'Metadaten kopiert';

  @override
  String get legacyUi7eb0cee888 => 'Min';

  @override
  String get legacyUib6bcd4535a => 'Mindestens 3 Zeichen…';

  @override
  String get legacyUi925c181c00 => 'Mindest 6 Charaktere';

  @override
  String get legacyUi092f99ea11 => 'Minuten';

  @override
  String get legacyUib1d7024593 => 'Mobil';

  @override
  String get legacyUia0d9c28a1e => 'Mobiles (optional zu wählen)';

  @override
  String get legacyUi5968acfb01 => 'Mobilnummer';

  @override
  String get legacyUic242b24d94 => 'Mobile Präfix';

  @override
  String get legacyUi802cdad736 => 'Mobiler Push';

  @override
  String get legacyUi00618b3856 =>
      'Mobiltelefon und E-Mail für die Kommunikation.';

  @override
  String get legacyUi5d96299833 => 'Mobilfunknummer (optional)';

  @override
  String get legacyUi2ab961738f => 'Mobile Vorwahl';

  @override
  String get legacyUi90ee975346 => 'Mobile Prefix (optional)';

  @override
  String get legacyUiaa6630b79b => 'Mobile Push Registrierung zurückgezogen.';

  @override
  String get legacyUia1e34f9157 => 'Mehr Aktionen';

  @override
  String get legacyUi86c0a35ec8 => 'Mehr Optionen';

  @override
  String get legacyUi69d9f3e5ae => 'Museum zu';

  @override
  String get legacyUi4ff2aa7688 => 'Meine Tickets';

  @override
  String get legacyUi2e65b706ae => 'Name und Code sind erforderlich.';

  @override
  String get legacyUi1eee3afea2 => 'Navigieren';

  @override
  String get legacyUiccfb5f0286 => 'Neu POI';

  @override
  String get legacyUi4894cb39ee => 'Neues Passwort';

  @override
  String get legacyUidcaa5db473 => 'Neues Ticket';

  @override
  String get legacyUib85e445f60 => 'Neuer Benutzer';

  @override
  String get legacyUia273c96341 => 'Neues Fahrzeug';

  @override
  String get legacyUie0725b6664 => 'Neue Geofence';

  @override
  String get legacyUif39fa269a9 => 'Neue Route';

  @override
  String get legacyUi395e182389 => 'Neue Benutzer werden hier erscheinen.';

  @override
  String get legacyUi2213317245 => 'Neue Fahrzeuge werden hier erscheinen.';

  @override
  String get legacyUi4bfc194b68 => 'Nächste Seite';

  @override
  String get legacyUi1097b553dc => 'Nacht';

  @override
  String get legacyUi4276e6ab2a => 'Keine Daten';

  @override
  String get legacyUi3de93f521b => 'Keine Gerät';

  @override
  String get legacyUi79858167e6 => 'Noch keine Zeit';

  @override
  String get legacyUia434e9985c => 'Kein Anbieter';

  @override
  String get legacyUi7094ba4f01 =>
      'Keine aktive Abgabe. Neue Trips erscheinen hier, wenn Dispatch sie zugeordnet hat.';

  @override
  String get legacyUia9206f399a => 'Keine Aktivitätsprotokolle';

  @override
  String get legacyUi8bd5b910e5 => 'Keine Aktivitätsprotokolle gefunden';

  @override
  String get legacyUic38a37a193 => 'Keine Aktivität passt zu Ihren Filtern.';

  @override
  String get legacyUibff9905096 => 'Noch keine Aktivität aufgezeichnet.';

  @override
  String get legacyUi0f5cca70f8 => 'Keine Administratoren gefunden';

  @override
  String get legacyUi31d3df94ab => 'Kein Administrator gefunden';

  @override
  String get legacyUic0d322c2b0 => 'Keine Adoption Daten';

  @override
  String get legacyUie5d64448e5 => 'Keine Warnungen';

  @override
  String get legacyUi501176c9f8 => 'Keine Analyse der Daten';

  @override
  String get legacyUi63f5349bb8 => 'Keine zugewiesenen Benutzer';

  @override
  String get legacyUi852751d61f => 'Keine zugewiesenen Fahrzeuge';

  @override
  String get legacyUi7546829892 => 'Keine Billing-Aktivität gefunden';

  @override
  String get legacyUi657275c0c1 => 'Keine verfügbaren Städte für diesen Staat';

  @override
  String get legacyUia130e0f01b => 'Keine Geschichte der Kommando';

  @override
  String get legacyUi92db635f14 => 'Noch keine Befehle';

  @override
  String get legacyUi14a4bfc72c => 'Keine fertigen Trips in diesem Monat.';

  @override
  String get legacyUiee9c2e1df0 => 'Keine Konfiguration';

  @override
  String get legacyUic3017a3316 => 'Noch kein Gespräch';

  @override
  String get legacyUic140165b8f => 'Noch keine Kreditgeschichte.';

  @override
  String get legacyUic8114767e8 => 'Kein Dashboard konfiguriert';

  @override
  String get legacyUi7be70212b0 =>
      'Keine Tages- oder Nachtdaten für diesen Bereich.';

  @override
  String get legacyUi2a4eb69350 => 'Keine Details';

  @override
  String get legacyUi03ca0261ac => 'Keine Gerät';

  @override
  String get legacyUi893d388d16 => 'Kein Gerät ist diesem Fahrzeug zugeordnet.';

  @override
  String get legacyUi8386fe15ef => 'Keine Dokumente';

  @override
  String get legacyUi017ce6604c => 'Keine Dokumente hochgeladen';

  @override
  String get legacyUiec7eb3c93e => 'Noch keine Dokumente hochgeladen.';

  @override
  String get legacyUi54e1079e44 =>
      'Noch keine Dokumente. Laden Sie Ihr erstes Dokument mithilfe des Upload-Buttons hoch.';

  @override
  String get legacyUia419748e62 => 'Keine Fahreraktivität gefunden.';

  @override
  String get legacyUi98e6629503 =>
      'Keine Fahrer-Dokumenttypen werden konfiguriert. Bitten Sie Ihren Administrator, einen zu ergänzen.';

  @override
  String get legacyUi36f5cbf894 => 'Keine Fahrer-Papier';

  @override
  String get legacyUic5dc9718a6 => 'Keine Fahrer';

  @override
  String get legacyUi7a127d70b3 => 'Keine Fahrer verfügbar';

  @override
  String get legacyUi9c8198d34d => 'Fahrer nicht gefunden';

  @override
  String get legacyUi208ffc64d1 => 'Keine Details zum Event gefunden';

  @override
  String get legacyUiec11a02374 =>
      'Es gibt keine Ereignisse für den ausgewählten Datumsbereich und Filter.';

  @override
  String get legacyUia48cbba615 => 'Keine Veranstaltungen gefunden';

  @override
  String get legacyUi81ab95b9f0 => 'No Event noch nicht';

  @override
  String get legacyUi774a252215 => 'Keine Datei verfügbar.';

  @override
  String get legacyUi35f65e1e57 => 'Keine Geofensiven verfügbar.';

  @override
  String get legacyUi019549899f => 'Noch keine Geo-Funktion';

  @override
  String get legacyUi5358cec56d => 'Keine historischen Punkte';

  @override
  String get legacyUia0ed9c8031 =>
      'Keine historischen Punkte für diese Reichweite.';

  @override
  String get legacyUi8bf09d954a => 'Keine verbundenen Fahrzeuge verfügbar';

  @override
  String get legacyUif48787eb30 => 'Keine Logs gefunden';

  @override
  String get legacyUi6b68d448a0 => 'Keine Logs für dieses Fahrzeug gefunden';

  @override
  String get legacyUic7462a9dac => 'Noch keine Logs';

  @override
  String get legacyUi1db215fbaa => 'Keine Spiele für Ihre Suche.';

  @override
  String get legacyUia734fde29a => 'Keine Matching Points';

  @override
  String get legacyUi2d928306c1 => 'Keine Fahrer-Mitglieder';

  @override
  String get legacyUid6e8839481 => 'Keine Geo-Funktionierung';

  @override
  String get legacyUif6830db2e7 => 'Keine Matching Logs';

  @override
  String get legacyUi748bd377da => 'Keine Rekorde übereinstimmen';

  @override
  String get legacyUi6590e5eab8 => 'Keine Routen-Mitglieder';

  @override
  String get legacyUid17e9558cf => 'Keine Sub-User-Matches';

  @override
  String get legacyUif1d8690cd7 =>
      'Keine passenden Fahrzeuge gefunden. Versuchen Sie eine andere Suche oder Filter.';

  @override
  String get legacyUic04921f8d9 => 'Noch keine Nachrichten';

  @override
  String get legacyUi2449a03436 => 'Keine Modusdaten';

  @override
  String get legacyUi50806db52e =>
      'Keine Benachrichtigungs-Einstellungen gefunden';

  @override
  String get legacyUic1f531f996 => 'Keine Zahlungen gefunden';

  @override
  String get legacyUiaf4a7f06d0 => 'Keine Pläne gefunden';

  @override
  String get legacyUi4ae157aff3 => 'Keine jüngsten Warnungen.';

  @override
  String get legacyUi26776d0320 => 'Keine jüngsten Benutzer';

  @override
  String get legacyUi42ec1ecf96 => 'Keine neuesten Fahrzeuge';

  @override
  String get legacyUi9833364a35 => 'Keine Routen verfügbar.';

  @override
  String get legacyUid233dd5d9f => 'Keine Routen noch';

  @override
  String get legacyUic9bfb1492b => 'Keine Sicherheitsaktivität gefunden.';

  @override
  String get legacyUid07b6b93d6 => 'Keine ausgewählten Fahrzeuge';

  @override
  String get legacyUi5653bf7251 => 'Kein Sensor für diese Reichweite.';

  @override
  String get legacyUi1ef59c9c2b => 'Keine Sensoren';

  @override
  String get legacyUi3c30b80f16 =>
      'Keine Sensoren für dieses Fahrzeug konfiguriert.';

  @override
  String get legacyUicbae766d34 =>
      'Keine Aktivitäten für Einstellungen gefunden.';

  @override
  String get legacyUicd0c79d188 => 'Keine Links teilen';

  @override
  String get legacyUi9eac2f6695 => 'Keine verfügbaren Länder für dieses Land';

  @override
  String get legacyUid05ab60501 => 'Keine Statusdaten';

  @override
  String get legacyUi4b78e836ec => 'Keine Sub-Benutzer';

  @override
  String get legacyUib30adf9758 => 'Kein Sub-Benutzer verfügbar';

  @override
  String get legacyUi3a1fa8f145 => 'Keine Teammitglieder gefunden';

  @override
  String get legacyUi12c6f10a41 => 'Keine Telemetrie-Details gefunden';

  @override
  String get legacyUi429d6e6ece => 'Keine Telemetrie-Logs gefunden';

  @override
  String get legacyUiea04e18b66 => 'Keine Top-Assets für diese Reihe.';

  @override
  String get legacyUi48d2d8da35 => 'Keine Transaktionen';

  @override
  String get legacyUid60c045dd2 => 'Keine Transaktionen gefunden';

  @override
  String get legacyUif794b6c6d1 => 'Noch keine Transaktionen.';

  @override
  String get legacyUi8d92589518 => 'Keine Trenddaten';

  @override
  String get legacyUi7d3e5f72b8 => 'Keine Tricks in dieser Sicht.';

  @override
  String get legacyUib4c96ae04e => 'Keine unlinkten Benutzer gefunden.';

  @override
  String get legacyUi4b3155e704 =>
      'Keine unlinkten Benutzer entsprechen Ihrer Suche.';

  @override
  String get legacyUid9c71203a5 =>
      'Keine Nutzungsdaten für den ausgewählten Bereich.';

  @override
  String get legacyUic4b060bd59 => 'Keine Benutzer';

  @override
  String get legacyUi5cc2b29f54 => 'Kein Benutzer zugewiesen';

  @override
  String get legacyUi3b614a59c7 => 'Keine Benutzer verfügbar';

  @override
  String get legacyUi612eb3c64c => 'Keine Benutzer gefunden';

  @override
  String get legacyUie611ef5702 => 'Keine Benutzer gefunden';

  @override
  String get legacyUif800dfd722 =>
      'Es wurden keine gültigen GPS Pfad- oder Stopmarker zurückgegeben.';

  @override
  String get legacyUib96ee669b0 => 'Keine Fahrzeugaktivität gefunden.';

  @override
  String get legacyUi748eafd21d => 'Keine Fahrzeuge';

  @override
  String get legacyUi8fbc8deb7a =>
      'Keine Fahrzeuge sind auf der Karte zu diesem Zeitpunkt sichtbar.';

  @override
  String get legacyUi72ed5bbcdf => 'Keine Fahrzeuge noch zugewiesen.';

  @override
  String get legacyUi7223e6b8cb => 'Keine Fahrzeuge assigned.';

  @override
  String get legacyUiac0e4dbd5b => 'Keine Fahrzeuge verfügbar';

  @override
  String get legacyUic578cfdbd5 => 'Keine Fahrzeuge gefunden';

  @override
  String get legacyUie1de5f8ce2 => 'Keine Fahrzeuge entsprechen Ihrer Suche.';

  @override
  String get legacyUia41b297cf1 => 'Keine wöchentlichen Vergleichsdaten.';

  @override
  String get legacyUi35163920f3 => 'Keine Widgets konfiguriert';

  @override
  String get legacyUi45e118d056 => 'Normale';

  @override
  String get legacyUif8e45b2be2 => 'Nordland';

  @override
  String get legacyUi2c924e3088 => 'Hinweis:';

  @override
  String get legacyUi2fd5716446 => 'Notizen (optional)';

  @override
  String get legacyUicf62dbc83d => 'Anmerkungen / Beschreibung';

  @override
  String get legacyUi3e56dbb775 => 'Anmerkungen zu diesem Dokument';

  @override
  String get legacyUi7faf33fcca => 'Kein Export zum Ausfuhren';

  @override
  String get legacyUi76544814eb => 'Notifizierungsmaßnahmen';

  @override
  String get legacyUi4eb32de6c9 =>
      'Die Benachrichtigungs-Einstellungen wurden erfolgreich gespeichert.';

  @override
  String get legacyUi8ca2cb9290 => 'Kilometerzähler';

  @override
  String get legacyUi6c3a72eaf6 => 'Büro';

  @override
  String get legacyUi63f34dd211 => 'älter';

  @override
  String get legacyUi35c5d4307a => 'ältere Räder';

  @override
  String get legacyUi9f8f7411e8 =>
      'Ein oder mehrere ausgewählte Fahrzeuge sind ungültig.';

  @override
  String get legacyUie81cd61ea1 =>
      'Nur zugewiesene Nutzfahrzeuge können geteilt werden.';

  @override
  String get legacyUicf9b77061f => 'Offen';

  @override
  String get legacyUi8f5f529938 => 'Öffnen / Speichern';

  @override
  String get legacyUi55d00c31ab => 'offen Fahrzeuge';

  @override
  String get legacyUicc6b7ec50c => 'Offene gescheiterte Räder CSV';

  @override
  String get legacyUi99bd9c01d7 => 'OpenVTS Anzeigen';

  @override
  String get legacyUic1b94f880c => 'Optionale Summe';

  @override
  String get legacyUi7afdcf3257 => 'Optionale E-Mail';

  @override
  String get legacyUic553137ef5 => 'Optionale Mobilfunk';

  @override
  String get legacyUi410d481882 => 'Optionale Notizen';

  @override
  String get legacyUi4f8f9c2bba => 'Optionaler Quittungsbeitrag oder Note';

  @override
  String get legacyUi3494a60f96 => 'Optionaler Benutzername';

  @override
  String get legacyUia493c04fb5 => 'Optional: Mindestens 3 Zeichen eingeben';

  @override
  String get legacyUi6bf5da9c08 => 'Optionen';

  @override
  String get legacyUidefe0db589 => 'Befehl von';

  @override
  String get legacyUi6e6a6f2086 => 'Sonstiges';

  @override
  String get legacyUi4bed336194 => 'Ausgang';

  @override
  String get legacyUi9e339da256 => 'Übergeschwindigkeit ermöglicht';

  @override
  String get legacyUi0efc2e6be4 => 'Overanzeigen';

  @override
  String get legacyUi3e90e4cbf4 => 'Eigentum';

  @override
  String get legacyUi07afcc61d8 => 'Paket Typ';

  @override
  String get legacyUif92c24e8df => 'Park ist';

  @override
  String get legacyUi07ba1bef85 => 'Parteien';

  @override
  String get legacyUi8be3c943b1 => 'Passwort';

  @override
  String get legacyUi408255ed02 => 'Passwort (optional zu verwenden)';

  @override
  String get legacyUi092a16e7af => 'Passwort geändert';

  @override
  String get legacyUi47fa528931 => 'Passwort geändert haben.';

  @override
  String get legacyUi3efdbb2011 => 'Passwort Aktualisiert!';

  @override
  String get legacyUi8ac0c75d5e =>
      'Fügen Sie den vollständigen Reset-Link oder Token aus Ihrer E-Mail ein. Reset Links sind einmalig und verfallen automatisch.';

  @override
  String get legacyUi5616b61bb7 => 'Schlagwort JSON';

  @override
  String get legacyUif8c3596eab => 'Payload muss gültig sein JSON Objekt.';

  @override
  String get legacyUi23b35c414a => 'Zahlungsmodus';

  @override
  String get legacyUi670d2a76c7 => 'Zahlungsmethode *';

  @override
  String get legacyUi662210d869 => 'Zahlungsmethode Breakdown';

  @override
  String get legacyUia629fd8a2e => 'Zahlung Typ';

  @override
  String get legacyUi43f8c9c90f => 'Zahlungsaktivitäten werden hier angezeigt.';

  @override
  String get legacyUi8fbf2ec0dd => 'Zahlungsmodus';

  @override
  String get legacyUi653c04fc42 =>
      'Die Zahlungsmodus-Aufteilung ist für diesen Bereich nicht verfügbar.';

  @override
  String get legacyUidbc3c0ca72 => 'Zahlung aufgezeichnet';

  @override
  String get legacyUi197b45d161 => 'Bezahlung Referenz';

  @override
  String get legacyUi96f608c16c => 'Ausstehend';

  @override
  String get legacyUid1240d2832 => 'Versagen / Scheitern';

  @override
  String get legacyUi9126c119ae => 'Warten auf Zahlungen';

  @override
  String get legacyUib4ebfb2f75 => 'Warten auf Zahlungen';

  @override
  String get legacyUi167a47ff3e => 'Ausgeführt von';

  @override
  String get legacyUi1785713451 => 'Erlaubnis';

  @override
  String get legacyUid06d555709 => 'Genehmigungen';

  @override
  String get legacyUi1e99c04657 => 'Updated Genehmigungen';

  @override
  String get legacyUi0219adf447 => 'Persönliche Daten und Adresse';

  @override
  String get legacyUib1b9e59387 => 'Persönliche Informationen';

  @override
  String get legacyUi77064d5265 => 'Telefon';

  @override
  String get legacyUi26730cddc4 => 'Pick CSV';

  @override
  String get legacyUif2c5ca7b8c => 'Postleitzahl';

  @override
  String get legacyUifd25c49d56 => 'Postleitzahl (optional)';

  @override
  String get legacyUiae2f98a099 => 'Plan ist';

  @override
  String get legacyUiec0632cbbf => 'Plan Name';

  @override
  String get legacyUi2b366a2f95 => 'Plan Preis';

  @override
  String get legacyUi7f97f6a268 => 'Plan erstellt und ausgewählt';

  @override
  String get legacyUi2db331cefa => 'Plateau';

  @override
  String get legacyUi7d86677521 => 'Zahl der Plate';

  @override
  String get legacyUia6b7aa4d9c => 'Plattensatz (optional)';

  @override
  String get legacyUif2ce282e2d => 'Zahl der Plate';

  @override
  String get legacyUi09d9c23846 => 'Nummer der Platte (optional)';

  @override
  String get legacyUi123a7f2fcc => 'Plattform';

  @override
  String get legacyUi16596c477e =>
      'Plattformverhalten, Signup, Geocoding und Retention.';

  @override
  String get legacyUid095e279b3 =>
      'Bitte beheben Sie die ausgewiesenen Felder, bevor Sie fortfahren.';

  @override
  String get legacyUi51668149ea => 'Bitte wählen Sie einen Administrator aus.';

  @override
  String get legacyUife035157cd => 'Port ist';

  @override
  String get legacyUi16c2eb4dbb => 'Häfen';

  @override
  String get legacyUib629d4165b => 'Postleitzahl / ZIP Code';

  @override
  String get legacyUib86b6a2b3b =>
      'Postleitzahl (optional ist die Postleitzahl)';

  @override
  String get legacyUi90eceb016c => 'Vorwahl';

  @override
  String get legacyUif1fbb2b43d => 'Vorschau';

  @override
  String get legacyUiba3e0b4a86 => 'Preview aktualisiert';

  @override
  String get legacyUi81f547195b => 'Vorherige Seite';

  @override
  String get legacyUi3e8248e32e => 'Preis';

  @override
  String get legacyUi15ac0c0a27 => 'Preisplan';

  @override
  String get legacyUid3dcce7d10 => 'Primärfarbe';

  @override
  String get legacyUi170f443f36 => 'Primärbenutzer';

  @override
  String get legacyUia1055f11a9 => 'Primärfarbe';

  @override
  String get legacyUic1ee865b42 => 'Primäre Farbe (Hex)';

  @override
  String get legacyUi0554f68465 => 'Primärbenutzer';

  @override
  String get legacyUi1e5947a051 =>
      'Primärbenutzer, Gerät, Fahrzeugtyp und Preisplan sind erforderlich.';

  @override
  String get legacyUi886cbff9d9 => 'Priorität';

  @override
  String get legacyUi7e7302bb73 => 'Profil noch nicht geladen.';

  @override
  String get legacyUi5049e8f42b => 'Profilbild aktualisiert';

  @override
  String get legacyUi49ba5b4d7b => 'Profil-Einstellungen nicht verfügbar';

  @override
  String get legacyUibcf7629607 => 'Profil aktualisiert.';

  @override
  String get legacyUibda244507b =>
      'Profil, Unternehmen oder Konfigurationsänderungen werden hier angezeigt.';

  @override
  String get legacyUi204be1a53a => 'Projektierung';

  @override
  String get legacyUi5c620cdb78 => 'Beweis Typ';

  @override
  String get legacyUi1ed77c3f7f => 'Protokoll';

  @override
  String get legacyUi7ceee3f361 => 'Anbieter';

  @override
  String get legacyUi767359109d => 'Anbieter Ref';

  @override
  String get legacyUi8d80f9c731 => 'Anbieterdeckung läuft aus';

  @override
  String get legacyUi8a87202949 => 'URL ist nicht verfügbar.';

  @override
  String get legacyUi411c13db3b =>
      'Öffentliche Signatur und Willkommensgutschriften.';

  @override
  String get legacyUicf0a64d03d =>
      'Ziehen Sie zum Erfrischen und versuchen Sie, Ihr Profil erneut zu laden.';

  @override
  String get legacyUic8f58b21ae =>
      'Ziehen Sie zum Erneuern oder Hinzufügen eines neuen Treibers.';

  @override
  String get legacyUi011bc421c2 =>
      'Ziehen Sie zum Erneuern oder erstellen Sie einen neuen Sub-Benutzer.';

  @override
  String get legacyUi6a599877d7 => 'Kissen';

  @override
  String get legacyUia16c5bbe4b => 'Range';

  @override
  String get legacyUida433cd41e => 'Raw';

  @override
  String get legacyUice09c15f57 => 'Rohes Paket';

  @override
  String get legacyUia3ccb33027 => 'Rasselbeitrag';

  @override
  String get legacyUi2af51c3e17 => 'Das Passwort erneut eingeben';

  @override
  String get legacyUi852b438f91 => 'Lesen';

  @override
  String get legacyUid14d593883 => 'Lesen Sie alle';

  @override
  String get legacyUi00db810078 => 'Grund für die Anpassung';

  @override
  String get legacyUid4835a2d13 =>
      'Grund für die Übersetzung des Betrags (5–500 Zeichen)';

  @override
  String get legacyUi03c3ccd3ff => 'Neueste Warnungen';

  @override
  String get legacyUi3abf211c93 => 'Neuere Zahlungen';

  @override
  String get legacyUi93c62de33f => 'Neuere Nutzer';

  @override
  String get legacyUi6b33999078 => 'Neuere Fahrzeuge';

  @override
  String get legacyUi790a1b9e7b =>
      'Die jüngste Aktivität wird hier angezeigt, sobald das Backend sie zurückgibt.';

  @override
  String get legacyUic1541851a1 => 'jüngste Dienstleistungsaktivitäten';

  @override
  String get legacyUi204110a010 =>
      'Neuere Benutzer werden hier angezeigt, wenn die Dashboard-Übersicht sie zurückgibt.';

  @override
  String get legacyUida67fde0f7 => 'vor kurzem';

  @override
  String get legacyUi7df7c0bb40 => 'Empfänger E-Mail';

  @override
  String get legacyUi8ee92c936a => 'Empfänger / Nutzer';

  @override
  String get legacyUi6577ced3c0 => 'Rekordzahlung';

  @override
  String get legacyUib19313692e => 'Aufgenommen von';

  @override
  String get legacyUi471b94d402 => 'Wiederholen';

  @override
  String get legacyUidb1c784524 => 'Referenz';

  @override
  String get legacyUic9dc8442d5 => 'Referenz (optional)';

  @override
  String get legacyUie3039b8476 => 'Referenz (optional)';

  @override
  String get legacyUid8b2ee1dcd => 'Max. Referenzlänge 200';

  @override
  String get legacyUi7a8e2a362c =>
      'Die Referenz muss 100 Zeichen oder weniger sein.';

  @override
  String get legacyUi483e715402 => 'Erfrischende Administratoren';

  @override
  String get legacyUif2b5787c06 => 'Das Dashboard erfrischen';

  @override
  String get legacyUie75f05fced => 'Fahrer erfrischen';

  @override
  String get legacyUiebbc55f9ce => 'Erfrischende Geschichte';

  @override
  String get legacyUid0512701b2 => 'Erfrischende Inventur';

  @override
  String get legacyUif6cf59106a => 'Nachrichten erfrischen';

  @override
  String get legacyUid7cb2b4eea => 'Refresh Report Optionen';

  @override
  String get legacyUi323540a087 => 'Refresh-Einstellungen';

  @override
  String get legacyUiade15a52e2 => 'Erfrischung Status';

  @override
  String get legacyUie4d3b8b5ff => 'Das Team Refresh';

  @override
  String get legacyUi12f92ceb6e => 'Tickets erfrischen';

  @override
  String get legacyUi3367ca735f => 'Transaktionen erfrischen';

  @override
  String get legacyUi892f6f322d => 'Benutzer erfrischen';

  @override
  String get legacyUidf50facb6a => 'Fahrzeuge erfrischen';

  @override
  String get legacyUid42d9c1932 => 'Widget erneuern';

  @override
  String get legacyUia844fcf834 => 'registriert';

  @override
  String get legacyUi9aba73febb => 'Zuletzt registrierte Token 10';

  @override
  String get legacyUic498221a5a => 'Registrierungsdatum';

  @override
  String get legacyUi20e264f6a1 => 'Verwandte Stop';

  @override
  String get legacyUi62d14389b3 => 'Reload-Dokumenttypen';

  @override
  String get legacyUia2653dac4a => 'Anmerkung';

  @override
  String get legacyUie963907dac => 'Entfernen';

  @override
  String get legacyUi0fcc6594fc => 'Bindung entfernen';

  @override
  String get legacyUi48666118ca => 'Metadata Row entfernen';

  @override
  String get legacyUif96ba1e583 =>
      'Entfernen Sie die Fahrzeugaufgabe von diesem Fahrer?';

  @override
  String get legacyUi0165f7088a => 'Renovierung';

  @override
  String get legacyUib219a06163 => 'Neues Fahrzeug';

  @override
  String get legacyUi4913250b6c => 'Erneuerte jährliche Abdeckung';

  @override
  String get legacyUif192fe3e94 => 'Eine jährliche Abdeckung?';

  @override
  String get legacyUi1cce449350 =>
      'Erneuerung von bis zu 100 Fahrzeugen auf einmal';

  @override
  String get legacyUi714c2b126f =>
      'Erneuerung von bis zu 100 Fahrzeugen auf einmal.';

  @override
  String get legacyUibb47b991fe => 'Erneuerung Anträge';

  @override
  String get legacyUiac2377c0dd => 'Wiederholung der Geschwindigkeit';

  @override
  String get legacyUi5cc45fda55 =>
      'Antworten werden hier angezeigt, sobald das Gespräch beginnt.';

  @override
  String get legacyUid7a41420c8 =>
      'Antworten werden hier angezeigt, sobald das Ticket-Gespräch beginnt.';

  @override
  String get legacyUi1f21d9edca => 'Die Antwort ist zu lang.';

  @override
  String get legacyUi4c7c79f6a9 => 'Antwort Nachricht ist erforderlich.';

  @override
  String get legacyUic9e8dd4159 => 'Antwort erfolgreich gesendet.';

  @override
  String get legacyUi5ce1bacd48 => 'Antwort gesendet werden.';

  @override
  String get legacyUi49072e5767 => 'Antwort auf (optional)';

  @override
  String get legacyUi6e2c712363 => 'Bericht Thema';

  @override
  String get legacyUi0ca4fce136 => 'Typ Berichts';

  @override
  String get legacyUi4857497af3 => 'Bitte einen neuen Reset Link anfordern';

  @override
  String get legacyUida30a140cc => 'Autoverlängerung beantragen?';

  @override
  String get legacyUic26bf60fed => 'gefordert';

  @override
  String get legacyUi1d3cb8a962 => 'Code zurückgeben';

  @override
  String get legacyUi56553100b0 => 'Filter wiederherstellen';

  @override
  String get legacyUibb02ea158c => 'Link oder Token wiederherstellen';

  @override
  String get legacyUi3ddc852b26 => 'Nord wieder aufstellen';

  @override
  String get legacyUi5c4bc97ee5 => 'Passwort zurücksetzen';

  @override
  String get legacyUi4f21821190 => 'Antworten';

  @override
  String get legacyUi966ea65ee9 => 'Antwort hex';

  @override
  String get legacyUi3585d7553d => 'Restaurant';

  @override
  String get legacyUiab6d02bfbb => 'Beschränkt von Ihrem Administrator';

  @override
  String get legacyUic7199d9e95 => 'Die Inhaftierung';

  @override
  String get legacyUi9393bfa8e2 => 'Aufbewahrungsfrist';

  @override
  String get legacyUibf1c27deea => 'Ladewährungen zurückladen';

  @override
  String get legacyUi2e84dd3c7d => 'Registrieren Sie sich';

  @override
  String get legacyUic507a566fc => 'Reverse Geocoding Präzision';

  @override
  String get legacyUi7148d08646 => 'Ripple zu';

  @override
  String get legacyUic3f104d136 => 'Rolle';

  @override
  String get legacyUib1b392607d => 'Ausführen';

  @override
  String get legacyUi26c35575bf => 'Sensor laufen';

  @override
  String get legacyUiba51f0a9fa => 'Führen Sie eine Historiensuche durch';

  @override
  String get legacyUia84c30c93c => 'Run Cleanup ab';

  @override
  String get legacyUibd4e4bc9f2 => 'SIM-Nummer';

  @override
  String get legacyUi135447fb8f => 'Nur SIM';

  @override
  String get legacyUi3454bbef7f => 'SIM-Anbieter';

  @override
  String get legacyUi0366e95ddf => 'SIM Anbieter (optional)';

  @override
  String get legacyUi4636ab9e9a => 'SIM Karte aktualisiert.';

  @override
  String get legacyUi12897d0b88 => 'SIM Standort';

  @override
  String get legacyUi1f4f5e7e3c => 'SMTP Login Konto';

  @override
  String get legacyUi7d08205aa6 => 'SMTP Sätze gespeichert';

  @override
  String get legacyUia70c3bcf1d => 'San Francisco';

  @override
  String get legacyUi340bbc7875 => 'Satelliten';

  @override
  String get legacyUidb95397447 => 'Speichern .km';

  @override
  String get legacyUifa2984b367 => 'Änderungen speichern';

  @override
  String get legacyUi78fe0922d6 => 'Rettung der Gesellschaft';

  @override
  String get legacyUic6606cd51c => 'Konfigurieren Sie Config';

  @override
  String get legacyUi909bf3e807 => 'Profile speichern';

  @override
  String get legacyUif2f3d66a79 => 'Schule';

  @override
  String get legacyUid09c8bca28 => 'Suche SIM Nummern…';

  @override
  String get legacyUiabddbf1811 => 'Suche nach Aktivitäten Logs…';

  @override
  String get legacyUi9a99566535 => 'Suche Aktivitäten…';

  @override
  String get legacyUi1321daf435 => 'Suche nach zugewiesenen Fahrern';

  @override
  String get legacyUie6ac2b6800 => 'Suche nach zugewiesenen Fahrzeugen';

  @override
  String get legacyUi3a97577679 => 'Suche nach verfügbaren Fahrern';

  @override
  String get legacyUiacd1382ab4 => 'verfügbare Fahrzeuge suchen';

  @override
  String get legacyUi03ef7546a9 => 'by IMEI suchen…';

  @override
  String get legacyUia8854d5f97 => 'Suche nach Code…';

  @override
  String get legacyUi411482b8e7 =>
      'Suche nach Datum, Aktivität, Credits, Fahrzeug…';

  @override
  String get legacyUi28abc0313d => 'Suche nach Namen';

  @override
  String get legacyUi28f3d064ea => 'Suche nach Name oder Kategorie';

  @override
  String get legacyUi4120e178da => 'Suche nach Namen oder Plateau…';

  @override
  String get legacyUibb6cfd804d => 'Suche nach Name, E-Mail…';

  @override
  String get legacyUi1c1d641fe8 => 'Suche nach Name, Platte, IMEI oder VIN';

  @override
  String get legacyUife32b8f32a => 'Suche nach Name, Plateau, IMEI…';

  @override
  String get legacyUibdc6551409 => 'Suche nach Name, Platte, VIN, IMEI, SIM…';

  @override
  String get legacyUiba20cfd893 => 'Suche nach Referenz oder Admin…';

  @override
  String get legacyUi45b6baaad3 => 'Suche nach täglichen Aufzeichnungen…';

  @override
  String get legacyUie43926680a => 'Suchgerät Logs';

  @override
  String get legacyUi26eb1d222b => 'Suchmaschinen der Art…';

  @override
  String get legacyUi98110e65a0 => 'Suche nach geladenen Logs';

  @override
  String get legacyUi48225af1f4 => 'Suche nach Logs';

  @override
  String get legacyUi20f28ed35b => 'Suchname, IMEI, SIM, Typ';

  @override
  String get legacyUic60723c651 => 'Suche nach Namen, Platte oder IMEI';

  @override
  String get legacyUi3dadc5cddf =>
      'Suche Name, Benutzername, E-Mail, Mobiltelefon, Fahrzeug, Plattform…';

  @override
  String get legacyUi0417c5f97b =>
      'Suche Name, Benutzername, E-Mail, Mobiltelefon…';

  @override
  String get legacyUi5196e5c8da => 'Suche nach Ort oder Adresse…';

  @override
  String get legacyUic3290fb221 => 'Suche nach Ort…';

  @override
  String get legacyUi60c8ce351b => 'Suche Pläne, Währung, Dauer, Preis…';

  @override
  String get legacyUie5483c71e7 => 'Suchanbieter…';

  @override
  String get legacyUi98e27d7b41 => 'Suche Referenz, Anbieter, Gegenpart…';

  @override
  String get legacyUidd77f6ecc1 => 'Suchreferenz, Anbieter, Benutzer, Fahrzeug';

  @override
  String get legacyUi0066a752cb => 'Suche Routen nach Namen';

  @override
  String get legacyUi502e6eaf2c => 'Sensoren suchen';

  @override
  String get legacyUi0cfffb61af => 'Sensoren suchen…';

  @override
  String get legacyUi233ad2b14f => 'Suche nach Thema, Nummer, Status';

  @override
  String get legacyUid320d41a03 => 'Tickets suchen';

  @override
  String get legacyUi65da39d5f0 => 'Suche nach Transaktionen…';

  @override
  String get legacyUi25dfae4e3a => 'Suche nach Trips';

  @override
  String get legacyUida80ead473 => 'Suche unlinked User…';

  @override
  String get legacyUie5b2404515 => 'Suche nach Nutzern, Fahrzeugen…';

  @override
  String get legacyUi8cdc4c0930 => 'Benutzer suchen…';

  @override
  String get legacyUi2e4b72c10c => 'Fahrzeugsuche';

  @override
  String get legacyUi1bd54471c2 => 'Suche nach Fahrzeugereignissen…';

  @override
  String get legacyUiba537c59ae =>
      'Suchfahrzeug, Platte, VIN, IMEI, SIM, Benutzer…';

  @override
  String get legacyUi4a54a9e6db => 'Suchfahrzeug, Platte, VIN, IMEI, SIM…';

  @override
  String get legacyUi5780b5d6bf => 'Suchen Fahrzeuge';

  @override
  String get legacyUi50efae1b5f =>
      'Suchen Sie nach Fahrzeugen nach Namen, Plateau, Plan…';

  @override
  String get legacyUib09b43245d => 'Fahrzeuge suchen…';

  @override
  String get legacyUif54fbca187 => 'Suchen…';

  @override
  String get legacyUifaaee5e23e => 'SIM auswählen';

  @override
  String get legacyUi69cc521201 => 'Wählen Sie ein Land';

  @override
  String get legacyUi400a58f1cc =>
      'Wählen Sie einen Bereich aus, um die Geschichte zu laden.';

  @override
  String get legacyUie216b735f0 => 'Wählen Sie zuerst einen Benutzer aus.';

  @override
  String get legacyUie965317576 => 'Wählen Sie zuerst ein Fahrzeug aus.';

  @override
  String get legacyUia72bd23c12 =>
      'Wählen Sie ein Fahrzeug, Stop-Dremel und Datum Zeitrahmen.';

  @override
  String get legacyUi29c9360313 => 'Wählen Sie Administrator';

  @override
  String get legacyUi8a152d2c3f => 'Mindestens ein erneuerbares Fahrzeug';

  @override
  String get legacyUi5573da8514 => 'Wählen Sie mindestens ein Fahrzeug aus.';

  @override
  String get legacyUi42303635fc => 'Stadt auswählen';

  @override
  String get legacyUi9915f6e5c2 => 'Farbe auswählen';

  @override
  String get legacyUia96ce92893 => 'Wählen Sie die Befehlshalle Template';

  @override
  String get legacyUi59ee76bad1 => 'Land auswählen';

  @override
  String get legacyUi74c388ab91 => 'Datum Zeitraum auswählen';

  @override
  String get legacyUi46bfa11b12 => 'Gerätetyp auswählen';

  @override
  String get legacyUidba2e6bd04 => 'Dokumenttyp auswählen';

  @override
  String get legacyUi386f8ba9d0 => 'Wählen Sie den primären Benutzer';

  @override
  String get legacyUic7a9e8ea6a => 'Auswählen des Anbieters';

  @override
  String get legacyUib350802ae1 => 'Bundesland auswählen';

  @override
  String get legacyUi905d012288 => 'Typ ausgewählt';

  @override
  String get legacyUib8a1d9de7d => 'Benutzer auswählen';

  @override
  String get legacyUie574e3a29d =>
      'Wählen Sie Fahrzeuge mit der gleichen Planwährung aus';

  @override
  String get legacyUi07f0f61db9 => 'Die ausgewählte Datei ist leer.';

  @override
  String get legacyUi9bc2575c39 => 'Senden';

  @override
  String get legacyUi0ad7c21624 => 'Senden Befehl';

  @override
  String get legacyUi9b48248439 =>
      'Senden Sie einen Befehl, um die Geschichte zu sehen.';

  @override
  String get legacyUi724aa54b02 => 'Befehl zum Fahrzeug zu senden?';

  @override
  String get legacyUic70a890d14 => 'Senden Sie eine Nachricht';

  @override
  String get legacyUia89d641794 => 'Bitte anfordern';

  @override
  String get legacyUib8ec554332 => 'ZurücksetzungsLink senden';

  @override
  String get legacyUi1aba33d6c2 => 'Tests schicken';

  @override
  String get legacyUifc552c754d => 'Test-E-Mail an Sie senden';

  @override
  String get legacyUi17b874d289 => 'Senderin';

  @override
  String get legacyUi679e8f61b9 => 'Sender Name';

  @override
  String get legacyUi73dcba5635 => 'Sensor Geschichte';

  @override
  String get legacyUia14460cfb3 => 'Sensor Geschichte Reichweite';

  @override
  String get legacyUia9bc44292f => 'Sensorische Aktionen';

  @override
  String get legacyUi18d80b838f => 'Sensor abgeschaltet werden.';

  @override
  String get legacyUi711bf35988 => 'Sensoren';

  @override
  String get legacyUi48380dd0e2 => 'Sensoren nicht verfügbar';

  @override
  String get legacyUi35f49dcfbf => 'Senden';

  @override
  String get legacyUi2d7bb03171 =>
      'Sende Befehle und Geräteantworten erscheinen hier.';

  @override
  String get legacyUi1d5d1effa9 => 'Server URL';

  @override
  String get legacyUif85e6f1bdc => 'Server Uptime';

  @override
  String get legacyUi10802e852c => 'Serverzeit';

  @override
  String get legacyUi7ef53dd844 =>
      'Service-Auslauf muss der Registrierung folgen.';

  @override
  String get legacyUi2ad34ef4cf => 'Serviceplan';

  @override
  String get legacyUi2bacd5f581 => 'Service beginnt';

  @override
  String get legacyUiaa02a8d843 => 'Motorstunden eingestellt';

  @override
  String get legacyUi837c0d47b5 => 'Setze ein Odometer';

  @override
  String get legacyUiaef97bb06a => 'Settings gerettet';

  @override
  String get legacyUi96a0dc481b => 'Einkaufen';

  @override
  String get legacyUi5e65ca08ed => 'Kurzer Titel';

  @override
  String get legacyUi4c742d5133 => 'Geofence Show ansehen';

  @override
  String get legacyUi5abbf34ba3 => 'Anzeigen Historie';

  @override
  String get legacyUi8268618610 =>
      'Animierte Pulsanzeige rund um laufende Fahrzeuge';

  @override
  String get legacyUi25911d48e0 => 'mehr zeigen';

  @override
  String get legacyUi50b47f1483 => 'Zeige Punkte von Interessensmarkern';

  @override
  String get legacyUib7f93469b9 => 'Show Route Trail zu sehen';

  @override
  String get legacyUi510904927e =>
      'Anzeigen des Fahrzeugnamens neben dem Symbol auf der Karte';

  @override
  String get legacyUi6e61e47d5c =>
      'Auf dunklen Hintergründen gezeigt. PNG, JPG, SVG und WEBP. Max 5 MB.';

  @override
  String get legacyUi39e4052ecf =>
      'Auf hellen Hintergründen gezeigt. PNG, JPG, SVG und WEBP. Max 5 MB.';

  @override
  String get legacyUi894bc414e6 => 'Unterschrift';

  @override
  String get legacyUi69c2037890 => 'Skip End';

  @override
  String get legacyUia8522e4c9d => 'Skip Start';

  @override
  String get legacyUi33dcec9ce4 => 'langsam';

  @override
  String get legacyUicf606d0913 => 'Langsamer';

  @override
  String get legacyUi339c1ea94b => 'Soziale Links';

  @override
  String get legacyUi3db7211438 => 'SIM Karten';

  @override
  String get legacyUi66758a74bc => 'Schwarze Administratoren';

  @override
  String get legacyUi3655295cb4 => 'Schwarze Geräte';

  @override
  String get legacyUi3a21e72182 => 'Schwarze Fahrer';

  @override
  String get legacyUi1e891a0102 => 'Schwarzes Team';

  @override
  String get legacyUi6d1ba980e8 => 'Schwarze Benutzer';

  @override
  String get legacyUi2512bda9e7 => 'Schwarze Fahrzeuge';

  @override
  String get legacyUi6da13addb0 => 'Quelle';

  @override
  String get legacyUi6ace449732 => 'Südlich';

  @override
  String get legacyUi2d2cb022bc => 'Geschwindigkeit';

  @override
  String get legacyUi8a14aeec13 => 'Geschwindigkeit Multiplikator';

  @override
  String get legacyUid6a0aaa660 => 'Geschwindigkeit Variation';

  @override
  String get legacyUi09a7707087 => 'manuell starten';

  @override
  String get legacyUi7e244fee11 => 'Startzeit muss vor der Endzeit sein.';

  @override
  String get legacyUia725020675 => 'Bundesland';

  @override
  String get legacyUi4e5c9805af => 'Bundesland (optional)';

  @override
  String get legacyUic01247416e => 'Bundesland ist erforderlich';

  @override
  String get legacyUiedde30a0b6 => 'Der Status : ';

  @override
  String get legacyUia0539c7e7a =>
      'Die Statusverteilung ist für diesen Bereich nicht verfügbar.';

  @override
  String get legacyUie4fe064446 => 'Stopp Minuten';

  @override
  String get legacyUif32715a2f1 => 'Stoppen Marker';

  @override
  String get legacyUi5ca845e914 => 'Straße, Gebäude, Gebiet…';

  @override
  String get legacyUi4d08ec5874 => 'Stripe';

  @override
  String get legacyUi8de713bd12 => 'Sub Benutzer';

  @override
  String get legacyUi97a0373212 => 'Unter Benutzer erstellt.';

  @override
  String get legacyUi5cae4f427b => 'Sub Benutzer gelöscht.';

  @override
  String get legacyUi2cc74ff5c3 => 'unter Benutzername';

  @override
  String get legacyUie44d50f72d => 'Benutzer aktualisiert unter.';

  @override
  String get legacyUibd3159ff21 => 'Thema ist erforderlich.';

  @override
  String get legacyUi6844979e4f =>
      'Das Thema muss mindestens einen Buchstaben oder eine Zahl enthalten.';

  @override
  String get legacyUid6981f7476 => 'Unterschreiben';

  @override
  String get legacyUia547aab586 => 'Abonnieren Sie die E-Mail Updates';

  @override
  String get legacyUid7932a2917 => 'Erfolgreich';

  @override
  String get legacyUib879505819 => 'Tickets unterstützen';

  @override
  String get legacyUi848eed0fbd => 'Tags';

  @override
  String get legacyUi8c7e01ee22 => 'Tags (komma getrennt)';

  @override
  String get legacyUi1df356a49e =>
      'Tippen Sie auf die Karte oder geben Sie Koordinaten ein, um die POI.';

  @override
  String get legacyUi61ad50a9b9 => 'Ziel';

  @override
  String get legacyUi78560d88ef => 'Team aktiviert werden.';

  @override
  String get legacyUid8f82f6030 => 'Teamaktivitäten';

  @override
  String get legacyUi8aef227384 => 'Team deaktiviert werden.';

  @override
  String get legacyUi72df525608 => 'Teammitglied erstellt wurde.';

  @override
  String get legacyUi07fed9d9b3 => 'Teammitglied aktualisiert.';

  @override
  String get legacyUi0194c31b6d => 'Teamberechtigungen aktualisiert';

  @override
  String get legacyUi6730423d83 => 'Telemetrie Details';

  @override
  String get legacyUieef4095d19 => 'Telemetrieprotokolle';

  @override
  String get legacyUif8d42e6122 => 'Telemetrie Datum Bereich';

  @override
  String get legacyUi3ec1ae061c => 'Tempel';

  @override
  String get legacyUi7200f86ae5 => 'Test Mobile Push';

  @override
  String get legacyUi8b9bbdf230 => 'Push Test';

  @override
  String get legacyUi8135cd8fa3 =>
      'Der Kunde kann eine neue Anfrage erstellen. Der Fahrzeugdienst wird nicht verlängert.';

  @override
  String get legacyUidc46c2859b => 'Der Link läuft automatisch aus.';

  @override
  String get legacyUic77eaa41ef =>
      'Die Organisation, die dieser Administrator innerhalb von OpenVTS verwaltet.';

  @override
  String get legacyUi461197e42e =>
      'Die Organisation, der dieser Benutzer angehört, ist innerhalb von OpenVTS.';

  @override
  String get legacyUia491398fbb =>
      'Die Übersichtsbeantwortung enthält noch keine Chart-Punkte.';

  @override
  String get legacyUi214cddfadb =>
      'Die Übersichtsreaktion umfasst noch keine neuesten Fahrzeuge.';

  @override
  String get legacyUi9e4a7b1c4c =>
      'Der Lizenzkatalog ist nicht verfügbar. Die Redaktion ist behinderte.';

  @override
  String get legacyUiac4a475bbb =>
      'Der Server hat einen nicht unterstützten Berechtigungsverzeichnis zurückgegeben. Die Redaktion ist behinderte.';

  @override
  String get legacyUi8895c1d4b6 =>
      'Der Upload ist abgeschlossen, aber das neue Profilbild wurde vom Server nicht zurückgegeben.';

  @override
  String get legacyUidbc2f6bd85 => 'Es gibt derzeit keine Alarme verfügbar.';

  @override
  String get legacyUi9b519b14b9 =>
      'Es gibt keine Veranstaltungen an diesem Tag';

  @override
  String get legacyUi354cfe028c =>
      'Diese Änderungen gewähren global oder löschen den Zugriff. Anwenden Sie sie für dieses Teammitglied?';

  @override
  String get legacyUi0f6cc3a89c => 'Dieser Monat';

  @override
  String get legacyUi77528c94d9 => 'Dieses Jahr';

  @override
  String get legacyUi951f495b34 =>
      'Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get legacyUi9b646010b8 => 'Dieser Dateityp ist nicht erlaubt.';

  @override
  String get legacyUi1b4785331d => 'Dieser Monat';

  @override
  String get legacyUi0e606e3993 =>
      'Dieses gespeicherte Dashboard hat noch keine Widgets.';

  @override
  String get legacyUi1e191e95f4 => 'Dieses Ticket ist geschlossen.';

  @override
  String get legacyUi8866cb1e0a =>
      'Dies verwendet einen Account-Gutschrift, wenn das Fahrzeug berechtigt ist.';

  @override
  String get legacyUi7b72883e07 => 'Diese Woche';

  @override
  String get legacyUi261bd2f51b => 'Tickets Gespräch';

  @override
  String get legacyUie1b858991f => 'Tickets erstellt wurden.';

  @override
  String get legacyUi61322c9a86 => 'Ticket Details';

  @override
  String get legacyUif1e8e34245 => 'Ticketdetails sind nicht verfügbar';

  @override
  String get legacyUiaa27494c39 => 'Ticket Status aktualisiert.';

  @override
  String get legacyUiedcd363083 => 'Timing aus';

  @override
  String get legacyUi768e0c1c69 => 'Titel';

  @override
  String get legacyUie39bf0152d => 'Heute Entfernung';

  @override
  String get legacyUif43482f042 => 'Heute ist Eng. Stunden';

  @override
  String get legacyUi7adacb5405 => 'Toggle Status';

  @override
  String get legacyUi6d91e0bb03 => 'Toleranz';

  @override
  String get legacyUid1bbcb6c01 => 'Toleranz (in Metern)';

  @override
  String get legacyUi63cfb27f40 => 'Top Kunden';

  @override
  String get legacyUibc6debbc28 => 'Top Performance Assets';

  @override
  String get legacyUib25928c699 => 'Gesamt';

  @override
  String get legacyUia672e7faed => 'Vollständige Eng. Stunden';

  @override
  String get legacyUie9511a6560 => 'Gesamt empfangen';

  @override
  String get legacyUia028fce203 => 'Gesamt Benutzer';

  @override
  String get legacyUi5bcce6c936 => 'Gesamt Fahrzeuge';

  @override
  String get legacyUi7b777b27e0 => 'Gesamte Motorstunden';

  @override
  String get legacyUi8578188376 => 'Gesamtlogs';

  @override
  String get legacyUi0538b10824 => 'Link QR Track';

  @override
  String get legacyUi070fb0b6ea => 'Track Link gelöscht.';

  @override
  String get legacyUief1f899cb2 => 'Transaktionsdetails';

  @override
  String get legacyUi06d8ffe653 => 'Transaktion ID';

  @override
  String get legacyUi105b1510d9 =>
      'Transaktionsaktivität wird hier angezeigt, wenn verfügbar.';

  @override
  String get legacyUid016e453e5 => 'Transaktionsdetails';

  @override
  String get legacyUiab39260fea => 'Übergangsformen';

  @override
  String get legacyUic10d76c9a4 => 'Transport ist';

  @override
  String get legacyUie82c27ca1d => 'Trip abgesagt';

  @override
  String get legacyUi4a9e77914e =>
      'Versuchen Sie einen anderen Namen oder eine andere Platte.';

  @override
  String get legacyUi4e653834fa =>
      'Versuchen Sie eine andere Suche oder Filter.';

  @override
  String get legacyUi39d6420eaa => 'Versuchen Sie einen anderen Suchbegriff';

  @override
  String get legacyUi0ba628a33e => 'Versuchen Sie einen anderen Suchbegriff.';

  @override
  String get legacyUi10239b38b5 =>
      'Versuchen Sie, die aktuellen Filter oder die Suchabfrage anzupassen.';

  @override
  String get legacyUi2253479cff => 'Versuchen Sie, Ihre Filter anzupassen.';

  @override
  String get legacyUie3f4c649b5 =>
      'Versuchen Sie einen anderen Namen oder eine andere Plattennummer.';

  @override
  String get legacyUi10f570e880 =>
      'Ändern Sie die Filter oder die Suchabfrage.';

  @override
  String get legacyUif28432df1f => 'Versuchen Sie, die Filter zu wechseln.';

  @override
  String get legacyUi3c86b09439 =>
      'Versuchen Sie, die Suche oder Filter zu ändern.';

  @override
  String get legacyUi0ba0bd18bf =>
      'Versuchen Sie, die Such- oder Statusfilter zu löschen.';

  @override
  String get legacyUi7a2fe508f6 =>
      'Versuchen Sie es zu erfrischen. Wenn dies weiterhin der Fall ist, hat Ihr Konto möglicherweise noch keine Benachrichtigungspräferenzen.';

  @override
  String get legacyUia0b470cb00 => 'Twitter / X';

  @override
  String get legacyUi8981df4d6a => 'Twitter/X';

  @override
  String get legacyUi3deb745651 => 'Typ';

  @override
  String get legacyUie298b0ec36 => 'Typ ';

  @override
  String get legacyUi4b3072dd4e => 'Befehlsart Payload';

  @override
  String get legacyUi5712bb4ea1 => 'Typ manuell';

  @override
  String get legacyUi968be8d576 =>
      'Es ist nicht möglich, das Passwort zu ändern.';

  @override
  String get legacyUi1da33a6b30 => 'Unfähig, Städte zu belasten.';

  @override
  String get legacyUia4c5468d38 =>
      'Keine Möglichkeit, die Details des Unternehmens zu laden.';

  @override
  String get legacyUicbae41853b => 'Nicht in der Lage, Form Optionen zu laden.';

  @override
  String get legacyUid06763ac1a => 'Unfähig, Staaten zu belasten.';

  @override
  String get legacyUia471ebf750 => 'Nicht in der Lage, Benutzer zu laden.';

  @override
  String get legacyUibf0bc28bdb => 'Unfähig, Fahrzeuge zu beladen.';

  @override
  String get legacyUid73d7a7c96 => 'Datei. öffnen nicht möglich';

  @override
  String get legacyUi8ace6e9280 =>
      'Es ist nicht möglich, den Bild-Picker zu öffnen.';

  @override
  String get legacyUidcbaa0588e =>
      'Es ist nicht möglich, die Navigation für dieses Fahrzeug zu öffnen.';

  @override
  String get legacyUi14fdbab84b => 'Unmöglich, diesen Anhang zu öffnen.';

  @override
  String get legacyUia457295e9f =>
      'Es ist nicht möglich, das ausgewählte Bild zu lesen.';

  @override
  String get legacyUi9e97e5bfed => 'Keine Möglichkeit, Benutzer zu erfrischen.';

  @override
  String get legacyUi800f200671 =>
      'Keine Möglichkeit, den Status zu aktualisieren.';

  @override
  String get legacyUice1c9c972b =>
      'Es ist nicht möglich, den Status eines Teammitglieds zu aktualisieren.';

  @override
  String get legacyUib5f12c7d4f => 'Kein Update für Teammitglieder möglich.';

  @override
  String get legacyUia046b8ac56 =>
      'Es ist nicht möglich, den Server URL zu aktualisieren.';

  @override
  String get legacyUi896bfd3a9a => 'Unverleiht';

  @override
  String get legacyUi7be6acc7f8 => 'Unerwünschte Nutzer?';

  @override
  String get legacyUi05027a8753 => 'Unerwünschter Benutzer';

  @override
  String get legacyUi2d5a96092e => 'Unbewaffnetes Fahrzeug';

  @override
  String get legacyUi39fc721248 => 'Rückgängig';

  @override
  String get legacyUice77c2f42c => 'Einzigartige Code';

  @override
  String get legacyUif6b935ab33 => 'Einheit';

  @override
  String get legacyUi07b032b56f => 'Ungelesen';

  @override
  String get legacyUi100cb4d890 => 'Nicht unterstützte Dateitypen.';

  @override
  String get legacyUicb9925a338 =>
      'Nicht unterstütztes Format. Verwenden Sie PNG, JPG, JPEG oder WEBP.';

  @override
  String get legacyUi99974d3476 => 'Widget nicht unterstützt';

  @override
  String get legacyUieb27a190c0 => 'Unkontrolliert';

  @override
  String get legacyUi61dcf34e70 => 'Passwort aktualisieren';

  @override
  String get legacyUieae1f5caf5 => 'Aktualisierter Status';

  @override
  String get legacyUif2f8570ddd => 'Aktualisiert';

  @override
  String get legacyUi22714274a4 => 'Aktualisiert am';

  @override
  String get legacyUi8bdf057f91 => 'Hochladen';

  @override
  String get legacyUi9e2628eec4 => 'Dokument hochladen';

  @override
  String get legacyUidcad7d982a =>
      'Laden Sie ein Dokument hoch, um zu beginnen.';

  @override
  String get legacyUi73183a7050 => 'Dokument hochladen';

  @override
  String get legacyUid714896782 =>
      'Laden Sie die Dokumente für dieses Fahrzeug hoch.';

  @override
  String get legacyUi4b87ccd949 =>
      'Laden Sie Treiberdateien wie Lizenz- oder Identitätsnachweise hoch.';

  @override
  String get legacyUi6aafa80cab => 'Uptime';

  @override
  String get legacyUif1f71137de =>
      'Verwenden Sie ein starkes, einzigartiges Passwort';

  @override
  String get legacyUid81b6af542 => 'Nutzen Sie alle';

  @override
  String get legacyUi5895bc72eb =>
      'Verwenden Sie für regionale Standardwerte wie Währung, Zeitzone und Routing.';

  @override
  String get legacyUi81c9245d46 => 'Benutzer Tickets';

  @override
  String get legacyUi81939432dd => 'Benutzer Aktionen';

  @override
  String get legacyUi0abfc13cb8 => 'Benutzer zugewiesen werden.';

  @override
  String get legacyUi6188702f9e => 'Benutzer erstellt und ausgewählt';

  @override
  String get legacyUi0ba72d0bce => 'Benutzer gelöscht.';

  @override
  String get legacyUi8fd72dd6f9 => 'Benutzer werden benötigt';

  @override
  String get legacyUi5ed13310cc => 'Benutzer ist erforderlich.';

  @override
  String get legacyUib0b238b57a => 'Benutzerberechtigungen aktualisiert';

  @override
  String get legacyUia42cd2f9d5 => 'Benutzer nicht zugeordnet.';

  @override
  String get legacyUi2355aced23 => 'Benutzer aktualisiert werden.';

  @override
  String get legacyUi84c29015de => 'Benutzername';

  @override
  String get legacyUib1974b83bc => 'Benutzername (optional)';

  @override
  String get legacyUi2c7ab350b3 => 'E-Mail oder Benutzername';

  @override
  String get legacyUi73dbef356e => 'VIN (Optional zu wählen)';

  @override
  String get legacyUi39852971ee => 'VIN Nummern';

  @override
  String get legacyUia4aefa35c3 => 'Gültig';

  @override
  String get legacyUi8dce170de2 => 'Wert';

  @override
  String get legacyUi7bac966778 => 'Fahrzeug / Plan';

  @override
  String get legacyUi43188a5960 => 'Fahrzeug Event Detail';

  @override
  String get legacyUi2d80c33ed3 => 'Fahrzeug Ereignisse';

  @override
  String get legacyUi4d461104bf => 'Fahrzeug Ablauf';

  @override
  String get legacyUi9e47ccbff4 =>
      'Fahrzeug IMEI ist erforderlich, um Ereignisse zu laden.';

  @override
  String get legacyUi2b51e72835 =>
      'Fahrzeug IMEI ist erforderlich, um Sensoren zu laden.';

  @override
  String get legacyUief04c2235a =>
      'Fahrzeug IMEI ist erforderlich, um Telemetrie-Logs zu laden.';

  @override
  String get legacyUi62dc158d0e => 'Fahrzeuglabel';

  @override
  String get legacyUicb4e4154e4 => 'Fahrzeug Ziel';

  @override
  String get legacyUi92dc53a1bc => 'Fahrzeugname';

  @override
  String get legacyUi441399c250 => 'Fahrzeug Auswahl';

  @override
  String get legacyUi2d6ca00998 => 'Fahrzeugtyp';

  @override
  String get legacyUi5c931770ef => 'Fahrzeug Aktionen';

  @override
  String get legacyUi6ac26355c9 =>
      'Fahrzeugaktivität und Systemlogs werden hier angezeigt.';

  @override
  String get legacyUi4e4942337f => 'Fahrzeug und Plan';

  @override
  String get legacyUi6ec60a25f7 => 'Fahrzeug abgegeben werden.';

  @override
  String get legacyUia31471cef9 =>
      'Fahrzeugaufträge oder Fahrzeugaktualisierungen werden hier angezeigt.';

  @override
  String get legacyUib7975a2537 => 'Fahrzeug gelöscht.';

  @override
  String get legacyUiff47117f38 => 'Fahrzeugdetails';

  @override
  String get legacyUia1fbfba50c => 'Fahrzeugdetails sind nicht verfügbar.';

  @override
  String get legacyUi79c500fa20 => 'Fahrzeug Event Datei Range';

  @override
  String get legacyUie981db4fa0 => 'Fahrzeug-Events werden hier erscheinen.';

  @override
  String get legacyUi7eefc642f4 => 'Fahrzeuggruppe';

  @override
  String get legacyUi5cd0230ee5 => 'Fahrzeug-ID fehlt nicht';

  @override
  String get legacyUi39ea43c097 => 'Fahrzeugidentifikationsnummer';

  @override
  String get legacyUida83429197 => 'Fahrzeugname';

  @override
  String get legacyUi750a5503ac => 'Fahrzeugposition';

  @override
  String get legacyUi40a1e7dd80 =>
      'Fahrzeug-Dokumentation ist nicht verfügbar.';

  @override
  String get legacyUi686853d97d => 'Fahrzeug-Verlängerung Zahlung eingereicht';

  @override
  String get legacyUie1071916e2 => 'Fahrzeugverlängerung registriert.';

  @override
  String get legacyUibf31403ac2 => 'Fahrzeugbereich';

  @override
  String get legacyUi3c760a5151 => 'Fahrzeugdienst';

  @override
  String get legacyUi9aafada9ec =>
      'Fahrzeugrevision nicht verfügbar. Reload vor der Redaktion.';

  @override
  String get legacyUia0d9ad9324 => 'Fahrzeug-Service aktualisiert';

  @override
  String get legacyUi97d4120359 => 'Fahrzeugdienstleistungen';

  @override
  String get legacyUif9709ba7c4 =>
      'Die Fahrzeugtelemetrie aktualisiert den Fortschritt automatisch. Die manuelle Fertigstellung ist nur für den aktuellen Halt verfügbar.';

  @override
  String get legacyUi9644381920 => 'Fahrzeugtyp';

  @override
  String get legacyUi8b26242493 => 'Fahrzeugtyp Filter';

  @override
  String get legacyUi2a37343d0a => 'Fahrzeug nicht zugewiesen.';

  @override
  String get legacyUif28657d034 => 'Fahrzeug nicht verfügbar';

  @override
  String get legacyUi917981e400 => 'Fahrzeug aktualisiert werden.';

  @override
  String get legacyUi02236966b5 => 'betroffene Fahrzeuge';

  @override
  String get legacyUi776abb6631 => 'Fahrzeuge zugewiesen';

  @override
  String get legacyUi433457e28d => 'Fahrzeuge konnten nicht geladen werden.';

  @override
  String get legacyUi03128bed90 => 'Überprüfung';

  @override
  String get legacyUiaed3b8c6a7 => 'Verifiziert';

  @override
  String get legacyUidda6ac27b9 => 'Überprüfen';

  @override
  String get legacyUi69bd4ef9fb => 'Ansehen';

  @override
  String get legacyUi5b9306d29c => 'Ansehen Zahlungen';

  @override
  String get legacyUie3c9374cd6 => 'Alle Trips ansehen';

  @override
  String get legacyUib1614cb4e6 => 'Ansehen / Download';

  @override
  String get legacyUi1b6cc58781 => 'Verstöße durch Schwere';

  @override
  String get legacyUi1fe59390ac => 'sichtbar';

  @override
  String get legacyUi4fc5a421da => 'sichtbar für admin';

  @override
  String get legacyUi1448afee1d => 'Sehbar für den Fahrer';

  @override
  String get legacyUib60862f485 => 'Wallet';

  @override
  String get legacyUic4fe2a7498 => 'WEB Push';

  @override
  String get legacyUi2e8a57cc5c => 'WEB WEB WEB';

  @override
  String get legacyUib32233ad82 => 'Webseite URL';

  @override
  String get legacyUica976c5dc6 => 'Wochenvergleich';

  @override
  String get legacyUidd322f2dc7 => 'Westlich';

  @override
  String get legacyUib336fc5587 => 'WhatsApp';

  @override
  String get legacyUi16ec75e229 => 'Wer die Empfänger in der Inbox sehen.';

  @override
  String get legacyUi682d44be54 => 'Mit Gerät';

  @override
  String get legacyUi0a58e1d0a2 => 'Schreiben Sie eine Antwort';

  @override
  String get legacyUi126cd2cd36 => 'Schreiben Sie eine Antwort…';

  @override
  String get legacyUib58c0082b4 => 'Ihr seid alle gefangen.';

  @override
  String get legacyUi558865a16f => 'Youtube zu';

  @override
  String get legacyUid3639ca4df =>
      'Ihr Konto hat keine Berechtigung, diesen Abschnitt anzuzeigen.';

  @override
  String get legacyUice100fe123 =>
      'Ihre Veränderungen werden verloren gehen. Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get legacyUi9b3cbed5c4 => 'Zoom';

  @override
  String get legacyUi4fc05f2763 => 'Zoom auf';

  @override
  String get legacyUia4ae4b24a1 => 'Zoom aus';

  @override
  String get legacyUib6958e3c52 => 'Apikey oder Benutzername';

  @override
  String get legacyUib5f203a910 => 'CMDId';

  @override
  String get legacyUif05135d639 => 'Versicherung, Erlaubnis';

  @override
  String get legacyUid127ec8ef2 => 'jane@company.com';

  @override
  String get legacyUi216fb6179a => 'km/h, C, V';

  @override
  String get legacyUi7252f9e8d5 => 'Letzte 7 Tage';

  @override
  String get legacyUibbdead93fb => 'Lizenz, Identität und Genehmigung';

  @override
  String get legacyUid7cb0327fd => 'Lizenz, Versicherung';

  @override
  String get legacyUica62660225 => 'noreply@example.com';

  @override
  String get legacyUid043e53c7d => 'Kette';

  @override
  String get legacyUi11c8ce1244 => 'recipient@example.com';

  @override
  String get legacyUi4b329f8934 => 'Geschwindigkeit, Kraftstoff';

  @override
  String get legacyUi65e012062c => 'support@example.com';

  @override
  String get legacyUi0bd41b4761 => 'Dieser Monat';

  @override
  String get legacyUie92d4d638a => 'WK / MO';

  @override
  String get legacyUia126722ec0 => 'Aufmerksamkeit braucht';

  @override
  String get legacyUi51eab2420d => 'Dispatcher Aktionen';

  @override
  String get legacyUi8bdea32153 => 'Noch keine Aktivität.';

  @override
  String get legacyUi05e3a866c3 =>
      'Der Zeitplan wurde gespeichert, aber einige Reisen konnten nicht generiert werden.';

  @override
  String get legacyUi2924d70976 => 'Datum nur';

  @override
  String get legacyUi63f39eeeb7 => 'Festzeit festgelegt';

  @override
  String get legacyUi6930391c64 => 'Zeit Schloss';

  @override
  String get legacyUi601d153162 => 'Viele Tage';

  @override
  String get legacyUif61eadaf15 => 'In Bearbeitung';

  @override
  String get legacyUia1bf92eff4 => 'abgesagt';

  @override
  String get legacyUic7dfb6f1d9 => 'Pausen';

  @override
  String get legacyUi90303d8df2 => 'Endet';

  @override
  String get legacyUi59f1111618 => 'Auf Trip';

  @override
  String get legacyUi2b613fb829 => 'Keine Zuweisung';

  @override
  String get legacyUib564001a58 => 'verpasst';

  @override
  String get legacyUi736d1eee8e => 'Fahrzeug inaktiv';

  @override
  String get legacyUif4330844fd => 'Fahrzeuglizenz blockiert';

  @override
  String get legacyUiabf81c35d4 => 'Fahrer erforderlich';

  @override
  String get legacyUi2c9c1f7914 => 'Nicht verfügbar';

  @override
  String get legacyUi8e9f1d6e54 => 'nicht begonnen';

  @override
  String get legacyUi4310ed540c => 'Spätes';

  @override
  String get legacyUiaccac60339 => 'Fahrer Ausnahme';

  @override
  String get legacyUi6b535fa681 => 'Keine Telemetrie';

  @override
  String get legacyUi38a9e21ed9 => 'Route Abweichung';

  @override
  String get legacyUi1f5a1abf2f => 'Vollständige';

  @override
  String get legacyUi5a436b7939 => 'Hinweis hinzufügen';

  @override
  String get legacyUi65c821a596 => 'Live';

  @override
  String get legacyUi189cc40c22 => 'Stall';

  @override
  String get legacyUi41c8e43d9e => 'Fahrzeug GPS';

  @override
  String get legacyUic1220e845b => 'Flottenmanager';

  @override
  String get legacyUi601f5ff70b => 'System Automatisierung';

  @override
  String get legacyUi8b57ec8c92 => 'Auftragsbildung geschaffen';

  @override
  String get legacyUi368e5b125f => 'Auftragsbeitrag anerkannt';

  @override
  String get legacyUid00c8926f5 => 'Trip Auto startet';

  @override
  String get legacyUic4b75c3924 => 'Trip Auto abgeschlossen';

  @override
  String get legacyUif98c835c4f => 'Trip Driver abgeschlossen';

  @override
  String get legacyUi4bb573b356 => 'Auto stoppt ankommen';

  @override
  String get legacyUi52cd528ad4 => 'Auto abgeschlossen';

  @override
  String get legacyUicf338ebe5c => 'Fahrer stoppen fertig';

  @override
  String get legacyUi7ef2940c95 => 'Route Abweichung begonnen';

  @override
  String get legacyUi55d93aed45 => 'Route Abweichung gelöscht';

  @override
  String get legacyUi654c568718 => 'Keine Telemetrie gestartet';

  @override
  String get legacyUi66676d64b0 => 'Keine Telemetrie-Bereinigung';

  @override
  String get legacyUi2a398797b5 => 'Überstürzen beginnt';

  @override
  String get legacyUif7d315eb62 => 'Überstürzen Cleared';

  @override
  String get legacyUia22d66c857 => 'gekommen';

  @override
  String get legacyUi5a000ad7bd => 'Skipper';

  @override
  String get legacyUi4028c0c8b4 => 'Not verfügbar';

  @override
  String get legacyUi5f174de1cc => 'Beweis';

  @override
  String get legacyUi4e91ee6122 => 'Rechnung Timezone';

  @override
  String get legacyUi4dda6a4505 => 'Gesamt Trips';

  @override
  String get legacyUi523baab918 => 'Nächster';

  @override
  String get legacyUicc6e7b6a29 => 'Verspätet';

  @override
  String get legacyUie9fab1cf3a => 'In der Zeit abgeschlossen Trips';

  @override
  String get legacyUibbb47a7157 => 'Prozentsatz der Zeit';

  @override
  String get legacyUi944b223791 => 'Entfernung km';

  @override
  String get legacyUi7c9352eed6 =>
      'Eine kurze Nachricht wird mit der aktuellen SMTP config gesendet.';

  @override
  String get legacyUid173234df0 =>
      'ACC steht für Wire/ACC. Motion bedeutet Bewegung Fallback.';

  @override
  String get legacyUi598ed2889b => 'Zugangsberechtigungen';

  @override
  String get legacyUi9a6d95b0c5 => 'Aktive Konten';

  @override
  String get legacyUi8d00c06a55 =>
      'Aktivität, Fahrzeugereignis und Telemetrie-Logs';

  @override
  String get legacyUi61cc55aa04 => 'Hinzufügen';

  @override
  String get legacyUiee01d7c402 => 'Hinzufügen eines neuen Administrators';

  @override
  String get legacyUib9b1e23f27 => 'Hinzufügen eines neuen Benutzers';

  @override
  String get legacyUif2f8674f8a => 'Ein neues Fahrzeug hinzufügen';

  @override
  String get legacyUi23a75918ab => 'Adoption & Wachstum';

  @override
  String get legacyUi80643ec204 => 'Fortgeschrittene Reinigung';

  @override
  String get legacyUicf963e5241 => 'Fortgeschrittene Filter';

  @override
  String get legacyUi3aea7b29d9 =>
      'Erweiterte Berichtsfunktionen sind in der öffentlichen Demo nicht verfügbar. Melden Sie sich mit einem OpenVTS-Konto an, um Flottenberichte auszuführen, zu bearbeiten, zu visualisieren und zu exportieren.';

  @override
  String get legacyUi056677c12f => 'Warnung vor Schwere';

  @override
  String get legacyUif89ae580e8 => 'Alle Schauspieler';

  @override
  String get legacyUiaeae2d71be => 'Alle Warnungen';

  @override
  String get legacyUic0e8e58c1a => 'Alle Quellen';

  @override
  String get legacyUic1cbbe0c5d => 'Erlaubte Abweichung';

  @override
  String get legacyUi826499f6b1 =>
      'Die jährliche Abdeckung und der Kundenservice sind getrennt.';

  @override
  String get legacyUi40e69b5db3 => 'zugewiesen Fahrzeug';

  @override
  String get legacyUi6771ade6e8 => 'Anhänge';

  @override
  String get legacyUi52b258c824 =>
      'Beschreiben Sie kurz das Problem und fügen Sie Dateien bei Bedarf hinzu.';

  @override
  String get legacyUi2f3b5c55bc => 'Browse';

  @override
  String get legacyUi00189ab9b2 => 'CSV Tempel';

  @override
  String get legacyUi19db82215d =>
      'Ändern Sie Ihr Passwort, um den Zugriff auf Ihr Konto zu sichern.';

  @override
  String get legacyUi3f657f29e6 => 'Wählen Sie ein neues Passwort';

  @override
  String get legacyUicbd1538094 =>
      'Wählen Sie aus, wie Fahrzeugwarnungen, Überstufen-Ereignisse und Geofence-Ereignisse zu Ihnen gelangen.';

  @override
  String get legacyUic7cd13c042 =>
      'Wählen Sie die Seiten und Berichte, die diesem Benutzer zur Verfügung stehen. Änderungen beschränken auch den Zugriff, den sie Subbenutzern gewähren können.';

  @override
  String get legacyUibe10f5c042 =>
      'Wählen Sie aus, was dieses Mitglied anzeigen, bearbeiten und löschen kann. Eigen gilt für ihre Datensätze; Global gilt für Ihr Konto.';

  @override
  String get legacyUi7834f4a6f4 =>
      'Wählen Sie aus, wo Warnungen für diese Benachrichtigungsgruppe geliefert werden.';

  @override
  String get legacyUic23350ccde => 'Befehls Detail';

  @override
  String get legacyUib2c253ba1c =>
      'Füllen Sie die Abschnitte unten aus. Die erforderlichen Felder sind mit einem Sternchen (*) markiert.';

  @override
  String get legacyUia2b4ac96b2 =>
      'Abgeschlossene Trips nach Service-Datum. Die kommenden Aufgaben sind in Trips verfügbar.';

  @override
  String get legacyUib3feb31fcb => 'Konfigurieren Sie Ihren Bericht';

  @override
  String get legacyUi878b163022 => 'Bestätigung der Reinigung';

  @override
  String get legacyUi9041d3c666 =>
      'Kontaktieren Sie Ihren Administrator, um Fahrzeuge zu zuweisen.';

  @override
  String get legacyUi8e2fc0ffdc =>
      'Erstellen Sie ein kompaktes Login-Profil mit kontrollierter Zugriff.';

  @override
  String get legacyUi93c1ed632d =>
      'Erstellen und verwalten Sie Geofencen, Interessenspunkte und Routen.';

  @override
  String get legacyUie4781f0bde =>
      'Erstellen und verwalten Sie operative Routenkorridore.';

  @override
  String get legacyUi6571e94148 =>
      'Erstellen Sie sichere öffentliche Links für die Live-Fahrzeugverfolgung.';

  @override
  String get legacyUie09271eeb7 => 'Erstellt ';

  @override
  String get legacyUidb0d2488de => 'Aktuelle Zuweisung';

  @override
  String get legacyUif8ece934c7 => 'Tägliche Gesamtdistanz';

  @override
  String get legacyUicb47dca7e3 => 'Tägliche Gesamtwerte für ausgewählte Range';

  @override
  String get legacyUi71d6e89bcc => 'Tag vs Nacht Fahren';

  @override
  String get legacyUi2f3c38363d => 'POI löschen';

  @override
  String get legacyUi30c6c6352a => 'Geofence löschen';

  @override
  String get legacyUic6f82fca90 => 'Route löschen';

  @override
  String get legacyUie543c4fd0c => 'Demo Workspace • Read-only';

  @override
  String get legacyUi50dd7fb720 => 'Geräte Config';

  @override
  String get legacyUi0cf40756a6 =>
      'Zeichnen und verwalten Sie operative Grenzen.';

  @override
  String get legacyUi243f6cfeec => 'Kilometer gefahren';

  @override
  String get legacyUie30d463652 => 'Details zum Fahrer sind nicht verfügbar.';

  @override
  String get legacyUi251b80c58c => 'E-Mail Abonnement';

  @override
  String get legacyUibe482973b9 => 'Ermöglicht SMTP';

  @override
  String get legacyUi21685f000f =>
      'Beenden Sie diese Sitzung auf diesem Gerät.';

  @override
  String get legacyUide4f0c9387 => 'Filter für Veranstaltungen';

  @override
  String get legacyUi6e74f5ccbd => 'Veranstaltungen nach Typ';

  @override
  String get legacyUi74bbe75120 => 'bald auslaufen';

  @override
  String get legacyUi8d00705083 => 'Ablauf Datum';

  @override
  String get legacyUi0da7bfa1a0 => 'Ablaufdatum (optional)';

  @override
  String get legacyUi86baf678e1 => 'Versagen der Räder';

  @override
  String get legacyUi2b1d93a2c6 => 'Filter Aktivitätslogs';

  @override
  String get legacyUi9a4184cef3 =>
      'Filtern nach Administrator und Datumbereich.';

  @override
  String get legacyUi96e578211a => 'Filter';

  @override
  String get legacyUi5360d40661 => 'Flotte OS';

  @override
  String get legacyUi03d25e01e5 => 'Generieren aus der Suche';

  @override
  String get legacyUi4d8abbdc5d => 'Generieren Sie einen Bericht';

  @override
  String get legacyUie16305f8b0 => 'Generation gescheitert';

  @override
  String get legacyUid81feb6ae1 => 'Erhalten Sie Geschichte';

  @override
  String get legacyUi6fa6308619 =>
      'Benachrichtigen Sie sich, wenn zugewiesene Fahrzeuge abweichen.';

  @override
  String get legacyUi4b6d6a3015 => 'Wichtig';

  @override
  String get legacyUic5288872fd =>
      'Inaktive Routen bleiben archiviert, aber sichtbar.';

  @override
  String get legacyUi44caf74675 => 'Inbox zu';

  @override
  String get legacyUi3f33f2e865 =>
      'Fügen Sie den vollständigen Pfad ein, z. B. http://192.168.1.10:3000/api';

  @override
  String get legacyUi1919090902 => 'Letzter Login: ';

  @override
  String get legacyUi1c747b4f98 => 'Letzte Server-Aktion';

  @override
  String get legacyUi9e1bba7129 => 'Letzte Periode';

  @override
  String get legacyUi72da77c7b7 =>
      'Live-Koordinaten sind für dieses Fahrzeug nicht verfügbar.';

  @override
  String get legacyUi3e893cdfd5 => 'Lade-Geräte Typen und Anbieter…';

  @override
  String get legacyUi93fe7c05af => 'Dokument types werden geladen…';

  @override
  String get legacyUi75e940ee30 => 'Ladegeschichte';

  @override
  String get legacyUi59c3981787 => 'Laden der Geschichte…';

  @override
  String get legacyUibbe4cbd55c => 'Profil werden geladen';

  @override
  String get legacyUica88017dfa => 'Laden Sie den Status der Abonnement-…';

  @override
  String get legacyUid1ccf4c3e4 => 'Fahrzeuge werden geladen…';

  @override
  String get legacyUif4e14815b1 => 'Login als Admin';

  @override
  String get legacyUi353bd1ef01 => 'Logs nach Kategorie';

  @override
  String get legacyUib2af2f11de => 'Logs nach Niveau';

  @override
  String get legacyUi8c97e4f07d =>
      'Verwalten Sie Treiber und Sub-Benutzer, die mit Ihrer Flotte verknüpft sind.';

  @override
  String get legacyUi41948edc3a =>
      'Verwalten Sie Treiber, Aufgaben, Dokumente und Aktivitäten.';

  @override
  String get legacyUi93b23afae0 =>
      'Verwaltung wichtiger Standorte und operative Punkte.';

  @override
  String get legacyUi68669149c0 =>
      'Verwalten Sie Sub-Benutzer und Fahrzeugzugriff.';

  @override
  String get legacyUi9fcd87c64d => 'Verwalten Sie Abonnement-Preispläne';

  @override
  String get legacyUi274ef56d8e =>
      'Transaktionen verwalten und Fahrzeugabonnements erneuern';

  @override
  String get legacyUiff92dafaaf =>
      'Verwenden Sie Benutzer, Login-Zugriff, Kontakte und zugewiesene Fahrzeuge.';

  @override
  String get legacyUib42578bf99 =>
      'Manuelle Zahlungen aktualisieren Transaktionen und Analysen nach erfolgreicher Einreichung.';

  @override
  String get legacyUi421878a774 => 'Datenkarte © Google';

  @override
  String get legacyUi2cf55e0f5b => 'Karte Details';

  @override
  String get legacyUi9a3aa11de5 => 'Karte Typ';

  @override
  String get legacyUi09d3670056 => 'Max 10 MB. Blockiert: exe, js, html, htm';

  @override
  String get legacyUife0c6bc7dd => 'Mobile Push Diagnostik';

  @override
  String get legacyUif6f444180f =>
      'Überwachen Sie die Betriebszeiten, Abhängigkeiten und sichere Serviceaktionen';

  @override
  String get legacyUi1a63cbf994 => 'Neuer Link';

  @override
  String get legacyUia40ad15529 => 'Neues Support Ticket';

  @override
  String get legacyUi9f2d2d7331 => 'Keine User-Dokumenttypen konfiguriert.';

  @override
  String get legacyUi9ec5ec0752 =>
      'Keine aktiven Geofencen – alle geofencen inklusive.';

  @override
  String get legacyUi0a181de203 =>
      'Kein Administrator verfügbar. Erfrischen Sie und versuchen Sie es erneut.';

  @override
  String get legacyUi43f32b9b9d => 'Keine Kontaktinformationen';

  @override
  String get legacyUie55a0728f0 => 'Keine Geofensions zu preview';

  @override
  String get legacyUi115fe0fac7 => 'Keine Gruppen gefunden';

  @override
  String get legacyUida501f43fd => 'Noch keine Wachstumsdaten.';

  @override
  String get legacyUi454fe267a7 => 'Keine Metadaten';

  @override
  String get legacyUi2540cc1f1a => 'Keine erneuerungsanträge absehbar.';

  @override
  String get legacyUi7cd1d44b3c => 'Keine Aufzeichnungen gefunden.';

  @override
  String get legacyUi658e79f9dc => 'Keine Ergebnisse gefunden';

  @override
  String get legacyUif018f94f6e =>
      'Keine Zeilen entsprachen den ausgewählten Berichtsfiltern.';

  @override
  String get legacyUibddbb17fc4 => 'Keine Auswahl = Alle';

  @override
  String get legacyUi9aba7bbe44 => 'Keine Auswahl = alle Geofenzen.';

  @override
  String get legacyUifd548f1c32 =>
      'Keine Sensoren für dieses Fahrzeug konfiguriert';

  @override
  String get legacyUi162d1ddec0 => 'Keine Teamaktivität gefunden.';

  @override
  String get legacyUi8f91f15684 => 'GPS Standorte nicht gültig';

  @override
  String get legacyUi74ac3b3d0d => 'Kein Fahrzeug zugewiesen.';

  @override
  String get legacyUia26d9edac3 =>
      'Keine Fahrzeuge, die Ihrem Konto zugewiesen wurden';

  @override
  String get legacyUie4b1dbf423 => 'Keine Fahrzeuge gefunden';

  @override
  String get legacyUi6eef664840 => 'Keiner';

  @override
  String get legacyUif8ae6c8bbe => 'Nicht anerkannt';

  @override
  String get legacyUia92e15bc0a => 'Notifizierung Präferenzen';

  @override
  String get legacyUic71ffe5d22 => 'Cooldown Benachrichtigung';

  @override
  String get legacyUicb88cbc310 =>
      'Benachrichtigen Sie, wenn das Fahrzeug die Strecke verlässt';

  @override
  String get legacyUi0049196b0b => 'Nudge 10 m';

  @override
  String get legacyUia49d76ddc1 => 'Ein Fahrzeug';

  @override
  String get legacyUi0080aaa977 => 'Open VTS';

  @override
  String get legacyUi032a6dcfd8 =>
      'Öffnen Sie ein Support-Ticket, um das gesamte Gespräch zu überprüfen.';

  @override
  String get legacyUi50f8c47b2b => 'Offen in der Navigation';

  @override
  String get legacyUi89202c7fd8 => 'Weitere Dokumente';

  @override
  String get legacyUi27b4bf6d1b =>
      'Ausgehende E-Mails verwenden diesen Server, wenn sie aktiv sind.';

  @override
  String get legacyUi619d7adc2c =>
      'Die Zahlung wird sofort in der Transaktionsliste angezeigt.';

  @override
  String get legacyUidc32a816e9 =>
      'Historische Zeilen, die älter sind als die Aufbewahrungsfrist, werden dauerhaft entfernt.';

  @override
  String get legacyUic2ff2762ca => 'Bitte wählen Sie Datei aus';

  @override
  String get legacyUi3585d74456 => 'Aktuelle Expiration bewahren';

  @override
  String get legacyUia9a96ec019 => 'Primär';

  @override
  String get legacyUi668c4636aa => 'Nachweis der Lieferung';

  @override
  String get legacyUif702b26481 => 'Ranking nach Transaction Count';

  @override
  String get legacyUid03c65244f => 'Neuberechnen aus Plan';

  @override
  String get legacyUi72d5617f3f => 'jüngste Aktivitäten';

  @override
  String get legacyUi255e5788a2 => 'Ihr Konto wiederherstellen';

  @override
  String get legacyUi505dddc915 => 'Erfrischung';

  @override
  String get legacyUi54dd5046d0 =>
      'Das Erfrischen ersetzt Ihre aktuellen, nicht gespeicherten Benachrichtigungsbearbeitungen durch die neuesten Servereinstellungen.';

  @override
  String get legacyUi199ed09ba9 => 'Zugangsbericht';

  @override
  String get legacyUibd7b4f006d => 'Berichten Sie ein Thema';

  @override
  String get legacyUi8115c55b47 => 'Berichte sind im Demo-Modus eingeschränkt';

  @override
  String get legacyUi6b5890ba0b =>
      'Bitten und bestätigen Sie OTP um Ihre E-Mail-Adresse und WhatsApp-Nummer zu überprüfen.';

  @override
  String get legacyUif7194e6a0d => 'Anfragen';

  @override
  String get legacyUif25bbab45d => 'Einnahmeprognose';

  @override
  String get legacyUiec40affa3e => 'Einnahmen Trend';

  @override
  String get legacyUic53c3605a0 =>
      'Überprüfung von Kundenverlängerungsanfragen. Bestätigen Sie nur Zahlungen, die tatsächlich außerhalb der App erhalten wurden.';

  @override
  String get legacyUiffbfe1e822 => 'Straße stoppt';

  @override
  String get legacyUi50eec1a359 => 'Rennen Ergebnis';

  @override
  String get legacyUi339225895f =>
      'Durch das Ausführen des Cleaning-Up werden die Daten dauerhaft gelöscht. Immer zuerst vorsichtig sein.';

  @override
  String get legacyUifee1dff0c6 => 'Running vs. Stopped';

  @override
  String get legacyUi0fb59422f6 => 'Samples';

  @override
  String get legacyUide6472b8d3 => 'Datumsbereich auswählen';

  @override
  String get legacyUia35cfe395a => 'Auswahl der Gruppe';

  @override
  String get legacyUi2564e1a2c5 => 'Sensor auswählen';

  @override
  String get legacyUifea7a520f3 => 'Fahrzeug auswählen';

  @override
  String get legacyUi70037936c0 => 'Wählen Sie ein Ticket';

  @override
  String get legacyUieeaf903bb8 => 'Wählen Sie zuerst ein Fahrzeug aus';

  @override
  String get legacyUiad7a8a1750 =>
      'Wählen Sie einen Administrator aus, beschreiben Sie das Problem und fügen Sie bei Bedarf Dateien hinzu.';

  @override
  String get legacyUi9bb7b69035 => 'Wählen Sie mindestens einen Staat aus';

  @override
  String get legacyUifcfe92e583 => 'Dashboard auswählen';

  @override
  String get legacyUif9f50c1c30 =>
      'Wählen Sie Fahrzeuge, Datumbereich und Filter aus, und erstellen Sie dann die Ergebnisse.';

  @override
  String get legacyUi0e40d8b0bf => 'ausgewählte Fahrzeuge';

  @override
  String get legacyUi43e146fb62 => 'Server Gesundheitskontrolle';

  @override
  String get legacyUi644899c565 =>
      'Service Expiry Controls Live Tracking. Kontaktieren Sie Ihren Administrator für die Erneuerung. Eine Verlängerungsanfrage verlängert den Service nicht, bis die Zahlung bestätigt wurde.';

  @override
  String get legacyUi5cbd584046 => 'Dienstleistungen';

  @override
  String get legacyUi758d7f7281 => 'Aktiv setzen';

  @override
  String get legacyUi7c9275ee4b => 'Inaktiv setzen';

  @override
  String get legacyUiddbe3ed1a3 => 'Set custom expiry Auslauf';

  @override
  String get legacyUi7b53693e94 => 'Share Track Links';

  @override
  String get legacyUidc1649a16c => 'Abmelden';

  @override
  String get legacyUi2f32be1dc7 => 'Unterschrift';

  @override
  String get legacyUi51070e69d1 => 'WEB Foto';

  @override
  String get legacyUi93773568cf => 'Geschwindigkeitsbegrenzung';

  @override
  String get legacyUicb672694bb => 'Staatliche Filter';

  @override
  String get legacyUi511404ce3b => 'Status Verteilung';

  @override
  String get legacyUie54e98e0cb => 'Stoppen';

  @override
  String get legacyUie48d04b2b6 =>
      'Das Stoppen von Frontend/Backend/Listener kann Sie aus der Anwendung sperren. Diese Seite ermöglicht den Start und Neustart für diese Dienste, aber Stop ist deaktiviert.';

  @override
  String get legacyUi16b45ef102 => 'Erfolg, Warten und Scheitern Teilen';

  @override
  String get legacyUi12b71c3e0f => 'Zusammenfassung';

  @override
  String get legacyUied9177cab1 => 'Metrik System';

  @override
  String get legacyUie20a879f45 =>
      'Tippen Sie auf Geofence-Benachrichtigungen bearbeiten';

  @override
  String get legacyUiac8b906fca => 'Zielfahrzeug';

  @override
  String get legacyUib644561145 => 'Telemetrie Log';

  @override
  String get legacyUi7840676a23 => 'Telemetrie Log';

  @override
  String get legacyUi4ee3736ca6 =>
      'Diese Aktion kann nicht rückgängig gemacht werden. Der Fahrer und die damit verbundenen Aufgaben werden entfernt.';

  @override
  String get legacyUi3575c0aec8 =>
      'Diese Aktion entfernt dauerhaft den Sub-Benutzer und widerruft den Fahrzeugzugriff. Dies kann nicht aufgehoben werden.';

  @override
  String get legacyUi7f3d98b829 =>
      'Dieser Link kann nicht gelöscht werden, weil seine ID fehlt.';

  @override
  String get legacyUi4e81e87c37 =>
      'Dadurch werden Daten, die älter sind als der Aufbewahrungszeitraum, dauerhaft gelöscht. Es kann nicht abgeschafft werden.';

  @override
  String get legacyUid8b029df5c =>
      'Dieser öffentliche Tracking-Link wird sofort aufhören zu funktionieren. Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get legacyUida735ce16c =>
      'Dieser Bericht ist für Ihr Konto nicht verfügbar.';

  @override
  String get legacyUidf3e8a5fdd =>
      'Dieses Ticket ist geschlossen oder gelöst. Die Antworten sind behinderte.';

  @override
  String get legacyUif9c732c3c6 =>
      'Dieses Ticket ist geschlossen. Antwort kann nach Backendverhalten neu geöffnet oder in In Progress verschoben werden.';

  @override
  String get legacyUif3a8370f38 => 'Gesamtumsatz';

  @override
  String get legacyUie273941b29 => 'Gesamtwert nach Währung';

  @override
  String get legacyUiaa7d3d7dd9 => 'Transaktionsgeschichte';

  @override
  String get legacyUib174443b0e => 'Transaktionen und Einnahmen';

  @override
  String get legacyUi9dda9aa776 => 'Trip';

  @override
  String get legacyUic948ed8076 => 'Trips Beweis';

  @override
  String get legacyUid67a44f68d =>
      'Versuchen Sie, Ihre Filter oder Datumbereich anzupassen.';

  @override
  String get legacyUi078f02fe7b => 'Nicht in der Lage, Dokumente zu laden';

  @override
  String get legacyUi3b37311cd6 => 'Nicht in der Lage, Geschichte zu laden';

  @override
  String get legacyUicaa5bd27e5 => 'Unfähig, Logs zu laden';

  @override
  String get legacyUi92078d350e => 'Nicht in der Lage, Zahlungen zu laden';

  @override
  String get legacyUi5db77ece1a => 'Nicht geladen Profil';

  @override
  String get legacyUi081863e321 => 'Nicht in der Lage, Tickets zu laden';

  @override
  String get legacyUi11f14b7638 =>
      'Aktualisieren Sie die Identität des Unternehmens und soziale Links.';

  @override
  String get legacyUieb58c61a89 =>
      'Aktualisieren Sie persönliche und Adresse Details. Änderungen werden nur gespeichert, wenn Sie bestätigen.';

  @override
  String get legacyUid19cf73ae1 => 'Aktualisiert ';

  @override
  String get legacyUi9db8e8ec0b =>
      'Verwenden Sie die Fahrzeugliste auf der Live-Karte und wählen Sie dann die Stop-Schwelle und den Zeitrahmenbereich.';

  @override
  String get legacyUid337d1a0d6 => 'Variable Preview';

  @override
  String get legacyUi63dfad55e0 => 'Fahrzeuginformationen';

  @override
  String get legacyUi7f4567c8c2 => 'Fahrzeug Live Status';

  @override
  String get legacyUiceedc505bd => 'Fahrzeugstatus';

  @override
  String get legacyUi1f41948d84 => 'Fahrzeug Veranstaltung';

  @override
  String get legacyUid3aee04e65 => 'Fahrzeug-Geofence Matrix';

  @override
  String get legacyUiefd8355920 => 'Ansehen alle';

  @override
  String get legacyUi50ad3280e1 => 'Fahrzeug ansehen';

  @override
  String get legacyUi2c3c7c93f8 =>
      'Zahlungen, Credits, Debits und Rechnungsdaten anzeigen.';

  @override
  String get legacyUi7d9ff4f0de => 'Sichtbarkeit';

  @override
  String get legacyUi79c6a6033a => 'sichtbar für admin';

  @override
  String get legacyUied0069155f => 'für den Benutzer sichtbar';

  @override
  String get legacyUia56d85fb20 =>
      'Webbrowser erfordern, dass der Server Kreuz-Origin-Anfragen (CORS) zulässt. Wenn das Login mit einem Verbindungsproblem fehlschlägt, aktivieren Sie CORS auf Ihrem Server.';

  @override
  String get legacyUi4dd079044f => 'Die gesamte Reise';

  @override
  String get legacyUi4515b6c7b7 => 'Dein Tag';

  @override
  String get legacyUi50f19ac0b4 =>
      'Ihre Dokumente und Dokumente, die von Ihrem Flottenmanager geteilt wurden.';

  @override
  String get legacyUi4e697d55ce =>
      'Ihre Transaktionen mit dem Software-Inhaber.';

  @override
  String get legacyUi678830983a => '— Payload für die Anzeige gekürzt —';

  @override
  String legacyUi1e22f79cd9(Object value1) {
    return 'Ladung $value1';
  }

  @override
  String legacyUi57fdb35e30(Object value1) {
    return '$value1 Nicht verfügbar';
  }

  @override
  String legacyUi1fd3e5084a(Object value1) {
    return '$value1 gefunden';
  }

  @override
  String get legacyUie16f97dcfd => 'Klare Geschichte';

  @override
  String legacyUiabd4cd39b9(Object value1) {
    return '$value1 Punkte';
  }

  @override
  String legacyUi90eaac7e8b(Object value1) {
    return '$value1 Stoppungen';
  }

  @override
  String legacyUi865d65baea(Object value1) {
    return '$value1 Überstunden';
  }

  @override
  String legacyUi7326be7e87(Object value1, Object value2) {
    return '$value1$value2 Max';
  }

  @override
  String legacyUi5fd7f54937(Object value1, Object value2) {
    return '$value1 $value2 abg';
  }

  @override
  String legacyUi5f2ee53a4c(Object value1) {
    return '$value1 Rennen';
  }

  @override
  String legacyUi5c24a04874(Object value1) {
    return '$value1 Stopp';
  }

  @override
  String legacyUi2b4b82c8bb(Object value1) {
    return 'Dauer: $value1';
  }

  @override
  String legacyUi27a82a7136(Object value1) {
    return '$value1 Fahrer';
  }

  @override
  String legacyUi92edf7854b(Object value1) {
    return '${value1}Fahrzeuge';
  }

  @override
  String get legacyUi5d12bd5355 => 'Abspielen';

  @override
  String get legacyUi4e39567064 => 'Anmerkung (optional)';

  @override
  String get legacyUi932fc13e7f => 'Titel (optional zu wählen)';

  @override
  String legacyUi2c904359f5(Object value1) {
    return 'Datei überschreitet $value1 MB Grenze';
  }

  @override
  String legacyUi66db457b99(Object value1) {
    return 'Nicht unterstütztes Format. Erlaubt: $value1';
  }

  @override
  String get legacyUia7cf7b25a7 => 'Ersatz';

  @override
  String legacyUidf1d5f2730(Object value1) {
    return 'Test-E-Mail an $value1 gesendet';
  }

  @override
  String get legacyUi044b852f30 => 'Passwort anzeigen';

  @override
  String get legacyUie40123b4e7 => 'Passwort verstecken';

  @override
  String get legacyUi82f47c3d4d => 'E-Mail überprüft';

  @override
  String get legacyUib1a273086c => 'WhatsApp überprüft';

  @override
  String legacyUi908e5c8ce5(Object value1) {
    return 'Ausgeloggt von $value1';
  }

  @override
  String get legacyUi33ce417454 => 'Laden…';

  @override
  String get legacyUi71ae0ec96e => 'Nicht geladen - Retriever';

  @override
  String get legacyUi67c4d0506a => 'Nicht anwendbar';

  @override
  String get legacyUia0b1fb2afb => 'Show Confirm Password bestätigen';

  @override
  String get legacyUie2196c3942 => 'Hide Passwort bestätigen';

  @override
  String get legacyUi7c073937c6 => 'OTP an Ihre E-Mail gesendet';

  @override
  String get legacyUi8532209c49 => 'OTP über WhatsApp gesendet';

  @override
  String get legacyUi0d455a4e26 => 'E-Mail überprüfen';

  @override
  String get legacyUi9cb68a6dd3 => 'Überprüfen WhatsApp';

  @override
  String legacyUi8cf58d99c1(Object value1) {
    return 'Von: $value1';
  }

  @override
  String legacyUif41a1a65a6(Object value1) {
    return 'Die $value1';
  }

  @override
  String legacyUia801634da8(Object value1) {
    return '$value1 gelöscht.';
  }

  @override
  String legacyUi73f15343e6(Object value1) {
    return 'Unterschrieben als $value1';
  }

  @override
  String get legacyUi48138f08cd => 'Deaktivieren Administrator';

  @override
  String get legacyUif9494a277e => 'Aktivieren Sie Administrator';

  @override
  String get legacyUi13a84a7390 => 'Administrator aktiviert werden.';

  @override
  String get legacyUi8181bbb7c7 => 'Administrator deaktiviert werden.';

  @override
  String get legacyUid65ded9428 => 'Deaktivieren';

  @override
  String get legacyUi92ef08325a => 'Aktivieren';

  @override
  String get legacyUiacfd05ab80 => 'E-Mail nicht überprüft';

  @override
  String get legacyUi23c9dd8809 => 'Unfähig, Fahrzeuge zu beladen. Die Retrie.';

  @override
  String legacyUib089c07088(Object value1) {
    return 'GMT $value1';
  }

  @override
  String legacyUi73585fdb6f(Object value1) {
    return 'Zusatz $value1';
  }

  @override
  String get legacyUi410bebb5ea =>
      'Nicht in der Lage, Dokumente zu laden. Die Retrie.';

  @override
  String get legacyUi7f10270c45 =>
      'Keine Möglichkeit, Dokumenttypen zu laden. Die Retrie.';

  @override
  String get legacyUid4c2792a72 => 'versteckt';

  @override
  String get legacyUi1b7cd8a9bf => 'Dokument aktualisiert.';

  @override
  String get legacyUi895a77b095 => 'Dokument hochgeladen.';

  @override
  String get legacyUief6604a13d => 'Dokument bearbeiten';

  @override
  String get legacyUif6769b696e => 'Kredite hinzugefügt werden.';

  @override
  String get legacyUib16dd3b790 => 'Guthaben deducted';

  @override
  String get legacyUie890b12b34 =>
      'Keine Transaktionen passen zu Ihren Filtern';

  @override
  String get legacyUib71113c83a =>
      'Keine Zahlungen für diesen admin gefunden. Reinigen Sie die Filter.';

  @override
  String get legacyUi472af48c6d =>
      'Eine manuelle Zahlung aufzeichnen, um zu beginnen.';

  @override
  String legacyUi46f7e02bd0(Object value1) {
    return '$value1 Kopien';
  }

  @override
  String legacyUi70d9eead51(Object value1) {
    return 'Das Thema muss $value1 Zeichen oder weniger haben.';
  }

  @override
  String legacyUifee6584f1b(Object value1) {
    return 'Die Beschreibung muss $value1 Zeichen oder weniger sein.';
  }

  @override
  String legacyUi830e676993(Object value1) {
    return 'Sie können bis zu $value1 Dateien hochladen.';
  }

  @override
  String legacyUi4e5f407ec5(Object value1) {
    return 'Blockerte Dateien gelöscht: $value1';
  }

  @override
  String legacyUib5d0b873d0(Object value1) {
    return 'Ununterstützte Dateien gelöscht: $value1';
  }

  @override
  String legacyUid1740cec1d(Object value1) {
    return 'Datei größer als 5 MB: $value1';
  }

  @override
  String legacyUie33e0ec27a(Object value1) {
    return 'Die Antwort muss $value1 Zeichen oder weniger haben.';
  }

  @override
  String legacyUid9e484645b(Object value1) {
    return 'Der Ticketstatus ist bereits $value1.';
  }

  @override
  String legacyUiebbf66ef0e(Object value1, Object value2) {
    return 'Von: $value1$value2';
  }

  @override
  String legacyUi94cf932307(Object value1) {
    return 'Erstellt $value1';
  }

  @override
  String legacyUib5ae5701b9(Object value1) {
    return 'Aktualisiert$value1';
  }

  @override
  String legacyUi1a150ff203(Object value1) {
    return 'Schließung $value1';
  }

  @override
  String get legacyUiec6952e09b => 'Aktualisieren';

  @override
  String legacyUi190040d9d3(Object value1) {
    return 'Einige Dateien sind über 5 MB groß und wurden entfernt$value1.';
  }

  @override
  String legacyUi2a432bdd06(Object value1) {
    return ' Lokale Mitarbeiter: $value1';
  }

  @override
  String get legacyUi3adb8e50db =>
      'Erstellen Sie ein Teammitglied, um zu beginnen.';

  @override
  String legacyUiabad5c010f(Object value1) {
    return '$value1 Erlaubnis';
  }

  @override
  String get legacyUifb91e24fa5 => 'Aktualisieren';

  @override
  String get legacyUia9d4f0d3b6 => 'Keine Updates für Berechtigungen';

  @override
  String get legacyUi918bffea2f => 'Aktuelles Passwort anzeigen';

  @override
  String get legacyUifa0245c379 => 'Aktuelles Passwort verbergen';

  @override
  String get legacyUi9a569782b5 => 'Neues Passwort anzeigen';

  @override
  String get legacyUiaa10918381 => 'Neues Passwort verstecken';

  @override
  String get legacyUi39b0c83afa => 'Show bestätigt neues Passwort';

  @override
  String get legacyUiea6f8ea221 => 'Hide bestätigen Sie neues Passwort';

  @override
  String legacyUie30362677c(Object value1) {
    return '$value1 eingetragen';
  }

  @override
  String legacyUi060250e9ba(Object value1) {
    return '$value1 Ausführungen';
  }

  @override
  String get legacyUi53e337d44c => 'Plan bewahren';

  @override
  String get legacyUi4fc636d1bb => 'Plan aktualisiert werden.';

  @override
  String get legacyUidc5a367e83 => 'Plan geschaffen werden.';

  @override
  String get legacyUi2325fc9152 => 'Keine Fahrzeugtypen verfügbar';

  @override
  String get legacyUi4e4664e8e9 => 'Fahrzeugtyp auswählen';

  @override
  String get legacyUi37282b63dd => 'Benutzer werden geladen…';

  @override
  String get legacyUide2b4561e4 => 'Fehler beim Benutzer laden';

  @override
  String get legacyUif1b918acaf =>
      'Erstellen oder Auswählen eines Primärbenutzers';

  @override
  String get legacyUic96ec8c8a6 => 'Keine Geräte verfügbar';

  @override
  String get legacyUieeed87c94b => 'GPS Geräte auswählen';

  @override
  String get legacyUie5a3dc6c41 => 'Keine Pläne verfügbar';

  @override
  String get legacyUi509d83b55f => 'Wählen Sie einen Preisplan';

  @override
  String legacyUi91c69c8c0d(Object value1) {
    return 'Fahrzeug „$value1“ erstellt.';
  }

  @override
  String get legacyUi048e2d12ad => 'Fahrzeug deaktiviert werden.';

  @override
  String get legacyUib042915cc0 => 'Fahrzeug aktiviert werden.';

  @override
  String get legacyUi3741f56c60 => 'Sensor erzeugen';

  @override
  String get legacyUi996e719712 => 'Sensor bewahren';

  @override
  String get legacyUiaa9bf6a127 => 'Service konnte nicht aktualisiert werden';

  @override
  String legacyUif17fe09e18(Object value1) {
    return '$value1 jährliche Abdeckung erneuert';
  }

  @override
  String get legacyUid55d13471f => 'Jahresverlängerung gescheitert';

  @override
  String get legacyUi2caa5892b7 => 'Der Wahlstatus…';

  @override
  String get legacyUid56ae084ba => 'Dokument bearbeiten';

  @override
  String get legacyUi47396c4fcf => 'Erstellen Sie einen Fahrer, um zu starten.';

  @override
  String get legacyUie4c5584c2a => 'Fahrer aktiviert werden.';

  @override
  String get legacyUi255f9b5d50 => 'Fahrer deaktiviert';

  @override
  String legacyUi2c5ad08780(Object value1) {
    return 'Exp: $value1';
  }

  @override
  String get legacyUifc3606d535 => 'Deaktivieren der Fahrer';

  @override
  String get legacyUic82a768102 => 'Aktivieren der Fahrer';

  @override
  String legacyUi3c2dd46009(Object value1) {
    return '$value1 (derzeit)';
  }

  @override
  String get legacyUi9e9d25ea74 => 'Land zuerst auswählen';

  @override
  String get legacyUi789073b300 => 'Erstmalig den Staat auswählen';

  @override
  String get legacyUie0c7a349f8 => 'Alle Filter löschen';

  @override
  String get legacyUi30a4c62f4d => 'Alle Filter auswählen';

  @override
  String get legacyUi303e32bfd9 => 'Zahlung bestätigt und Service erneuert';

  @override
  String get legacyUiad3c7489f5 => 'Antrag auf Erneuerung abgesagt';

  @override
  String get legacyUi91027c0a9a => 'Anfrage konnte nicht aktualisiert werden';

  @override
  String get legacyUi3fb82cbe4b => 'Nutzer Tickets suchen';

  @override
  String get legacyUi3263ab8929 => 'Suche nach meinen Tickets';

  @override
  String get legacyUi24cae41f13 => 'Benutzer aktiviert werden.';

  @override
  String get legacyUi48d348ab09 => 'Benutzer deaktiviert werden.';

  @override
  String legacyUi515200de54(Object value1) {
    return 'Mindestzahl $value1 Zeichen';
  }

  @override
  String get legacyUiea03fca475 => 'Wählen Sie zuerst ein Land';

  @override
  String get legacyUi01d9797a19 => 'Keine Staaten verfügbar';

  @override
  String get legacyUic234150a07 => 'Wählen Sie einen Staat';

  @override
  String get legacyUida9ca145a1 => 'Wählen Sie zuerst einen Staat aus';

  @override
  String get legacyUi12fb8b7d21 => 'Keine Städte verfügbar';

  @override
  String get legacyUia8ab373cf7 => 'Wählen Sie eine Stadt';

  @override
  String legacyUi99c1db6636(Object value1) {
    return 'Benutzer \"$value1\" wurde erstellt';
  }

  @override
  String get legacyUi6ea66e7cf8 => 'Keine zugewiesenen Fahrer';

  @override
  String get legacyUi6b4d2e8347 => 'Keine Fahrer entsprechen Ihrer Suche';

  @override
  String legacyUic7a9755928(Object value1) {
    return 'Lizenz $value1';
  }

  @override
  String get legacyUi530530a405 => 'Keine verfügbaren Fahrer';

  @override
  String legacyUied9f265a0a(Object value1) {
    return 'Suchen $value1…';
  }

  @override
  String get legacyUia269afc99c => 'Keine Tickets gefunden';

  @override
  String get legacyUifd0ab9a284 => 'Keine Tickets entsprechen Ihrer Suche';

  @override
  String legacyUic93cd16b9b(Object value1) {
    return 'Letzte $value1';
  }

  @override
  String legacyUib68af38cf0(Object value1) {
    return 'Die Tickets sind bereits $value1.';
  }

  @override
  String get legacyUi9ddc709693 => 'Deaktivieren des Benutzers';

  @override
  String get legacyUiaebaaf50f8 => 'Aktivieren Sie den Benutzer';

  @override
  String get legacyUi8ed321fdf0 =>
      'Keine Möglichkeit, Genehmigungen zu speichern';

  @override
  String get legacyUi51c4b07667 => 'Keine Fahrzeuge entsprechen Ihrer Suche';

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
    return 'Ablauf: $value1';
  }

  @override
  String get legacyUif0dc6b09f8 => 'Keine verfügbaren Fahrzeuge';

  @override
  String get legacyUi39d436aaba => 'Kein Expirier';

  @override
  String get legacyUic15c47e4c9 => 'Suche IMEI, Gerätetyp, SIM Nummer…';

  @override
  String get legacyUibc139b1c14 => 'Suche SIM, IMSI, ICCID, Anbieter…';

  @override
  String get legacyUiaa729739dd => 'Keine Geräte gefunden';

  @override
  String get legacyUi679d782d32 => 'SIM Karten gefunden';

  @override
  String get legacyUi613b9215a5 =>
      'Inventarisierung hinzufügen, um zu beginnen.';

  @override
  String get legacyUi9f91b0dc33 => 'Gerätetypen werden geladen…';

  @override
  String legacyUi9ba6bfee17(Object value1) {
    return 'Sicherheitsvorteile verwenden. $value1';
  }

  @override
  String get legacyUi2919b3cdf5 => 'E-Mail abhängig';

  @override
  String get legacyUidfd4099c87 => 'WhatsApp abgesetzt';

  @override
  String legacyUif0dd87cef8(Object value1) {
    return 'Umschalten auf $value1 Tab';
  }

  @override
  String legacyUi364cdce6f9(Object value1) {
    return '$value1 Kredite';
  }

  @override
  String get legacyUi070e328ec8 => 'Hochladen…';

  @override
  String get legacyUie8d33553f6 => 'Avatar ändern';

  @override
  String legacyUi56b3825e50(Object value1) {
    return 'Vorbereitung $value1';
  }

  @override
  String get legacyUi28e40daab7 => 'Rückgabe…';

  @override
  String get legacyUib707b694b2 => 'Rückkehr OTP';

  @override
  String legacyUia648c7bbe2(Object value1) {
    return '$value1 Pickel';
  }

  @override
  String get legacyUidd1242a8fc => 'Unterschrift';

  @override
  String get legacyUibbf5d78203 => 'Nicht unterschrieben';

  @override
  String get legacyUi0e42454279 => 'alle Fahrzeuge';

  @override
  String get legacyUi12e7d6beac => 'Quelle unbekannt';

  @override
  String get legacyUifb2269d326 => 'Keine Betriebsfahrzeuge verfügbar.';

  @override
  String get legacyUi9dd705b078 => 'Keine Fahrzeuge available';

  @override
  String legacyUi8879fce2e7(Object value1, Object value2) {
    return '$value1 blockierte Fahrzeuge$value2 ausgeschlossen.';
  }

  @override
  String legacyUif039d146e6(Object value1) {
    return '$value1 zugewiesen Fahrzeuge';
  }

  @override
  String get legacyUi02b460b2cf => 'Keine Fahrzeuge mit Passwort';

  @override
  String get legacyUi537da7f70e =>
      'Alle Fahrzeuge sind bereits diesem Sub-Benutzer zugeordnet.';

  @override
  String get legacyUif614a2e6b5 => 'Versuchen Sie eine andere Suchanfrage.';

  @override
  String get legacyUi28516f977e => 'Benutzerdeaktivierung unter Deaktivieren.';

  @override
  String get legacyUi7841e93192 => 'Benutzer aktiviert werden.';

  @override
  String get legacyUi87e328dc94 => 'Löschen Suchen';

  @override
  String get legacyUi72556ffa55 => 'Sehbar für den Fahrer';

  @override
  String get legacyUi355f129929 => 'Versteckt vor dem Fahrer';

  @override
  String get legacyUib68e795ff9 => 'Fahrzeugwechsel';

  @override
  String get legacyUi0cb329674a => 'sichtbar in Benutzerdokumenten';

  @override
  String get legacyUi7ab98ca9b9 => 'Versteckt aus Benutzerdokumenten';

  @override
  String get legacyUi5f22178640 => 'Der Fahrer kann dieses Dokument sehen';

  @override
  String get legacyUiaf7ad5ad5c => 'Fahrer können dieses Dokument nicht sehen';

  @override
  String get legacyUib544cc3e95 => 'Keine unbewaffneten Fahrzeuge';

  @override
  String get legacyUidf10a27148 => 'Alle Fahrzeuge sind bereits zugewiesen.';

  @override
  String get legacyUic3763af773 => 'Nicht aktualisiert';

  @override
  String get legacyUia1f5a8dbd3 => 'Keine Sensoren gefunden';

  @override
  String get legacyUi6a3625800c =>
      'Es gibt keine Sensoren für dieses Fahrzeug.';

  @override
  String get legacyUi5fdd1b0855 => 'Sensor Einstellungen';

  @override
  String get legacyUi2524c34a0d => 'Neuer Sensor';

  @override
  String get legacyUiae7e887517 => 'Speichern…';

  @override
  String get legacyUi126eda8b21 => 'In Betrieb…';

  @override
  String get legacyUi7745774c38 => 'Sensor erstellt wurde.';

  @override
  String get legacyUi2a367dafb5 => 'Sensor aktualisiert';

  @override
  String get legacyUi4abc320492 => 'Laden Config';

  @override
  String get legacyUic0ae8f6ea8 => 'gerettet';

  @override
  String get legacyUif352418f58 => 'types werden geladen…';

  @override
  String get legacyUi82385d8917 => 'Zeitzonen werden geladen…';

  @override
  String get legacyUi22e6340f2c => 'Zeitzone auswählen';

  @override
  String get legacyUicc4889261c => 'Geschichte neu laden';

  @override
  String get legacyUi9e8a1c5b7b => 'Sensoren werden geladen…';

  @override
  String legacyUic0a743750e(Object value1) {
    return '$value1 Berichtsbereich auswählen';
  }

  @override
  String legacyUi26362a69a0(Object value1) {
    return 'Rennen: $value1';
  }

  @override
  String legacyUicbbef93382(Object value1) {
    return 'Stoppteilen: $value1';
  }

  @override
  String legacyUic1d252d58b(Object value1) {
    return '$value1 - Überstürzen';
  }

  @override
  String legacyUidf3ab0c2d9(Object value1) {
    return 'Tag $value1';
  }

  @override
  String legacyUi20076143b6(Object value1) {
    return 'Nacht: $value1';
  }

  @override
  String legacyUie296339b1e(Object value1, Object value2) {
    return '$value1 Trick$value2';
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
    return 'Entfernung nach Fahrzeug (Top $value1)';
  }

  @override
  String legacyUi6eca89289b(Object value1) {
    return '$value1 km/h';
  }

  @override
  String legacyUib9a5d6824c(Object value1, Object value2) {
    return 'Geofence $value1 für $value2';
  }

  @override
  String legacyUi4d24bcb058(Object value1, Object value2) {
    return 'Überschreitungsgrenze ($value1) für $value2';
  }

  @override
  String get legacyUi56a2285c5b => 'Speichern…';

  @override
  String legacyUia1f38b12bb(Object value1) {
    return '$value1 Tragisch';
  }

  @override
  String legacyUic3b516d33c(Object value1) {
    return '$value1 Geologische';
  }

  @override
  String get legacyUi010f99630a => 'Edit Track Link';

  @override
  String get legacyUibb53b1c483 => 'Neuer Track Link';

  @override
  String legacyUi9287b718c6(Object value1) {
    return '${value1}Ausgewählt';
  }

  @override
  String get legacyUib948ff19e4 => 'Unlock Platz';

  @override
  String get legacyUi85a3ef0c3f => 'Lockplatz';

  @override
  String get legacyUi9dd7a6b201 => 'Erstellen Sie Geofence';

  @override
  String get legacyUidccb573a71 => 'Route ziehen';

  @override
  String legacyUi4c91961249(Object value1) {
    return '$value1 Röhren hochladen';
  }

  @override
  String legacyUi0ff9c73519(Object value1) {
    return '$value1 gültig';
  }

  @override
  String legacyUifa7ec0ed62(Object value1) {
    return '$value1 Invaliden';
  }

  @override
  String legacyUi1483db1240(Object value1) {
    return '$value1 Ok';
  }

  @override
  String legacyUi2c661fac7f(Object value1) {
    return '${value1}Fehlgeschlagen';
  }

  @override
  String get legacyUi7e613c0b85 => 'Platz POI';

  @override
  String get legacyUi4405592a72 => 'Bewegung POI';

  @override
  String get legacyUi91fbb41bfb => 'Nutzen Sie diesen Standort';

  @override
  String get legacyUif05f282071 => 'Tap Map auf Platz POI';

  @override
  String get legacyUie8f485c68a =>
      'Versuchen Sie, die Filter oder das Datumbereich anzupassen.';

  @override
  String get legacyUia0c0bb9e85 =>
      'Keine Transaktionen für diesen Zeitraum verfügbar.';

  @override
  String legacyUid7d6dade2a(Object value1) {
    return 'Erfolg: $value1';
  }

  @override
  String legacyUi3a0d457cee(Object value1) {
    return 'ausstehend: $value1';
  }

  @override
  String legacyUi07d104432b(Object value1) {
    return 'fehlgeschlagen: $value1';
  }

  @override
  String get legacyUi3fb75e3bfe => 'Passwort zurücksetzen';

  @override
  String get legacyUif99d98e85f => 'Passwort vergessen';

  @override
  String get legacyUi0d2afda86b => 'Demo Workspace eröffnet';

  @override
  String get legacyUif06ccf010d => 'Login erfolgreich';

  @override
  String get legacyUifc45091249 => 'Wechseln Sie in den Light Mode';

  @override
  String get legacyUic29220f958 => 'Wechseln Sie in den Dark Mode';

  @override
  String get legacyUi257616b8e4 => 'Keine ungelesenen Benachrichtigungen';

  @override
  String get legacyUid2609b6af1 => 'Notiz noch nicht';

  @override
  String get legacyUi04d956a670 =>
      'Alles ist als gelesen markiert. Neue Warnungen werden hier erscheinen, wenn sie ankommen.';

  @override
  String get legacyUi7fe220bd95 =>
      'Fahrzeugwarnungen, Systemereignisse und Betriebs-Updates werden hier angezeigt.';

  @override
  String get legacyUib2f3a86e84 => 'Alle Lesen';

  @override
  String get legacyUicbf6939e9e => 'Marken…';

  @override
  String get legacyUi8958e22c23 => 'Mark Alle Lesen';

  @override
  String legacyUicb9ae54e8a(Object value1, Object value2) {
    return 'Zeige $value1 von $value2';
  }

  @override
  String legacyUie5b28b8ae4(Object value1, Object value2) {
    return 'Seite $value1 von $value2';
  }

  @override
  String get legacyUic1d317a815 => 'Keine Tickets für die Partie';

  @override
  String get legacyUiae9e814889 => 'Keine Tickets';

  @override
  String get legacyUicc80739f43 =>
      'Versuchen Sie eine andere Suche oder einen anderen Statusfilter.';

  @override
  String get legacyUib1ac2d29f2 =>
      'Erstellen Sie ein Ticket und das Team folgt hier.';

  @override
  String legacyUia6864fdac8(Object value1) {
    return '$value1 Räder';
  }

  @override
  String get legacyUi8f26c6520d => 'Wird geladen';

  @override
  String legacyUie7a93c340a(Object value1) {
    return '$value1 Veranstaltungen';
  }

  @override
  String get legacyUia4ab77ad86 => 'OpenVTS Veranstaltungen';

  @override
  String get legacyUif55aae5a86 => 'IMEI Nicht verfügbar';

  @override
  String get legacyUib8eb4a7ee3 => 'Ladung Befehle…';

  @override
  String get legacyUif7933da683 => 'Keine kompatiblen Befehle';

  @override
  String get legacyUi4be4430e57 => 'Wählen Sie Befehl';

  @override
  String legacyUi70ac5dd63e(Object value1) {
    return 'Zeitung ($value1)';
  }

  @override
  String legacyUi24d8fbef9d(Object value1, Object value2) {
    return '$value1 ${value2}x';
  }

  @override
  String legacyUibde2a7e880(Object value1, Object value2, Object value3) {
    return 'Seite $value1 von $value2 · $value3 Reisen';
  }

  @override
  String legacyUi08343b3fe7(Object value1) {
    return '$value1 Überbleibende';
  }

  @override
  String legacyUi843b148bbc(Object value1) {
    return 'Epoche $value1';
  }

  @override
  String legacyUi46d11990c5(Object value1) {
    return 'Aktualisierte Position $value1';
  }

  @override
  String legacyUiecd87f34a4(Object value1) {
    return '$value1 zu verlieren?';
  }

  @override
  String legacyUi666b616488(Object value1) {
    return 'Ablauf $value1';
  }

  @override
  String get legacyUic7ac551ef0 => 'Löschen…';

  @override
  String legacyUi27015ac78b(Object value1, Object value2) {
    return '$value1 unread · Letzte $value2 Benachrichtigungen';
  }

  @override
  String legacyUi46b0a7d4ca(Object value1, Object value2) {
    return '$value1 / $value2 Stoppungen abgeschlossen';
  }

  @override
  String get legacyUidc7f2c3785 => 'Datum nicht verfügbar';

  @override
  String get legacyUib11b062b52 => 'Upload Trip Proof';

  @override
  String get legacyUi8f1a9ca44a => 'PDF, JPG, PNG oder WebP · Bis zu 5.MB';

  @override
  String get legacyUi91df716a6b =>
      'PDF, JPG, PNG, WebP, DOC oder DOCX · Bis zu 5.MB';

  @override
  String get legacyUid921a79afa => 'Hochladen…';

  @override
  String legacyUiba9b85b92a(Object value1) {
    return 'Letzte Aktualisierung $value1';
  }

  @override
  String legacyUib9f8dfe265(Object value1) {
    return 'Abstand heute: $value1';
  }

  @override
  String legacyUif0ea529a1a(Object value1) {
    return '$value1 Tage';
  }

  @override
  String legacyUi387c4ee271(Object value1, Object value2) {
    return '$value1 · $value2 Tage';
  }

  @override
  String get legacyUideba3e1d0f => 'Dry-run Zusammenfassung';

  @override
  String get legacyUia7d0c36803 => 'Letzte Reinigung';

  @override
  String legacyUia24243eb0c(Object value1) {
    return 'Die Tische ($value1)';
  }

  @override
  String get legacyUic74a3012a0 => 'Status überprüfen…';

  @override
  String get legacyUie991a76914 => 'Status unbekannt';

  @override
  String get legacyUia722bd6476 =>
      'Plattformwachstum über Benutzer, Fahrzeuge und Lizenzen hinweg.';

  @override
  String legacyUi852c487a99(Object value1) {
    return 'Lizenz Peak $value1';
  }

  @override
  String legacyUic44efcae53(Object value1) {
    return '$value1 von der Plattform entfernen? Diese Aktion kann nicht rückgängig gemacht werden.';
  }

  @override
  String legacyUicac4f1ac56(Object value1) {
    return '$value1 Admin';
  }

  @override
  String legacyUi68401f3c9e(Object value1, Object value2) {
    return 'Avg $value1 $value2 pro Transaktion';
  }

  @override
  String get legacyUi526698fef7 =>
      'Keine Möglichkeit, Fahrzeuge zu erfrischen.';

  @override
  String legacyUie9b7179dd3(Object value1) {
    return 'Die Unterlagen ($value1)';
  }

  @override
  String get legacyUiefd8314874 =>
      'Es ist nicht möglich, Dokumente zu aktualisieren.';

  @override
  String get legacyUie214b8a299 => 'Dokument';

  @override
  String legacyUidb4675bc22(Object value1) {
    return 'Balance $value1';
  }

  @override
  String legacyUi16be827cb6(Object value1) {
    return 'Fahrzeug$value1';
  }

  @override
  String get legacyUibd5caf1601 =>
      'Das Tracking wird durch die Software-Lizenzlimit blockiert.';

  @override
  String get legacyUid8663517be => 'Letzte Überprüfung: -';

  @override
  String get legacyUi1be0035c25 => 'Eigenes';

  @override
  String get legacyUi5f1184f7df => 'Globale';

  @override
  String get legacyUif5f940cfe2 => 'Sparen Sie die Genehmigungen';

  @override
  String legacyUi8a9135d5ad(Object value1) {
    return '$value1 % gesammelt';
  }

  @override
  String legacyUi3b0c54fa00(Object value1) {
    return 'Projektarbeit $value1';
  }

  @override
  String legacyUi16ff2e7fa9(Object value1) {
    return 'Delta $value1';
  }

  @override
  String legacyUi4956298616(Object value1, Object value2) {
    return '$value1 Fahrzeuge $value2';
  }

  @override
  String legacyUi120d777276(Object value1) {
    return 'Bezahlung $value1';
  }

  @override
  String legacyUi617d0ebe3d(Object value1, Object value2) {
    return '$value1 von $value2 Plänen';
  }

  @override
  String get legacyUi25422daedb => 'Unbekannt Fahrzeug';

  @override
  String legacyUicbbe928bb9(Object value1) {
    return 'Jahresbeschreibung: $value1';
  }

  @override
  String legacyUiec60ebb81f(Object value1) {
    return 'Kundenservice: $value1';
  }

  @override
  String legacyUiced28bc228(Object value1) {
    return 'Kreditwürdigkeiten: $value1';
  }

  @override
  String get legacyUic1a90693df => 'Live Tracking aktiv';

  @override
  String legacyUi4bdc33e519(Object value1, Object value2) {
    return '$value1 · $value2 Tage';
  }

  @override
  String get legacyUi889f282a7d => 'Wählen Sie Datum und Uhrzeit';

  @override
  String get legacyUi83cbbbc297 => 'Service ändern speichern';

  @override
  String get legacyUi69feaaf8cd => 'Alle Daten';

  @override
  String get legacyUi0c6c4102d4 => 'Optional';

  @override
  String legacyUic57882f9c9(Object value1) {
    return 'Status: $value1';
  }

  @override
  String legacyUiae3c1f8817(Object value1) {
    return 'Senden Sie diesen Befehl an $value1?';
  }

  @override
  String legacyUic51f739b4e(Object value1) {
    return 'Anwender angegeben ($value1)';
  }

  @override
  String get legacyUibc7819b34f => 'Unbekannt';

  @override
  String legacyUi46aece3259(Object value1) {
    return '$value1 aus diesem Fahrzeug entfernen?';
  }

  @override
  String legacyUi3d2bb84b75(Object value1, Object value2) {
    return 'Live-Wert: $value1 $value2';
  }

  @override
  String legacyUieb3a3daafa(Object value1) {
    return 'Code: $value1';
  }

  @override
  String legacyUi93aa5178d6(Object value1) {
    return 'Dokumentart: $value1';
  }

  @override
  String legacyUi0e12da1c5e(Object value1) {
    return 'Datei: $value1';
  }

  @override
  String legacyUi3ce1585208(Object value1) {
    return 'Ablauf: $value1';
  }

  @override
  String legacyUiaeafae8a12(Object value1) {
    return 'Sichtbarkeit: $value1';
  }

  @override
  String legacyUi39d7217391(Object value1) {
    return 'Tag: $value1';
  }

  @override
  String legacyUi4439ddf5a2(Object value1) {
    return 'Erstellt wurden: $value1';
  }

  @override
  String legacyUid5c6adaee3(Object value1) {
    return '$value1 von diesem Treiber entfernen?';
  }

  @override
  String get legacyUieb7eb7a819 => 'Datei auswählen';

  @override
  String get legacyUi8f8dd8dbd3 => 'Versteckt von admin';

  @override
  String get legacyUi65d06317e9 => 'Admin-Nutzer können dieses Dokument sehen';

  @override
  String get legacyUic0e9577a75 => 'Nur der Besitzer kann sehen';

  @override
  String legacyUi864cf8bc08(Object value1) {
    return 'Eigenschaften: $value1';
  }

  @override
  String legacyUi90d40c4249(Object value1) {
    return 'Riesen: $value1';
  }

  @override
  String get legacyUia4d06ed284 => 'Fahrzeug Event';

  @override
  String legacyUifba61e1a50(Object value1, Object value2, Object value3,
      Object value4, Object value5, Object value6) {
    return '$value1 • $value2 • geschickt $value3 • geliefert $value4 • retry $value5$value6';
  }

  @override
  String legacyUi9c07a085f8(Object value1, Object value2) {
    return '$value1 von $value2 Transaktionen';
  }

  @override
  String legacyUi26b3b5dfb3(Object value1) {
    return '$value1 Rückkehr';
  }

  @override
  String legacyUi05563fda41(Object value1, Object value2, Object value3) {
    return 'Plan: $value1 • $value2 $value3';
  }

  @override
  String legacyUi26400a7353(Object value1, Object value2) {
    return '$value1 Fahrzeuge$value2 ausgewählt';
  }

  @override
  String legacyUi8f4ab245d3(Object value1, Object value2) {
    return 'Auto: $value1 $value2';
  }

  @override
  String get legacyUi493de0b548 => 'Quote abgelaufen';

  @override
  String legacyUi78218dbd5f(Object value1, Object value2, Object value3) {
    return '$value1 · $value2 · $value3 Tage';
  }

  @override
  String legacyUi13e7357d18(Object value1) {
    return 'Ich habe $value1';
  }

  @override
  String get legacyUi7e72a446c4 => 'Filter für Zahlungen verstecken';

  @override
  String get legacyUi8f642c1d28 => 'Zahlungsfilter anzeigen';

  @override
  String legacyUi184c3f0cbb(Object value1) {
    return 'Transaktionsnummer: $value1';
  }

  @override
  String legacyUi281961b9ee(Object value1) {
    return 'Anzahl der Personen: $value1';
  }

  @override
  String legacyUib40416c0af(Object value1) {
    return 'Zahlungsart: $value1';
  }

  @override
  String legacyUia0d65517a6(Object value1) {
    return 'Zahlungsmethode: $value1';
  }

  @override
  String legacyUic2d62e9f71(Object value1) {
    return 'Referenz: $value1';
  }

  @override
  String legacyUib0f627962a(Object value1) {
    return 'Anbieter: $value1';
  }

  @override
  String legacyUie802a1b0a0(Object value1) {
    return 'Anbieter Ref: $value1';
  }

  @override
  String legacyUi2751887374(Object value1) {
    return 'Von: $value1';
  }

  @override
  String legacyUi250106ee83(Object value1) {
    return 'Bis: $value1';
  }

  @override
  String legacyUi5ff8e9357b(Object value1) {
    return 'Aufgenommen von: $value1';
  }

  @override
  String legacyUi7565bbdff9(Object value1) {
    return 'Fahrzeug$value1';
  }

  @override
  String legacyUi2b542f8050(Object value1) {
    return 'IMEI: $value1';
  }

  @override
  String legacyUi76e24a00cf(Object value1) {
    return 'Planung: $value1';
  }

  @override
  String legacyUi972db7d65e(Object value1) {
    return 'Fehlercode: $value1';
  }

  @override
  String legacyUif147c11396(Object value1) {
    return 'Fehlermeldung: $value1';
  }

  @override
  String get legacyUic3146cdbec =>
      'Erstellen Sie ein Ticket, um eine Support-Konversation zu starten.';

  @override
  String legacyUi2cbdc50885(Object value1) {
    return '$value1 aus diesem Administratorkonto entfernen?';
  }

  @override
  String legacyUi073ab8a05c(Object value1, Object value2) {
    return '$value1 zugeordnet - $value2 verfügbar';
  }

  @override
  String legacyUidcc59f9fcf(Object value1) {
    return 'Auswählen $value1';
  }

  @override
  String get legacyUi7a19b6deae => 'Keine Optionen verfügbar';

  @override
  String get legacyUif28cfb8eb0 => '1 Tickets';

  @override
  String legacyUidf08f563b7(Object value1) {
    return 'Optionale Dateien, bis zu $value1.';
  }

  @override
  String get legacyUi5f2b4010d1 => '1 Zahlung';

  @override
  String get legacyUi876081608a => 'Neuerung - 1 Fahrzeug';

  @override
  String legacyUia034f3f5e5(Object value1) {
    return 'Gesamtwertung $value1';
  }

  @override
  String legacyUic07d143675(Object value1) {
    return 'Fahrzeuge mit neuen Fahrzeugen ($value1)';
  }

  @override
  String legacyUiff384c8aa4(Object value1) {
    return '$value1 von diesem Benutzer entfernen?';
  }

  @override
  String legacyUicb6d241451(Object value1, Object value2) {
    return '$value1 Dateien - $value2 Benutzertypen';
  }

  @override
  String get legacyUif63f04564a => 'Laden von Benutzertypen';

  @override
  String get legacyUi74b1d89d85 => 'Wählen Sie eine Datei';

  @override
  String get legacyUi62783d600b => 'Zeigt sich in Benutzerdokumenten';

  @override
  String get legacyUi38fc177e28 => 'Versteckt von Benutzer';

  @override
  String legacyUibce346e856(Object value1, Object value2) {
    return '$value1 User$value2 Anwender';
  }

  @override
  String get legacyUi674b652fca => 'Änderung der Daten';

  @override
  String get legacyUi08d0e4f72a => 'transactions werden geladen…';

  @override
  String get legacyUib3a56d64d2 =>
      'Keine Transaktionen entsprechen diesen Filtern.';

  @override
  String get legacyUi049ac820da => 'Arbeiten…';

  @override
  String legacyUie783127bc1(Object value1) {
    return '$value1 eingeschlossen';
  }

  @override
  String legacyUieb587f7802(Object value1) {
    return 'Profil aktualisiert $value1';
  }

  @override
  String get legacyUi1dfc507715 =>
      'Land- und mobile Präfixreferenzen sind nicht verfügbar. Sie können noch manuell editieren.';

  @override
  String get legacyUia7c1498ab2 =>
      'Sie sind auf Profil-E-Mail-Benachrichtigungen abonniert.';

  @override
  String get legacyUi77653a7db4 =>
      'Abonnieren Sie, um Profil- und Konto-E-Mail-Updates zu erhalten.';

  @override
  String get legacyUid3b8add13e => 'Optionen nicht verfügbar.';

  @override
  String legacyUi08b544b680(Object value1) {
    return 'Fahrer $value1';
  }

  @override
  String legacyUi6c783ae69f(Object value1) {
    return 'Zeige 10 von $value1 neuesten Warnungen';
  }

  @override
  String get legacyUi45ef37a941 => 'Keine Nachricht angegeben.';

  @override
  String get legacyUia2ae39a298 => 'Kanal unbekannt';

  @override
  String get legacyUiceafde86d6 => 'Senden';

  @override
  String get legacyUi46cefb25e2 => 'Senden Befehl';

  @override
  String legacyUib3d1704245(Object value1) {
    return 'Tagesschau: $value1';
  }

  @override
  String legacyUi735f148a9a(Object value1) {
    return 'Typ: $value1';
  }

  @override
  String legacyUi828a91effc(Object value1, Object value2, Object value3) {
    return '$value1 von $value2 Fahrzeugen • $value3 ausgewählt';
  }

  @override
  String legacyUia0ebdc2307(Object value1, Object value2, Object value3) {
    return '$value1 sichtbar • $value2/$value3 geladen';
  }

  @override
  String legacyUi1d483a1343(Object value1) {
    return '$value1 von diesem Sub-Benutzer entfernen?';
  }

  @override
  String legacyUi02b84d460d(Object value1) {
    return '$value1 zur Verfügung gestellt';
  }

  @override
  String get legacyUi65ad788d45 => 'Zahlung nicht verfügbar';

  @override
  String get legacyUi7bb4f2808b =>
      'Sub-Benutzer können Zugriff auf zugewiesene Fahrzeuge';

  @override
  String get legacyUi26b21a0d91 => 'Benutzer sind behinderte';

  @override
  String legacyUibceb1630f0(Object value1, Object value2) {
    return '$value1 Dateien - $value2 Dokumenttypen';
  }

  @override
  String get legacyUi107b9056eb => 'Ladefahrer Typen';

  @override
  String legacyUifd7e37cf51(Object value1, Object value2) {
    return '$value1 von $value2 Fahrern';
  }

  @override
  String legacyUi14b274c7ae(Object value1, Object value2) {
    return '$value1 von $value2 Fahrzeugen';
  }

  @override
  String legacyUi79a100acf7(Object value1) {
    return '$value1 abgeschafft werden.';
  }

  @override
  String legacyUi26875fe2e3(Object value1, Object value2) {
    return '$value1 Dateien - $value2 Fahrzeugtypen';
  }

  @override
  String legacyUi7970bd3e0b(Object value1) {
    return '$value1 kann nicht geladen werden.';
  }

  @override
  String get legacyUi5eaf2646c3 => 'Fahrzeugtypen werden geladen';

  @override
  String get legacyUi6ca60537ae => 'Zeigt sich in Fahrzeugdokumenten';

  @override
  String get legacyUi4e3d045a97 => 'Versteckt von den Nutzern';

  @override
  String get legacyUid3ce77345e => 'Sensor Geschichte';

  @override
  String legacyUi5aba89cd2f(Object value1) {
    return '$value1 Zahlenpunkte';
  }

  @override
  String get legacyUie86a33f16a => 'Alle Geo-Funktionen';

  @override
  String legacyUi5321a316d0(Object value1) {
    return 'Quelle: $value1';
  }

  @override
  String legacyUifabeb88d9c(Object value1) {
    return '$value1 ausgewählte';
  }

  @override
  String legacyUi343ceded71(Object value1) {
    return 'Events by Geofence (Top $value1)';
  }

  @override
  String legacyUide36170209(Object value1) {
    return 'Die besten Warnungen (Top $value1)';
  }

  @override
  String legacyUi019e5212ef(Object value1, Object value2) {
    return '$value1 km/h (Limit $value2)';
  }

  @override
  String legacyUicaae0add4a(Object value1, Object value2) {
    return '$value1 aktive Tage$value2';
  }

  @override
  String legacyUi7911e1ad0c(Object value1, Object value2) {
    return '$value1 Ergebnisse$value2';
  }

  @override
  String legacyUi15b175bbc9(Object value1) {
    return 'Erstellt am $value1';
  }

  @override
  String legacyUi92a50db48d(Object value1) {
    return '$value1 Exportbericht';
  }

  @override
  String legacyUida6472ea1a(Object value1) {
    return 'Alle $value1 Fahrzeuge werden eingeschlossen';
  }

  @override
  String get legacyUib0c379b2f8 => 'Wählen Sie eine Fahrzeuggruppe aus';

  @override
  String get legacyUi23d6943e8b => 'Auswählen von Fahrzeugen';

  @override
  String legacyUi47b7508acb(Object value1) {
    return 'Die Toten ($value1)';
  }

  @override
  String legacyUid495bed9d8(Object value1) {
    return 'Alle sichtbaren Auswählen ($value1)';
  }

  @override
  String legacyUi096909f019(Object value1, Object value2) {
    return '$value1 Fahrzeuge$value2';
  }

  @override
  String legacyUie003b8a491(Object value1) {
    return 'Max. $value1 Tage für diesen Berichtstyp';
  }

  @override
  String legacyUif386fe6e70(Object value1) {
    return 'Klares ($value1)';
  }

  @override
  String get legacyUi706049c6a9 => 'Wählen Sie einen Sensor';

  @override
  String legacyUi2841c7f501(Object value1) {
    return 'Es wurden keine Berichte für \"$value1\" gefunden';
  }

  @override
  String legacyUi8002c1aa36(Object value1) {
    return 'Die Zeit ist $value1';
  }

  @override
  String legacyUieaa190f343(Object value1) {
    return '$value1 Erlaubnis';
  }

  @override
  String legacyUidc179fe07f(Object value1) {
    return 'Die Geschwindigkeitsbegrenzung muss mindestens 1 $value1 sein.';
  }

  @override
  String legacyUi11003e8471(Object value1) {
    return '$value1 Lieferkanäle';
  }

  @override
  String legacyUidc7454d672(Object value1) {
    return 'Letzte Rettung $value1';
  }

  @override
  String get legacyUi7968beb979 => 'Der Code -';

  @override
  String legacyUi0528ad37c9(Object value1, Object value2) {
    return '$value1 von $value2 Links';
  }

  @override
  String get legacyUiac2a036e38 => 'Noch keine Aktivität';

  @override
  String legacyUi3a4361ec75(Object value1) {
    return '„$value1“ wird dauerhaft entfernt.';
  }

  @override
  String get legacyUi50a9e13fce => 'GeoFence unbekannt';

  @override
  String legacyUi760cb5d683(Object value1, Object value2) {
    return '$value1 Punkte$value2';
  }

  @override
  String legacyUifa6e784713(Object value1) {
    return 'Veröffentlicht #$value1';
  }

  @override
  String legacyUi27a25269f5(Object value1) {
    return 'Fein-Anpassung ($value1 m)';
  }

  @override
  String get legacyUi39706b5a17 => 'Geometrie noch nicht';

  @override
  String get legacyUi1bf6cb6c45 => 'Geometrie bereit';

  @override
  String get legacyUi5d437ca98b =>
      'Die Ereignisse werden für diese Geofence auslösen.';

  @override
  String get legacyUi6d8b4724c6 => 'Geofence ist eingestellt.';

  @override
  String get legacyUi7e9f5c3026 =>
      'Zeichnen Sie mindestens 2 Punkte auf der Karte.';

  @override
  String get legacyUi28134edb87 => 'Edit auf der Karte';

  @override
  String get legacyUi0f873fbc31 => 'Zeichnen auf der Karte';

  @override
  String legacyUi48f6c8c8ac(Object value1) {
    return '${value1}m';
  }

  @override
  String legacyUicde59da67c(Object value1) {
    return '$value1 Minuten';
  }

  @override
  String get legacyUi4bd1e22ea7 => 'Untitelte Route';

  @override
  String legacyUi198f442dfb(Object value1) {
    return 'Vertex $value1';
  }

  @override
  String legacyUibae08b3767(Object value1, Object value2) {
    return 'Runde $value1: $value2';
  }

  @override
  String get legacyUi93039e609d => 'nicht festgelegt';

  @override
  String get legacyUid33a96e366 => 'Pick auf die Karte';

  @override
  String get legacyUiecd575d434 =>
      'Ansicht auf Live-Karte und Nahewerbewarnungen.';

  @override
  String get legacyUi92a172ce15 =>
      'Versteckt von Warnungen; bleibt in der Liste.';

  @override
  String get legacyUi8019307fe5 => 'Unbekannt POI';

  @override
  String get legacyUid14e0c02a9 => 'Live Tracking verfügbar';

  @override
  String legacyUic814ea2b6e(Object value1) {
    return 'Startseite » $value1';
  }

  @override
  String legacyUic926abedfd(Object value1) {
    return 'Kundenservice läuft ab: $value1';
  }

  @override
  String legacyUiae0052da76(Object value1) {
    return 'Anbieter Abdeckung abläuft: $value1';
  }

  @override
  String legacyUi633ec01c21(Object value1, Object value2) {
    return '$value1 • $value2 Tage';
  }

  @override
  String get legacyUicf765512cc => 'Senden…';

  @override
  String get legacyUi50756f98a3 => 'Antrag auf Erneuerung';

  @override
  String legacyUid52adacef9(Object value1) {
    return 'Anfrage #$value1';
  }

  @override
  String get legacyUicfeb791a76 => 'Ablauf der Anfrage';

  @override
  String legacyUif0d8958371(Object value1, Object value2, Object value3,
      Object value4, Object value5) {
    return '$value1\n$value2 • $value3 Tage\n$value4 $value5\n\nIhr Administrator muss die Zahlung bestätigen, bevor der Service verlängert wird.';
  }

  @override
  String get legacyUifdb17036d5 => 'OpenVTS Benutzer';

  @override
  String legacyUif7e83b3f19(Object value1) {
    return 'Zurück zum Standard ($value1)';
  }

  @override
  String legacyUi54e519da7f(Object value1) {
    return 'Fehler: $value1';
  }

  @override
  String get legacyUi7eb29d3565 => 'Datum & Uhrzeit';

  @override
  String get legacyUib1deb07e61 => 'Geofence offen';

  @override
  String get legacyUi1dce4bf43b => 'Öffnung POI';

  @override
  String get legacyUi4a0d050737 => 'Offene Route';

  @override
  String get legacyUib6bd42e4e7 => 'In Bearbeitung';

  @override
  String get legacyUi91edf8aff9 => 'Auf einer Reise';

  @override
  String get legacyUi20c7c5522f => 'Bereit';

  @override
  String get legacyUi0a2b58e839 => 'Keine Zuweisung';

  @override
  String get legacyUi6cf3d41f08 => 'Alle Trips';

  @override
  String get legacyUif7a616a336 => 'Zugang blockiert';

  @override
  String get legacyUiac7b5dd3a8 => 'Empfänger nicht verfügbar';

  @override
  String get legacyUi936d2e8552 => 'Fahrzeugfrage';

  @override
  String get legacyUi51cea59031 => 'Thema Route';

  @override
  String get legacyUia972b55b1a =>
      'Beschreiben Sie das Problem für die Dispatch.';

  @override
  String get legacyUie0cdc02f99 => '12 Stunden Zeit';

  @override
  String get legacyUif910251f7c => '24 Stunden Zeit';

  @override
  String get legacyUi34ce147724 => 'Links nach rechts';

  @override
  String get legacyUida502a644e => 'Recht auf links';

  @override
  String get legacyUiec45717e13 => 'Kontakt Dispatch für Details.';

  @override
  String get legacyUi8a783eb3d6 => 'Auftrag zugelassen wurde.';

  @override
  String get legacyUi00e1e19595 => 'Start der Reise';

  @override
  String get legacyUi0015b1903d =>
      'Trips beginnen normalerweise mit der Fahrzeugtelemetrie. Verwenden Sie diesen manuellen Fallback nur beim Beginn der Reise.';

  @override
  String get legacyUib20bd98ae2 => 'Hinweis hinzufügen';

  @override
  String get legacyUi42477e82cf => 'Navigation nicht öffnen können.';

  @override
  String get legacyUiea0bd6ff3d => 'Vollständige Stop';

  @override
  String get legacyUi3d93beaa39 =>
      'Wählen Sie eine nicht leere Datei bis zu 5 MB.';

  @override
  String get legacyUid2085cce0d => 'Wählen Sie eine Datei zum Upload aus.';

  @override
  String get legacyUid0193e6956 => 'Wählen Sie einen Dokumenttyp aus.';

  @override
  String get legacyUif378218081 => 'Geben Sie mindestens 2 Charaktere ein.';

  @override
  String get legacyUi63f72dce85 => 'Auswählen der Datei';

  @override
  String get legacyUi1255774559 => 'Aufgaben heute';

  @override
  String get legacyUi3528465759 => 'Fertigstellung Trips';

  @override
  String get legacyUi28793a4155 => 'Fertigstellung Stopp';

  @override
  String get legacyUi1683af6ce8 => 'Warten auf Stopp';

  @override
  String mobilePluralTrips(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fahrten',
      one: '$count Fahrt',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralBlockedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gesperrte Fahrzeuge ausgeschlossen.',
      one: '$count gesperrtes Fahrzeug ausgeschlossen.',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralSelectedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fahrzeuge ausgewählt',
      one: '$count Fahrzeug ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralUsers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Benutzer',
      one: '$count Benutzer',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralActiveDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktive Tage',
      one: '$count aktiver Tag',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralResults(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ergebnisse',
      one: '$count Ergebnis',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fahrzeuge',
      one: '$count Fahrzeug',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Punkte',
      one: '$count Punkt',
    );
    return '$_temp0';
  }

  @override
  String get relativeJustNow => 'Gerade eben';

  @override
  String relativeMinutesAgo(int count) {
    return 'Vor ${count}m';
  }

  @override
  String relativeHoursAgo(int count) {
    return 'Vor $count Stunden';
  }

  @override
  String relativeDaysAgo(int count) {
    return 'vor $count T';
  }

  @override
  String get relativeYesterday => 'Gestern';

  @override
  String savingChangesForTab(String tab) {
    return '$tab Veränderungen zu sparen…';
  }

  @override
  String unsavedChangesForTab(String tab) {
    return 'Sie haben $tab Änderungen nicht gespeichert.';
  }

  @override
  String get saving => 'Speichern…';

  @override
  String validationRequired(String field) {
    return '$field ist erforderlich';
  }

  @override
  String validationAscii(String field) {
    return '$field muss nur ASCII-Zeichen enthalten';
  }

  @override
  String validationMinCharacters(String field, int count) {
    return '$field muss mindestens $count Zeichen umfassen';
  }

  @override
  String validationMaxCharacters(String field, int count) {
    return '$field muss $count Zeichen oder weniger sein';
  }

  @override
  String validationMinDigits(String field, int count) {
    return '$field muss mindestens $count Ziffern sein';
  }

  @override
  String validationMaxDigits(String field, int count) {
    return '$field muss $count Ziffern oder weniger sein';
  }

  @override
  String validationNumeric(String field) {
    return '$field muss numerisch sein';
  }

  @override
  String validationMinimumCharacters(int count) {
    return 'Mindestzahl $count Zeichen';
  }

  @override
  String get validationValidEmail =>
      'Geben Sie eine gültige E-Mail-Adresse ein';

  @override
  String get validationValidNumber => 'Geben Sie eine gültige Nummer ein';

  @override
  String get validationNonnegativeCredits => 'Kredit kann nicht negativ sein';

  @override
  String get validationConfirmPassword => 'Bitte bestätigen Sie das Passwort';

  @override
  String get validationPasswordsMismatch => 'Passwörter passen nicht zusammen';

  @override
  String get validationStandardVin =>
      'VIN muss 17 alfanumerische Zeichen sein (außer I, O, Q)';

  @override
  String get validationVinAlphanumeric =>
      'VIN darf nur Buchstaben und Zahlen enthalten';

  @override
  String get validationThisField => 'Dieses Feld';

  @override
  String get validationFieldSimNumber => 'SIM-Nummer';

  @override
  String get mobileDataBackup => 'Daten Backup';

  @override
  String get mobileEffectiveRetention => 'Effektive Retention';

  @override
  String get mobileAdministratorLimit => 'Administrator Grenze';

  @override
  String get mobilePolicySource => 'Politik Quelle';

  @override
  String mobileUseAdministratorPolicy(String value1) {
    return 'Verwenden Sie die Administratorrichtlinie ($value1)';
  }

  @override
  String get mobileRetentionCleanupNotice =>
      'Historische Telemetrie älter als die Aufbewahrungszeit wird durch geplante Reinigung entfernt. Die Erhöhung der Aufbewahrung stellt gelöschte Daten nicht wieder her.';

  @override
  String mobileRetentionLimitError(String value1) {
    return 'Die Aufbewahrungsfrist darf $value1 Tage nicht überschreiten.';
  }

  @override
  String get mobileRetentionLoadError =>
      'Nicht in der Lage, Datenrückhaltung zu laden';

  @override
  String get mobileRetentionSaveError =>
      'Nicht möglich, Datenrückhaltung zu speichern';

  @override
  String get mobileRetentionSaved => 'Datensicherung aktualisiert';

  @override
  String get mobileRetentionUnsupported =>
      'Der Server gab eine nicht unterstützte Aufbewahrungspolitik zurück. Die Redaktion ist behinderte.';

  @override
  String get mobileDiscardDetailChanges =>
      'Veränderungen werden verloren gehen. Weiter geht es?';

  @override
  String get mobileLiveTrackingReconnecting => 'Live Tracking wiederverwenden…';

  @override
  String get mobileLastConnection => 'Letzte Verbindung';

  @override
  String get mobileTeamLoadError => 'Das Team konnte nicht geladen werden.';

  @override
  String get mobilePermissionsLoadError =>
      'Genehmigungen konnten nicht geladen werden.';

  @override
  String get mobileActivityLoadError =>
      'Aktivität konnte nicht geladen werden.';

  @override
  String get mobilePermissionsRetryError =>
      'Es ist nicht möglich, Berechtigungen zu laden oder zu speichern. Bitte versuchen Sie es noch einmal.';

  @override
  String get mobilePermissionMaps => 'Karten';

  @override
  String get mobilePermissionLandmarks => 'Orientierungspunkte';

  @override
  String get mobilePermissionShareTracking => 'Tracking Link teilen';

  @override
  String get mobilePrivacyPolicyLink => 'Datenschutzpolitik';

  @override
  String get mobilePageLinkError =>
      'Ich kann diese Seite nicht öffnen. Bitte versuchen Sie es noch einmal.';

  @override
  String get mobileInvalidServerQr =>
      'Dieser Code QR enthält keinen gültigen Server URL.';

  @override
  String get mobileServerUrlUpdated => 'Server URL aktualisiert';

  @override
  String get mobileServerUrlSaveFailed =>
      'Es ist nicht möglich, diesen Server zu speichern URL. Versuchen Sie es noch einmal.';

  @override
  String get mobileCameraConfigureManually =>
      'Kamera nicht verfügbar. Konfigurieren Sie den Server URL manuell.';

  @override
  String get mobileScanServerQr => 'Scan Server QR Code';

  @override
  String get mobileServerQrInstruction =>
      'Zeige deine Kamera auf einen Code QR mit der vollständigen API URL.';

  @override
  String get mobileCameraPermissionManual =>
      'Kamera nicht verfügbar. Überprüfen Sie die Kameraberechtigung oder konfigurieren Sie sie manuell.';

  @override
  String get mobileCameraUnavailableDevice =>
      'Die Kamera-Scanning ist auf diesem Gerät nicht verfügbar.';

  @override
  String get mobileConfigureManually => 'manuell konfigurieren';

  @override
  String get mobileScanServerQrAction => 'Server QR Code Scannen';

  @override
  String get mobileTrackingVehicleUnavailable =>
      'Dieses Fahrzeug ist nicht verfügbar oder wird Ihrem Konto nicht mehr zugeordnet.';

  @override
  String get mobileClusterSafetyDescription =>
      'Gruppe nahe gelegene Fahrzeuge. Dichte Ansichten werden automatisch gruppiert, um die Karte responsiv zu halten.';

  @override
  String get mobileWaitingForVehicle => 'Warten auf das Fahrzeug…';

  @override
  String get mobileLicenseTrackingBlocked =>
      'Tracking unavailable: Lizenz blocked';

  @override
  String get mobileServiceTrackingBlocked =>
      'Tracking unavailable: Service blocked';

  @override
  String get mobileNoTrackingDevice => 'Kein Tracking-Gerät zugewiesen';

  @override
  String get mobileVehicleTracking => 'Fahrzeugverfolgung';

  @override
  String get mobileLastGps => 'Letzte GPS';

  @override
  String get mobileCurrentMonthTransactionsEmpty =>
      'Keine Transaktionen in diesem Monat.';

  @override
  String get mobileViewAllHistory => 'Alle Geschichte ansehen';

  @override
  String get mobileTrackVehicle => 'Track Fahrzeug';

  @override
  String get mobileGpsTimeUnavailable => 'GPS Uhrzeit nicht verfügbar';

  @override
  String get mobileWaitingGps => 'GPS Standorte in Erwartung';

  @override
  String get mobileLiveConnectionConnected => 'Live Connection verbunden';

  @override
  String get mobilePauseFollowVehicle => 'Pause nach dem Fahrzeug';

  @override
  String get mobileFollowVehicle => 'Fahrzeug folgen';

  @override
  String get mobileVehicleNoLocation =>
      'Dieses Fahrzeug hat noch keinen gültigen Standort.';

  @override
  String get mobileLoadingVehicle => 'Ladewagen…';

  @override
  String get mobileVehicleLoadRetry =>
      'Unfähig, dieses Fahrzeug zu laden. Die Retrie.';

  @override
  String get mobileErrorSessionExpired =>
      'Ihre Sitzung ist abgelaufen. Bitte nochmals unterschreiben.';

  @override
  String get mobileErrorAccessDenied =>
      'Sie haben keinen Zugang zu diesen Informationen.';

  @override
  String get mobileErrorUnavailable =>
      'Diese Informationen sind nicht mehr verfügbar.';

  @override
  String get mobileErrorTimeout =>
      'Der Antrag wurde zeitlich ausgeschlossen. Bitte versuchen Sie es noch einmal.';

  @override
  String get mobileErrorRateLimit =>
      'Zu viele Anfragen. Bitte warten Sie einen Moment und versuchen Sie es erneut.';

  @override
  String get mobileErrorServiceUnavailable =>
      'Diese Informationen sind vorübergehend nicht verfügbar. Bitte versuchen Sie es später noch einmal.';

  @override
  String get mobileErrorConnection =>
      'Nicht in der Lage zu verbinden. Überprüfen Sie Ihre Internetverbindung und versuchen Sie es erneut.';

  @override
  String get mobileErrorSecureConnection =>
      'Eine sichere Verbindung war nicht möglich. Bitte versuchen Sie es später noch einmal.';

  @override
  String get mobileErrorCancelled =>
      'Der Antrag wurde storniert. Bitte versuchen Sie es noch einmal.';

  @override
  String get mobileErrorRequest =>
      'Nicht in der Lage, die Anfrage zu erfüllen. Bitte versuchen Sie es noch einmal.';

  @override
  String get mobileErrorTimeZone =>
      'Sie können Ihre Zeitzone nicht erkennen. Starten Sie die App neu und versuchen Sie es erneut.';

  @override
  String get adminLogBilling => 'Abrechnung';

  @override
  String get adminAddDevice => 'Gerät hinzufügen';

  @override
  String get mobileBlockedOnPage => 'Blockiert auf der Seite';

  @override
  String get mobileExpiringOnPage => 'Auslauf auf der Seite';

  @override
  String get validationAccountNameLetter =>
      'Name muss mindestens einen Buchstaben enthalten';

  @override
  String get validationAccountNameCharacters =>
      'Name enthält ungültige Zeichen';

  @override
  String get validationAccountNameSpaces =>
      'Name darf keine aufeinanderfolgenden Räume enthalten';

  @override
  String get validationAccountUsernameLetter =>
      'Benutzername muss mindestens einen Buchstaben enthalten';

  @override
  String get validationAccountUsernameCharacters =>
      'Benutzername enthält ungültige Zeichen';

  @override
  String get validationAccountAddressText => 'Adresse enthält ungültigen Text';

  @override
  String get validationAccountPostal =>
      'Geben Sie einen gültigen Postleitzahl ein';

  @override
  String get mobileCreateDriverError => 'Unfähig, einen Fahrer zu erstellen.';

  @override
  String get mobileCreateSubuserError =>
      'Es ist nicht möglich, Sub-User zu erstellen.';

  @override
  String get mobileLabelErrorRetry => 'Erneut versuchen';

  @override
  String get mobileLabelLoadMore => 'Laden mehr';

  @override
  String get mobileLabelDateEnd => 'Enddatum';

  @override
  String get mobileLabelValidationScopeRequired =>
      'Bitte wählen Sie mindestens ein Fahrzeug aus.';

  @override
  String get mobileLabelFilterAlertSeverity => 'Schwere';

  @override
  String get mobileLabelFilterAlertAckAcknowledged => 'Anerkannt';

  @override
  String get mobileLabelFilterLogsCategory => 'Kategorie';

  @override
  String get mobileLabelFilterSensorSensor => 'Sensorisch';

  @override
  String get mobileLabelCatalogDetailsTitle => 'Fahrzeugdetails';

  @override
  String get mobileLabelCatalogOverspeedTitle =>
      'Geschwindigkeitsüberschreitung';

  @override
  String get mobileLabelCatalogGeofenceTitle => 'Geofenz';

  @override
  String get mobileLabelCatalogSensorTitle => 'Sensorisch';

  @override
  String get mobileLabelKpiEngineHours => 'Motorstunden';

  @override
  String get mobileLabelKpiCritical => 'Kritisch';

  @override
  String get mobileLabelKpiAcknowledged => 'Anerkannt';

  @override
  String get mobileLabelDetailCopied => 'Kopiert';

  @override
  String get mobileLabelDetailCopy => 'Kopieren';

  @override
  String get mobileConfigureSensor => 'Konfigurationssensor';

  @override
  String get mobileCommandType => 'Befehl Typ';

  @override
  String get mobileCommandFields =>
      'Ersatz von Befehlsplatzhaltern vor dem Versenden';

  @override
  String get backendDiskPool => 'Disk Pool Rückseite';

  @override
  String get listenerDiskPool => 'Disk Pool Hörgerät';

  @override
  String get diskPoolData => 'Disk Pool Daten';

  @override
  String get poolUnavailable => 'Kontra unzugänglich';

  @override
  String get poolPending => 'Schätzungsdaten, die auf Verarbeitung warten';

  @override
  String get jobVehicleId => 'Fahrzeug ID';

  @override
  String get jobDistance => 'Entfernung';

  @override
  String get jobMoving => 'In Fahrt';

  @override
  String get jobTrips => 'Fahrten';

  @override
  String get jobStatus => 'Status zu';

  @override
  String get jobVehicle => 'Fahrzeug';

  @override
  String get jobVelocity => 'Geschwindigkeit';

  @override
  String get jobEngine => 'Motorisch';

  @override
  String get jobIdle => 'Leerlauf';

  @override
  String get jobStopped => 'Angehalten';

  @override
  String get jobAlerts => 'Warnungen';

  @override
  String get jobType => 'Typ';

  @override
  String get jobTop => 'Höchstgeschwindigkeit';

  @override
  String get jobAverage => 'Durchschnittliche Geschwindigkeit';

  @override
  String get jobStart => 'Starten';

  @override
  String get jobEnd => 'Ende';

  @override
  String get jobLocation => 'Standort';

  @override
  String get jobDriver => 'Fahrer';

  @override
  String get jobTimestamp => 'Datum und Zeit';

  @override
  String get jobCreateError => 'Bericht konnte nicht generiert werden.';

  @override
  String get jobSeeSaved => 'Sehen Sie gespeicherte Berichte an';

  @override
  String get jobSpeedLimit => 'Geschwindigkeitsbegrenzung';

  @override
  String get jobUnavailable => 'Die Auswahl ist nicht mehr verfügbar.';

  @override
  String get mobileAcknowledgement => 'Anerkennung';

  @override
  String get fleetAllLabel => 'Alle';

  @override
  String get fleetTimeline => 'Timeline';

  @override
  String get homeVersion => 'Version zu';

  @override
  String get jobEmptyPlan => 'Keine Verträge in dieser Zeit';

  @override
  String get jobEventTime => 'Veranstaltungszeit';

  @override
  String get jobLast => 'Letzte Aktualisierung';

  @override
  String get jobGaps => 'Berichterstattung Lücken';

  @override
  String get jobIgnition => 'Zündung';

  @override
  String get jobPacketType => 'Paket Typ';

  @override
  String get jobNotes => 'Notizen';

  @override
  String get jobLocalTime => 'Zeit in lokaler Gerätezeit angezeigt';

  @override
  String get jobZone => 'Zeitzone';

  @override
  String get jobYes => 'Ja';

  @override
  String get jobNo => 'Nein';

  @override
  String get jobLoadError => 'Der Bericht konnte nicht geladen werden.';

  @override
  String get mapFloat => 'Offene schwimmende Karte';

  @override
  String get mapFloatError =>
      'Sie können die schwimmende Karte nicht öffnen. Überprüfen Sie die Bild-in-Bild-Erlaubnis für OpenVTS in Android-Einstellungen.';

  @override
  String get cameraLive => 'Live-Video';

  @override
  String get cameraLiveBadge => 'LIVE';

  @override
  String get cameraOffline =>
      'Das Dashcam offline. Verbinden Sie es erneut, um Live- oder aufgezeichnete Videos anzuzeigen.';

  @override
  String get cameraReplayFailed =>
      'Die Aufnahme konnte nicht geladen werden. Überprüfen Sie die Verbindung und versuchen Sie es erneut.';

  @override
  String get cameraMute => 'Stummschalten';

  @override
  String get cameraUnmute => 'Ton einschalten';

  @override
  String get cameraVolume => 'Videolautstärke';

  @override
  String get cameraTalk => 'Mit Fahrer sprechen';

  @override
  String get cameraStopTalk => 'Mikrofon ausschalten';

  @override
  String get cameraMicPermission =>
      'Erlauben Sie Mikrofonzugriff in den Einstellungen, um mit dem Fahrer zu sprechen.';

  @override
  String get cameraTalkFailed => 'Intercom nicht verfügbar. Das Mikrofon ab.';

  @override
  String get cameraResize => 'Ziehen, um die Größe zu ändern';

  @override
  String get cameraMove => 'Ziehen, um das Video zu verschieben';

  @override
  String get cameraSpeed => 'Wiedergabegeschwindigkeit';

  @override
  String get cameraReconnect => 'Wiederverbindung…';

  @override
  String get cameraChannel => 'Kanal';

  @override
  String get cameraAddWindow => 'Kanal in neuem Fenster öffnen';

  @override
  String get cameraFloat => 'Video im Bild-in-Bild-Modus öffnen';

  @override
  String get cameraFloatError =>
      'Fliegende Videos können nicht geöffnet werden. Überprüfen Sie die Bild-in-Bild-Erlaubnis für OpenVTS in Android-Einstellungen.';

  @override
  String get cameraShowWindow => 'Fenster an die Front bringen';

  @override
  String cameraWindowLimit(int count) {
    return 'Bis zu $count Videofenster können gleichzeitig geöffnet werden. Schließen Sie ein Fenster, um einen anderen Kanal zu öffnen.';
  }

  @override
  String get cameraWait => 'Mit der Kamera verbunden…';

  @override
  String get cameraRecordingWait => 'Laden Aufzeichnungen…';

  @override
  String get cameraNoFrames =>
      'Kein Video von der Dashcam. Überprüfen Sie Ihre Verbindung und Retry.';

  @override
  String get cameraPaused =>
      'Das Video wurde unterbrochen, während die App im Hintergrund war.';

  @override
  String get cameraFailed =>
      'Live Video ist nicht verfügbar. Überprüfen Sie die Kamera und Ihren Zugang.';

  @override
  String get cameraReplay => 'Videowiedergabe';

  @override
  String get cameraRange =>
      'Wählen Sie ein vergangenes Intervall von bis zu 24 Stunden.';

  @override
  String get cameraNoVideo =>
      'Keine Aufzeichnung für diese Zeit und Qualität. Versuchen Sie eine andere Zeit oder Qualität.';

  @override
  String get cameraBusy =>
      'Kamera beschäftigt oder offline. Schließen Sie andere Live- oder Wiedergabefenster und versuchen Sie es erneut.';

  @override
  String get cameraReplayEnd => 'Ende der ausgewählten Aufnahme';

  @override
  String get cameraPlay => 'Video abspielen';

  @override
  String get cameraExpand => 'Vollbild';

  @override
  String get cameraShrink => 'Vollbild verlassen';

  @override
  String get cameraQuality => 'Aufnahmequalität';

  @override
  String get cameraOptimized => 'Optimiert';

  @override
  String get mapReplayLabel => 'Wiedergabe';

  @override
  String get mapEventsLabel => 'Ereignisse';
}
