// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get networkOffline => 'Χωρίς σύνδεση στο διαδίκτυο';

  @override
  String get shareTrackAction => 'Κοινοποίηση';

  @override
  String get shareTrackFailure => 'Δεν μπορώ να μοιραστώ αυτό το link.';

  @override
  String get fleetRunningFor => 'Τρέχοντας για';

  @override
  String get fleetStoppedFor => 'Σταματάει για';

  @override
  String get fleetHistoryChooseDay =>
      'Επιλέξτε μια μέρα για να δείτε τη διαδρομή, τις στάσεις και το χρονοδιάγραμμα.';

  @override
  String get fleetHistorySelectDate => 'Επιλέξτε Ημερομηνία';

  @override
  String get fleetHistoryEmptyDay => 'Καμία ιστορία για σήμερα.';

  @override
  String get fleetHistoryRouteSaved => 'Σωτηρία οδού';

  @override
  String get fleetHistoryOptions => 'Ιστορικές επιλογές';

  @override
  String get fleetHistoryFilters => 'Σταματά και υπερταχύνεται';

  @override
  String get fleetHistorySaveRoute => 'Αποθήκευση as Διαδρομή';

  @override
  String get fleetHistoryExports => 'Πλήρης ιστορία εξαγωγών';

  @override
  String get fleetHistoryExportRequestFailed =>
      'Δεν είναι δυνατή η ολοκλήρωση της αίτησης εξαγωγής. Δοκιμάστε ξανά';

  @override
  String get fleetHistoryCancelExport => 'Ακύρωση εξαγωγών';

  @override
  String get fleetHistoryDownload => 'Λήψη';

  @override
  String get fleetHistoryRows => 'Γραμμές';

  @override
  String get fleetHistorySaveFailed => 'Δεν μπορούμε να σώσουμε το δρόμο.';

  @override
  String get fleetHistoryExportFailed =>
      'Δεν μπορούμε να εξάγουμε την ιστορία.';

  @override
  String get fleetHistoryStartPoint => 'ΠΡΩΤΟ ΣΗΜΕΙΟ';

  @override
  String get fleetHistoryEndPoint => 'Τελικός Πόντος';

  @override
  String get fleetHistoryMinimum => 'Ελάχιστη στάση (min)';

  @override
  String get fleetHistoryData => 'Δεδομένα';

  @override
  String get fleetHistoryProvisional => 'Προσωρινή';

  @override
  String get fleetHistoryEstimated => 'Εκτιμώμενη';

  @override
  String get fleetHistoryAverage => 'Avg Ταχύτητα';

  @override
  String get fleetHistoryMaximum => 'Max Ταχύτητα';

  @override
  String get fleetHistoryDurations => 'ΔΙΑΡΚΕΙΑ';

  @override
  String get fleetHistoryMinStop => 'Μίνι Σταμάτη';

  @override
  String get fleetVehicleDetails => 'Στοιχεία οχήματος';

  @override
  String get fleetSpeed => 'Ταχύτητα';

  @override
  String get fleetFrom => 'Από';

  @override
  String get fleetTo => 'Έως';

  @override
  String get fleetEventDetails => 'Λεπτομέρειες εκδήλωσης';

  @override
  String get jobR01 => 'Δραστηριότητα και χρήση οχημάτων';

  @override
  String get jobR02 => 'Αναφορά Trip';

  @override
  String get jobR03 => 'Έκθεση Landmark';

  @override
  String get jobR04 => 'ΕΠΙΒΑΛΛΟΝ ΕΚΘΕΣΗ';

  @override
  String get jobR05 => 'Ημερομηνία έκθεσης';

  @override
  String get jobR06 => 'Έκθεση αισθητήρων';

  @override
  String get jobR07 => 'Ενημερωτική έκθεση';

  @override
  String get jobR08 => 'Λογισμικό Έκθεση';

  @override
  String get jobR09 => 'GPS Ποιότητα & Διαχείριση';

  @override
  String get jobR10 => 'Συμπεριφορά οδηγού & Ασφάλεια';

  @override
  String get jobR11 => 'Έκθεση δραστηριότητας χρήστη';

  @override
  String get jobR12 => 'Σχεδιασμένο vs Πραγματικό';

  @override
  String get jobR13 => 'Συνοπτική παρουσίαση του Στόλου';

  @override
  String get jobSaved => 'Σώθηκαν οι εκθέσεις';

  @override
  String get jobAvailable => 'Διαθέσιμες εκθέσεις';

  @override
  String get jobNoSaved => 'Δεν έχουν αποθηκευτεί ακόμα αναφορές';

  @override
  String get jobQueued => 'Κεφαλονιά';

  @override
  String get jobRunning => 'γεννήσεις';

  @override
  String get jobCancelling => 'Ακύρωση';

  @override
  String get jobCancelled => 'Ακύρωση';

  @override
  String get jobFailed => 'Απέτυχε';

  @override
  String get jobComplete => 'Ολοκληρώθηκε';

  @override
  String get jobDaily => 'Καθημερινά παράθυρα';

  @override
  String get jobAdvanced => 'Αναφορά ρυθμίσεων';

  @override
  String get jobMine => 'Η Δραστηριότητα Μου';

  @override
  String get jobEveryone => 'Όλοι οι επιτρεπόμενοι χρήστες';

  @override
  String get jobPlaces => 'Γεωφάνες και μέρη';

  @override
  String get jobRadius => 'POI ραδιοφωνική ακτίνα (m)';

  @override
  String get jobSensor => 'Αισθητήρες';

  @override
  String get jobMin => 'Μίνιμουμ';

  @override
  String get jobMax => 'Μέγιστο';

  @override
  String get jobGap => 'Πληροφορίες για το κενό (min)';

  @override
  String get jobDelay => 'Ημερομηνία λήξης (min)';

  @override
  String get jobQuiet => 'Χωρίς στοιχεία (χ)';

  @override
  String get jobJump => 'Σημείο αναρρίχησης (km/h)';

  @override
  String get jobDrift => 'GPS ΔΙΑΡΚΕΙΑ (μ)';

  @override
  String get jobReview => 'Δείτε τις επιλογές, τις ημερομηνίες και τα όρια.';

  @override
  String get jobNarrow =>
      'Επεξεργαστείτε την αναζήτηση για να δείτε περισσότερους αγώνες.';

  @override
  String get jobJourney => 'Βλέπε ταξίδι';

  @override
  String get jobRoute => 'Ταξίδι';

  @override
  String get jobDelete => 'Διαγραφή αυτής της αποθηκευμένης έκθεσης;';

  @override
  String get jobCancel => 'Ακύρωση της γενιάς των εκθέσεων;';

  @override
  String get jobCheck =>
      'Ελέγξτε τις αποθηκευμένες αναφορές πριν δημιουργήσετε ξανά.';

  @override
  String get jobFull => 'Πλήρης έκθεση εξαγωγών';

  @override
  String get jobResults => 'Αποτελέσματα';

  @override
  String get jobRecords => 'ρεκόρ';

  @override
  String get jobSpeed => 'Ελάχιστη ταχύτητα (km/h)';

  @override
  String get jobDeviceTime => 'Χρονολογικές ζώνες συσκευών';

  @override
  String get jobPrevious => 'Προηγούμενη σελίδα';

  @override
  String get jobNext => 'Επόμενη σελίδα';

  @override
  String get jobActive =>
      'Δημιουργία στο παρασκήνιο. Μπορείτε να επιστρέψετε από τις Αποθηκευμένες αναφορές.';

  @override
  String get fleetHourUnit => 'h';

  @override
  String get fleetSecondUnit => 's';

  @override
  String get fleetList => 'Λίστα';

  @override
  String get fleetIdle => 'Ρελαντί';

  @override
  String get fleetNoData => 'Χωρίς δεδομένα';

  @override
  String get fleetSearch => 'Αναζήτηση ονόματος ή πλακέ';

  @override
  String get fleetRestricted => 'Περιορισμένη';

  @override
  String get fleetNotReported => 'Δεν υπάρχει ενημέρωση';

  @override
  String get fleetSpeedUnit => 'km/h';

  @override
  String get fleetDistanceToday => 'Η σημερινή απόσταση';

  @override
  String get fleetEngineOn => 'Ανάφλεξη ενεργή';

  @override
  String get fleetEngineOff => 'Ανάφλεξη ανενεργή';

  @override
  String get fleetUpdated => 'Τελευταία ενημέρωση';

  @override
  String get fleetAllApps => 'Όλα τα apps';

  @override
  String get fleetOpenMap => 'Ανοιχτός χάρτης';

  @override
  String get fleetResetFilters => 'Φωτεινά φίλτρα';

  @override
  String get date => 'Ημερομηνία';

  @override
  String get time => 'Ώρα';

  @override
  String get direction => 'ΟΔΗΓΙΑ';

  @override
  String get units => 'Μονάδες';

  @override
  String get appTitle => 'OpenVTS';

  @override
  String get settings => 'Ρυθμίσεις';

  @override
  String get localization => 'Τοπικοποίηση';

  @override
  String get language => 'Γλώσσα';

  @override
  String get theme => 'Θέμα';

  @override
  String get dateFormat => 'Μορφή ημερομηνίας';

  @override
  String get timeFormat => 'Μορφή ώρας';

  @override
  String get timezone => 'Ζώνη ώρας';

  @override
  String get use24Hour => '24ωρη ώρα';

  @override
  String get save => 'Αποθήκευση';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get edit => 'Επεξεργασία';

  @override
  String get search => 'Αναζήτηση';

  @override
  String get delete => 'Διαγραφή';

  @override
  String get reset => 'Επαναφορά';

  @override
  String get close => 'Κλείσιμο';

  @override
  String get back => 'Πίσω';

  @override
  String get next => 'Επόμενο';

  @override
  String get prev => 'Προηγούμενο';

  @override
  String get loading => 'Φόρτωση…';

  @override
  String get error => 'Σφάλμα';

  @override
  String get success => 'Επιτυχία';

  @override
  String get warning => 'Προειδοποίηση';

  @override
  String get light => 'Φωτεινό';

  @override
  String get dark => 'Σκοτεινό';

  @override
  String get system => 'Σύστημα';

  @override
  String get en => 'Αγγλικά';

  @override
  String get hi => 'Ινδία';

  @override
  String get ar => 'Αραβικά';

  @override
  String get es => 'Ισπανικά';

  @override
  String get fr => 'Γαλλικά';

  @override
  String get pt => 'Πορτογαλικά';

  @override
  String get profile => 'Προφίλ';

  @override
  String get logout => 'Αποσύνδεση';

  @override
  String get login => 'Σύνδεση';

  @override
  String get register => 'Εγγραφή';

  @override
  String get administrators => 'διαχειριστές';

  @override
  String get payments => 'Πληρωμές';

  @override
  String get support => 'Υποστήριξη';

  @override
  String get tickets => 'Εισιτήρια';

  @override
  String get home => 'Αρχική';

  @override
  String get dashboard => 'Πίνακας ελέγχου';

  @override
  String get keepEditing => 'Συνεχίστε την επεξεργασία';

  @override
  String get discardChanges => 'Αλλαγές απορρίψεων';

  @override
  String get unsavedChanges => 'Ανεπιθύμητες αλλαγές';

  @override
  String get refresh => 'Ανανέωση';

  @override
  String get selectLanguage => 'Επιλογή γλώσσας';

  @override
  String get selectTheme => 'Επιλογή θεμάτων';

  @override
  String get selectDateFormat => 'Επιλέξτε μορφή ημερομηνίας';

  @override
  String get selectTimeFormat => 'Επιλέξτε μορφή ώρας';

  @override
  String get selectTimezone => 'Επιλέξτε ζώνη ώρας';

  @override
  String previewDate(String date) {
    return 'Προηγούμενο άρθρο: $date';
  }

  @override
  String previewTime(String time) {
    return 'Προηγούμενο άρθρο: $time';
  }

  @override
  String get settingsUpdated => 'Ενημερωμένες ρυθμίσεις';

  @override
  String get profileUpdated => 'Προφίλ ενημερώθηκε.';

  @override
  String get localizationUpdated => 'Ενημερωμένες ρυθμίσεις τοποθεσίας';

  @override
  String get failedToUpdate =>
      'Δεν κατάφερε να ενημερώσει. Παρακαλώ προσπαθήστε ξανά.';

  @override
  String get noData => 'Δεν υπάρχουν διαθέσιμα δεδομένα';

  @override
  String get retry => 'Δοκιμή ξανά';

  @override
  String get confirmDiscard => 'Απαλλαγή από τις μη αναληφθείσες αλλαγές.';

  @override
  String confirmDiscardMessage(String tab) {
    return 'Το $tab δεν έχει αποθηκευμένα άρθρα. Η απόρριψη θα χάσει αυτές τις αλλαγές.';
  }

  @override
  String get reportsTitle => 'Αναφορές';

  @override
  String get reportsSearchHint => 'Αναζητήσεις αναφορών…';

  @override
  String reportsNoResultsFor(Object query) {
    return 'Δεν βρέθηκαν μηνύματα για \"$query\"';
  }

  @override
  String get reportsGenerate => 'Δημιουργία έκθεσης';

  @override
  String get reportsGenerating => 'Γεννήσεις…';

  @override
  String get reportsReset => 'Επαναφορά';

  @override
  String get reportsNoResults =>
      'Δεν βρέθηκαν αποτελέσματα για τα επιλεγμένα φίλτρα.';

  @override
  String get reportsScopeAll => 'Όλα Οχήματα';

  @override
  String get reportsScopeSingle => 'Μοναδικό όχημα';

  @override
  String get reportsScopeMultiple => 'Πολλαπλά οχήματα';

  @override
  String get reportsScopeGroup => 'Ομάδα';

  @override
  String get reportsScopeSelectVehicle => 'Επιλογή οχήματος';

  @override
  String get reportsScopeSelectVehicles => 'Επιλογή οχημάτων';

  @override
  String get reportsScopeSelectGroup => 'Επιλογή ομάδας';

  @override
  String get reportsScopeSearchHint => 'Αναζήτηση με όνομα, φύλλο ή IMEI…';

  @override
  String get reportsScopeDone => 'Τέλος';

  @override
  String reportsScopeNVehiclesSelected(Object count) {
    return '$count επιλεγμένα οχήματα';
  }

  @override
  String get reportsDateFrom => 'Έναρξη';

  @override
  String get reportsDateTo => 'ΤΕΛΟΣ';

  @override
  String get adminRole => 'ΑΔΜΗ';

  @override
  String get users => 'Χρηστών';

  @override
  String get vehicles => 'Οχήματα';

  @override
  String get drivers => 'Οδηγοί';

  @override
  String get team => 'Ομάδα';

  @override
  String get inventory => 'Απόθεμα';

  @override
  String get map => 'Χάρτης';

  @override
  String get transactions => 'συναλλαγές';

  @override
  String get calendar => 'Ημερολόγιο';

  @override
  String get logs => 'Αρχεία καταγραφής';

  @override
  String get plans => 'ΣΧΕΔΙΑΣΜΟΙ';

  @override
  String get roles => 'Ρόλοι';

  @override
  String get smtp => 'SMTP';

  @override
  String get settingsDescription =>
      'Διαχείριση προφίλ, τοποθεσίας και SMTP ρυθμίσεων.';

  @override
  String get localizationDescription =>
      'Γλώσσα, ημερομηνία/ώρα, μονάδες και προεπιλεγμένη εστίαση χάρτη.';

  @override
  String get whiteLabel => 'Λευκή ετικέτα';

  @override
  String get saveChanges => 'Αποθήκευση αλλαγών';

  @override
  String get textDirection => 'Κατεύθυνση κειμένου';

  @override
  String get languageAndDirection => 'Γλώσσα & Κατεύθυνση';

  @override
  String get languageAndDirectionSubtitle =>
      'Γλώσσα διεπαφής και κατεύθυνση κειμένου.';

  @override
  String get dateAndTime => 'Ημερομηνία & Ώρα';

  @override
  String get dateAndTimeSubtitle =>
      'Ημερομηνία μορφή, στυλ ώρας και ζώνη ώρας.';

  @override
  String get unitsAndTheme => 'Ενότητες & Θέμα';

  @override
  String get unitsAndThemeSubtitle =>
      'Μονάδες απόστασης και εμφάνιση εφαρμογής.';

  @override
  String get defaultMapFocus => 'Προεπιλεγμένη εστίαση χάρτη';

  @override
  String get defaultMapFocusSubtitle => 'Αρχικό κέντρο χάρτη και επίπεδο ζουμ.';

  @override
  String get couldNotLoadLocalization =>
      'Δεν μπορεί να φορτώσει την τοποθεσία.';

  @override
  String get localizationSaved => 'Τοποθεσία Σώθηκε';

  @override
  String get quickPresets => 'Γρήγορη προετοιμασία';

  @override
  String get settingsHeaderSubtitle =>
      'Προφίλ, branding, mail, εντοπισμός και προτιμήσεις πλατφόρμας.';

  @override
  String get localizationPreview => 'Προηγούμενο άρθροΠροηγούμενο';

  @override
  String get latitude => 'Γεωγραφικό πλάτος';

  @override
  String get longitude => 'Γεωγραφικό μήκος';

  @override
  String get mapZoom => 'Χάρτης Zoom';

  @override
  String get mapCenter => 'Κέντρο χάρτη';

  @override
  String get kilometers => 'χιλιομέτρων';

  @override
  String get miles => 'Μίλια';

  @override
  String get latitudeRequired => 'Απαιτείται η ευρυζωνικότητα.';

  @override
  String get validLatitude => 'Εισάγετε ένα έγκυρο πλάτος.';

  @override
  String get latitudeRange =>
      'Γεωγραφικό πλάτος πρέπει να είναι μεταξύ -90 και 90.';

  @override
  String get longitudeRequired => 'Απαιτείται η μακροζωία.';

  @override
  String get validLongitude => 'Εισάγετε μια έγκυρη μακρότητα.';

  @override
  String get longitudeRange =>
      'Γεωγραφικό μήκος πρέπει να είναι μεταξύ -180 και 180.';

  @override
  String get mapZoomRequired => 'Απαιτείται χάρτης zoom.';

  @override
  String get validMapZoom => 'Εισάγετε ένα έγκυρο επίπεδο ζουμ.';

  @override
  String get mapZoomRange => 'Το ζουμ χάρτη πρέπει να είναι μεταξύ 1 και 22.';

  @override
  String get unsupportedLanguageFallback =>
      'Η αποθηκευμένη γλώσσα δεν είναι διαθέσιμη στην εφαρμογή. Επιλέξτε μια υποστηριζόμενη γλώσσα. το αγγλικό χρησιμοποιείται προς το παρόν.';

  @override
  String homeWorkspace(Object role) {
    return '$role Εργασιακά';
  }

  @override
  String get homeAccessUnavailable =>
      'Η πρόσβαση στον χώρο εργασίας δεν μπορούσε να ανανεωθεί. Κατεβάστε το για να επιστρέψετε.';

  @override
  String get homeCopyright => '© 2026 Open VTS Όλα τα δικαιώματα διατηρούνται.';

  @override
  String get lightMode => 'Φως μόδας';

  @override
  String get darkMode => 'Σκοτεινή μόδα';

  @override
  String get landmarksStudio => 'Στούντιο Landmarks';

  @override
  String get trackLinks => 'Αριστερά Τραπέζια';

  @override
  String get messages => 'Μηνύματα';

  @override
  String get accounts => 'Λογαριασμοί';

  @override
  String get notifications => 'Ειδοποιήσεις';

  @override
  String get operations => 'Επιχειρήσεις';

  @override
  String get server => 'Διακομιστής';

  @override
  String get trips => 'Διαδρομές';

  @override
  String get documents => 'Έγγραφα';

  @override
  String get userRole => 'Χρήστης';

  @override
  String get subuserRole => 'Υποχρεωτική';

  @override
  String get driverRole => 'Οδηγός';

  @override
  String get superadminRole => 'ΣούπερΑδερφός';

  @override
  String get demoReadOnly => 'ΔΙΑΒΑΣΤΕ ΕΠΙΣΗΣ: Read-only';

  @override
  String get security => 'Ασφάλεια';

  @override
  String get routeBuilderCreate => 'Δημιουργία Διαδρομή';

  @override
  String get routeBuilderEdit => 'Επεξεργασία Διαδρομή';

  @override
  String get routeBuilderName => 'Διαδρομή Όνομα';

  @override
  String get routeBuilderNameHint => 'Για παράδειγμα, οι πρωινές παραδόσεις';

  @override
  String get routeBuilderNameError =>
      'Πληκτρολογήστε ένα όνομα διαδρομής με τουλάχιστον 2 χαρακτήρες.';

  @override
  String get routeBuilderStops => 'Σταματάει';

  @override
  String get routeBuilderAddStop => 'Αφήστε το σταματήστε';

  @override
  String get routeBuilderEditStop => 'ΕΔΩ ΣΤΑΜΑΤΗΣ';

  @override
  String get routeBuilderStopName => 'Σταματήστε το όνομα';

  @override
  String get routeBuilderStopNameError =>
      'Πληκτρολογήστε ένα όνομα που έχει από 1 έως 160 χαρακτήρες.';

  @override
  String get routeBuilderAddress => 'Διεύθυνση (optional)';

  @override
  String get routeBuilderCoordinates => 'Συντονισμοί';

  @override
  String get routeBuilderLatitude => 'Γεωγραφικό πλάτος';

  @override
  String get routeBuilderLongitude => 'Γεωγραφικό μήκος';

  @override
  String get routeBuilderCoordinateError =>
      'Εισάγετε ένα έγκυρο πλάτος (−90 έως 90) και μήκος (−180 έως 180).';

  @override
  String get routeBuilderMap => 'Επιλέξτε το χάρτη';

  @override
  String get routeBuilderMapHint =>
      'Πατήστε το χάρτη για να επιλέξετε μια θέση στάσης.';

  @override
  String get routeBuilderUseLocation => 'Χρησιμοποιήστε τοποθεσία';

  @override
  String get routeBuilderPoi => 'Σημείο ενδιαφέροντος';

  @override
  String get routeBuilderGeofence => 'Γεωφράχτης';

  @override
  String get routeBuilderLandmarkSearch => 'Αναζήτηση διασωθέντων ορόσημων';

  @override
  String get routeBuilderNoLandmarks =>
      'Δεν υπάρχει αντιστοιχία σημείων με έγκυρες συντεταγμένες.';

  @override
  String get routeBuilderLandmarkError =>
      'Δεν μπορούσε να φορτώσει αποθηκευμένα ορόσημα. Παρακαλώ προσπαθήστε ξανά.';

  @override
  String get routeBuilderStopLimit =>
      'Μια διαδρομή μπορεί να περιέχει έως και 100 στάσεις, συμπεριλαμβανομένης της επιστροφής.';

  @override
  String get routeBuilderMinimumStops =>
      'Προσθέστε τουλάχιστον 2 ξεχωριστές στάσεις.';

  @override
  String get routeBuilderRoundTrip => 'Επιστροφή στην αρχή';

  @override
  String get routeBuilderRoundTripHint =>
      'Προσθέστε το σημείο εκκίνησης ως τελικό προορισμό.';

  @override
  String get routeBuilderOptimize => 'Βελτιστοποιήστε την εντολή';

  @override
  String get routeBuilderOptimizeHint =>
      'Το Reorders σταματά χρησιμοποιώντας γεωγραφική απόσταση, διατηρώντας την αρχή και τον προορισμό σας. Η απόσταση υπολογίζεται ξεχωριστά.';

  @override
  String get routeBuilderRoadPath => 'Προηγούμενο άρθροΠροβλέψεις για το δρόμο';

  @override
  String get routeBuilderRouting => 'Υπολογισμός της διαδρομής…';

  @override
  String get routeBuilderRoutingError =>
      'Δεν υπάρχει διαθέσιμη διαδρομή οδήγησης. Ελέγξτε τις θέσεις στάσης ή τη σύνδεσή σας και στη συνέχεια προσπαθήστε ξανά.';

  @override
  String get routeBuilderReady => 'Οδηγός έτοιμος για την πορεία';

  @override
  String get routeBuilderChanged =>
      'Άλλαξαν οι στάσεις. Προβλέψτε τη νέα διαδρομή οδήγησης πριν εξοικονομήσετε.';

  @override
  String get routeBuilderSaveError =>
      'Δεν μπορούσε να σώσει το δρόμο. Παρακαλώ προσπαθήστε ξανά.';

  @override
  String get routeBuilderAccessDenied =>
      'Δεν έχετε δικαιώματα για να δημιουργήσετε ή να επεξεργαστείτε διαδρομές.';

  @override
  String get routeBuilderOrigin => 'Έναρξη';

  @override
  String get routeBuilderDestination => 'προορισμός';

  @override
  String get routeBuilderWaypoint => 'Διακοπή';

  @override
  String get routeBuilderShapePoint => 'Δρόμος Μορφή';

  @override
  String get routeBuilderMoveUp => 'Μετακινήστε νωρίτερα';

  @override
  String get routeBuilderMoveDown => 'Μετακίνηση αργότερα';

  @override
  String get routeBuilderRemove => 'Αφαιρέστε το stop';

  @override
  String get routeBuilderNoStops =>
      'Προσθέστε το σημείο εκκίνησης και τον προορισμό σας, στη συνέχεια οποιαδήποτε στάσεις κατά μήκος του δρόμου.';

  @override
  String get routeBuilderSavedGeometry => 'Σώθηκε ο δρόμος';

  @override
  String get routeBuilderEditingLoadError =>
      'Δεν μπορώ να φορτώσω ολόκληρη τη διαδρομή. Επιστρέψτε και προσπαθήστε ξανά.';

  @override
  String get routeBuilderDiscardTitle => 'Αλλαγή του δρόμου;';

  @override
  String get routeBuilderDiscardMessage =>
      'Οι μη αποθηκευμένες αλλαγές διαδρομής σας θα χαθούν.';

  @override
  String get routeBuilderDiscard => 'Απορρίψεις';

  @override
  String get routeBuilderKeepEditing => 'Συνεχίστε την εκτύπωση';

  @override
  String get routeBuilderClose => 'Κλείσιμο';

  @override
  String get routeBuilderRetry => 'Δοκιμάστε ξανά';

  @override
  String get routeBuilderMapAttribution =>
      '© OpenStreetMap συνεισφέροντες · Δρομολόγηση: OSRM';

  @override
  String get routeBuilderRouteDetails => 'Λεπτομέρειες διαδρομής';

  @override
  String get routeBuilderMinutes => 'Μιν';

  @override
  String get routeBuilderDistanceUnit => 'km';

  @override
  String get routeBuilderChooseSource => 'Προσθέστε ένα σταμάτημα από';

  @override
  String get routeBuilderLandmarksPermission =>
      'Τα αποθηκευμένα ορόσημα απαιτούν την άδεια των ορόσημων.';

  @override
  String get routeBuilderShapeHint =>
      'Τα σημεία σχήματος καθοδηγούν το μονοπάτι. Δεν είναι στάσεις παράδοσης. Η βελτιστοποίηση αφαιρεί τα σημεία σχήματος.';

  @override
  String get routeBuilderGeofenceHint =>
      'Χρησιμοποιήστε το Geofence Center. Επιβεβαιώστε ότι είναι προσβάσιμος από το δρόμο.';

  @override
  String selectField(Object field) {
    return 'Επιλογή $field';
  }

  @override
  String searchField(Object field) {
    return 'Αναζήτηση $field';
  }

  @override
  String noMatchingField(Object field) {
    return 'Δεν παίζει $field';
  }

  @override
  String fieldRequired(Object field) {
    return '$field είναι υποχρεωτικό';
  }

  @override
  String get clearSelection => 'Εκκαθάριση';

  @override
  String get clearSearch => 'Εκκαθάριση Αναζήτηση';

  @override
  String get noResults => 'Δεν βρέθηκαν αποτελέσματα';

  @override
  String get select => 'Επιλογή';

  @override
  String get unableToLoad => 'Δεν μπορείς να φορτώσεις';

  @override
  String get mobileApiToken => 'API ΤΕΧΝΟΛΟΓΙΑ';

  @override
  String get mobileTokenOnce =>
      'Αυτό το token εμφανίζεται μόνο μία φορά. Αποθηκεύστε το με ασφάλεια. Οποιοσδήποτε έχει πρόσβαση στα επιλεγμένα API δικαιώματα.';

  @override
  String get mobileSaveRecovery => 'Αποθηκεύστε τους κωδικούς ανάκτησης';

  @override
  String get mobileRecoveryHelp =>
      'Κάθε κώδικας λειτουργεί μία φορά αν χάσετε τον πιστοποιητή σας. Αντικαθιστούν τους προηγούμενους κωδικούς ανάκτησης. Κρατήστε τα σε ασφαλές μέρος.';

  @override
  String get mobileCopiedSecurely => 'Αντιγράφει. Αποθηκεύστε το με ασφάλεια.';

  @override
  String get mobileSavedSecurely => 'Το έσωσα με ασφάλεια';

  @override
  String get mobileDone => 'Τέλος';

  @override
  String get mobileRevokeTokenQuestion => 'API Επαναφορά των Τροφίμων.';

  @override
  String mobileTokenStops(Object name) {
    return 'Το $name θα σταματήσει αμέσως να λειτουργεί.';
  }

  @override
  String get mobileRevoke => 'Ανακαλεί';

  @override
  String get mobileMfa => 'Πολυπαραγωγική αυθεντικότητα';

  @override
  String get mobileMfaOn => 'MFA ΕΔΩ';

  @override
  String get mobileMfaOff => 'MFA ΕΞΑΡΤΗΘΗΚΕ';

  @override
  String get mobileMfaHelp =>
      'Προστατέψτε την είσοδο με την εφαρμογή επαλήθευσης ταυτότητας.';

  @override
  String get mobileSecuritySessions =>
      'Οι αλλαγές ασφαλείας υπογράφουν άλλες συνεδρίες και ακυρώνουν τα υπάρχοντα API tokens.';

  @override
  String mobileAddedDate(Object date) {
    return 'Εισαγωγή $date';
  }

  @override
  String get mobileRemoveAuthenticator => 'Αφαίρεση του αυθεντικού';

  @override
  String get mobileAddAuthenticator => 'Προσθήκη αυθεντικού';

  @override
  String get mobileSetupMfa => 'Εμφανίσεις MFA';

  @override
  String mobileRecoveryRemaining(Object count) {
    return '$count Αχρησιμοποίητοι κωδικοί ανάκτησης';
  }

  @override
  String get mobileReplaceRecovery => 'Αντικατάσταση κωδικών ανάκτησης';

  @override
  String get mobileTurnOffMfa => 'Ανοίξτε το MFA';

  @override
  String get mobileApiAccess => 'API Εισαγωγή';

  @override
  String get mobileApiHelp =>
      'Δημιουργήστε διαπιστευτήρια για ενσωμάτωση με τα δικαιώματα του λογαριασμού σας.';

  @override
  String get mobileReadWrite => 'Διαβάστε και γράψτε';

  @override
  String get mobileReadOnly => 'Διαβάστε μόνο';

  @override
  String get mobileExpires => 'ΕΞΑΡΤΗΣΗ';

  @override
  String get mobileInactive => 'Ανενεργό';

  @override
  String get mobileRevokeToken => 'Ανακαλέστε το token';

  @override
  String get mobileCreateToken => 'Δημιουργία API token';

  @override
  String get mobileDeleteAccount => 'Διαγραφή λογαριασμού';

  @override
  String get mobileDeleteWorkspaceHelp =>
      'Διαγράψτε το λογαριασμό σας και την πρόσβαση στον χώρο εργασίας του, συμπεριλαμβανομένων των υπο-χρήστες. Όλες οι συνεδρίες θα ολοκληρωθούν. Αυτή η ενέργεια δεν μπορεί να ακυρωθεί στην εφαρμογή.';

  @override
  String get mobileDeleteSelfHelp =>
      'Διαγράψτε το λογαριασμό σας και τερματίστε τις συνεδρίες του. Αυτή η ενέργεια δεν μπορεί να ακυρωθεί στην εφαρμογή.';

  @override
  String get mobileDeleteMyAccount => 'Διαγράψτε το λογαριασμό μου';

  @override
  String get mobilePasswordOnly =>
      'Οι μελλοντικές εγγραφές θα χρειαστούν μόνο τον κωδικό πρόσβασής σας.';

  @override
  String get mobileRecoveryReplaced =>
      'Οι προηγούμενοι κωδικοί ανάκτησης θα σταματήσουν να λειτουργούν.';

  @override
  String get mobileTokenName => 'Το όνομα του';

  @override
  String get mobileAuthenticatorName => 'Ονοματεπώνυμο αυθεντικού';

  @override
  String get mobileEnterName => 'Εισάγετε ένα όνομα.';

  @override
  String get mobileAccess => 'Πρόσβαση';

  @override
  String get mobileExpiresAfter => 'Εκκρεμεί μετά';

  @override
  String mobileDays(Object count) {
    return '$count ημέρες';
  }

  @override
  String get mobileCurrentPassword => 'Τρέχουσα κωδικός πρόσβασης';

  @override
  String get mobileEnterPassword => 'Εισάγετε τον κωδικό σας.';

  @override
  String get mobileAuthenticatorOrRecovery =>
      'Κωδικός ανακύκλωσης ή κώδικας αναγνώρισης';

  @override
  String get mobileEnterVerification => 'Εισάγετε τον κωδικό επαλήθευσης.';

  @override
  String get mobileDeleteConfirmation =>
      'Κατανοώ ότι ο λογαριασμός και η πρόσβαση στον χώρο εργασίας μου θα διαγραφούν.';

  @override
  String get mobileContinue => 'Συνέχεια';

  @override
  String get mobileSixDigits => 'Εισαγάγετε και τα 6 ψηφία.';

  @override
  String get mobileConnectAuthenticator => 'Συνδέστε τον αυθεντικό σας';

  @override
  String get mobileScanQrHelp =>
      'Σαρώστε τον κωδικό QR με άλλη συσκευή ή αντιγράψτε το κλειδί ρύθμισης στην εφαρμογή ελέγχου ταυτότητας. Η διαδικασία ρύθμισης λήγει σε 10 λεπτά.';

  @override
  String get mobileCopySetup => 'Κλειδί δημιουργίας κλειδιού';

  @override
  String get mobileNewAuthenticatorCode => 'Νέος κωδικός πιστοποίησης';

  @override
  String get mobileVerifying => 'Ελέγχοντας…';

  @override
  String get mobileConfirm => 'Επιβεβαίωση';

  @override
  String get mobileVerifySignIn => 'Επαλήθευση σύνδεσης';

  @override
  String get mobileUnusedRecovery =>
      'Εισάγετε έναν από τους μη χρησιμοποιημένους κωδικούς ανάκτησης.';

  @override
  String get mobileAuthenticatorInstructions =>
      'Πληκτρολογήστε τον κωδικό έξι ψηφίων από την εφαρμογή επαλήθευσης ταυτότητας.';

  @override
  String get mobileRecoveryCode => 'Κωδικός ανάκτησης';

  @override
  String get mobileAuthenticatorCode => 'Κωδικός εφαρμογής ελέγχου ταυτότητας';

  @override
  String get mobileCompleteRecovery => 'Εισάγετε έναν πλήρη κωδικό ανάκτησης.';

  @override
  String get mobileVerifyAndSignIn => 'Επαλήθευση και σύνδεση';

  @override
  String get mobileUseAuthenticator => 'Χρησιμοποιήστε τον κωδικό πιστοποίησης';

  @override
  String get mobileUseRecovery => 'Χρήση κωδικού ανάκτησης';

  @override
  String get mobileBackSignIn => 'Επιστροφή στη σύνδεση';

  @override
  String get mobileName => 'Όνομα';

  @override
  String get mobileCallingCode => 'Κωδικός κλήσης χώρας';

  @override
  String get mobileMobileNumber => 'Αριθμός κινητού';

  @override
  String get mobileAddress => 'Διεύθυνση';

  @override
  String get mobileCountry => 'Χώρα';

  @override
  String get mobileState => 'Κράτος / επαρχία';

  @override
  String get mobileCity => 'Πόλη';

  @override
  String get mobilePostcode => 'Ταχυδρομικός κώδικας';

  @override
  String get mobileChangePassword => 'Αλλαγή κωδικού πρόσβασης';

  @override
  String get mobileRequired => 'Αυτό το πεδίο είναι απαραίτητο.';

  @override
  String get mobileValidEmail =>
      'Εισάγετε μια έγκυρη αγγλική διεύθυνση ηλεκτρονικού ταχυδρομείου.';

  @override
  String get mobilePasswordSessions =>
      'Η αλλαγή του κωδικού πρόσβασής σας θα σας αποσυνδέσει από όλες τις συνεδρίες.';

  @override
  String get mobileNewPassword => 'Νέος κωδικός';

  @override
  String get mobilePasswordCharacters =>
      'Χρησιμοποιήστε 6-72 αγγλικούς χαρακτήρες.';

  @override
  String get mobileDifferentPassword => 'Επιλέξτε ένα διαφορετικό password.';

  @override
  String get mobileConfirmPassword => 'Επιβεβαίωση Νέος κωδικός';

  @override
  String get mobilePasswordMismatch => 'Οι κωδικοί πρόσβασης δεν ταιριάζουν.';

  @override
  String get mobileChangesSaved => 'Αλλαγές σώθηκαν';

  @override
  String get mobileLanguageCodeHelp =>
      'Εισάγετε έναν κώδικα γλώσσας όπως το en ή το hi.';

  @override
  String get mobileReload => 'Ρεβίτ';

  @override
  String get mobileEnterYourName => 'Εισάγετε το όνομά σας.';

  @override
  String get mobileEnterCallingCode => 'Εισάγετε έναν κωδικό κλήσης.';

  @override
  String get mobileValidMobile =>
      'Εισάγετε έναν έγκυρο αριθμό κινητού τηλεφώνου.';

  @override
  String get mobileSaveProfile => 'Σώστε το προφίλ';

  @override
  String get mobileDisplayPreferences => 'Προτιμήσεις εμφάνισης';

  @override
  String get mobileDateFormat => 'Μορφή ημερομηνίας';

  @override
  String get mobileTimeFormat => 'Μορφή ώρας';

  @override
  String get mobileDistanceUnit => 'Μονάδα απόστασης';

  @override
  String get mobileTextDirection => 'Κατεύθυνση κειμένου';

  @override
  String get mobileTimeOffset => 'Χρόνος offset';

  @override
  String get mobileLanguageCode => 'Κωδικός Γλώσσας';

  @override
  String get mobileSavePreferences => 'Αποθηκεύστε προτιμήσεις';

  @override
  String get mobileProofAccountChanged =>
      'Η πρόσβαση στο λογαριασμό έχει αλλάξει. Ανοίξτε ξανά αυτή την απόδειξη ταξιδιού.';

  @override
  String get mobileActivity => 'Δραστηριότητες';

  @override
  String get mobileAllStatuses => 'Όλες οι καταστάσεις';

  @override
  String get mobileApproximateRoute =>
      'Σχετική ακολουθία σταματήσεων • Αριθμημένες στάσεις';

  @override
  String get mobileAttention => 'προσοχή';

  @override
  String get mobileChooseRoute => 'Επιλέξτε μια διαδρομή';

  @override
  String get mobileValidSchedule => 'Επιλέξτε ένα έγκυρο πρόγραμμα.';

  @override
  String get mobileValidStartTime => 'Επιλέξτε μια έγκυρη ώρα έναρξης.';

  @override
  String get mobileChooseVehicle => 'Επιλέξτε ένα όχημα';

  @override
  String get mobileChooseVehicleRoute => 'Επιλέξτε ένα όχημα και μια διαδρομή.';

  @override
  String get mobileChooseEligibleVehicle => 'Επιλέξτε ένα επιλέξιμο όχημα';

  @override
  String get mobileEndDateAfterStart =>
      'Επιλέξτε μια ημερομηνία λήξης στην ημερομηνία έναρξης ή μετά την ημερομηνία έναρξης.';

  @override
  String get mobileChooseWeekday =>
      'Επιλέξτε τουλάχιστον μία ημέρα της εβδομάδας.';

  @override
  String get mobileChooseDate => 'Επιλέξτε ημερομηνία';

  @override
  String get mobileChooseDateRange => 'Επιλέξτε ημερομηνία διαδρομής';

  @override
  String get mobileChooseDay => 'Επιλέξτε ημέρα';

  @override
  String get mobileMultiDayHelp =>
      'Επιλέξτε την ημερομηνία έναρξης και λήξης και την ώρα για ένα ταξίδι πολλών ημερών.';

  @override
  String get mobileFutureDate =>
      'Επιλέξτε σήμερα ή μια μεταγενέστερη ημερομηνία.';

  @override
  String get mobileCompleted => 'Ολοκληρώθηκε';

  @override
  String get mobileCompletionAfterStart =>
      'Η ολοκλήρωση πρέπει να είναι μετά την έναρξη.';

  @override
  String get mobileCreateRouteFirst =>
      'Δημιουργήστε μια διαδρομή για να ξεκινήσετε τον προγραμματισμό.';

  @override
  String get mobileCreateSchedule => 'Δημιουργία χρονοδιαγράμματος';

  @override
  String get mobileCreateTrip => 'Δημιουργία ταξιδιού';

  @override
  String get mobileDeleteSchedule => 'Απελευθερώστε το χρονοδιάγραμμα';

  @override
  String get mobileDiscardChanges => 'Αλλαγές απορρίψεων';

  @override
  String get mobileDiscardTrip => 'Αλλαγές στην πτήση;';

  @override
  String get mobileEditRecurring =>
      'Επεξεργασία επαναλαμβανόμενου χρονοδιαγράμματος';

  @override
  String get mobileEditSchedule => 'ΕΔΩ ΧΡΟΝΟΓΡΑΜΜΑ';

  @override
  String get mobileEndDate => 'Τελειώνοντας την ημερομηνία';

  @override
  String get mobileEndSchedule => 'ΤΕΛΟΣ ΧΡΟΝΟΔΟΜΟΥ';

  @override
  String get mobileEndTime => 'End Ώρα';

  @override
  String get mobileEndTimeAfterStart =>
      'Η ώρα λήξης πρέπει να είναι αργότερα από την ώρα έναρξης.';

  @override
  String get mobileEndsOptional => 'Τελειώνει (προαιρετικά)';

  @override
  String get mobileTripTitleLength =>
      'Πληκτρολογήστε έναν τίτλο από 2 έως 120 χαρακτήρες.';

  @override
  String get mobileAtLeastTwo => 'Εισάγετε τουλάχιστον 2 χαρακτήρες';

  @override
  String get mobileAtLeastThree => 'Εισάγετε τουλάχιστον 3 χαρακτήρες';

  @override
  String get mobileExpandRoute => 'Επεκτείνετε τον χάρτη διαδρομής';

  @override
  String get mobileFitRoute => 'Ο σωστός δρόμος';

  @override
  String get mobileNoGpsPlanning =>
      'Το GPS δεν είναι συνδεδεμένο. Το ταξίδι μπορεί να προγραμματιστεί, αλλά η ζωντανή παρακολούθηση δεν θα είναι διαθέσιμη.';

  @override
  String get mobileKeepEditing => 'Συνεχίστε την εκτύπωση';

  @override
  String get mobileKeepSchedule => 'Κρατήστε το χρονοδιάγραμμα';

  @override
  String get mobileLastKnownPosition => 'Τελευταία γνωστή θέση του οχήματος';

  @override
  String get mobileLatestStart => 'Τελευταία ώρα έναρξης';

  @override
  String get mobileNextMonth => 'Επόμενο Μήνα';

  @override
  String get mobileNoEligible => 'Δεν υπάρχει διαθέσιμο επιλέξιμο όχημα.';

  @override
  String get mobileNoEligibleHelp =>
      'Δεν υπάρχει διαθέσιμο επιλέξιμο όχημα. Αναθέστε έναν ενεργό οδηγό σε ένα ενεργό όχημα πριν από τον προγραμματισμό.';

  @override
  String get mobileNoRecordsView => 'Δεν υπάρχουν ρεκόρ για αυτή την άποψη.';

  @override
  String get mobileNoRouteGps =>
      'Δεν υπάρχουν διαθέσιμες διαδρομές ή GPS συντεταγμένες για αυτό το ταξίδι.';

  @override
  String get mobileStopsWithoutGeometry =>
      'Αριθμημένες στάσεις • Γεωμετρία διαδρομής μη διαθέσιμη';

  @override
  String get mobilePause => 'Παύση';

  @override
  String get mobilePlanTrip => 'Σχέδιο ταξιδιού';

  @override
  String get mobilePlannedNumbered =>
      'Σχεδιασμένη διαδρομή • Αριθμημένες στάσεις';

  @override
  String get mobilePreviousMonth => 'Προηγούμενο Μήνα';

  @override
  String get mobileReasonRemark => 'Αιτία / Σημείωση';

  @override
  String get mobileRecurring => 'Επαναλαμβανόμενη';

  @override
  String get mobileRecurringSchedule => 'Επαναλαμβανόμενο χρονοδιάγραμμα';

  @override
  String get mobileRecurringActions =>
      'Επαναλαμβανόμενες δράσεις προγραμματισμού';

  @override
  String get mobileRefreshPlanning => 'Ανανεωμένες επιλογές σχεδιασμού';

  @override
  String get mobileRefreshSchedule =>
      'Ανανεώστε αυτό το πρόγραμμα πριν το επεξεργαστείτε.';

  @override
  String get mobileRemarkOptional => 'Ετικέτες (προαιρετικά)';

  @override
  String get mobileRemoveEndDate => 'Αφαιρέστε την ημερομηνία λήξης';

  @override
  String get mobileRepeatOn => 'Επαναλαμβάνεται';

  @override
  String get mobileResume => 'Συνοπτική';

  @override
  String get mobileRoute => 'Διαδρομή';

  @override
  String get mobileRunning => 'Σε κίνηση';

  @override
  String get mobileSaveShareProof => 'Αποθήκευση ή κοινή χρήση αποδείξεων';

  @override
  String get mobileSaveSchedule => 'Σώστε το χρονοδιάγραμμα';

  @override
  String get mobileSchedule => 'ΧΡΟΝΟΓΡΑΜΜΑ';

  @override
  String get mobileScheduleSaved => 'Προγραμματισμός Σώθηκε';

  @override
  String get mobileSearchRoutes => 'Αναζήτηση διαδρομών';

  @override
  String get mobileSearchVehicleDriver => 'Αναζήτηση οχήματος, δίσκου ή οδηγού';

  @override
  String get mobileSkipDates => 'Ημερομηνία πτήσης (προαιρετική)';

  @override
  String get mobileSkipDatesRange =>
      'Οι ημερομηνίες πτήσης πρέπει να είναι εντός της σειράς ημερομηνιών του προγράμματος.';

  @override
  String get mobileStartTime => 'Έναρξη Ώρα';

  @override
  String get mobileStarts => 'Ξεκινάει';

  @override
  String get mobileStatus => 'Κατάσταση';

  @override
  String get mobileSubmittedProofs => 'Υποβληθείσες αποδείξεις';

  @override
  String get mobileAnyTimeDay =>
      'Ο οδηγός μπορεί να ξεκινήσει οποιαδήποτε στιγμή την επιλεγμένη ημέρα.';

  @override
  String get mobileStartWindowHelp =>
      'Ο οδηγός μπορεί να ξεκινήσει μέσα σε αυτό το παράθυρο ώρας. Το τέλος του παραθύρου δεν είναι η ώρα ολοκλήρωσης του ταξιδιού.';

  @override
  String get mobileRequestFailed =>
      'Το αίτημα δεν μπορούσε να ολοκληρωθεί. Παρακαλώ ανανεώστε και προσπαθήστε ξανά.';

  @override
  String get mobileRouteUnavailable =>
      'Η αποθηκευμένη διαδρομή δεν είναι διαθέσιμη για προγραμματισμό. Ανανεώστε τις διαδρομές και προσπαθήστε ξανά.';

  @override
  String get mobileAccountTimeHelp =>
      'Το ταξίδι ξεκινά σε μια συγκεκριμένη ώρα στη ζώνη ώρας του λογαριασμού.';

  @override
  String get mobilePdfPreviewFailed =>
      'Το PDF δεν μπορούσε να προβλεφθεί. Χρησιμοποιήστε το Save ή Share για να το ανοίξετε σε άλλη εφαρμογή.';

  @override
  String get mobileImagePreviewFailed =>
      'Αυτή η εικόνα δεν μπορούσε να προβλεφθεί. Χρησιμοποιήστε το Save ή Share για να το ανοίξετε σε άλλη εφαρμογή.';

  @override
  String get mobileToday => 'Σήμερα';

  @override
  String get mobileTripCreated => 'Το ταξίδι δημιουργήθηκε';

  @override
  String get mobileTripDetails => 'Λεπτομέρειες Trip';

  @override
  String get mobileTripRoute => 'ΤΡΙΠ ΔΡΟΜΟ';

  @override
  String get mobileTripTitle => 'Τίτλος Trip';

  @override
  String get mobileProofShareFailed =>
      'Δεν μπορώ να μοιραστώ αυτή την απόδειξη. Παρακαλώ προσπαθήστε ξανά.';

  @override
  String get mobileUnavailableVehicles => 'Ανεπιθύμητα οχήματα';

  @override
  String get mobileMaxSkipDates =>
      'Χρησιμοποιήστε έως και 100 ημερομηνίες πτώσης';

  @override
  String get mobileRemarkLength =>
      'Χρησιμοποιήστε μέχρι 600 χαρακτήρες για το σχόλιο.';

  @override
  String get mobileValidDates =>
      'Χρησιμοποιήστε έγκυρες ημερομηνίες σε μορφή YYY-MM-DD';

  @override
  String get mobileVehicleGpsPosition => 'GPS θέσεις';

  @override
  String get mobileVehicleDriver => 'Οχήματα και οδηγός';

  @override
  String get mobileVehicleRoute => 'Οχήματα και οδός';

  @override
  String get mobileViewTrip => 'Βλέπε Trip';

  @override
  String get mobileDatesPerLine => 'YYYY-MM-DD, μία ημερομηνία ανά γραμμή';

  @override
  String get mobileDiscardPlanningHelp =>
      'Οι μη αποθηκευμένες αλλαγές προγραμματισμού σας θα χαθούν. Οι διασωσμένες διαδρομές θα παραμείνουν διαθέσιμες.';

  @override
  String mobileTimesTimezone(Object timezone) {
    return 'Χρόνος χρήσης $timezone.';
  }

  @override
  String mobileStopsCount(Object count) {
    return '$count ΣΤΑΘΜΙ';
  }

  @override
  String mobileTripsCount(Object count) {
    return '$count Τριπλ';
  }

  @override
  String mobileLoadMoreCount(Object loaded, Object total) {
    return 'Φόρτωση περισσότερων ($loaded από $total)';
  }

  @override
  String mobileScheduledDate(Object date) {
    return 'Προγραμματισμός: $date';
  }

  @override
  String mobileEndsDate(Object date) {
    return 'Τελειώνει: $date';
  }

  @override
  String mobileNextDate(Object date) {
    return 'Επόμενο: $date';
  }

  @override
  String mobileGpsStatus(Object status) {
    return 'Όχημα GPS: $status';
  }

  @override
  String mobileLastPosition(Object date) {
    return 'Τελευταία θέση: $date';
  }

  @override
  String mobileActualDistance(Object distance) {
    return 'Πραγματική απόσταση: $distance χλμ';
  }

  @override
  String mobileTripScore(Object value) {
    return 'Σημείο ταξιδιού: $value';
  }

  @override
  String mobileStopsProgress(Object completed, Object total) {
    return '$completed/$total στάσεις';
  }

  @override
  String mobileScheduleAction(Object action) {
    return '$action Επαναλαμβανόμενη ημερομηνία.';
  }

  @override
  String get dateRangeSelect => 'Επιλέξτε Εύρος ημερομηνιών';

  @override
  String get dateRangeChoose => 'Επιλέξτε ημερομηνία Range';

  @override
  String get dateTimeRangeChoose => 'Επιλέξτε ημερομηνία & χρονική περιοχή';

  @override
  String get dateRangeFrom => 'Από';

  @override
  String get dateRangeTo => 'Έως';

  @override
  String get dateRangeSelected => 'Επιλεγμένη περιοχή';

  @override
  String get dateRangeStartTime => 'Έναρξη Ώρα';

  @override
  String get dateRangeEndTime => 'End Ώρα';

  @override
  String get dateRangeSelectStartTime => 'Επιλέξτε ώρα έναρξης';

  @override
  String get dateRangeSelectEndTime => 'Επιλέξτε ώρα λήξης';

  @override
  String get dateRangeInvalidTime =>
      'Η ώρα λήξης πρέπει να είναι μετά την ώρα έναρξης.';

  @override
  String get dateRangeCustom => 'Κονσέρ';

  @override
  String get dateRangeLastHour => 'Τελευταία ώρα';

  @override
  String get dateRangeLast3Hours => 'Τρεις τελευταίες ώρες';

  @override
  String get dateRangeLast6Hours => 'Τελευταίες 6 ώρες';

  @override
  String get dateRangeLast12Hours => 'Τελευταίες 12 ώρες';

  @override
  String get dateRangeLast24Hours => 'Τελευταίες 24 ώρες';

  @override
  String get dateRangeToday => 'Σήμερα';

  @override
  String get dateRangeYesterday => 'Χθες';

  @override
  String get dateRangeThisWeek => 'Αυτή την εβδομάδα';

  @override
  String get dateRangeLastWeek => 'Την περασμένη εβδομάδα';

  @override
  String get dateRangeLast7Days => 'Τελευταίες 7 ημέρες';

  @override
  String get dateRangeLast30Days => 'Τελευταίες 30 ημέρες';

  @override
  String get apply => 'Εφαρμογή';

  @override
  String get calendarToday => 'Σήμερα';

  @override
  String get calendarPreviousMonth => 'Προηγούμενο Μήνα';

  @override
  String get calendarNextMonth => 'Επόμενο Μήνα';

  @override
  String get calendarExpiry => 'ΕΞΑΡΤΗΣΗ';

  @override
  String get legacyUi869d62ddcd => ' Για να ενεργοποιήσετε το κουμπί.';

  @override
  String get legacyUi7f4f41c8c3 => '#RRGGBB';

  @override
  String get legacyUi9515360684 => '+ Προσθήκη νέας συσκευής';

  @override
  String get legacyUi6116c134de => '+ Δημιουργία νέου σχεδίου';

  @override
  String get legacyUic10e9a1c41 => '+ Δημιουργία νέου χρήστη';

  @override
  String get legacyUi5e9a7040e4 => '2 ψηφία';

  @override
  String get legacyUia0483eec37 => '3 ψηφία';

  @override
  String get legacyUi3994dbd48e => '6 - 35 χαρακτήρες';

  @override
  String get legacyUi250e268e83 => '7 έως 15 ψηφία';

  @override
  String get legacyUie69a9a5ee9 => '7η ημέρα χρήσης';

  @override
  String get legacyUib8cee60c75 =>
      'Ένας υπο-χρήστης μπορεί να χρησιμοποιήσει μόνο λειτουργίες και αναφορές που είναι διαθέσιμες στο λογαριασμό σας. Οι ρυθμίσεις και η ασφάλεια του λογαριασμού παραμένουν διαθέσιμες.';

  @override
  String get legacyUif0ee13e963 => 'Περιορισμένη πρόσβαση';

  @override
  String get legacyUi6e702cb4e0 => 'Κατάσταση λογαριασμού';

  @override
  String get legacyUi6d6eba9279 => 'Λογαριασμός πρόσβασης';

  @override
  String get legacyUi82cf8a5fc7 => 'Λογαριασμοί Ρυθμίσεις';

  @override
  String get legacyUi9beb96dac8 => 'Αναγνώριση';

  @override
  String get legacyUibf539b1d10 => 'Acme Logistics Pvt. Ltd.';

  @override
  String get legacyUic3cd636a58 => 'Ενέργειες';

  @override
  String get legacyUia733b809d2 => 'Ενεργό';

  @override
  String get legacyUi15cf579b89 => 'Διάρκεια ενεργού';

  @override
  String get legacyUifaa171bc07 => 'Ενεργό Όχημα';

  @override
  String get legacyUibde34d0278 => 'Ενεργό Κατάσταση';

  @override
  String get legacyUi14c5b09cd4 => 'Λεπτομέρειες δραστηριότητας';

  @override
  String get legacyUifbed23bc25 => 'Καταγραφές δραστηριότητας';

  @override
  String get legacyUie35effbf63 => 'Ημερομηνία δραστηριότητας Ράιχ';

  @override
  String get legacyUicbd19b5c39 => 'ηθοποιός';

  @override
  String get legacyUi7980ca2475 => 'Χρησιμοποιούμενος ηθοποιός';

  @override
  String get legacyUi4ac5084db4 => 'Εισαγωγή ή SIM';

  @override
  String get legacyUiaa752d14b8 => 'Προσθήκη Οδηγός';

  @override
  String get legacyUi224f2486e6 => 'Προσθήκη του Inventory';

  @override
  String get legacyUi1836b111cd => 'Προσθήκη του Meta Row';

  @override
  String get legacyUi31dd5bb29e => 'Προσθέστε νέα ομάδα';

  @override
  String get legacyUi47b2149c9c => 'Προσθέστε σχέδιο';

  @override
  String get legacyUic08d1e9d3f => 'Ακολουθεί το Sensor';

  @override
  String get legacyUi12071f1c87 =>
      'Προσθέστε ένα νέο σχέδιο ή αλλάξτε την αναζήτηση σας.';

  @override
  String get legacyUic0c181937e => 'Προσθέστε χαρακτηριστικά';

  @override
  String get legacyUi5367d642e2 => 'Προσθέστε πιστώσεις';

  @override
  String get legacyUi1fa55e4562 => 'Προσθήκη Metadata Row';

  @override
  String get legacyUi7be087b7a7 => 'Προσθέστε αποδείξεις';

  @override
  String get legacyUib68734c259 => 'προσθέτοντας';

  @override
  String get legacyUi41b5f2e6ae => 'Επιπλέον σημειώσεις';

  @override
  String get legacyUid5e920a5cb => 'Διεύθυνση γραμμής';

  @override
  String get legacyUi7748043229 => 'Διεύθυνση και γεωγραφικές λεπτομέρειες.';

  @override
  String get legacyUi4faa35048a => 'Το αίτημα login έχει ολοκληρωθεί.';

  @override
  String get legacyUi1eda23758b => 'διαχειριστής';

  @override
  String get legacyUi3df513225f => 'Δημιουργήθηκε από τον διαχειριστή.';

  @override
  String get legacyUif981236722 => 'Επηρεασμένα οχήματα';

  @override
  String get legacyUib7fb586ff2 => 'Αεροδρόμιο';

  @override
  String get legacyUi25f8c55de8 => 'ΑΣΦΑΛΙΣΜΟΣ';

  @override
  String get legacyUib5faca3a78 => 'Είδος συναγερμού';

  @override
  String get legacyUic03d80790d => 'Όλοι παραδέχονται';

  @override
  String get legacyUi0b313a76be => 'Όλες οι χώρες';

  @override
  String get legacyUiffeed47b5a => 'Όλοι οι προμηθευτές';

  @override
  String get legacyUi4745c5dce5 => 'Όλη την ώρα';

  @override
  String get legacyUieb672cb3ba => 'Όλοι οι τύποι';

  @override
  String get legacyUib4f25a1426 => 'Όλοι οι χρήστες';

  @override
  String get legacyUidd9eb32418 => 'Όλα Οχήματα';

  @override
  String get legacyUi060be00f4f => 'Όλες οι κατηγορίες';

  @override
  String get legacyUi0aaede0bb1 =>
      'Όλες οι ειδοποιήσεις σημειώνονται ως αναγνώσιμες.';

  @override
  String get legacyUi30c8a0fc9c => 'Όλοι οι τύποι';

  @override
  String get legacyUice832d9b31 => 'Όλοι οι χρήστες';

  @override
  String get legacyUie512a2f10a => 'Επιτρέψτε την ιστορία';

  @override
  String get legacyUif8f993b052 =>
      'Επιτρέπεται η πρόσβαση στο ιστορικό της διαδρομής.';

  @override
  String get legacyUi1ffee134b1 =>
      'Επιτρέψτε στους επισκέπτες να συνδεθούν σε έναν χώρο εργασίας demo.';

  @override
  String get legacyUie5d30dc481 => 'Επιτρεπόμενη περιοχή: 10 - 300';

  @override
  String get legacyUi22786d42cc => 'Υψόμετρο';

  @override
  String get legacyUi43dc8532f7 => 'ποσότητα';

  @override
  String get legacyUi76aa32f207 => 'Αριθμός *';

  @override
  String get legacyUia01154a861 => 'Αριθμός υπερβολής';

  @override
  String get legacyUi7d66157b06 =>
      'Το ποσό πρέπει να είναι μεταξύ 0.01 και 9999999.99';

  @override
  String get legacyUib34440b2cd => 'Αριθμός υπερβολής';

  @override
  String get legacyUib757c50159 => 'Υποστηρίζει έως και 2 δεκαδικές θέσεις';

  @override
  String get legacyUic8c3ba95bb =>
      'Τα Analytics θα εμφανιστούν μόλις οι πληρωμές είναι διαθέσιμες.';

  @override
  String get legacyUif6c665f4fe =>
      'Το Analytics θα εμφανιστεί μόλις οι συναλλαγές είναι διαθέσιμες.';

  @override
  String get legacyUi6b2a78a8f7 => 'Εφαρμογή Φίλτρα';

  @override
  String get legacyUi2444928438 => 'Αναθέτει';

  @override
  String get legacyUi561f6317fe => 'ΔΙΑΔΙΚΑΣΙΟ ΟΔΗΓΩΝ';

  @override
  String get legacyUi3d2183f9ae => 'Επιλεγμένη ανάθεση';

  @override
  String get legacyUi5e97289597 => 'Χρησιμοποιήστε το';

  @override
  String get legacyUib8db201262 => 'ΔΙΑΔΙΚΑΣΙΑ ΟΧΗΜΑΤΟΣ';

  @override
  String get legacyUi20b5675c39 => 'Αναθέτοντας οχήματα';

  @override
  String get legacyUic403a13c66 =>
      'Αναθέστε ένα ή περισσότερα οχήματα σε αυτόν τον υποχρήστη.';

  @override
  String get legacyUie12261bf18 => 'Αναθέστε χρήστες σε αυτόν τον οδηγό.';

  @override
  String get legacyUi41c90cdeef => 'Αναθέστε χρήστες σε αυτό το όχημα.';

  @override
  String get legacyUi32265d6dad =>
      'Επιλέξτε το σύστημα για να διαμορφώσετε τις βασικές ειδοποιήσεις.';

  @override
  String get legacyUi117326ffd2 =>
      'Καθορίστε τα οχήματα για να ρυθμίσετε τις ειδοποιήσεις διάρκειας.';

  @override
  String get legacyUi74dfd6593f =>
      'Οδηγίες για τη διαμόρφωση ειδοποιήσεων Geofence.';

  @override
  String get legacyUi8c6586176a =>
      'Επιλέξτε τα οχήματα για να ρυθμίσετε τις ειδοποιήσεις υπερβολικής ταχύτητας.';

  @override
  String get legacyUi086854873d =>
      'Επιλέξτε το αυτοκίνητο για να διαμορφώσετε τις ειδοποιήσεις διαδρομής.';

  @override
  String get legacyUie24e824b68 => 'Αναθέτονται';

  @override
  String get legacyUie94ba984c3 => 'Αναγνωρισμένα οχήματα';

  @override
  String get legacyUie55df441e8 => 'ΔΙΑΔΙΚΑΣΙΕΣ';

  @override
  String get legacyUi0c686b74d7 =>
      'Τουλάχιστον 5 χαρακτήρες. Οι αλλαγές ελέγχονται.';

  @override
  String get legacyUi1afff0157c => 'ΑΤΖΑΚΙ';

  @override
  String get legacyUi0c431f4969 => 'Αρχειοθέτηση αρχείου';

  @override
  String get legacyUi137135dbf6 => 'Αρχειοθέτηση αρχείων';

  @override
  String get legacyUi2286866966 => 'Το URL δεν είναι διαθέσιμο.';

  @override
  String get legacyUib6b6277691 =>
      'Η διαδρομή προσάρτησης δεν είναι διαθέσιμη.';

  @override
  String get legacyUi1b30607d41 =>
      'Τα κλειδιά χαρακτηριστικών πρέπει να είναι μοναδικά.';

  @override
  String get legacyUia6652617f2 => 'ΑΥΤΟΚΡΑΤΗΣΕΙΣ';

  @override
  String get legacyUi7c62a14244 => 'Διαθέσιμος';

  @override
  String get legacyUicdc93143c6 => 'ΑΒΓ';

  @override
  String get legacyUib1ff8731de => 'Avg Ταχύτητα';

  @override
  String get legacyUi3e6e9b59e4 => 'Επανασυνδεδεμένα tokens';

  @override
  String get legacyUib15950ccc9 => 'Επαναφορά Tokens';

  @override
  String get legacyUief5c48114b => 'Επαλήθευση backend';

  @override
  String get legacyUidd96994d01 => 'backup';

  @override
  String get legacyUi775fe0e609 => 'Backup / Διατήρηση Δεδομένων';

  @override
  String get legacyUi17ef50d8f8 => 'Τραπεζική μεταφορά';

  @override
  String get legacyUi1007a1a728 => 'Τράπεζα ref / UTR / ID συναλλαγής';

  @override
  String get legacyUi5be1ae92e8 =>
      'Τραπεζικό δελτίο μεταφοράς / UTR / transaction ref';

  @override
  String get legacyUi6b57349e97 => 'URL Βάση';

  @override
  String get legacyUiaa2c96dacf => 'Βασική';

  @override
  String get legacyUic73c27be48 =>
      'Βασικά στοιχεία χρήσης για το login του οδηγού.';

  @override
  String get legacyUi904d23cb6a => 'Βασική αναγνώριση για το νέο όχημα.';

  @override
  String get legacyUi99613c74ce => 'Αποκλεισμένο';

  @override
  String get legacyUi584522b903 => 'Μάρκα και στοιχεία επικοινωνίας';

  @override
  String get legacyUibfc8921ede => 'Χρώμα Brand';

  @override
  String get legacyUi54a2cf5e63 => 'Browser';

  @override
  String get legacyUi73e0b16797 =>
      'Ετικέτες ΙΚΟΝΟΜΙΑ. ICO, PNG ή SVG. Μαξ 2 MB.';

  @override
  String get legacyUicfadbd7a57 => 'Με';

  @override
  String get legacyUi42878ce3fa => 'Χρήση CPU';

  @override
  String get legacyUi37efa8a990 => 'Καφενείο';

  @override
  String get legacyUi26b937c51d => 'Ακύρωση αίτησης ανανέωσης.';

  @override
  String get legacyUi84837a2168 => 'Ακύρωση αιτήματος';

  @override
  String get legacyUi2738a0a1db =>
      'Δεν μπορείτε να φορτώσετε εντολές χωρίς λεπτομέρειες του οχήματος.';

  @override
  String get legacyUi4d4ce73b15 => 'Κάρτα';

  @override
  String get legacyUi758ec54e43 => 'ΚΕΦΑΛΑΙΟ';

  @override
  String get legacyUi6ccb60071b => 'Κατηγορίες';

  @override
  String get legacyUi49289db43e => 'Αλλαγή κωδικού πρόσβασης';

  @override
  String get legacyUi6fc0529f2d => 'Αλλαγή κατάστασης';

  @override
  String get legacyUica5df1dad1 => 'Επιλέξτε ημερομηνία Χρόνος Περιοχής';

  @override
  String get legacyUid2174d8075 => 'Επιλέξτε το Replay Range';

  @override
  String get legacyUi66542fe55c =>
      'Επιλέξτε ένα σχέδιο, ημερομηνία εγγραφής και λόγο από 5 έως 500 χαρακτήρες.';

  @override
  String get legacyUi7db804aa37 =>
      'Επιλέξτε οχήματα, λήξη και επιλογές κοινής χρήσης.';

  @override
  String get legacyUi037c5eba86 => 'Πόλη (optional)';

  @override
  String get legacyUief153831d1 => 'Πόλη είναι υποχρεωτικό';

  @override
  String get legacyUi8da6bb0466 => 'Ο καθαρισμός ολοκληρώθηκε';

  @override
  String get legacyUi381c4bf1d4 => 'Φωτεινά φίλτρα';

  @override
  String get legacyUicdb64ef80e => 'Καθαρή ημερομηνία διαδρομής';

  @override
  String get legacyUid3c69afc35 => 'Καθαρά ημερομηνία';

  @override
  String get legacyUi1bf7452cd6 => 'Καθαρή εξάπλωση';

  @override
  String get legacyUi40b66a41b8 => 'Καθαρή ημερομηνία λήξης';

  @override
  String get legacyUi92e60a4db3 => 'Εκκαθάριση Αναπαραγωγή';

  @override
  String get legacyUi53dde4f2c0 =>
      'Τα έσοδα των πελατών θα εμφανιστούν μετά την καταγραφή των πληρωμών.';

  @override
  String get legacyUide4e7f6fad => 'Κλειστό Κλειστό';

  @override
  String get legacyUi3dc631324c => 'Κοντά χάρτη';

  @override
  String get legacyUid75dc68bbd => 'ΚΛΟΥΣΤΡ';

  @override
  String get legacyUiadac69379a => 'Κωδικός';

  @override
  String get legacyUiea6ac41a6a => 'Ο κώδικας απαιτείται.';

  @override
  String get legacyUi5b0f7590d0 => 'Συλλέγονται';

  @override
  String get legacyUi8901895fb1 => 'Διοίκηση';

  @override
  String get legacyUif7e08456d0 => 'Λεπτομέρειες εντολών';

  @override
  String get legacyUi6c4cb3de03 => 'ΚΕΙΜΕΝΟ ΔΙΑΔΙΚΑΣΙΩΝ';

  @override
  String get legacyUibfed234d46 => 'Διάταξη μη διαθέσιμη';

  @override
  String get legacyUi45e5f3f72e => 'εντολές';

  @override
  String get legacyUi7a1994999d => 'Εταιρεία';

  @override
  String get legacyUi8599f5cc48 => 'Όνομα εταιρείας';

  @override
  String get legacyUi1e5f7dc45c => 'Όνομα εταιρείας';

  @override
  String get legacyUib55887f633 => 'Εταιρεία επικαιροποιείται';

  @override
  String get legacyUi657063c67c => 'Εταιρεία ενημερώθηκε';

  @override
  String get legacyUif1ab0a6f4e => 'Ολοκληρωμένη χειροκίνητη';

  @override
  String get legacyUif14ebb39ce => 'Εμφάνιση της έκδοσης Config';

  @override
  String get legacyUi755bea99c0 => 'Ενημερωμένη η διαμόρφωση.';

  @override
  String get legacyUic69463a5a9 => 'Εισαγωγή σε εκροή ταχυδρομείου.';

  @override
  String get legacyUic2d404cb7b => 'Επιβεβαίωση κωδικού';

  @override
  String get legacyUiea3723a45c => 'Επιβεβαιώστε την αυξημένη πρόσβαση';

  @override
  String get legacyUi4a7c565d4c => 'Επιβεβαίωση κωδικού';

  @override
  String get legacyUi5febc18b54 => 'Επιβεβαιώστε την πληρωμή';

  @override
  String get legacyUi05a7fffae1 => 'Επιβεβαίωση πληρωμής';

  @override
  String get legacyUi90d96c7cec => 'Φράση επιβεβαίωσης';

  @override
  String get legacyUic2f9b7b489 => 'Συνδεδεμένη';

  @override
  String get legacyUib37456c453 => 'ΕΠΙΚΟΙΝΩΝΙΑ';

  @override
  String get legacyUicc11b3a28f => 'πλαίσιο';

  @override
  String get legacyUi3cf29aa7f5 => 'Συνεχής Ιδέα';

  @override
  String get legacyUic352b92e1f => 'Συνεχής τρέξιμο';

  @override
  String get legacyUi347d3dbf17 => 'Συνεχής στάση';

  @override
  String get legacyUi49fdb038f4 => 'Να ελέγχει τι βλέπουν οι θεατές.';

  @override
  String get legacyUi02c6c04dec => 'Κωδικός KML';

  @override
  String get legacyUi44fe06869f => 'Κωδικός Header';

  @override
  String get legacyUi3a9d77c901 => 'Δεν μπορεί να ανοίξει URL';

  @override
  String get legacyUi0c09a7eccc => 'Δεν μπορούσε να ανοίξει το άνοιγμα.';

  @override
  String get legacyUif2344997aa => 'Δεν μπορούσε να ανοίξει το έγγραφο.';

  @override
  String get legacyUi2209ab63ce => 'Δεν μπορώ να ανοίξω το αρχείο.';

  @override
  String get legacyUi5905ce4109 =>
      'Δεν μπορώ να ανοίξω το αρχείο. Το λινκ αντιγράφεται.';

  @override
  String get legacyUi9b09f53bdd => 'Δεν μπορώ να ανοίξω το link.';

  @override
  String get legacyUi72be0e8616 => 'Δεν μπορώ να πάρω αρχείο';

  @override
  String get legacyUi76e835f8c3 => 'Δεν μπορούσα να βρω αρχείο.';

  @override
  String get legacyUiaef46d6729 => 'Δεν μπορώ να διαβάσω το επιλεγμένο αρχείο';

  @override
  String get legacyUi280c98ccef => 'Χώρα Φίλτρα';

  @override
  String get legacyUi1c9a9315c9 => 'Χώρα είναι υποχρεωτικό';

  @override
  String get legacyUid82b56cad9 => 'Πορεία';

  @override
  String get legacyUi6e157c5da4 => 'Δημιουργία';

  @override
  String get legacyUi318d1da4e0 => 'Δημιουργία Admin';

  @override
  String get legacyUi0a62dd4d37 => 'Δημιουργία Οδηγός';

  @override
  String get legacyUie3429ab78d => 'Δημιουργία Geofence';

  @override
  String get legacyUidb7c457634 => 'Δημιουργία POI';

  @override
  String get legacyUicdd060d443 => 'Δημιουργία σχεδίου τιμών';

  @override
  String get legacyUi5d16c5ffd7 => 'Δημιουργία υπο-χρήστη';

  @override
  String get legacyUiafe9a7ae15 => 'Δημιουργία εισιτηρίου';

  @override
  String get legacyUib25c91fe61 => 'Δημιουργία χρήστη';

  @override
  String get legacyUi705b0946b2 => 'Δημιουργία οχήματος';

  @override
  String get legacyUi22a6b9d964 =>
      'Δημιουργήστε ένα πίνακα ελέγχου από την εφαρμογή web για να το δείτε εδώ.';

  @override
  String get legacyUi769479a4d5 =>
      'Δημιουργήστε έναν δημόσιο σύνδεσμο για την παρακολούθηση του ζωντανού οχήματος.';

  @override
  String get legacyUi50aab1f7b5 =>
      'Δημιουργήστε έναν αισθητήρα για αυτό το όχημα.';

  @override
  String get legacyUi0d2cd08b59 => 'Δημιουργία διαχειριστή';

  @override
  String get legacyUi6f876ff9c0 =>
      'Δημιουργήστε τουλάχιστον ένα στοιχείο πριν από την εξαγωγή.';

  @override
  String get legacyUic42adee4d7 =>
      'Δημιουργία συσκευής χωρίς να αφήσετε αυτή τη φόρμα';

  @override
  String get legacyUiaba922c9b5 => 'Δημιουργία Οδηγός';

  @override
  String get legacyUi6efd8652f4 =>
      'Δημιουργήστε οδηγούς, διαχειριστείτε τα εκχωρημένα οχήματα, τα έγγραφα και τη δραστηριότητα του οδηγού.';

  @override
  String get legacyUiba98384ac3 =>
      'Δημιουργία geofence για να ρυθμίσετε τις ειδοποιήσεις geofence.';

  @override
  String get legacyUif7b868f7d4 =>
      'Δημιουργήστε σημεία ενδιαφέροντος με κατηγορία, εικονίδιο, χρώμα και ακτίνα ανοχής.';

  @override
  String get legacyUie42ed33e33 =>
      'Δημιουργήστε ένα σχέδιο τιμολόγησης χωρίς να αφήσετε αυτή τη φόρμα';

  @override
  String get legacyUie40f966076 =>
      'Δημιουργήστε γραμμές διαδρομής χειροκίνητα ή από την πηγή και τον προορισμό, όπου υποστηρίζεται.';

  @override
  String get legacyUi567e040ce2 =>
      'Δημιουργία διαδρομών για τη διαμόρφωση ειδοποιήσεων απόκλισης διαδρομής.';

  @override
  String get legacyUica09bbf34d =>
      'Δημιουργήστε υπο-χρήστες και ελέγξτε ποια οχήματα μπορούν να έχουν πρόσβαση.';

  @override
  String get legacyUi3afcbed7e6 => 'Δημιουργία εισιτηρίου';

  @override
  String get legacyUibdbcfa0af0 => 'Δημιουργία χρήστη';

  @override
  String get legacyUie7358de58e =>
      'Δημιουργία χρήστη χωρίς να αφήσετε αυτή τη φόρμα οχήματος';

  @override
  String get legacyUi505a950fbb => 'Δημιουργία οχήματος';

  @override
  String get legacyUi1ef0c932b3 =>
      'Δημιουργήστε τον πρώτο οδηγό σας για να ξεκινήσετε τις εργασίες.';

  @override
  String get legacyUi7d3ca14313 =>
      'Δημιουργήστε το πρώτο σας geofence για να ορίσετε λειτουργικά όρια.';

  @override
  String get legacyUi60a39e1fde =>
      'Δημιουργήστε την πρώτη σας θέση για να παρακολουθείτε τα σημεία λειτουργίας.';

  @override
  String get legacyUi4fbf4f09cd =>
      'Δημιουργήστε το πρώτο υπο-χρήστη για να μοιραστείτε επιλεγμένη πρόσβαση.';

  @override
  String get legacyUiaccf40c89b => 'Δημιουργήθηκε';

  @override
  String get legacyUia5682ef199 => 'Δημιουργήθηκε : ';

  @override
  String get legacyUi5db1542e68 => 'Δημιουργήθηκε στο';

  @override
  String get legacyUif1c69716be => 'Δημιουργήθηκε στο';

  @override
  String get legacyUidd097a2297 => 'Πιστοποίηση';

  @override
  String get legacyUi9f58b9e39b =>
      'Τα διαπιστευτήρια που θα χρησιμοποιήσει ο διαχειριστής για να συνδεθείτε στο OpenVTS.';

  @override
  String get legacyUiec535bab6f =>
      'Τα διαπιστευτήρια που θα χρησιμοποιήσει ο χρήστης για να συνδεθείτε στο OpenVTS.';

  @override
  String get legacyUi8a45d339a6 => 'πιστωτικό';

  @override
  String get legacyUic3dc6e3ef9 =>
      'Πιστωτικές, πληρωμές ή ενημερώσεις τιμολόγησης θα εμφανίζονται εδώ.';

  @override
  String get legacyUibfac50d642 => 'πιστωτικές';

  @override
  String get legacyUie070de2244 => 'Νόμισμα';

  @override
  String get legacyUiea4b114ac6 => 'Τρέχουσα Πολιτεία';

  @override
  String get legacyUieeed986410 => 'Τρέχουσες πιστώσεις';

  @override
  String get legacyUibe1ac4e322 => 'Τρέχον βήμα';

  @override
  String get legacyUi9c378938cd => 'ΚΥΡΙΑΚΗ ΔΙΟΙΚΗΣΗ';

  @override
  String get legacyUi28be3fd018 => 'Κονσέρτο domain';

  @override
  String get legacyUif130609dfc => 'Κονσέρτο Range';

  @override
  String get legacyUia9d9e61bf2 => 'Κατηγορία Προσαρμοσμένη (π. χ. «Πωλητής»)';

  @override
  String get legacyUi0354c8896b => 'Κωδικός domain';

  @override
  String get legacyUi3a55eba66f => 'Προσαρμοσμένο domain και brand color.';

  @override
  String get legacyUi9f1d0368da => 'Πελάτης Expiry';

  @override
  String get legacyUi1588fe44aa => 'Πελάτης ημερομηνία λήξης';

  @override
  String get legacyUib13a49701d => 'Αίτηση ανανέωσης πελατών';

  @override
  String get legacyUi0c919bd08d => 'Η εξυπηρέτηση πελατών λήγει';

  @override
  String get legacyUidce04fd315 => 'Κούβας…';

  @override
  String get legacyUi118de3988f => 'Κούτσου';

  @override
  String get legacyUi5c487cb2d8 =>
      'Οι ημερήσιες μονάδες εισοδήματος δεν είναι διαθέσιμες για αυτή την περιοχή.';

  @override
  String get legacyUi99c0019cc6 => 'Σκοτεινό λογότυπο';

  @override
  String get legacyUia167278399 => 'Ενημερωμένο το Dark Logo';

  @override
  String get legacyUi2b197ef6be =>
      'Η βάση δεδομένων και τα αρχεία καταγραφής ζωντανής τηλεμετρίας θα εμφανίζονται εδώ.';

  @override
  String get legacyUi6bb4b674b3 => 'Εύρος ημερομηνιών';

  @override
  String get legacyUie3d06ca6a1 => 'Χρονοδιάγραμμα Range';

  @override
  String get legacyUic65ea4ae01 => 'Εύρος ημερομηνιών';

  @override
  String get legacyUi853aab7f56 => 'Ημερομηνία / Ώρα';

  @override
  String get legacyUi842b7b5d71 => 'ημερομηνίες';

  @override
  String get legacyUi987b9ced08 => 'Ημέρα';

  @override
  String get legacyUi82c29dd5fa => 'Ημέρα / Νύχτα Συγκριτική';

  @override
  String get legacyUibfb1ba6e3e => 'Ημέρα / Νύχτα Range';

  @override
  String get legacyUicf558941e0 => 'ΧΡΕΟΣ';

  @override
  String get legacyUibb3cec5175 => 'ΔΙΑΚΟΠΕΣ ΠΙΣΤΩΜΑΤΩΝ';

  @override
  String get legacyUi6bccca646f => 'αποδίδεται';

  @override
  String get legacyUi1dcab135ef => 'ΑΔΕΡΦΙΑ';

  @override
  String get legacyUi15462a4954 => 'Αποκλείστε διπλά γεγονότα';

  @override
  String get legacyUi6184deb041 => 'Σχεδιασμός ελαττωματικών';

  @override
  String get legacyUiee1b9a9f23 => 'Διαγραφή λογαριασμού';

  @override
  String get legacyUie81c14c990 => 'Διαγραφή Οδηγός';

  @override
  String get legacyUi749f8e14e3 => 'Διαγραφή κάτω από χρήστη';

  @override
  String get legacyUi0a0a90f6c5 => 'Διαγραφή χρήστη';

  @override
  String get legacyUi4bcd1233a1 => 'ΑΛΛΑΓΗ ΑΝΔΡΑΣ';

  @override
  String get legacyUi6fd38c1fb9 => 'Διαχειριστής διαγραφής';

  @override
  String get legacyUie8df0b7902 => 'Διαγραφή Έγγραφο?';

  @override
  String get legacyUi4ecae3e148 => 'Διαγραφή Έγγραφο?';

  @override
  String get legacyUid1571af327 => 'Διαγραφή λογαριασμού οδηγού';

  @override
  String get legacyUia34ada32da => 'Αφαίρεση αισθητήρα';

  @override
  String get legacyUi1ce5593800 => 'να διαγράψετε αυτό το έγγραφο;';

  @override
  String get legacyUi6a58093cab => 'Σύνδεσμος Track Link';

  @override
  String get legacyUi9afe6c7b95 => 'Διαγραφή χρήστη';

  @override
  String get legacyUif7ff7065a9 => 'Διαγραφή Όχημα';

  @override
  String get legacyUi441bda6cd8 => 'διαγραφές';

  @override
  String get legacyUif7c094a571 => 'Αφαίρεση Ρόδων';

  @override
  String get legacyUic6bdaac949 => 'Δελχί';

  @override
  String get legacyUibc4f986ecb => 'ΔΙΑΔΟΣΕΙΣ';

  @override
  String get legacyUi921a6f6b55 => 'ΔΙΑΔΟΣΗ ΛΟΓΟΥΡΓΩΝ';

  @override
  String get legacyUib2c4e6cb46 => 'Δοκιμή login';

  @override
  String get legacyUi4675a25777 => 'Δοκιμή login';

  @override
  String get legacyUi59013d16af => 'Περιγράψτε το αίτημα ή το ζήτημα';

  @override
  String get legacyUi55f8ebc805 => 'Περιγραφή';

  @override
  String get legacyUi388de6fa3a => 'Περιγραφή (optional)';

  @override
  String get legacyUi763630a9ce => 'Απαιτείται περιγραφή';

  @override
  String get legacyUi8a96cce5e5 =>
      'Η περιγραφή πρέπει να περιλαμβάνει τουλάχιστον ένα γράμμα ή έναν αριθμό.';

  @override
  String get legacyUidc3decbb93 => 'Λεπτομέρειες';

  @override
  String get legacyUia5a74a6df0 => 'Συσκευή';

  @override
  String get legacyUid69ba8a9eb => 'Συσκευές + SIM';

  @override
  String get legacyUic587837fda => 'Συσκευή IMEI';

  @override
  String get legacyUif59a7a21bb => 'Εγκαταστάσεις συσκευών';

  @override
  String get legacyUi219288726d => 'Μόνο σε αυτήν τη συσκευή';

  @override
  String get legacyUi554dd558bd => 'Συσκευές Συνοπτική';

  @override
  String get legacyUi20d5df8b4a => 'Τύπος συσκευής';

  @override
  String get legacyUi30de920ef1 =>
      'Συσκευές που δημιουργήθηκαν και επιλέχθηκαν';

  @override
  String get legacyUi3c47b57c83 => 'Η απάντηση της συσκευής';

  @override
  String get legacyUi6d2870160a => 'Συσκευή Ώρα';

  @override
  String get legacyUi21fe5a18d0 => 'Συσκευή ενημερώθηκε.';

  @override
  String get legacyUidf485c8713 => 'Συσκευές';

  @override
  String get legacyUibb73469225 =>
      'Απαγορεύεται χωρίς να διαγράφεται ο σύνδεσμος.';

  @override
  String get legacyUid3e4b30e10 => 'Αποσυναρμολόγηση & Refresh';

  @override
  String get legacyUi427dc4f0cd => 'Απολύσεις νέων διοικητών;';

  @override
  String get legacyUid1b8679c63 => 'Αποκλείστε νέο χρήστη;';

  @override
  String get legacyUi6012a2d760 => 'Απορρίπτει το νέο όχημα;';

  @override
  String get legacyUifb0a3e6787 => 'Χρησιμοποιώντας δίσκο';

  @override
  String get legacyUi70afe9eff3 => 'Απορρίψεις';

  @override
  String get legacyUi515aa7ad86 => 'Εμφάνιση του συνόλου των geofence.';

  @override
  String get legacyUi37bbdde1a6 => 'Εμφάνιση των γεωγραφικών ορίων στο χάρτη';

  @override
  String get legacyUi2eebf5225a => 'Εμφάνιση αποθηκευμένων διαδρομών στο χάρτη';

  @override
  String get legacyUifb71a3779e => 'Πολλαπλασιαστής απόστασης';

  @override
  String get legacyUib3262ecb53 => 'Απόσταση μεταβλητότητας';

  @override
  String get legacyUiac3f0eb0ea => 'Απόσταση / ώρες';

  @override
  String get legacyUi2c21f68832 => 'Έγγραφο Τύπος';

  @override
  String get legacyUi7615530d7a => 'Το έγγραφο URL δεν είναι διαθέσιμο.';

  @override
  String get legacyUi6dad05c10e => 'Δράσεις εγγράφων';

  @override
  String get legacyUibd9a0f027e => 'Έγγραφο διαγράφηκε.';

  @override
  String get legacyUi3859bdaa8c => 'Τίτλος εγγράφου';

  @override
  String get legacyUi300b6ef0cd => 'Έγγραφο Τύπος';

  @override
  String get legacyUi9b10914d8b => 'domain';

  @override
  String get legacyUifb349182fc => 'Domain & Χρώμα';

  @override
  String get legacyUi8b58eea04e =>
      'Το όνομα domain και το χρώμα brand αποθηκεύονται';

  @override
  String get legacyUi0ec2ae5cda => 'Τομέα, λογότυπα, favicon και χρώμα μάρκας.';

  @override
  String get legacyUibfa50c7a38 => 'Δράση';

  @override
  String get legacyUi2e617aeb36 =>
      'Σχεδιάστε κύκλους, πολυγώνους, ορθογώνια και όρια γραμμών στο χάρτη.';

  @override
  String get legacyUid952b9d3da =>
      'Σχεδιάστε το πρώτο σας διάδρομο διαδρομής για να ξεκινήσετε την παρακολούθηση.';

  @override
  String get legacyUi0ecf1d5bc0 => 'Οδηγός';

  @override
  String get legacyUi845a6bd3ab => 'Προφίλ οδηγού';

  @override
  String get legacyUi450d68e4fe => 'Δραστηριότητες οδηγών';

  @override
  String get legacyUid1ba6aea38 => 'Οδηγός που ανατέθηκε.';

  @override
  String get legacyUifbaa386fbc =>
      'Η ανάθεση του οδηγού και η δραστηριότητα προφίλ θα εμφανιστούν εδώ.';

  @override
  String get legacyUi017bb97653 => 'Οδηγός δημιουργήθηκε';

  @override
  String get legacyUif8acdd5348 =>
      'Η δημιουργία οδηγού ή οι ενημερώσεις οδηγών θα εμφανιστούν εδώ.';

  @override
  String get legacyUib057fefdc2 => 'Οδηγός διαγράφηκε.';

  @override
  String get legacyUi63a7342acd => 'Οδηγός Όνομα';

  @override
  String get legacyUi8d30cc59a1 => 'Οδηγός χωρίς άδεια.';

  @override
  String get legacyUia010b0a25f => 'Οδηγός ενημερώθηκε';

  @override
  String get legacyUifdd68e9960 => 'Οδηγός Εργασιακού Χώρου';

  @override
  String get legacyUi3d14659ca9 => 'Σκουπίδια';

  @override
  String get legacyUi87bd16c150 => 'Ολοκληρώθηκε το Dry-run';

  @override
  String get legacyUi91310be76f => 'Ντουμπάι';

  @override
  String get legacyUi1370004da7 => 'ΔΙΑΡΚΕΙΑ';

  @override
  String get legacyUia051787af6 =>
      'Κάθε συνημμένο πρέπει να είναι 5MB ή μικρότερο.';

  @override
  String get legacyUi9bb58b2d1b => 'Ανατολικής';

  @override
  String get legacyUi7de491bedc => 'Εταιρεία Edit';

  @override
  String get legacyUi5b7faa9d61 => 'ΕΔΩ συσκευές';

  @override
  String get legacyUicf5ddc10b3 => 'Επεξεργασία Οδηγός';

  @override
  String get legacyUi13a7a7c3a7 => 'ΕΔΟΠ ΣΧΕΔΙΟ';

  @override
  String get legacyUicd280a41f7 => 'Επεξεργασία Προφίλ';

  @override
  String get legacyUi19d57bd021 => 'ΕΔΩ SIM';

  @override
  String get legacyUi4a0fe224b9 => 'ΕΔΩ ΣΑΝΣΟΡ';

  @override
  String get legacyUic8e262db5b => 'Edit Sub Χρήστης';

  @override
  String get legacyUi38a1cb0f89 => 'Μέλος της ομάδας Edit';

  @override
  String get legacyUi0e457253ad => 'Edit Χρήστης';

  @override
  String get legacyUib213eb6d7b => 'ΕΔΩ ΟΧΗΜΑ';

  @override
  String get legacyUid03750ccbf => 'Εταιρεία Edit';

  @override
  String get legacyUi15141eab3a => 'Επεξεργασία Προφίλ';

  @override
  String get legacyUi84add5b295 => 'email';

  @override
  String get legacyUi5c10b588a9 => 'Email (Επιλογή από το email)';

  @override
  String get legacyUi094f6a5934 => 'Email ή όνομα χρήστη';

  @override
  String get legacyUi79d1feaf62 => 'Ηλεκτρονικό ταχυδρομείο';

  @override
  String get legacyUia674e88b73 => 'Επαλήθευση email';

  @override
  String get legacyUic1feb155ec => 'Δυνατότητα Demo Login';

  @override
  String get legacyUi7cf7a0d02a => 'Δυνατότητα δημόσιας υπογραφής';

  @override
  String get legacyUif6321257f1 =>
      'Δυνατότητα να κάνετε αυτό το δημόσιο σύνδεσμο.';

  @override
  String get legacyUid093b28018 => 'Ενεργοποιήστε / Ανανεώστε';

  @override
  String get legacyUi0af149c2ed => 'Κρυπτογράφηση';

  @override
  String get legacyUic1f65ddb75 => 'μηχανή';

  @override
  String get legacyUi49dda3d71a => 'Ώρες μηχανών';

  @override
  String get legacyUi4c9c7856d1 => 'Εισάγετε τον κωδικό 6 ψηφίων';

  @override
  String get legacyUibc96ad8350 =>
      'Εισάγετε ένα δεκαδικό ποσό με το πολύ 2 δεκαδικές θέσεις';

  @override
  String get legacyUib0e59c93d7 => 'Εισάγετε ένα έγκυρο ποσό.';

  @override
  String get legacyUi6d59e6aee7 =>
      'Εισάγετε μια αιτία υπερβολής 5–500 χαρακτήρων';

  @override
  String get legacyUi571c7347b7 =>
      'Εισάγετε μια αιτία υπερβολής 5-500 χαρακτήρων.';

  @override
  String get legacyUi18b809c9fb => 'Εισαγωγή κειμένου εντολής';

  @override
  String get legacyUid5cd51c7b9 => 'Εισάγετε το ποσό της πίστωσης';

  @override
  String get legacyUibe7572b6c5 => 'Εισάγετε κράτος ή έδαφος';

  @override
  String get legacyUid148321ad7 => 'Εισάγετε τον κωδικό 6 ψηφίων';

  @override
  String get legacyUi0d639c50f1 =>
      'Εισάγετε τον κωδικό 6 ψηφίων που σας έχουμε στείλει';

  @override
  String get legacyUi6d1e849865 =>
      'Πληκτρολογήστε το OTP που αποστέλλεται στην εγγεγραμμένη επαφή σας.';

  @override
  String get legacyUied634c4edc =>
      'Πληκτρολογήστε τη διεύθυνση ηλεκτρονικού ταχυδρομείου ή το όνομα χρήστη που χρησιμοποιήθηκε για να συνδεθείτε. Εάν ο λογαριασμός υπάρχει, θα στείλουμε ένα σύνδεσμο επαναφοράς περιορισμένου χρόνου.';

  @override
  String get legacyUi1378167d52 => 'Εισάγετε τον κωδικό σας';

  @override
  String get legacyUib6334ab817 => 'Εισάγετε το όνομα χρήστη ή το email σας';

  @override
  String get legacyUic7fb317725 => 'Οντότητα';

  @override
  String get legacyUi04d694e298 => 'ΕΝΤΟΤΗΤΑ ID';

  @override
  String get legacyUi948542c1d6 => 'Κρίσιμη / Critical';

  @override
  String get legacyUic250d77524 => 'Λεπτομέρειες εκδήλωσης';

  @override
  String get legacyUi894b1c749d => 'Εκδήλωση ID';

  @override
  String get legacyUif8e451a5d0 => 'Εκδηλώσεις μη διαθέσιμες';

  @override
  String get legacyUief09596668 => 'ΔΕΙΜΕΝΟ ΔΕΙΜΟ';

  @override
  String get legacyUia689a999a5 => 'ΕΞΑΡΤΗΣΗ';

  @override
  String get legacyUib98d67213b => 'ΕΞΑΡΤΗΣΗ';

  @override
  String get legacyUi57fe01159c => 'Ημερομηνία λήξης (προαιρετική)';

  @override
  String get legacyUi1275b51587 => 'Ημερομηνία λήξης / Ώρα';

  @override
  String get legacyUi6b440cd506 => 'Ημερομηνία λήξης';

  @override
  String get legacyUic9f6710324 => 'Η εξάλειψη πρέπει να είναι στο μέλλον.';

  @override
  String get legacyUif3e4fadb9e => 'Εξαγωγή';

  @override
  String get legacyUi416a52a386 => 'Εξαγωγή KML';

  @override
  String get legacyUi09b28aeb8d => 'FCM Τόκεν';

  @override
  String get legacyUic2bf1a9df5 => 'Επόμενο άρθροΠαραμύθια 10';

  @override
  String get legacyUi82da67b211 => 'facebook';

  @override
  String get legacyUi09fef5d8d9 => 'Απέτυχε';

  @override
  String get legacyUid68666787d => 'Αποτυχημένα τραπέζια';

  @override
  String get legacyUi706b9a59b6 => 'Δεν κατάφεραν να φορτώσουν πόλεις';

  @override
  String get legacyUi6eb9516fdf => 'Δεν κατάφεραν να φορτώσουν χώρες';

  @override
  String get legacyUi4bc4b2e555 => 'Δεν κατάφερε να φορτώσει λεπτομέρειες';

  @override
  String get legacyUia7bc426a05 =>
      'Δεν κατάφεραν να αναρτήσουν τα πλήρη στοιχεία του οχήματος.';

  @override
  String get legacyUia17267ffa7 => 'Δεν κατάφεραν να φορτώσουν τα κράτη';

  @override
  String get legacyUi6bb1f1d9fb => 'Αποτυχία: Ενημέρωση Κατάσταση';

  @override
  String get legacyUi1656649117 => 'αποτυχία';

  @override
  String get legacyUib7ef43c84d => 'Κωδικός αποτυχίας';

  @override
  String get legacyUi41510b1b21 => 'Αποτυχημένο μήνυμα';

  @override
  String get legacyUi8db6a2f1d3 => 'Γρήγορα';

  @override
  String get legacyUiadc7ac2ae5 => 'Γρηγορότερος';

  @override
  String get legacyUib0f47aaf77 => 'Φαβικον';

  @override
  String get legacyUi7d9baea15f => 'Ενημερωμένη η Favicon';

  @override
  String get legacyUi2c3cafa4db => 'Αρχείο';

  @override
  String get legacyUi55fee60744 => 'Το αρχείο URL δεν είναι διαθέσιμο.';

  @override
  String get legacyUif76f22f075 => 'Το αρχείο υπερβαίνει το όριο των 10MB.';

  @override
  String get legacyUi7e184124be => 'Το αρχείο είναι απαραίτητο.';

  @override
  String get legacyUi36f2202687 =>
      'Το αρχείο πρέπει να είναι 10MB ή μικρότερο.';

  @override
  String get legacyUi937fd74b36 => 'Φίλτρο SIM κάρτες';

  @override
  String get legacyUi15db08d15e => 'Φίλτρο Καταγραφές δραστηριότητας';

  @override
  String get legacyUi582198fab2 => 'Φίλτρο διαχειριστών';

  @override
  String get legacyUi9911a4c0ed => 'Φίλτρο συσκευών';

  @override
  String get legacyUi6a7fe2dc2c => 'Φίλτρο οδηγών';

  @override
  String get legacyUi5439ccf95d => 'Φίλτρο γεωφυσικών';

  @override
  String get legacyUif1fe9835a2 => 'Φίλτρο ομάδας';

  @override
  String get legacyUi8cfc14a859 => 'Φίλτρο χρήστη';

  @override
  String get legacyUia9d1432d0d => 'Φίλτρο οχημάτων';

  @override
  String get legacyUiaa234fb61d => 'Φωτιά';

  @override
  String get legacyUib15839eae8 => 'Πυροσβεστική Αρχή';

  @override
  String get legacyUi916a78d701 => 'Πρώτα';

  @override
  String get legacyUic617ebad3b =>
      'Επιλύστε προβλήματα επικύρωσης πριν από τη δοκιμή';

  @override
  String get legacyUi4d4e9621c4 => 'Στόλος Κατάσταση';

  @override
  String get legacyUi1cc8d18151 => 'Ξεχάσατε τον κωδικό σας;';

  @override
  String get legacyUibaa0e2872d => 'Δωρεάν πιστωτικές υπογραφές';

  @override
  String get legacyUi236ddee138 => 'Από το admin';

  @override
  String get legacyUi19fe826cc8 => 'Από email';

  @override
  String get legacyUi64346b483c => 'Πλήρες όνομα';

  @override
  String get legacyUi9f8ce19bf4 => 'Πλήρης διεύθυνση';

  @override
  String get legacyUieeb692087d => 'Πλήρες όνομα';

  @override
  String get legacyUifcee5b52cc => 'GMT ΕΠΙΒΑΛΛΟΝ';

  @override
  String get legacyUi590df4df1f =>
      'Το GMT offset πρέπει να χρησιμοποιεί τη μορφή +05:30.';

  @override
  String get legacyUi0933ed5657 => 'GPS Εικόνα';

  @override
  String get legacyUicbb0014411 => 'Σταθμός αερίου';

  @override
  String get legacyUifc45f9b7a9 => 'γεννήσεις';

  @override
  String get legacyUi549f31c53e => 'Δημιουργία διαδρομής';

  @override
  String get legacyUidfde035f40 => 'Γεωκτονία';

  @override
  String get legacyUi5cdf1dbd7e => 'Γεωφρενική';

  @override
  String get legacyUic09b487feb => 'Κάντε replay';

  @override
  String get legacyUi5442e2b64f => 'Γκίτμπολ';

  @override
  String get legacyUi1efbf15894 =>
      'Ομάδα οχημάτων σε ομάδες με χαμηλότερο ζουμ';

  @override
  String get legacyUiac69db7d02 => 'Χάρτης Ανάπτυξης';

  @override
  String get legacyUibc4359231d => 'ΓΙΜΜΗ';

  @override
  String get legacyUifa8a6b01e3 => 'Κεφαλονιά αντιγράφει';

  @override
  String get legacyUi071c1366b0 =>
      'Η υψηλότερη ακρίβεια χρησιμοποιεί περισσότερες αναζητήσεις.';

  @override
  String get legacyUi90ccd64974 => 'Ιστορικό';

  @override
  String get legacyUic3669ffe53 =>
      'Η ιστορία χρειάζεται ένα όχημα με IMEI από ζωντανή τηλεμετρία.';

  @override
  String get legacyUi8d4a22ea2b => 'Οι ιστορικές αξίες δεν είναι αριθμητικές.';

  @override
  String get legacyUidbb927867e => 'Νοσοκομείο';

  @override
  String get legacyUi3960ec4ca5 => 'ΟΙ ΚΑΛΟΔΗΓΟΡΕΣ';

  @override
  String get legacyUiadd03be31a => 'Χορηγός, Πόρτα και Κρυπτογράφηση.';

  @override
  String get legacyUi9c4ba7d047 => 'Ξενοδοχείο';

  @override
  String get legacyUi1e3beed01c =>
      'Πόσο καιρό διατηρούνται τα ιστορικά δεδομένα πριν από τον καθαρισμό.';

  @override
  String get legacyUi2635a51635 =>
      'Πώς θα αναγνωριστεί ο διαχειριστής στην πλατφόρμα.';

  @override
  String get legacyUi0f053057ee =>
      'Πώς θα αναγνωριστεί ο χρήστης στην πλατφόρμα.';

  @override
  String get legacyUi077f5f9dad => 'Έχω ήδη ένα link reset';

  @override
  String get legacyUibff7cfa991 => 'ICCID (Επιλογή των προτιμήσεων)';

  @override
  String get legacyUidc7458a51a =>
      'IMEI απαιτείται για να φορτώσετε τα αρχεία καταγραφής τηλεμετρίας.';

  @override
  String get legacyUif4c88fb92e =>
      'IMEI απαιτείται για να φορτώσετε τα γεγονότα του οχήματος.';

  @override
  String get legacyUi7e77081c51 => 'IMEI για να στείλετε εντολές.';

  @override
  String get legacyUif44426c787 =>
      'Το IMEI δεν είναι διαθέσιμο για αυτό το όχημα. Εμφάνιση μόνο του ζωντανού χάρτη περίληψης.';

  @override
  String get legacyUi8a4b9cf4a9 => 'IMEI αγνοούμενοι';

  @override
  String get legacyUi11da2cb7f0 => 'IMSI (προαιρετικά)';

  @override
  String get legacyUi716f63b96e => 'Ικόν';

  @override
  String get legacyUi7e5a975b6a => 'ταυτότητα';

  @override
  String get legacyUi2d40c36445 => 'Ανάφλεξη';

  @override
  String get legacyUif2d738d99c => 'Πηγή πυρκαγιάς';

  @override
  String get legacyUi4157fc56ab => 'Η εικόνα είναι πολύ μεγάλη. Μαξ 2 MB.';

  @override
  String get legacyUifcf7141427 => 'Η εικόνα είναι πολύ μεγάλη. Μαξ 5 MB.';

  @override
  String get legacyUieeec98db23 => 'Εισαγωγή CSV';

  @override
  String get legacyUieebd26ef51 => 'Αδυναμία - 48 ώρες';

  @override
  String get legacyUi4b631f6984 => 'ΕΝΦΙΑ';

  @override
  String get legacyUi29981bf033 =>
      'Το αρχικό υπόλοιπο πίστωσης που έχει εκχωρηθεί σε αυτόν τον λογαριασμό διαχειριστή.';

  @override
  String get legacyUi58984ab1ac => 'Αρχική Πιστωτικές';

  @override
  String get legacyUi5721bbef40 => 'Instagram Σελίδα';

  @override
  String get legacyUi9b5ca633e8 => 'Ανεπαρκείς πιστωτικές κάρτες';

  @override
  String get legacyUi2ab95a4afe => 'Ανεπίσημος διαχειριστής ID.';

  @override
  String get legacyUicfa3e9c7e1 => 'Δημιουργήθηκε το στοιχείο της απογραφής.';

  @override
  String get legacyUi32091e3797 => 'Κατάσταση των απογραφών';

  @override
  String get legacyUia430dcf58c => 'Τζέιν Σμιθ';

  @override
  String get legacyUi049874e4f7 => 'KML Εμφάνιση στο Κλιπμπορντ';

  @override
  String get legacyUi62fc561458 => 'Κρατήστε το αίτημα';

  @override
  String get legacyUic67dd20ee8 => 'Κλειδί';

  @override
  String get legacyUi52c4afe84f => 'Στούντιο Landmark';

  @override
  String get legacyUid1c69a859a => 'Τελευταία';

  @override
  String get legacyUi43df3046ba => 'Τελευταία αλλαγή';

  @override
  String get legacyUi7a78ad49d8 => 'Εισόδημα του τελευταίου μήνα';

  @override
  String get legacyUicec3d948d9 => 'Τελευταία πληρωμή';

  @override
  String get legacyUiada1b72559 => 'Τελευταία έλεγχος';

  @override
  String get legacyUi43dab84ff6 => 'Τελευταίο login';

  @override
  String get legacyUib916a123cc => 'Εισόδημα του περασμένου μήνα';

  @override
  String get legacyUi76c1ed9309 => 'Την περασμένη εβδομάδα';

  @override
  String get legacyUieb3a622ae8 => 'Λάτσιο / Long';

  @override
  String get legacyUi1e5421b5bc => 'ΛΑΤ / LNG';

  @override
  String get legacyUidecd7ca800 => 'Τελευταία';

  @override
  String get legacyUiefaed3a1b0 =>
      'Αφήστε κενό για να διατηρήσετε τον τρέχοντα κωδικό πρόσβασης';

  @override
  String get legacyUib8100f5ba8 => 'Βιβλιοθήκη';

  @override
  String get legacyUi3229609e15 => 'άδεια';

  @override
  String get legacyUi99929a05d8 => 'Απαγορεύεται η άδεια';

  @override
  String get legacyUi7452738cf9 => 'Αδειοδότηση εκδοθείσα';

  @override
  String get legacyUibbe96bcfaa => 'Χρησιμοποιήθηκε άδεια';

  @override
  String get legacyUib957e7bd7b => 'Απαγορεύεται η άδεια';

  @override
  String get legacyUiee92c8a4b6 => 'Αδειοδότηση';

  @override
  String get legacyUi6731d7cd1a => 'Λογότυπο φωτός';

  @override
  String get legacyUi6a1c6c8807 => 'Ενημερωμένο λογότυπο';

  @override
  String get legacyUi24d948e4bd => 'Οριοθέτηση';

  @override
  String get legacyUied1ed2b68d => 'Το λινκ αντιγράφεται.';

  @override
  String get legacyUi36d1b59b88 =>
      'Συνδέστε το όχημα με έναν κύριο χρήστη, μια συσκευή GPS και ένα σχέδιο τιμολόγησης.';

  @override
  String get legacyUi6b6390a441 => 'Λίνκινγκ';

  @override
  String get legacyUi4ac08d16b8 => 'Φόρτωση προηγούμενων μηνυμάτων';

  @override
  String get legacyUidfe60ca92e => 'Φορτώστε περισσότερα';

  @override
  String get legacyUifc53db81a0 => 'Φόρτωση περισσότερων από το server';

  @override
  String get legacyUi949d7ee41c => 'Παλαιότερος φορτισμός';

  @override
  String get legacyUi6db90a0ab6 => 'φορτωμένο';

  @override
  String get legacyUi326ad2f9f8 => 'Φορτώνοντας τα οχήματα που έχουν εκχωρηθεί';

  @override
  String get legacyUi8936529136 => 'Φορτώστε διαθέσιμα οχήματα';

  @override
  String get legacyUi9f1e0ce448 => 'Φορτώστε έγγραφα';

  @override
  String get legacyUide261e9b89 => 'Φορτώστε τα αρχεία';

  @override
  String get legacyUi324989adf0 => 'Φόρτωση Αισθητήρες';

  @override
  String get legacyUid219c68101 => 'Τοποθεσία';

  @override
  String get legacyUi2350df02c2 => 'Log Λεπτομέρειες';

  @override
  String get legacyUiaacbd6aa68 => 'Λογισμικό ID';

  @override
  String get legacyUia3d749050e => 'Login ως χρήστης';

  @override
  String get legacyUi31a519ee99 =>
      'Οι αλλαγές στο login, τον κωδικό πρόσβασης ή την κατάσταση του λογαριασμού θα εμφανιστούν εδώ.';

  @override
  String get legacyUi16b583cf21 => 'Λογισμικό μη διαθέσιμο';

  @override
  String get legacyUi4c57f0c88d => 'Λονδίνο';

  @override
  String get legacyUi3bf98fa618 => 'Μαρκ Λέιτ';

  @override
  String get legacyUia95e85aed5 => 'Μαξ';

  @override
  String get legacyUi35f72dc38d => 'Max Ταχύτητα';

  @override
  String get legacyUi03a68b7d8b => 'Μνήμη Χρήση';

  @override
  String get legacyUi68f4145fee => 'Μήνυμα';

  @override
  String get legacyUi54a144c1dd => 'Μήνυμα αποστολής';

  @override
  String get legacyUi23b9e4546e =>
      'Ενημερώστε τον διαχειριστή του στόλου σας εδώ.';

  @override
  String get legacyUi8d546a6dea => 'στόχος';

  @override
  String get legacyUi251edc0eb5 => 'Μεταδεδομένα';

  @override
  String get legacyUic0b8960edf => 'Μεταφορικά αντιγράμματα';

  @override
  String get legacyUi7eb0cee888 => 'Μιν';

  @override
  String get legacyUib6bcd4535a => 'Τουλάχιστον 3 χαρακτήρες…';

  @override
  String get legacyUi925c181c00 => 'Ελάχιστο 6 χαρακτήρες';

  @override
  String get legacyUi092f99ea11 => 'λεπτό';

  @override
  String get legacyUib1d7024593 => 'κινητήρα';

  @override
  String get legacyUia0d9c28a1e => 'Κινητό (προαιρετικά)';

  @override
  String get legacyUi5968acfb01 => 'Αριθμός κινητού';

  @override
  String get legacyUic242b24d94 => 'Προεπιλογή κινητού';

  @override
  String get legacyUi802cdad736 => 'Κινητό Push';

  @override
  String get legacyUi00618b3856 =>
      'Ηλεκτρονικό ταχυδρομείο και κινητό τηλέφωνο που χρησιμοποιείται για επικοινωνία.';

  @override
  String get legacyUi5d96299833 => 'Αριθμός κινητού τηλεφώνου (προαιρετικός)';

  @override
  String get legacyUi2ab961738f => 'Προηγούμενο άρθροΠροηγούμενο';

  @override
  String get legacyUi90ee975346 => 'Προεπιλογή κινητού τηλεφώνου (προαιρετική)';

  @override
  String get legacyUiaa6630b79b => 'Η εγγραφή του mobile push έχει ανακληθεί.';

  @override
  String get legacyUia1e34f9157 => 'Περισσότερες δράσεις';

  @override
  String get legacyUi86c0a35ec8 => 'Περισσότερες επιλογές';

  @override
  String get legacyUi69d9f3e5ae => 'ΜΟΥΣΕΙΟ';

  @override
  String get legacyUi4ff2aa7688 => 'Τα εισιτήρια μας';

  @override
  String get legacyUi2e65b706ae => 'Απαιτείται όνομα και κωδικός.';

  @override
  String get legacyUi1eee3afea2 => 'Πλοήγηση';

  @override
  String get legacyUiccfb5f0286 => 'Νέο POI';

  @override
  String get legacyUi4894cb39ee => 'Νέος κωδικός';

  @override
  String get legacyUidcaa5db473 => 'Νέο εισιτήριο';

  @override
  String get legacyUib85e445f60 => 'Νέος χρήστης';

  @override
  String get legacyUia273c96341 => 'Νέο όχημα';

  @override
  String get legacyUie0725b6664 => 'New Γεωφράχτης';

  @override
  String get legacyUif39fa269a9 => 'New Διαδρομή';

  @override
  String get legacyUi395e182389 => 'Νέοι χρήστες θα εμφανιστούν εδώ.';

  @override
  String get legacyUi2213317245 => 'Τα νέα αυτοκίνητα θα εμφανιστούν εδώ.';

  @override
  String get legacyUi4bfc194b68 => 'Επόμενη σελίδα';

  @override
  String get legacyUi1097b553dc => 'Νύχτα';

  @override
  String get legacyUi4276e6ab2a => 'Χωρίς δεδομένα';

  @override
  String get legacyUi3de93f521b => 'Δεν υπάρχουν Συσκευή';

  @override
  String get legacyUi79858167e6 => 'Δεν έχει ακόμα';

  @override
  String get legacyUia434e9985c => 'Δεν παρέχεται';

  @override
  String get legacyUi7094ba4f01 =>
      'Χωρίς ενεργό διαγωνισμό. Νέα ταξίδια εμφανίζονται εδώ όταν το dispatch τα εκχωρεί.';

  @override
  String get legacyUia9206f399a => 'Δεν υπάρχουν Καταγραφές δραστηριότητας';

  @override
  String get legacyUi8bd5b910e5 => 'Δεν βρέθηκαν Καταγραφές δραστηριότητας';

  @override
  String get legacyUic38a37a193 =>
      'Καμία δραστηριότητα δεν ταιριάζει με τα φίλτρα σας.';

  @override
  String get legacyUibff9905096 =>
      'Δεν έχει καταγραφεί καμία δραστηριότητα ακόμα.';

  @override
  String get legacyUi0f5cca70f8 => 'Δεν βρέθηκαν διαχειριστές';

  @override
  String get legacyUi31d3df94ab => 'Δεν βρέθηκαν διαχειριστές.';

  @override
  String get legacyUic0d322c2b0 => 'Χωρίς δεδομένα υιοθεσίας';

  @override
  String get legacyUie5d64448e5 => 'Χωρίς συναγερμούς';

  @override
  String get legacyUi501176c9f8 => 'Χωρίς αναλυτικά δεδομένα';

  @override
  String get legacyUi63f5349bb8 => 'Χωρίς επιλεγμένους χρήστες';

  @override
  String get legacyUi852751d61f => 'Δεν έχουν εκχωρηθεί οχήματα';

  @override
  String get legacyUi7546829892 => 'Δεν βρέθηκε καμία δραστηριότητα πληρωμής.';

  @override
  String get legacyUi657275c0c1 =>
      'Δεν υπάρχουν διαθέσιμες πόλεις για αυτή την χώρα';

  @override
  String get legacyUia130e0f01b => 'Χωρίς ιστορικό εντολή';

  @override
  String get legacyUi92db635f14 => 'Δεν υπάρχουν εντολές ακόμα';

  @override
  String get legacyUi14a4bfc72c => 'Δεν ολοκληρώθηκαν ταξίδια αυτό το μήνα.';

  @override
  String get legacyUiee9c2e1df0 => 'Δεν συνδέεται';

  @override
  String get legacyUic3017a3316 => 'Δεν έχει ακόμη συζήτηση';

  @override
  String get legacyUic140165b8f => 'Δεν υπάρχει πιστωτικό ιστορικό ακόμα.';

  @override
  String get legacyUic8114767e8 => 'Δεν υπάρχει Dashboard';

  @override
  String get legacyUi7be70212b0 =>
      'Δεν υπάρχουν ημερήσια ή νυχτερινά δεδομένα για αυτή την περιοχή.';

  @override
  String get legacyUi2a4eb69350 => 'Χωρίς λεπτομέρειες';

  @override
  String get legacyUi03ca0261ac => 'Δεν υπάρχουν Συσκευή';

  @override
  String get legacyUi893d388d16 =>
      'Δεν υπάρχει συσκευή που να έχει ανατεθεί σε αυτό το όχημα.';

  @override
  String get legacyUi8386fe15ef => 'Χωρίς έγγραφα';

  @override
  String get legacyUi017ce6604c => 'Δεν ανεβάζονται έγγραφα';

  @override
  String get legacyUiec7eb3c93e => 'Δεν υπάρχουν Έγγραφα μεταφορτώθηκε yet.';

  @override
  String get legacyUi54e1079e44 =>
      'Χωρίς έγγραφα ακόμα. Ανεβάστε το πρώτο σας έγγραφο χρησιμοποιώντας το κουμπί upload.';

  @override
  String get legacyUia419748e62 => 'Δεν βρέθηκε καμία δραστηριότητα οδηγού.';

  @override
  String get legacyUi98e6629503 =>
      'Δεν έχουν διαμορφωθεί τύποι εγγράφων οδηγού. Ζητήστε από το διαχειριστή σας να προσθέσει ένα.';

  @override
  String get legacyUi36f5cbf894 => 'Χωρίς οδηγό έγγραφα';

  @override
  String get legacyUic5dc9718a6 => 'Δεν υπάρχουν Οδηγοί';

  @override
  String get legacyUi7a127d70b3 => 'Δεν υπάρχουν διαθέσιμοι οδηγοί';

  @override
  String get legacyUi9c8198d34d => 'Δεν βρέθηκαν οδηγοί';

  @override
  String get legacyUi208ffc64d1 => 'Δεν βρέθηκαν λεπτομέρειες για το event';

  @override
  String get legacyUiec11a02374 =>
      'Δεν υπάρχουν γεγονότα για την επιλεγμένη περιοχή ημερομηνίας και φίλτρα.';

  @override
  String get legacyUia48cbba615 => 'Δεν βρέθηκαν γεγονότα';

  @override
  String get legacyUi81ab95b9f0 => 'Δεν υπάρχουν εκδηλώσεις ακόμα';

  @override
  String get legacyUi774a252215 => 'Δεν υπάρχει διαθέσιμο αρχείο.';

  @override
  String get legacyUi35f65e1e57 =>
      'Δεν υπάρχουν διαθέσιμα γεωγραφικά στοιχεία.';

  @override
  String get legacyUi019549899f => 'Δεν υπάρχουν ακόμα γεωγραφικές';

  @override
  String get legacyUi5358cec56d => 'Χωρίς ιστορικά σημεία';

  @override
  String get legacyUia0ed9c8031 =>
      'Δεν υπάρχουν ιστορικά σημεία για αυτή την περιοχή.';

  @override
  String get legacyUi8bf09d954a => 'Δεν υπάρχουν διαθέσιμα συνδεδεμένα οχήματα';

  @override
  String get legacyUif48787eb30 => 'Δεν βρέθηκαν τα αρχεία';

  @override
  String get legacyUi6b68d448a0 => 'Δεν βρέθηκαν αρχεία για αυτό το όχημα';

  @override
  String get legacyUic7462a9dac => 'Δεν έχει ακόμη καταγραφεί';

  @override
  String get legacyUi1db215fbaa =>
      'Δεν υπάρχουν αποτελέσματα για την αναζήτηση σας.';

  @override
  String get legacyUia734fde29a => 'Χωρίς ταιριάζει η ώρα';

  @override
  String get legacyUi2d928306c1 => 'Δεν ταιριάζουν οι οδηγοί';

  @override
  String get legacyUid6e8839481 => 'Δεν ταιριάζουν οι γεωγραφικές';

  @override
  String get legacyUif6830db2e7 => 'Χωρίς αντίστοιχες καταγραφές';

  @override
  String get legacyUi748bd377da => 'Χωρίς ρεκόρ';

  @override
  String get legacyUi6590e5eab8 => 'Δεν ταιριάζουν οι διαδρομές';

  @override
  String get legacyUid17e9558cf => 'Δεν ταιριάζει με τους χρήστες';

  @override
  String get legacyUif1d8690cd7 =>
      'Δεν βρέθηκαν ταιριαστά οχήματα. Δοκιμάστε μια διαφορετική αναζήτηση ή φίλτρο.';

  @override
  String get legacyUic04921f8d9 => 'Δεν υπάρχουν μηνύματα ακόμα';

  @override
  String get legacyUi2449a03436 => 'Χωρίς δεδομένα mode';

  @override
  String get legacyUi50806db52e => 'Δεν βρέθηκαν ρυθμίσεις ειδοποίησης';

  @override
  String get legacyUic1f531f996 => 'Δεν βρέθηκαν πληρωμές';

  @override
  String get legacyUiaf4a7f06d0 => 'Δεν βρέθηκαν σχέδια';

  @override
  String get legacyUi4ae157aff3 => 'Χωρίς πρόσφατες προειδοποιήσεις.';

  @override
  String get legacyUi26776d0320 => 'Δεν υπάρχουν πρόσφατοι χρήστες';

  @override
  String get legacyUi42ec1ecf96 => 'Όχι πρόσφατα οχήματα';

  @override
  String get legacyUi9833364a35 => 'Δεν υπάρχουν διαθέσιμες διαδρομές.';

  @override
  String get legacyUid233dd5d9f => 'Δεν υπάρχουν ακόμη δρόμοι';

  @override
  String get legacyUic9bfb1492b => 'Δεν βρέθηκε καμία δραστηριότητα ασφαλείας.';

  @override
  String get legacyUid07b6b93d6 => 'Δεν επιλέγονται οχήματα';

  @override
  String get legacyUi5653bf7251 =>
      'Δεν υπάρχουν σημεία αισθητήρα για αυτή τη σειρά.';

  @override
  String get legacyUi1ef59c9c2b => 'Δεν υπάρχουν Αισθητήρες';

  @override
  String get legacyUi3c30b80f16 =>
      'Δεν υπάρχουν αισθητήρες που να έχουν ρυθμιστεί για αυτό το όχημα.';

  @override
  String get legacyUicbae766d34 => 'Δεν βρέθηκε καμία δραστηριότητα ρυθμίσεων.';

  @override
  String get legacyUicd0c79d188 => 'Δεν μοιράζονται τα links';

  @override
  String get legacyUi9eac2f6695 =>
      'Δεν υπάρχουν διαθέσιμα κράτη για αυτή τη χώρα';

  @override
  String get legacyUid05ab60501 => 'Χωρίς δεδομένα κατάστασης';

  @override
  String get legacyUi4b78e836ec => 'Χωρίς υπο-χρήστες';

  @override
  String get legacyUib30adf9758 => 'Δεν υπάρχουν διαθέσιμοι χρήστες';

  @override
  String get legacyUi3a1fa8f145 => 'Δεν βρέθηκαν μέλη της ομάδας';

  @override
  String get legacyUi12c6f10a41 => 'Δεν βρέθηκαν λεπτομέρειες τηλεμετρίας';

  @override
  String get legacyUi429d6e6ece => 'Δεν βρέθηκαν τα αρχεία τηλεμετρίας';

  @override
  String get legacyUiea04e18b66 =>
      'Δεν υπάρχουν κορυφαία περιουσιακά στοιχεία για αυτή τη σειρά.';

  @override
  String get legacyUi48d2d8da35 => 'Χωρίς συναλλαγές';

  @override
  String get legacyUid60c045dd2 => 'Δεν βρέθηκαν συναλλαγές';

  @override
  String get legacyUif794b6c6d1 => 'Δεν υπάρχουν συναλλαγές ακόμα.';

  @override
  String get legacyUi8d92589518 => 'Χωρίς δεδομένα τάσης';

  @override
  String get legacyUi7d3e5f72b8 => 'Κανένα τρικ σε αυτή την άποψη.';

  @override
  String get legacyUib4c96ae04e => 'Δεν βρέθηκαν άγνωστοι χρήστες.';

  @override
  String get legacyUi4b3155e704 =>
      'Δεν υπάρχουν χρήστες που να ταιριάζουν με την αναζήτηση σας.';

  @override
  String get legacyUid9c71203a5 =>
      'Δεν υπάρχουν δεδομένα χρήσης για την επιλεγμένη περιοχή.';

  @override
  String get legacyUic4b060bd59 => 'Χωρίς χρήστες';

  @override
  String get legacyUi5cc2b29f54 => 'Χωρίς χρήστες αναγνωρισμένοι';

  @override
  String get legacyUi3b614a59c7 => 'Χωρίς χρήστες διαθέσιμο';

  @override
  String get legacyUi612eb3c64c => 'Δεν βρέθηκαν χρήστες';

  @override
  String get legacyUie611ef5702 => 'Δεν βρέθηκαν χρήστες.';

  @override
  String get legacyUif800dfd722 =>
      'Δεν επιστρέφονται έγκυρες επισημάνσεις GPS path ή stop.';

  @override
  String get legacyUib96ee669b0 => 'Δεν βρέθηκε καμία δραστηριότητα οχήματος.';

  @override
  String get legacyUi748eafd21d => 'Δεν υπάρχουν Οχήματα';

  @override
  String get legacyUi8fbc8deb7a =>
      'Δεν υπάρχουν οχήματα που να φαίνονται στον χάρτη αυτή τη στιγμή.';

  @override
  String get legacyUi72ed5bbcdf => 'Δεν έχουν ακόμη παραχωρηθεί οχήματα.';

  @override
  String get legacyUi7223e6b8cb => 'Δεν υπάρχουν Οχήματα assigned.';

  @override
  String get legacyUiac0e4dbd5b => 'Δεν υπάρχουν διαθέσιμα οχήματα';

  @override
  String get legacyUic578cfdbd5 => 'Δεν βρέθηκαν Οχήματα';

  @override
  String get legacyUie1de5f8ce2 =>
      'Κανένα όχημα δεν ταιριάζει με την αναζήτηση σας.';

  @override
  String get legacyUia41b297cf1 => 'Δεν υπάρχουν εβδομαδιαίες συγκρίσεις.';

  @override
  String get legacyUi35163920f3 => 'Δεν υπάρχουν διαμορφωμένα widgets';

  @override
  String get legacyUi45e118d056 => 'κανονικό';

  @override
  String get legacyUif8e45b2be2 => 'Βόρεια';

  @override
  String get legacyUi2c924e3088 => 'Σημείωση';

  @override
  String get legacyUi2fd5716446 => 'Ετικέτες (προαιρετικά)';

  @override
  String get legacyUicf62dbc83d => 'Σημειώσεις / Περιγραφή';

  @override
  String get legacyUi3e56dbb775 => 'Σημειώσεις σχετικά με το παρόν έγγραφο';

  @override
  String get legacyUi7faf33fcca => 'Δεν υπάρχει εξαγωγή';

  @override
  String get legacyUi76544814eb => 'Δράσεις κοινοποίησης';

  @override
  String get legacyUi4eb32de6c9 =>
      'Οι ρυθμίσεις ειδοποίησης αποθηκεύτηκαν με επιτυχία.';

  @override
  String get legacyUi8ca2cb9290 => 'Οδόμετρο';

  @override
  String get legacyUi6c3a72eaf6 => 'Γραφείο';

  @override
  String get legacyUi63f34dd211 => 'Παλαιότερος';

  @override
  String get legacyUi35c5d4307a => 'Παλαιότερες ρίζες';

  @override
  String get legacyUi9f8f7411e8 =>
      'Ένα ή περισσότερα επιλεγμένα οχήματα είναι άκυρα.';

  @override
  String get legacyUie81cd61ea1 =>
      'Μόνο τα οχήματα που έχουν εκχωρηθεί από τους χρήστες μπορούν να μοιραστούν.';

  @override
  String get legacyUicf9b77061f => 'Ανοιχτό';

  @override
  String get legacyUi8f5f529938 => 'Ανοιχτό / Save';

  @override
  String get legacyUi55d00c31ab => 'Ανοιχτό Οχήματα';

  @override
  String get legacyUicc6b7ec50c => 'Ανοιχτή αποτυχημένη γραμμή CSV';

  @override
  String get legacyUi99bd9c01d7 => 'OpenVTS Ενημέρωση';

  @override
  String get legacyUic1b94f880c => 'Επιλογή ποσού';

  @override
  String get legacyUi7afdcf3257 => 'Προαιρετικό email';

  @override
  String get legacyUic553137ef5 => 'Επιλογή κινητού';

  @override
  String get legacyUi410d481882 => 'Προαιρετικά σημειώματα';

  @override
  String get legacyUi4f8f9c2bba => 'Προαιρετική απόδειξη ή σημείωμα';

  @override
  String get legacyUi3494a60f96 => 'Προαιρετικό όνομα χρήστη';

  @override
  String get legacyUia493c04fb5 =>
      'Προαιρετικό: Εισάγετε τουλάχιστον 3 χαρακτήρες';

  @override
  String get legacyUi6bf5da9c08 => 'Επιλογές';

  @override
  String get legacyUidefe0db589 => 'ΔΙΑΤΑΞΗ';

  @override
  String get legacyUi6e6a6f2086 => 'Άλλο';

  @override
  String get legacyUi4bed336194 => 'ΕΞΟΔΟΣ';

  @override
  String get legacyUi9e339da256 => 'Επιτρέπεται η υπερβολική ταχύτητα';

  @override
  String get legacyUi0efc2e6be4 => 'ΕΠΙΣΚΕΨΗ';

  @override
  String get legacyUi3e90e4cbf4 => 'ιδιοκτησίας';

  @override
  String get legacyUi07afcc61d8 => 'Τύπος πακέτου';

  @override
  String get legacyUif92c24e8df => 'Πάρκο';

  @override
  String get legacyUi07ba1bef85 => 'Παρτίδες';

  @override
  String get legacyUi8be3c943b1 => 'Κωδικός πρόσβασης';

  @override
  String get legacyUi408255ed02 => 'Λογαριασμός (προαιρετικό)';

  @override
  String get legacyUi092a16e7af => 'Αλλαγή κωδικού πρόσβασης';

  @override
  String get legacyUi47fa528931 => 'Το password άλλαξε.';

  @override
  String get legacyUi3efdbb2011 => 'Κωδικός πρόσβασης ενημερώθηκε!';

  @override
  String get legacyUi8ac0c75d5e =>
      'Πατήστε το πλήρες σύνδεσμο επαναφοράς ή το token από το email σας. Οι σύνδεσμοι επαναφοράς είναι εφάπαξ και λήγουν αυτόματα.';

  @override
  String get legacyUi5616b61bb7 => 'ΠΕΡΙΒΑΛΛΟΝ JSON';

  @override
  String get legacyUif8c3596eab =>
      'Το Payload πρέπει να είναι έγκυρο JSON αντικείμενα.';

  @override
  String get legacyUi23b35c414a => 'Τρόπος πληρωμής';

  @override
  String get legacyUi670d2a76c7 => 'Τρόπος πληρωμής *';

  @override
  String get legacyUi662210d869 => 'Τρόπος πληρωμής Breakdown';

  @override
  String get legacyUia629fd8a2e => 'Τύπος πληρωμής';

  @override
  String get legacyUi43f8c9c90f =>
      'Η δραστηριότητα πληρωμής θα εμφανιστεί εδώ.';

  @override
  String get legacyUi8fbf2ec0dd => 'Τρόπος πληρωμής';

  @override
  String get legacyUi653c04fc42 =>
      'Η κατανομή της μεθόδου πληρωμής δεν είναι διαθέσιμη για αυτή την περιοχή.';

  @override
  String get legacyUidbc3c0ca72 => 'Καταγεγραμμένη πληρωμή';

  @override
  String get legacyUi197b45d161 => 'Αναφορά πληρωμής';

  @override
  String get legacyUi96f608c16c => 'Σε εκκρεμότητα';

  @override
  String get legacyUid1240d2832 => 'Αποτυχημένη / Failed';

  @override
  String get legacyUi9126c119ae => 'Αναμονή πληρωμών';

  @override
  String get legacyUib4ebfb2f75 => 'Αναμενόμενες πληρωμές';

  @override
  String get legacyUi167a47ff3e => 'Εκτελέστηκε από';

  @override
  String get legacyUi1785713451 => 'ΑΔΕΙΑΣ';

  @override
  String get legacyUid06d555709 => 'ΑΔΕΙΑ';

  @override
  String get legacyUi1e99c04657 => 'Ενημερωμένες άδειες';

  @override
  String get legacyUi0219adf447 => 'Προσωπικά στοιχεία και διεύθυνση';

  @override
  String get legacyUib1b9e59387 => 'Προσωπικές πληροφορίες';

  @override
  String get legacyUi77064d5265 => 'Τηλέφωνο';

  @override
  String get legacyUi26730cddc4 => 'Πιτσιρίκια CSV';

  @override
  String get legacyUif2c5ca7b8c => 'Ταχυδρομικός κώδικας';

  @override
  String get legacyUifd25c49d56 => 'Ταχυδρομικός κώδικας (optional)';

  @override
  String get legacyUiae2f98a099 => 'ΣΧΕΔΙΟ';

  @override
  String get legacyUiec0632cbbf => 'Ονομασία ΣΧΕΔΙΟΥ';

  @override
  String get legacyUi2b366a2f95 => 'Σχέδιο Τιμή';

  @override
  String get legacyUi7f97f6a268 => 'Σχεδιασμένο και επιλεγμένο';

  @override
  String get legacyUi2db331cefa => 'ΠΛΗΡΩΜΑ';

  @override
  String get legacyUi7d86677521 => 'Πληρωμή αριθμού';

  @override
  String get legacyUia6b7aa4d9c => 'Αριθμός Πλατφόρμας (προαιρετικό)';

  @override
  String get legacyUif2ce282e2d => 'Πληρωμή αριθμού';

  @override
  String get legacyUi09d9c23846 => 'Αριθμός Πλατφόρμας (προαιρετικός)';

  @override
  String get legacyUi123a7f2fcc => 'Πλατφόρμα';

  @override
  String get legacyUi16596c477e =>
      'Συμπεριφορά πλατφόρμας, εγγραφή, γεωκωδικοποίηση και διατήρηση.';

  @override
  String get legacyUid095e279b3 =>
      'Παρακαλούμε διορθώστε τα επισημασμένα πεδία πριν συνεχίσετε.';

  @override
  String get legacyUi51668149ea => 'Παρακαλούμε επιλέξτε έναν διαχειριστή.';

  @override
  String get legacyUife035157cd => 'Πορτ';

  @override
  String get legacyUi16c2eb4dbb => 'Λιμάνι';

  @override
  String get legacyUib629d4165b => 'Κωδικός ZIP / Postal Code';

  @override
  String get legacyUib86b6a2b3b => 'Ταχυδρομικός Κώδικας (προαιρετικός)';

  @override
  String get legacyUi90eceb016c => 'Προκαταρκτικό';

  @override
  String get legacyUif1fbb2b43d => 'Προβλέψεις';

  @override
  String get legacyUiba3e0b4a86 => 'Προηγούμενο άρθροΕνημέρωση';

  @override
  String get legacyUi81f547195b => 'Προηγούμενη σελίδα';

  @override
  String get legacyUi3e8248e32e => 'Τιμή';

  @override
  String get legacyUi15ac0c0a27 => 'Σχέδιο τιμών';

  @override
  String get legacyUid3dcce7d10 => 'Κύρια χρώματα';

  @override
  String get legacyUi170f443f36 => 'Πρωταρχικός χρήστης';

  @override
  String get legacyUia1055f11a9 => 'Κύρια χρώματα';

  @override
  String get legacyUic1ee865b42 => 'Κύρια χρώμα (hex)';

  @override
  String get legacyUi0554f68465 => 'Πρωταρχικός χρήστης';

  @override
  String get legacyUi1e5947a051 =>
      'Απαιτούνται ο κύριος χρήστης, η συσκευή, ο τύπος του οχήματος και το σχέδιο τιμολόγησης.';

  @override
  String get legacyUi886cbff9d9 => 'Προτεραιότητα';

  @override
  String get legacyUi7e7302bb73 => 'Το προφίλ δεν έχει φορτωθεί ακόμα.';

  @override
  String get legacyUi5049e8f42b => 'Ενημερωμένη φωτογραφία προφίλ';

  @override
  String get legacyUi49ba5b4d7b => 'Προφίλ μη διαθέσιμα';

  @override
  String get legacyUibcf7629607 => 'Προφίλ ενημερώθηκε.';

  @override
  String get legacyUibda244507b =>
      'Οι αλλαγές στο προφίλ, την εταιρεία ή τη διαμόρφωση θα εμφανιστούν εδώ.';

  @override
  String get legacyUi204be1a53a => 'Προγραμματισμένο';

  @override
  String get legacyUi5c620cdb78 => 'Δοκιμαστικός τύπος';

  @override
  String get legacyUi1ed77c3f7f => 'Πρωτόκολλο';

  @override
  String get legacyUi7ceee3f361 => 'Προμηθευτής';

  @override
  String get legacyUi767359109d => 'ΠΡΟΜΗΘΕΥΤΙΚΟ REF';

  @override
  String get legacyUi8d80f9c731 => 'Η κάλυψη του παρόχου λήγει';

  @override
  String get legacyUi8a87202949 => 'Το URL δεν είναι διαθέσιμο.';

  @override
  String get legacyUi411c13db3b =>
      'Δημόσια υπογραφή και καλωσορίσεις πιστώσεων.';

  @override
  String get legacyUicf0a64d03d =>
      'Τραβήξτε για να ανανεώσετε και προσπαθήστε να φορτώσετε ξανά το προφίλ σας.';

  @override
  String get legacyUic8f58b21ae =>
      'Τραβήξτε για να ανανεώσετε ή προσθέστε ένα νέο οδηγό.';

  @override
  String get legacyUi011bc421c2 =>
      'Τραβήξτε για να ανανεώσετε ή δημιουργήστε ένα νέο υπο-χρήστη.';

  @override
  String get legacyUi6a599877d7 => 'Κεφαλονιά';

  @override
  String get legacyUia16c5bbe4b => 'Ραντεβού';

  @override
  String get legacyUida433cd41e => 'ΡΑΥ';

  @override
  String get legacyUice09c15f57 => 'Ραβίτ πακέτο';

  @override
  String get legacyUia3ccb33027 => 'Ρατσόπασι';

  @override
  String get legacyUi2af51c3e17 => 'Επαναφορά του κωδικού πρόσβασης';

  @override
  String get legacyUi852b438f91 => 'Διαβάστε';

  @override
  String get legacyUid14d593883 => 'Διαβάστε όλα';

  @override
  String get legacyUi00db810078 => 'Λόγοι για προσαρμογή';

  @override
  String get legacyUid4835a2d13 =>
      'Λόγος για την υπερβολή του ποσού (5-500 χαρακτήρες)';

  @override
  String get legacyUi03c3ccd3ff => 'Πρόσφατες προειδοποιήσεις';

  @override
  String get legacyUi3abf211c93 => 'Πρόσφατες πληρωμές';

  @override
  String get legacyUi93c62de33f => 'Πρόσφατοι χρήστες';

  @override
  String get legacyUi6b33999078 => 'Πρόσφατα οχήματα';

  @override
  String get legacyUi790a1b9e7b =>
      'Η πρόσφατη δραστηριότητα θα εμφανιστεί εδώ μόλις το backend την επιστρέψει.';

  @override
  String get legacyUic1541851a1 => 'Πρόσφατες δραστηριότητες υπηρεσιών';

  @override
  String get legacyUi204110a010 =>
      'Οι πρόσφατοι χρήστες θα εμφανίζονται εδώ όταν επιστρέψει η επισκόπηση του πίνακα παρακολούθησης.';

  @override
  String get legacyUida67fde0f7 => 'Πρόσφατα';

  @override
  String get legacyUi7df7c0bb40 => 'Αποδέκτες email';

  @override
  String get legacyUi8ee92c936a => 'Χρήστης / User';

  @override
  String get legacyUi6577ced3c0 => 'Ρεκόρ πληρωμής';

  @override
  String get legacyUib19313692e => 'Καταγράφηκε από';

  @override
  String get legacyUi471b94d402 => 'Επανάληψη';

  @override
  String get legacyUidb1c784524 => 'Αναφορά';

  @override
  String get legacyUic9dc8442d5 => 'Αναφορά (optional)';

  @override
  String get legacyUie3039b8476 => 'Αναφορά (optional)';

  @override
  String get legacyUid8b2ee1dcd => 'Μέγιστο μήκος αναφοράς 200';

  @override
  String get legacyUi7a8e2a362c =>
      'Η αναφορά πρέπει να είναι 100 χαρακτήρες ή λιγότερο.';

  @override
  String get legacyUi483e715402 => 'Ανανεωμένοι διαχειριστές';

  @override
  String get legacyUif2b5787c06 => 'Ανανέωση Πίνακας ελέγχου';

  @override
  String get legacyUie75f05fced => 'Αναζωογονητικοί οδηγοί';

  @override
  String get legacyUiebbc55f9ce => 'Αναζωογονητική Ιστορία';

  @override
  String get legacyUid0512701b2 => 'Αναζωογονητική απογραφή';

  @override
  String get legacyUif6cf59106a => 'Αναζωογονητικά μηνύματα';

  @override
  String get legacyUid7cb2b4eea => 'Εναλλακτικές επιλογές αναφοράς';

  @override
  String get legacyUi323540a087 => 'Ρεφλεξοποίηση ρυθμίσεων';

  @override
  String get legacyUiade15a52e2 => 'Αναζωογονητική κατάσταση';

  @override
  String get legacyUie4d3b8b5ff => 'Αναζωογονητική ομάδα';

  @override
  String get legacyUi12f92ceb6e => 'Ανανεωμένα εισιτήρια';

  @override
  String get legacyUi3367ca735f => 'Αναζωογονητικές συναλλαγές';

  @override
  String get legacyUi892f6f322d => 'Αναζωογονητικοί χρήστες';

  @override
  String get legacyUidf50facb6a => 'Αναζωογονητικά οχήματα';

  @override
  String get legacyUid42d9c1932 => 'Ανανεώστε το widget';

  @override
  String get legacyUia844fcf834 => 'καταχωρηθεί';

  @override
  String get legacyUi9aba73febb => 'ΕΓΓΡΑΦΗΜΕΝΟ ΤΕΤΟΚΙΝΟ 10';

  @override
  String get legacyUic498221a5a => 'Ημερομηνία εγγραφής';

  @override
  String get legacyUi20e264f6a1 => 'Σχετικό στάδιο';

  @override
  String get legacyUi62d14389b3 => 'Επαναφορτίστε τύπους εγγράφων';

  @override
  String get legacyUia2653dac4a => 'Σημείωση';

  @override
  String get legacyUie963907dac => 'Αφαίρεση';

  @override
  String get legacyUi0fcc6594fc => 'Αφαιρέστε το προσάρτημα';

  @override
  String get legacyUi48666118ca => 'Αφαιρέστε το Metadata Row';

  @override
  String get legacyUif96ba1e583 =>
      'Να αφαιρέσετε την ανάθεση του οχήματος από αυτόν τον οδηγό;';

  @override
  String get legacyUi0165f7088a => 'Ανανεωμένη';

  @override
  String get legacyUib219a06163 => 'Ανανεωμένο όχημα';

  @override
  String get legacyUi4913250b6c => 'Ετήσια ανανέωση της κάλυψης';

  @override
  String get legacyUif192fe3e94 => 'Ανανεωμένη ετήσια κάλυψη.';

  @override
  String get legacyUi1cce449350 => 'Ανανεώστε μέχρι και 100 οχήματα ταυτόχρονα';

  @override
  String get legacyUi714c2b126f =>
      'Ανανεώστε μέχρι και 100 οχήματα ταυτόχρονα.';

  @override
  String get legacyUibb47b991fe => 'Αίτηση ανανέωσης';

  @override
  String get legacyUiac2377c0dd => 'Επαναλαμβάνουμε ταχύτητα';

  @override
  String get legacyUi5cc45fda55 =>
      'Οι απαντήσεις θα εμφανιστούν εδώ μόλις ξεκινήσει η συνομιλία.';

  @override
  String get legacyUid7a41420c8 =>
      'Οι απαντήσεις θα εμφανιστούν εδώ μόλις ξεκινήσει η συζήτηση εισιτηρίων.';

  @override
  String get legacyUi1f21d9edca => 'Η απάντηση είναι πολύ μεγάλη.';

  @override
  String get legacyUi4c7c79f6a9 => 'Απάντηση στο μήνυμα απαιτείται.';

  @override
  String get legacyUic9e8dd4159 => 'Η απάντηση στάλθηκε με επιτυχία.';

  @override
  String get legacyUi5ce1bacd48 => 'Απάντηση Στέλνει';

  @override
  String get legacyUi49072e5767 => 'Απαντήσεις (Επιλογή )';

  @override
  String get legacyUi6e2c712363 => 'Θέμα έκθεσης';

  @override
  String get legacyUi0ca4fce136 => 'ΕΙΔΗΣΕΙΣ ΤΥΠΟΥ';

  @override
  String get legacyUi4857497af3 => 'Ζητήστε νέο σύνδεσμο επαναφοράς';

  @override
  String get legacyUida30a140cc => 'Ζητάτε ανανέωση οχήματος;';

  @override
  String get legacyUic26bf60fed => 'Ζητείται';

  @override
  String get legacyUi1d3cb8a962 => 'Κωδικός Αναδρομίας';

  @override
  String get legacyUi56553100b0 => 'Επαναφορά φίλτρων';

  @override
  String get legacyUibb02ea158c => 'Επαναφορά συνδέσμου ή token';

  @override
  String get legacyUi3ddc852b26 => 'Επαναφορά Βόρειος';

  @override
  String get legacyUi5c4bc97ee5 => 'Επαναφορά κωδικού';

  @override
  String get legacyUi4f21821190 => 'Απάντησε';

  @override
  String get legacyUi966ea65ee9 => 'Απάντηση Hex';

  @override
  String get legacyUi3585d7553d => 'Εστιατόριο';

  @override
  String get legacyUiab6d02bfbb => 'Περιορισμένο από το διαχειριστή σας';

  @override
  String get legacyUic7199d9e95 => 'Κρατήστε';

  @override
  String get legacyUi9393bfa8e2 => 'Περίοδος κράτησης';

  @override
  String get legacyUibf1c27deea => 'Επαναφορτισμός φορτωμένων νομισμάτων';

  @override
  String get legacyUi2e84dd3c7d => 'Ρεκόρ εγγραφής';

  @override
  String get legacyUic507a566fc => 'Αντίστροφη γεωκωδικοποίηση ακρίβειας';

  @override
  String get legacyUi7148d08646 => 'Ρίππο';

  @override
  String get legacyUic3f104d136 => 'Ρόλο';

  @override
  String get legacyUib1b392607d => 'τρέχει';

  @override
  String get legacyUi26c35575bf => 'Σαντορικός αισθητήρας';

  @override
  String get legacyUiba51f0a9fa => 'Εκτελέστε μια αναζήτηση ιστορίας';

  @override
  String get legacyUia84c30c93c => 'Περπατήστε καθαρισμός';

  @override
  String get legacyUibd4e4bc9f2 => 'Αριθμός SIM';

  @override
  String get legacyUi135447fb8f => 'SIM Μόνο';

  @override
  String get legacyUi3454bbef7f => 'Πάροχος SIM';

  @override
  String get legacyUi0366e95ddf => 'SIM Προμηθευτής (προαιρετικό)';

  @override
  String get legacyUi4636ab9e9a => 'SIM Ενημερωμένη έκδοση.';

  @override
  String get legacyUi12897d0b88 => 'SIM Στάση';

  @override
  String get legacyUi1f4f5e7e3c => 'SMTP Λογαριασμός login.';

  @override
  String get legacyUi7d08205aa6 => 'SMTP Σωτηρία';

  @override
  String get legacyUia70c3bcf1d => 'San Francisco';

  @override
  String get legacyUi340bbc7875 => 'Δορυφόροι';

  @override
  String get legacyUidb95397447 => 'Κρατήστε το .km';

  @override
  String get legacyUifa2984b367 => 'Αποθήκευση αλλαγών';

  @override
  String get legacyUi78fe0922d6 => 'Σώστε την εταιρεία';

  @override
  String get legacyUic6606cd51c => 'Σώστε το Config';

  @override
  String get legacyUi909bf3e807 => 'Σώστε το προφίλ';

  @override
  String get legacyUif2f3d66a79 => 'Σχολείο';

  @override
  String get legacyUid09c8bca28 => 'Αναζήτηση SIM αριθμός…';

  @override
  String get legacyUiabddbf1811 => 'Αναζήτηση δραστηριοτήτων Λογισμικό…';

  @override
  String get legacyUi9a99566535 => 'Αναζήτηση δραστηριοτήτων…';

  @override
  String get legacyUi1321daf435 => 'Αναζήτηση για τους επιλεγμένους οδηγούς';

  @override
  String get legacyUie6ac2b6800 => 'Αναζήτηση αναγνωρισμένων οχημάτων';

  @override
  String get legacyUi3a97577679 => 'Αναζήτηση διαθέσιμων οδηγών';

  @override
  String get legacyUiacd1382ab4 => 'Αναζήτηση διαθέσιμων οχημάτων';

  @override
  String get legacyUi03ef7546a9 => 'Αναζήτηση by IMEI…';

  @override
  String get legacyUia8854d5f97 => 'Αναζήτηση με κώδικα…';

  @override
  String get legacyUi411482b8e7 =>
      'Αναζήτηση ανά ημερομηνία, δραστηριότητα, πιστωτικές μονάδες, όχημα…';

  @override
  String get legacyUi28abc0313d => 'Αναζήτηση με το όνομα';

  @override
  String get legacyUi28f3d064ea => 'Αναζήτηση με όνομα ή κατηγορία';

  @override
  String get legacyUi4120e178da => 'Αναζήτηση με όνομα ή πλατφόρμα…';

  @override
  String get legacyUibb6cfd804d => 'Αναζήτηση με όνομα, email…';

  @override
  String get legacyUi1c1d641fe8 => 'Αναζήτηση με όνομα, πλάκα, IMEI ή VIN';

  @override
  String get legacyUife32b8f32a => 'Αναζήτηση με όνομα, πλατφόρμα, IMEI…';

  @override
  String get legacyUibdc6551409 => 'Αναζήτηση με όνομα, πλάκα, VIN, IMEI, SIM…';

  @override
  String get legacyUiba20cfd893 => 'Αναζήτηση από αναφορά ή admin…';

  @override
  String get legacyUi45b6baaad3 => 'Αναζητώντας ημερήσιες καταγραφές…';

  @override
  String get legacyUie43926680a => 'Αναζήτηση συσκευών Logs';

  @override
  String get legacyUi26eb1d222b => 'Αναζήτηση τύπου συσκευής…';

  @override
  String get legacyUi98110e65a0 => 'Αναζήτηση φορτωμένων logs';

  @override
  String get legacyUi48225af1f4 => 'Αναζήτηση Λογισμικού';

  @override
  String get legacyUi20f28ed35b => 'Αναζήτηση ονόματος, IMEI, SIM, τύπος';

  @override
  String get legacyUic60723c651 => 'Αναζήτηση ονόματος, πλάτης ή IMEI';

  @override
  String get legacyUi3dadc5cddf =>
      'Αναζήτηση όνομα, όνομα χρήστη, email, κινητό τηλέφωνο, όχημα, πλατφόρμα…';

  @override
  String get legacyUi0417c5f97b =>
      'Αναζήτηση όνομα χρήστη, email, κινητό τηλέφωνο…';

  @override
  String get legacyUi5196e5c8da => 'Αναζήτηση θέσης ή διεύθυνσης…';

  @override
  String get legacyUic3290fb221 => 'Αναζήτηση θέσης…';

  @override
  String get legacyUi60c8ce351b => 'Αναζήτηση σχέδια, νόμισμα, διάρκεια, τιμή…';

  @override
  String get legacyUie5483c71e7 => 'Αναζήτηση παρόχου…';

  @override
  String get legacyUi98e27d7b41 =>
      'Αναζήτηση αναφοράς, προμηθευτή, αντισυμβαλλόμενου…';

  @override
  String get legacyUidd77f6ecc1 =>
      'Αναζήτηση αναφοράς, προμηθευτή, χρήστη, οχήματος';

  @override
  String get legacyUi0066a752cb => 'Αναζήτηση διαδρομών με όνομα';

  @override
  String get legacyUi502e6eaf2c => 'Αναζήτηση Αισθητήρες';

  @override
  String get legacyUi0cfffb61af => 'Αναζήτηση Αισθητήρες…';

  @override
  String get legacyUi233ad2b14f => 'Αναζήτηση θέματος, αριθμού, κατάστασης';

  @override
  String get legacyUid320d41a03 => 'Αναζήτηση εισιτηρίων';

  @override
  String get legacyUi65da39d5f0 => 'Αναζήτηση συναλλαγών…';

  @override
  String get legacyUi25dfae4e3a => 'Αναζήτηση trips';

  @override
  String get legacyUida80ead473 => 'Αναζήτηση μη συνδεδεμένων χρηστών…';

  @override
  String get legacyUie5b2404515 => 'Αναζήτηση χρηστών, οχημάτων…';

  @override
  String get legacyUi8cdc4c0930 => 'Αναζήτηση Users…';

  @override
  String get legacyUi2e4b72c10c => 'Αναζήτηση οχήματος';

  @override
  String get legacyUi1bd54471c2 => 'Αναζήτηση αυτοκινήτων εκδηλώσεις…';

  @override
  String get legacyUiba537c59ae =>
      'Αναζήτηση οχήματος, δίσκος, VIN, IMEI, SIM, χρήστης…';

  @override
  String get legacyUi4a54a9e6db =>
      'Αναζήτηση οχήματος, πλακέτα, VIN, IMEI, SIM…';

  @override
  String get legacyUi5780b5d6bf => 'Αναζήτηση Οχήματα';

  @override
  String get legacyUi50efae1b5f =>
      'Αναζήτηση οχημάτων με όνομα, πλάκα, σχέδιο…';

  @override
  String get legacyUib09b43245d => 'Αναζήτηση Οχήματα…';

  @override
  String get legacyUif54fbca187 => 'Αναζήτηση…';

  @override
  String get legacyUifaaee5e23e => 'Επιλέξτε SIM';

  @override
  String get legacyUi69cc521201 => 'Επιλέξτε μια χώρα';

  @override
  String get legacyUi400a58f1cc =>
      'Επιλέξτε μια περιοχή για να φορτώσετε το ιστορικό.';

  @override
  String get legacyUie216b735f0 => 'Επιλέξτε πρώτα έναν χρήστη.';

  @override
  String get legacyUie965317576 => 'Επιλέξτε πρώτα ένα όχημα.';

  @override
  String get legacyUia72bd23c12 =>
      'Επιλέξτε ένα όχημα, στάση κατώτατο όριο και χρονική περιοχή ημερομηνίας.';

  @override
  String get legacyUi29c9360313 => 'Επιλέξτε διαχειριστή';

  @override
  String get legacyUi8a152d2c3f => 'Επιλέξτε τουλάχιστον ένα ανανεώσιμο όχημα';

  @override
  String get legacyUi5573da8514 => 'Επιλέξτε τουλάχιστον one Όχημα';

  @override
  String get legacyUi42303635fc => 'Επιλέξτε Πόλη';

  @override
  String get legacyUi9915f6e5c2 => 'Επιλέξτε χρώμα';

  @override
  String get legacyUia96ce92893 => 'Επιλέξτε το template';

  @override
  String get legacyUi59ee76bad1 => 'Επιλέξτε Χώρα';

  @override
  String get legacyUi74c388ab91 => 'Επιλέξτε χρονική περιοχή ημερομηνίας';

  @override
  String get legacyUi46bfa11b12 => 'Επιλέξτε Τύπος συσκευής';

  @override
  String get legacyUidba2e6bd04 => 'Επιλογή τύπου εγγράφου';

  @override
  String get legacyUi386f8ba9d0 => 'Επιλέξτε τον κύριο χρήστη';

  @override
  String get legacyUic7a9e8ea6a => 'Επιλογή προμηθευτή';

  @override
  String get legacyUib350802ae1 => 'Επιλέξτε Περιφέρεια';

  @override
  String get legacyUi905d012288 => 'Επιλέξτε Τύπος';

  @override
  String get legacyUib8a1d9de7d => 'Επιλέξτε χρήστη';

  @override
  String get legacyUie574e3a29d =>
      'Επιλέξτε οχήματα με το ίδιο νόμισμα του προγράμματος';

  @override
  String get legacyUi07f0f61db9 => 'Το επιλεγμένο αρχείο είναι άδειο.';

  @override
  String get legacyUi9bc2575c39 => 'Αποστολή';

  @override
  String get legacyUi0ad7c21624 => 'Στείλτε εντολή';

  @override
  String get legacyUi9b48248439 =>
      'Στείλτε μια εντολή για να δείτε την ιστορία.';

  @override
  String get legacyUi724aa54b02 => 'Να στείλουμε εντολές στο όχημα;';

  @override
  String get legacyUic70a890d14 => 'Στείλτε μήνυμα';

  @override
  String get legacyUia89d641794 => 'Στείλτε αίτηση';

  @override
  String get legacyUib8ec554332 => 'Στείλτε το link';

  @override
  String get legacyUi1aba33d6c2 => 'Στείλτε το τεστ';

  @override
  String get legacyUifc552c754d => 'Στείλτε μας το email δοκιμής';

  @override
  String get legacyUi17b874d289 => 'Στέλνει';

  @override
  String get legacyUi679e8f61b9 => 'ΑΠΟΣΤΟΛΗ ΟΝΟΜΑ';

  @override
  String get legacyUi73dcba5635 => 'Ιστορία του αισθητήρα';

  @override
  String get legacyUia14460cfb3 => 'Ιστορικό αισθητήρα';

  @override
  String get legacyUia9bc44292f => 'Δράση αισθητήρων';

  @override
  String get legacyUi18d80b838f => 'Σαντορικός διακόπτης';

  @override
  String get legacyUi711bf35988 => 'Αισθητήρες';

  @override
  String get legacyUi48380dd0e2 => 'Ανεπιθύμητοι αισθητήρες';

  @override
  String get legacyUi35f49dcfbf => 'ΣΕΝΤ';

  @override
  String get legacyUi2d7bb03171 =>
      'Οι εντολές αποστολής και οι απαντήσεις συσκευής εμφανίζονται εδώ.';

  @override
  String get legacyUi1d5d1effa9 => 'Σερβίρ URL';

  @override
  String get legacyUif85e6f1bdc => 'Επαγγελματικό uptime';

  @override
  String get legacyUi10802e852c => 'Διακομιστής Ώρα';

  @override
  String get legacyUi7ef53dd844 =>
      'Η λήξη της υπηρεσίας πρέπει να ακολουθείται από την εγγραφή.';

  @override
  String get legacyUi2ad34ef4cf => 'Σχέδιο υπηρεσίας';

  @override
  String get legacyUi2bacd5f581 => 'Ξεκινάει η υπηρεσία';

  @override
  String get legacyUiaa02a8d843 => 'Ώρες μηχανών';

  @override
  String get legacyUi837c0d47b5 => 'Σχετικά με το Odometer';

  @override
  String get legacyUiaef97bb06a => 'Σωτηρία Συσκευών';

  @override
  String get legacyUi96a0dc481b => 'Ψώνια';

  @override
  String get legacyUi5e65ca08ed => 'Σύντομος τίτλος';

  @override
  String get legacyUi4c742d5133 => 'Εμφάνιση Geofence';

  @override
  String get legacyUi5abbf34ba3 => 'Εμφάνιση Ιστορίας';

  @override
  String get legacyUi8268618610 =>
      'Εμφάνιση κινούμενων παλμών γύρω από τρέχοντα οχήματα';

  @override
  String get legacyUi25911d48e0 => 'Εμφάνιση Περισσότερα';

  @override
  String get legacyUi50b47f1483 =>
      'Εμφάνιση σημείων σηματοδότησης ενδιαφέροντος';

  @override
  String get legacyUib7f93469b9 => 'Εμφάνιση του Trail';

  @override
  String get legacyUi510904927e =>
      'Εμφάνιση του ονόματος του οχήματος δίπλα στο εικονίδιο στο χάρτη';

  @override
  String get legacyUi6e61e47d5c =>
      'Εμφανίζεται σε σκοτεινά υπόβαθρα. PNG, JPG, SVG και WEBP. Μαξ 5 MB.';

  @override
  String get legacyUi39e4052ecf =>
      'Εμφανίζεται σε φωτεινό φόντο. PNG, JPG, SVG και WEBP. Μαξ 5 MB.';

  @override
  String get legacyUi894bc414e6 => 'Υπογραφή';

  @override
  String get legacyUi69c2037890 => 'ΣΚΙΠ ΤΕΛΟΣ';

  @override
  String get legacyUia8522e4c9d => 'Ξεκινά το σκάφος';

  @override
  String get legacyUi33dcec9ce4 => 'Αργή';

  @override
  String get legacyUicf606d0913 => 'Αργότερα';

  @override
  String get legacyUi339c1ea94b => 'Κοινωνική Αριστερά';

  @override
  String get legacyUi3db7211438 => 'SIM κάρτες';

  @override
  String get legacyUi66758a74bc => 'Σκοτεινοί διαχειριστές';

  @override
  String get legacyUi3655295cb4 => 'Μαύρες συσκευές';

  @override
  String get legacyUi3a21e72182 => 'Μαύροι οδηγοί';

  @override
  String get legacyUi1e891a0102 => 'Μαύρη ομάδα';

  @override
  String get legacyUi6d1ba980e8 => 'Χρησιμοποιούν οι';

  @override
  String get legacyUi2512bda9e7 => 'Μαύρα οχήματα';

  @override
  String get legacyUi6da13addb0 => 'πηγή';

  @override
  String get legacyUi6ace449732 => 'Νότια';

  @override
  String get legacyUi2d2cb022bc => 'Ταχύτητα';

  @override
  String get legacyUi8a14aeec13 => 'Πολλαπλασιαστής ταχύτητας';

  @override
  String get legacyUid6a0aaa660 => 'Ταχύτητα μεταβλητότητας';

  @override
  String get legacyUi09a7707087 => 'Ξεκινήστε με μη αυτόματο τρόπο';

  @override
  String get legacyUi7e244fee11 =>
      'Η ώρα έναρξης πρέπει να είναι πριν από την ώρα λήξης.';

  @override
  String get legacyUia725020675 => 'Περιφέρεια';

  @override
  String get legacyUi4e5c9805af => 'Περιφέρεια (optional)';

  @override
  String get legacyUic01247416e => 'Περιφέρεια είναι υποχρεωτικό';

  @override
  String get legacyUiedde30a0b6 => 'Κατάσταση ';

  @override
  String get legacyUia0539c7e7a =>
      'Η κατανομή κατάστασης δεν είναι διαθέσιμη για αυτή την περιοχή.';

  @override
  String get legacyUie4fe064446 => 'Σταματήστε τα λεπτά';

  @override
  String get legacyUif32715a2f1 => 'Σημειώσεις σταματήσεων';

  @override
  String get legacyUi5ca845e914 => 'Οδός, κτίριο, περιοχή…';

  @override
  String get legacyUi4d08ec5874 => 'Στρατιώτης';

  @override
  String get legacyUi8de713bd12 => 'κάτω από χρήστες';

  @override
  String get legacyUi97a0373212 => 'Δημιουργία χρήστη από τον χρήστη.';

  @override
  String get legacyUi5cae4f427b => 'Υποχρηστών διαγράφεται.';

  @override
  String get legacyUi2cc74ff5c3 => 'Υπο ονομα χρηστών';

  @override
  String get legacyUie44d50f72d => 'Ενημερωθείτε από τον χρήστη.';

  @override
  String get legacyUibd3159ff21 => 'Το θέμα απαιτείται.';

  @override
  String get legacyUi6844979e4f =>
      'Το θέμα πρέπει να περιέχει τουλάχιστον ένα γράμμα ή έναν αριθμό.';

  @override
  String get legacyUid6981f7476 => 'Υπογραφή';

  @override
  String get legacyUia547aab586 => 'Εγγραφείτε στο email updates';

  @override
  String get legacyUid7932a2917 => 'Επιτυχές';

  @override
  String get legacyUib879505819 => 'Υποστήριξη εισιτηρίων';

  @override
  String get legacyUi848eed0fbd => 'Tags';

  @override
  String get legacyUi8c7e01ee22 => 'Tags (comma χωρισμένη )';

  @override
  String get legacyUi1df356a49e =>
      'Πατήστε το χάρτη ή εισάγετε τις συντεταγμένες για να τοποθετήσετε το POI.';

  @override
  String get legacyUi61ad50a9b9 => 'Στόχος';

  @override
  String get legacyUi78560d88ef => 'Η ομάδα ενεργοποιήθηκε.';

  @override
  String get legacyUid8f82f6030 => 'Ομάδα Δραστηριότητας';

  @override
  String get legacyUi8aef227384 => 'Ομάδα απενεργοποιήθηκε';

  @override
  String get legacyUi72df525608 => 'Ομάδα δημιουργήθηκε από';

  @override
  String get legacyUi07fed9d9b3 => 'Το μέλος της ομάδας ενημερώνεται.';

  @override
  String get legacyUi0194c31b6d => 'Ενημερωμένες άδειες ομάδας';

  @override
  String get legacyUi6730423d83 => 'Τηλεμετρική λεπτομέρεια';

  @override
  String get legacyUieef4095d19 => 'Τηλεμετρική Λογισμικό';

  @override
  String get legacyUif8d42e6122 => 'Τηλεμετρία ημερομηνίας';

  @override
  String get legacyUi3ec1ae061c => 'Ναός';

  @override
  String get legacyUi7200f86ae5 => 'Δοκιμή κινητού push';

  @override
  String get legacyUi8b9bbdf230 => 'Δοκιμή Push';

  @override
  String get legacyUi8135cd8fa3 =>
      'Ο πελάτης μπορεί να δημιουργήσει ένα νέο αίτημα. Δεν παρατείνεται η υπηρεσία οχημάτων.';

  @override
  String get legacyUidc46c2859b => 'Ο σύνδεσμος λήγει αυτόματα.';

  @override
  String get legacyUic77eaa41ef =>
      'Ο οργανισμός αυτός ο διαχειριστής διαχειρίζεται μέσα σε OpenVTS.';

  @override
  String get legacyUi461197e42e =>
      'Ο οργανισμός στον οποίο ανήκει ο χρήστης αυτός είναι εντός OpenVTS.';

  @override
  String get legacyUia491398fbb =>
      'Η απάντηση συνοπτικής επισκόπησης δεν περιλαμβάνει ακόμη σημεία γραφήματος.';

  @override
  String get legacyUi214cddfadb =>
      'Η απάντηση συνολικής επισκόπησης δεν περιλαμβάνει ακόμη τα πρόσφατα οχήματα.';

  @override
  String get legacyUi9e4a7b1c4c =>
      'Ο κατάλογος άδειας δεν είναι διαθέσιμος. Ο εκδότης είναι ανάπηρος.';

  @override
  String get legacyUiac4a475bbb =>
      'Ο διακομιστής επέστρεψε έναν μη υποστηριζόμενο κατάλογο δικαιωμάτων. Ο εκδότης είναι ανάπηρος.';

  @override
  String get legacyUi8895c1d4b6 =>
      'Η αποστολή ολοκληρώθηκε, αλλά η νέα φωτογραφία προφίλ δεν επιστρέφεται από τον διακομιστή.';

  @override
  String get legacyUidbc2f6bd85 =>
      'Δεν υπάρχουν διαθέσιμες προειδοποιήσεις αυτή τη στιγμή.';

  @override
  String get legacyUi9b519b14b9 => 'Δεν υπάρχουν εκδηλώσεις για αυτή την ημέρα';

  @override
  String get legacyUi354cfe028c =>
      'Αυτές οι αλλαγές παρέχουν παγκόσμια πρόσβαση ή διαγράφουν την πρόσβαση. Να τα εφαρμόσετε σε αυτό το μέλος της ομάδας;';

  @override
  String get legacyUi0f6cc3a89c => 'Αυτό το μήνα';

  @override
  String get legacyUi77528c94d9 => 'Φέτος';

  @override
  String get legacyUi951f495b34 => 'Αυτή η δράση δεν μπορεί να ανακληθεί.';

  @override
  String get legacyUi9b646010b8 => 'Αυτός ο τύπος αρχείου δεν επιτρέπεται.';

  @override
  String get legacyUi1b4785331d => 'Αυτό το μήνα';

  @override
  String get legacyUi0e606e3993 =>
      'Αυτό το αποθηκευμένο dashboard δεν έχει ακόμη widgets.';

  @override
  String get legacyUi1e191e95f4 => 'Το εισιτήριο αυτό είναι κλειστό.';

  @override
  String get legacyUi8866cb1e0a =>
      'Αυτό χρησιμοποιεί ένα λογαριασμό πίστωσης όταν το όχημα είναι επιλέξιμο.';

  @override
  String get legacyUi7b72883e07 => 'Αυτή την εβδομάδα';

  @override
  String get legacyUi261bd2f51b => 'Εισιτήρια συνομιλίας';

  @override
  String get legacyUie1b858991f => 'Εισιτήριο δημιουργήθηκε';

  @override
  String get legacyUi61322c9a86 => 'Λεπτομέρειες εισιτηρίων';

  @override
  String get legacyUif1e8e34245 => 'Δεν υπάρχουν διαθέσιμα στοιχεία εισιτηρίων';

  @override
  String get legacyUiaa27494c39 => 'Ενημερωμένη η κατάσταση των εισιτηρίων.';

  @override
  String get legacyUiedcd363083 => 'ΧΡΟΝΙΚΟ ΕΞΩ';

  @override
  String get legacyUi768e0c1c69 => 'Τίτλος';

  @override
  String get legacyUie39bf0152d => 'Σήμερα η απόσταση';

  @override
  String get legacyUif43482f042 => 'Σήμερα ο Άγγελος. Ώρες';

  @override
  String get legacyUi7adacb5405 => 'Κρατήστε το status';

  @override
  String get legacyUi6d91e0bb03 => 'Ανεκτικότητα';

  @override
  String get legacyUid1bbcb6c01 => 'Ανεκτικότητα (μέτρων)';

  @override
  String get legacyUi63cfb27f40 => 'Κορυφαίοι πελάτες';

  @override
  String get legacyUibc6debbc28 =>
      'Top Performance Αξιοποιώντας τα στοιχεία ενεργητικού';

  @override
  String get legacyUib25928c699 => 'Συνολικός';

  @override
  String get legacyUia672e7faed => 'Ολόκληρη η Αγγλία. Ώρες';

  @override
  String get legacyUie9511a6560 => 'Συνολικά παραλήψεις';

  @override
  String get legacyUia028fce203 => 'Συνολικοί χρήστες';

  @override
  String get legacyUi5bcce6c936 => 'Όλα Οχήματα';

  @override
  String get legacyUi7b777b27e0 => 'Συνολικές ώρες κινητήρα';

  @override
  String get legacyUi8578188376 => 'Συνολικός Λογιστής';

  @override
  String get legacyUi0538b10824 => 'Σύνδεσμος QR';

  @override
  String get legacyUi070fb0b6ea => 'Το link του track έχει διαγραφεί.';

  @override
  String get legacyUief1f899cb2 => 'Λεπτομέρειες συναλλαγών';

  @override
  String get legacyUi06d8ffe653 => 'ΔΙΑΦΟΡΑ ID';

  @override
  String get legacyUi105b1510d9 =>
      'Η δραστηριότητα συναλλαγών θα εμφανίζεται εδώ όταν είναι διαθέσιμη.';

  @override
  String get legacyUid016e453e5 => 'Λεπτομέρειες συναλλαγών';

  @override
  String get legacyUiab39260fea => 'Μεταβατικές';

  @override
  String get legacyUic10d76c9a4 => 'Μεταφορές';

  @override
  String get legacyUie82c27ca1d => 'Ακύρωση ταξιδιού';

  @override
  String get legacyUi4a9e77914e => 'Δοκιμάστε ένα διαφορετικό όνομα ή πιάτο.';

  @override
  String get legacyUi4e653834fa =>
      'Δοκιμάστε μια διαφορετική αναζήτηση ή φίλτρο.';

  @override
  String get legacyUi39d6420eaa => 'Δοκιμάστε μια διαφορετική λέξη αναζήτησης';

  @override
  String get legacyUi0ba628a33e => 'Δοκιμάστε μια διαφορετική λέξη αναζήτησης.';

  @override
  String get legacyUi10239b38b5 =>
      'Δοκιμάστε να προσαρμόσετε τα τρέχοντα φίλτρα ή το ερώτημα αναζήτησης.';

  @override
  String get legacyUi2253479cff => 'Προσπαθήστε να προσαρμόσετε τα φίλτρα σας.';

  @override
  String get legacyUie3f4c649b5 => 'Δοκιμάστε ένα άλλο όνομα ή αριθμό δίσκου.';

  @override
  String get legacyUi10f570e880 =>
      'Προσπαθήστε να αλλάξετε τα φίλτρα ή το ερώτημα αναζήτησης.';

  @override
  String get legacyUif28432df1f => 'Δοκιμάστε να αλλάξετε τα φίλτρα.';

  @override
  String get legacyUi3c86b09439 =>
      'Προσπαθήστε να αλλάξετε τα φίλτρα ή τις αναζητήσεις.';

  @override
  String get legacyUi0ba0bd18bf =>
      'Δοκιμάστε να καθαρίσετε τα φίλτρα αναζήτησης ή κατάστασης.';

  @override
  String get legacyUi7a2fe508f6 =>
      'Δοκιμάστε το αναψυκτικό. Εάν αυτό συνεχιστεί, ο λογαριασμός σας ενδέχεται να μην έχει προτιμήσεις ειδοποίησης ακόμα.';

  @override
  String get legacyUia0b470cb00 => 'Twitter / X';

  @override
  String get legacyUi8981df4d6a => 'Twitter/X';

  @override
  String get legacyUi3deb745651 => 'Τύπος';

  @override
  String get legacyUie298b0ec36 => 'Τύπος ';

  @override
  String get legacyUi4b3072dd4e => 'Τύπος εντολής payload';

  @override
  String get legacyUi5712bb4ea1 => 'Είδος Μανιταρίας';

  @override
  String get legacyUi968be8d576 =>
      'Δεν είναι δυνατή η αλλαγή του κωδικού πρόσβασης.';

  @override
  String get legacyUi1da33a6b30 => 'Δεν μπορεί να φορτώσει πόλεις.';

  @override
  String get legacyUia4c5468d38 =>
      'Δεν μπορώ να βρω λεπτομέρειες για την εταιρεία.';

  @override
  String get legacyUicbae41853b =>
      'Δεν είναι δυνατή η φόρτωση των επιλογών φόρμας.';

  @override
  String get legacyUid06763ac1a => 'Δεν μπορεί να φορτώσει κράτη.';

  @override
  String get legacyUia471ebf750 => 'Δεν είναι δυνατόν να φορτώσετε χρήστες.';

  @override
  String get legacyUibf0bc28bdb => 'Δεν είναι σε θέση να φορτώσει τα οχήματα.';

  @override
  String get legacyUid73d7a7c96 =>
      'Δεν είναι δυνατή η ενέργεια: Ανοιχτό Αρχείο.';

  @override
  String get legacyUi8ace6e9280 => 'Δεν είναι δυνατή η ανοίγηση του Picker.';

  @override
  String get legacyUidcbaa0588e =>
      'Δεν είναι δυνατή η ανοικτή πλοήγηση για αυτό το όχημα.';

  @override
  String get legacyUi14fdbab84b =>
      'Δεν είναι δυνατόν να ανοίξει αυτό το συνημμένο.';

  @override
  String get legacyUia457295e9f =>
      'Δεν είναι δυνατόν να διαβάσετε την επιλεγμένη εικόνα.';

  @override
  String get legacyUi9e97e5bfed => 'Δεν μπορεί να ανανεώσει τους χρήστες.';

  @override
  String get legacyUi800f200671 =>
      'Δεν είναι δυνατή η ενημέρωση της κατάστασης.';

  @override
  String get legacyUice1c9c972b =>
      'Δεν είναι δυνατή η ενημέρωση της κατάστασης μέλους ομάδας.';

  @override
  String get legacyUib5f12c7d4f =>
      'Δεν είναι δυνατή η ενημέρωση του μέλους της ομάδας.';

  @override
  String get legacyUia046b8ac56 => 'Δεν μπορώ να ενημερώσω τον διακομιστή URL.';

  @override
  String get legacyUi896bfd3a9a => 'ΑΔΙΑΦΕΡΟΝΤΟΣ';

  @override
  String get legacyUi7be6acc7f8 => 'Ανεπιθύμητος χρήστης ?';

  @override
  String get legacyUi05027a8753 => 'Ανεπιθύμητος χρήστης';

  @override
  String get legacyUi2d5a96092e => 'Ανεξάρτητο όχημα';

  @override
  String get legacyUi39fc721248 => 'Αναίρεση';

  @override
  String get legacyUice77c2f42c => 'Μοναδικός Κώδικας';

  @override
  String get legacyUif6b935ab33 => 'Μονάδα';

  @override
  String get legacyUi07b032b56f => 'Αδιαβασμένο';

  @override
  String get legacyUi100cb4d890 => 'Μη υποστηριζόμενος τύπος αρχείου.';

  @override
  String get legacyUicb9925a338 =>
      'Μη υποστηριζόμενη μορφή. Χρησιμοποιήστε PNG, JPG, JPEG ή WEBP.';

  @override
  String get legacyUi99974d3476 => 'Μη υποστηριζόμενα widgets';

  @override
  String get legacyUieb27a190c0 => 'Ανεπιβεβαιωμένη';

  @override
  String get legacyUi61dcf34e70 => 'Ενημέρωση Κωδικός πρόσβασης';

  @override
  String get legacyUieae1f5caf5 => 'Ενημερωμένη κατάσταση';

  @override
  String get legacyUif2f8570ddd => 'ενημερώθηκε';

  @override
  String get legacyUi22714274a4 => 'Ενημερωθείτε στο';

  @override
  String get legacyUi8bdf057f91 => 'Μεταφόρτωση';

  @override
  String get legacyUi9e2628eec4 => 'Μεταφόρτωση Έγγραφο';

  @override
  String get legacyUidcad7d982a => 'Ανεβάστε ένα έγγραφο για να ξεκινήσετε.';

  @override
  String get legacyUi73183a7050 => 'Μεταφόρτωση Έγγραφο';

  @override
  String get legacyUid714896782 => 'Ανεβάστε τα έγγραφα για αυτό το όχημα.';

  @override
  String get legacyUi4b87ccd949 =>
      'Ανεβάστε αρχεία οδηγών όπως άδεια ή αποδείξεις ταυτότητας.';

  @override
  String get legacyUi6aafa80cab => 'ΕΠΙΧΕΙΡΗΣΗ';

  @override
  String get legacyUif1f71137de =>
      'Χρησιμοποιήστε ένα ισχυρό, μοναδικό κωδικό πρόσβασης';

  @override
  String get legacyUid81b6af542 => 'Χρησιμοποιήστε όλα';

  @override
  String get legacyUi5895bc72eb =>
      'Χρησιμοποιείται για περιφερειακές προεπιλογές όπως το νόμισμα, η ζώνη ώρας και η δρομολόγηση.';

  @override
  String get legacyUi81c9245d46 => 'Εισιτήρια χρήστη';

  @override
  String get legacyUi81939432dd => 'Δράσεις χρηστών';

  @override
  String get legacyUi0abfc13cb8 => 'Χρήστης που έχει ανατεθεί.';

  @override
  String get legacyUi6188702f9e => 'Χρήστης δημιουργήθηκε και επιλέχθηκε';

  @override
  String get legacyUi0ba72d0bce => 'Χρήστης διαγράφεται';

  @override
  String get legacyUi8fd72dd6f9 => 'Χρειάζεται ο χρήστης';

  @override
  String get legacyUi5ed13310cc => 'Χρειάζεται ο χρήστης.';

  @override
  String get legacyUib0b238b57a => 'Ενημερωμένες άδειες χρήστη';

  @override
  String get legacyUia42cd2f9d5 => 'Χρήστης χωρίς αποστολή.';

  @override
  String get legacyUi2355aced23 => 'Ενημερωμένος χρήστης';

  @override
  String get legacyUi84c29015de => 'Όνομα χρήστη';

  @override
  String get legacyUib1974b83bc => 'Ονοματεπώνυμο χρήστη (προαιρετικό)';

  @override
  String get legacyUi2c7ab350b3 => 'Email ή όνομα χρήστη';

  @override
  String get legacyUi73dbef356e => 'VIN (Επιλογή των προτιμήσεων)';

  @override
  String get legacyUi39852971ee => 'VIN Αριθμός';

  @override
  String get legacyUia4aefa35c3 => 'έγκυρο';

  @override
  String get legacyUi8dce170de2 => 'Τιμή';

  @override
  String get legacyUi7bac966778 => 'ΟΧΗΜΑ / ΠΛΑΝΗ';

  @override
  String get legacyUi43188a5960 => 'Λεπτομέρειες για το αυτοκίνητο';

  @override
  String get legacyUi2d80c33ed3 => 'Αυτοκίνητα Εκδηλώσεις';

  @override
  String get legacyUi4d461104bf => 'Οχήματα λήξης';

  @override
  String get legacyUi9e47ccbff4 =>
      'Το όχημα IMEI απαιτείται για να φορτώσετε γεγονότα.';

  @override
  String get legacyUi2b51e72835 =>
      'Το όχημα IMEI απαιτείται για να φορτώσει αισθητήρες.';

  @override
  String get legacyUief04c2235a =>
      'Το όχημα IMEI απαιτείται για τη φόρτωση των αρχείων τηλεμετρικής.';

  @override
  String get legacyUi62dc158d0e => 'Ετικέτες ΟΧΗΜΑΤΑ';

  @override
  String get legacyUicb4e4154e4 => 'Οχήματα στόχευσης';

  @override
  String get legacyUi92dc53a1bc => 'Όχημα Όνομα';

  @override
  String get legacyUi441399c250 => 'Επιλογή οχήματος';

  @override
  String get legacyUi2d6ca00998 => 'Τύπος οχήματος';

  @override
  String get legacyUi5c931770ef => 'Δράσεις οχημάτων';

  @override
  String get legacyUi6ac26355c9 =>
      'Η δραστηριότητα του οχήματος και τα αρχεία καταγραφής συστήματος θα εμφανίζονται εδώ.';

  @override
  String get legacyUi4e4942337f => 'Οχήματα και σχέδιο';

  @override
  String get legacyUi6ec60a25f7 => 'Οχήματα που έχουν ανατεθεί.';

  @override
  String get legacyUia31471cef9 =>
      'Η ανάθεση του οχήματος ή οι ενημερώσεις του οχήματος θα εμφανίζονται εδώ.';

  @override
  String get legacyUib7975a2537 => 'Όχημα διαγράφηκε.';

  @override
  String get legacyUiff47117f38 => 'Στοιχεία οχήματος';

  @override
  String get legacyUia1fbfba50c =>
      'Λεπτομέρειες για το όχημα δεν είναι διαθέσιμες.';

  @override
  String get legacyUi79c500fa20 => 'Ημερομηνία εκδήλωσης οχήματος';

  @override
  String get legacyUie981db4fa0 => 'Τα οχήματα θα εμφανίζονται εδώ.';

  @override
  String get legacyUi7eefc642f4 => 'Ομάδα οχημάτων';

  @override
  String get legacyUi5cd0230ee5 => 'Το αυτοκίνητο του έλειπε.';

  @override
  String get legacyUi39ea43c097 => 'Αριθμός Ταυτότητας Οχήματος';

  @override
  String get legacyUida83429197 => 'Όχημα Όνομα';

  @override
  String get legacyUi750a5503ac => 'Θέση οχήματος';

  @override
  String get legacyUi40a1e7dd80 => 'Το μητρώο οχήματος δεν είναι διαθέσιμο.';

  @override
  String get legacyUi686853d97d => 'Πληρωμή για ανανέωση οχήματος υποβλήθηκε';

  @override
  String get legacyUie1071916e2 => 'Ανανεωμένο όχημα καταγράφεται.';

  @override
  String get legacyUibf31403ac2 => 'Οχήματα Περιοχής';

  @override
  String get legacyUi3c760a5151 => 'Υπηρεσία οχήματος';

  @override
  String get legacyUi9aafada9ec =>
      'Οδηγός ελέγχου δεν είναι διαθέσιμος. Αναβάθμιση πριν από την επεξεργασία.';

  @override
  String get legacyUia0d9ad9324 => 'Ενημερωμένη υπηρεσία οχημάτων';

  @override
  String get legacyUi97d4120359 => 'Υπηρεσίες Οχημάτων';

  @override
  String get legacyUif9709ba7c4 =>
      'Η τηλεμετρία του οχήματος ενημερώνει την πρόοδο αυτόματα. Η χειροκίνητη ολοκλήρωση είναι διαθέσιμη μόνο για την τρέχουσα στάση.';

  @override
  String get legacyUi9644381920 => 'Τύπος οχήματος';

  @override
  String get legacyUi8b26242493 => 'Φίλτρο οχήματος';

  @override
  String get legacyUi2a37343d0a => 'Οχήματα χωρίς άδεια κυκλοφορίας.';

  @override
  String get legacyUif28657d034 => 'Οχήματα μη διαθέσιμα';

  @override
  String get legacyUi917981e400 => 'Το αυτοκίνητο ενημερώνεται.';

  @override
  String get legacyUi02236966b5 => 'ΑΥΤΟΚΙΝΗΤΑ ΠΟΥ ΕΠΙΒΑΛΛΟΝΤΑΙ';

  @override
  String get legacyUi776abb6631 => 'Οχήματα assigned';

  @override
  String get legacyUi433457e28d => 'Τα οχήματα δεν μπορούν να φορτωθούν.';

  @override
  String get legacyUi03128bed90 => 'ΕΠΙΒΕΒΑΙΩΣΗ';

  @override
  String get legacyUiaed3b8c6a7 => 'Επαληθευμένο';

  @override
  String get legacyUidda6ac27b9 => 'ΕΠΙΒΕΒΑΙΩΣΗ';

  @override
  String get legacyUi69bd4ef9fb => 'Προβολή';

  @override
  String get legacyUi5b9306d29c => 'Δείτε τις πληρωμές';

  @override
  String get legacyUie3c9374cd6 => 'Δείτε όλα τα trips';

  @override
  String get legacyUib1614cb4e6 => 'Δείτε / Κατεβάστε';

  @override
  String get legacyUi1b6cc58781 => 'Παραβιάσεις βαρύτητας';

  @override
  String get legacyUi1fe59390ac => 'Ορατό';

  @override
  String get legacyUi4fc5a421da => 'Εμφάνιση στο admin';

  @override
  String get legacyUi1448afee1d => 'Οδηγός ορατός';

  @override
  String get legacyUib60862f485 => 'Πορτοφόλι';

  @override
  String get legacyUic4fe2a7498 => 'WEB Πιέσεις';

  @override
  String get legacyUi2e8a57cc5c => 'Ιστότοπος';

  @override
  String get legacyUib32233ad82 => 'Ιστότοπος URL';

  @override
  String get legacyUica976c5dc6 => 'Εβδομαδιαία σύγκριση';

  @override
  String get legacyUidd322f2dc7 => 'Δυτική';

  @override
  String get legacyUib336fc5587 => 'WhatsApp';

  @override
  String get legacyUi16ec75e229 =>
      'Ποιοι είναι οι παραλήπτες που βλέπουν στο Inbox.';

  @override
  String get legacyUi682d44be54 => 'Με συσκευές';

  @override
  String get legacyUi0a58e1d0a2 => 'Γράψτε μια απάντηση';

  @override
  String get legacyUi126cd2cd36 => 'Γράψε μια απάντηση…';

  @override
  String get legacyUib58c0082b4 => 'Όλοι σας έχετε πιάσει.';

  @override
  String get legacyUi558865a16f => 'Youtube';

  @override
  String get legacyUid3639ca4df =>
      'Ο λογαριασμός σας δεν έχει άδεια για να δείτε αυτή την ενότητα.';

  @override
  String get legacyUice100fe123 =>
      'Οι αλλαγές σας θα χαθούν. Αυτή η δράση δεν μπορεί να ανακληθεί.';

  @override
  String get legacyUi9b3cbed5c4 => 'Μεγέθυνση';

  @override
  String get legacyUi4fc05f2763 => 'Ζωολογίστε';

  @override
  String get legacyUia4ae4b24a1 => 'Ζωομάρα έξω';

  @override
  String get legacyUib6958e3c52 => 'ΑΠΙΚΕΥ ή ΟΝΟΜΑ ΧΡΗΣΤΗ';

  @override
  String get legacyUib5f203a910 => 'ΚΜΔΕ';

  @override
  String get legacyUif05135d639 => 'Ασφάλιση, άδεια';

  @override
  String get legacyUid127ec8ef2 => 'jane@company.com';

  @override
  String get legacyUi216fb6179a => 'km/h, C, V';

  @override
  String get legacyUi7252f9e8d5 => 'τελευταίες 7 ημέρες';

  @override
  String get legacyUibbdead93fb => 'Άδεια, ταυτότητα και άδεια';

  @override
  String get legacyUid7cb0327fd => 'Άδεια, Ασφάλιση';

  @override
  String get legacyUica62660225 => 'noreply@example.com';

  @override
  String get legacyUid043e53c7d => 'Κεφαλονιά';

  @override
  String get legacyUi11c8ce1244 => 'recipient@example.com';

  @override
  String get legacyUi4b329f8934 => 'Ταχύτητα, καύσιμα';

  @override
  String get legacyUi65e012062c => 'support@example.com';

  @override
  String get legacyUi0bd41b4761 => 'Αυτό το μήνα';

  @override
  String get legacyUie92d4d638a => 'ΜΑ / ΜΟ';

  @override
  String get legacyUia126722ec0 => 'Χρειάζεται προσοχή';

  @override
  String get legacyUi51eab2420d => 'Δράσεις αποστολής';

  @override
  String get legacyUi8bdea32153 => 'Δεν υπάρχει δραστηριότητα ακόμα.';

  @override
  String get legacyUi05e3a866c3 =>
      'Το πρόγραμμα αποθηκεύτηκε, αλλά μερικά ταξίδια δεν μπορούσαν να δημιουργηθούν.';

  @override
  String get legacyUi2924d70976 => 'Μόνο ημερομηνία';

  @override
  String get legacyUi63f39eeeb7 => 'Φυσιολογικός χρόνος';

  @override
  String get legacyUi6930391c64 => 'Χρόνος Κλειδαριού';

  @override
  String get legacyUi601d153162 => 'Πολλές μέρες';

  @override
  String get legacyUif61eadaf15 => 'Σε εξέλιξη';

  @override
  String get legacyUia1bf92eff4 => 'Ακύρωση';

  @override
  String get legacyUic7dfb6f1d9 => 'ΠΑΡΑΣΤΑΣΗ';

  @override
  String get legacyUi90303d8df2 => 'Τελειώσαμε';

  @override
  String get legacyUi59f1111618 => 'Το Trip';

  @override
  String get legacyUi2b613fb829 => 'Χωρίς ανάθεση';

  @override
  String get legacyUib564001a58 => 'Χάθηκε';

  @override
  String get legacyUi736d1eee8e => 'Αδρανοποιητικό όχημα';

  @override
  String get legacyUif4330844fd => 'Απαγορεύεται η άδεια οχήματος';

  @override
  String get legacyUiabf81c35d4 => 'Οδηγός απαιτείται';

  @override
  String get legacyUi2c9c1f7914 => 'ΑΔΙΑΘΕΣΙΜΟ';

  @override
  String get legacyUi8e9f1d6e54 => 'Δεν ξεκίνησε';

  @override
  String get legacyUi4310ed540c => 'Αργά';

  @override
  String get legacyUiaccac60339 => 'Οδηγός Εξαίρεση';

  @override
  String get legacyUi6b535fa681 => 'Δεν υπάρχουν Τηλεμετρία';

  @override
  String get legacyUi38a9e21ed9 => 'Δρόμος Αποκλίσεις';

  @override
  String get legacyUi1f5a1abf2f => 'Πλήρης';

  @override
  String get legacyUi5a436b7939 => 'Προσθέστε παρατηρήσεις';

  @override
  String get legacyUi65c821a596 => 'Ζωντανά';

  @override
  String get legacyUi189cc40c22 => 'Σταθερά';

  @override
  String get legacyUi41c8e43d9e => 'GPS αυτοκινήτων';

  @override
  String get legacyUic1220e845b => 'Διευθυντής Στόλου';

  @override
  String get legacyUi601f5ff70b => 'Αυτοματισμός συστήματος';

  @override
  String get legacyUi8b57ec8c92 => 'Δημιουργήθηκε η αποστολή';

  @override
  String get legacyUi368e5b125f => 'Αναγνωρισμένη αποστολή';

  @override
  String get legacyUid00c8926f5 => 'Το ταξίδι ξεκίνησε με αυτοκίνητο';

  @override
  String get legacyUic4b75c3924 => 'Το ταξίδι του αυτοκινήτου ολοκληρώθηκε';

  @override
  String get legacyUif98c835c4f => 'Οδηγός Τροχαίου ολοκληρώθηκε';

  @override
  String get legacyUi4bb573b356 => 'Το αυτοκίνητο έφτασε';

  @override
  String get legacyUi52cd528ad4 => 'Ολοκληρώθηκε το αυτοκίνητο';

  @override
  String get legacyUicf338ebe5c => 'Οδηγός ολοκληρώνεται';

  @override
  String get legacyUi7ef2940c95 => 'Ξεκίνησε η διαδρομή της απομάκρυνσης';

  @override
  String get legacyUi55d93aed45 => 'Η διαδρομή του Αττικής ξεκαθάρισε';

  @override
  String get legacyUi654c568718 => 'Δεν ξεκίνησε η τηλεμετρία';

  @override
  String get legacyUi66676d64b0 => 'Δεν έχει καθαριστεί η τηλεμετρία';

  @override
  String get legacyUi2a398797b5 => 'Ξεκίνησε η υπερβολική ταχύτητα';

  @override
  String get legacyUif7d315eb62 => 'ΠΕΡΙΠΤΩΣΗ ΚΑΘΑΡΩΜΕΝΟΥ';

  @override
  String get legacyUia22d66c857 => 'Έφτασε';

  @override
  String get legacyUi5a000ad7bd => 'Σκίππα';

  @override
  String get legacyUi4028c0c8b4 => 'Δεν διατίθεται';

  @override
  String get legacyUi5f174de1cc => 'Αποδείξεις';

  @override
  String get legacyUi4e91ee6122 => 'Λογαριασμός Τίμησης';

  @override
  String get legacyUi4dda6a4505 => 'Συνολικά Τριπλ';

  @override
  String get legacyUi523baab918 => 'Επόμενο';

  @override
  String get legacyUicc6e7b6a29 => 'Καθυστερεί';

  @override
  String get legacyUie9fab1cf3a => 'Τελειώνοντας το ταξίδι';

  @override
  String get legacyUibbb47a7157 => 'Το ποσοστό του χρόνου';

  @override
  String get legacyUi944b223791 => 'Απόσταση χιλιομέτρων';

  @override
  String get legacyUi7c9352eed6 =>
      'Ένα σύντομο μήνυμα θα σταλεί χρησιμοποιώντας την τρέχουσα SMTP config.';

  @override
  String get legacyUid173234df0 =>
      'ACC σημαίνει Wire / ACC. Motion σημαίνει motion fallback.';

  @override
  String get legacyUi598ed2889b => 'Άδειες πρόσβασης';

  @override
  String get legacyUi9a6d95b0c5 => 'Ενεργός λογαριασμός';

  @override
  String get legacyUi8d00c06a55 =>
      'Λογισμικό δραστηριότητας, συμβάντος οχήματος και τηλεμετρίας';

  @override
  String get legacyUi61cc55aa04 => 'Προσθήκη';

  @override
  String get legacyUiee01d7c402 => 'Προσθήκη νέου διαχειριστή';

  @override
  String get legacyUib9b1e23f27 => 'Προσθήκη νέου χρήστη';

  @override
  String get legacyUif2f8674f8a => 'Προσθέστε νέο όχημα';

  @override
  String get legacyUi23a75918ab => 'Υιοθεσία & Ανάπτυξη';

  @override
  String get legacyUi80643ec204 => 'Προηγούμενο Καθαρισμός';

  @override
  String get legacyUicf963e5241 => 'Προηγμένα φίλτρα';

  @override
  String get legacyUi3aea7b29d9 =>
      'Οι προηγμένες δυνατότητες αναφοράς δεν είναι διαθέσιμες στο δημόσιο demo. Συνδεθείτε με ένα λογαριασμό OpenVTS για να εκτελέσετε, σελίδα, απεικόνιση και εξαγωγή αναφορών στόλου.';

  @override
  String get legacyUi056677c12f => 'Ενημερωτικό μήνυμα από τη Βαρύτητα';

  @override
  String get legacyUif89ae580e8 => 'Όλοι οι ηθοποιοί';

  @override
  String get legacyUiaeae2d71be => 'Όλες οι προειδοποιήσεις';

  @override
  String get legacyUic0e8e58c1a => 'Όλες οι πηγές';

  @override
  String get legacyUic1cbbe0c5d => 'Επιτρεπόμενη απόκλιση';

  @override
  String get legacyUi826499f6b1 =>
      'Η ετήσια κάλυψη και η εξυπηρέτηση πελατών είναι ξεχωριστές.';

  @override
  String get legacyUi40e69b5db3 => 'Το οχήμα που έχει εκχωρηθεί';

  @override
  String get legacyUi6771ade6e8 => 'Συνημμένα';

  @override
  String get legacyUi52b258c824 =>
      'Περιγράψτε εν συντομία το πρόβλημα και επισυνάψτε αρχεία εάν είναι απαραίτητο.';

  @override
  String get legacyUi2f3b5c55bc => 'Μπράβο';

  @override
  String get legacyUi00189ab9b2 => 'CSV Θρησκευτικά';

  @override
  String get legacyUi19db82215d =>
      'Αλλάξτε τον κωδικό πρόσβασής σας για να διασφαλίσετε την πρόσβαση στον λογαριασμό.';

  @override
  String get legacyUi3f657f29e6 => 'Επιλέξτε νέο κωδικό πρόσβασης';

  @override
  String get legacyUicbd1538094 =>
      'Επιλέξτε πώς σας φτάνουν οι ειδοποιήσεις οχημάτων, τα γεγονότα υπερβολικής ταχύτητας και τα γεγονότα γεωφάνης.';

  @override
  String get legacyUic7cd13c042 =>
      'Επιλέξτε τις σελίδες και τις αναφορές που είναι διαθέσιμες σε αυτόν τον χρήστη. Οι αλλαγές περιορίζουν επίσης την πρόσβαση που μπορούν να χορηγήσουν στους υποχρήστες.';

  @override
  String get legacyUibe10f5c042 =>
      'Επιλέξτε τι μπορεί να δει, να επεξεργαστεί και να διαγράψει αυτό το μέλος. Το δικό σας ισχύει για τα αρχεία τους, το Global εφαρμόζεται σε ολόκληρο τον λογαριασμό σας.';

  @override
  String get legacyUi7834f4a6f4 =>
      'Επιλέξτε πού θα παραδοθούν οι ειδοποιήσεις για αυτήν την ομάδα ειδοποιήσεων.';

  @override
  String get legacyUic23350ccde => 'Λεπτομέρειες εντολών';

  @override
  String get legacyUib2c253ba1c =>
      'Συμπληρώστε τις ενότητες παρακάτω. Τα απαιτούμενα πεδία σημειώνονται με αστερίσκο (*).';

  @override
  String get legacyUia2b4ac96b2 =>
      'Ολοκληρωμένα ταξίδια με ημερομηνία υπηρεσίας. Οι επόμενες εργασίες είναι διαθέσιμες σε Trips.';

  @override
  String get legacyUib3feb31fcb => 'Διαμόρφωση της έκθεσης σας';

  @override
  String get legacyUi878b163022 => 'Επιβεβαιώστε το καθαρισμό';

  @override
  String get legacyUi9041d3c666 =>
      'Επικοινωνήστε με τον διαχειριστή σας για να εκχωρήσετε οχήματα.';

  @override
  String get legacyUi8e2fc0ffdc =>
      'Δημιουργήστε ένα συμπαγές προφίλ σύνδεσης με ελεγχόμενη πρόσβαση.';

  @override
  String get legacyUi93c1ed632d =>
      'Δημιουργήστε και διαχειριστείτε γεωφάνες, σημεία ενδιαφέροντος και διαδρομές.';

  @override
  String get legacyUie4781f0bde =>
      'Δημιουργία και διαχείριση των λειτουργικών διαδρόμων διαδρομών.';

  @override
  String get legacyUi6571e94148 =>
      'Δημιουργήστε ασφαλείς δημόσιους συνδέσμους για την παρακολούθηση ζωντανών οχημάτων.';

  @override
  String get legacyUie09271eeb7 => 'Δημιουργήθηκε το : ';

  @override
  String get legacyUidb0d2488de => 'Τρέχουσα ανάθεση';

  @override
  String get legacyUif8ece934c7 => 'Ημερήσια απόσταση συνολικά';

  @override
  String get legacyUicb47dca7e3 => 'Καθημερινά σύνολα για επιλεγμένη σειρά';

  @override
  String get legacyUi71d6e89bcc => 'Ημέρα vs Νύχτα Οδήγηση';

  @override
  String get legacyUi2f3c38363d => 'Διαγραφή POI';

  @override
  String get legacyUi30c6c6352a => 'Διαγραφή Γεωφράχτης';

  @override
  String get legacyUic6f82fca90 => 'Διαγραφή Διαδρομή';

  @override
  String get legacyUie543c4fd0c => 'Διάλογος με το Διαδίκτυο - Read-Only';

  @override
  String get legacyUi50dd7fb720 => 'Εξοπλισμός Config';

  @override
  String get legacyUi0cf40756a6 =>
      'Να σχεδιάζετε και να διαχειρίζεστε τα επιχειρησιακά όρια.';

  @override
  String get legacyUi243f6cfeec => 'ΚΙΝΗΤΟ ΧΙΛΙΟ';

  @override
  String get legacyUie30d463652 =>
      'Οι λεπτομέρειες του οδηγού δεν είναι διαθέσιμες.';

  @override
  String get legacyUi251b80c58c => 'email υπογραφή';

  @override
  String get legacyUibe482973b9 => 'Δυνατότητα SMTP';

  @override
  String get legacyUi21685f000f =>
      'Τερματίστε αυτή τη συνεδρία σε αυτήν τη συσκευή.';

  @override
  String get legacyUide4f0c9387 => 'Φίλτρα εκδηλώσεων';

  @override
  String get legacyUi6e74f5ccbd => 'Εκδηλώσεις ανά τύπο';

  @override
  String get legacyUi74bbe75120 => 'Σύντομα θα λήξει';

  @override
  String get legacyUi8d00705083 => 'Ημερομηνία λήξης';

  @override
  String get legacyUi0da7bfa1a0 => 'Ημερομηνία λήξης (προαιρετική)';

  @override
  String get legacyUi86baf678e1 => 'Αποτυχημένες ρίζες';

  @override
  String get legacyUi2b1d93a2c6 => 'Φίλτρο Καταγραφές δραστηριότητας';

  @override
  String get legacyUi9a4184cef3 => 'Φίλτρο από διαχειριστή και ημερομηνία.';

  @override
  String get legacyUi96e578211a => 'Φίλτρα';

  @override
  String get legacyUi5360d40661 => 'Στόλος OS';

  @override
  String get legacyUi03d25e01e5 => 'Δημιουργία από την αναζήτηση';

  @override
  String get legacyUi4d8abbdc5d => 'Δημιουργία έκθεσης';

  @override
  String get legacyUie16305f8b0 => 'Η γενιά απέτυχε';

  @override
  String get legacyUid81feb6ae1 => 'Πάρτε την ιστορία';

  @override
  String get legacyUi6fa6308619 =>
      'Να ειδοποιούνται όταν τα οχήματα που έχουν εκχωρηθεί αποκλίνουν.';

  @override
  String get legacyUi4b6d6a3015 => 'Σημαντικό';

  @override
  String get legacyUic5288872fd =>
      'Οι αδρανείς διαδρομές παραμένουν αρχειοθετημένες αλλά ορατές.';

  @override
  String get legacyUi44caf74675 => 'ΕΝΦΙΑ';

  @override
  String get legacyUi3f33f2e865 =>
      'Συμπεριλάβετε την πλήρη διαδρομή, π. χ. http://192.168.1.10:3000/api';

  @override
  String get legacyUi1919090902 => 'Τελευταίο Λογισμικό: ';

  @override
  String get legacyUi1c747b4f98 => 'Τελευταία ενέργεια server';

  @override
  String get legacyUi9e1bba7129 => 'Τελευταία περίοδος';

  @override
  String get legacyUi72da77c7b7 =>
      'Οι ζωντανές συντεταγμένες δεν είναι διαθέσιμες για αυτό το όχημα.';

  @override
  String get legacyUi3e893cdfd5 => 'Τύποι φορτωτικών συσκευών και προμηθευτές…';

  @override
  String get legacyUi93fe7c05af => 'Φόρτωση Έγγραφο types…';

  @override
  String get legacyUi75e940ee30 => 'Ιστορία φορτώσεων';

  @override
  String get legacyUi59c3981787 => 'Φορτώνοντας ιστορία…';

  @override
  String get legacyUibbe4cbd55c => 'Φόρτωση Προφίλ';

  @override
  String get legacyUica88017dfa => 'Η κατάσταση της υπογραφής…';

  @override
  String get legacyUid1ccf4c3e4 => 'Φόρτωση Οχήματα…';

  @override
  String get legacyUif4e14815b1 => 'Λογισμικό admin';

  @override
  String get legacyUi353bd1ef01 => 'Λογισμικό ανά κατηγορία';

  @override
  String get legacyUib2af2f11de => 'Λογισμικό ανά επίπεδο';

  @override
  String get legacyUi8c97e4f07d =>
      'Διαχειριστείτε τους οδηγούς και τους υποχρήστες που συνδέονται με τον στόλο σας.';

  @override
  String get legacyUi41948edc3a =>
      'Διαχειριστείτε τους οδηγούς, τις αναθέσεις, τα έγγραφα και την δραστηριότητα.';

  @override
  String get legacyUi93b23afae0 =>
      'Διαχείριση σημαντικών θέσεων και επιχειρησιακών σημείων.';

  @override
  String get legacyUi68669149c0 =>
      'Διαχείριση των υπο-χρήστης και της πρόσβασης του οχήματος.';

  @override
  String get legacyUi9fcd87c64d =>
      'Διαχείριση των σχεδίων τιμολόγησης συνδρομής.';

  @override
  String get legacyUi274ef56d8e =>
      'Διαχείριση συναλλαγών και ανανέωση συνδρομών οχημάτων';

  @override
  String get legacyUiff92dafaaf =>
      'Διαχειριστείτε τους χρήστες, την πρόσβαση σύνδεσης, τις επαφές και τα εκχωρημένα οχήματα.';

  @override
  String get legacyUib42578bf99 =>
      'Οι χειροκίνητες πληρωμές ενημερώνουν τις συναλλαγές και τα αναλυτικά στοιχεία μετά την επιτυχή υποβολή.';

  @override
  String get legacyUi421878a774 => 'Χάρτης δεδομένων © Google';

  @override
  String get legacyUi2cf55e0f5b => 'Χάρτης Λεπτομέρειες';

  @override
  String get legacyUi9a3aa11de5 => 'Χάρτης τύπου';

  @override
  String get legacyUi09d3670056 =>
      'Μέγιστο 10 MB. Κλειδωμένα: exe, js, html, htm';

  @override
  String get legacyUife0c6bc7dd => 'Διαγνωστική κινητής τηλεφωνίας Push';

  @override
  String get legacyUif6f444180f =>
      'Παρακολούθηση χρόνου λειτουργίας, εξαρτήσεων και ασφαλούς λειτουργίας';

  @override
  String get legacyUi1a63cbf994 => 'Νέο link';

  @override
  String get legacyUia40ad15529 => 'Νέο εισιτήριο υποστήριξης';

  @override
  String get legacyUi9f2d2d7331 =>
      'Δεν υπάρχουν τυποποιημένοι τύποι εγγράφων χρήστη.';

  @override
  String get legacyUi9ec5ec0752 =>
      'Δεν υπάρχουν ενεργά γεωφάνεια - όλες οι γεωφάνσεις περιλαμβάνονται.';

  @override
  String get legacyUi0a181de203 =>
      'Δεν υπάρχουν διαχειριστές διαθέσιμοι. Τραβήξτε για να ανανεώσετε και δοκιμάστε ξανά.';

  @override
  String get legacyUi43f32b9b9d => 'Χωρίς πληροφορίες επικοινωνίας';

  @override
  String get legacyUie55a0728f0 => 'Δεν υπάρχουν γεωγραφικές προοπτικές';

  @override
  String get legacyUi115fe0fac7 => 'Δεν βρέθηκαν ομάδες';

  @override
  String get legacyUida501f43fd => 'Δεν υπάρχουν ακόμη στοιχεία ανάπτυξης.';

  @override
  String get legacyUi454fe267a7 => 'Χωρίς μεταδοτικά';

  @override
  String get legacyUi2540cc1f1a => 'Δεν υπάρχουν αιτήσεις ανανέωσης.';

  @override
  String get legacyUi7cd1d44b3c => 'Δεν βρέθηκαν αρχεία.';

  @override
  String get legacyUi658e79f9dc => 'Δεν βρέθηκαν αποτελέσματα';

  @override
  String get legacyUif018f94f6e =>
      'Δεν υπάρχουν γραμμές που να ταιριάζουν με τα επιλεγμένα φίλτρα αναφοράς.';

  @override
  String get legacyUibddbb17fc4 => 'Όχι επιλογή = Όλα';

  @override
  String get legacyUi9aba7bbe44 => 'Όχι επιλογή = όλα τα γεωφάνεια.';

  @override
  String get legacyUifd548f1c32 =>
      'Δεν υπάρχουν αισθητήρες που να έχουν ρυθμιστεί για αυτό το όχημα';

  @override
  String get legacyUi162d1ddec0 => 'Δεν βρέθηκε καμία δραστηριότητα ομάδας.';

  @override
  String get legacyUi8f91f15684 => 'Δεν ισχύει GPS τοποθεσίες';

  @override
  String get legacyUi74ac3b3d0d => 'ΟΧΙ ΕΝΑ ΑΥΤΟΚΙΝΗΤΟ ΠΟΥ ΔΕΝ ΔΙΑΘΕΣΕΤΑΙ.';

  @override
  String get legacyUia26d9edac3 =>
      'Κανένα όχημα δεν έχει ανατεθεί στον λογαριασμό σας';

  @override
  String get legacyUie4b1dbf423 => 'Δεν βρέθηκαν Οχήματα';

  @override
  String get legacyUi6eef664840 => 'Κανένας';

  @override
  String get legacyUif8ae6c8bbe => 'Δεν αναγνωρίζεται';

  @override
  String get legacyUia92e15bc0a => 'Προτιμήσεις ειδοποίησης';

  @override
  String get legacyUic71ffe5d22 => 'Ενημέρωση Cooldown';

  @override
  String get legacyUicb88cbc310 =>
      'Ενημέρωση όταν το όχημα φεύγει από τη διαδρομή';

  @override
  String get legacyUi0049196b0b => 'Νυφικό 10μ';

  @override
  String get legacyUia49d76ddc1 => 'Ένα όχημα';

  @override
  String get legacyUi0080aaa977 => 'Open VTS';

  @override
  String get legacyUi032a6dcfd8 =>
      'Ανοίξτε ένα εισιτήριο υποστήριξης για να αναθεωρήσετε την πλήρη συνομιλία.';

  @override
  String get legacyUi50f8c47b2b => 'Ανοιχτό στην πλοήγηση';

  @override
  String get legacyUi89202c7fd8 => 'Άλλα έγγραφα';

  @override
  String get legacyUi27b4bf6d1b =>
      'Το outgoing mail χρησιμοποιεί αυτόν τον διακομιστή όταν είναι ενεργό.';

  @override
  String get legacyUi619d7adc2c =>
      'Η πληρωμή θα εμφανιστεί αμέσως στη λίστα συναλλαγών.';

  @override
  String get legacyUidc32a816e9 =>
      'Διαγραφή ιστορικών γραμμών που είναι παλαιότερες από την περίοδο διατήρησης.';

  @override
  String get legacyUic2ff2762ca => 'Επιλέξτε a Αρχείο';

  @override
  String get legacyUi3585d74456 => 'Διατηρήστε την τρέχουσα λήξη';

  @override
  String get legacyUia9a96ec019 => 'Πρωταρχική';

  @override
  String get legacyUi668c4636aa => 'Αποδεικτικά της παράδοσης';

  @override
  String get legacyUif702b26481 => 'Κατάταξη ανά συναλλαγή Count';

  @override
  String get legacyUid03c65244f => 'Ανασχεδιασμός από το σχέδιο';

  @override
  String get legacyUi72d5617f3f => 'Πρόσφατες δραστηριότητες';

  @override
  String get legacyUi255e5788a2 => 'Επαναφέρετε τον λογαριασμό σας';

  @override
  String get legacyUi505dddc915 => 'Αναψυκτικά';

  @override
  String get legacyUi54dd5046d0 =>
      'Το Refreshing θα αντικαταστήσει τις τρέχουσες μη αποθηκευμένες επεξεργασίες ειδοποιήσεων με τις τελευταίες ρυθμίσεις του διακομιστή.';

  @override
  String get legacyUi199ed09ba9 => 'Έκθεση πρόσβασης';

  @override
  String get legacyUibd7b4f006d => 'Αναφορά σε ένα θέμα';

  @override
  String get legacyUi8115c55b47 =>
      'Οι εκθέσεις περιορίζονται σε λειτουργία demo';

  @override
  String get legacyUi6b5890ba0b =>
      'Ζητήστε και επιβεβαιώστε το OTP για να επαληθεύσετε το email και τον αριθμό WhatsApp.';

  @override
  String get legacyUif7194e6a0d => 'Αίτηση';

  @override
  String get legacyUif25bbab45d => 'Προβλέψεις εισοδήματος';

  @override
  String get legacyUiec40affa3e => 'Τάση εισοδήματος';

  @override
  String get legacyUic53c3605a0 =>
      'Αναθεώρηση των αιτημάτων ανανέωσης πελατών. Επιβεβαιώστε μόνο τις πληρωμές που έχουν πράγματι ληφθεί εκτός της εφαρμογής.';

  @override
  String get legacyUiffbfe1e822 => 'Ο δρόμος σταματά';

  @override
  String get legacyUi50eec1a359 => 'Αποτέλεσμα τρέχει';

  @override
  String get legacyUi339225895f =>
      'Η εκτέλεση του καθαρισμού διαγράφει τα δεδομένα μόνιμα. Πάντα να προετοιμάζεις πρώτος.';

  @override
  String get legacyUifee1dff0c6 => 'Τρέξιμο vs Σταμάτησαν';

  @override
  String get legacyUi0fb59422f6 => 'Είδη';

  @override
  String get legacyUide6472b8d3 => 'Επιλέξτε Εύρος ημερομηνιών';

  @override
  String get legacyUia35cfe395a => 'Επιλογή ομάδας';

  @override
  String get legacyUi2564e1a2c5 => 'Επιλογή αισθητήρα';

  @override
  String get legacyUifea7a520f3 => 'Επιλογή οχήματος';

  @override
  String get legacyUi70037936c0 => 'Επιλέξτε ένα εισιτήριο';

  @override
  String get legacyUieeaf903bb8 => 'Επιλέξτε ένα όχημα πρώτα';

  @override
  String get legacyUiad7a8a1750 =>
      'Επιλέξτε έναν διαχειριστή, περιγράψτε το πρόβλημα και επισυνάψτε αρχεία εάν είναι απαραίτητο.';

  @override
  String get legacyUi9bb7b69035 => 'Επιλέξτε τουλάχιστον μία χώρα';

  @override
  String get legacyUifcfe92e583 => 'Επιλογή Dashboard';

  @override
  String get legacyUif9f50c1c30 =>
      'Επιλέξτε οχήματα, ημερομηνία και φίλτρα, στη συνέχεια δημιουργήστε για να δείτε τα αποτελέσματα.';

  @override
  String get legacyUi0e40d8b0bf => 'Επιλεγμένα οχήματα';

  @override
  String get legacyUi43e146fb62 => 'Υγεία του server';

  @override
  String get legacyUi644899c565 =>
      'Έλεγχος λήξης υπηρεσιών live tracking. Επικοινωνήστε με το διαχειριστή σας για ανανέωση. Ένα αίτημα ανανέωσης δεν επεκτείνει την υπηρεσία μέχρι να επιβεβαιωθεί η πληρωμή.';

  @override
  String get legacyUi5cbd584046 => 'Υπηρεσίες';

  @override
  String get legacyUi758d7f7281 => 'Set Ενεργό';

  @override
  String get legacyUi7c9275ee4b => 'Set Ανενεργό';

  @override
  String get legacyUiddbe3ed1a3 => 'Εφαρμογή custom expiry';

  @override
  String get legacyUi7b53693e94 => 'Share Track Αριστερά';

  @override
  String get legacyUidc1649a16c => 'Αποσύνδεση';

  @override
  String get legacyUi2f32be1dc7 => 'Υπογραφή';

  @override
  String get legacyUi51070e69d1 => 'WEB ΦΩΤΟΓΡΑΦΙΑ';

  @override
  String get legacyUi93773568cf => 'Ταχύτητα όριο';

  @override
  String get legacyUicb672694bb => 'Κρατικό φίλτρο';

  @override
  String get legacyUi511404ce3b => 'Κατανομή κατάστασης';

  @override
  String get legacyUie54e98e0cb => 'Σταματήστε';

  @override
  String get legacyUie48d04b2b6 =>
      'Η διακοπή του Frontend/Backend/Listener μπορεί να σας κλειδώσει έξω από την εφαρμογή. Αυτή η σελίδα επιτρέπει την εκκίνηση και επανεκκίνηση για αυτές τις υπηρεσίες, αλλά η λειτουργία Stop είναι απενεργοποιημένη.';

  @override
  String get legacyUi16b45ef102 => 'Επιτυχία, αναμονή και αποτυχία';

  @override
  String get legacyUi12b71c3e0f => 'Συνοπτική';

  @override
  String get legacyUied9177cab1 => 'Συστήματα μετρικής';

  @override
  String get legacyUie20a879f45 =>
      'Πατήστε για να επεξεργαστείτε τις ειδοποιήσεις geofence';

  @override
  String get legacyUiac8b906fca => 'Στόχος οχήματος';

  @override
  String get legacyUib644561145 => 'Τηλεμετρική Λογιστική';

  @override
  String get legacyUi7840676a23 => 'Τηλεμετρία Λογισμικού';

  @override
  String get legacyUi4ee3736ca6 =>
      'Αυτή η δράση δεν μπορεί να ανακληθεί. Ο οδηγός και οι σχετικές εργασίες θα αφαιρεθούν.';

  @override
  String get legacyUi3575c0aec8 =>
      'Αυτή η ενέργεια αφαιρεί μόνιμα τον υποχρήστη και ανακαλεί την πρόσβαση του οχήματος. Αυτό δεν μπορεί να απορριφθεί.';

  @override
  String get legacyUi7f3d98b829 =>
      'Αυτός ο σύνδεσμος δεν μπορεί να διαγραφεί επειδή λείπει το αναγνωριστικό του.';

  @override
  String get legacyUi4e81e87c37 =>
      'Αυτό διαγράφει μόνιμα δεδομένα παλαιότερα από την περίοδο διατήρησης. Δεν μπορεί να αποσυρθεί.';

  @override
  String get legacyUid8b029df5c =>
      'Αυτός ο δημόσιος σύνδεσμος παρακολούθησης θα σταματήσει αμέσως. Αυτή η δράση δεν μπορεί να ανακληθεί.';

  @override
  String get legacyUida735ce16c =>
      'Αυτή η έκθεση δεν είναι διαθέσιμη για το λογαριασμό σας.';

  @override
  String get legacyUidf3e8a5fdd =>
      'Αυτό το εισιτήριο είναι κλειστό ή επιλύεται. Οι απαντήσεις είναι αναπηρικές.';

  @override
  String get legacyUif9c732c3c6 =>
      'Το εισιτήριο αυτό είναι κλειστό. Η απάντηση μπορεί να ανοίξει ξανά ή να μετακινηθεί στο In Progress με βάση τη συμπεριφορά backend.';

  @override
  String get legacyUif3a8370f38 => 'Συνολικά έσοδα';

  @override
  String get legacyUie273941b29 => 'Συνολικά για το νόμισμα';

  @override
  String get legacyUiaa7d3d7dd9 => 'Ιστορία συναλλαγών';

  @override
  String get legacyUib174443b0e => 'Συναλλαγές και έσοδα';

  @override
  String get legacyUi9dda9aa776 => 'ΤΡΙΠ';

  @override
  String get legacyUic948ed8076 => 'ΤΡΙΑΔΕΣ ΑΠΟΔΕΙΞΕΙΣ';

  @override
  String get legacyUid67a44f68d =>
      'Προσπαθήστε να προσαρμόσετε τα φίλτρα ή την περιοχή ημερομηνίας.';

  @override
  String get legacyUi078f02fe7b => 'Δεν είναι σε θέση να φορτώσει έγγραφα';

  @override
  String get legacyUi3b37311cd6 => 'Αδυναμία να φορτώσει την ιστορία';

  @override
  String get legacyUicaa5bd27e5 => 'Δεν μπορεί να φορτώσει τα αρχεία';

  @override
  String get legacyUi92078d350e => 'Αδυναμία να πληρώσει τα έξοδα';

  @override
  String get legacyUi5db77ece1a => 'Δεν μπορώ να φορτώσω το προφίλ';

  @override
  String get legacyUi081863e321 => 'Δεν μπορώ να φορτώσω εισιτήρια';

  @override
  String get legacyUi11f14b7638 =>
      'Ενημέρωση της εταιρικής ταυτότητας και των κοινωνικών συνδέσεων.';

  @override
  String get legacyUieb58c61a89 =>
      'Ενημέρωση προσωπικών και διευθύνσεων λεπτομερειών. Οι αλλαγές αποθηκεύονται μόνο όταν επιβεβαιώνετε.';

  @override
  String get legacyUid19cf73ae1 => 'ενημερώθηκε ';

  @override
  String get legacyUi9db8e8ec0b =>
      'Χρησιμοποιήστε τη λίστα οχημάτων ζωντανού χάρτη, στη συνέχεια επιλέξτε το κατώτατο όριο στάσης και την ώρα ημερομηνίας.';

  @override
  String get legacyUid337d1a0d6 => 'Προβλέψεις μεταβλητών';

  @override
  String get legacyUi63dfad55e0 => 'Πληροφορίες οχημάτων';

  @override
  String get legacyUi7f4567c8c2 => 'Ζωντανή κατάσταση οχήματος';

  @override
  String get legacyUiceedc505bd => 'Όχημα Κατάσταση';

  @override
  String get legacyUi1f41948d84 => 'Εκδήλωση Οχήματος';

  @override
  String get legacyUid3aee04e65 => 'Οδηγός Geofence Matrix';

  @override
  String get legacyUiefd8355920 => 'Προβολή Όλα';

  @override
  String get legacyUi50ad3280e1 => 'Βλέπε οχήματα';

  @override
  String get legacyUi2c3c7c93f8 =>
      'Προβολή πληρωμών, πιστώσεων, χρεώσεων και αρχείων τιμολόγησης.';

  @override
  String get legacyUi7d9ff4f0de => 'Ορατότητα';

  @override
  String get legacyUi79c6a6033a => 'Εμφάνιση στο admin';

  @override
  String get legacyUied0069155f => 'Ορατό από τον χρήστη';

  @override
  String get legacyUia56d85fb20 =>
      'Τα προγράμματα περιήγησης στο διαδίκτυο απαιτούν από τον εξυπηρετητή να επιτρέπει τα αιτήματα διασταύρωσης προέλευσης (CORS). Εάν η σύνδεση αποτύχει με ένα σφάλμα σύνδεσης, ενεργοποιήστε το CORS στον διακομιστή σας.';

  @override
  String get legacyUi4dd079044f => 'Ολόκληρο το ταξίδι';

  @override
  String get legacyUi4515b6c7b7 => 'Η μέρα σου';

  @override
  String get legacyUi50f19ac0b4 =>
      'Τα έγγραφα και τα έγγραφά σας μοιράζονται από τον διαχειριστή στόλου σας.';

  @override
  String get legacyUi4e697d55ce =>
      'συναλλαγές σας με τον ιδιοκτήτη του λογισμικού.';

  @override
  String get legacyUi678830983a => '- payload διακόπηκε για εμφάνιση -';

  @override
  String legacyUi1e22f79cd9(Object value1) {
    return 'Φορτηγά $value1';
  }

  @override
  String legacyUi57fdb35e30(Object value1) {
    return '$value1 Ανεξάρτητο';
  }

  @override
  String legacyUi1fd3e5084a(Object value1) {
    return '$value1 Βρέθηκαν';
  }

  @override
  String get legacyUie16f97dcfd => 'Καθαρή ιστορία';

  @override
  String legacyUiabd4cd39b9(Object value1) {
    return '$value1 Σημεία';
  }

  @override
  String legacyUi90eaac7e8b(Object value1) {
    return '$value1 ΣΤΑΘΜΙ';
  }

  @override
  String legacyUi865d65baea(Object value1) {
    return '$value1 ΕΠΙΒΑΛΛΟΝ';
  }

  @override
  String legacyUi7326be7e87(Object value1, Object value2) {
    return '$value1 $value2 Μαξ';
  }

  @override
  String legacyUi5fd7f54937(Object value1, Object value2) {
    return '$value1 $value2 ΑΒΓ';
  }

  @override
  String legacyUi5f2ee53a4c(Object value1) {
    return '$value1 ΠΡΟΣΦΥΓΗ';
  }

  @override
  String legacyUi5c24a04874(Object value1) {
    return '$value1 ΕΠΙΒΑΛΛΗ';
  }

  @override
  String legacyUi2b4b82c8bb(Object value1) {
    return 'Διάρκεια: $value1';
  }

  @override
  String legacyUi27a82a7136(Object value1) {
    return '$value1 Οδηγός';
  }

  @override
  String legacyUi92edf7854b(Object value1) {
    return '$value1Οχήματα';
  }

  @override
  String get legacyUi5d12bd5355 => 'Αναπαραγωγή';

  @override
  String get legacyUi4e39567064 => 'Σημείωση (προαιρετική)';

  @override
  String get legacyUi932fc13e7f => 'Τίτλος (Επιλογή';

  @override
  String legacyUi2c904359f5(Object value1) {
    return 'Το αρχείο υπερβαίνει το όριο $value1 MB';
  }

  @override
  String legacyUi66db457b99(Object value1) {
    return 'Μη υποστηριζόμενη μορφή. Αξιολόγηση: $value1';
  }

  @override
  String get legacyUia7cf7b25a7 => 'αντικαταστάθηκε';

  @override
  String legacyUidf1d5f2730(Object value1) {
    return 'Στείλτε email στο $value1';
  }

  @override
  String get legacyUi044b852f30 => 'Εμφάνιση κωδικού πρόσβασης';

  @override
  String get legacyUie40123b4e7 => 'Κρύψτε τον κωδικό πρόσβασης';

  @override
  String get legacyUi82f47c3d4d => 'Ελεγχόμενο email';

  @override
  String get legacyUib1a273086c => 'WhatsApp Επαλήθευση';

  @override
  String legacyUi908e5c8ce5(Object value1) {
    return 'Έκλεισε από το $value1';
  }

  @override
  String get legacyUi33ce417454 => 'Φόρτωση…';

  @override
  String get legacyUi71ae0ec96e => 'Δεν κατάφερε να φορτώσει - retry';

  @override
  String get legacyUi67c4d0506a => 'Δεν εφαρμόζεται';

  @override
  String get legacyUia0b1fb2afb =>
      'Εμφάνιση επιβεβαιώνοντας τον κωδικό πρόσβασης';

  @override
  String get legacyUie2196c3942 => 'Κρύψτε επιβεβαιώστε τον κωδικό πρόσβασης';

  @override
  String get legacyUi7c073937c6 => 'OTP Στείλτε το email σας';

  @override
  String get legacyUi8532209c49 => 'OTP Στείλτε μέσω WhatsApp';

  @override
  String get legacyUi0d455a4e26 => 'Ελέγξτε το email';

  @override
  String get legacyUi9cb68a6dd3 => 'Ελέγξτε το WhatsApp';

  @override
  String legacyUi8cf58d99c1(Object value1) {
    return 'Από το $value1';
  }

  @override
  String legacyUif41a1a65a6(Object value1) {
    return 'Το $value1';
  }

  @override
  String legacyUia801634da8(Object value1) {
    return '$value1 διαγράφηκε.';
  }

  @override
  String legacyUi73f15343e6(Object value1) {
    return 'Υπογράφηκε το $value1.';
  }

  @override
  String get legacyUi48138f08cd => 'Απαλλαγή από διαχειριστή';

  @override
  String get legacyUif9494a277e => 'Ενεργοποίηση διαχειριστή';

  @override
  String get legacyUi13a84a7390 => 'Ο διαχειριστής ενεργοποιεί.';

  @override
  String get legacyUi8181bbb7c7 => 'Ο διαχειριστής απενεργοποιήθηκε.';

  @override
  String get legacyUid65ded9428 => 'Απενεργοποίηση';

  @override
  String get legacyUi92ef08325a => 'Ενεργοποίηση';

  @override
  String get legacyUiacfd05ab80 => 'Μη επαληθευμένο email';

  @override
  String get legacyUi23c9dd8809 =>
      'Δεν είναι σε θέση να φορτώσει τα οχήματα. Ρετρό';

  @override
  String legacyUib089c07088(Object value1) {
    return 'GMT $value1';
  }

  @override
  String legacyUi73585fdb6f(Object value1) {
    return 'Εισαγωγή $value1';
  }

  @override
  String get legacyUi410bebb5ea => 'Αδυναμία φόρτωσης εγγράφων. Ρετρό';

  @override
  String get legacyUi7f10270c45 =>
      'Δεν είναι δυνατόν να φορτώσετε τύπους εγγράφων. Ρετρό';

  @override
  String get legacyUid4c2792a72 => 'Κρυμμένη';

  @override
  String get legacyUi1b7cd8a9bf => 'Έγγραφο ενημερώθηκε.';

  @override
  String get legacyUi895a77b095 => 'Έγγραφο μεταφορτώθηκε.';

  @override
  String get legacyUief6604a13d => 'Επεξεργασία Έγγραφο';

  @override
  String get legacyUif6769b696e => 'προστέθηκαν πιστωτικές μονάδες.';

  @override
  String get legacyUib16dd3b790 => 'πιστωτικές μονάδες που αφαιρούνται.';

  @override
  String get legacyUie890b12b34 =>
      'Κανένας λογαριασμός δεν ταιριάζει με τα φίλτρα σας';

  @override
  String get legacyUib71113c83a =>
      'Δεν βρέθηκαν χρεώσεις για αυτό το admin. Δοκιμάστε να καθαρίσετε τα φίλτρα.';

  @override
  String get legacyUi472af48c6d =>
      'Εγγραφή μιας χειροκίνητης πληρωμής για να ξεκινήσετε.';

  @override
  String legacyUi46f7e02bd0(Object value1) {
    return '$value1 ΕΠΙΛΟΓΕΣ';
  }

  @override
  String legacyUi70d9eead51(Object value1) {
    return 'Το θέμα πρέπει να είναι $value1 χαρακτήρες ή λιγότερο.';
  }

  @override
  String legacyUifee6584f1b(Object value1) {
    return 'Η περιγραφή πρέπει να είναι $value1 χαρακτήρες ή λιγότερο.';
  }

  @override
  String legacyUi830e676993(Object value1) {
    return 'Μπορείτε να ανεβάσετε μέχρι και $value1 αρχεία.';
  }

  @override
  String legacyUi4e5f407ec5(Object value1) {
    return 'Αφαίρεση αρχείων: $value1';
  }

  @override
  String legacyUib5d0b873d0(Object value1) {
    return 'Αφαίρεση αρχείων που δεν υποστηρίζονται: $value1';
  }

  @override
  String legacyUid1740cec1d(Object value1) {
    return 'Μέγεθος αρχείου μεγαλύτερο από 5MB: $value1';
  }

  @override
  String legacyUie33e0ec27a(Object value1) {
    return 'Η απάντηση πρέπει να είναι $value1 χαρακτήρες ή λιγότερο.';
  }

  @override
  String legacyUid9e484645b(Object value1) {
    return 'Το εισιτήριο είναι ήδη $value1';
  }

  @override
  String legacyUiebbf66ef0e(Object value1, Object value2) {
    return 'Από: $value1$value2';
  }

  @override
  String legacyUi94cf932307(Object value1) {
    return 'Δημιουργία $value1';
  }

  @override
  String legacyUib5ae5701b9(Object value1) {
    return 'ενημερώθηκε$value1';
  }

  @override
  String legacyUi1a150ff203(Object value1) {
    return 'Κλείνει $value1';
  }

  @override
  String get legacyUiec6952e09b => 'Ενημέρωση';

  @override
  String legacyUi190040d9d3(Object value1) {
    return 'Μερικά αρχεία είναι μεγαλύτερα από 5MB και έχουν αφαιρεθεί$value1.';
  }

  @override
  String legacyUi2a432bdd06(Object value1) {
    return 'Τοπικός Σύλλογος: $value1';
  }

  @override
  String get legacyUi3adb8e50db =>
      'Δημιουργήστε ένα μέλος της ομάδας για να ξεκινήσετε.';

  @override
  String legacyUiabad5c010f(Object value1) {
    return '$value1 Αδειοδότηση';
  }

  @override
  String get legacyUifb91e24fa5 => 'Ενημέρωση';

  @override
  String get legacyUia9d4f0d3b6 => 'Δεν είναι δυνατή η ενημέρωση των αδειών';

  @override
  String get legacyUi918bffea2f => 'Εμφάνιση του τρέχοντος κωδικού πρόσβασης';

  @override
  String get legacyUifa0245c379 => 'Κρύψτε τον τρέχοντα κωδικό πρόσβασης';

  @override
  String get legacyUi9a569782b5 => 'Εμφάνιση νέου κωδικού πρόσβασης';

  @override
  String get legacyUiaa10918381 => 'Κρύψτε νέο κωδικό πρόσβασης';

  @override
  String get legacyUi39b0c83afa =>
      'Εμφάνιση επιβεβαιώνοντας νέο κωδικό πρόσβασης';

  @override
  String get legacyUiea6f8ea221 =>
      'Κρύψτε επιβεβαιώστε το νέο κωδικό πρόσβασης';

  @override
  String legacyUie30362677c(Object value1) {
    return '$value1 καταχωρήσεις';
  }

  @override
  String legacyUi060250e9ba(Object value1) {
    return '$value1 Ετικέτες';
  }

  @override
  String get legacyUi53e337d44c => 'Σώστε το σχέδιο';

  @override
  String get legacyUi4fc636d1bb => 'Το πρόγραμμα ενημερώνεται.';

  @override
  String get legacyUidc5a367e83 => 'σχέδιο που δημιουργήθηκε.';

  @override
  String get legacyUi2325fc9152 => 'Δεν υπάρχουν διαθέσιμα είδη οχημάτων';

  @override
  String get legacyUi4e4664e8e9 => 'Επιλέξτε Τύπος οχήματος';

  @override
  String get legacyUi37282b63dd => 'Φόρτωση Users…';

  @override
  String get legacyUide2b4561e4 => 'Δεν κατάφερε να φορτώσει τους χρήστες';

  @override
  String get legacyUif1b918acaf => 'Δημιουργία ή επιλογή πρωτογενούς χρήστη';

  @override
  String get legacyUic96ec8c8a6 => 'Δεν υπάρχουν διαθέσιμες συσκευές';

  @override
  String get legacyUieeed87c94b => 'Επιλογή GPS συσκευών';

  @override
  String get legacyUie5a3dc6c41 => 'Δεν υπάρχουν διαθέσιμα σχέδια';

  @override
  String get legacyUi509d83b55f => 'Επιλογή σχεδίου τιμολόγησης';

  @override
  String legacyUi91c69c8c0d(Object value1) {
    return 'Το όχημα «$value1» δημιουργήθηκε.';
  }

  @override
  String get legacyUi048e2d12ad => 'Το όχημα απενεργοποιήθηκε.';

  @override
  String get legacyUib042915cc0 => 'Το όχημα ενεργοποιήθηκε.';

  @override
  String get legacyUi3741f56c60 => 'Δημιουργία αισθητήρα';

  @override
  String get legacyUi996e719712 => 'Σώστε τον αισθητήρα';

  @override
  String get legacyUiaa9bf6a127 => 'Η υπηρεσία δεν μπορεί να ενημερωθεί';

  @override
  String legacyUif17fe09e18(Object value1) {
    return '$value1 Ετήσια ανανέωση της κάλυψης';
  }

  @override
  String get legacyUid55d13471f => 'Η ετήσια ανανέωση απέτυχε';

  @override
  String get legacyUi2caa5892b7 => 'Η ψηφοφορία…';

  @override
  String get legacyUid56ae084ba => 'Επεξεργασία Έγγραφο';

  @override
  String get legacyUi47396c4fcf => 'Δημιουργήστε έναν οδηγό για να ξεκινήσετε.';

  @override
  String get legacyUie4c5584c2a => 'Ο οδηγός ενεργοποιήθηκε.';

  @override
  String get legacyUi255f9b5d50 => 'Ο οδηγός απενεργοποιήθηκε.';

  @override
  String legacyUi2c5ad08780(Object value1) {
    return 'ΕΠΙΔΟΜΑΤΑ: $value1';
  }

  @override
  String get legacyUifc3606d535 => 'Απαγορεύεται ο οδηγός';

  @override
  String get legacyUic82a768102 => 'Ενεργοποίηση οδηγού';

  @override
  String legacyUi3c2dd46009(Object value1) {
    return '$value1 (Τρέχουσα)';
  }

  @override
  String get legacyUi9e9d25ea74 => 'Επιλέξτε πρώτα τη χώρα';

  @override
  String get legacyUi789073b300 => 'Επιλέξτε πρώτα το κράτος';

  @override
  String get legacyUie0c7a349f8 => 'Αφαιρέστε όλα τα φίλτρα';

  @override
  String get legacyUi30a4c62f4d => 'Επιλέξτε όλα τα φίλτρα';

  @override
  String get legacyUi303e32bfd9 =>
      'Επιβεβαιώθηκε η πληρωμή και ανανεώθηκε η υπηρεσία';

  @override
  String get legacyUiad3c7489f5 => 'Ακύρωση αίτησης ανανέωσης';

  @override
  String get legacyUi91027c0a9a => 'Η αίτηση δεν μπορεί να ενημερωθεί';

  @override
  String get legacyUi3fb82cbe4b => 'Αναζήτηση εισιτηρίων χρηστών';

  @override
  String get legacyUi3263ab8929 => 'Αναζητήστε τα εισιτήρια μου';

  @override
  String get legacyUi24cae41f13 => 'Ενεργοποιήθηκε ο χρήστης.';

  @override
  String get legacyUi48d348ab09 => 'Χρήστης απενεργοποιήθηκε';

  @override
  String legacyUi515200de54(Object value1) {
    return 'Ελάχιστο $value1 χαρακτήρες';
  }

  @override
  String get legacyUiea03fca475 => 'Επιλέξτε πρώτα μια χώρα';

  @override
  String get legacyUi01d9797a19 => 'Κανένα κράτος διαθέσιμο';

  @override
  String get legacyUic234150a07 => 'Επιλέξτε μια χώρα';

  @override
  String get legacyUida9ca145a1 => 'Επιλέξτε πρώτα μια χώρα';

  @override
  String get legacyUi12fb8b7d21 => 'Δεν υπάρχουν διαθέσιμες πόλεις';

  @override
  String get legacyUia8ab373cf7 => 'Επιλέξτε μια πόλη';

  @override
  String legacyUi99c1db6636(Object value1) {
    return 'Δημιουργήθηκε από τον χρήστη «$value1».';
  }

  @override
  String get legacyUi6ea66e7cf8 => 'Δεν υπάρχουν επιλεγμένοι οδηγοί';

  @override
  String get legacyUi6b4d2e8347 =>
      'Κανένας οδηγός δεν ταιριάζει με την αναζήτηση σας';

  @override
  String legacyUic7a9755928(Object value1) {
    return 'Άδεια $value1';
  }

  @override
  String get legacyUi530530a405 => 'Δεν υπάρχουν διαθέσιμοι οδηγοί';

  @override
  String legacyUied9f265a0a(Object value1) {
    return 'Αναζήτηση $value1…';
  }

  @override
  String get legacyUia269afc99c => 'Δεν βρέθηκαν εισιτήρια';

  @override
  String get legacyUifd0ab9a284 =>
      'Κανένα εισιτήριο δεν ταιριάζει με την αναζήτηση σας';

  @override
  String legacyUic93cd16b9b(Object value1) {
    return 'Τελευταία $value1';
  }

  @override
  String legacyUib68af38cf0(Object value1) {
    return 'Το εισιτήριο είναι $value1';
  }

  @override
  String get legacyUi9ddc709693 => 'Απαλλαγή χρήστη';

  @override
  String get legacyUiaebaaf50f8 => 'Ενεργοποίηση χρήστη';

  @override
  String get legacyUi8ed321fdf0 => 'Δεν είναι σε θέση να αποθηκεύσει άδειες';

  @override
  String get legacyUi51c4b07667 =>
      'Κανένα όχημα δεν ταιριάζει με την αναζήτηση σας';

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
    return 'ΕΠΙΛΟΓΗ $value1';
  }

  @override
  String get legacyUif0dc6b09f8 => 'Δεν υπάρχουν διαθέσιμα οχήματα';

  @override
  String get legacyUi39d436aaba => 'Δεν εκκρεμεί';

  @override
  String get legacyUic15c47e4c9 =>
      'Αναζήτηση IMEI, τύπος συσκευής, αριθμός SIM…';

  @override
  String get legacyUibc139b1c14 => 'Αναζήτηση SIM, IMSI, ICCID, προμηθευτής…';

  @override
  String get legacyUiaa729739dd => 'Δεν βρέθηκαν συσκευές';

  @override
  String get legacyUi679d782d32 => 'SIM Εμφανίσεις';

  @override
  String get legacyUi613b9215a5 => 'Προσθέστε απογραφή για να ξεκινήσετε.';

  @override
  String get legacyUi9f91b0dc33 => 'Φόρτωση Συσκευή types…';

  @override
  String legacyUi9ba6bfee17(Object value1) {
    return 'Χρησιμοποιώντας ασφαλείς προεπιλογές. $value1';
  }

  @override
  String get legacyUi2919b3cdf5 => 'Email αναμονής';

  @override
  String get legacyUidfd4099c87 => 'WhatsApp Αναρτήθηκε από';

  @override
  String legacyUif0dd87cef8(Object value1) {
    return 'Εισαγωγή στο $value1 tab';
  }

  @override
  String legacyUi364cdce6f9(Object value1) {
    return '$value1 πιστωτικές';
  }

  @override
  String get legacyUi070e328ec8 => 'Το Upload…';

  @override
  String get legacyUie8d33553f6 => 'Αλλαγή Avatar';

  @override
  String legacyUi56b3825e50(Object value1) {
    return 'Προηγούμενο άρθροΠροηγούμενο $value1';
  }

  @override
  String get legacyUi28e40daab7 => 'Αποστολή…';

  @override
  String get legacyUib707b694b2 => 'ΕΠΙΣΤΡΟΦΗ OTP';

  @override
  String legacyUia648c7bbe2(Object value1) {
    return '$value1 Πιτσέζοι';
  }

  @override
  String get legacyUidd1242a8fc => 'Υπογράφει';

  @override
  String get legacyUibbf5d78203 => 'Δεν υπογράφεται';

  @override
  String get legacyUi0e42454279 => 'Όλα Οχήματα';

  @override
  String get legacyUi12e7d6beac => 'ΑΓΝΩΣΤΗ ΠΗΓΗ';

  @override
  String get legacyUifb2269d326 => 'Δεν υπάρχουν διαθέσιμα οχήματα.';

  @override
  String get legacyUi9dd705b078 => 'Δεν υπάρχουν Οχήματα available';

  @override
  String legacyUi8879fce2e7(Object value1, Object value2) {
    return '$value1 απαγορευμένα οχήματα$value2 αποκλεισμένοι.';
  }

  @override
  String legacyUif039d146e6(Object value1) {
    return '$value1 Εισαγωγή οχημάτων';
  }

  @override
  String get legacyUi02b460b2cf => 'Δεν ταιριάζουν τα οχήματα';

  @override
  String get legacyUi537da7f70e =>
      'Όλα τα οχήματα έχουν ήδη εκχωρηθεί σε αυτόν τον υποχρήστη.';

  @override
  String get legacyUif614a2e6b5 =>
      'Δοκιμάστε ένα διαφορετικό ερώτημα αναζήτησης.';

  @override
  String get legacyUi28516f977e => 'Ο χρήστης έχει απενεργοποιηθεί.';

  @override
  String get legacyUi7841e93192 => 'Ενεργοποιείται ο χρήστης.';

  @override
  String get legacyUi87e328dc94 => 'Εκκαθάριση Αναζήτηση';

  @override
  String get legacyUi72556ffa55 => 'Οδηγός ορατός';

  @override
  String get legacyUi355f129929 => 'Κρυμμένο από τον οδηγό';

  @override
  String get legacyUib68e795ff9 => 'Αλλαγή οχήματος';

  @override
  String get legacyUi0cb329674a => 'Ορατό στα έγγραφα των χρηστών';

  @override
  String get legacyUi7ab98ca9b9 => 'Απόκρυψη από έγγραφα χρηστών';

  @override
  String get legacyUi5f22178640 => 'Ο οδηγός μπορεί να δει αυτό το έγγραφο';

  @override
  String get legacyUiaf7ad5ad5c => 'Ο οδηγός δεν μπορεί να δει αυτό το έγγραφο';

  @override
  String get legacyUib544cc3e95 => 'Όχι μη εξυπηρετούμενα οχήματα';

  @override
  String get legacyUidf10a27148 => 'Όλα τα οχήματα έχουν ήδη διατεθεί.';

  @override
  String get legacyUic3763af773 => 'Δεν ενημερώνεται';

  @override
  String get legacyUia1f5a8dbd3 => 'Δεν βρέθηκαν αισθητήρες';

  @override
  String get legacyUi6a3625800c =>
      'Δεν υπάρχουν αισθητήρες που να έχουν ρυθμιστεί για αυτό το όχημα.';

  @override
  String get legacyUi5fdd1b0855 => 'Συσκευές αισθητήρων';

  @override
  String get legacyUi2524c34a0d => 'Νέος αισθητήρας';

  @override
  String get legacyUiae7e887517 => 'Αποθήκευση…';

  @override
  String get legacyUi126eda8b21 => 'Σε λειτουργία…';

  @override
  String get legacyUi7745774c38 => 'Ο αισθητήρας δημιουργήθηκε.';

  @override
  String get legacyUi2a367dafb5 => 'Ενημερωμένη η αισθητήρα.';

  @override
  String get legacyUi4abc320492 => 'Φορτώστε το Config';

  @override
  String get legacyUic0ae8f6ea8 => 'Σώθηκε';

  @override
  String get legacyUif352418f58 => 'Φόρτωση types…';

  @override
  String get legacyUi82385d8917 => 'Φόρτωση ζωνών ώρας…';

  @override
  String get legacyUi22e6340f2c => 'Επιλέξτε ζώνη ώρας';

  @override
  String get legacyUicc4889261c => 'Ρεπορτάζ Ιστορίας';

  @override
  String get legacyUi9e8a1c5b7b => 'Φόρτωση Αισθητήρες…';

  @override
  String legacyUic0a743750e(Object value1) {
    return 'Επιλογή $value1 εκθέσεων';
  }

  @override
  String legacyUi26362a69a0(Object value1) {
    return 'ΠΡΟΣΦΟΡΑ: $value1';
  }

  @override
  String legacyUicbbef93382(Object value1) {
    return 'Σημειώσεις: $value1';
  }

  @override
  String legacyUic1d252d58b(Object value1) {
    return '$value1 - ΕΠΙΒΑΛΛΟΝ';
  }

  @override
  String legacyUidf3ab0c2d9(Object value1) {
    return 'Ημέρα: $value1';
  }

  @override
  String legacyUi20076143b6(Object value1) {
    return 'Νύχτα: $value1';
  }

  @override
  String legacyUie296339b1e(Object value1, Object value2) {
    return '$value1 Τροπία$value2';
  }

  @override
  String legacyUib4c5c14ddb(Object value1) {
    return 'Μαξ $value1 km/h';
  }

  @override
  String legacyUi491fa657c5(Object value1, Object value2) {
    return '$value1: $value2 χλμ';
  }

  @override
  String legacyUia6587e8e7b(Object value1) {
    return 'Απόσταση με το όχημα (top $value1)';
  }

  @override
  String legacyUi6eca89289b(Object value1) {
    return '$value1 km/h';
  }

  @override
  String legacyUib9a5d6824c(Object value1, Object value2) {
    return 'Geofence $value1 για $value2';
  }

  @override
  String legacyUi4d24bcb058(Object value1, Object value2) {
    return 'Περιορισμός ταχύτητας ($value1) για $value2';
  }

  @override
  String get legacyUi56a2285c5b => 'Αποθήκευση…';

  @override
  String legacyUia1f38b12bb(Object value1) {
    return '$value1 Τρόμος';
  }

  @override
  String legacyUic3b516d33c(Object value1) {
    return '$value1 Γεωργία';
  }

  @override
  String get legacyUi010f99630a => 'ΕΔΩ ΔΙΑΚΟΠΗΣΗ ΣΧΕΤΙΚΑ ΜΕ ΤΟΝ ΛΙΝΚ';

  @override
  String get legacyUibb53b1c483 => 'Νέο link';

  @override
  String legacyUi9287b718c6(Object value1) {
    return '$value1 επιλεγμένα';
  }

  @override
  String get legacyUib948ff19e4 => 'Αποκλειστική πλατεία';

  @override
  String get legacyUi85a3ef0c3f => 'Κλειδαριά πλατεία';

  @override
  String get legacyUi9dd7a6b201 => 'Δημιουργία γεωφυσικής';

  @override
  String get legacyUidccb573a71 => 'Δρόμος Σπύρος';

  @override
  String legacyUi4c91961249(Object value1) {
    return '$value1 Ράις';
  }

  @override
  String legacyUi0ff9c73519(Object value1) {
    return '$value1 Αξιολόγηση';
  }

  @override
  String legacyUifa7ec0ed62(Object value1) {
    return '$value1 Απαλλαγμένοι';
  }

  @override
  String legacyUi1483db1240(Object value1) {
    return '$value1 ΟΚ';
  }

  @override
  String legacyUi2c661fac7f(Object value1) {
    return '$value1Απέτυχε';
  }

  @override
  String get legacyUi7e613c0b85 => 'Τόπος POI';

  @override
  String get legacyUi4405592a72 => 'ΚΙΝΗΣΗ POI';

  @override
  String get legacyUi91fbb41bfb => 'Χρησιμοποιήστε αυτή τη θέση';

  @override
  String get legacyUif05f282071 => 'Χάρτης με το άνοιγμα POI';

  @override
  String get legacyUie8f485c68a =>
      'Προσπαθήστε να ρυθμίσετε τα φίλτρα ή την περιοχή ημερομηνίας.';

  @override
  String get legacyUia0c0bb9e85 =>
      'Δεν υπάρχουν διαθέσιμες συναλλαγές για αυτή την περίοδο.';

  @override
  String legacyUid7d6dade2a(Object value1) {
    return 'Επιτυχία: $value1';
  }

  @override
  String legacyUi3a0d457cee(Object value1) {
    return 'Σε εκκρεμότητα: $value1';
  }

  @override
  String legacyUi07d104432b(Object value1) {
    return 'Απέτυχε: $value1';
  }

  @override
  String get legacyUi3fb75e3bfe => 'Επαναφορά κωδικού';

  @override
  String get legacyUif99d98e85f => 'Ξεχάσατε τον κωδικό σας';

  @override
  String get legacyUi0d2afda86b => 'Ανοίγει το εργαστήριο Demo';

  @override
  String get legacyUif06ccf010d => 'Επιτυχημένο login';

  @override
  String get legacyUifc45091249 => 'Μετακίνηση σε Light Mode';

  @override
  String get legacyUic29220f958 => 'Μετακίνηση σε σκούρο mode';

  @override
  String get legacyUi257616b8e4 => 'Χωρίς αναγνώσεις ειδοποιήσεις';

  @override
  String get legacyUid2609b6af1 => 'Δεν υπάρχουν ακόμα Ειδοποιήσεις.';

  @override
  String get legacyUi04d956a670 =>
      'Τα πάντα σημειώνονται ως αναγνωρισμένα. Νέες προειδοποιήσεις θα εμφανιστούν εδώ καθώς έρχονται.';

  @override
  String get legacyUi7fe220bd95 =>
      'Οι ειδοποιήσεις οχημάτων, τα συμβάντα του συστήματος και οι ενημερώσεις λειτουργίας θα εμφανίζονται εδώ.';

  @override
  String get legacyUib2f3a86e84 => 'Διαβάστε όλα';

  @override
  String get legacyUicbf6939e9e => 'Σημειώσεις…';

  @override
  String get legacyUi8958e22c23 => 'Μαρκ Όλες οι αναγνώσεις';

  @override
  String legacyUicb9ae54e8a(Object value1, Object value2) {
    return 'Εμφάνιση $value1 από $value2';
  }

  @override
  String legacyUie5b28b8ae4(Object value1, Object value2) {
    return 'Σελίδα $value1 από $value2';
  }

  @override
  String get legacyUic1d317a815 => 'Χωρίς εισιτήρια';

  @override
  String get legacyUiae9e814889 => 'Χωρίς εισιτήρια';

  @override
  String get legacyUicc80739f43 =>
      'Δοκιμάστε ένα διαφορετικό φίλτρο αναζήτησης ή κατάστασης.';

  @override
  String get legacyUib1ac2d29f2 =>
      'Δημιουργήστε ένα εισιτήριο και η ομάδα θα ακολουθήσει εδώ.';

  @override
  String legacyUia6864fdac8(Object value1) {
    return '$value1 Ροζ';
  }

  @override
  String get legacyUi8f26c6520d => 'Φόρτωση';

  @override
  String legacyUie7a93c340a(Object value1) {
    return '$value1 εκδηλώσεις';
  }

  @override
  String get legacyUia4ab77ad86 => 'OpenVTS εκδηλώσεις';

  @override
  String get legacyUif55aae5a86 => 'IMEI Ανεξάρτητο';

  @override
  String get legacyUib8eb4a7ee3 => 'Φορτώνοντας εντολές…';

  @override
  String get legacyUif7933da683 => 'Δεν υπάρχουν συμβατές εντολές';

  @override
  String get legacyUi4be4430e57 => 'Επιλογή εντολών';

  @override
  String legacyUi70ac5dd63e(Object value1) {
    return 'Ετικέτες ΧΡΟΝΙΚΟ ($value1)';
  }

  @override
  String legacyUi24d8fbef9d(Object value1, Object value2) {
    return '$value1 ${value2}x';
  }

  @override
  String legacyUibde2a7e880(Object value1, Object value2, Object value3) {
    return 'Σελίδα $value1 από $value2 · $value3 ταξίδια';
  }

  @override
  String legacyUi08343b3fe7(Object value1) {
    return '$value1 ΕΠΙΛΟΓΗ';
  }

  @override
  String legacyUi843b148bbc(Object value1) {
    return 'ΕΔΩ $value1';
  }

  @override
  String legacyUi46d11990c5(Object value1) {
    return 'Ενημερωμένη σελίδα $value1';
  }

  @override
  String legacyUiecd87f34a4(Object value1) {
    return 'Σου λείπει το $value1;';
  }

  @override
  String legacyUi666b616488(Object value1) {
    return 'Εξέλιξη $value1';
  }

  @override
  String get legacyUic7ac551ef0 => 'Διαγραφή…';

  @override
  String legacyUi27015ac78b(Object value1, Object value2) {
    return '$value1 αναγνώσεις · Τελευταία $value2 ειδοποιήσεις';
  }

  @override
  String legacyUi46b0a7d4ca(Object value1, Object value2) {
    return '$value1 / $value2 στάσεις ολοκληρωμένες';
  }

  @override
  String get legacyUidc7f2c3785 => 'Ημερομηνία μη διαθέσιμη';

  @override
  String get legacyUib11b062b52 => 'Αναβάθμιση trip proof';

  @override
  String get legacyUi8f1a9ca44a => 'PDF, JPG, PNG ή WebP · Μέχρι 5.MB';

  @override
  String get legacyUi91df716a6b =>
      'PDF, JPG, PNG, WebP, DOC ή DOCX · Μέχρι 5.MB';

  @override
  String get legacyUid921a79afa => 'Το Upload…';

  @override
  String legacyUiba9b85b92a(Object value1) {
    return 'Τελευταία ενημέρωση $value1';
  }

  @override
  String legacyUib9f8dfe265(Object value1) {
    return 'Απόσταση σήμερα: $value1';
  }

  @override
  String legacyUif0ea529a1a(Object value1) {
    return '$value1 ημέρες';
  }

  @override
  String legacyUi387c4ee271(Object value1, Object value2) {
    return '$value1 · $value2 ημέρες';
  }

  @override
  String get legacyUideba3e1d0f => 'Σύντομη αναφορά';

  @override
  String get legacyUia7d0c36803 => 'Τελευταίο καθαρισμό';

  @override
  String legacyUia24243eb0c(Object value1) {
    return 'Σελίδες ($value1)';
  }

  @override
  String get legacyUic74a3012a0 => 'Έλεγχος κατάστασης…';

  @override
  String get legacyUie991a76914 => 'ΑΓΝΩΣΤΟ ΣΤΑΘΜΟ';

  @override
  String get legacyUia722bd6476 =>
      'Ανάπτυξη πλατφόρμας σε χρήστες, οχήματα και άδειες.';

  @override
  String legacyUi852c487a99(Object value1) {
    return 'ΠΕΡΙΟΔΙΚΗ ΑΞΙΟΛΟΓΗΣΗ $value1';
  }

  @override
  String legacyUic44efcae53(Object value1) {
    return 'Αφαιρέστε το $value1 από την πλατφόρμα;? Αυτή η δράση δεν μπορεί να ανακληθεί.';
  }

  @override
  String legacyUicac4f1ac56(Object value1) {
    return '$value1 ΑΔΜΗΤΗΣ';
  }

  @override
  String legacyUi68401f3c9e(Object value1, Object value2) {
    return 'ΑΒΓ $value1 $value2 ανά συναλλαγή';
  }

  @override
  String get legacyUi526698fef7 => 'Δεν είναι σε θέση να ανανεώσει τα οχήματα.';

  @override
  String legacyUie9b7179dd3(Object value1) {
    return 'Ετικέτες ($value1)';
  }

  @override
  String get legacyUiefd8314874 =>
      'Δεν είναι σε θέση να ανανεώσετε τα έγγραφα.';

  @override
  String get legacyUie214b8a299 => 'Έγγραφο';

  @override
  String legacyUidb4675bc22(Object value1) {
    return 'Εξισορρόπηση $value1';
  }

  @override
  String legacyUi16be827cb6(Object value1) {
    return 'Όχημα$value1';
  }

  @override
  String get legacyUibd5caf1601 =>
      'Η παρακολούθηση μπλοκάρει το όριο άδειας χρήσης του λογισμικού.';

  @override
  String get legacyUid8663517be => 'Τελευταία αναθεώρηση: -';

  @override
  String get legacyUi1be0035c25 => 'δική μας';

  @override
  String get legacyUi5f1184f7df => 'Παγκόσμια';

  @override
  String get legacyUif5f940cfe2 => 'Αποθηκεύστε άδειες';

  @override
  String legacyUi8a9135d5ad(Object value1) {
    return '$value1% Συλλέγονται';
  }

  @override
  String legacyUi3b0c54fa00(Object value1) {
    return 'Προγραμματισμός $value1';
  }

  @override
  String legacyUi16ff2e7fa9(Object value1) {
    return 'ΔΕΛΤΙΟ $value1';
  }

  @override
  String legacyUi4956298616(Object value1, Object value2) {
    return '$value1 ΕΚΔΟΣΕΙΣ $value2';
  }

  @override
  String legacyUi120d777276(Object value1) {
    return 'Πληρωμή $value1';
  }

  @override
  String legacyUi617d0ebe3d(Object value1, Object value2) {
    return '$value1 από $value2 σχέδια';
  }

  @override
  String get legacyUi25422daedb => 'Ανεξάρτητο όχημα';

  @override
  String legacyUicbbe928bb9(Object value1) {
    return 'Ετήσια κάλυψη: $value1';
  }

  @override
  String legacyUiec60ebb81f(Object value1) {
    return 'Πελάτες: $value1';
  }

  @override
  String legacyUiced28bc228(Object value1) {
    return 'Πιστωτικές μονάδες: $value1';
  }

  @override
  String get legacyUic1a90693df => 'Ενεργός ζωντανή παρακολούθηση';

  @override
  String legacyUi4bdc33e519(Object value1, Object value2) {
    return '$value1 · $value2 ημέρες';
  }

  @override
  String get legacyUi889f282a7d => 'Επιλέξτε ημερομηνία και ώρα';

  @override
  String get legacyUi83cbbbc297 => 'Αποθηκεύστε αλλαγές στην υπηρεσία';

  @override
  String get legacyUi69feaaf8cd => 'Όλες οι ημερομηνίες';

  @override
  String get legacyUi0c6c4102d4 => 'ΕΠΙΛΟΓΙΚΑ';

  @override
  String legacyUic57882f9c9(Object value1) {
    return 'Κατάσταση: $value1';
  }

  @override
  String legacyUiae3c1f8817(Object value1) {
    return 'Στείλτε την εντολή στο $value1;';
  }

  @override
  String legacyUic51f739b4e(Object value1) {
    return 'Χρησιμοποιούμενοι χρήστες ($value1)';
  }

  @override
  String get legacyUibc7819b34f => 'Άγνωστο';

  @override
  String legacyUi46aece3259(Object value1) {
    return 'Αφαιρέστε το $value1 από αυτό το όχημα;';
  }

  @override
  String legacyUi3d2bb84b75(Object value1, Object value2) {
    return 'Ζωντανή Αξία: $value1 $value2';
  }

  @override
  String legacyUieb3a3daafa(Object value1) {
    return 'Κωδικός: $value1';
  }

  @override
  String legacyUi93aa5178d6(Object value1) {
    return 'Τύπος εγγράφου: $value1';
  }

  @override
  String legacyUi0e12da1c5e(Object value1) {
    return 'Αρχείο: $value1';
  }

  @override
  String legacyUi3ce1585208(Object value1) {
    return 'ΕΠΙΛΟΓΗ: $value1';
  }

  @override
  String legacyUiaeafae8a12(Object value1) {
    return 'Εμφάνιση: $value1';
  }

  @override
  String legacyUi39d7217391(Object value1) {
    return 'Ετικέτες: $value1';
  }

  @override
  String legacyUi4439ddf5a2(Object value1) {
    return 'Δημιουργήθηκε: $value1';
  }

  @override
  String legacyUid5c6adaee3(Object value1) {
    return 'Αφαιρέστε το $value1 από αυτό το πρόγραμμα οδήγησης;';
  }

  @override
  String get legacyUieb7eb7a819 => 'Επιλέξτε Αρχείο';

  @override
  String get legacyUi8f8dd8dbd3 => 'Κρυμμένο από admin';

  @override
  String get legacyUi65d06317e9 =>
      'Οι χρήστες του admin μπορούν να δουν αυτό το έγγραφο';

  @override
  String get legacyUic0e9577a75 => 'Μόνο ο ιδιοκτήτης μπορεί να δει';

  @override
  String legacyUi864cf8bc08(Object value1) {
    return 'Αξιολογήσεις : $value1';
  }

  @override
  String legacyUi90d40c4249(Object value1) {
    return 'Ραβί: $value1';
  }

  @override
  String get legacyUia4d06ed284 => 'Εκδήλωση αυτοκινήτου';

  @override
  String legacyUifba61e1a50(Object value1, Object value2, Object value3,
      Object value4, Object value5, Object value6) {
    return '$value1 • $value2 • έστειλε $value3 • παραδόθηκε $value4 • αναδρομή $value5$value6';
  }

  @override
  String legacyUi9c07a085f8(Object value1, Object value2) {
    return '$value1 από $value2 συναλλαγές';
  }

  @override
  String legacyUi26b3b5dfb3(Object value1) {
    return '$value1 ΕΠΙΣΤΡΟΦΗ';
  }

  @override
  String legacyUi05563fda41(Object value1, Object value2, Object value3) {
    return 'Τίτλος: $value1 • $value2 $value3';
  }

  @override
  String legacyUi26400a7353(Object value1, Object value2) {
    return '$value1 επιλεγμένα οχήματα$value2 επιλεγμένα οχήματα';
  }

  @override
  String legacyUi8f4ab245d3(Object value1, Object value2) {
    return 'Συνολικά αυτοκίνητα: $value1 $value2';
  }

  @override
  String get legacyUi493de0b548 => 'ΕΞΑΡΤΗΤΗ ΠΡΟΒΛΗΜΑΤΑ';

  @override
  String legacyUi78218dbd5f(Object value1, Object value2, Object value3) {
    return '$value1 · $value2 · $value3 ημέρες';
  }

  @override
  String legacyUi13e7357d18(Object value1) {
    return 'Έλαβε $value1';
  }

  @override
  String get legacyUi7e72a446c4 => 'Κρυφό φίλτρο πληρωμών';

  @override
  String get legacyUi8f642c1d28 => 'Εμφάνιση φίλτρων πληρωμών';

  @override
  String legacyUi184c3f0cbb(Object value1) {
    return 'Αριθμός συναλλαγών: $value1';
  }

  @override
  String legacyUi281961b9ee(Object value1) {
    return 'Αριθμός: $value1';
  }

  @override
  String legacyUib40416c0af(Object value1) {
    return 'Τύπος πληρωμής: $value1';
  }

  @override
  String legacyUia0d65517a6(Object value1) {
    return 'Τρόπος πληρωμής: $value1';
  }

  @override
  String legacyUic2d62e9f71(Object value1) {
    return 'Αναφορά: $value1';
  }

  @override
  String legacyUib0f627962a(Object value1) {
    return 'Παροχή: $value1';
  }

  @override
  String legacyUie802a1b0a0(Object value1) {
    return 'ΠΡΟΜΗΘΕΙΑΣ: Ref $value1';
  }

  @override
  String legacyUi2751887374(Object value1) {
    return 'Από: $value1';
  }

  @override
  String legacyUi250106ee83(Object value1) {
    return 'Έως: $value1';
  }

  @override
  String legacyUi5ff8e9357b(Object value1) {
    return 'Εμφανίστηκε από: $value1';
  }

  @override
  String legacyUi7565bbdff9(Object value1) {
    return 'Όχημα$value1';
  }

  @override
  String legacyUi2b542f8050(Object value1) {
    return 'IMEI: $value1';
  }

  @override
  String legacyUi76e24a00cf(Object value1) {
    return 'Σχεδιασμός: $value1';
  }

  @override
  String legacyUi972db7d65e(Object value1) {
    return 'Κωδικός σφάλματος: $value1';
  }

  @override
  String legacyUif147c11396(Object value1) {
    return 'Απαλλαγή μηνυμάτων: $value1';
  }

  @override
  String get legacyUic3146cdbec =>
      'Δημιουργήστε ένα εισιτήριο για να ξεκινήσετε μια συνομιλία υποστήριξης.';

  @override
  String legacyUi2cbdc50885(Object value1) {
    return 'Διαγραφή του $value1 από αυτόν τον λογαριασμό διαχειριστή;';
  }

  @override
  String legacyUi073ab8a05c(Object value1, Object value2) {
    return '$value1 προσλήψεις - $value2 διαθέσιμες';
  }

  @override
  String legacyUidcc59f9fcf(Object value1) {
    return 'Επιλογή $value1';
  }

  @override
  String get legacyUi7a19b6deae => 'Δεν υπάρχουν διαθέσιμες επιλογές';

  @override
  String get legacyUif28cfb8eb0 => '1 Εισιτήριο';

  @override
  String legacyUidf08f563b7(Object value1) {
    return 'Φίλτρο προαιρετικών αρχείων, μέχρι $value1.';
  }

  @override
  String get legacyUi5f2b4010d1 => '1 Πληρωμή';

  @override
  String get legacyUi876081608a => 'Ανακαίνιση - 1 αυτοκίνητο';

  @override
  String legacyUia034f3f5e5(Object value1) {
    return 'Συνολικά $value1';
  }

  @override
  String legacyUic07d143675(Object value1) {
    return 'Επαναχρησιμοποιούμενα οχήματα ($value1)';
  }

  @override
  String legacyUiff384c8aa4(Object value1) {
    return 'Αφαιρέστε το $value1 από αυτό το χρήστη;';
  }

  @override
  String legacyUicb6d241451(Object value1, Object value2) {
    return '$value1 αρχεία - $value2 τύποι χρηστών';
  }

  @override
  String get legacyUif63f04564a => 'Τύποι χρήστη φορτώσεων';

  @override
  String get legacyUi74b1d89d85 => 'Επιλέξτε ένα αρχείο';

  @override
  String get legacyUi62783d600b => 'Εμφάνιση στα έγγραφα των χρηστών';

  @override
  String get legacyUi38fc177e28 => 'Κρυμμένο από χρήστες';

  @override
  String legacyUibce346e856(Object value1, Object value2) {
    return '$value1 χρήστες$value2';
  }

  @override
  String get legacyUi674b652fca => 'Αλλαγή ημερομηνίας';

  @override
  String get legacyUi08d0e4f72a => 'Φόρτωση transactions…';

  @override
  String get legacyUib3a56d64d2 =>
      'Κανένας λογαριασμός δεν ταιριάζει με αυτά τα φίλτρα.';

  @override
  String get legacyUi049ac820da => 'Εργασίες…';

  @override
  String legacyUie783127bc1(Object value1) {
    return 'Συμμετοχή $value1';
  }

  @override
  String legacyUieb587f7802(Object value1) {
    return 'Ενημερωμένο Προφίλ $value1';
  }

  @override
  String get legacyUi1dfc507715 =>
      'Οι αναφορές χώρας και κινητού προτύπου δεν είναι διαθέσιμες. Μπορείτε ακόμα να επεξεργαστείτε χειροκίνητα.';

  @override
  String get legacyUia7c1498ab2 =>
      'Είστε συνδρομητές των ειδοποιήσεων μέσω email προφίλ.';

  @override
  String get legacyUi77653a7db4 =>
      'Εγγραφείτε για να λαμβάνετε ενημερώσεις προφίλ και email λογαριασμού.';

  @override
  String get legacyUid3b8add13e => 'Επιλογές που δεν είναι διαθέσιμες.';

  @override
  String legacyUi08b544b680(Object value1) {
    return 'ΚΙΝΗΤΟ $value1';
  }

  @override
  String legacyUi6c783ae69f(Object value1) {
    return 'Εμφάνιση 10 από $value1 τελευταίες ειδοποιήσεις';
  }

  @override
  String get legacyUi45ef37a941 => 'Δεν παρέχεται μήνυμα.';

  @override
  String get legacyUia2ae39a298 => 'ΑΓΝΩΣΤΟ ΚΑΝΑΛΙ';

  @override
  String get legacyUiceafde86d6 => 'ΣΤΗΝ ΑΠΟΣΤΟΛΗ';

  @override
  String get legacyUi46cefb25e2 => 'Στείλτε εντολή';

  @override
  String legacyUib3d1704245(Object value1) {
    return 'Ημερήσια παράθυρα: $value1';
  }

  @override
  String legacyUi735f148a9a(Object value1) {
    return 'Τύπος: $value1';
  }

  @override
  String legacyUi828a91effc(Object value1, Object value2, Object value3) {
    return '$value1 από $value2 οχήματα • $value3 επιλεγμένα';
  }

  @override
  String legacyUia0ebdc2307(Object value1, Object value2, Object value3) {
    return '$value1 εμφανίσεις • $value2/$value3 φορτωμένο';
  }

  @override
  String legacyUi1d483a1343(Object value1) {
    return 'Αφαιρέστε το $value1 από αυτό το υπο-χρήστη;';
  }

  @override
  String legacyUi02b84d460d(Object value1) {
    return '$value1 διαθέσιμα για την υποβολή';
  }

  @override
  String get legacyUi65ad788d45 => 'Πληρωμή μη διαθέσιμη';

  @override
  String get legacyUi7bb4f2808b =>
      'Ο υπο-χρήστης μπορεί να έχει πρόσβαση στα εκχωρημένα οχήματα';

  @override
  String get legacyUi26b21a0d91 => 'Ο χρήστης είναι αναπηρικός';

  @override
  String legacyUibceb1630f0(Object value1, Object value2) {
    return '$value1 αρχεία - $value2 τύποι εγγράφων';
  }

  @override
  String get legacyUi107b9056eb => 'Τύποι φορτωτών οδηγών';

  @override
  String legacyUifd7e37cf51(Object value1, Object value2) {
    return '$value1 από τους $value2 οδηγούς';
  }

  @override
  String legacyUi14b274c7ae(Object value1, Object value2) {
    return '$value1 από $value2 οχήματα';
  }

  @override
  String legacyUi79a100acf7(Object value1) {
    return 'Αφαίρεση $value1';
  }

  @override
  String legacyUi26875fe2e3(Object value1, Object value2) {
    return '$value1 αρχεία - $value2 τύποι οχημάτων';
  }

  @override
  String legacyUi7970bd3e0b(Object value1) {
    return '$value1 δεν μπορεί να φορτωθεί.';
  }

  @override
  String get legacyUi5eaf2646c3 => 'Τύποι φορτωτικών οχημάτων';

  @override
  String get legacyUi6ca60537ae => 'Εμφάνιση στα έγγραφα του οχήματος';

  @override
  String get legacyUi4e3d045a97 => 'Κρυμμένο από τους χρήστες';

  @override
  String get legacyUid3ce77345e => 'Ιστορία του αισθητήρα';

  @override
  String legacyUi5aba89cd2f(Object value1) {
    return '$value1 αριθμοί';
  }

  @override
  String get legacyUie86a33f16a => 'Όλες οι γεωγραφικές';

  @override
  String legacyUi5321a316d0(Object value1) {
    return 'Πηγή: $value1';
  }

  @override
  String legacyUifabeb88d9c(Object value1) {
    return '$value1 επιλεγμένα';
  }

  @override
  String legacyUi343ceded71(Object value1) {
    return 'Εκδηλώσεις από Geofence (top $value1)';
  }

  @override
  String legacyUide36170209(Object value1) {
    return 'Ετικέτες ΑΡΧΙΚΗ (top $value1)';
  }

  @override
  String legacyUi019e5212ef(Object value1, Object value2) {
    return '$value1 km/h (μέγιστο όριο $value2)';
  }

  @override
  String legacyUicaae0add4a(Object value1, Object value2) {
    return '$value1 ενεργός ημέρα$value2';
  }

  @override
  String legacyUi7911e1ad0c(Object value1, Object value2) {
    return '$value1 αποτελέσματα$value2';
  }

  @override
  String legacyUi15b175bbc9(Object value1) {
    return 'Εμφανίστηκε το $value1';
  }

  @override
  String legacyUi92a50db48d(Object value1) {
    return 'Εξαγωγές $value1';
  }

  @override
  String legacyUida6472ea1a(Object value1) {
    return 'Θα συμπεριληφθούν και τα $value1 οχήματα';
  }

  @override
  String get legacyUib0c379b2f8 => 'Επιλέξτε μια ομάδα οχημάτων';

  @override
  String get legacyUi23d6943e8b => 'Επιλογή οχημάτων';

  @override
  String legacyUi47b7508acb(Object value1) {
    return 'Κεραυνός ($value1)';
  }

  @override
  String legacyUid495bed9d8(Object value1) {
    return 'Επιλέξτε όλα τα ορατά ($value1)';
  }

  @override
  String legacyUi096909f019(Object value1, Object value2) {
    return '$value1 Αυτοκίνητα$value2';
  }

  @override
  String legacyUie003b8a491(Object value1) {
    return 'Μέγιστο $value1 ημέρες για αυτόν τον τύπο αναφοράς';
  }

  @override
  String legacyUif386fe6e70(Object value1) {
    return 'Σωστός ($value1)';
  }

  @override
  String get legacyUi706049c6a9 => 'Επιλέξτε ένα αισθητήρα';

  @override
  String legacyUi2841c7f501(Object value1) {
    return 'Δεν βρέθηκαν μηνύματα για \"$value1\"';
  }

  @override
  String legacyUi8002c1aa36(Object value1) {
    return 'Χρόνος χρήσης $value1.';
  }

  @override
  String legacyUieaa190f343(Object value1) {
    return '$value1 Εύκολα';
  }

  @override
  String legacyUidc179fe07f(Object value1) {
    return 'Το όριο ταχύτητας πρέπει να είναι τουλάχιστον 1.$value1.';
  }

  @override
  String legacyUi11003e8471(Object value1) {
    return '$value1 κανάλια διανομής';
  }

  @override
  String legacyUidc7454d672(Object value1) {
    return 'Τελικά σώθηκε $value1';
  }

  @override
  String get legacyUi7968beb979 => 'Κωδικός -';

  @override
  String legacyUi0528ad37c9(Object value1, Object value2) {
    return '$value1 από $value2 Αριστερά';
  }

  @override
  String get legacyUiac2a036e38 => 'Δεν υπάρχει δραστηριότητα ακόμα';

  @override
  String legacyUi3a4361ec75(Object value1) {
    return 'Το «$value1» θα αφαιρεθεί μόνιμα.';
  }

  @override
  String get legacyUi50a9e13fce => 'Ανεπίσημη γεωγραφική';

  @override
  String legacyUi760cb5d683(Object value1, Object value2) {
    return '$value1 Σημείο $value2';
  }

  @override
  String legacyUifa6e784713(Object value1) {
    return 'Αφαίρεση #$value1';
  }

  @override
  String legacyUi27a25269f5(Object value1) {
    return 'Καθαρή ρύθμιση ($value1 m)';
  }

  @override
  String get legacyUi39706b5a17 => 'Δεν υπάρχει γεωμετρία';

  @override
  String get legacyUi1bf6cb6c45 => 'Γεωμετρία έτοιμη';

  @override
  String get legacyUi5d437ca98b =>
      'Θα υπάρξουν εκδηλώσεις για την γεωγραφική αυτή επιτυχία.';

  @override
  String get legacyUi6d8b4724c6 => 'Η γεωγραφία σταματάει.';

  @override
  String get legacyUi7e9f5c3026 => 'Σχεδιάστε τουλάχιστον 2 σημεία στο χάρτη.';

  @override
  String get legacyUi28134edb87 => 'Edit στο χάρτη';

  @override
  String get legacyUi0f873fbc31 => 'Σχεδιάστε το χάρτη';

  @override
  String legacyUi48f6c8c8ac(Object value1) {
    return '$value1μ';
  }

  @override
  String legacyUicde59da67c(Object value1) {
    return '$value1 λεπτά';
  }

  @override
  String get legacyUi4bd1e22ea7 => 'Ανεπιθύμητη διαδρομή';

  @override
  String legacyUi198f442dfb(Object value1) {
    return 'Βερνέξ $value1';
  }

  @override
  String legacyUibae08b3767(Object value1, Object value2) {
    return 'Κεφάλαιο $value1: $value2';
  }

  @override
  String get legacyUi93039e609d => 'Δεν έχει καθοριστεί';

  @override
  String get legacyUid33a96e366 => 'Πιέστε στο χάρτη';

  @override
  String get legacyUiecd575d434 =>
      'Ορατό στο ζωντανό χάρτη και τις ειδοποιήσεις εγγύτητας.';

  @override
  String get legacyUi92a172ce15 =>
      'Κρυμμένο από τις ειδοποιήσεις, παραμένει στη λίστα.';

  @override
  String get legacyUi8019307fe5 => 'Ανεξάρτητος POI';

  @override
  String get legacyUid14e0c02a9 => 'Διαθέσιμο live tracking';

  @override
  String legacyUic814ea2b6e(Object value1) {
    return 'Αρχές λειτουργίας: $value1';
  }

  @override
  String legacyUic926abedfd(Object value1) {
    return 'Περιορισμός των πελατών: $value1';
  }

  @override
  String legacyUiae0052da76(Object value1) {
    return 'Πληροφορίες για την κάλυψη παροχής λήγει: $value1';
  }

  @override
  String legacyUi633ec01c21(Object value1, Object value2) {
    return '$value1 • $value2 ημέρες';
  }

  @override
  String get legacyUicf765512cc => 'Στέλνω…';

  @override
  String get legacyUi50756f98a3 => 'Αίτηση ανανέωσης';

  @override
  String legacyUid52adacef9(Object value1) {
    return 'ΕΠΙΛΟΓΗ #$value1';
  }

  @override
  String get legacyUicfeb791a76 => 'Πληρωμένη αίτηση';

  @override
  String legacyUif0d8958371(Object value1, Object value2, Object value3,
      Object value4, Object value5) {
    return '$value1\n$value2 • $value3 ημέρες\n$value4 $value5\n\nΟ διαχειριστής σας πρέπει να επιβεβαιώσει την πληρωμή πριν από την επέκταση της υπηρεσίας.';
  }

  @override
  String get legacyUifdb17036d5 => 'OpenVTS χρήστες';

  @override
  String legacyUif7e83b3f19(Object value1) {
    return 'Επαναφορά στην προεπιλογή ($value1)';
  }

  @override
  String legacyUi54e519da7f(Object value1) {
    return 'Λάθος: $value1';
  }

  @override
  String get legacyUi7eb29d3565 => 'Ημερομηνία & Ώρα';

  @override
  String get legacyUib1deb07e61 => 'Ανοιχτή γεωστρατηγική';

  @override
  String get legacyUi1dce4bf43b => 'Ανοιχτό POI';

  @override
  String get legacyUi4a0d050737 => 'Ανοιχτή οδός';

  @override
  String get legacyUib6bd42e4e7 => 'Σε εξέλιξη';

  @override
  String get legacyUi91edf8aff9 => 'Σε ένα ταξίδι';

  @override
  String get legacyUi20c7c5522f => 'Ετοιμασία';

  @override
  String get legacyUi0a2b58e839 => 'Χωρίς ανάθεση';

  @override
  String get legacyUi6cf3d41f08 => 'Όλα τα trips';

  @override
  String get legacyUif7a616a336 => 'Η πρόσβαση μπλοκαρίστηκε';

  @override
  String get legacyUiac7b5dd3a8 => 'Ανεπιθύμητος αποδέκτης';

  @override
  String get legacyUi936d2e8552 => 'Το πρόβλημα των οχημάτων';

  @override
  String get legacyUi51cea59031 => 'Θέμα οδικού';

  @override
  String get legacyUia972b55b1a => 'Περιγράψτε το θέμα για αποστολή.';

  @override
  String get legacyUie0cdc02f99 => '12 ώρες';

  @override
  String get legacyUif910251f7c => '24ωρη ώρα';

  @override
  String get legacyUi34ce147724 => 'Αριστερά δεξιά';

  @override
  String get legacyUida502a644e => 'Δικαίωμα στην Αριστερά';

  @override
  String get legacyUiec45717e13 =>
      'Επικοινωνήστε με το γραφείο για λεπτομέρειες.';

  @override
  String get legacyUi8a783eb3d6 => 'Αναγνωρισμένη η αποστολή.';

  @override
  String get legacyUi00e1e19595 => 'Ξεκινά το ταξίδι';

  @override
  String get legacyUi0015b1903d =>
      'Τα ταξίδια συνήθως ξεκινούν από την τηλεμετρία του οχήματος. Χρησιμοποιήστε αυτό το εγχειρίδιο μόνο κατά την έναρξη του ταξιδιού.';

  @override
  String get legacyUib20bd98ae2 => 'Προσθέστε σχόλια';

  @override
  String get legacyUi42477e82cf => 'Δεν είναι σε θέση να ανοίξει την πλοήγηση.';

  @override
  String get legacyUiea0bd6ff3d => 'ΟΛΟΚΛΗΡΩΜΕΝΟΣ ΣΤΑΜΑΤΟΣ';

  @override
  String get legacyUi3d93beaa39 => 'Επιλέξτε ένα μη κενό αρχείο μέχρι 5.MB.';

  @override
  String get legacyUid2085cce0d => 'Επιλέξτε ένα αρχείο για να ανεβάσετε.';

  @override
  String get legacyUid0193e6956 => 'Επιλέξτε ένα είδος εγγράφου.';

  @override
  String get legacyUif378218081 => 'Εισάγετε τουλάχιστον 2 χαρακτήρες.';

  @override
  String get legacyUi63f72dce85 => 'Επιλογή αρχείου';

  @override
  String get legacyUi1255774559 => 'Αποστολές σήμερα';

  @override
  String get legacyUi3528465759 => 'Τελειώνοντας το trips';

  @override
  String get legacyUi28793a4155 => 'Ολοκληρώθηκε η στάση';

  @override
  String get legacyUi1683af6ce8 => 'Αναμονή σταματήσεων';

  @override
  String mobilePluralTrips(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count διαδρομές',
      one: '$count διαδρομή',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralBlockedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Εξαιρέθηκαν $count αποκλεισμένα οχήματα.',
      one: 'Εξαιρέθηκε $count αποκλεισμένο όχημα.',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralSelectedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Επιλέχθηκαν $count οχήματα',
      one: 'Επιλέχθηκε $count όχημα',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralUsers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count χρήστες',
      one: '$count χρήστης',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralActiveDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ενεργές ημέρες',
      one: '$count ενεργή ημέρα',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralResults(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count αποτελέσματα',
      one: '$count αποτέλεσμα',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count οχήματα',
      one: '$count όχημα',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count σημεία',
      one: '$count σημείο',
    );
    return '$_temp0';
  }

  @override
  String get relativeJustNow => 'Ακριβώς τώρα';

  @override
  String relativeMinutesAgo(int count) {
    return '$countμ πριν';
  }

  @override
  String relativeHoursAgo(int count) {
    return 'πριν από $count ώρες';
  }

  @override
  String relativeDaysAgo(int count) {
    return '${count}D πριν';
  }

  @override
  String get relativeYesterday => 'Χθες';

  @override
  String savingChangesForTab(String tab) {
    return '$tab Αλλαγές…';
  }

  @override
  String unsavedChangesForTab(String tab) {
    return 'Έχετε αποθηκεύσει $tab αλλαγές.';
  }

  @override
  String get saving => 'Αποθήκευση…';

  @override
  String validationRequired(String field) {
    return '$field είναι υποχρεωτικό';
  }

  @override
  String validationAscii(String field) {
    return 'Το $field πρέπει να περιέχει μόνο χαρακτήρες ASCII';
  }

  @override
  String validationMinCharacters(String field, int count) {
    return 'Το $field πρέπει να είναι τουλάχιστον $count χαρακτήρες';
  }

  @override
  String validationMaxCharacters(String field, int count) {
    return 'Το $field πρέπει να είναι $count χαρακτήρες ή λιγότεροι';
  }

  @override
  String validationMinDigits(String field, int count) {
    return 'Το $field πρέπει να είναι τουλάχιστον $count ψηφία';
  }

  @override
  String validationMaxDigits(String field, int count) {
    return 'Το $field πρέπει να είναι $count ψηφία ή λιγότερο';
  }

  @override
  String validationNumeric(String field) {
    return 'Το $field είναι αριθμητικό';
  }

  @override
  String validationMinimumCharacters(int count) {
    return 'Ελάχιστο $count χαρακτήρες';
  }

  @override
  String get validationValidEmail => 'Εισάγετε μια έγκυρη διεύθυνση email';

  @override
  String get validationValidNumber => 'Εισάγετε έναν έγκυρο αριθμό';

  @override
  String get validationNonnegativeCredits =>
      'Οι πιστώσεις δεν μπορούν να είναι αρνητικές';

  @override
  String get validationConfirmPassword =>
      'Παρακαλούμε επιβεβαιώστε τον κωδικό πρόσβασης';

  @override
  String get validationPasswordsMismatch =>
      'Οι κωδικοί πρόσβασης δεν ταιριάζουν';

  @override
  String get validationStandardVin =>
      'Το VIN πρέπει να είναι 17 αλφαριθμητικοί χαρακτήρες (εκτός από I, O, Q)';

  @override
  String get validationVinAlphanumeric =>
      'Το VIN πρέπει να περιέχει μόνο γράμματα και αριθμούς';

  @override
  String get validationThisField => 'Το πεδίο αυτό';

  @override
  String get validationFieldSimNumber => 'Αριθμός SIM';

  @override
  String get mobileDataBackup => 'Δεδομένα backup';

  @override
  String get mobileEffectiveRetention => 'Αποτελεσματική διατήρηση';

  @override
  String get mobileAdministratorLimit => 'Διοικητικό όριο';

  @override
  String get mobilePolicySource => 'Πηγή Πολιτικής';

  @override
  String mobileUseAdministratorPolicy(String value1) {
    return 'Χρήση πολιτικής διαχειριστή ($value1)';
  }

  @override
  String get mobileRetentionCleanupNotice =>
      'Η ιστορική τηλεμετρία που είναι παλαιότερη από την περίοδο διατήρησης αφαιρείται με προγραμματισμένο καθαρισμό. Η αύξηση της διατήρησης δεν αποκαθιστά τα διαγραμμένα δεδομένα.';

  @override
  String mobileRetentionLimitError(String value1) {
    return 'Η περίοδος διατήρησης δεν μπορεί να υπερβαίνει τις $value1 ημέρες.';
  }

  @override
  String get mobileRetentionLoadError =>
      'Δεν είναι δυνατή η αποθήκευση δεδομένων';

  @override
  String get mobileRetentionSaveError =>
      'Δεν είναι δυνατή η αποθήκευση δεδομένων';

  @override
  String get mobileRetentionSaved => 'Ενημερωμένη διατήρηση δεδομένων';

  @override
  String get mobileRetentionUnsupported =>
      'Ο διακομιστής επέστρεψε μια πολιτική διατήρησης που δεν υποστηρίζεται. Ο εκδότης είναι ανάπηρος.';

  @override
  String get mobileDiscardDetailChanges =>
      'Οι αλλαγές θα χαθούν. Συνεχίστε λοιπόν;';

  @override
  String get mobileLiveTrackingReconnecting => 'Η ανασυγκρότηση της ζωντανής…';

  @override
  String get mobileLastConnection => 'Τελευταία σύνδεση';

  @override
  String get mobileTeamLoadError => 'Η ομάδα δεν μπορούσε να φορτωθεί.';

  @override
  String get mobilePermissionsLoadError =>
      'Οι άδειες δεν μπορούσαν να φορτωθούν.';

  @override
  String get mobileActivityLoadError =>
      'Η δραστηριότητα δεν μπορούσε να φορτωθεί.';

  @override
  String get mobilePermissionsRetryError =>
      'Δεν είναι δυνατόν να φορτώσετε ή να αποθηκεύσετε δικαιώματα. Παρακαλώ προσπαθήστε ξανά.';

  @override
  String get mobilePermissionMaps => 'Χάρτες';

  @override
  String get mobilePermissionLandmarks => 'ΧΑΡΑΚΤΗΡΙΣΤΙΚΑ';

  @override
  String get mobilePermissionShareTracking => 'Share Tracking Σύνδεσμος';

  @override
  String get mobilePrivacyPolicyLink => 'Πολιτική Απορρήτου';

  @override
  String get mobilePageLinkError =>
      'Δεν μπορώ να ανοίξω αυτή τη σελίδα. Παρακαλώ προσπαθήστε ξανά.';

  @override
  String get mobileInvalidServerQr =>
      'Αυτός ο κώδικας QR δεν περιέχει έναν έγκυρο διακομιστή URL.';

  @override
  String get mobileServerUrlUpdated => 'URL Ενημέρωση';

  @override
  String get mobileServerUrlSaveFailed =>
      'Δεν μπορώ να αποθηκεύσω αυτό το server URL. Δοκιμάστε ξανά';

  @override
  String get mobileCameraConfigureManually =>
      'Κάμερα μη διαθέσιμη. Διαμόρφωση του server URL με μη αυτόματο τρόπο.';

  @override
  String get mobileScanServerQr => 'Σκηνή κώδικα QR Server';

  @override
  String get mobileServerQrInstruction =>
      'Σημειώστε την κάμερα σας σε έναν κωδικό QR που περιέχει το πλήρες API URL.';

  @override
  String get mobileCameraPermissionManual =>
      'Κάμερα μη διαθέσιμη. Ελέγξτε τις άδειες της κάμερας ή ρυθμίστε τη λειτουργία χειροκίνητα.';

  @override
  String get mobileCameraUnavailableDevice =>
      'Η σάρωση της κάμερας δεν είναι διαθέσιμη σε αυτή τη συσκευή.';

  @override
  String get mobileConfigureManually => 'Επαναφορά χειροκίνητα';

  @override
  String get mobileScanServerQrAction => 'Σκηνή κώδικα QR server';

  @override
  String get mobileTrackingVehicleUnavailable =>
      'Αυτό το όχημα δεν είναι διαθέσιμο ή δεν έχει πλέον εκχωρηθεί στον λογαριασμό σας.';

  @override
  String get mobileClusterSafetyDescription =>
      'Ομάδα κοντινών οχημάτων. Οι πυκνές προβολές ομαδοποιούνται αυτόματα για να διατηρηθεί η ανταπόκριση του χάρτη.';

  @override
  String get mobileWaitingForVehicle => 'Περιμένοντας το όχημα…';

  @override
  String get mobileLicenseTrackingBlocked =>
      'Δεν είναι διαθέσιμο: Απαγορεύεται η άδεια';

  @override
  String get mobileServiceTrackingBlocked =>
      'Δεν είναι διαθέσιμος: Η υπηρεσία μπλοκαρίστηκε';

  @override
  String get mobileNoTrackingDevice =>
      'Δεν έχει παραχωρηθεί συσκευή εντοπισμού';

  @override
  String get mobileVehicleTracking => 'Ακολουθία οχημάτων';

  @override
  String get mobileLastGps => 'Τελευταία GPS';

  @override
  String get mobileCurrentMonthTransactionsEmpty =>
      'Δεν υπάρχουν συναλλαγές αυτό το μήνα.';

  @override
  String get mobileViewAllHistory => 'Δείτε όλη την ιστορία';

  @override
  String get mobileTrackVehicle => 'Οχήματα Track';

  @override
  String get mobileGpsTimeUnavailable => 'GPS Χρόνος μη διαθέσιμος';

  @override
  String get mobileWaitingGps => 'GPS θέσεις για την ΕΡΤ';

  @override
  String get mobileLiveConnectionConnected => 'Ζωντανή σύνδεση συνδέεται';

  @override
  String get mobilePauseFollowVehicle => 'Διακοπή μετά το όχημα';

  @override
  String get mobileFollowVehicle => 'Παρακολούθηση οχήματος';

  @override
  String get mobileVehicleNoLocation =>
      'Αυτό το όχημα δεν έχει ακόμα έγκυρη θέση.';

  @override
  String get mobileLoadingVehicle => 'Φορτισμένο όχημα…';

  @override
  String get mobileVehicleLoadRetry => 'Αδυναμία φόρτωσης του οχήματος. Ρετρό';

  @override
  String get mobileErrorSessionExpired =>
      'Η συνεδρίασή σας έχει λήξει. Παρακαλούμε υπογράψτε ξανά.';

  @override
  String get mobileErrorAccessDenied =>
      'Δεν έχετε πρόσβαση σε αυτές τις πληροφορίες.';

  @override
  String get mobileErrorUnavailable =>
      'Οι πληροφορίες αυτές δεν είναι πλέον διαθέσιμες.';

  @override
  String get mobileErrorTimeout =>
      'Το αίτημα έχει χρονολογηθεί. Παρακαλώ προσπαθήστε ξανά.';

  @override
  String get mobileErrorRateLimit =>
      'Πάρα πολλά αιτήματα. Περιμένετε λίγο και προσπαθήστε ξανά.';

  @override
  String get mobileErrorServiceUnavailable =>
      'Οι πληροφορίες αυτές είναι προσωρινά μη διαθέσιμες. Παρακαλώ προσπαθήστε ξανά αργότερα.';

  @override
  String get mobileErrorConnection =>
      'Αδυναμία σύνδεσης . Ελέγξτε τη σύνδεση στο Internet και προσπαθήστε ξανά.';

  @override
  String get mobileErrorSecureConnection =>
      'Δεν ήταν δυνατή η δημιουργία ασφαλούς σύνδεσης. Παρακαλώ προσπαθήστε ξανά αργότερα.';

  @override
  String get mobileErrorCancelled =>
      'Το αίτημα ακυρώθηκε. Παρακαλώ προσπαθήστε ξανά.';

  @override
  String get mobileErrorRequest =>
      'Δεν είναι σε θέση να ολοκληρώσει το αίτημα. Παρακαλώ προσπαθήστε ξανά.';

  @override
  String get mobileErrorTimeZone =>
      'Δεν μπορείς να εντοπίσεις τη ζώνη ώρας. Επανεκκινήστε την εφαρμογή και προσπαθήστε ξανά.';

  @override
  String get adminLogBilling => 'Χρέωση';

  @override
  String get adminAddDevice => 'Προσθήκη Συσκευή';

  @override
  String get mobileBlockedOnPage => 'μπλοκαρισμένο στη σελίδα';

  @override
  String get mobileExpiringOnPage => 'Εξαφανίζεται στη σελίδα';

  @override
  String get validationAccountNameLetter =>
      'Το όνομα πρέπει να περιέχει τουλάχιστον ένα γράμμα';

  @override
  String get validationAccountNameCharacters =>
      'Το όνομα περιέχει άκυρους χαρακτήρες';

  @override
  String get validationAccountNameSpaces =>
      'Το όνομα δεν μπορεί να περιέχει διαδοχικά κενά';

  @override
  String get validationAccountUsernameLetter =>
      'Το όνομα χρήστη πρέπει να περιέχει τουλάχιστον ένα γράμμα';

  @override
  String get validationAccountUsernameCharacters =>
      'Το όνομα χρήστη περιέχει άκυρους χαρακτήρες';

  @override
  String get validationAccountAddressText =>
      'Η διεύθυνση περιέχει άκυρο κείμενο';

  @override
  String get validationAccountPostal =>
      'Εισάγετε έναν έγκυρο ταχυδρομικό κώδικα';

  @override
  String get mobileCreateDriverError => 'Δεν μπορεί να δημιουργήσει οδηγό.';

  @override
  String get mobileCreateSubuserError =>
      'Δεν είναι δυνατή η δημιουργία υπο-χρήστη.';

  @override
  String get mobileLabelErrorRetry => 'Δοκιμή ξανά';

  @override
  String get mobileLabelLoadMore => 'Φορτώστε περισσότερα';

  @override
  String get mobileLabelDateEnd => 'Τελειώνοντας την ημερομηνία';

  @override
  String get mobileLabelValidationScopeRequired =>
      'Επιλέξτε τουλάχιστον one Όχημα';

  @override
  String get mobileLabelFilterAlertSeverity => 'Σοβαρότητα';

  @override
  String get mobileLabelFilterAlertAckAcknowledged => 'Αναγνωρισμένος';

  @override
  String get mobileLabelFilterLogsCategory => 'Κατηγορία';

  @override
  String get mobileLabelFilterSensorSensor => 'Σαντορικός';

  @override
  String get mobileLabelCatalogDetailsTitle => 'Στοιχεία οχήματος';

  @override
  String get mobileLabelCatalogOverspeedTitle => 'Υπέρβαση ταχύτητας';

  @override
  String get mobileLabelCatalogGeofenceTitle => 'Γεωφράχτης';

  @override
  String get mobileLabelCatalogSensorTitle => 'Σαντορικός';

  @override
  String get mobileLabelKpiEngineHours => 'Ώρες μηχανών';

  @override
  String get mobileLabelKpiCritical => 'Κριτική';

  @override
  String get mobileLabelKpiAcknowledged => 'Αναγνωρισμένος';

  @override
  String get mobileLabelDetailCopied => 'αντιγράφων';

  @override
  String get mobileLabelDetailCopy => 'Αντιγραφή';

  @override
  String get mobileConfigureSensor => 'Εμφάνιση αισθητήρα';

  @override
  String get mobileCommandType => 'Τύπος εντολής';

  @override
  String get mobileCommandFields =>
      'Αντικατάσταση των εντολών θέσης πριν από την αποστολή';

  @override
  String get backendDiskPool => 'Πίσω από το δίσκο Pool';

  @override
  String get listenerDiskPool => 'Ακούστε το δίσκο';

  @override
  String get diskPoolData => 'Δίσκος Πύλης Δεδομένων';

  @override
  String get poolUnavailable => 'Αντίγραφο μη διαθέσιμο';

  @override
  String get poolPending => 'Υπολογισμοί που περιμένουν επεξεργασία';

  @override
  String get jobVehicleId => 'Οδηγός ID';

  @override
  String get jobDistance => 'Απόσταση';

  @override
  String get jobMoving => 'Σε κίνηση';

  @override
  String get jobTrips => 'Διαδρομές';

  @override
  String get jobStatus => 'Κατάσταση';

  @override
  String get jobVehicle => 'Όχημα';

  @override
  String get jobVelocity => 'Ταχύτητα';

  @override
  String get jobEngine => 'μηχανή';

  @override
  String get jobIdle => 'Ρελαντί';

  @override
  String get jobStopped => 'Σταματημένο';

  @override
  String get jobAlerts => 'Ειδοποιήσεις';

  @override
  String get jobType => 'Τύπος';

  @override
  String get jobTop => 'Μέγιστη ταχύτητα';

  @override
  String get jobAverage => 'Μέση ταχύτητα';

  @override
  String get jobStart => 'Έναρξη';

  @override
  String get jobEnd => 'ΤΕΛΟΣ';

  @override
  String get jobLocation => 'Τοποθεσία';

  @override
  String get jobDriver => 'Οδηγός';

  @override
  String get jobTimestamp => 'Ημερομηνία και ώρα';

  @override
  String get jobCreateError => 'Δεν ήταν δυνατόν να δημιουργηθεί έκθεση.';

  @override
  String get jobSeeSaved => 'Δείτε τις αποθηκευμένες αναφορές';

  @override
  String get jobSpeedLimit => 'Ταχύτητα όριο';

  @override
  String get jobUnavailable => 'Η επιλογή δεν είναι πλέον διαθέσιμη.';

  @override
  String get mobileAcknowledgement => 'Αναγνώριση';

  @override
  String get fleetAllLabel => 'Όλα';

  @override
  String get fleetTimeline => 'ΧΡΟΝΙΚΟ';

  @override
  String get homeVersion => 'εκδοχή';

  @override
  String get jobEmptyPlan =>
      'Καμία αποστολή κατά τη διάρκεια αυτής της περιόδου';

  @override
  String get jobEventTime => 'Ώρα εκδήλωσης';

  @override
  String get jobLast => 'Τελευταία ενημέρωση';

  @override
  String get jobGaps => 'Αναφορά κενών';

  @override
  String get jobIgnition => 'Ανάφλεξη';

  @override
  String get jobPacketType => 'Τύπος πακέτου';

  @override
  String get jobNotes => 'Σημειώσεις';

  @override
  String get jobLocalTime =>
      'Η ώρα που εμφανίζεται στην τοπική ώρα της συσκευής';

  @override
  String get jobZone => 'ΧΡΟΝΙΚΗ ΖΩΝΗ';

  @override
  String get jobYes => 'Ναι';

  @override
  String get jobNo => 'Όχι';

  @override
  String get jobLoadError => 'Η έκθεση δεν μπορούσε να φορτωθεί.';

  @override
  String get mapFloat => 'Ανοιχτός πλωτός χάρτης';

  @override
  String get mapFloatError =>
      'Δεν μπορείτε να ανοίξετε τον πλωτό χάρτη. Ελέγξτε την άδεια εικόνας σε εικόνα για το OpenVTS στις ρυθμίσεις του Android.';

  @override
  String get cameraLive => 'Ζωντανό βίντεο';

  @override
  String get cameraLiveBadge => 'Ζωντανά';

  @override
  String get cameraOffline =>
      'Οδηγός offline. Συνδεθείτε ξανά για να δείτε ζωντανό ή καταγεγραμμένο βίντεο.';

  @override
  String get cameraReplayFailed =>
      'Δεν μπορώ να φορτώσω την ηχογράφηση. Ελέγξτε τη σύνδεση και προσπαθήστε ξανά.';

  @override
  String get cameraMute => 'Σίγαση';

  @override
  String get cameraUnmute => 'Ενεργοποίηση ήχου';

  @override
  String get cameraVolume => 'Ένταση βίντεο';

  @override
  String get cameraTalk => 'Συνομιλία με τον οδηγό';

  @override
  String get cameraStopTalk => 'Απενεργοποίηση μικροφώνου';

  @override
  String get cameraMicPermission =>
      'Επιτρέψτε πρόσβαση στο μικρόφωνο στις Ρυθμίσεις για να μιλήσετε με τον οδηγό.';

  @override
  String get cameraTalkFailed =>
      'Intercom δεν είναι διαθέσιμο. Αφαιρέστε το μικρόφωνο.';

  @override
  String get cameraResize => 'Σύρετε για αλλαγή μεγέθους';

  @override
  String get cameraMove => 'Σύρετε για μετακίνηση του βίντεο';

  @override
  String get cameraSpeed => 'Ταχύτητα αναπαραγωγής';

  @override
  String get cameraReconnect => 'Ανασύνδεση…';

  @override
  String get cameraChannel => 'Κανάλι';

  @override
  String get cameraAddWindow => 'Άνοιγμα καναλιού σε νέο παράθυρο';

  @override
  String get cameraFloat => 'Άνοιγμα βίντεο σε εικόνα μέσα σε εικόνα';

  @override
  String get cameraFloatError =>
      'Δεν μπορείτε να ανοίξετε το floating video. Ελέγξτε την άδεια εικόνας σε εικόνα για το OpenVTS στις ρυθμίσεις του Android.';

  @override
  String get cameraShowWindow => 'Βάλτε το παράθυρο στο μέτωπο';

  @override
  String cameraWindowLimit(int count) {
    return 'Μέχρι και $count παράθυρα βίντεο μπορούν να ανοίξουν ταυτόχρονα. Κλείστε ένα παράθυρο για να ανοίξετε άλλο κανάλι.';
  }

  @override
  String get cameraWait => 'Συνδέοντας την κάμερα…';

  @override
  String get cameraRecordingWait => 'Φορτώνοντας ηχογραφήσεις…';

  @override
  String get cameraNoFrames =>
      'Κανένα βίντεο από την Dashcam. Ελέγξτε τη σύνδεση και το retry.';

  @override
  String get cameraPaused =>
      'Το βίντεο σταμάτησε ενώ η εφαρμογή ήταν στο παρασκήνιο.';

  @override
  String get cameraFailed =>
      'Το live video δεν είναι διαθέσιμο. Ελέγξτε την κάμερα και την πρόσβασή σας.';

  @override
  String get cameraReplay => 'Αναπαραγωγή βίντεο';

  @override
  String get cameraRange => 'Επιλέξτε ένα παρελθόν διαστήματα έως και 24 ώρες.';

  @override
  String get cameraNoVideo =>
      'Καμία καταγραφή για αυτό το χρονικό διάστημα και την ποιότητα. Δοκιμάστε άλλο χρόνο ή ποιότητα.';

  @override
  String get cameraBusy =>
      'Η κάμερα είναι απασχολημένη ή offline. Κλείστε άλλα παράθυρα ζωντανής ή επαναπαραγωγής και προσπαθήστε ξανά.';

  @override
  String get cameraReplayEnd => 'Τέλος επιλεγμένης εγγραφής';

  @override
  String get cameraPlay => 'Αναπαραγωγή βίντεο';

  @override
  String get cameraExpand => 'Πλήρης οθόνη';

  @override
  String get cameraShrink => 'Έξοδος από πλήρη οθόνη';

  @override
  String get cameraQuality => 'Ποιότητα εγγραφής';

  @override
  String get cameraOptimized => 'Βελτιστοποιημένος';

  @override
  String get mapReplayLabel => 'Αναπαραγωγή';

  @override
  String get mapEventsLabel => 'Συμβάντα';
}
