// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get networkOffline => 'אין חיבור לאינטרנט';

  @override
  String get shareTrackAction => 'שיתוף';

  @override
  String get shareTrackFailure => 'לא הצלחתי לשתף את הקישור הזה.';

  @override
  String get fleetRunningFor => 'ריצה ל';

  @override
  String get fleetStoppedFor => 'עצרו על';

  @override
  String get fleetHistoryChooseDay =>
      'בחר יום כדי לראות את המסלול, עצירות ושעות.';

  @override
  String get fleetHistorySelectDate => 'בחר תאריך';

  @override
  String get fleetHistoryEmptyDay => 'אין היסטוריה ליום הזה.';

  @override
  String get fleetHistoryRouteSaved => 'הדרך הצילה';

  @override
  String get fleetHistoryOptions => 'אפשרויות היסטוריה';

  @override
  String get fleetHistoryFilters => 'עצירה ומעופפת';

  @override
  String get fleetHistorySaveRoute => 'שמירה as מסלול';

  @override
  String get fleetHistoryExports => 'היסטוריה מלאה של הייצוא';

  @override
  String get fleetHistoryExportRequestFailed =>
      'אי אפשר להשלים את בקשת הייצוא. נסה שוב';

  @override
  String get fleetHistoryCancelExport => 'ביטול הייצוא';

  @override
  String get fleetHistoryDownload => 'הורדה';

  @override
  String get fleetHistoryRows => 'שורות';

  @override
  String get fleetHistorySaveFailed => 'לא הצלחנו להציל את הדרך.';

  @override
  String get fleetHistoryExportFailed => 'לא יכולתי לייצא היסטוריה.';

  @override
  String get fleetHistoryStartPoint => 'נקודת התחלה';

  @override
  String get fleetHistoryEndPoint => 'נקודת סוף';

  @override
  String get fleetHistoryMinimum => 'מינימום הפסקה (min)';

  @override
  String get fleetHistoryData => 'נתונים';

  @override
  String get fleetHistoryProvisional => 'זמנית';

  @override
  String get fleetHistoryEstimated => 'הערכה';

  @override
  String get fleetHistoryAverage => 'Avg מהירות';

  @override
  String get fleetHistoryMaximum => 'Max מהירות';

  @override
  String get fleetHistoryDurations => 'אורך';

  @override
  String get fleetHistoryMinStop => 'הפסקתי';

  @override
  String get fleetVehicleDetails => 'פרטי רכב';

  @override
  String get fleetSpeed => 'מהירות';

  @override
  String get fleetFrom => 'מ־';

  @override
  String get fleetTo => 'עד';

  @override
  String get fleetEventDetails => 'פרטים על האירוע';

  @override
  String get jobR01 => 'פעילות ושימוש ברכב';

  @override
  String get jobR02 => 'דו\"ח TRIP';

  @override
  String get jobR03 => 'דוח Landmark';

  @override
  String get jobR04 => 'דוח מהיר';

  @override
  String get jobR05 => 'דוח תאריך';

  @override
  String get jobR06 => 'דיווחים על סנטורים';

  @override
  String get jobR07 => 'דו\"ח אזהרה';

  @override
  String get jobR08 => 'דוח לוג';

  @override
  String get jobR09 => 'GPS איכות & Quality';

  @override
  String get jobR10 => 'נהיגה וביטחון';

  @override
  String get jobR11 => 'דוח הפעילות של המשתמש';

  @override
  String get jobR12 => 'דוח מתוכנן vs דיווח מעשי';

  @override
  String get jobR13 => 'סיכום של צי';

  @override
  String get jobSaved => 'דיווחים שנוצרו';

  @override
  String get jobAvailable => 'דיווחים זמינים';

  @override
  String get jobNoSaved => 'לא נשמרו עד כה דיווחים';

  @override
  String get jobQueued => 'חצאית';

  @override
  String get jobRunning => 'גנרטור';

  @override
  String get jobCancelling => 'ביטול';

  @override
  String get jobCancelled => 'בוטלה';

  @override
  String get jobFailed => 'נכשל';

  @override
  String get jobComplete => 'הושלם';

  @override
  String get jobDaily => 'חלון זמן יומי';

  @override
  String get jobAdvanced => 'דיווחים על סטטוסים';

  @override
  String get jobMine => 'הפעילות שלי';

  @override
  String get jobEveryone => 'כל המשתמשים מורשים';

  @override
  String get jobPlaces => 'ג\'יפונים ומקומות';

  @override
  String get jobRadius => 'רדיוס POI (m)';

  @override
  String get jobSensor => 'חיישנים';

  @override
  String get jobMin => 'מינימום';

  @override
  String get jobMax => 'מקסימום';

  @override
  String get jobGap => 'דיווח על הפער (min)';

  @override
  String get jobDelay => 'עיכוב (min';

  @override
  String get jobQuiet => 'אין נתונים (H)';

  @override
  String get jobJump => 'תנועת קפיצה (km/h)';

  @override
  String get jobDrift => 'GPS תנועות (m)';

  @override
  String get jobReview => 'בדוק את הבחירה, התאריכים והגבלות.';

  @override
  String get jobNarrow => 'השתמשו בחיפוש כדי לראות עוד משחקים.';

  @override
  String get jobJourney => 'צפו במסע';

  @override
  String get jobRoute => 'מסע';

  @override
  String get jobDelete => 'למחוק את הדוח המוגן הזה?';

  @override
  String get jobCancel => 'ביטול הדור של הדו\"ח?';

  @override
  String get jobCheck => 'בדוק את הדוחות שנשמרו לפני יצירתם מחדש.';

  @override
  String get jobFull => 'דוח מלא על הייצוא';

  @override
  String get jobResults => 'תוצאות';

  @override
  String get jobRecords => 'שיא';

  @override
  String get jobSpeed => 'גבול מהירות (km/h)';

  @override
  String get jobDeviceTime => 'אזור זמן';

  @override
  String get jobPrevious => 'עמוד הקודם';

  @override
  String get jobNext => 'עמוד הבא';

  @override
  String get jobActive => 'ליצור את זה ברקע. אתה יכול לחזור מהדוחות שנשמרו.';

  @override
  String get fleetHourUnit => 'h';

  @override
  String get fleetSecondUnit => 's';

  @override
  String get fleetList => 'רשימה';

  @override
  String get fleetIdle => 'מנוע בסרק';

  @override
  String get fleetNoData => 'אין נתונים';

  @override
  String get fleetSearch => 'שם המחשב או השולחן';

  @override
  String get fleetRestricted => 'מוגבלת';

  @override
  String get fleetNotReported => 'אין עדכון עדיין';

  @override
  String get fleetSpeedUnit => 'km/h';

  @override
  String get fleetDistanceToday => 'המרחק של היום';

  @override
  String get fleetEngineOn => 'הצתה פועלת';

  @override
  String get fleetEngineOff => 'הצתה כבויה';

  @override
  String get fleetUpdated => 'עדכון אחרון';

  @override
  String get fleetAllApps => 'כל האפליקציות';

  @override
  String get fleetOpenMap => 'מפת פתוחה';

  @override
  String get fleetResetFilters => 'פילטרים ברורים';

  @override
  String get date => 'תאריך';

  @override
  String get time => 'שעה';

  @override
  String get direction => 'כיוון';

  @override
  String get units => 'יחידות';

  @override
  String get appTitle => 'OpenVTS';

  @override
  String get settings => 'הגדרות';

  @override
  String get localization => 'לוקליזציה';

  @override
  String get language => 'שפה';

  @override
  String get theme => 'ערכת נושא';

  @override
  String get dateFormat => 'תבנית תאריך';

  @override
  String get timeFormat => 'תבנית שעה';

  @override
  String get timezone => 'אזור זמן';

  @override
  String get use24Hour => '24 שעות';

  @override
  String get save => 'שמירה';

  @override
  String get cancel => 'ביטול';

  @override
  String get edit => 'עריכה';

  @override
  String get search => 'חיפוש';

  @override
  String get delete => 'מחיקה';

  @override
  String get reset => 'איפוס';

  @override
  String get close => 'סגירה';

  @override
  String get back => 'חזרה';

  @override
  String get next => 'הבא';

  @override
  String get prev => 'הקודם';

  @override
  String get loading => 'טוען…';

  @override
  String get error => 'שגיאה';

  @override
  String get success => 'הצלחה';

  @override
  String get warning => 'אזהרה';

  @override
  String get light => 'בהיר';

  @override
  String get dark => 'כהה';

  @override
  String get system => 'לפי המערכת';

  @override
  String get en => 'אנגלית';

  @override
  String get hi => 'הודי';

  @override
  String get ar => 'ערבית';

  @override
  String get es => 'ספרדית';

  @override
  String get fr => 'צרפתית';

  @override
  String get pt => 'פורטוגזית';

  @override
  String get profile => 'פרופיל';

  @override
  String get logout => 'יציאה';

  @override
  String get login => 'כניסה';

  @override
  String get register => 'הרשמה';

  @override
  String get administrators => 'מנהלים';

  @override
  String get payments => 'תשלומים';

  @override
  String get support => 'תמיכה';

  @override
  String get tickets => 'כרטיסים';

  @override
  String get home => 'בית';

  @override
  String get dashboard => 'לוח בקרה';

  @override
  String get keepEditing => 'המשך העריכה';

  @override
  String get discardChanges => 'שינויים ב-Discard';

  @override
  String get unsavedChanges => 'שינויים לא נעימים';

  @override
  String get refresh => 'רענון';

  @override
  String get selectLanguage => 'בחירת שפה';

  @override
  String get selectTheme => 'בחר נושא';

  @override
  String get selectDateFormat => 'בחירת תבנית תאריך';

  @override
  String get selectTimeFormat => 'בחר את תבנית הזמן';

  @override
  String get selectTimezone => 'בחירת אזור זמן';

  @override
  String previewDate(String date) {
    return 'תגיות: $date';
  }

  @override
  String previewTime(String time) {
    return 'תגיות: $time';
  }

  @override
  String get settingsUpdated => 'הגדרות עדכניות';

  @override
  String get profileUpdated => 'פרופיל עודכן.';

  @override
  String get localizationUpdated => 'הגדרות מיקום מעודכנות';

  @override
  String get failedToUpdate => 'לא הצלחתי לעדכן. אנא נסה שוב.';

  @override
  String get noData => 'אין נתונים זמינים';

  @override
  String get retry => 'ניסיון חוזר';

  @override
  String get confirmDiscard => 'לשנות את השינויים שלא נרשמו?';

  @override
  String confirmDiscardMessage(String tab) {
    return '$tab לא מצאתי את הכתבה. הפסקה תבזבז את השינויים האלה.';
  }

  @override
  String get reportsTitle => 'דוחות';

  @override
  String get reportsSearchHint => 'דיווחים חיפוש…';

  @override
  String reportsNoResultsFor(Object query) {
    return 'לא נמצאו כתבות על \"$query\"';
  }

  @override
  String get reportsGenerate => 'הדו\"ח Generate';

  @override
  String get reportsGenerating => 'ליצור…';

  @override
  String get reportsReset => 'איפוס';

  @override
  String get reportsNoResults => 'לא נמצאו תוצאות עבור המסננים שנבחרו.';

  @override
  String get reportsScopeAll => 'הכול רכבים';

  @override
  String get reportsScopeSingle => 'רכב יחיד';

  @override
  String get reportsScopeMultiple => 'כלי רכב רבים';

  @override
  String get reportsScopeGroup => 'קבוצה';

  @override
  String get reportsScopeSelectVehicle => 'בחירת רכב';

  @override
  String get reportsScopeSelectVehicles => 'בחירת כלי רכב';

  @override
  String get reportsScopeSelectGroup => 'בחר קבוצה';

  @override
  String get reportsScopeSearchHint => 'חיפוש לפי שם, שם או IMEI…';

  @override
  String get reportsScopeDone => 'סיום';

  @override
  String reportsScopeNVehiclesSelected(Object count) {
    return '$count רכבים נבחרים';
  }

  @override
  String get reportsDateFrom => 'התחל';

  @override
  String get reportsDateTo => 'סוף';

  @override
  String get adminRole => 'admin';

  @override
  String get users => 'משתמשים';

  @override
  String get vehicles => 'כלי רכב';

  @override
  String get drivers => 'נהגים';

  @override
  String get team => 'צוות';

  @override
  String get inventory => 'מלאי';

  @override
  String get map => 'מפה';

  @override
  String get transactions => 'עסקאות';

  @override
  String get calendar => 'לוח שנה';

  @override
  String get logs => 'יומנים';

  @override
  String get plans => 'תוכניות';

  @override
  String get roles => 'תפקידים';

  @override
  String get smtp => 'SMTP';

  @override
  String get settingsDescription => 'ניהול פרופיל, מיקום ו SMTP הגדרות.';

  @override
  String get localizationDescription =>
      'שפה, תאריך/שעה, יחידות ומטרות המפה ברירת מחדל.';

  @override
  String get whiteLabel => 'מותג לבן';

  @override
  String get saveChanges => 'שמור שינויים';

  @override
  String get textDirection => 'כיוון הטקסט';

  @override
  String get languageAndDirection => 'שפה & כיוון';

  @override
  String get languageAndDirectionSubtitle => 'שפת הממשק וכיוון הטקסט.';

  @override
  String get dateAndTime => 'תאריך & שעה';

  @override
  String get dateAndTimeSubtitle => 'תאריך פורמט, סגנון זמן, אזור זמן.';

  @override
  String get unitsAndTheme => 'יחידות & נושא';

  @override
  String get unitsAndThemeSubtitle => 'יחידות מרחק ומראה האפליקציה.';

  @override
  String get defaultMapFocus => 'מפת הפקודה';

  @override
  String get defaultMapFocusSubtitle => 'מרכז המפה המקורי ורום.';

  @override
  String get couldNotLoadLocalization => 'לא יכול להוריד את המיקום.';

  @override
  String get localizationSaved => 'מיקום הצלת';

  @override
  String get quickPresets => 'מהירות תחזית';

  @override
  String get settingsHeaderSubtitle =>
      'פרופיל, מותג, דואר, מיקום והעדפות פלטפורמה.';

  @override
  String get localizationPreview => 'תחזית ל';

  @override
  String get latitude => 'קו רוחב';

  @override
  String get longitude => 'קו אורך';

  @override
  String get mapZoom => 'מפת ZOOM';

  @override
  String get mapCenter => 'מרכז המפה';

  @override
  String get kilometers => 'קילומטרים';

  @override
  String get miles => 'מיילים';

  @override
  String get latitudeRequired => 'צריך את ה-LATITUDE';

  @override
  String get validLatitude => 'הכנס את האורך הנכון.';

  @override
  String get latitudeRange => 'קו רוחב חייב להיות בין -90 ו 90.';

  @override
  String get longitudeRequired => 'דרושה אורך של זמן.';

  @override
  String get validLongitude => 'הכנס את האורך המושלם.';

  @override
  String get longitudeRange => 'קו אורך חייב להיות בין -180 ו 180.';

  @override
  String get mapZoomRequired => 'מפת זום נדרשת.';

  @override
  String get validMapZoom => 'הקלד את רמת ה-Zoom שלך.';

  @override
  String get mapZoomRange => 'גיומי המפה חייבים להיות בין 1 ל-22.';

  @override
  String get unsupportedLanguageFallback =>
      'השפה שנשמרה אינה זמינה באפליקציה. בחר שפה נתמכת; אנגלית בשימוש כרגע.';

  @override
  String homeWorkspace(Object role) {
    return '$role עבודות';
  }

  @override
  String get homeAccessUnavailable =>
      'לא ניתן היה להקפיא את גישת החלל העבודה. להוריד את ריטלין.';

  @override
  String get homeCopyright => '© 2026 Open VTS כל הזכויות שמורות.';

  @override
  String get lightMode => 'אופנה אור';

  @override
  String get darkMode => 'אופנה אפלה';

  @override
  String get landmarksStudio => 'סטודיו Landmarks';

  @override
  String get trackLinks => 'מסלול שמאל';

  @override
  String get messages => 'מסרים';

  @override
  String get accounts => 'חשבונות';

  @override
  String get notifications => 'התראות';

  @override
  String get operations => 'מבצעים';

  @override
  String get server => 'שרת';

  @override
  String get trips => 'נסיעות';

  @override
  String get documents => 'מסמכים';

  @override
  String get userRole => 'משתמש';

  @override
  String get subuserRole => 'תת-משתמש';

  @override
  String get driverRole => 'נהג';

  @override
  String get superadminRole => 'סופרמונד';

  @override
  String get demoReadOnly => 'דומיין - Read-Only';

  @override
  String get security => 'אבטחה';

  @override
  String get routeBuilderCreate => 'צור מסלול';

  @override
  String get routeBuilderEdit => 'ערוך מסלול';

  @override
  String get routeBuilderName => 'מסלול שם';

  @override
  String get routeBuilderNameHint => 'למשל, משלוחי בוקר';

  @override
  String get routeBuilderNameError => 'הזן שם מסלול עם לפחות 2 תווים.';

  @override
  String get routeBuilderStops => 'הפסקת';

  @override
  String get routeBuilderAddStop => 'תן לעצור';

  @override
  String get routeBuilderEditStop => 'אדי סט';

  @override
  String get routeBuilderStopName => 'הפסקת השם';

  @override
  String get routeBuilderStopNameError => 'הזן שם בין 1 ל-160 תווים.';

  @override
  String get routeBuilderAddress => 'כתובת (optional)';

  @override
  String get routeBuilderCoordinates => 'תואמות';

  @override
  String get routeBuilderLatitude => 'קו רוחב';

  @override
  String get routeBuilderLongitude => 'קו אורך';

  @override
  String get routeBuilderCoordinateError =>
      'הזן רוחב שווה (−90 עד 90) ורוחב (−180 עד 180).';

  @override
  String get routeBuilderMap => 'בחר על המפה';

  @override
  String get routeBuilderMapHint => 'הקש על המפה כדי לבחור מיקום עצירה.';

  @override
  String get routeBuilderUseLocation => 'שימוש במיקום';

  @override
  String get routeBuilderPoi => 'נקודת עניין';

  @override
  String get routeBuilderGeofence => 'גיאופנס';

  @override
  String get routeBuilderLandmarkSearch => 'חיפוש תוויות שמרו';

  @override
  String get routeBuilderNoLandmarks =>
      'אין תואמות למסלולים עם קואורדינטות תקפות.';

  @override
  String get routeBuilderLandmarkError =>
      'לא יכול להעלות את הסימנים שנשמרו. אנא נסה שוב.';

  @override
  String get routeBuilderStopLimit =>
      'מסלול אחד יכול להכיל עד 100 עצירות, כולל עצירה חזרה.';

  @override
  String get routeBuilderMinimumStops => 'הוסיפו לפחות 2 עצירות שונות.';

  @override
  String get routeBuilderRoundTrip => 'חזרה להתחלה';

  @override
  String get routeBuilderRoundTripHint =>
      'הוסף את נקודת ההתחלה כמקום היעד הסופי.';

  @override
  String get routeBuilderOptimize => 'אופטימיזציה של סדר';

  @override
  String get routeBuilderOptimizeHint =>
      'Reorders מפסיק להשתמש במרחק גיאוגרפי, שמירה על התחלה והיעד שלך. מרחק הנסיעה מחושב בנפרד.';

  @override
  String get routeBuilderRoadPath => 'צפייה מוקדמת בדרכים';

  @override
  String get routeBuilderRouting => 'מחשבון הנתיב של נהיגה…';

  @override
  String get routeBuilderRoutingError =>
      'אין נתיב נהיגה זמין. בדוק את המיקומים של הפסקות או את החיבור שלך, ולאחר מכן נסה שוב.';

  @override
  String get routeBuilderReady => 'מסלול נהיגה מוכן';

  @override
  String get routeBuilderChanged =>
      'הפסקת השינוי. צפו במסלול נהיגה חדש לפני שמתחילים לחסוך.';

  @override
  String get routeBuilderSaveError => 'לא הצלחנו להציל את הדרך. אנא נסה שוב.';

  @override
  String get routeBuilderAccessDenied => 'אין לך הרשאה ליצור או לערוך מסלולים.';

  @override
  String get routeBuilderOrigin => 'התחל';

  @override
  String get routeBuilderDestination => 'היעד';

  @override
  String get routeBuilderWaypoint => 'עצור';

  @override
  String get routeBuilderShapePoint => 'צורת הדרך';

  @override
  String get routeBuilderMoveUp => 'תנועות מוקדמות';

  @override
  String get routeBuilderMoveDown => 'תנועות מאוחר יותר';

  @override
  String get routeBuilderRemove => 'הסרת הפסקה';

  @override
  String get routeBuilderNoStops =>
      'הוסף את נקודת ההתחלה והיעד שלך, ואז כל עצירות לאורך הדרך.';

  @override
  String get routeBuilderSavedGeometry => 'מסלול הצלת דרך';

  @override
  String get routeBuilderEditingLoadError =>
      'לא הצלחתי להוריד את כל המסלול. חזור ונסו שוב.';

  @override
  String get routeBuilderDiscardTitle => 'האם יש שינויים במסלול?';

  @override
  String get routeBuilderDiscardMessage =>
      'שינויים במסלול שלא נשמרו שלך ייעלמו.';

  @override
  String get routeBuilderDiscard => 'דיסקארד';

  @override
  String get routeBuilderKeepEditing => 'המשך העריכה';

  @override
  String get routeBuilderClose => 'סגירה';

  @override
  String get routeBuilderRetry => 'נסה שוב';

  @override
  String get routeBuilderMapAttribution =>
      '© OpenStreetMap contributors · Routing: OSRM';

  @override
  String get routeBuilderRouteDetails => 'פרטים על הדרך';

  @override
  String get routeBuilderMinutes => 'מין';

  @override
  String get routeBuilderDistanceUnit => 'km';

  @override
  String get routeBuilderChooseSource => 'הוסף לעצור מ';

  @override
  String get routeBuilderLandmarksPermission =>
      'תצפית שומרת דורשת אישור של התיירים.';

  @override
  String get routeBuilderShapeHint =>
      'נקודות עיצוב מגדירות את תוואי המסלול ואינן תחנות מסירה. מיטוב המסלול מסיר את נקודות העיצוב.';

  @override
  String get routeBuilderGeofenceHint =>
      'השתמש במרכז גיאוגרפיה. ודא כי ניתן להגיע אליו בדרך.';

  @override
  String selectField(Object field) {
    return 'בחירת $field';
  }

  @override
  String searchField(Object field) {
    return 'חיפושים $field';
  }

  @override
  String noMatchingField(Object field) {
    return 'לא מתאים $field';
  }

  @override
  String fieldRequired(Object field) {
    return '$field נדרש';
  }

  @override
  String get clearSelection => 'ניקוי';

  @override
  String get clearSearch => 'ניקוי חיפוש';

  @override
  String get noResults => 'אין תוצאות';

  @override
  String get select => 'בחירה';

  @override
  String get unableToLoad => 'לא מסוגלים לטעון';

  @override
  String get mobileApiToken => 'API תגיות';

  @override
  String get mobileTokenOnce =>
      'תווית זו מוצגת רק פעם אחת. שמור את זה בבטחה. כל אחד עם זה יכול לגשת API הרשאות שנבחרו.';

  @override
  String get mobileSaveRecovery => 'שמור את קוד ההחלמה שלך';

  @override
  String get mobileRecoveryHelp =>
      'כל קוד עובד פעם אחת אם אתה מאבד את המאשר שלך. הם מחליפים את קוד ההחזרה הקודם. שמור אותם במקום בטוח.';

  @override
  String get mobileCopiedSecurely => 'עותק. שמור את זה בבטחה.';

  @override
  String get mobileSavedSecurely => 'הצלחתי להציל את זה בבטחה.';

  @override
  String get mobileDone => 'סיום';

  @override
  String get mobileRevokeTokenQuestion => 'API תגיות קשורות?';

  @override
  String mobileTokenStops(Object name) {
    return '$name יפסיק לעבוד מיד.';
  }

  @override
  String get mobileRevoke => 'ביטול';

  @override
  String get mobileMfa => 'אימות רב גורם';

  @override
  String get mobileMfaOn => 'MFA הוא';

  @override
  String get mobileMfaOff => 'MFA נעלם';

  @override
  String get mobileMfaHelp => 'הגן על הכניסה עם האפליקציה שלך.';

  @override
  String get mobileSecuritySessions =>
      'שינויים באבטחה חותמים על הפגישות האחרות ומשלימים את API ה-Tokens הקיימים.';

  @override
  String mobileAddedDate(Object date) {
    return 'תוספת $date';
  }

  @override
  String get mobileRemoveAuthenticator => 'הסרת האותנטיקה';

  @override
  String get mobileAddAuthenticator => 'להוסיף authenticator';

  @override
  String get mobileSetupMfa => 'תגיות MFA';

  @override
  String mobileRecoveryRemaining(Object count) {
    return '$count קודי חידוש לא בשימוש';
  }

  @override
  String get mobileReplaceRecovery => 'החלפת קודי התאוששות';

  @override
  String get mobileTurnOffMfa => 'תנועת MFA';

  @override
  String get mobileApiAccess => 'API גישה';

  @override
  String get mobileApiHelp =>
      'צור אישורים לאינטגרציות עם הרשאות של החשבון שלך.';

  @override
  String get mobileReadWrite => 'לקרוא ולכתוב';

  @override
  String get mobileReadOnly => 'קרא רק';

  @override
  String get mobileExpires => 'תסתיים';

  @override
  String get mobileInactive => 'לא פעיל';

  @override
  String get mobileRevokeToken => 'ביטול טוקיו';

  @override
  String get mobileCreateToken => 'API תגיות קשורות';

  @override
  String get mobileDeleteAccount => 'חשבונית מחוץ';

  @override
  String get mobileDeleteWorkspaceHelp =>
      'למחוק את החשבון שלך ואת הגישה לחלל העבודה שלו, כולל משתמשים נוספים. כל הפגישות יסיימו. פעולה זו לא יכולה להימחק באפליקציה.';

  @override
  String get mobileDeleteSelfHelp =>
      'הסר את החשבון שלך והסיים את הפגישות שלו. פעולה זו לא יכולה להימחק באפליקציה.';

  @override
  String get mobileDeleteMyAccount => 'הסר את החשבון שלי';

  @override
  String get mobilePasswordOnly => 'העתיד יזדקק רק לסיסמה שלך.';

  @override
  String get mobileRecoveryReplaced => 'הקוד הקודם שלך יפסיק לעבוד.';

  @override
  String get mobileTokenName => 'שם טוקיו';

  @override
  String get mobileAuthenticatorName => 'שם האותנטי';

  @override
  String get mobileEnterName => 'הכנס את השם';

  @override
  String get mobileAccess => 'גישה';

  @override
  String get mobileExpiresAfter => 'מתרחשת לאחר';

  @override
  String mobileDays(Object count) {
    return '$count ימים';
  }

  @override
  String get mobileCurrentPassword => 'סיסמה נוכחית';

  @override
  String get mobileEnterPassword => 'הזן את הסיסמה שלך';

  @override
  String get mobileAuthenticatorOrRecovery => 'קוד אוורטנטי או קוד שחזור';

  @override
  String get mobileEnterVerification => 'הזן את קוד האימות שלך.';

  @override
  String get mobileDeleteConfirmation =>
      'אני מבין שהחשבון שלי והגישה לחלל העבודה שלי יימחקו.';

  @override
  String get mobileContinue => 'המשך';

  @override
  String get mobileSixDigits => 'יש להזין את כל 6 הספרות.';

  @override
  String get mobileConnectAuthenticator => 'חיבור למקור האותנטי שלך';

  @override
  String get mobileScanQrHelp =>
      'סרקו את קוד ה-QR במכשיר אחר או העתיקו את מפתח ההגדרה לאפליקציית האימות. תוקף ההגדרה יפוג בעוד 10 דקות.';

  @override
  String get mobileCopySetup => 'קובץ המפתח - Setup Key';

  @override
  String get mobileNewAuthenticatorCode => 'קוד אימות חדש';

  @override
  String get mobileVerifying => 'בדוק…';

  @override
  String get mobileConfirm => 'אישור';

  @override
  String get mobileVerifySignIn => 'אימות הכניסה';

  @override
  String get mobileUnusedRecovery => 'הזן את אחד הקודים שלך לא בשימוש.';

  @override
  String get mobileAuthenticatorInstructions =>
      'הזן את הקוד בעל 6 ספרות מהאפליקציה שלך.';

  @override
  String get mobileRecoveryCode => 'קוד שחזור';

  @override
  String get mobileAuthenticatorCode => 'קוד מאפליקציית האימות';

  @override
  String get mobileCompleteRecovery => 'הזן את קוד ההחזרה המלא.';

  @override
  String get mobileVerifyAndSignIn => 'אימות וכניסה';

  @override
  String get mobileUseAuthenticator => 'שימוש בקוד אימות';

  @override
  String get mobileUseRecovery => 'שימוש בקוד שחזור';

  @override
  String get mobileBackSignIn => 'חזרה לכניסה';

  @override
  String get mobileName => 'שם';

  @override
  String get mobileCallingCode => 'קוד מדינה';

  @override
  String get mobileMobileNumber => 'מספר נייד';

  @override
  String get mobileAddress => 'כתובת';

  @override
  String get mobileCountry => 'מדינה';

  @override
  String get mobileState => 'מדינה / Province';

  @override
  String get mobileCity => 'עיר';

  @override
  String get mobilePostcode => 'קוד דואר';

  @override
  String get mobileChangePassword => 'שינוי סיסמה';

  @override
  String get mobileRequired => 'שדה זה נדרש.';

  @override
  String get mobileValidEmail => 'הזן כתובת דואר אלקטרוני באנגלית.';

  @override
  String get mobilePasswordSessions =>
      'שינוי הסיסמה שלך יגרום לך לצאת מכל הפגישות.';

  @override
  String get mobileNewPassword => 'סיסמה חדשה';

  @override
  String get mobilePasswordCharacters => 'השתמשו בספרות אנגלית של 6-72 תווים.';

  @override
  String get mobileDifferentPassword => 'בחר סיסמה אחרת.';

  @override
  String get mobileConfirmPassword => 'אישור סיסמה חדשה';

  @override
  String get mobilePasswordMismatch => 'הסיסמאות לא מתאימות.';

  @override
  String get mobileChangesSaved => 'שינויים שנוצרו';

  @override
  String get mobileLanguageCodeHelp => 'הקלד קוד שפה כמו en או hi.';

  @override
  String get mobileReload => 'Reload';

  @override
  String get mobileEnterYourName => 'הכנס את השם שלך.';

  @override
  String get mobileEnterCallingCode => 'הזן את קוד השיחה.';

  @override
  String get mobileValidMobile => 'הזן מספר טלפון נייד תקין.';

  @override
  String get mobileSaveProfile => 'שמור על פרופיל';

  @override
  String get mobileDisplayPreferences => 'מציג את העדפות';

  @override
  String get mobileDateFormat => 'תבנית תאריך';

  @override
  String get mobileTimeFormat => 'תבנית שעה';

  @override
  String get mobileDistanceUnit => 'יחידת מרחק';

  @override
  String get mobileTextDirection => 'כיוון הטקסט';

  @override
  String get mobileTimeOffset => 'אזור זמן Offset';

  @override
  String get mobileLanguageCode => 'קוד שפה';

  @override
  String get mobileSavePreferences => 'שמור על העדפות';

  @override
  String get mobileProofAccountChanged =>
      'גישה לחשבון השתנתה. פתח מחדש את ה-Trip Proof.';

  @override
  String get mobileActivity => 'פעילות';

  @override
  String get mobileAllStatuses => 'כל המדינות';

  @override
  String get mobileApproximateRoute => 'קצב הפסקת מתיחות • מספרים';

  @override
  String get mobileAttention => 'תשומת לב';

  @override
  String get mobileChooseRoute => 'בחר את הדרך';

  @override
  String get mobileValidSchedule => 'בחר לוח זמנים תקין.';

  @override
  String get mobileValidStartTime => 'בחר זמן התחלה תקין.';

  @override
  String get mobileChooseVehicle => 'בחר רכב';

  @override
  String get mobileChooseVehicleRoute => 'בחר רכב ודרך.';

  @override
  String get mobileChooseEligibleVehicle => 'בחר רכב זכאי';

  @override
  String get mobileEndDateAfterStart =>
      'בחר תאריך סיום על או אחרי תאריך התחלה.';

  @override
  String get mobileChooseWeekday => 'בחר לפחות יום אחד בשבוע.';

  @override
  String get mobileChooseDate => 'בחר תאריך';

  @override
  String get mobileChooseDateRange => 'בחר תאריך מגוון';

  @override
  String get mobileChooseDay => 'בחר יום';

  @override
  String get mobileMultiDayHelp =>
      'בחר את תאריך ההתחלה והסיום ואת השעה עבור טיול רב ימים.';

  @override
  String get mobileFutureDate => 'בחר היום או תאריך מאוחר יותר.';

  @override
  String get mobileCompleted => 'הושלם';

  @override
  String get mobileCompletionAfterStart => 'ההסכם חייב להיעשות לאחר תחילת';

  @override
  String get mobileCreateRouteFirst => 'בואו נתחיל את הדרך כדי להתחיל לתכנן.';

  @override
  String get mobileCreateSchedule => 'צור לוח זמנים';

  @override
  String get mobileCreateTrip => 'יצירת טיול';

  @override
  String get mobileDeleteSchedule => 'לוח הזמנים';

  @override
  String get mobileDiscardChanges => 'שינויים ב-Discard';

  @override
  String get mobileDiscardTrip => 'האם יש שינויים בתעופה?';

  @override
  String get mobileEditRecurring => 'Edit לוח זמנים חוזר';

  @override
  String get mobileEditSchedule => 'לוח הזמנים Edit';

  @override
  String get mobileEndDate => 'תאריך סוף';

  @override
  String get mobileEndSchedule => 'לוח הזמנים הסופי';

  @override
  String get mobileEndTime => 'End שעה';

  @override
  String get mobileEndTimeAfterStart =>
      'זמן סיום חייב להיות מאוחר יותר מהשעת התחלה.';

  @override
  String get mobileEndsOptional => 'סיום (אופציונלי )';

  @override
  String get mobileTripTitleLength => 'הזן כותרת בין 2 ל-120 תווים.';

  @override
  String get mobileAtLeastTwo => 'הזן לפחות 2 תווים';

  @override
  String get mobileAtLeastThree => 'הכנס לפחות 3 תווים';

  @override
  String get mobileExpandRoute => 'הרחבת מפת הדרכים';

  @override
  String get mobileFitRoute => 'מסלול מתאים';

  @override
  String get mobileNoGpsPlanning =>
      'GPS לא קיים. ניתן לתכנן את הטיול, אך מעקב חי לא יהיה זמין.';

  @override
  String get mobileKeepEditing => 'המשך העריכה';

  @override
  String get mobileKeepSchedule => 'שמור על לוח הזמנים';

  @override
  String get mobileLastKnownPosition => 'מיקום הרכב האחרון הידוע';

  @override
  String get mobileLatestStart => 'זמן התחלה האחרון';

  @override
  String get mobileNextMonth => 'החודש הבא';

  @override
  String get mobileNoEligible => 'אין רכב זכאי זמין.';

  @override
  String get mobileNoEligibleHelp =>
      'אין רכב זכאי זמין. להקצות נהג פעיל לרכב פעיל לפני תכנון.';

  @override
  String get mobileNoRecordsView => 'אין רשומות עבור נקודת מבט זו.';

  @override
  String get mobileNoRouteGps =>
      'אין מסלול או GPS קואורדינטות זמינות עבור הטיול הזה.';

  @override
  String get mobileStopsWithoutGeometry =>
      'תחנות מסומנות • גיאומטריה של המסלול לא זמינה';

  @override
  String get mobilePause => 'השהיה';

  @override
  String get mobilePlanTrip => 'תוכנית טיול';

  @override
  String get mobilePlannedNumbered => 'מסלול תכנון • עצירות מספר';

  @override
  String get mobilePreviousMonth => 'החודש הקודם';

  @override
  String get mobileReasonRemark => 'סיבה / הערה';

  @override
  String get mobileRecurring => 'חוזר';

  @override
  String get mobileRecurringSchedule => 'לוח זמנים חוזר';

  @override
  String get mobileRecurringActions => 'לוח זמנים חוזר פעולות';

  @override
  String get mobileRefreshPlanning => 'אפשרויות תכנון Refresh';

  @override
  String get mobileRefreshSchedule => 'שחררו את לוח הזמנים לפני שתתעדכן אותו.';

  @override
  String get mobileRemarkOptional => 'הערה (אופציונלית )';

  @override
  String get mobileRemoveEndDate => 'הסרת תאריך סיום';

  @override
  String get mobileRepeatOn => 'חזור על';

  @override
  String get mobileResume => 'סיכום';

  @override
  String get mobileRoute => 'מסלול';

  @override
  String get mobileRunning => 'בנסיעה';

  @override
  String get mobileSaveShareProof => 'שמור או שתף את ההוכחה';

  @override
  String get mobileSaveSchedule => 'שמור על לוח הזמנים';

  @override
  String get mobileSchedule => 'לוח הזמנים';

  @override
  String get mobileScheduleSaved => 'לוח הזמנים הציל';

  @override
  String get mobileSearchRoutes => 'חיפוש דרכים';

  @override
  String get mobileSearchVehicleDriver => 'חיפוש רכב, לוח או נהג';

  @override
  String get mobileSkipDates => 'תאריכי Skip (אופציונלי)';

  @override
  String get mobileSkipDatesRange =>
      'תאריכי המעבר חייבים להיות בתוך טווח התאריכים של לוח הזמנים.';

  @override
  String get mobileStartTime => 'התחל שעה';

  @override
  String get mobileStarts => 'מתחילים';

  @override
  String get mobileStatus => 'סטטוס';

  @override
  String get mobileSubmittedProofs => 'הוכחות שהוגשו';

  @override
  String get mobileAnyTimeDay => 'הנהג יכול להתחיל בכל עת ביום הנבחר.';

  @override
  String get mobileStartWindowHelp =>
      'הנהג יכול להתחיל בתוך חלון הזמן הזה. סוף החלון אינו זמן סיום הנסיעה.';

  @override
  String get mobileRequestFailed =>
      'לא ניתן היה להשלים את הבקשה. אנא התחדשו ותנסו שוב.';

  @override
  String get mobileRouteUnavailable =>
      'המסלול שנשמר אינו זמין לתכנון. שחררו את המסלולים ונסו שוב.';

  @override
  String get mobileAccountTimeHelp =>
      'הטיול מתחיל בזמן מסוים באזור הזמן של החשבון.';

  @override
  String get mobilePdfPreviewFailed =>
      'לא ניתן היה להעלות את PDF. השתמש ב- Save או Share כדי לפתוח אותו באפליקציה אחרת.';

  @override
  String get mobileImagePreviewFailed =>
      'תמונה זו לא הייתה יכולה להיות צפויה. השתמש ב- Save או Share כדי לפתוח אותו באפליקציה אחרת.';

  @override
  String get mobileToday => 'היום';

  @override
  String get mobileTripCreated => 'טיול שנוצר';

  @override
  String get mobileTripDetails => 'טיול פרטים';

  @override
  String get mobileTripRoute => 'מסלול TRIP';

  @override
  String get mobileTripTitle => 'תגית: Trip';

  @override
  String get mobileProofShareFailed =>
      'אי אפשר לשתף את ההוכחה הזאת. אנא נסה שוב.';

  @override
  String get mobileUnavailableVehicles => 'כלי רכב לא זמינים';

  @override
  String get mobileMaxSkipDates => 'שימוש ב-100 תאריכי סקי';

  @override
  String get mobileRemarkLength => 'השתמשו עד 600 תווים עבור ההערה.';

  @override
  String get mobileValidDates => 'שימוש בתאריכים תקינים בפורמט YYY-MM-DD';

  @override
  String get mobileVehicleGpsPosition => 'GPS רכב';

  @override
  String get mobileVehicleDriver => 'רכב ונהג';

  @override
  String get mobileVehicleRoute => 'רכב ודרך';

  @override
  String get mobileViewTrip => 'צפו בTrip';

  @override
  String get mobileDatesPerLine => 'YYYY-MM-DD, תאריך אחד לכל קו';

  @override
  String get mobileDiscardPlanningHelp =>
      'שינויים בתכנון שלא נשמרו שלך ייעלמו. מסלולים שנשמרו יישארו זמינים.';

  @override
  String mobileTimesTimezone(Object timezone) {
    return 'זמן שימוש $timezone';
  }

  @override
  String mobileStopsCount(Object count) {
    return '$count עצירות';
  }

  @override
  String mobileTripsCount(Object count) {
    return '$count טריילרים';
  }

  @override
  String mobileLoadMoreCount(Object loaded, Object total) {
    return 'להורדה נוספת ($loaded מתוך $total)';
  }

  @override
  String mobileScheduledDate(Object date) {
    return 'תגיות: $date';
  }

  @override
  String mobileEndsDate(Object date) {
    return 'סיום: $date';
  }

  @override
  String mobileNextDate(Object date) {
    return 'הבא: $date';
  }

  @override
  String mobileGpsStatus(Object status) {
    return 'רכב GPS: $status';
  }

  @override
  String mobileLastPosition(Object date) {
    return 'מקום אחרון: $date';
  }

  @override
  String mobileActualDistance(Object distance) {
    return 'מרחק מקורי: $distance ק\"מ';
  }

  @override
  String mobileTripScore(Object value) {
    return 'תוצאות טיול: $value';
  }

  @override
  String mobileStopsProgress(Object completed, Object total) {
    return '$completed / $total עצירות';
  }

  @override
  String mobileScheduleAction(Object action) {
    return '$action תזמון חוזר';
  }

  @override
  String get dateRangeSelect => 'בחר טווח תאריכים';

  @override
  String get dateRangeChoose => 'בחר תאריך טווח';

  @override
  String get dateTimeRangeChoose => 'בחר תאריך & טווח זמן';

  @override
  String get dateRangeFrom => 'מ־';

  @override
  String get dateRangeTo => 'עד';

  @override
  String get dateRangeSelected => 'מגוון נבחרת';

  @override
  String get dateRangeStartTime => 'התחל שעה';

  @override
  String get dateRangeEndTime => 'End שעה';

  @override
  String get dateRangeSelectStartTime => 'בחר זמן התחלה';

  @override
  String get dateRangeSelectEndTime => 'בחר זמן סוף';

  @override
  String get dateRangeInvalidTime => 'זמן סיום חייב להיות לאחר זמן ההתחלה.';

  @override
  String get dateRangeCustom => 'קואליציה';

  @override
  String get dateRangeLastHour => 'השעה האחרונה';

  @override
  String get dateRangeLast3Hours => '3 שעות אחרונות';

  @override
  String get dateRangeLast6Hours => '6 שעות אחרונות';

  @override
  String get dateRangeLast12Hours => '12 שעות אחרונות';

  @override
  String get dateRangeLast24Hours => '24 שעות אחרונות';

  @override
  String get dateRangeToday => 'היום';

  @override
  String get dateRangeYesterday => 'אתמול';

  @override
  String get dateRangeThisWeek => 'השבוע הזה';

  @override
  String get dateRangeLastWeek => 'השבוע האחרון';

  @override
  String get dateRangeLast7Days => '7 ימים אחרונים';

  @override
  String get dateRangeLast30Days => '30 ימים אחרונים';

  @override
  String get apply => 'החלה';

  @override
  String get calendarToday => 'היום';

  @override
  String get calendarPreviousMonth => 'החודש הקודם';

  @override
  String get calendarNextMonth => 'החודש הבא';

  @override
  String get calendarExpiry => 'חוצים';

  @override
  String get legacyUi869d62ddcd => ' כדי להפעיל את הכפתור.';

  @override
  String get legacyUi7f4f41c8c3 => '#RRGGBB';

  @override
  String get legacyUi9515360684 => '+ הוסף מכשיר חדש';

  @override
  String get legacyUi6116c134de => '+ יצירת תוכנית חדשה';

  @override
  String get legacyUic10e9a1c41 => '+ יצירת משתמש חדש';

  @override
  String get legacyUi5e9a7040e4 => '2 דיגיטלי';

  @override
  String get legacyUia0483eec37 => '3 דיגיטלי';

  @override
  String get legacyUi3994dbd48e => '6–35 דמויות';

  @override
  String get legacyUi250e268e83 => '7 עד 15 תווים';

  @override
  String get legacyUie69a9a5ee9 => '7 ימים שימוש';

  @override
  String get legacyUib8cee60c75 =>
      'משתמש תת יכול להשתמש רק בתכונות ודוחות הזמינים לחשבון שלך. הגדרות ואבטחת החשבון נשארות זמינות.';

  @override
  String get legacyUif0ee13e963 => 'גישה מוגבלת';

  @override
  String get legacyUi6e702cb4e0 => 'מצב החשבון';

  @override
  String get legacyUi6d6eba9279 => 'גישה לחשבון';

  @override
  String get legacyUi82cf8a5fc7 => 'חשבונות סטנדרטים';

  @override
  String get legacyUi9beb96dac8 => 'הכרה';

  @override
  String get legacyUibf539b1d10 => 'Acme Logistics Pvt. Ltd.';

  @override
  String get legacyUic3cd636a58 => 'פעולות';

  @override
  String get legacyUia733b809d2 => 'פעיל';

  @override
  String get legacyUi15cf579b89 => 'אורך פעילות';

  @override
  String get legacyUifaa171bc07 => 'פעיל רכב';

  @override
  String get legacyUibde34d0278 => 'פעיל סטטוס';

  @override
  String get legacyUi14c5b09cd4 => 'פרטים פעילויות';

  @override
  String get legacyUifbed23bc25 => 'יומני פעילות';

  @override
  String get legacyUie35effbf63 => 'תאריך פעילות Range';

  @override
  String get legacyUicbd19b5c39 => 'השחקן';

  @override
  String get legacyUi7980ca2475 => 'משתמש שחקן';

  @override
  String get legacyUi4ac5084db4 => 'תוספת מכשיר או SIM';

  @override
  String get legacyUiaa752d14b8 => 'הוסף נהג';

  @override
  String get legacyUi224f2486e6 => 'להוסיף Inventory';

  @override
  String get legacyUi1836b111cd => 'הוסף Meta Row';

  @override
  String get legacyUi31dd5bb29e => 'הוסף צוות חדש';

  @override
  String get legacyUi47b2149c9c => 'תוספת תכנית';

  @override
  String get legacyUic08d1e9d3f => 'תוספת סנטור';

  @override
  String get legacyUi12071f1c87 => 'הוסף תוכנית חדשה או לשנות את החיפוש שלך.';

  @override
  String get legacyUic0c181937e => 'הוסף תכונות';

  @override
  String get legacyUi5367d642e2 => 'להוסיף קרדיט';

  @override
  String get legacyUi1fa55e4562 => 'להוסיף Metadata ROW';

  @override
  String get legacyUi7be087b7a7 => 'הוסף את ההוכחה';

  @override
  String get legacyUib68734c259 => 'הוספת';

  @override
  String get legacyUi41b5f2e6ae => 'הערות נוספות';

  @override
  String get legacyUid5e920a5cb => 'כתובת קו';

  @override
  String get legacyUi7748043229 => 'פרטים על כתובת וגיאוגרפיה';

  @override
  String get legacyUi4faa35048a => 'בקשת login של admin הושלמה.';

  @override
  String get legacyUi1eda23758b => 'מנהל';

  @override
  String get legacyUi3df513225f => 'מנהל המערכת הוקם';

  @override
  String get legacyUif981236722 => 'כלי רכב מושפעים';

  @override
  String get legacyUib7fb586ff2 => 'שדה תעופה';

  @override
  String get legacyUi25f8c55de8 => 'אזעקה';

  @override
  String get legacyUib5faca3a78 => 'סוג אזעקה';

  @override
  String get legacyUic03d80790d => 'כל ההכרה';

  @override
  String get legacyUi0b313a76be => 'כל המדינות';

  @override
  String get legacyUiffeed47b5a => 'כל הספקים';

  @override
  String get legacyUi4745c5dce5 => 'כל הזמן';

  @override
  String get legacyUieb672cb3ba => 'כל הסוגים';

  @override
  String get legacyUib4f25a1426 => 'כל המשתמשים';

  @override
  String get legacyUidd9eb32418 => 'הכול רכבים';

  @override
  String get legacyUi060be00f4f => 'כל הקטגוריות';

  @override
  String get legacyUi0aaede0bb1 => 'כל ההודעות מסומנות כקראות.';

  @override
  String get legacyUi30c8a0fc9c => 'כל הסוגים';

  @override
  String get legacyUice832d9b31 => 'כל המשתמשים';

  @override
  String get legacyUie512a2f10a => 'מאפשר היסטוריה';

  @override
  String get legacyUif8f993b052 => 'מאפשר גישה להיסטוריה של מסלול.';

  @override
  String get legacyUi1ffee134b1 => 'אפשרות למבקרים להיכנס לאזור עבודה דמו.';

  @override
  String get legacyUie5d30dc481 => 'טווח מותר: 10–300';

  @override
  String get legacyUi22786d42cc => 'גובה';

  @override
  String get legacyUi43dc8532f7 => 'סכום';

  @override
  String get legacyUi76aa32f207 => 'סכום *';

  @override
  String get legacyUia01154a861 => 'סכום Override';

  @override
  String get legacyUi7d66157b06 => 'הסכום חייב להיות בין 0.01 ל 9999999.99';

  @override
  String get legacyUib34440b2cd => 'סכום Override';

  @override
  String get legacyUib757c50159 => 'תמיכה עד 2 מקומות עציונים';

  @override
  String get legacyUic8c3ba95bb => 'Analytics יופיע ברגע תשלומים זמינים.';

  @override
  String get legacyUif6c665f4fe => 'Analytics יופיע ברגע העסקאות זמינות.';

  @override
  String get legacyUi6b2a78a8f7 => 'החל מסננים';

  @override
  String get legacyUi2444928438 => 'תרומה';

  @override
  String get legacyUi561f6317fe => 'תגית: Driver';

  @override
  String get legacyUi3d2183f9ae => 'תרומה נבחרת';

  @override
  String get legacyUi5e97289597 => 'משתמש מיועד';

  @override
  String get legacyUib8db201262 => 'הרכב הניתן';

  @override
  String get legacyUi20b5675c39 => 'הרכב הניתן';

  @override
  String get legacyUic403a13c66 => 'הקצרו רכב אחד או יותר למשתמש התחתון הזה.';

  @override
  String get legacyUie12261bf18 => 'הקפד להקצות משתמשים לנהג זה.';

  @override
  String get legacyUi41c90cdeef => 'הקפד להקצות משתמשים לרכב זה.';

  @override
  String get legacyUi32265d6dad =>
      'הקפד להקצות כלי רכב כדי להגדיר הודעות בסיסיות.';

  @override
  String get legacyUi117326ffd2 => 'הקצאת כלי רכב כדי להגדיר הודעות משך.';

  @override
  String get legacyUi74dfd6593f =>
      'הקפד להקצות כלי רכב כדי להגדיר הודעות geofence.';

  @override
  String get legacyUi8c6586176a =>
      'הקפד להקצות כלי רכב כדי להתאים הודעות על מהירות מוגזמת.';

  @override
  String get legacyUi086854873d =>
      'הקפד להקצות כלי רכב כדי להגדיר הודעות מסלול.';

  @override
  String get legacyUie24e824b68 => 'נמסר';

  @override
  String get legacyUie94ba984c3 => 'כלי רכב מיועדים';

  @override
  String get legacyUie55df441e8 => 'מינוי';

  @override
  String get legacyUi0c686b74d7 => 'לפחות 5 דמויות. השינויים נבדקים';

  @override
  String get legacyUi1afff0157c => 'תגיות';

  @override
  String get legacyUi0c431f4969 => 'קובץ תוסף';

  @override
  String get legacyUi137135dbf6 => 'קבצים אטרקטיביים';

  @override
  String get legacyUi2286866966 => 'תוספת URL אינה זמינה.';

  @override
  String get legacyUib6b6277691 => 'מסלול ההצטרפות אינו זמין.';

  @override
  String get legacyUi1b30607d41 => 'מפתחות התכונה חייבות להיות ייחודיות.';

  @override
  String get legacyUia6652617f2 => 'תכונות';

  @override
  String get legacyUi7c62a14244 => 'זמינות';

  @override
  String get legacyUicdc93143c6 => 'AVG';

  @override
  String get legacyUib1ff8731de => 'Avg מהירות';

  @override
  String get legacyUi3e6e9b59e4 => 'Backend טוקינס';

  @override
  String get legacyUib15950ccc9 => 'Backend טוקינס';

  @override
  String get legacyUief5c48114b => 'Backend בדק';

  @override
  String get legacyUidd96994d01 => 'Backup';

  @override
  String get legacyUi775fe0e609 => 'גיבוי / שמירה על נתונים';

  @override
  String get legacyUi17ef50d8f8 => 'העברה בנקאית';

  @override
  String get legacyUi1007a1a728 => 'בנק ref / UTR / ID עסקה';

  @override
  String get legacyUi5be1ae92e8 => 'כרטיס העברה בנקאית / UTR / Transaction ref';

  @override
  String get legacyUi6b57349e97 => 'URL תוצאות ב- Base';

  @override
  String get legacyUiaa2c96dacf => 'בסיסי';

  @override
  String get legacyUic73c27be48 => 'חשבונות בסיסיים ל-Driver Login.';

  @override
  String get legacyUi904d23cb6a => 'זיהוי בסיסי של הרכב החדש.';

  @override
  String get legacyUi99613c74ce => 'חסום';

  @override
  String get legacyUi584522b903 => 'מותג ופרטים ליצירת קשר';

  @override
  String get legacyUibfc8921ede => 'צבע ברנד';

  @override
  String get legacyUi54a2cf5e63 => 'ברוארו';

  @override
  String get legacyUi73e0b16797 =>
      'איקונומיה של ה-Tab Icon. ICO, PNG או SVG. מקס 2 MB';

  @override
  String get legacyUicfadbd7a57 => 'על ידי';

  @override
  String get legacyUi42878ce3fa => 'שימוש ב-CPU';

  @override
  String get legacyUi37efa8a990 => 'קפה';

  @override
  String get legacyUi26b937c51d => 'לבטל את בקשת ההרחבה?';

  @override
  String get legacyUi84837a2168 => 'ביטול בקשה';

  @override
  String get legacyUi2738a0a1db => 'אי אפשר להעלות פקודות ללא פרטים של הרכב.';

  @override
  String get legacyUi4d4ce73b15 => 'כרטיס';

  @override
  String get legacyUi758ec54e43 => 'מזומנים';

  @override
  String get legacyUi6ccb60071b => 'קטגוריות';

  @override
  String get legacyUi49289db43e => 'שינוי סיסמה';

  @override
  String get legacyUi6fc0529f2d => 'שינוי מצב';

  @override
  String get legacyUica5df1dad1 => 'בחר תאריך טווח זמן';

  @override
  String get legacyUid2174d8075 => 'בחר את מגוון ההפעלה';

  @override
  String get legacyUi66542fe55c =>
      'בחר תוכנית, תאריך רישום ומסיבה של 5–500 תווים.';

  @override
  String get legacyUi7db804aa37 => 'בחר את האפשרויות הרכב, תאריך פתיחה ושיתוף.';

  @override
  String get legacyUi037c5eba86 => 'עיר (optional)';

  @override
  String get legacyUief153831d1 => 'עיר נדרש';

  @override
  String get legacyUi8da6bb0466 => 'ניקיון גמור';

  @override
  String get legacyUi381c4bf1d4 => 'פילטרים ברורים';

  @override
  String get legacyUicdb64ef80e => 'תאריך ברור גודל';

  @override
  String get legacyUid3c69afc35 => 'תאריכים ברורים';

  @override
  String get legacyUi1bf7452cd6 => 'אקספלורציה ברורה';

  @override
  String get legacyUi40b66a41b8 => 'תאריך פתיחה ברור';

  @override
  String get legacyUi92e60a4db3 => 'ניקוי הפעלה חוזרת';

  @override
  String get legacyUi53dde4f2c0 => 'הכנסות הלקוח יופיעו לאחר תשלומים נרשמו.';

  @override
  String get legacyUide4e7f6fad => 'סגור חנות';

  @override
  String get legacyUi3dc631324c => 'מפת קרוב';

  @override
  String get legacyUid75dc68bbd => 'הקלאסטר';

  @override
  String get legacyUiadac69379a => 'קוד';

  @override
  String get legacyUiea6ac41a6a => 'הקוד הוא הכרחי.';

  @override
  String get legacyUi5b0f7590d0 => 'אוסף';

  @override
  String get legacyUi8901895fb1 => 'פקודה';

  @override
  String get legacyUif7e08456d0 => 'פרטים על פקודה';

  @override
  String get legacyUi6c4cb3de03 => 'צוות טקסט';

  @override
  String get legacyUibfed234d46 => 'פקודה לא זמינה';

  @override
  String get legacyUi45e5f3f72e => 'פקודות';

  @override
  String get legacyUi7a1994999d => 'החברה';

  @override
  String get legacyUi8599f5cc48 => 'שם חברה';

  @override
  String get legacyUi1e5f7dc45c => 'שם חברה';

  @override
  String get legacyUib55887f633 => 'החברה מעודכנת';

  @override
  String get legacyUi657063c67c => 'החברה מעודכנת';

  @override
  String get legacyUif1ab0a6f4e => 'ידנית מלאה';

  @override
  String get legacyUif14ebb39ce => 'גרסה Config';

  @override
  String get legacyUi755bea99c0 => 'Config עדכון';

  @override
  String get legacyUic69463a5a9 => 'הגדרת דואר יוצא מן הכלל.';

  @override
  String get legacyUic2d404cb7b => 'אישור סיסמה';

  @override
  String get legacyUiea3723a45c => 'אישור גישה מוגברת';

  @override
  String get legacyUi4a7c565d4c => 'אישור סיסמה';

  @override
  String get legacyUi5febc18b54 => 'אישור תשלום';

  @override
  String get legacyUi05a7fffae1 => 'אישור קבלת תשלום';

  @override
  String get legacyUi90d96c7cec => 'ביטוי אישור';

  @override
  String get legacyUic2f9b7b489 => 'מחוברים';

  @override
  String get legacyUib37456c453 => 'קשר';

  @override
  String get legacyUicc11b3a28f => 'הקשר';

  @override
  String get legacyUi3cf29aa7f5 => 'אידיאל מתמיד';

  @override
  String get legacyUic352b92e1f => 'ריצה מתמשכת';

  @override
  String get legacyUi347d3dbf17 => 'הפסקת קבועה';

  @override
  String get legacyUi49fdb038f4 => 'תבדקו מה הצופים יכולים לראות.';

  @override
  String get legacyUi02c6c04dec => 'עותק KML';

  @override
  String get legacyUi44fe06869f => 'קופץ Header';

  @override
  String get legacyUi3a9d77c901 => 'לא יכולתי לפתוח URL';

  @override
  String get legacyUi0c09a7eccc => 'לא יכולתי לפתוח את הקשר.';

  @override
  String get legacyUif2344997aa => 'לא יכולתי לפתוח את המסמך.';

  @override
  String get legacyUi2209ab63ce => 'לא הצלחתי לפתוח את הקובץ.';

  @override
  String get legacyUi5905ce4109 => 'לא הצלחתי לפתוח את הקובץ. קישור לקובץ';

  @override
  String get legacyUi9b09f53bdd => 'לא יכולתי לפתוח את הקישור.';

  @override
  String get legacyUi72be0e8616 => 'לא יכול לקחת קובץ';

  @override
  String get legacyUi76e835f8c3 => 'לא יכולתי לקחת את הקובץ.';

  @override
  String get legacyUiaef46d6729 => 'לא הצלחתי לקרוא את הקובץ הנבחר';

  @override
  String get legacyUi280c98ccef => 'מדינה Filter';

  @override
  String get legacyUi1c9a9315c9 => 'מדינה נדרש';

  @override
  String get legacyUid82b56cad9 => 'כיוון';

  @override
  String get legacyUi6e157c5da4 => 'יצירה';

  @override
  String get legacyUi318d1da4e0 => 'צור Admin';

  @override
  String get legacyUi0a62dd4d37 => 'צור נהג';

  @override
  String get legacyUie3429ab78d => 'יצירת Geofence';

  @override
  String get legacyUidb7c457634 => 'יצירת POI';

  @override
  String get legacyUicdd060d443 => 'יצירת תוכנית מחיר';

  @override
  String get legacyUi5d16c5ffd7 => 'יצירת משתמש תחת';

  @override
  String get legacyUiafe9a7ae15 => 'יצירת כרטיס';

  @override
  String get legacyUib25c91fe61 => 'יצירת משתמש';

  @override
  String get legacyUi705b0946b2 => 'יצירת רכב';

  @override
  String get legacyUi22a6b9d964 =>
      'צור לוח מדפסת מהיישום האינטרנט כדי לראות אותו כאן.';

  @override
  String get legacyUi769479a4d5 =>
      'צור קישור לטיול ציבורי כדי לשתף את מעקב הרכב חי.';

  @override
  String get legacyUi50aab1f7b5 => 'יצירת חיישן עבור הרכב הזה.';

  @override
  String get legacyUi0d2cd08b59 => 'יצירת מנהל';

  @override
  String get legacyUi6f876ff9c0 => 'יצירת לפחות פריט אחד לפני ייצוא.';

  @override
  String get legacyUic42adee4d7 => 'יצירת מכשיר מבלי לעזוב את הטופס';

  @override
  String get legacyUiaba922c9b5 => 'צור נהג';

  @override
  String get legacyUi6efd8652f4 =>
      'יצירת נהגים, ניהול כלי רכב מוקדמים, מסמכים ופעילות הנהג.';

  @override
  String get legacyUiba98384ac3 => 'יצירת geofence כדי להגדיר הודעות geofence.';

  @override
  String get legacyUif7b868f7d4 =>
      'יצירת נקודות עניין עם קטגוריה, סמל, צבע ושטח סובלנות.';

  @override
  String get legacyUie42ed33e33 => 'צור תוכנית מחירים מבלי לעזוב את הטופס הזה';

  @override
  String get legacyUie40f966076 =>
      'צור מסלולי נתיב באופן ידני או ממקור ומקום היעד, במידה נתמכת.';

  @override
  String get legacyUi567e040ce2 =>
      'יצירת מסלולים כדי להגדיר הודעות על התפרצות מסלול.';

  @override
  String get legacyUica09bbf34d =>
      'יצירת משתמשים תת-משתמשים ולשלוט באיזה כלי רכב הם יכולים לגשת.';

  @override
  String get legacyUi3afcbed7e6 => 'יצירת כרטיס';

  @override
  String get legacyUibdbcfa0af0 => 'יצירת משתמש';

  @override
  String get legacyUie7358de58e => 'צור משתמש מבלי לעזוב את טופס הרכב הזה';

  @override
  String get legacyUi505a950fbb => 'יצירת רכב';

  @override
  String get legacyUi1ef0c932b3 => 'צור את הנהג הראשון שלך כדי להתחיל משימות.';

  @override
  String get legacyUi7d3ca14313 =>
      'צור את הג\'יפנס הראשון שלך כדי להגדיר גבולות תפעוליים.';

  @override
  String get legacyUi60a39e1fde =>
      'צור את המקום הראשון שלך כדי לעקוב אחר נקודות פעולות.';

  @override
  String get legacyUi4fbf4f09cd =>
      'צור את המשתמש התחתון הראשון שלך כדי לשתף גישה שנבחרה.';

  @override
  String get legacyUiaccf40c89b => 'יצרנית';

  @override
  String get legacyUia5682ef199 => 'יצרנו : ';

  @override
  String get legacyUi5db1542e68 => 'נוצר ב';

  @override
  String get legacyUif1c69716be => 'נוצר ב';

  @override
  String get legacyUidd097a2297 => 'Credentials';

  @override
  String get legacyUi9f58b9e39b =>
      'המנהל ישתמש בנתונים המאפשרים לך להיכנס ל-OpenVTS';

  @override
  String get legacyUiec535bab6f =>
      'המשתמש יוכל להשתמש ב-Credentials כדי להיכנס ל-OpenVTS';

  @override
  String get legacyUi8a45d339a6 => 'אשראי';

  @override
  String get legacyUic3dc6e3ef9 =>
      'עדכונים של אשראי, תשלום או חיוב יופיעו כאן.';

  @override
  String get legacyUibfac50d642 => 'אשראי';

  @override
  String get legacyUie070de2244 => 'מטבע';

  @override
  String get legacyUiea4b114ac6 => 'המדינה הנוכחית';

  @override
  String get legacyUieeed986410 => 'הלוואות הנוכחיות';

  @override
  String get legacyUibe1ac4e322 => 'צעד הנוכחי';

  @override
  String get legacyUi9c378938cd => 'קובץ Custom';

  @override
  String get legacyUi28be3fd018 => 'דומיין קואליציה';

  @override
  String get legacyUif130609dfc => 'קואליציה Range';

  @override
  String get legacyUia9d9e61bf2 => 'קטגוריה מותאמת אישית (למשל \"מוכר\")';

  @override
  String get legacyUi0354c8896b => 'דומיין Custom';

  @override
  String get legacyUi3a55eba66f => 'דומיין מותאם אישית וצבע המותג.';

  @override
  String get legacyUi9f1d0368da => 'לקוחות Expiry';

  @override
  String get legacyUi1588fe44aa => 'הלקוח תאריך פתיחה';

  @override
  String get legacyUib13a49701d => 'בקשות הלקוח להחדלה';

  @override
  String get legacyUi0c919bd08d => 'שירות לקוחות פועל';

  @override
  String get legacyUidce04fd315 => 'קובץ…';

  @override
  String get legacyUi118de3988f => 'קציר';

  @override
  String get legacyUi5c487cb2d8 =>
      'נקודות הכנסה יומיות אינן זמינות עבור טווח זה.';

  @override
  String get legacyUi99c0019cc6 => 'לוגו אפל';

  @override
  String get legacyUia167278399 => 'לוגו אפל מעודכן';

  @override
  String get legacyUi2b197ef6be =>
      'יומני מסד הנתונים והטלמטיקה חיה יופיעו כאן.';

  @override
  String get legacyUi6bb4b674b3 => 'טווח תאריכים';

  @override
  String get legacyUie3d06ca6a1 => 'תאריך זמן Range';

  @override
  String get legacyUic65ea4ae01 => 'טווח תאריכים';

  @override
  String get legacyUi853aab7f56 => 'תאריך / זמן';

  @override
  String get legacyUi842b7b5d71 => 'תאריכים';

  @override
  String get legacyUi987b9ced08 => 'יום';

  @override
  String get legacyUi82c29dd5fa => 'יום / לילה השוואה';

  @override
  String get legacyUibfb1ba6e3e => 'יום / לילה טווח';

  @override
  String get legacyUicf558941e0 => 'חובות';

  @override
  String get legacyUibb3cec5175 => 'דלקת אשראי';

  @override
  String get legacyUi6bccca646f => 'דחוס';

  @override
  String get legacyUi1dcab135ef => 'דפוס';

  @override
  String get legacyUi15462a4954 => 'דפוס אירועים כפולים';

  @override
  String get legacyUi6184deb041 => 'תוכנית דפוס';

  @override
  String get legacyUiee1b9a9f23 => 'חשבונית מוחלטת';

  @override
  String get legacyUie81c14c990 => 'מחק נהג';

  @override
  String get legacyUi749f8e14e3 => 'תגיות: משתמש';

  @override
  String get legacyUi0a0a90f6c5 => 'משתמש מוחלף';

  @override
  String get legacyUi4bcd1233a1 => 'תגיות admin';

  @override
  String get legacyUi6fd38c1fb9 => 'מטה מנהל';

  @override
  String get legacyUie8df0b7902 => 'מחק מסמך?';

  @override
  String get legacyUi4ecae3e148 => 'מחק מסמך?';

  @override
  String get legacyUid1571af327 => 'חשבונות נהג';

  @override
  String get legacyUia34ada32da => 'סוללה Sensor';

  @override
  String get legacyUi1ce5593800 => 'למחוק את המסמך הזה?';

  @override
  String get legacyUi6a58093cab => 'עקבו אחרי track link';

  @override
  String get legacyUi9afe6c7b95 => 'משתמש מוחלף';

  @override
  String get legacyUif7ff7065a9 => 'מחק רכב';

  @override
  String get legacyUi441bda6cd8 => 'מוחק';

  @override
  String get legacyUif7c094a571 => 'רצועות מוחלפות';

  @override
  String get legacyUic6bdaac949 => 'דלהי';

  @override
  String get legacyUibc4f986ecb => 'משלוחים';

  @override
  String get legacyUi921a6f6b55 => 'משלוחי יומן';

  @override
  String get legacyUib2c4e6cb46 => 'דומיין Login';

  @override
  String get legacyUi4675a25777 => 'דומיין לוגו';

  @override
  String get legacyUi59013d16af => 'תיאור הבקשה או הבעיה';

  @override
  String get legacyUi55f8ebc805 => 'תיאור';

  @override
  String get legacyUi388de6fa3a => 'תיאור (optional)';

  @override
  String get legacyUi763630a9ce => 'תיאור הוא הכרחי.';

  @override
  String get legacyUi8a96cce5e5 => 'תיאור חייב להכיל לפחות אות או מספר אחד.';

  @override
  String get legacyUidc3decbb93 => 'פרטים';

  @override
  String get legacyUia5a74a6df0 => 'מכשיר';

  @override
  String get legacyUid69ba8a9eb => 'תגיות +SIM';

  @override
  String get legacyUic587837fda => 'מכשיר IMEI';

  @override
  String get legacyUif59a7a21bb => 'מכשיר התקנת';

  @override
  String get legacyUi219288726d => 'רק במכשיר זה';

  @override
  String get legacyUi554dd558bd => 'תגיות:';

  @override
  String get legacyUi20d5df8b4a => 'סוג מכשיר';

  @override
  String get legacyUi30de920ef1 => 'המכשיר שנוצר ונבחר';

  @override
  String get legacyUi3c47b57c83 => 'תגית Device';

  @override
  String get legacyUi6d2870160a => 'מכשיר שעה';

  @override
  String get legacyUi21fe5a18d0 => 'מכשיר עודכן.';

  @override
  String get legacyUidf485c8713 => 'מכשירים';

  @override
  String get legacyUibb73469225 => 'להוריד את הקישור מבלי למחוק את הקישור.';

  @override
  String get legacyUid3e4b30e10 => 'Discard & Refresh - רעננה';

  @override
  String get legacyUi427dc4f0cd => 'לפטר מנהל חדש?';

  @override
  String get legacyUid1b8679c63 => 'להוריד משתמש חדש?';

  @override
  String get legacyUi6012a2d760 => 'להוריד רכב חדש?';

  @override
  String get legacyUifb0a3e6787 => 'שימוש בדיסק';

  @override
  String get legacyUi70afe9eff3 => 'דחייה';

  @override
  String get legacyUi515aa7ad86 => 'תצוגה של הקשר geofence המוקדמת.';

  @override
  String get legacyUi37bbdde1a6 => 'הצג גבולות גיאוגרפיה על המפה';

  @override
  String get legacyUi2eebf5225a => 'הצגת מסלולי החיפוש המוגנים על המפה';

  @override
  String get legacyUifb71a3779e => 'מרחק רבייה';

  @override
  String get legacyUib3262ecb53 => 'מרחק משתנה';

  @override
  String get legacyUiac3f0eb0ea => 'מרחק / שעות';

  @override
  String get legacyUi2c21f68832 => 'מסמך סוג';

  @override
  String get legacyUi7615530d7a => 'מסמך URL אינו זמין.';

  @override
  String get legacyUi6dad05c10e => 'מסמכים פעילויות';

  @override
  String get legacyUibd9a0f027e => 'מסמך נמחק.';

  @override
  String get legacyUi3859bdaa8c => 'כותרת מסמך';

  @override
  String get legacyUi300b6ef0cd => 'מסמך סוג';

  @override
  String get legacyUi9b10914d8b => 'דומיין';

  @override
  String get legacyUifb349182fc => 'דומיין & צבע';

  @override
  String get legacyUi8b58eea04e => 'שמירה על דומיין וצבע המותג';

  @override
  String get legacyUi0ec2ae5cda => 'דומיין, לוגו, favicon וצלם המותג.';

  @override
  String get legacyUibfa50c7a38 => 'תסריט';

  @override
  String get legacyUi2e617aeb36 =>
      'צייר מעגלים, פוליגונים, קווי עקיצות וגבולות קו על המפה.';

  @override
  String get legacyUid952b9d3da =>
      'צייר את מסלול המסלול הראשון שלך כדי להתחיל לעקוב.';

  @override
  String get legacyUi0ecf1d5bc0 => 'נהיגה';

  @override
  String get legacyUi845a6bd3ab => 'פרופיל נהג';

  @override
  String get legacyUi450d68e4fe => 'נהגים פעולות';

  @override
  String get legacyUid1ba6aea38 => 'הנהג הועבר';

  @override
  String get legacyUifbaa386fbc => 'הפרופיל והפרופיל של הנהג יופיעו כאן.';

  @override
  String get legacyUi017bb97653 => 'נהג יצר';

  @override
  String get legacyUif8acdd5348 => 'יצירת מנהל או עדכונים של נהגים יופיעו כאן.';

  @override
  String get legacyUib057fefdc2 => 'נהג נמחק.';

  @override
  String get legacyUi63a7342acd => 'נהג שם';

  @override
  String get legacyUi8d30cc59a1 => 'נהג לא נרשם';

  @override
  String get legacyUia010b0a25f => 'נהג חדש מעודכן';

  @override
  String get legacyUifdd68e9960 => 'נהג עבודה';

  @override
  String get legacyUi3d14659ca9 => 'רדוף';

  @override
  String get legacyUi87bd16c150 => 'ריצה גמורה הושלמה';

  @override
  String get legacyUi91310be76f => 'דובאי';

  @override
  String get legacyUi1370004da7 => 'משך';

  @override
  String get legacyUia051787af6 => 'כל קובץ מצורף חייב להיות 5MB או פחות.';

  @override
  String get legacyUi9bb58b2d1b => 'מזרח';

  @override
  String get legacyUi7de491bedc => 'חברת EDIT';

  @override
  String get legacyUi5b7faa9d61 => 'EDIT מכשיר';

  @override
  String get legacyUicf5ddc10b3 => 'ערוך נהג';

  @override
  String get legacyUi13a7a7c3a7 => 'תוכנית EDIT';

  @override
  String get legacyUicd280a41f7 => 'ערוך פרופיל';

  @override
  String get legacyUi19d57bd021 => 'אודי SIM';

  @override
  String get legacyUi4a0fe224b9 => 'EDIT סנטור';

  @override
  String get legacyUic8e262db5b => 'Edit Sub משתמש';

  @override
  String get legacyUi38a1cb0f89 => 'חבר צוות Edit';

  @override
  String get legacyUi0e457253ad => 'Edit משתמש';

  @override
  String get legacyUib213eb6d7b => 'רכב Edit';

  @override
  String get legacyUid03750ccbf => 'חברת EDIT';

  @override
  String get legacyUi15141eab3a => 'ערוך פרופיל';

  @override
  String get legacyUi84add5b295 => 'אימייל';

  @override
  String get legacyUi5c10b588a9 => 'אימייל (optional)';

  @override
  String get legacyUi094f6a5934 => 'דוא״ל או שם משתמש';

  @override
  String get legacyUi79d1feaf62 => 'מצב הדואר האלקטרוני';

  @override
  String get legacyUia674e88b73 => 'אימות דואר אלקטרוני';

  @override
  String get legacyUic1feb155ec => 'אפשרות ל-Demo Login';

  @override
  String get legacyUi7cf7a0d02a => 'מאפשרת חתימה ציבורית';

  @override
  String get legacyUif6321257f1 => 'תן לי את הקישור הציבורי הזה.';

  @override
  String get legacyUid093b28018 => 'להורדה / Refrigeration';

  @override
  String get legacyUi0af149c2ed => 'הצפנה';

  @override
  String get legacyUic1f65ddb75 => 'מנוע';

  @override
  String get legacyUi49dda3d71a => 'שעות מנוע';

  @override
  String get legacyUi4c9c7856d1 => 'הקוד 6 ספרות';

  @override
  String get legacyUibc96ad8350 => 'הזן סכום דצימלי עם מקסימום 2 מקומות דצימלי';

  @override
  String get legacyUib0e59c93d7 => 'הזן סכום תוקף.';

  @override
  String get legacyUi6d59e6aee7 => 'הזן סיבה ל- 5–500 תווים';

  @override
  String get legacyUi571c7347b7 => 'הקלד סיבה של 5–500 תווים.';

  @override
  String get legacyUi18b809c9fb => 'כניסה למאמר הפקודה';

  @override
  String get legacyUid5cd51c7b9 => 'הכנס את סכום ההלוואה';

  @override
  String get legacyUibe7572b6c5 => 'כניסה למדינה או לשטח';

  @override
  String get legacyUid148321ad7 => 'הזן את הקוד ה- 6';

  @override
  String get legacyUi0d639c50f1 => 'הזן את הקוד ה-6-דפים ששלחנו לך';

  @override
  String get legacyUi6d1e849865 => 'הקלד את OTP שנשלח לידיעתך.';

  @override
  String get legacyUied634c4edc =>
      'הזן את כתובת הדואר האלקטרוני או שם המשתמש שבו השתמשת כדי להיכנס. אם החשבון קיים, נשלח לך קישור להגדרה מחדש במועד מוגבל.';

  @override
  String get legacyUi1378167d52 => 'הזן את הסיסמה שלך';

  @override
  String get legacyUib6334ab817 => 'הזן את שם המשתמש או את הדואר האלקטרוני שלך';

  @override
  String get legacyUic7fb317725 => 'הישות';

  @override
  String get legacyUi04d694e298 => 'איתור ID';

  @override
  String get legacyUi948542c1d6 => 'טעות / קריטי';

  @override
  String get legacyUic250d77524 => 'פרטים על האירוע';

  @override
  String get legacyUi894b1c749d => 'אירוע ID';

  @override
  String get legacyUif8e451a5d0 => 'אירועים לא זמינים';

  @override
  String get legacyUief09596668 => 'דמוי יציאה';

  @override
  String get legacyUia689a999a5 => 'חוסל';

  @override
  String get legacyUib98d67213b => 'Expiring';

  @override
  String get legacyUi57fe01159c => 'תאריך פתיחה (אופציונלי)';

  @override
  String get legacyUi1275b51587 => 'תאריך/זמן פתיחה';

  @override
  String get legacyUi6b440cd506 => 'תאריך גמר';

  @override
  String get legacyUic9f6710324 => 'הסתייגות חייבת להיות בעתיד.';

  @override
  String get legacyUif3e4fadb9e => 'ייצוא';

  @override
  String get legacyUi416a52a386 => 'ייצוא KML';

  @override
  String get legacyUi09b28aeb8d => 'FCM טוקי';

  @override
  String get legacyUic2bf1a9df5 => 'FCM טוקן האחרון 10';

  @override
  String get legacyUi82da67b211 => 'פייסבוק';

  @override
  String get legacyUi09fef5d8d9 => 'נכשל';

  @override
  String get legacyUid68666787d => 'שולחנות נכשלים';

  @override
  String get legacyUi706b9a59b6 => 'לא הצליחו להעלות את הערים';

  @override
  String get legacyUi6eb9516fdf => 'לא הצליחו להעלות את המדינות';

  @override
  String get legacyUi4bc4b2e555 => 'לא הצליחו להעלות פרטים';

  @override
  String get legacyUia7bc426a05 => 'לא הצלחתי להציג את כל הפרטים של הרכב.';

  @override
  String get legacyUia17267ffa7 => 'לא הצליחו להעלות את המדינות';

  @override
  String get legacyUi6bb1f1d9fb => 'עדכן סטטוס נכשל';

  @override
  String get legacyUi1656649117 => 'כישלון';

  @override
  String get legacyUib7ef43c84d => 'קוד כשלון';

  @override
  String get legacyUi41510b1b21 => 'מסר כישלון';

  @override
  String get legacyUi8db6a2f1d3 => 'מהיר';

  @override
  String get legacyUiadc7ac2ae5 => 'מהיר יותר';

  @override
  String get legacyUib0f47aaf77 => 'Favicon';

  @override
  String get legacyUi7d9baea15f => 'Favicon עדכון';

  @override
  String get legacyUi2c3cafa4db => 'קובץ';

  @override
  String get legacyUi55fee60744 => 'קובץ URL אינו זמין.';

  @override
  String get legacyUif76f22f075 => 'קובץ מעל 10MB גבול.';

  @override
  String get legacyUi7e184124be => 'הקובץ נדרש';

  @override
  String get legacyUi36f2202687 => 'הקובץ חייב להיות 10MB או קטן יותר.';

  @override
  String get legacyUi937fd74b36 => 'SIM כרטיסים';

  @override
  String get legacyUi15db08d15e => 'מסנן יומני פעילות';

  @override
  String get legacyUi582198fab2 => 'מנהל פילטר';

  @override
  String get legacyUi9911a4c0ed => 'מכשירים מסנן';

  @override
  String get legacyUi6a7fe2dc2c => 'פילטר נהגים';

  @override
  String get legacyUi5439ccf95d => 'פילטרים ג\'יפנים';

  @override
  String get legacyUif1fe9835a2 => 'צוות הפילטר';

  @override
  String get legacyUi8cfc14a859 => 'משתמשים Filter';

  @override
  String get legacyUia9d1432d0d => 'פילטר רכב';

  @override
  String get legacyUiaa234fb61d => 'בסיס אש';

  @override
  String get legacyUib15839eae8 => 'Firebase Initialized - התחלה';

  @override
  String get legacyUi916a78d701 => 'קודם';

  @override
  String get legacyUic617ebad3b => 'תיקון בעיות אימות לפני הבדיקה';

  @override
  String get legacyUi4d4e9621c4 => 'צי סטטוס';

  @override
  String get legacyUi1cc8d18151 => 'שכחת סיסמה?';

  @override
  String get legacyUibaa0e2872d => 'חתימה חינם Credit';

  @override
  String get legacyUi236ddee138 => 'מאת admin';

  @override
  String get legacyUi19fe826cc8 => 'מתוך Email';

  @override
  String get legacyUi64346b483c => 'שם מלא';

  @override
  String get legacyUi9f8ce19bf4 => 'כתובת מלאה';

  @override
  String get legacyUieeb692087d => 'שם מלא';

  @override
  String get legacyUifcee5b52cc => 'GMT תוצאות';

  @override
  String get legacyUi590df4df1f => 'GMT offset חייב להשתמש בפורמט +05:30.';

  @override
  String get legacyUi0933ed5657 => 'GPS דוגמאות';

  @override
  String get legacyUicbb0014411 => 'תחנת גז';

  @override
  String get legacyUifc45f9b7a9 => 'גנרטור';

  @override
  String get legacyUi549f31c53e => 'יצירת מסלול';

  @override
  String get legacyUidfde035f40 => 'גיאוגרפיה';

  @override
  String get legacyUi5cdf1dbd7e => 'גיאוגרפיות';

  @override
  String get legacyUic09b487feb => 'תגיות Replay';

  @override
  String get legacyUi5442e2b64f => 'ג\'יטהוב';

  @override
  String get legacyUi1efbf15894 => 'קבוצת כלי רכב קרובים לקבוצות עם זום נמוך';

  @override
  String get legacyUiac69db7d02 => 'תרשים צמיחה';

  @override
  String get legacyUibc4359231d => 'ג\'ימינג';

  @override
  String get legacyUifa8a6b01e3 => 'ראשי » Copy';

  @override
  String get legacyUi071c1366b0 => 'דיוק גבוה יותר משתמש ב-Lookups.';

  @override
  String get legacyUi90ccd64974 => 'היסטוריה';

  @override
  String get legacyUic3669ffe53 => 'ההיסטוריה צריכה רכב עם IMEI מהטלמטיקה חי.';

  @override
  String get legacyUi8d4a22ea2b => 'הערכים ההיסטוריים אינם מספרים.';

  @override
  String get legacyUidbb927867e => 'בית חולים';

  @override
  String get legacyUi3960ec4ca5 => 'אורח';

  @override
  String get legacyUiadd03be31a => 'Host, Port ו- Encryption';

  @override
  String get legacyUi9c4ba7d047 => 'מלון';

  @override
  String get legacyUi1e3beed01c =>
      'כמה זמן נתונים היסטוריים נשמרים לפני ניקוי.';

  @override
  String get legacyUi2635a51635 => 'כיצד יזוהה מנהל הפלטפורמה.';

  @override
  String get legacyUi0f053057ee => 'כיצד המשתמש יזוהה על הפלטפורמה.';

  @override
  String get legacyUi077f5f9dad => 'יש לי כבר קישור מחדש';

  @override
  String get legacyUibff7cfa991 => 'ICCID (אופציונלי)';

  @override
  String get legacyUidc7458a51a => 'IMEI נדרש כדי להעלות יומני טלמטיקה.';

  @override
  String get legacyUif4c88fb92e => 'IMEI נדרש כדי להעלות אירועים כלי רכב.';

  @override
  String get legacyUi7e77081c51 => 'IMEI צריך לשלוח פקודות.';

  @override
  String get legacyUif44426c787 =>
      'IMEI אינו זמין עבור רכב זה. מציג רק את המפה חיה סיכום.';

  @override
  String get legacyUi8a4b9cf4a9 => 'IMEI נעדרים';

  @override
  String get legacyUi11da2cb7f0 => 'IMSI (אופציונלי)';

  @override
  String get legacyUi716f63b96e => 'איקוני';

  @override
  String get legacyUi7e5a975b6a => 'זהות';

  @override
  String get legacyUi2d40c36445 => 'הצתה';

  @override
  String get legacyUif2d738d99c => 'מקור השפעה';

  @override
  String get legacyUi4157fc56ab => 'תמונה רחבה מדי. מקס 2 MB';

  @override
  String get legacyUifcf7141427 => 'תמונה רחבה מדי. מקס 5 MB';

  @override
  String get legacyUieeec98db23 => 'ייבוא CSV';

  @override
  String get legacyUieebd26ef51 => 'אי-פעיל - 48 שעות';

  @override
  String get legacyUi4b631f6984 => 'מידע';

  @override
  String get legacyUi29981bf033 => 'סכום האשראי הראשוני המוקצה לחשבון מנהל זה.';

  @override
  String get legacyUi58984ab1ac => 'אשראי ראשוני';

  @override
  String get legacyUi5721bbef40 => 'Instagram אינטרנט';

  @override
  String get legacyUi9b5ca633e8 => 'חשבונות לא מספיקים';

  @override
  String get legacyUi2ab95a4afe => 'מנהל אישור לא חוקי.';

  @override
  String get legacyUicfa3e9c7e1 => 'פריט הזיכרון שנוצר.';

  @override
  String get legacyUi32091e3797 => 'מצב ההמצאה';

  @override
  String get legacyUia430dcf58c => 'ג\'יין סמית';

  @override
  String get legacyUi049874e4f7 => 'KML עותקים לקליפ';

  @override
  String get legacyUi62fc561458 => 'המשיכו לבקש';

  @override
  String get legacyUic67dd20ee8 => 'מפתח';

  @override
  String get legacyUi52c4afe84f => 'סטודיו Landmark';

  @override
  String get legacyUid1c69a859a => 'אחרונה';

  @override
  String get legacyUi43df3046ba => 'השינוי האחרון';

  @override
  String get legacyUi7a78ad49d8 => 'הכנסות החודש האחרון';

  @override
  String get legacyUicec3d948d9 => 'תשלום אחרון';

  @override
  String get legacyUiada1b72559 => 'הבדיקה האחרונה';

  @override
  String get legacyUi43dab84ff6 => 'לוגו האחרון';

  @override
  String get legacyUib916a123cc => 'הכנסות החודש האחרון';

  @override
  String get legacyUi76c1ed9309 => 'השבוע שעבר';

  @override
  String get legacyUieb3a622ae8 => 'ארוכה / Long';

  @override
  String get legacyUi1e5421b5bc => 'לטי / Lng';

  @override
  String get legacyUidecd7ca800 => 'אחרונה';

  @override
  String get legacyUiefaed3a1b0 => 'השאר ריק כדי לשמור על הסיסמה הנוכחית';

  @override
  String get legacyUib8100f5ba8 => 'ספרייה';

  @override
  String get legacyUi3229609e15 => 'רישיון';

  @override
  String get legacyUi99929a05d8 => 'רישיון חסום';

  @override
  String get legacyUi7452738cf9 => 'רישיון שניתן';

  @override
  String get legacyUibbe96bcfaa => 'רישיון שימוש';

  @override
  String get legacyUib957e7bd7b => 'רישיון חסום';

  @override
  String get legacyUiee92c8a4b6 => 'רישיונות';

  @override
  String get legacyUi6731d7cd1a => 'אור לוגו';

  @override
  String get legacyUi6a1c6c8807 => 'לוגו אור עדכון';

  @override
  String get legacyUi24d948e4bd => 'הגבלת';

  @override
  String get legacyUied1ed2b68d => 'קישור לקובץ';

  @override
  String get legacyUi36d1b59b88 =>
      'קישור הרכב למשתמש הראשי, GPS מכשיר ותכנית המחירים.';

  @override
  String get legacyUi6b6390a441 => 'לינקדאין';

  @override
  String get legacyUi4ac08d16b8 => 'להורדה הודעות קודמות';

  @override
  String get legacyUidfe60ca92e => 'לטעון עוד';

  @override
  String get legacyUifc53db81a0 => 'להוריד עוד מהשרת';

  @override
  String get legacyUi949d7ee41c => 'לוב מבוגר';

  @override
  String get legacyUi6db90a0ab6 => 'לואיז';

  @override
  String get legacyUi326ad2f9f8 => 'רכישת כלי רכב מסוגים מסוימים';

  @override
  String get legacyUi8936529136 => 'רכישת כלי רכב זמינים';

  @override
  String get legacyUi9f1e0ce448 => 'טעינה של מסמכים';

  @override
  String get legacyUide261e9b89 => 'לוגים לובשים';

  @override
  String get legacyUi324989adf0 => 'טוען חיישנים';

  @override
  String get legacyUid219c68101 => 'מיקום';

  @override
  String get legacyUi2350df02c2 => 'Log פרטים';

  @override
  String get legacyUiaacbd6aa68 => 'רישום ID';

  @override
  String get legacyUia3d749050e => 'Login כמשתמש';

  @override
  String get legacyUi31a519ee99 =>
      'שינויים ב-Login, Password או Status של חשבון יופיעו כאן.';

  @override
  String get legacyUi16b583cf21 => 'לוגים לא זמינים';

  @override
  String get legacyUi4c57f0c88d => 'לונדון';

  @override
  String get legacyUi3bf98fa618 => 'מארק קרא';

  @override
  String get legacyUia95e85aed5 => 'מקס';

  @override
  String get legacyUi35f72dc38d => 'Max מהירות';

  @override
  String get legacyUi03a68b7d8b => 'שימוש בזיכרון';

  @override
  String get legacyUi68f4145fee => 'הודעה';

  @override
  String get legacyUi54a144c1dd => 'הודעה דיספייס';

  @override
  String get legacyUi23b9e4546e => 'תגידו את מנהל הצי שלכם כאן.';

  @override
  String get legacyUi8d546a6dea => 'מטרה';

  @override
  String get legacyUi251edc0eb5 => 'מטא נתונים';

  @override
  String get legacyUic0b8960edf => 'Metadata עותק';

  @override
  String get legacyUi7eb0cee888 => 'מין';

  @override
  String get legacyUib6bcd4535a => 'לפחות 3 תווים…';

  @override
  String get legacyUi925c181c00 => 'מינימום 6 תווים';

  @override
  String get legacyUi092f99ea11 => 'דקה';

  @override
  String get legacyUib1d7024593 => 'מנוע';

  @override
  String get legacyUia0d9c28a1e => 'תאימות (אופציונלית )';

  @override
  String get legacyUi5968acfb01 => 'מספר נייד';

  @override
  String get legacyUic242b24d94 => 'Prefix נייד';

  @override
  String get legacyUi802cdad736 => 'מנוע push';

  @override
  String get legacyUi00618b3856 =>
      'טלפון נייד וכתובת דואר אלקטרוני המשמשים לתקשורת.';

  @override
  String get legacyUi5d96299833 => 'מספר טלפון נייד (אופציונלי)';

  @override
  String get legacyUi2ab961738f => 'מנוע Prefix';

  @override
  String get legacyUi90ee975346 => 'תפריט נייד (אופציונלי)';

  @override
  String get legacyUiaa6630b79b => 'רישום נייד push retreated.';

  @override
  String get legacyUia1e34f9157 => 'עוד פעולות';

  @override
  String get legacyUi86c0a35ec8 => 'עוד אפשרויות';

  @override
  String get legacyUi69d9f3e5ae => 'מוזיאון';

  @override
  String get legacyUi4ff2aa7688 => 'הכרטיסים שלי';

  @override
  String get legacyUi2e65b706ae => 'שם וכתובת נדרשים.';

  @override
  String get legacyUi1eee3afea2 => 'ניווט';

  @override
  String get legacyUiccfb5f0286 => 'POI חדש';

  @override
  String get legacyUi4894cb39ee => 'סיסמה חדשה';

  @override
  String get legacyUidcaa5db473 => 'כרטיס חדש';

  @override
  String get legacyUib85e445f60 => 'משתמש חדש';

  @override
  String get legacyUia273c96341 => 'רכב חדש';

  @override
  String get legacyUie0725b6664 => 'New גיאופנס';

  @override
  String get legacyUif39fa269a9 => 'New מסלול';

  @override
  String get legacyUi395e182389 => 'משתמשים חדשים יופיעו כאן.';

  @override
  String get legacyUi2213317245 => 'מכוניות חדשות יופיעו כאן.';

  @override
  String get legacyUi4bfc194b68 => 'עמוד הבא';

  @override
  String get legacyUi1097b553dc => 'לילה';

  @override
  String get legacyUi4276e6ab2a => 'אין נתונים';

  @override
  String get legacyUi3de93f521b => 'אין מכשיר';

  @override
  String get legacyUi79858167e6 => 'לא עוד נקודות';

  @override
  String get legacyUia434e9985c => 'אין ספק';

  @override
  String get legacyUi7094ba4f01 =>
      'אין תרומה פעילה. טיולים חדשים מופיעים כאן כאשר dispatch מקצה אותם.';

  @override
  String get legacyUia9206f399a => 'אין יומני פעילות';

  @override
  String get legacyUi8bd5b910e5 => 'לא נמצאו יומני פעילות';

  @override
  String get legacyUic38a37a193 => 'אין פעילות שתואמת את המסננים שלך.';

  @override
  String get legacyUibff9905096 => 'אין פעילות רשומה עדיין.';

  @override
  String get legacyUi0f5cca70f8 => 'לא נמצאו מנהלים';

  @override
  String get legacyUi31d3df94ab => 'לא נמצאו מנהלים';

  @override
  String get legacyUic0d322c2b0 => 'אין נתונים לאימוץ';

  @override
  String get legacyUie5d64448e5 => 'ללא אזהרה';

  @override
  String get legacyUi501176c9f8 => 'אין נתונים אנליטיים';

  @override
  String get legacyUi63f5349bb8 => 'אין משתמשים מיועדים';

  @override
  String get legacyUi852751d61f => 'לא מכוניות מנוהלות';

  @override
  String get legacyUi7546829892 => 'לא נמצאו פעילויות חיוביות';

  @override
  String get legacyUi657275c0c1 => 'אין ערים זמינות עבור מדינה זו';

  @override
  String get legacyUia130e0f01b => 'אין היסטוריה של מפקד';

  @override
  String get legacyUi92db635f14 => 'אין פקודות עדיין';

  @override
  String get legacyUi14a4bfc72c => 'אין טיולים מלאים בחודש זה.';

  @override
  String get legacyUiee9c2e1df0 => 'לא קונפליקט';

  @override
  String get legacyUic3017a3316 => 'עוד לא שיחה';

  @override
  String get legacyUic140165b8f => 'אין היסטוריה של אשראי עדיין.';

  @override
  String get legacyUic8114767e8 => 'אין לוח התקנים מותאם';

  @override
  String get legacyUi7be70212b0 => 'אין נתונים יומיים ולילה עבור טווח זה.';

  @override
  String get legacyUi2a4eb69350 => 'אין פרטים';

  @override
  String get legacyUi03ca0261ac => 'אין מכשיר';

  @override
  String get legacyUi893d388d16 => 'אין מכשיר המוקדש לרכב זה.';

  @override
  String get legacyUi8386fe15ef => 'אין מסמכים';

  @override
  String get legacyUi017ce6604c => 'אין מסמכים מעלה';

  @override
  String get legacyUiec7eb3c93e => 'אין מסמכים הועלה yet.';

  @override
  String get legacyUi54e1079e44 =>
      'עדיין אין מסמכים. העלה את המסמך הראשון שלך באמצעות כפתור ההעלאה.';

  @override
  String get legacyUia419748e62 => 'לא נמצאו תוצאות לנהג';

  @override
  String get legacyUi98e6629503 =>
      'אין סוגים של מסמכי נהג מוגדרים. שאל את מנהל המערכת שלך להוסיף אחד.';

  @override
  String get legacyUi36f5cbf894 => 'אין רישיון נהיגה';

  @override
  String get legacyUic5dc9718a6 => 'אין נהגים';

  @override
  String get legacyUi7a127d70b3 => 'אין נהגים זמינים';

  @override
  String get legacyUi9c8198d34d => 'לא נמצאו נהגים';

  @override
  String get legacyUi208ffc64d1 => 'פרטים לא נמצאו אירועים';

  @override
  String get legacyUiec11a02374 =>
      'אין אירועים עבור טווח התאריכים והסמלים שנבחרו.';

  @override
  String get legacyUia48cbba615 => 'לא נמצאו אירועים';

  @override
  String get legacyUi81ab95b9f0 => 'אין אירועים עדיין';

  @override
  String get legacyUi774a252215 => 'אין קבצים זמינים.';

  @override
  String get legacyUi35f65e1e57 => 'אין גיאוגרפיה זמינה.';

  @override
  String get legacyUi019549899f => 'לא ג\'יפנים עדיין';

  @override
  String get legacyUi5358cec56d => 'אין נקודות היסטוריה';

  @override
  String get legacyUia0ed9c8031 => 'אין נקודות היסטוריה עבור טווח זה.';

  @override
  String get legacyUi8bf09d954a => 'אין מכוניות מקושרות זמינות';

  @override
  String get legacyUif48787eb30 => 'לא נמצאו קבצים';

  @override
  String get legacyUi6b68d448a0 => 'לא נמצאו תוצאות עבור רכב זה';

  @override
  String get legacyUic7462a9dac => 'לא לוגים עדיין';

  @override
  String get legacyUi1db215fbaa => 'אין תוצאות עבור החיפוש שלך.';

  @override
  String get legacyUia734fde29a => 'לא מתאים ל-pois';

  @override
  String get legacyUi2d928306c1 => 'לא מתאים לנהגים';

  @override
  String get legacyUid6e8839481 => 'לא מתאים לגיאוגרפיה';

  @override
  String get legacyUif6830db2e7 => 'לא מתאים ללימודי גבולות';

  @override
  String get legacyUi748bd377da => 'ללא תואם שיא';

  @override
  String get legacyUi6590e5eab8 => 'אין תואמות לדרכים';

  @override
  String get legacyUid17e9558cf => 'אין תואם משתמשים מתחת למשתמש';

  @override
  String get legacyUif1d8690cd7 =>
      'לא נמצאו רכבים תואמים. נסה חיפוש או פילטר אחר.';

  @override
  String get legacyUic04921f8d9 => 'עדיין אין הודעות';

  @override
  String get legacyUi2449a03436 => 'אין נתונים מודרניים';

  @override
  String get legacyUi50806db52e => 'לא נמצאו הגדרות הודעה';

  @override
  String get legacyUic1f531f996 => 'לא נמצאו תשלומים';

  @override
  String get legacyUiaf4a7f06d0 => 'לא נמצאו תוכניות';

  @override
  String get legacyUi4ae157aff3 => 'אין אזהרות אחרונות.';

  @override
  String get legacyUi26776d0320 => 'אין משתמשים אחרונים';

  @override
  String get legacyUi42ec1ecf96 => 'לא מכוניות אחרונות';

  @override
  String get legacyUi9833364a35 => 'אין מסלולים זמינים.';

  @override
  String get legacyUid233dd5d9f => 'עוד אין מסלולים';

  @override
  String get legacyUic9bfb1492b => 'לא נמצאה פעילות אבטחה.';

  @override
  String get legacyUid07b6b93d6 => 'אין רכבים נבחרים';

  @override
  String get legacyUi5653bf7251 => 'אין נקודות סוללה עבור טווח זה.';

  @override
  String get legacyUi1ef59c9c2b => 'אין חיישנים';

  @override
  String get legacyUi3c30b80f16 => 'אין חיישנים מותאמים למכונית זו.';

  @override
  String get legacyUicbae766d34 => 'לא נמצאו פעילויות של הגדרות.';

  @override
  String get legacyUicd0c79d188 => 'לא משותף לינקים';

  @override
  String get legacyUi9eac2f6695 => 'אין מדינות זמינות עבור המדינה הזאת';

  @override
  String get legacyUid05ab60501 => 'אין נתונים סטטוס';

  @override
  String get legacyUi4b78e836ec => 'אין משתמשים מתחת';

  @override
  String get legacyUib30adf9758 => 'אין משתמשים זמינים';

  @override
  String get legacyUi3a1fa8f145 => 'לא נמצאו חברים בקבוצה';

  @override
  String get legacyUi12c6f10a41 => 'אין פרטים של טלמטיקה נמצאו';

  @override
  String get legacyUi429d6e6ece => 'לא נמצאו קבצים טלמטיים';

  @override
  String get legacyUiea04e18b66 => 'אין רכיבים ראשונים עבור מגוון זה.';

  @override
  String get legacyUi48d2d8da35 => 'ללא עסקאות';

  @override
  String get legacyUid60c045dd2 => 'לא נמצאו עסקאות';

  @override
  String get legacyUif794b6c6d1 => 'טרם עסקה';

  @override
  String get legacyUi8d92589518 => 'אין נתונים על מגמות';

  @override
  String get legacyUi7d3e5f72b8 => 'אין טיפים בנקודת מבט זו.';

  @override
  String get legacyUib4c96ae04e => 'לא נמצאו משתמשים ללא קישור';

  @override
  String get legacyUi4b3155e704 => 'אין משתמשים ללא קישור מתאימים לחיפוש שלך.';

  @override
  String get legacyUid9c71203a5 => 'אין נתונים על השימוש עבור הטווח הנבחר.';

  @override
  String get legacyUic4b060bd59 => 'אין משתמשים';

  @override
  String get legacyUi5cc2b29f54 => 'אין משתמשים המוענקים';

  @override
  String get legacyUi3b614a59c7 => 'אין משתמשים זמינים';

  @override
  String get legacyUi612eb3c64c => 'לא נמצאו משתמשים';

  @override
  String get legacyUie611ef5702 => 'לא נמצאו משתמשים';

  @override
  String get legacyUif800dfd722 =>
      'לא הוחזרו סימנים של מסלול GPS או סימני עצירה.';

  @override
  String get legacyUib96ee669b0 => 'לא נמצאו תוצאות פעילות של כלי רכב';

  @override
  String get legacyUi748eafd21d => 'אין רכבים';

  @override
  String get legacyUi8fbc8deb7a => 'כרגע אין כלי רכב גלויים על המפה.';

  @override
  String get legacyUi72ed5bbcdf => 'עדיין לא הוזמנו כלי רכב.';

  @override
  String get legacyUi7223e6b8cb => 'אין רכבים assigned.';

  @override
  String get legacyUiac0e4dbd5b => 'אין כלי רכב זמינים';

  @override
  String get legacyUic578cfdbd5 => 'לא נמצאו רכבים';

  @override
  String get legacyUie1de5f8ce2 => 'אין כלי רכב התואמים לחיפוש שלך.';

  @override
  String get legacyUia41b297cf1 => 'אין נתונים לשבוע.';

  @override
  String get legacyUi35163920f3 => 'אין וידג\'טים מוגדרים';

  @override
  String get legacyUi45e118d056 => 'נורמלי';

  @override
  String get legacyUif8e45b2be2 => 'צפון';

  @override
  String get legacyUi2c924e3088 => 'הערה';

  @override
  String get legacyUi2fd5716446 => 'תגיות (אופציונליות )';

  @override
  String get legacyUicf62dbc83d => 'תיאור / Description';

  @override
  String get legacyUi3e56dbb775 => 'הערות על מסמך זה';

  @override
  String get legacyUi7faf33fcca => 'אין מה לייצא';

  @override
  String get legacyUi76544814eb => 'פעולות הודעה';

  @override
  String get legacyUi4eb32de6c9 => 'הגדרות ההודעות נשמרו בהצלחה.';

  @override
  String get legacyUi8ca2cb9290 => 'מד מרחק';

  @override
  String get legacyUi6c3a72eaf6 => 'משרד';

  @override
  String get legacyUi63f34dd211 => 'מבוגרים';

  @override
  String get legacyUi35c5d4307a => 'רוזות עתיקות';

  @override
  String get legacyUi9f8f7411e8 => 'אחד או יותר כלי הרכב שנבחרו אינם תקין.';

  @override
  String get legacyUie81cd61ea1 =>
      'רק כלי רכב המשתמשים המוקצים יכולים להיות משותפים.';

  @override
  String get legacyUicf9b77061f => 'פתוח';

  @override
  String get legacyUi8f5f529938 => 'פתוח / Save';

  @override
  String get legacyUi55d00c31ab => 'פתוח רכבים';

  @override
  String get legacyUicc6b7ec50c => 'פתיחת שורות לא מוצלחות CSV';

  @override
  String get legacyUi99bd9c01d7 => 'OpenVTS הודעות';

  @override
  String get legacyUic1b94f880c => 'סכום אופציונלי';

  @override
  String get legacyUi7afdcf3257 => 'דואר אלקטרוני אופציונלי';

  @override
  String get legacyUic553137ef5 => 'אופציונלי Mobile';

  @override
  String get legacyUi410d481882 => 'הערות אופציונליות';

  @override
  String get legacyUi4f8f9c2bba => 'קבלה או הערה אופציונלית';

  @override
  String get legacyUi3494a60f96 => 'משתמש אופציונלי';

  @override
  String get legacyUia493c04fb5 => 'אופציונלי; הזן לפחות 3 תווים';

  @override
  String get legacyUi6bf5da9c08 => 'אפשרויות';

  @override
  String get legacyUidefe0db589 => 'סדר על';

  @override
  String get legacyUi6e6a6f2086 => 'אחר';

  @override
  String get legacyUi4bed336194 => 'יציאה';

  @override
  String get legacyUi9e339da256 => 'מהירות מוגבלת';

  @override
  String get legacyUi0efc2e6be4 => 'תצפית';

  @override
  String get legacyUi3e90e4cbf4 => 'הבעלות';

  @override
  String get legacyUi07afcc61d8 => 'סוג חבילה';

  @override
  String get legacyUif92c24e8df => 'פארק';

  @override
  String get legacyUi07ba1bef85 => 'המפלגות';

  @override
  String get legacyUi8be3c943b1 => 'סיסמה';

  @override
  String get legacyUi408255ed02 => 'סיסמה (אופציונלית )';

  @override
  String get legacyUi092a16e7af => 'סיסמה שונה';

  @override
  String get legacyUi47fa528931 => 'הסיסמה השתנתה';

  @override
  String get legacyUi3efdbb2011 => 'סיסמה עודכן!';

  @override
  String get legacyUi8ac0c75d5e =>
      'שמרו את הקישור או ה- token המלא של חידוש מהדואר האלקטרוני שלכם. קישורים לשחזור הם לשימוש חד פעמי ומסתיימים באופן אוטומטי.';

  @override
  String get legacyUi5616b61bb7 => 'פולק JSON';

  @override
  String get legacyUif8c3596eab => 'Payload חייב להיות אובייקט JSON תוקף.';

  @override
  String get legacyUi23b35c414a => 'שיטת תשלום';

  @override
  String get legacyUi670d2a76c7 => 'שיטת תשלום *';

  @override
  String get legacyUi662210d869 => 'תשלום דרך Breakdown';

  @override
  String get legacyUia629fd8a2e => 'סוג התשלום';

  @override
  String get legacyUi43f8c9c90f => 'פעילות תשלום יופיע כאן.';

  @override
  String get legacyUi8fbf2ec0dd => 'שיטת תשלום';

  @override
  String get legacyUi653c04fc42 => 'תשלום של תשלום לא זמין עבור מגוון זה.';

  @override
  String get legacyUidbc3c0ca72 => 'תשלום רשום';

  @override
  String get legacyUi197b45d161 => 'תשלום הפניה';

  @override
  String get legacyUi96f608c16c => 'ממתין';

  @override
  String get legacyUid1240d2832 => 'נכשל / Failed';

  @override
  String get legacyUi9126c119ae => 'תשלום ממתין';

  @override
  String get legacyUib4ebfb2f75 => 'תשלומים ממתינים';

  @override
  String get legacyUi167a47ff3e => 'ביצועים על ידי';

  @override
  String get legacyUi1785713451 => 'אישור';

  @override
  String get legacyUid06d555709 => 'רישיונות';

  @override
  String get legacyUi1e99c04657 => 'אישורים מעודכנים';

  @override
  String get legacyUi0219adf447 => 'פרטים אישיים וכתובת';

  @override
  String get legacyUib1b9e59387 => 'מידע אישי';

  @override
  String get legacyUi77064d5265 => 'טלפון';

  @override
  String get legacyUi26730cddc4 => 'פופ CSV';

  @override
  String get legacyUif2c5ca7b8c => 'מיקוד';

  @override
  String get legacyUifd25c49d56 => 'מיקוד (optional)';

  @override
  String get legacyUiae2f98a099 => 'תוכנית';

  @override
  String get legacyUiec0632cbbf => 'שם התוכנית';

  @override
  String get legacyUi2b366a2f95 => 'תוכנית מחיר';

  @override
  String get legacyUi7f97f6a268 => 'תוכנית שנוצרה ונבחרה';

  @override
  String get legacyUi2db331cefa => 'תשלום';

  @override
  String get legacyUi7d86677521 => 'מספר התשלום';

  @override
  String get legacyUia6b7aa4d9c => 'מספר המשתמש (אופציונלי)';

  @override
  String get legacyUif2ce282e2d => 'מספר התשלום';

  @override
  String get legacyUi09d9c23846 => 'מספר המשתמש (אופציונלי)';

  @override
  String get legacyUi123a7f2fcc => 'פלטפורמה';

  @override
  String get legacyUi16596c477e =>
      'התנהגות פלטפורמה, רישום, גיאוקודינג ושמירה.';

  @override
  String get legacyUid095e279b3 => 'אנא תיקנו את השדות המוצגים לפני המשך.';

  @override
  String get legacyUi51668149ea => 'אנא בחר מנהל.';

  @override
  String get legacyUife035157cd => 'נמל';

  @override
  String get legacyUi16c2eb4dbb => 'נמל';

  @override
  String get legacyUib629d4165b => 'מיקוד';

  @override
  String get legacyUib86b6a2b3b => 'קוד דואר (אופציונלי)';

  @override
  String get legacyUi90eceb016c => 'Prefix';

  @override
  String get legacyUif1fbb2b43d => 'Previewעריכה';

  @override
  String get legacyUiba3e0b4a86 => 'Preview עדכון';

  @override
  String get legacyUi81f547195b => 'עמוד הקודם';

  @override
  String get legacyUi3e8248e32e => 'מחיר';

  @override
  String get legacyUi15ac0c0a27 => 'תוכנית מחיר';

  @override
  String get legacyUid3dcce7d10 => 'צבע ראשוני';

  @override
  String get legacyUi170f443f36 => 'משתמש ראשוני';

  @override
  String get legacyUia1055f11a9 => 'צבע ראשוני';

  @override
  String get legacyUic1ee865b42 => 'צבע ראשוני ( hex )';

  @override
  String get legacyUi0554f68465 => 'משתמש ראשוני';

  @override
  String get legacyUi1e5947a051 =>
      'משתמש ראשוני, מכשיר, סוג הרכב ותכנית המחירים נדרשים.';

  @override
  String get legacyUi886cbff9d9 => 'עדיפות';

  @override
  String get legacyUi7e7302bb73 => 'פרופיל לא הועבר עדיין.';

  @override
  String get legacyUi5049e8f42b => 'תמונת הפרופיל עדכנית';

  @override
  String get legacyUi49ba5b4d7b => 'פרופיל לא זמין';

  @override
  String get legacyUibcf7629607 => 'פרופיל עודכן.';

  @override
  String get legacyUibda244507b =>
      'שינויים בפרופיל, החברה או הגדרות יופיעו כאן.';

  @override
  String get legacyUi204be1a53a => 'תכנון';

  @override
  String get legacyUi5c620cdb78 => 'סוג הוכחה';

  @override
  String get legacyUi1ed77c3f7f => 'פרוטוקול';

  @override
  String get legacyUi7ceee3f361 => 'ספקים';

  @override
  String get legacyUi767359109d => 'ספקים REF';

  @override
  String get legacyUi8d80f9c731 => 'שירותי ביטוחים מתפרקים';

  @override
  String get legacyUi8a87202949 => 'URL לא זמין.';

  @override
  String get legacyUi411c13db3b => 'חתימה ציבורית וקרדיט ברוך הבא.';

  @override
  String get legacyUicf0a64d03d =>
      'דחוף כדי להחדיר ולנסות שוב לטעון את הפרופיל שלך.';

  @override
  String get legacyUic8f58b21ae => 'להדפיס או להוסיף מנהל חדש.';

  @override
  String get legacyUi011bc421c2 => 'להדפיס כדי לשדרג או ליצור משתמש תת חדש.';

  @override
  String get legacyUi6a599877d7 => 'חצאית';

  @override
  String get legacyUia16c5bbe4b => 'טווח';

  @override
  String get legacyUida433cd41e => 'Raw';

  @override
  String get legacyUice09c15f57 => 'חבילת Raw';

  @override
  String get legacyUia3ccb33027 => 'רזולוציה';

  @override
  String get legacyUi2af51c3e17 => 'הזן מחדש את הסיסמה';

  @override
  String get legacyUi852b438f91 => 'קרא';

  @override
  String get legacyUid14d593883 => 'קראו את כל';

  @override
  String get legacyUi00db810078 => 'סיבה לתאמה';

  @override
  String get legacyUid4835a2d13 => 'סיבה להגבלת סכום (5-500 תווים)';

  @override
  String get legacyUi03c3ccd3ff => 'אזהרות אחרונות';

  @override
  String get legacyUi3abf211c93 => 'תשלומים אחרונים';

  @override
  String get legacyUi93c62de33f => 'משתמשים אחרונים';

  @override
  String get legacyUi6b33999078 => 'כלי רכב חדשים';

  @override
  String get legacyUi790a1b9e7b =>
      'הפעילות האחרונה תופיע כאן ברגע שהאחזקה מחזירה אותה.';

  @override
  String get legacyUic1541851a1 => 'פעילות שירות אחרונה';

  @override
  String get legacyUi204110a010 =>
      'משתמשים חדשים יופיעו כאן כאשר תצוגת לוח המערכת מחזירה אותם.';

  @override
  String get legacyUida67fde0f7 => 'לאחרונה';

  @override
  String get legacyUi7df7c0bb40 => 'קבלת דואר אלקטרוני';

  @override
  String get legacyUi8ee92c936a => 'משתמש / User';

  @override
  String get legacyUi6577ced3c0 => 'שיא תשלום';

  @override
  String get legacyUib19313692e => 'רשום על ידי';

  @override
  String get legacyUi471b94d402 => 'ביצוע חוזר';

  @override
  String get legacyUidb1c784524 => 'הפניה';

  @override
  String get legacyUic9dc8442d5 => 'הפניה (optional)';

  @override
  String get legacyUie3039b8476 => 'הפניה (optional)';

  @override
  String get legacyUid8b2ee1dcd => 'אורך המקור מקס 200';

  @override
  String get legacyUi7a8e2a362c => 'התייחסות חייבת להיות 100 תווים או פחות.';

  @override
  String get legacyUi483e715402 => 'מנהלי ה-Refresh';

  @override
  String get legacyUif2b5787c06 => 'רענון לוח בקרה';

  @override
  String get legacyUie75f05fced => 'רענן נהגים';

  @override
  String get legacyUiebbc55f9ce => 'היסטוריה רעננה';

  @override
  String get legacyUid0512701b2 => 'רענון Inventory';

  @override
  String get legacyUif6cf59106a => 'מסרים מרעננים';

  @override
  String get legacyUid7cb2b4eea => 'אפשרויות דיווח Refresh';

  @override
  String get legacyUi323540a087 => 'הגדרות Refresh';

  @override
  String get legacyUiade15a52e2 => 'מצב חידוש';

  @override
  String get legacyUie4d3b8b5ff => 'צוות ההקפאה';

  @override
  String get legacyUi12f92ceb6e => 'רענון כרטיסים';

  @override
  String get legacyUi3367ca735f => 'רענון עסקאות';

  @override
  String get legacyUi892f6f322d => 'חידוש משתמשים';

  @override
  String get legacyUidf50facb6a => 'רענון כלי רכב';

  @override
  String get legacyUid42d9c1932 => 'רענון וידג\'טים';

  @override
  String get legacyUia844fcf834 => 'רשום';

  @override
  String get legacyUi9aba73febb => 'רשום טוקיו האחרון 10';

  @override
  String get legacyUic498221a5a => 'תאריך רישום';

  @override
  String get legacyUi20e264f6a1 => 'קשרי הפסקת';

  @override
  String get legacyUi62d14389b3 => 'סוגים של מסמכים Reload';

  @override
  String get legacyUia2653dac4a => 'הערה';

  @override
  String get legacyUie963907dac => 'הסר';

  @override
  String get legacyUi0fcc6594fc => 'הסרת מחסום';

  @override
  String get legacyUi48666118ca => 'הסרת Metadata ROW';

  @override
  String get legacyUif96ba1e583 => 'האם ניתן להסיר את הרכב מהנהג הזה?';

  @override
  String get legacyUi0165f7088a => 'Renew';

  @override
  String get legacyUib219a06163 => 'רכב חדשני';

  @override
  String get legacyUi4913250b6c => 'כיסוי שנתי חדש';

  @override
  String get legacyUif192fe3e94 => 'להגדיל את הכיסוי השנתי?';

  @override
  String get legacyUi1cce449350 => 'עד 100 כלי רכב בכל פעם';

  @override
  String get legacyUi714c2b126f => 'עד 100 כלי רכב בכל פעם.';

  @override
  String get legacyUibb47b991fe => 'בקשות חידוש';

  @override
  String get legacyUiac2377c0dd => 'חזרה מהירה';

  @override
  String get legacyUi5cc45fda55 => 'התשובות יופיעו כאן ברגע שהשיחה תתחיל.';

  @override
  String get legacyUid7a41420c8 =>
      'התשובות יופיעו כאן ברגע שיחת הכרטיסים תתחיל.';

  @override
  String get legacyUi1f21d9edca => 'התשובה ארוכה מדי.';

  @override
  String get legacyUi4c7c79f6a9 => 'יש צורך בהודעה בתגובה.';

  @override
  String get legacyUic9e8dd4159 => 'התשובה נשלחה בהצלחה.';

  @override
  String get legacyUi5ce1bacd48 => 'תשובה נשלחת';

  @override
  String get legacyUi49072e5767 => 'תגובה אחת (אופציונלית)';

  @override
  String get legacyUi6e2c712363 => 'נושא הדיווח';

  @override
  String get legacyUi0ca4fce136 => 'סוג הדו\"ח';

  @override
  String get legacyUi4857497af3 => 'בקש קישור חדש';

  @override
  String get legacyUida30a140cc => 'בקשת חידוש רכב?';

  @override
  String get legacyUic26bf60fed => 'מבקשת';

  @override
  String get legacyUi1d3cb8a962 => 'קודי שיחה';

  @override
  String get legacyUi56553100b0 => 'חזור לסרטונים';

  @override
  String get legacyUibb02ea158c => 'קישור או טוקן';

  @override
  String get legacyUi3ddc852b26 => 'חזור צפון';

  @override
  String get legacyUi5c4bc97ee5 => 'איפוס סיסמה';

  @override
  String get legacyUi4f21821190 => 'ענה';

  @override
  String get legacyUi966ea65ee9 => 'תגובה hex';

  @override
  String get legacyUi3585d7553d => 'מסעדה';

  @override
  String get legacyUiab6d02bfbb => 'מוגבל על ידי מנהל';

  @override
  String get legacyUic7199d9e95 => 'מעצר';

  @override
  String get legacyUi9393bfa8e2 => 'תקופת החזקת';

  @override
  String get legacyUibf1c27deea => 'רטרי לואינג מטבעות';

  @override
  String get legacyUi2e84dd3c7d => 'רישום רטרי';

  @override
  String get legacyUic507a566fc => 'גיאוגרפיה מדויקת';

  @override
  String get legacyUi7148d08646 => 'ריפל';

  @override
  String get legacyUic3f104d136 => 'תפקיד';

  @override
  String get legacyUib1b392607d => 'ריצה';

  @override
  String get legacyUi26c35575bf => 'סנטור ריצה';

  @override
  String get legacyUiba51f0a9fa => 'בצע חיפוש היסטורי';

  @override
  String get legacyUia84c30c93c => 'לרוץ ניקיון';

  @override
  String get legacyUibd4e4bc9f2 => 'מספר SIM';

  @override
  String get legacyUi135447fb8f => 'SIM רק';

  @override
  String get legacyUi3454bbef7f => 'ספק SIM';

  @override
  String get legacyUi0366e95ddf => 'SIM ספקים (אופציונליים)';

  @override
  String get legacyUi4636ab9e9a => 'SIM כרטיסים שפורסמו';

  @override
  String get legacyUi12897d0b88 => 'SIM תוצאות';

  @override
  String get legacyUi1f4f5e7e3c => 'SMTP חשבונות לוגו';

  @override
  String get legacyUi7d08205aa6 => 'SMTP תוצאות ששמרו';

  @override
  String get legacyUia70c3bcf1d => 'San Francisco';

  @override
  String get legacyUi340bbc7875 => 'לוויינים';

  @override
  String get legacyUidb95397447 => 'תגיותKML';

  @override
  String get legacyUifa2984b367 => 'שמור שינויים';

  @override
  String get legacyUi78fe0922d6 => 'להציל את החברה';

  @override
  String get legacyUic6606cd51c => 'שמור את Config';

  @override
  String get legacyUi909bf3e807 => 'שמור פרופיל';

  @override
  String get legacyUif2f3d66a79 => 'בית הספר';

  @override
  String get legacyUid09c8bca28 => 'חיפוש SIM מספר…';

  @override
  String get legacyUiabddbf1811 => 'חיפוש פעילויות יומן…';

  @override
  String get legacyUi9a99566535 => 'פעילות חיפוש…';

  @override
  String get legacyUi1321daf435 => 'חיפוש נהגים מיועדים';

  @override
  String get legacyUie6ac2b6800 => 'חיפוש רכבים מיועדים';

  @override
  String get legacyUi3a97577679 => 'חיפוש נהגים זמינים';

  @override
  String get legacyUiacd1382ab4 => 'חיפוש רכבים זמינים';

  @override
  String get legacyUi03ef7546a9 => 'חיפוש by IMEI…';

  @override
  String get legacyUia8854d5f97 => 'חיפוש על ידי קוד…';

  @override
  String get legacyUi411482b8e7 => 'חיפוש לפי תאריך, פעילות, קרדיט, רכב…';

  @override
  String get legacyUi28abc0313d => 'חיפוש לפי שם';

  @override
  String get legacyUi28f3d064ea => 'חיפוש לפי שם או קטגוריה';

  @override
  String get legacyUi4120e178da => 'חיפוש לפי שם או לוח…';

  @override
  String get legacyUibb6cfd804d => 'חיפוש לפי שם, דואר אלקטרוני…';

  @override
  String get legacyUi1c1d641fe8 => 'חיפוש לפי שם, לוח, IMEI או VIN';

  @override
  String get legacyUife32b8f32a => 'חיפוש לפי שם, תגית: IMEI…';

  @override
  String get legacyUibdc6551409 => 'חיפוש לפי שם, לוח, VIN, IMEI, SIM…';

  @override
  String get legacyUiba20cfd893 => 'חיפוש לפי הפניה או admin…';

  @override
  String get legacyUi45b6baaad3 => 'חיפוש רשומות יומיות…';

  @override
  String get legacyUie43926680a => 'חיפוש מכשיר Logs';

  @override
  String get legacyUi26eb1d222b => 'חיפושים על סוג המכשיר…';

  @override
  String get legacyUi98110e65a0 => 'חיפוש בלוגים נשלחים';

  @override
  String get legacyUi48225af1f4 => 'חיפוש לוגים';

  @override
  String get legacyUi20f28ed35b => 'שם החיפוש, IMEI, SIM, סוג';

  @override
  String get legacyUic60723c651 => 'שם החיפוש, תגית או IMEI';

  @override
  String get legacyUi3dadc5cddf =>
      'חיפוש שם משתמש, כתובת דואר אלקטרוני, טלפון נייד, רכב, מכשיר…';

  @override
  String get legacyUi0417c5f97b => 'שם משתמש, כתובת דואר אלקטרוני, טלפון נייד…';

  @override
  String get legacyUi5196e5c8da => 'חיפוש מקום או כתובת…';

  @override
  String get legacyUic3290fb221 => 'חיפוש מקומות…';

  @override
  String get legacyUi60c8ce351b => 'חיפוש תוכניות, מטבע, משך, מחיר…';

  @override
  String get legacyUie5483c71e7 => 'חיפוש ספקים…';

  @override
  String get legacyUi98e27d7b41 => 'חיפוש התייחסות, ספק, צד שלישי…';

  @override
  String get legacyUidd77f6ecc1 => 'חיפוש רמז, ספק, משתמש, רכב';

  @override
  String get legacyUi0066a752cb => 'חיפוש דרכים לפי שם';

  @override
  String get legacyUi502e6eaf2c => 'חיפוש חיישנים';

  @override
  String get legacyUi0cfffb61af => 'חיפוש חיישנים…';

  @override
  String get legacyUi233ad2b14f => 'חיפוש נושא, מספר, מצב';

  @override
  String get legacyUid320d41a03 => 'חיפוש כרטיסים';

  @override
  String get legacyUi65da39d5f0 => 'חיפוש עסקאות…';

  @override
  String get legacyUi25dfae4e3a => 'חיפוש טריפ';

  @override
  String get legacyUida80ead473 => 'חיפוש משתמשים ללא קישור…';

  @override
  String get legacyUie5b2404515 => 'חיפוש משתמשים, כלי רכב…';

  @override
  String get legacyUi8cdc4c0930 => 'חיפוש Users…';

  @override
  String get legacyUi2e4b72c10c => 'חיפוש רכב';

  @override
  String get legacyUi1bd54471c2 => 'חיפוש אירועים רכב…';

  @override
  String get legacyUiba537c59ae => 'חיפוש רכב, לוח, VIN, IMEI, SIM, משתמש…';

  @override
  String get legacyUi4a54a9e6db => 'מכונית חיפוש, לוח, VIN, IMEI, SIM…';

  @override
  String get legacyUi5780b5d6bf => 'חיפוש רכבים';

  @override
  String get legacyUi50efae1b5f => 'חיפוש רכב לפי שם, לוח, תוכנית…';

  @override
  String get legacyUib09b43245d => 'חיפוש רכבים…';

  @override
  String get legacyUif54fbca187 => 'חיפוש…';

  @override
  String get legacyUifaaee5e23e => 'בחר SIM';

  @override
  String get legacyUi69cc521201 => 'בחר מדינה';

  @override
  String get legacyUi400a58f1cc => 'בחר טווח כדי להוריד היסטוריה.';

  @override
  String get legacyUie216b735f0 => 'בחר קודם כל משתמש.';

  @override
  String get legacyUie965317576 => 'בחר תחילה רכב.';

  @override
  String get legacyUia72bd23c12 =>
      'בחר רכב, גבול עצירה, טווח תאריכים ומגוון זמן.';

  @override
  String get legacyUi29c9360313 => 'בחר מנהל';

  @override
  String get legacyUi8a152d2c3f => 'בחר לפחות רכב אחד מתחדש';

  @override
  String get legacyUi5573da8514 => 'בחר לפחות one רכב';

  @override
  String get legacyUi42303635fc => 'בחר עיר';

  @override
  String get legacyUi9915f6e5c2 => 'בחירת צבע';

  @override
  String get legacyUia96ce92893 => 'בחר מפקד Template';

  @override
  String get legacyUi59ee76bad1 => 'בחר מדינה';

  @override
  String get legacyUi74c388ab91 => 'בחר את טווח הזמן';

  @override
  String get legacyUi46bfa11b12 => 'בחר סוג מכשיר';

  @override
  String get legacyUidba2e6bd04 => 'בחר סוג מסמך';

  @override
  String get legacyUi386f8ba9d0 => 'בחר משתמש ראשוני';

  @override
  String get legacyUic7a9e8ea6a => 'בחירת ספק';

  @override
  String get legacyUib350802ae1 => 'בחר מדינה/מחוז';

  @override
  String get legacyUi905d012288 => 'בחר סוג';

  @override
  String get legacyUib8a1d9de7d => 'בחר משתמש';

  @override
  String get legacyUie574e3a29d => 'בחירת כלי רכב עם מטבע תוכנית זהה';

  @override
  String get legacyUi07f0f61db9 => 'הקובץ שנבחר הוא ריק.';

  @override
  String get legacyUi9bc2575c39 => 'שליחה';

  @override
  String get legacyUi0ad7c21624 => 'שלח פקודה';

  @override
  String get legacyUi9b48248439 => 'שלח פקודה כדי לראות את ההיסטוריה.';

  @override
  String get legacyUi724aa54b02 => 'לשלוח פקודות לרכב?';

  @override
  String get legacyUic70a890d14 => 'שלח הודעה';

  @override
  String get legacyUia89d641794 => 'שלח בקשה';

  @override
  String get legacyUib8ec554332 => 'שלח לינק Reset';

  @override
  String get legacyUi1aba33d6c2 => 'שלח את המבחן';

  @override
  String get legacyUifc552c754d => 'שלח דואר אלקטרוני לבדיקה';

  @override
  String get legacyUi17b874d289 => 'שידור';

  @override
  String get legacyUi679e8f61b9 => 'שמות של המשלוח';

  @override
  String get legacyUi73dcba5635 => 'היסטוריה של חיישן';

  @override
  String get legacyUia14460cfb3 => 'היסטוריה של חיישן';

  @override
  String get legacyUia9bc44292f => 'פעולה של חיישנים';

  @override
  String get legacyUi18d80b838f => 'חיישן נעלם';

  @override
  String get legacyUi711bf35988 => 'חיישנים';

  @override
  String get legacyUi48380dd0e2 => 'חיישנים לא זמינים';

  @override
  String get legacyUi35f49dcfbf => 'סנט';

  @override
  String get legacyUi2d7bb03171 => 'פקודות שלח ותגובות המכשיר מופיעים כאן.';

  @override
  String get legacyUi1d5d1effa9 => 'סוכני URL';

  @override
  String get legacyUif85e6f1bdc => 'שרת Uptime';

  @override
  String get legacyUi10802e852c => 'שרת שעה';

  @override
  String get legacyUi7ef53dd844 => 'סיום השירות חייב להקדים את הרישום.';

  @override
  String get legacyUi2ad34ef4cf => 'תוכנית שירות';

  @override
  String get legacyUi2bacd5f581 => 'שירות מתחיל';

  @override
  String get legacyUiaa02a8d843 => 'שעות מנוע';

  @override
  String get legacyUi837c0d47b5 => 'תגיות Odometer';

  @override
  String get legacyUiaef97bb06a => 'הגדרות שומרות';

  @override
  String get legacyUi96a0dc481b => 'קניות';

  @override
  String get legacyUi5e65ca08ed => 'כותרת נושא קצר';

  @override
  String get legacyUi4c742d5133 => 'תגיות Geofence';

  @override
  String get legacyUi5abbf34ba3 => 'מציג היסטוריה';

  @override
  String get legacyUi8268618610 => 'מציג פולס אקטיבי סביב כלי רכב רצים';

  @override
  String get legacyUi25911d48e0 => 'הצג עוד';

  @override
  String get legacyUi50b47f1483 => 'מציג נקודות מונחים של עניין';

  @override
  String get legacyUib7f93469b9 => 'תצוגת מסלול הטריילר';

  @override
  String get legacyUi510904927e => 'הצג את שם הרכב ליד האייקון על המפה';

  @override
  String get legacyUi6e61e47d5c =>
      'מופיעה על רקע אפל. PNG , JPG , SVG , WEBP. מקס 5 MB';

  @override
  String get legacyUi39e4052ecf =>
      'מופיעה על רקע אור. PNG , JPG , SVG , WEBP. מקס 5 MB';

  @override
  String get legacyUi894bc414e6 => 'חתימה';

  @override
  String get legacyUi69c2037890 => 'סופסוף Skip';

  @override
  String get legacyUia8522e4c9d => 'תחילת הספינה';

  @override
  String get legacyUi33dcec9ce4 => 'איטי';

  @override
  String get legacyUicf606d0913 => 'איטי יותר';

  @override
  String get legacyUi339c1ea94b => 'שמאל חברתי';

  @override
  String get legacyUi3db7211438 => 'SIM כרטיסים';

  @override
  String get legacyUi66758a74bc => 'מנהלים שחורים';

  @override
  String get legacyUi3655295cb4 => 'מכשירים שחורים';

  @override
  String get legacyUi3a21e72182 => 'נהגים שחורים';

  @override
  String get legacyUi1e891a0102 => 'צוות שחור';

  @override
  String get legacyUi6d1ba980e8 => 'משתמשים שחורים';

  @override
  String get legacyUi2512bda9e7 => 'מכוניות שחורות';

  @override
  String get legacyUi6da13addb0 => 'מקור';

  @override
  String get legacyUi6ace449732 => 'דרום';

  @override
  String get legacyUi2d2cb022bc => 'מהירות';

  @override
  String get legacyUi8a14aeec13 => 'מהירות המולטימליזציה';

  @override
  String get legacyUid6a0aaa660 => 'מהירות שינוי';

  @override
  String get legacyUi09a7707087 => 'התחל ידנית';

  @override
  String get legacyUi7e244fee11 => 'זמן ההתחלה חייב להיות לפני הזמן הסופי.';

  @override
  String get legacyUia725020675 => 'מדינה/מחוז';

  @override
  String get legacyUi4e5c9805af => 'מדינה/מחוז (optional)';

  @override
  String get legacyUic01247416e => 'מדינה/מחוז נדרש';

  @override
  String get legacyUiedde30a0b6 => 'סטטוס ';

  @override
  String get legacyUia0539c7e7a => 'חלוקת מצב אינה זמינה עבור טווח זה.';

  @override
  String get legacyUie4fe064446 => 'דקה הפסקת';

  @override
  String get legacyUif32715a2f1 => 'סימן הפסקת';

  @override
  String get legacyUi5ca845e914 => 'רחוב, בניין, אזור…';

  @override
  String get legacyUi4d08ec5874 => 'סטריפ';

  @override
  String get legacyUi8de713bd12 => 'תחת משתמשים';

  @override
  String get legacyUi97a0373212 => 'תחת משתמש נוצר.';

  @override
  String get legacyUi5cae4f427b => 'משתמש נפרד מ-User Deleted';

  @override
  String get legacyUi2cc74ff5c3 => 'תחת שם משתמש';

  @override
  String get legacyUie44d50f72d => 'משתמש מתחת לעדכן.';

  @override
  String get legacyUibd3159ff21 => 'הנושא הוא הכרחי.';

  @override
  String get legacyUi6844979e4f => 'נושא חייב להכיל לפחות אות אחת או מספר.';

  @override
  String get legacyUid6981f7476 => 'חתימה';

  @override
  String get legacyUia547aab586 => 'Subscribe to Email Updates עדכון';

  @override
  String get legacyUid7932a2917 => 'הצליח';

  @override
  String get legacyUib879505819 => 'כרטיס תמיכה';

  @override
  String get legacyUi848eed0fbd => 'Tags';

  @override
  String get legacyUi8c7e01ee22 => 'קומה נפרדת (comma separated)';

  @override
  String get legacyUi1df356a49e =>
      'הקש על המפה או הזן את הקואורדינטות כדי להציב את POI.';

  @override
  String get legacyUi61ad50a9b9 => 'מטרה';

  @override
  String get legacyUi78560d88ef => 'צוות הפעילות';

  @override
  String get legacyUid8f82f6030 => 'פעילות צוות';

  @override
  String get legacyUi8aef227384 => 'צוות הוצאת מניות';

  @override
  String get legacyUi72df525608 => 'חבר צוות יצר';

  @override
  String get legacyUi07fed9d9b3 => 'צוות המשתתפים מעודכן.';

  @override
  String get legacyUi0194c31b6d => 'הרשאות צוות עדכון';

  @override
  String get legacyUi6730423d83 => 'פרטים טלמטיקה';

  @override
  String get legacyUieef4095d19 => 'טלמטיקה לוגים';

  @override
  String get legacyUif8d42e6122 => 'תאריך טלמטיקה Range';

  @override
  String get legacyUi3ec1ae061c => 'מקדש';

  @override
  String get legacyUi7200f86ae5 => 'תגיות: Mobile Push';

  @override
  String get legacyUi8b9bbdf230 => 'מבחן push';

  @override
  String get legacyUi8135cd8fa3 =>
      'הלקוח יכול ליצור בקשה חדשה. אין להאריך את שירות הרכב.';

  @override
  String get legacyUidc46c2859b => 'הקישור ייגמר באופן אוטומטי.';

  @override
  String get legacyUic77eaa41ef => 'הארגון המנהל הזה מנהל בתוך OpenVTS.';

  @override
  String get legacyUi461197e42e => 'הארגון בו משתמש זה שייך הוא בתוך OpenVTS.';

  @override
  String get legacyUia491398fbb =>
      'התשובה של סקירה כללית עדיין לא כוללת נקודות תרשים.';

  @override
  String get legacyUi214cddfadb =>
      'התגובה הכללית לא כוללת מכוניות אחרונות עדיין.';

  @override
  String get legacyUi9e4a7b1c4c =>
      'קטלוג הרישיון אינו זמין. העיתונאי אינו מוגבל.';

  @override
  String get legacyUiac4a475bbb =>
      'השרת החזיר קטלוג הרשאות שאינו נתמך. העיתונאי אינו מוגבל.';

  @override
  String get legacyUi8895c1d4b6 =>
      'ההעלאה הסתיימה, אבל התמונה החדשה לא הוחזרה על ידי השרת.';

  @override
  String get legacyUidbc2f6bd85 => 'אין אזהרות זמינות כרגע.';

  @override
  String get legacyUi9b519b14b9 => 'אין אירועים ביום זה';

  @override
  String get legacyUi354cfe028c =>
      'שינויים אלה מעניקים גישה גלובלית או מוחקים. האם תתייחסו אליהם בקבוצה זו?';

  @override
  String get legacyUi0f6cc3a89c => 'החודש הזה';

  @override
  String get legacyUi77528c94d9 => 'השנה';

  @override
  String get legacyUi951f495b34 => 'פעולה זו לא יכולה להימנע.';

  @override
  String get legacyUi9b646010b8 => 'סוג קובץ זה אינו מותר.';

  @override
  String get legacyUi1b4785331d => 'החודש הזה';

  @override
  String get legacyUi0e606e3993 => 'ל-Dashboard זה אין וידג\'טים עדיין.';

  @override
  String get legacyUi1e191e95f4 => 'כרטיס זה נסגר.';

  @override
  String get legacyUi8866cb1e0a => 'זה משתמש אשראי חשבון אחד כאשר הרכב זכאי.';

  @override
  String get legacyUi7b72883e07 => 'השבוע הזה';

  @override
  String get legacyUi261bd2f51b => 'כרטיס שיחה';

  @override
  String get legacyUie1b858991f => 'כרטיס יצרנו';

  @override
  String get legacyUi61322c9a86 => 'פרטים על כרטיס';

  @override
  String get legacyUif1e8e34245 => 'פרטים על כרטיסים לא זמינים';

  @override
  String get legacyUiaa27494c39 => 'כרטיס עדכון';

  @override
  String get legacyUiedcd363083 => 'זמני מחוץ';

  @override
  String get legacyUi768e0c1c69 => 'כותרת';

  @override
  String get legacyUie39bf0152d => 'היום המרחק';

  @override
  String get legacyUif43482f042 => 'היום הוא מלא. שעות';

  @override
  String get legacyUi7adacb5405 => 'סטטוס Toggle';

  @override
  String get legacyUi6d91e0bb03 => 'סובלנות';

  @override
  String get legacyUid1bbcb6c01 => 'סובלנות (מטר)';

  @override
  String get legacyUi63cfb27f40 => 'לקוחות Top';

  @override
  String get legacyUibc6debbc28 => 'Top Performance Assets - נכסים';

  @override
  String get legacyUib25928c699 => 'כללי';

  @override
  String get legacyUia672e7faed => 'מלאה מלאה. שעות';

  @override
  String get legacyUie9511a6560 => 'מקבלת במלוא';

  @override
  String get legacyUia028fce203 => 'משתמשים מלאים';

  @override
  String get legacyUi5bcce6c936 => 'הכול רכבים';

  @override
  String get legacyUi7b777b27e0 => 'שעות מנוע מלאות';

  @override
  String get legacyUi8578188376 => 'כללי לוגו';

  @override
  String get legacyUi0538b10824 => 'קישור ל-Link QR';

  @override
  String get legacyUi070fb0b6ea => 'קישור ל- Track Link Deleted';

  @override
  String get legacyUief1f899cb2 => 'פרטים עסקיים';

  @override
  String get legacyUi06d8ffe653 => 'תעודת זהות עסקית';

  @override
  String get legacyUi105b1510d9 => 'פעילות עסקית תופיע כאן כאשר תהיה זמינה.';

  @override
  String get legacyUid016e453e5 => 'פרטים עסקיים';

  @override
  String get legacyUiab39260fea => 'המעבר';

  @override
  String get legacyUic10d76c9a4 => 'תחבורה';

  @override
  String get legacyUie82c27ca1d => 'טיול בוטל';

  @override
  String get legacyUi4a9e77914e => 'נסו שם אחר או תפריט אחר.';

  @override
  String get legacyUi4e653834fa => 'נסה חיפוש או פילטר אחר.';

  @override
  String get legacyUi39d6420eaa => 'נסה מונח חיפוש אחר';

  @override
  String get legacyUi0ba628a33e => 'נסה מונח חיפוש אחר.';

  @override
  String get legacyUi10239b38b5 =>
      'נסה להתאים את המסננים הנוכחיים או את השאילתה של החיפוש.';

  @override
  String get legacyUi2253479cff => 'נסו להתאים את המסננים שלכם.';

  @override
  String get legacyUie3f4c649b5 => 'נסו שם אחר או מספר צלחת.';

  @override
  String get legacyUi10f570e880 => 'נסו לשנות את המסננים או את השאילתה.';

  @override
  String get legacyUif28432df1f => 'נסו לשנות את הפילטר.';

  @override
  String get legacyUi3c86b09439 => 'נסו לשנות את החיפוש או המסננים.';

  @override
  String get legacyUi0ba0bd18bf =>
      'נסו לנקות את מסנני החיפוש או המסננים של מצב.';

  @override
  String get legacyUi7a2fe508f6 =>
      'נסו להקפיא. אם זה ממשיך, ייתכן שהחשבון שלך עדיין לא יש את העדפות ההודעות.';

  @override
  String get legacyUia0b470cb00 => 'Twitter / X';

  @override
  String get legacyUi8981df4d6a => 'Twitter/X';

  @override
  String get legacyUi3deb745651 => 'סוג';

  @override
  String get legacyUie298b0ec36 => 'סוג ';

  @override
  String get legacyUi4b3072dd4e => 'סוג הפקודה Payload';

  @override
  String get legacyUi5712bb4ea1 => 'סוג ידני';

  @override
  String get legacyUi968be8d576 => 'אי אפשר לשנות את הסיסמה.';

  @override
  String get legacyUi1da33a6b30 => 'לא מסוגלים להעלות את הערים.';

  @override
  String get legacyUia4c5468d38 => 'לא ניתן להעלות את פרטי החברה.';

  @override
  String get legacyUicbae41853b => 'לא ניתן להוריד אפשרויות צורה.';

  @override
  String get legacyUid06763ac1a => 'לא מסוגלים להעלות מדינות.';

  @override
  String get legacyUia471ebf750 => 'לא ניתן להוריד את המשתמשים.';

  @override
  String get legacyUibf0bc28bdb => 'לא מסוגלים להטעין כלי רכב.';

  @override
  String get legacyUid73d7a7c96 => 'לא ניתן פתוח קובץ.';

  @override
  String get legacyUi8ace6e9280 => 'לא ניתן לפתוח את תמונת פיקייר.';

  @override
  String get legacyUidcbaa0588e => 'לא ניתן לפתוח את הים עבור הרכב הזה.';

  @override
  String get legacyUi14fdbab84b => 'אי אפשר לפתוח את המכשיר הזה.';

  @override
  String get legacyUia457295e9f => 'לא ניתן לקרוא את התמונה שנבחרה.';

  @override
  String get legacyUi9e97e5bfed => 'לא ניתן להאריך את המשתמשים.';

  @override
  String get legacyUi800f200671 => 'לא ניתן לעדכן את המצב.';

  @override
  String get legacyUice1c9c972b => 'לא ניתן לעדכן את מצב חבר הקבוצה.';

  @override
  String get legacyUib5f12c7d4f => 'לא ניתן לעדכן את חבר הקבוצה.';

  @override
  String get legacyUia046b8ac56 => 'לא ניתן לעדכן את השרת URL';

  @override
  String get legacyUi896bfd3a9a => 'ללא תשלום';

  @override
  String get legacyUi7be6acc7f8 => 'משתמש לא מוכר?';

  @override
  String get legacyUi05027a8753 => 'משתמש לא נגיש';

  @override
  String get legacyUi2d5a96092e => 'רכב לא נפרד';

  @override
  String get legacyUi39fc721248 => 'ביטול פעולה';

  @override
  String get legacyUice77c2f42c => 'קוד ייחודי';

  @override
  String get legacyUif6b935ab33 => 'יחידה';

  @override
  String get legacyUi07b032b56f => 'לא לקרוא';

  @override
  String get legacyUi100cb4d890 => 'סוג קובץ לא נתמך';

  @override
  String get legacyUicb9925a338 =>
      'פורמט לא נתמך. השתמש ב- PNG, JPG, JPEG או WEBP.';

  @override
  String get legacyUi99974d3476 => 'תמיכה ב widget';

  @override
  String get legacyUieb27a190c0 => 'לא בדק';

  @override
  String get legacyUi61dcf34e70 => 'עדכון סיסמה';

  @override
  String get legacyUieae1f5caf5 => 'עדכון מצב';

  @override
  String get legacyUif2f8570ddd => 'עודכן';

  @override
  String get legacyUi22714274a4 => 'עדכון ב';

  @override
  String get legacyUi8bdf057f91 => 'העלאה';

  @override
  String get legacyUi9e2628eec4 => 'העלה מסמך';

  @override
  String get legacyUidcad7d982a => 'להעלות מסמך כדי להתחיל.';

  @override
  String get legacyUi73183a7050 => 'העלה מסמך';

  @override
  String get legacyUid714896782 => 'להעלות את המסמכים עבור הרכב הזה.';

  @override
  String get legacyUi4b87ccd949 =>
      'להעלות קבצים נהגים כגון רישיון או ראיות זהות.';

  @override
  String get legacyUi6aafa80cab => 'Uptime';

  @override
  String get legacyUif1f71137de => 'השתמשו בסיסמה חזקה וייחודית';

  @override
  String get legacyUid81b6af542 => 'השתמש בכל';

  @override
  String get legacyUi5895bc72eb =>
      'משמש עבור דפוסים אזוריים כגון מטבע, אזור זמן ודרכה.';

  @override
  String get legacyUi81c9245d46 => 'כרטיסים למשתמשים';

  @override
  String get legacyUi81939432dd => 'פעולות משתמש';

  @override
  String get legacyUi0abfc13cb8 => 'משתמש מיועד';

  @override
  String get legacyUi6188702f9e => 'משתמש נוצר ונבחר';

  @override
  String get legacyUi0ba72d0bce => 'משתמש מוחק';

  @override
  String get legacyUi8fd72dd6f9 => 'משתמש נדרש';

  @override
  String get legacyUi5ed13310cc => 'משתמש זה נדרש.';

  @override
  String get legacyUib0b238b57a => 'הרשאות משתמש מעודכנות';

  @override
  String get legacyUia42cd2f9d5 => 'משתמש לא רשום';

  @override
  String get legacyUi2355aced23 => 'משתמש מעודכן';

  @override
  String get legacyUi84c29015de => 'שם משתמש';

  @override
  String get legacyUib1974b83bc => 'שם משתמש (אופציונלי)';

  @override
  String get legacyUi2c7ab350b3 => 'דוא״ל או שם משתמש';

  @override
  String get legacyUi73dbef356e => 'VIN (אופציונלי)';

  @override
  String get legacyUi39852971ee => 'VIN מספר';

  @override
  String get legacyUia4aefa35c3 => 'תקין';

  @override
  String get legacyUi8dce170de2 => 'ערך';

  @override
  String get legacyUi7bac966778 => 'רכב / תוכנית';

  @override
  String get legacyUi43188a5960 => 'פרטים על אירוע הרכב';

  @override
  String get legacyUi2d80c33ed3 => 'אירועים רכב';

  @override
  String get legacyUi4d461104bf => 'רכב אקשן';

  @override
  String get legacyUi9e47ccbff4 => 'רכב IMEI נדרש כדי להעלות אירועים.';

  @override
  String get legacyUi2b51e72835 => 'רכב IMEI נדרש כדי לטעון חיישנים.';

  @override
  String get legacyUief04c2235a =>
      'רכב IMEI נדרש כדי להעלות את יומני הטלמטיקה.';

  @override
  String get legacyUi62dc158d0e => 'תווית רכב';

  @override
  String get legacyUicb4e4154e4 => 'מטרה רכב';

  @override
  String get legacyUi92dc53a1bc => 'רכב שם';

  @override
  String get legacyUi441399c250 => 'בחירת רכב';

  @override
  String get legacyUi2d6ca00998 => 'סוג רכב';

  @override
  String get legacyUi5c931770ef => 'פעילות כלי רכב';

  @override
  String get legacyUi6ac26355c9 => 'יומני מערכת ופעילות הרכב יופיעו כאן.';

  @override
  String get legacyUi4e4942337f => 'רכב ותכנית';

  @override
  String get legacyUi6ec60a25f7 => 'רכב מיועד';

  @override
  String get legacyUia31471cef9 => 'עדכון או תיקון של הרכב יופיעו כאן.';

  @override
  String get legacyUib7975a2537 => 'רכב נמחק.';

  @override
  String get legacyUiff47117f38 => 'פרטי רכב';

  @override
  String get legacyUia1fbfba50c => 'פרטים על הרכב לא זמינים.';

  @override
  String get legacyUi79c500fa20 => 'תאריך אירוע רכבים Range';

  @override
  String get legacyUie981db4fa0 => 'אירועים של כלי רכב יופיעו כאן.';

  @override
  String get legacyUi7eefc642f4 => 'קבוצת כלי רכב';

  @override
  String get legacyUi5cd0230ee5 => 'אישור רכב חסר.';

  @override
  String get legacyUi39ea43c097 => 'מספר זיהוי הרכב';

  @override
  String get legacyUida83429197 => 'רכב שם';

  @override
  String get legacyUi750a5503ac => 'מיקום הרכב';

  @override
  String get legacyUi40a1e7dd80 => 'רישום הרכב אינו זמין.';

  @override
  String get legacyUi686853d97d => 'תשלום רכב חדש הוגש';

  @override
  String get legacyUie1071916e2 => 'רכישת רכב חדש רשומה.';

  @override
  String get legacyUibf31403ac2 => 'תחום הרכב';

  @override
  String get legacyUi3c760a5151 => 'שירות רכב';

  @override
  String get legacyUi9aafada9ec => 'רכישת רכב לא זמינה. להדפיס לפני העריכה.';

  @override
  String get legacyUia0d9ad9324 => 'שירות הרכב מעודכן';

  @override
  String get legacyUi97d4120359 => 'שירות הרכב';

  @override
  String get legacyUif9709ba7c4 =>
      'עדכון טלאומטריה של הרכב מתעדכן באופן אוטומטי. השלמת ידנית זמינה רק עבור הפסקה הנוכחית.';

  @override
  String get legacyUi9644381920 => 'סוג רכב';

  @override
  String get legacyUi8b26242493 => 'סוג רכב מסנן';

  @override
  String get legacyUi2a37343d0a => 'רכב לא מוכר';

  @override
  String get legacyUif28657d034 => 'רכב לא זמין';

  @override
  String get legacyUi917981e400 => 'רכב עדכון';

  @override
  String get legacyUi02236966b5 => 'כלי רכב מושפעים';

  @override
  String get legacyUi776abb6631 => 'רכבים assigned';

  @override
  String get legacyUi433457e28d => 'לא ניתן היה להטעין כלי רכב.';

  @override
  String get legacyUi03128bed90 => 'בדוק';

  @override
  String get legacyUiaed3b8c6a7 => 'בדק';

  @override
  String get legacyUidda6ac27b9 => 'בדוק';

  @override
  String get legacyUi69bd4ef9fb => 'הצגה';

  @override
  String get legacyUi5b9306d29c => 'תצפית בתשלומים';

  @override
  String get legacyUie3c9374cd6 => 'צפו בכל הטריילרים';

  @override
  String get legacyUib1614cb4e6 => 'View / Download';

  @override
  String get legacyUi1b6cc58781 => 'הפרות של חשיבות';

  @override
  String get legacyUi1fe59390ac => 'נראות';

  @override
  String get legacyUi4fc5a421da => 'ראוי לציין admin';

  @override
  String get legacyUi1448afee1d => 'ראייה לנהג';

  @override
  String get legacyUib60862f485 => 'ארנק';

  @override
  String get legacyUic4fe2a7498 => 'WEB דחף';

  @override
  String get legacyUi2e8a57cc5c => 'אתר';

  @override
  String get legacyUib32233ad82 => 'אתר URL';

  @override
  String get legacyUica976c5dc6 => 'השוואה שבועית';

  @override
  String get legacyUidd322f2dc7 => 'מערב';

  @override
  String get legacyUib336fc5587 => 'WhatsApp';

  @override
  String get legacyUi16ec75e229 => 'מי שהמשתמש רואה בתיבת הדואר.';

  @override
  String get legacyUi682d44be54 => 'עם מכשיר';

  @override
  String get legacyUi0a58e1d0a2 => 'כתוב תשובה';

  @override
  String get legacyUi126cd2cd36 => 'כתוב תגובה…';

  @override
  String get legacyUib58c0082b4 => 'אתם כולכם נתפסו.';

  @override
  String get legacyUi558865a16f => 'YouTube';

  @override
  String get legacyUid3639ca4df => 'לחשבון שלך אין הרשאה להציג את החלק הזה.';

  @override
  String get legacyUice100fe123 =>
      'השינויים שלכם ייעלמו. פעולה זו לא יכולה להימנע.';

  @override
  String get legacyUi9b3cbed5c4 => 'זום';

  @override
  String get legacyUi4fc05f2763 => 'זום ב';

  @override
  String get legacyUia4ae4b24a1 => 'זום מחוץ';

  @override
  String get legacyUib6958e3c52 => 'apikey או שם משתמש';

  @override
  String get legacyUib5f203a910 => 'CMDId';

  @override
  String get legacyUif05135d639 => 'ביטוח, אישור';

  @override
  String get legacyUid127ec8ef2 => 'jane@company.com';

  @override
  String get legacyUi216fb6179a => 'km/h, C, V';

  @override
  String get legacyUi7252f9e8d5 => '7 ימים אחרונים';

  @override
  String get legacyUibbdead93fb => 'רישיון, תעודת זהות, רישיון';

  @override
  String get legacyUid7cb0327fd => 'רישיון, ביטוח';

  @override
  String get legacyUica62660225 => 'noreply@example.com';

  @override
  String get legacyUid043e53c7d => 'קווין';

  @override
  String get legacyUi11c8ce1244 => 'recipient@example.com';

  @override
  String get legacyUi4b329f8934 => 'מהירות, דלק';

  @override
  String get legacyUi65e012062c => 'support@example.com';

  @override
  String get legacyUi0bd41b4761 => 'החודש הזה';

  @override
  String get legacyUie92d4d638a => 'WK / MO';

  @override
  String get legacyUia126722ec0 => 'דרושה תשומת לב';

  @override
  String get legacyUi51eab2420d => 'פעולות דיספייס';

  @override
  String get legacyUi8bdea32153 => 'אין פעילות עדיין.';

  @override
  String get legacyUi05e3a866c3 =>
      'התוכנית נשמרה, אך לא ניתן היה ליצור כמה טיולים.';

  @override
  String get legacyUi2924d70976 => 'תאריך בלבד';

  @override
  String get legacyUi63f39eeeb7 => 'זמן קבוע';

  @override
  String get legacyUi6930391c64 => 'זמן מנעול';

  @override
  String get legacyUi601d153162 => 'ימים רבים';

  @override
  String get legacyUif61eadaf15 => 'בתהליך';

  @override
  String get legacyUia1bf92eff4 => 'בוטלה';

  @override
  String get legacyUic7dfb6f1d9 => 'הפסקה';

  @override
  String get legacyUi90303d8df2 => 'סיום';

  @override
  String get legacyUi59f1111618 => 'על Trip';

  @override
  String get legacyUi2b613fb829 => 'ללא מינוי';

  @override
  String get legacyUib564001a58 => 'אבוד';

  @override
  String get legacyUi736d1eee8e => 'רכב לא פעיל';

  @override
  String get legacyUif4330844fd => 'רישיון הרכב חסום';

  @override
  String get legacyUiabf81c35d4 => 'נהג נדרש';

  @override
  String get legacyUi2c9c1f7914 => 'בלתי זמינים';

  @override
  String get legacyUi8e9f1d6e54 => 'לא התחיל';

  @override
  String get legacyUi4310ed540c => 'מאוחר';

  @override
  String get legacyUiaccac60339 => 'נהג חריג';

  @override
  String get legacyUi6b535fa681 => 'אין טלמטריה';

  @override
  String get legacyUi38a9e21ed9 => 'מסלול ההפרעה';

  @override
  String get legacyUi1f5a1abf2f => 'מלאה';

  @override
  String get legacyUi5a436b7939 => 'הוסף הערה';

  @override
  String get legacyUi65c821a596 => 'שידור חי';

  @override
  String get legacyUi189cc40c22 => 'קבועה';

  @override
  String get legacyUi41c8e43d9e => 'רכב GPS';

  @override
  String get legacyUic1220e845b => 'מנהל הצי';

  @override
  String get legacyUi601f5ff70b => 'אוטומציה של המערכת';

  @override
  String get legacyUi8b57ec8c92 => 'המשימה שנוצרה';

  @override
  String get legacyUi368e5b125f => 'הכרזת הכרה';

  @override
  String get legacyUid00c8926f5 => 'טיול רכב מתחיל';

  @override
  String get legacyUic4b75c3924 => 'טיול רכב סיים';

  @override
  String get legacyUif98c835c4f => 'נהג טיול גמר';

  @override
  String get legacyUi4bb573b356 => 'מכונית עוצרת הגיעה';

  @override
  String get legacyUi52cd528ad4 => 'מכונית גמורה מוכן';

  @override
  String get legacyUicf338ebe5c => 'נהג מונע סיום';

  @override
  String get legacyUi7ef2940c95 => 'מסלול ההפרדה החל';

  @override
  String get legacyUi55d93aed45 => 'מסלול הברזל נקי';

  @override
  String get legacyUi654c568718 => 'לא התחילו את הטלמטרייה';

  @override
  String get legacyUi66676d64b0 => 'אין טלמטיקה נקיה';

  @override
  String get legacyUi2a398797b5 => 'מהירות מתחילה';

  @override
  String get legacyUif7d315eb62 => 'ניקוי מהיר';

  @override
  String get legacyUia22d66c857 => 'הגעה';

  @override
  String get legacyUi5a000ad7bd => 'ספינת';

  @override
  String get legacyUi4028c0c8b4 => 'לא זמין';

  @override
  String get legacyUi5f174de1cc => 'הוכחה';

  @override
  String get legacyUi4e91ee6122 => 'חשבון טיימונס';

  @override
  String get legacyUi4dda6a4505 => 'Trips כללי';

  @override
  String get legacyUi523baab918 => 'עתידי';

  @override
  String get legacyUicc6e7b6a29 => 'עיכוב';

  @override
  String get legacyUie9fab1cf3a => 'טיולים בזמן הושלם';

  @override
  String get legacyUibbb47a7157 => 'אחוזים בזמן';

  @override
  String get legacyUi944b223791 => 'מרחק קילומטר';

  @override
  String get legacyUi7c9352eed6 =>
      'הודעה קצרה תשלח באמצעות SMTP config הנוכחי.';

  @override
  String get legacyUid173234df0 =>
      'ACC פירושו Wire / ACC. Motion פירושו motion fallback.';

  @override
  String get legacyUi598ed2889b => 'אישורים גישה';

  @override
  String get legacyUi9a6d95b0c5 => 'חשבונות פעילים';

  @override
  String get legacyUi8d00c06a55 => 'יומני פעילות, אירוע רכב וטלאמטיקה';

  @override
  String get legacyUi61cc55aa04 => 'הוספה';

  @override
  String get legacyUiee01d7c402 => 'הוסף מנהל חדש';

  @override
  String get legacyUib9b1e23f27 => 'הוסף משתמש חדש';

  @override
  String get legacyUif2f8674f8a => 'הוסף רכב חדש';

  @override
  String get legacyUi23a75918ab => 'אימוץ & צמיחה';

  @override
  String get legacyUi80643ec204 => 'ניקיון מתקדם';

  @override
  String get legacyUicf963e5241 => 'פילטרים מתקדמים';

  @override
  String get legacyUi3aea7b29d9 =>
      'תכונות דיווח מתקדמות אינן זמינות בדמו הציבורי. היכנסו עם חשבון OpenVTS כדי להפעיל, לדף, לצפות ולייצא דוחות צי.';

  @override
  String get legacyUi056677c12f => 'אזהרה על חמור';

  @override
  String get legacyUif89ae580e8 => 'כל השחקנים';

  @override
  String get legacyUiaeae2d71be => 'כל האזהרות';

  @override
  String get legacyUic0e8e58c1a => 'כל המקור';

  @override
  String get legacyUic1cbbe0c5d => 'הסתדרות מותרת';

  @override
  String get legacyUi826499f6b1 => 'שירות לקוחות ושירותי הלקוחות נפרדים.';

  @override
  String get legacyUi40e69b5db3 => 'רכב מיועד';

  @override
  String get legacyUi6771ade6e8 => 'קבצים מצורפים';

  @override
  String get legacyUi52b258c824 =>
      'תיאר בקצרה את הבעיה והוסיף קבצים אם יש צורך.';

  @override
  String get legacyUi2f3b5c55bc => 'ברווז';

  @override
  String get legacyUi00189ab9b2 => 'CSV מקדשים';

  @override
  String get legacyUi19db82215d =>
      'לשנות את הסיסמה שלך כדי להבטיח גישה לחשבון.';

  @override
  String get legacyUi3f657f29e6 => 'בחר סיסמה חדשה';

  @override
  String get legacyUicbd1538094 =>
      'בחר כיצד אזהרות רכב, אירועים של מהירות יתר ואירועים של geofence מגיעים אליך.';

  @override
  String get legacyUic7cd13c042 =>
      'בחר את הדפים והדוחות הזמינים למשתמש זה. שינויים גם להגביל את הגישה שהם יכולים להעניק למשתמשים מתחת.';

  @override
  String get legacyUibe10f5c042 =>
      'בחר מה חבר זה יכול לראות, לערוך ולמחוק. ייחודי חלה על רשומותיהם; גלובלי חלה בכל החשבון שלך.';

  @override
  String get legacyUi7834f4a6f4 =>
      'בחר היכן מתבצעות התראות עבור קבוצת ההודעות הזו.';

  @override
  String get legacyUic23350ccde => 'פרטים על פקודה';

  @override
  String get legacyUib2c253ba1c =>
      'מלאו את החלקים למטה. השדות הנדרשים מסומנים עם כוכב (*).';

  @override
  String get legacyUia2b4ac96b2 =>
      'טיולים הושלמו לפי תאריך השירות. התפקידים הבאים זמינים ב- Trips.';

  @override
  String get legacyUib3feb31fcb => 'צור את הדו\"ח שלך';

  @override
  String get legacyUi878b163022 => 'אישור ניקיון';

  @override
  String get legacyUi9041d3c666 =>
      'צור קשר עם מנהל הרכב שלך כדי להקצות כלי רכב.';

  @override
  String get legacyUi8e2fc0ffdc => 'צור פרופיל כניסה קפדני עם גישה נשלטת.';

  @override
  String get legacyUi93c1ed632d =>
      'ליצור ולנהל גיאופונזים, נקודות עניין ודרכים.';

  @override
  String get legacyUie4781f0bde => 'יצירת וניהול מסלולי מסלול פעיל.';

  @override
  String get legacyUi6571e94148 =>
      'יצירת קישורים ציבוריים מאובטחים עבור מעקב רכב חי.';

  @override
  String get legacyUie09271eeb7 => 'יצרנו : ';

  @override
  String get legacyUidb0d2488de => 'ההסכם הנוכחי';

  @override
  String get legacyUif8ece934c7 => 'מרחק יומי מלא';

  @override
  String get legacyUicb47dca7e3 => 'סכום יומי עבור מגוון שנבחר';

  @override
  String get legacyUi71d6e89bcc => 'יום נגד לילה נהיגה';

  @override
  String get legacyUi2f3c38363d => 'מחק POI';

  @override
  String get legacyUi30c6c6352a => 'מחק גיאופנס';

  @override
  String get legacyUic6f82fca90 => 'מחק מסלול';

  @override
  String get legacyUie543c4fd0c => 'דומיין עבודה • Read-only';

  @override
  String get legacyUi50dd7fb720 => 'מכשיר Config';

  @override
  String get legacyUi0cf40756a6 => 'תכנון וניהול גבולות פעילויות.';

  @override
  String get legacyUi243f6cfeec => 'קילומטר מנועים';

  @override
  String get legacyUie30d463652 => 'פרטים על הנהג לא זמינים.';

  @override
  String get legacyUi251b80c58c => 'דואר אלקטרוני חתימה';

  @override
  String get legacyUibe482973b9 => 'אפשרות SMTP';

  @override
  String get legacyUi21685f000f => 'סיים את הפגישה במכשיר זה.';

  @override
  String get legacyUide4f0c9387 => 'אירועים Filter';

  @override
  String get legacyUi6e74f5ccbd => 'אירועים לפי סוג';

  @override
  String get legacyUi74bbe75120 => 'מתכוננת בקרוב';

  @override
  String get legacyUi8d00705083 => 'תאריך גמר';

  @override
  String get legacyUi0da7bfa1a0 => 'תאריך פתיחת הפרישה (אופציונלי)';

  @override
  String get legacyUi86baf678e1 => 'רולר נכשל';

  @override
  String get legacyUi2b1d93a2c6 => 'מסנן יומני פעילות';

  @override
  String get legacyUi9a4184cef3 => 'פילטרים לפי מנהל ומגוון תאריכים.';

  @override
  String get legacyUi96e578211a => 'מסננים';

  @override
  String get legacyUi5360d40661 => 'צי OS';

  @override
  String get legacyUi03d25e01e5 => 'נוצר מתוך חיפוש';

  @override
  String get legacyUi4d8abbdc5d => 'הדו\"ח Generate';

  @override
  String get legacyUie16305f8b0 => 'דור נכשל';

  @override
  String get legacyUid81feb6ae1 => 'קבלו היסטוריה';

  @override
  String get legacyUi6fa6308619 => 'קבל הודעה כאשר כלי רכב המוקצים מתפרקים.';

  @override
  String get legacyUi4b6d6a3015 => 'חשוב';

  @override
  String get legacyUic5288872fd => 'מסלולי אי-פעיל נשארים מאוחסנים אך גלויים.';

  @override
  String get legacyUi44caf74675 => 'Inbox';

  @override
  String get legacyUi3f33f2e865 =>
      'כלול את המסלול המלא, למשל http://192.168.1.10:3000/api';

  @override
  String get legacyUi1919090902 => 'לוגו האחרון: ';

  @override
  String get legacyUi1c747b4f98 => 'פעולה אחרונה של השרת';

  @override
  String get legacyUi9e1bba7129 => 'תקופת האחרונה';

  @override
  String get legacyUi72da77c7b7 => 'קואורדינטות חי אינן זמינות עבור הרכב הזה.';

  @override
  String get legacyUi3e893cdfd5 => 'סוגים של מכשירים וסיפורי מנועים…';

  @override
  String get legacyUi93fe7c05af => 'טוען מסמך types…';

  @override
  String get legacyUi75e940ee30 => 'היסטוריה של Loading';

  @override
  String get legacyUi59c3981787 => 'טעינה היסטורית…';

  @override
  String get legacyUibbe4cbd55c => 'טוען פרופיל';

  @override
  String get legacyUica88017dfa => 'מצב ההרשמה של החבילה…';

  @override
  String get legacyUid1ccf4c3e4 => 'טוען רכבים…';

  @override
  String get legacyUif4e14815b1 => 'לינק כמו admin';

  @override
  String get legacyUi353bd1ef01 => 'לוגים לפי קטגוריה';

  @override
  String get legacyUib2af2f11de => 'רשימת רמות';

  @override
  String get legacyUi8c97e4f07d =>
      'ניהול מנהלי ההפעלה והמשתמשים התחתונים הקשורים לצוות שלך.';

  @override
  String get legacyUi41948edc3a => 'ניהול נהגים, משימות, מסמכים ופעילויות.';

  @override
  String get legacyUi93b23afae0 => 'ניהול מקומות חשובים ונקודות פעילות.';

  @override
  String get legacyUi68669149c0 => 'ניהול משתמשים ותיקים וגישה לרכב.';

  @override
  String get legacyUi9fcd87c64d => 'ניהול תוכניות המחירים של מנויים.';

  @override
  String get legacyUi274ef56d8e => 'ניהול עסקאות וחידוש מנויים לרכב';

  @override
  String get legacyUiff92dafaaf =>
      'ניהול משתמשים, גישה לגישה, אנשי קשר ורכבים המוקצים.';

  @override
  String get legacyUib42578bf99 =>
      'תשלומים ידניים לעדכן את העסקאות וניתוח לאחר הגשת מוצלחת.';

  @override
  String get legacyUi421878a774 => 'מידע על מפת © Google';

  @override
  String get legacyUi2cf55e0f5b => 'מפת פרטים';

  @override
  String get legacyUi9a3aa11de5 => 'מפה סוג';

  @override
  String get legacyUi09d3670056 => 'מקס 10MB. חוסמים: exe, js, html, htm';

  @override
  String get legacyUife0c6bc7dd => 'דיאגנוזה Push Diagnostics';

  @override
  String get legacyUif6f444180f =>
      'מעקב אחר זמני הפעלה, תלויות ופעולות שירות בטוחות';

  @override
  String get legacyUi1a63cbf994 => 'קישור חדש';

  @override
  String get legacyUia40ad15529 => 'כרטיס תמיכה חדש';

  @override
  String get legacyUi9f2d2d7331 => 'אין סוגים של מסמכים משתמש מוגדרים.';

  @override
  String get legacyUi9ec5ec0752 => 'אין גיאופונס פעיל - כל הגיאופונס כולל.';

  @override
  String get legacyUi0a181de203 =>
      'אין מנהלים זמינים. מורידים את התנור ומנסים שוב.';

  @override
  String get legacyUi43f32b9b9d => 'אין מידע על קשר';

  @override
  String get legacyUie55a0728f0 => 'אין ג\'יפונים לביקורת';

  @override
  String get legacyUi115fe0fac7 => 'לא נמצאו קבוצות';

  @override
  String get legacyUida501f43fd => 'אין עדיין נתונים על צמיחה.';

  @override
  String get legacyUi454fe267a7 => 'אין מטאפורה';

  @override
  String get legacyUi2540cc1f1a => 'אין בקשות להחדלה.';

  @override
  String get legacyUi7cd1d44b3c => 'לא נמצאו רשומות';

  @override
  String get legacyUi658e79f9dc => 'לא נמצאו תוצאות';

  @override
  String get legacyUif018f94f6e => 'אין שורות התואמות לסרטונים הדו\"ח שנבחרו.';

  @override
  String get legacyUibddbb17fc4 => 'לא בחר = כל';

  @override
  String get legacyUi9aba7bbe44 => 'אין בחירה = כל הגאופנציות.';

  @override
  String get legacyUifd548f1c32 => 'אין חיישנים מותאמים למכונית זו';

  @override
  String get legacyUi162d1ddec0 => 'לא נמצאו תוצאות פעילות קבוצתית';

  @override
  String get legacyUi8f91f15684 => 'GPS מקומות לא חוקיים';

  @override
  String get legacyUi74ac3b3d0d => 'אין רכב מיועד.';

  @override
  String get legacyUia26d9edac3 => 'אין כלי רכב המוקצים לחשבון שלך';

  @override
  String get legacyUie4b1dbf423 => 'לא נמצאו רכבים';

  @override
  String get legacyUi6eef664840 => 'אף אחד';

  @override
  String get legacyUif8ae6c8bbe => 'לא הוכרז';

  @override
  String get legacyUia92e15bc0a => 'העדפות הודעה';

  @override
  String get legacyUic71ffe5d22 => 'הודעה קולידאון';

  @override
  String get legacyUicb88cbc310 => 'הודעה כאשר הרכב עוזב את הכביש';

  @override
  String get legacyUi0049196b0b => 'עירום 10 מטר';

  @override
  String get legacyUia49d76ddc1 => 'רכב אחד';

  @override
  String get legacyUi0080aaa977 => 'Open VTS';

  @override
  String get legacyUi032a6dcfd8 => 'פתח כרטיס תמיכה כדי לבדוק את השיחה המלאה.';

  @override
  String get legacyUi50f8c47b2b => 'פתוחים לניווט';

  @override
  String get legacyUi89202c7fd8 => 'מסמך אחר';

  @override
  String get legacyUi27b4bf6d1b => 'דואר יוצא משתמש בשרת זה כאשר הוא פעיל.';

  @override
  String get legacyUi619d7adc2c => 'התשלום יופיע מיד ברשימת העסקאות.';

  @override
  String get legacyUidc32a816e9 =>
      'הסר באופן קבוע שורות היסטוריות שהן עתיקות יותר משעה האחסון.';

  @override
  String get legacyUic2ff2762ca => 'בחר a קובץ';

  @override
  String get legacyUi3585d74456 => 'שמירה על תאריך קיום הנוכחי';

  @override
  String get legacyUia9a96ec019 => 'ראשוני';

  @override
  String get legacyUi668c4636aa => 'הוכחה למסירה';

  @override
  String get legacyUif702b26481 => 'מספרי עסקאות לפי חשבון';

  @override
  String get legacyUid03c65244f => 'מחדש את התוכנית';

  @override
  String get legacyUi72d5617f3f => 'פעילות אחרונה';

  @override
  String get legacyUi255e5788a2 => 'להחזיר את החשבון שלך';

  @override
  String get legacyUi505dddc915 => 'רענון';

  @override
  String get legacyUi54dd5046d0 =>
      'חידוש יחליף את ההודעות הלא מאוחסנות הנוכחי שלך עם הגדרות השרת האחרונות.';

  @override
  String get legacyUi199ed09ba9 => 'דו\"ח גישה';

  @override
  String get legacyUibd7b4f006d => 'דיווח על נושא';

  @override
  String get legacyUi8115c55b47 => 'דוחות מוגבלים במצב דמו';

  @override
  String get legacyUi6b5890ba0b =>
      'בקש ולאשר את OTP כדי לאמת את הדואר האלקטרוני ואת מספר WhatsApp.';

  @override
  String get legacyUif7194e6a0d => 'בקשות';

  @override
  String get legacyUif25bbab45d => 'תחזית הכנסה';

  @override
  String get legacyUiec40affa3e => 'מגמות הכנסה';

  @override
  String get legacyUic53c3605a0 =>
      'בדוק את בקשות הלקוח לחדש. אישר רק תשלומים שהתקבלו למעשה מחוץ לאפליקציה.';

  @override
  String get legacyUiffbfe1e822 => 'מסלול עצירה';

  @override
  String get legacyUi50eec1a359 => 'תוצאות Run';

  @override
  String get legacyUi339225895f =>
      'ניקוי נתונים מסיר את הנתונים באופן קבוע. תמיד תחזית ראשונה.';

  @override
  String get legacyUifee1dff0c6 => 'ריצה נגד הפסקת';

  @override
  String get legacyUi0fb59422f6 => 'דוגמאות';

  @override
  String get legacyUide6472b8d3 => 'בחר טווח תאריכים';

  @override
  String get legacyUia35cfe395a => 'בחר קבוצה';

  @override
  String get legacyUi2564e1a2c5 => 'בחירת חיישן';

  @override
  String get legacyUifea7a520f3 => 'בחירת רכב';

  @override
  String get legacyUi70037936c0 => 'בחר כרטיס';

  @override
  String get legacyUieeaf903bb8 => 'בחר רכב ראשון';

  @override
  String get legacyUiad7a8a1750 =>
      'בחר מנהל מערכת, תיאר את הבעיה והוסיף קבצים אם יש צורך.';

  @override
  String get legacyUi9bb7b69035 => 'בחר לפחות מדינה אחת';

  @override
  String get legacyUifcfe92e583 => 'בחירת Dashboard';

  @override
  String get legacyUif9f50c1c30 =>
      'בחר כלי רכב, טווח תאריכים וסרטונים, ולאחר מכן יצרו כדי להציג תוצאות.';

  @override
  String get legacyUi0e40d8b0bf => 'כלי רכב נבחרים';

  @override
  String get legacyUi43e146fb62 => 'מעקב בריאות שרתים';

  @override
  String get legacyUi644899c565 =>
      'שירות אקספירציה בקרת מעקב חי. צור קשר עם מנהל האתר שלך לקבלת חידוש. בקשה לחדש אינה ממשיכה את השירות עד אישור התשלום.';

  @override
  String get legacyUi5cbd584046 => 'שירותים';

  @override
  String get legacyUi758d7f7281 => 'Set פעיל';

  @override
  String get legacyUi7c9275ee4b => 'Set לא פעיל';

  @override
  String get legacyUiddbe3ed1a3 => 'תרגיל Expiry';

  @override
  String get legacyUi7b53693e94 => 'Share Track שמאל';

  @override
  String get legacyUidc1649a16c => 'התנתקות';

  @override
  String get legacyUi2f32be1dc7 => 'חתימה';

  @override
  String get legacyUi51070e69d1 => 'אתר צילום';

  @override
  String get legacyUi93773568cf => 'גבול מהירות';

  @override
  String get legacyUicb672694bb => 'מדינה Filter';

  @override
  String get legacyUi511404ce3b => 'Status Distributionה';

  @override
  String get legacyUie54e98e0cb => 'עצירה';

  @override
  String get legacyUie48d04b2b6 =>
      'הפסקת Frontend/Backend/Listener יכולה לגבות אותך מהאפליקציה. דף זה מאפשר התחלה ופעולה מחדש עבור השירותים הללו, אך הפסקת הפעולה היא בלתי אפשרית.';

  @override
  String get legacyUi16b45ef102 => 'הצלחה, מחכה וכישלון חלק';

  @override
  String get legacyUi12b71c3e0f => 'סיכום';

  @override
  String get legacyUied9177cab1 => 'מערכות מטריקים';

  @override
  String get legacyUie20a879f45 => 'הקש כדי לערוך הודעות geofence';

  @override
  String get legacyUiac8b906fca => 'מכונית היעד';

  @override
  String get legacyUib644561145 => 'טלמטיקה Log';

  @override
  String get legacyUi7840676a23 => 'טלמטיקה Log';

  @override
  String get legacyUi4ee3736ca6 =>
      'פעולה זו לא יכולה להימנע. הנהג וההסכמים הקשורים יוסרו.';

  @override
  String get legacyUi3575c0aec8 =>
      'פעולה זו מסירה באופן קבוע את המשתמש התחתון ומבטל את הגישה לרכב. זה לא יכול להימנע.';

  @override
  String get legacyUi7f3d98b829 => 'קישור זה לא ניתן למחוק כי ה-ID שלו חסר.';

  @override
  String get legacyUi4e81e87c37 =>
      'זה מוחק באופן קבוע נתונים ישנים יותר מאשר תקופת ההחזקה. לא ניתן להוריד אותו.';

  @override
  String get legacyUid8b029df5c =>
      'קישור מעקב ציבורי זה יפסיק לעבוד מיד. פעולה זו לא יכולה להימנע.';

  @override
  String get legacyUida735ce16c => 'הדוח הזה אינו זמין לחשבון שלך.';

  @override
  String get legacyUidf3e8a5fdd =>
      'כרטיס זה נסגר או פותר. התשובות אינן מוגבלות.';

  @override
  String get legacyUif9c732c3c6 =>
      'כרטיס זה נסגר. תגובה יכולה לפתוח מחדש או להעביר אותה ל- In Progress בהתבסס על התנהגות האחורית.';

  @override
  String get legacyUif3a8370f38 => 'הכנסה מלאה';

  @override
  String get legacyUie273941b29 => 'כללי לפי מטבע';

  @override
  String get legacyUiaa7d3d7dd9 => 'היסטוריה של עסקאות';

  @override
  String get legacyUib174443b0e => 'עסקאות והכנסות';

  @override
  String get legacyUi9dda9aa776 => 'TRIP';

  @override
  String get legacyUic948ed8076 => 'Trips הוכחה';

  @override
  String get legacyUid67a44f68d =>
      'נסה להתאים את המסננים או טווח התאריכים שלך.';

  @override
  String get legacyUi078f02fe7b => 'אי אפשר להעלות מסמכים';

  @override
  String get legacyUi3b37311cd6 => 'אי אפשר להעלות את ההיסטוריה';

  @override
  String get legacyUicaa5bd27e5 => 'לא מסוגלים להוריד את ה-Logs';

  @override
  String get legacyUi92078d350e => 'לא מסוגלים להעלות תשלומים';

  @override
  String get legacyUi5db77ece1a => 'לא ניתן להוריד פרופיל';

  @override
  String get legacyUi081863e321 => 'לא ניתן להוריד כרטיסים';

  @override
  String get legacyUi11f14b7638 => 'עדכון זהות החברה וקישורים חברתיים.';

  @override
  String get legacyUieb58c61a89 =>
      'עדכון פרטים אישיים וכתובות. השינויים נשמרים רק כאשר אתה מאשר.';

  @override
  String get legacyUid19cf73ae1 => 'עודכן ';

  @override
  String get legacyUi9db8e8ec0b =>
      'השתמש ברשימת הרכב במפה חיה, ולאחר מכן בחר את סף הפסקת האוויר ואת טווח הזמן של התאריך.';

  @override
  String get legacyUid337d1a0d6 => 'Variable Preview תצוגה';

  @override
  String get legacyUi63dfad55e0 => 'מידע על כלי רכב';

  @override
  String get legacyUi7f4567c8c2 => 'מצב רכב חי';

  @override
  String get legacyUiceedc505bd => 'רכב סטטוס';

  @override
  String get legacyUi1f41948d84 => 'אירוע רכב';

  @override
  String get legacyUid3aee04e65 => 'מכונית Geofence Matrix';

  @override
  String get legacyUiefd8355920 => 'הצגה הכול';

  @override
  String get legacyUi50ad3280e1 => 'צפו ברכב';

  @override
  String get legacyUi2c3c7c93f8 => 'הצג תשלומים, אשראי, חיוב ורישומי חיוב.';

  @override
  String get legacyUi7d9ff4f0de => 'נראות';

  @override
  String get legacyUi79c6a6033a => 'נציג admin';

  @override
  String get legacyUied0069155f => 'נראית למשתמש';

  @override
  String get legacyUia56d85fb20 =>
      'דפדפני אינטרנט דורשים מהשרת לאפשר בקשות מקורות בין (CORS). אם הכניסה נכשלה עם שגיאת חיבור, הפעל את CORS בשרת שלך.';

  @override
  String get legacyUi4dd079044f => 'כל המסע';

  @override
  String get legacyUi4515b6c7b7 => 'יום שלך';

  @override
  String get legacyUi50f19ac0b4 =>
      'המסמכים והמסמכים שלך משותפים על ידי מנהל הצי שלך.';

  @override
  String get legacyUi4e697d55ce => 'עסקאותיך עם בעל התוכנה.';

  @override
  String get legacyUi678830983a => '- payload truncated for display -';

  @override
  String legacyUi1e22f79cd9(Object value1) {
    return 'תגיות$value1';
  }

  @override
  String legacyUi57fdb35e30(Object value1) {
    return '$value1 לא זמין';
  }

  @override
  String legacyUi1fd3e5084a(Object value1) {
    return '$value1 נמצאו';
  }

  @override
  String get legacyUie16f97dcfd => 'היסטוריה ברורה';

  @override
  String legacyUiabd4cd39b9(Object value1) {
    return '$value1 נקודות';
  }

  @override
  String legacyUi90eaac7e8b(Object value1) {
    return '$value1 עצירות';
  }

  @override
  String legacyUi865d65baea(Object value1) {
    return '$value1 תוצאות';
  }

  @override
  String legacyUi7326be7e87(Object value1, Object value2) {
    return '$value1 $value2 מקס';
  }

  @override
  String legacyUi5fd7f54937(Object value1, Object value2) {
    return '$value1 $value2 ג\'ינג\'ר';
  }

  @override
  String legacyUi5f2ee53a4c(Object value1) {
    return '$value1 ריצה';
  }

  @override
  String legacyUi5c24a04874(Object value1) {
    return '$value1 עוצרת';
  }

  @override
  String legacyUi2b4b82c8bb(Object value1) {
    return 'משך: $value1';
  }

  @override
  String legacyUi27a82a7136(Object value1) {
    return '$value1 נהיגה';
  }

  @override
  String legacyUi92edf7854b(Object value1) {
    return '$value1רכבים';
  }

  @override
  String get legacyUi5d12bd5355 => 'הפעלה';

  @override
  String get legacyUi4e39567064 => 'הערה (אופציונלית )';

  @override
  String get legacyUi932fc13e7f => 'שם המאמר (אופציונלי)';

  @override
  String legacyUi2c904359f5(Object value1) {
    return 'קובץ מעבר לגבול $value1 MB';
  }

  @override
  String legacyUi66db457b99(Object value1) {
    return 'פורמט לא נתמך. תגיות: $value1';
  }

  @override
  String get legacyUia7cf7b25a7 => 'תחליף';

  @override
  String legacyUidf1d5f2730(Object value1) {
    return 'הודעת דואר אלקטרוני שלחתי ל $value1';
  }

  @override
  String get legacyUi044b852f30 => 'הצג סיסמה';

  @override
  String get legacyUie40123b4e7 => 'הסתרת סיסמה';

  @override
  String get legacyUi82f47c3d4d => 'דואר אלקטרוני נבדק';

  @override
  String get legacyUib1a273086c => 'WhatsApp נבדק';

  @override
  String legacyUi908e5c8ce5(Object value1) {
    return 'נכנסת מ $value1';
  }

  @override
  String get legacyUi33ce417454 => 'טוען…';

  @override
  String get legacyUi71ae0ec96e => 'לא הצליח להוריד - retry';

  @override
  String get legacyUi67c4d0506a => 'לא מתאימה';

  @override
  String get legacyUia0b1fb2afb => 'הצגת אישור סיסמה';

  @override
  String get legacyUie2196c3942 => 'הסתיר את הסיסמה';

  @override
  String get legacyUi7c073937c6 => 'OTP שלחתי לך דואר אלקטרוני';

  @override
  String get legacyUi8532209c49 => 'OTP הודעות באמצעות WhatsApp';

  @override
  String get legacyUi0d455a4e26 => 'בדוק את הדואר האלקטרוני';

  @override
  String get legacyUi9cb68a6dd3 => 'בדוק את WhatsApp';

  @override
  String legacyUi8cf58d99c1(Object value1) {
    return 'מתוך $value1';
  }

  @override
  String legacyUif41a1a65a6(Object value1) {
    return '$value1 תגיות';
  }

  @override
  String legacyUia801634da8(Object value1) {
    return '$value1 נמחק.';
  }

  @override
  String legacyUi73f15343e6(Object value1) {
    return 'נכתב על ידי $value1';
  }

  @override
  String get legacyUi48138f08cd => 'מחיקת מנהל';

  @override
  String get legacyUif9494a277e => 'פעיל מנהל';

  @override
  String get legacyUi13a84a7390 => 'מנהל המערכת הפעלה';

  @override
  String get legacyUi8181bbb7c7 => 'מנהל המערכת הושבת.';

  @override
  String get legacyUid65ded9428 => 'השבתה';

  @override
  String get legacyUi92ef08325a => 'הפעלה';

  @override
  String get legacyUiacfd05ab80 => 'דואר אלקטרוני לא מאומת';

  @override
  String get legacyUi23c9dd8809 => 'לא מסוגלים להטעין כלי רכב. רטרי';

  @override
  String legacyUib089c07088(Object value1) {
    return 'GMT $value1';
  }

  @override
  String legacyUi73585fdb6f(Object value1) {
    return 'תוספת $value1';
  }

  @override
  String get legacyUi410bebb5ea => 'לא מסוגלים להעלות את המסמכים. רטרי';

  @override
  String get legacyUi7f10270c45 => 'אי אפשר להוריד סוגים של מסמכים. רטרי';

  @override
  String get legacyUid4c2792a72 => 'מסתתר';

  @override
  String get legacyUi1b7cd8a9bf => 'מסמך עודכן.';

  @override
  String get legacyUi895a77b095 => 'מסמך הועלה.';

  @override
  String get legacyUief6604a13d => 'ערוך מסמך';

  @override
  String get legacyUif6769b696e => 'הוספת קרדיט';

  @override
  String get legacyUib16dd3b790 => 'קרדיט נלקח';

  @override
  String get legacyUie890b12b34 => 'אין עסקאות מתאימות לסרטונים שלך';

  @override
  String get legacyUib71113c83a =>
      'לא נמצאו תשלומים עבור admin זה. נסו לנקות את המסננים.';

  @override
  String get legacyUi472af48c6d => 'יש לבצע תשלום ידני כדי להתחיל.';

  @override
  String legacyUi46f7e02bd0(Object value1) {
    return '$value1 עותקים';
  }

  @override
  String legacyUi70d9eead51(Object value1) {
    return 'נושא חייב להיות $value1 תווים או פחות.';
  }

  @override
  String legacyUifee6584f1b(Object value1) {
    return 'תיאור חייב להיות $value1 תווים או פחות.';
  }

  @override
  String legacyUi830e676993(Object value1) {
    return 'ניתן להעלות עד $value1 קבצים.';
  }

  @override
  String legacyUi4e5f407ec5(Object value1) {
    return 'קבצים חסומים הוסרו: $value1';
  }

  @override
  String legacyUib5d0b873d0(Object value1) {
    return 'קבצים לא נתמכים הוסרו: $value1';
  }

  @override
  String legacyUid1740cec1d(Object value1) {
    return 'קובץ גדול יותר מ- 5MB: $value1';
  }

  @override
  String legacyUie33e0ec27a(Object value1) {
    return 'התשובה חייבת להיות של $value1 תווים או פחות.';
  }

  @override
  String legacyUid9e484645b(Object value1) {
    return 'כרטיס זה כבר $value1';
  }

  @override
  String legacyUiebbf66ef0e(Object value1, Object value2) {
    return 'מאת: $value1$value2';
  }

  @override
  String legacyUi94cf932307(Object value1) {
    return 'יצירה $value1';
  }

  @override
  String legacyUib5ae5701b9(Object value1) {
    return 'עודכן$value1';
  }

  @override
  String legacyUi1a150ff203(Object value1) {
    return 'סגור $value1';
  }

  @override
  String get legacyUiec6952e09b => 'עדכון';

  @override
  String legacyUi190040d9d3(Object value1) {
    return 'חלק מהקבצים הם מעל 5MB ונמחקו$value1.';
  }

  @override
  String legacyUi2a432bdd06(Object value1) {
    return 'סוכן מקומי: $value1';
  }

  @override
  String get legacyUi3adb8e50db => 'יצירת חבר צוות כדי להתחיל.';

  @override
  String legacyUiabad5c010f(Object value1) {
    return '$value1 אישור';
  }

  @override
  String get legacyUifb91e24fa5 => 'עדכון';

  @override
  String get legacyUia9d4f0d3b6 => 'לא ניתן לעדכן את הרשאות';

  @override
  String get legacyUi918bffea2f => 'הצג את הסיסמה הנוכחית';

  @override
  String get legacyUifa0245c379 => 'הסתרת הסיסמה הנוכחית';

  @override
  String get legacyUi9a569782b5 => 'הצג סיסמה חדשה';

  @override
  String get legacyUiaa10918381 => 'הסתרת סיסמה חדשה';

  @override
  String get legacyUi39b0c83afa => 'הצגת אישור סיסמה חדשה';

  @override
  String get legacyUiea6f8ea221 => 'חפש את הסבר הסיסמה החדשה';

  @override
  String legacyUie30362677c(Object value1) {
    return '$value1 רשומות';
  }

  @override
  String legacyUi060250e9ba(Object value1) {
    return '$value1 תוצאות';
  }

  @override
  String get legacyUi53e337d44c => 'הצלת תוכנית';

  @override
  String get legacyUi4fc636d1bb => 'תוכנית עדכון';

  @override
  String get legacyUidc5a367e83 => 'תוכנית שנוצרה';

  @override
  String get legacyUi2325fc9152 => 'אין סוגים של כלי רכב זמינים';

  @override
  String get legacyUi4e4664e8e9 => 'בחר סוג רכב';

  @override
  String get legacyUi37282b63dd => 'טוען Users…';

  @override
  String get legacyUide2b4561e4 => 'לא הצליחו להעלות את המשתמשים';

  @override
  String get legacyUif1b918acaf => 'יצירת או בחירת משתמש ראשוני';

  @override
  String get legacyUic96ec8c8a6 => 'אין מכשירים זמינים';

  @override
  String get legacyUieeed87c94b => 'GPS תוצאות חיפוש';

  @override
  String get legacyUie5a3dc6c41 => 'אין תוכניות זמינות';

  @override
  String get legacyUi509d83b55f => 'בחירת תוכנית מחיר';

  @override
  String legacyUi91c69c8c0d(Object value1) {
    return 'מכונית \"$value1\" יצרה';
  }

  @override
  String get legacyUi048e2d12ad => 'הרכב הושפע';

  @override
  String get legacyUib042915cc0 => 'הרכב מופעל';

  @override
  String get legacyUi3741f56c60 => 'יצירת חיישן';

  @override
  String get legacyUi996e719712 => 'שמור על חיישן';

  @override
  String get legacyUiaa9bf6a127 => 'השירות לא יכול להיות מעודכן';

  @override
  String legacyUif17fe09e18(Object value1) {
    return '$value1 ש\"ח לשנה מחדש';
  }

  @override
  String get legacyUid55d13471f => 'התחדשות שנתית נכשלה';

  @override
  String get legacyUi2caa5892b7 => 'מצב הבחירות…';

  @override
  String get legacyUid56ae084ba => 'ערוך מסמך';

  @override
  String get legacyUi47396c4fcf => 'תנו לנהג להתחיל.';

  @override
  String get legacyUie4c5584c2a => 'הנהג מופעל';

  @override
  String get legacyUi255f9b5d50 => 'הנהג הושפע';

  @override
  String legacyUi2c5ad08780(Object value1) {
    return 'אקספלור: $value1';
  }

  @override
  String get legacyUifc3606d535 => 'נהג מנועים';

  @override
  String get legacyUic82a768102 => 'נהג פעיל';

  @override
  String legacyUi3c2dd46009(Object value1) {
    return '$value1 (הווה זמנית)';
  }

  @override
  String get legacyUi9e9d25ea74 => 'בחר מדינה תחילה';

  @override
  String get legacyUi789073b300 => 'בחר מדינה תחילה';

  @override
  String get legacyUie0c7a349f8 => 'Deselect All Filter כל הפילטרים';

  @override
  String get legacyUi30a4c62f4d => 'בחר כל הפילטרים';

  @override
  String get legacyUi303e32bfd9 => 'תשלום מאושר ושירותים מתחדשים';

  @override
  String get legacyUiad3c7489f5 => 'בקשה לעיבוד מבוטלת';

  @override
  String get legacyUi91027c0a9a => 'לא ניתן לעדכן את הבקשה';

  @override
  String get legacyUi3fb82cbe4b => 'חיפוש כרטיסים למשתמשים';

  @override
  String get legacyUi3263ab8929 => 'חפש את הכרטיסים שלי';

  @override
  String get legacyUi24cae41f13 => 'משתמש פעיל';

  @override
  String get legacyUi48d348ab09 => 'משתמש לא פעיל';

  @override
  String legacyUi515200de54(Object value1) {
    return 'מינימום $value1 תווים';
  }

  @override
  String get legacyUiea03fca475 => 'בחר מדינה קודם';

  @override
  String get legacyUi01d9797a19 => 'אין מדינות זמינות';

  @override
  String get legacyUic234150a07 => 'בחר מדינה';

  @override
  String get legacyUida9ca145a1 => 'בחר מדינה תחילה';

  @override
  String get legacyUi12fb8b7d21 => 'אין ערים זמינות';

  @override
  String get legacyUia8ab373cf7 => 'בחר עיר';

  @override
  String legacyUi99c1db6636(Object value1) {
    return 'משתמש \"$value1\" יצר';
  }

  @override
  String get legacyUi6ea66e7cf8 => 'אין נהגים מנוהלים';

  @override
  String get legacyUi6b4d2e8347 => 'אין נהגים התואמים לחיפוש שלך';

  @override
  String legacyUic7a9755928(Object value1) {
    return 'רישיון $value1';
  }

  @override
  String get legacyUi530530a405 => 'אין נהגים זמינים';

  @override
  String legacyUied9f265a0a(Object value1) {
    return 'חיפוש $value1…';
  }

  @override
  String get legacyUia269afc99c => 'אין כרטיסים נמצאו';

  @override
  String get legacyUifd0ab9a284 => 'אין כרטיסים התואמים לחיפוש שלך';

  @override
  String legacyUic93cd16b9b(Object value1) {
    return '$value1 אחרונה';
  }

  @override
  String legacyUib68af38cf0(Object value1) {
    return 'כרטיס זה כבר $value1';
  }

  @override
  String get legacyUi9ddc709693 => 'משתמש מנוהל';

  @override
  String get legacyUiaebaaf50f8 => 'משתמש פעיל';

  @override
  String get legacyUi8ed321fdf0 => 'אי אפשר לשמור את הרישיונות';

  @override
  String get legacyUi51c4b07667 => 'אין כלי רכב התואמים לחיפוש שלך';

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
    return 'תגיות $value1';
  }

  @override
  String get legacyUif0dc6b09f8 => 'אין כלי רכב זמינים';

  @override
  String get legacyUi39d436aaba => 'לא מתרחשת';

  @override
  String get legacyUic15c47e4c9 => 'חיפוש IMEI סוג מכשיר, מספר SIM…';

  @override
  String get legacyUibc139b1c14 => 'חיפוש SIM , IMSI , ICCID , ספקים…';

  @override
  String get legacyUiaa729739dd => 'לא נמצאו מכשירים';

  @override
  String get legacyUi679d782d32 => 'SIM כרטיסים נמצאו';

  @override
  String get legacyUi613b9215a5 => 'הוסף את ההשקעה כדי להתחיל.';

  @override
  String get legacyUi9f91b0dc33 => 'טוען מכשיר types…';

  @override
  String legacyUi9ba6bfee17(Object value1) {
    return 'שימוש בטוח בהגנה על תאימות.$value1';
  }

  @override
  String get legacyUi2919b3cdf5 => 'דואר אלקטרוני מחכה';

  @override
  String get legacyUidfd4099c87 => 'WhatsApp מתכונן';

  @override
  String legacyUif0dd87cef8(Object value1) {
    return 'תגיות $value1 tab';
  }

  @override
  String legacyUi364cdce6f9(Object value1) {
    return '$value1 נקודות אשראי';
  }

  @override
  String get legacyUi070e328ec8 => 'מעלה…';

  @override
  String get legacyUie8d33553f6 => 'שינוי אווטאר';

  @override
  String legacyUi56b3825e50(Object value1) {
    return 'תגיות: $value1';
  }

  @override
  String get legacyUi28e40daab7 => 'העברת…';

  @override
  String get legacyUib707b694b2 => 'תגיותOTP';

  @override
  String legacyUia648c7bbe2(Object value1) {
    return '$value1 פיקוד';
  }

  @override
  String get legacyUidd1242a8fc => 'חתימה';

  @override
  String get legacyUibbf5d78203 => 'לא חתום';

  @override
  String get legacyUi0e42454279 => 'הכול רכבים';

  @override
  String get legacyUi12e7d6beac => 'מקור לא ידוע';

  @override
  String get legacyUifb2269d326 => 'אין כלי רכב זמינים.';

  @override
  String get legacyUi9dd705b078 => 'אין רכבים available';

  @override
  String legacyUi8879fce2e7(Object value1, Object value2) {
    return '$value1 מכוניות $value2 חסומים.';
  }

  @override
  String legacyUif039d146e6(Object value1) {
    return '$value1 מכוניות';
  }

  @override
  String get legacyUi02b460b2cf => 'לא מתאימים לרכבים';

  @override
  String get legacyUi537da7f70e => 'כל הרכבים כבר מוקצים למשתמש תת זה.';

  @override
  String get legacyUif614a2e6b5 => 'נסה חיפוש אחר.';

  @override
  String get legacyUi28516f977e => 'משתמש תחת הפעלת';

  @override
  String get legacyUi7841e93192 => 'משתמש תחת פעיל';

  @override
  String get legacyUi87e328dc94 => 'ניקוי חיפוש';

  @override
  String get legacyUi72556ffa55 => 'ראייה לנהג';

  @override
  String get legacyUi355f129929 => 'מסתתר מהנהג';

  @override
  String get legacyUib68e795ff9 => 'שינוי רכב';

  @override
  String get legacyUi0cb329674a => 'נראות במסמכי המשתמש';

  @override
  String get legacyUi7ab98ca9b9 => 'הסתתר מסמכי המשתמש';

  @override
  String get legacyUi5f22178640 => 'הנהג יכול לראות את המסמך הזה';

  @override
  String get legacyUiaf7ad5ad5c => 'הנהג לא יכול לראות את המסמך';

  @override
  String get legacyUib544cc3e95 => 'אין כלי רכב לא מסופקים';

  @override
  String get legacyUidf10a27148 => 'כל הרכבים כבר הועברו.';

  @override
  String get legacyUic3763af773 => 'לא מעודכן';

  @override
  String get legacyUia1f5a8dbd3 => 'לא נמצאו חיישנים';

  @override
  String get legacyUi6a3625800c => 'אין חיישנים מותאמים למכונית זו.';

  @override
  String get legacyUi5fdd1b0855 => 'הגדרות חיישן';

  @override
  String get legacyUi2524c34a0d => 'חיישן חדש';

  @override
  String get legacyUiae7e887517 => 'שומר…';

  @override
  String get legacyUi126eda8b21 => 'פועל…';

  @override
  String get legacyUi7745774c38 => 'סנטור שנוצר';

  @override
  String get legacyUi2a367dafb5 => 'סנטור מעודכן';

  @override
  String get legacyUi4abc320492 => 'להורדה Config';

  @override
  String get legacyUic0ae8f6ea8 => 'הצלת';

  @override
  String get legacyUif352418f58 => 'טוען types…';

  @override
  String get legacyUi82385d8917 => 'טוען אזורי זמן…';

  @override
  String get legacyUi22e6340f2c => 'בחירת אזור זמן';

  @override
  String get legacyUicc4889261c => 'רכישת היסטוריה';

  @override
  String get legacyUi9e8a1c5b7b => 'טוען חיישנים…';

  @override
  String legacyUic0a743750e(Object value1) {
    return '$value1 תוצאות חיפוש';
  }

  @override
  String legacyUi26362a69a0(Object value1) {
    return 'תגיות: $value1';
  }

  @override
  String legacyUicbbef93382(Object value1) {
    return 'תגיות: $value1';
  }

  @override
  String legacyUic1d252d58b(Object value1) {
    return '$value1 - מידבקות';
  }

  @override
  String legacyUidf3ab0c2d9(Object value1) {
    return 'יום: $value1';
  }

  @override
  String legacyUi20076143b6(Object value1) {
    return 'לילה: $value1';
  }

  @override
  String legacyUie296339b1e(Object value1, Object value2) {
    return '$value1 טיול$value2';
  }

  @override
  String legacyUib4c5c14ddb(Object value1) {
    return 'מקס $value1 km/h';
  }

  @override
  String legacyUi491fa657c5(Object value1, Object value2) {
    return '$value1: $value2 ק\"מ';
  }

  @override
  String legacyUia6587e8e7b(Object value1) {
    return 'מרחק על ידי רכב (Top $value1)';
  }

  @override
  String legacyUi6eca89289b(Object value1) {
    return '$value1 km/h';
  }

  @override
  String legacyUib9a5d6824c(Object value1, Object value2) {
    return 'Geofence $value1 עבור $value2';
  }

  @override
  String legacyUi4d24bcb058(Object value1, Object value2) {
    return 'גבול מהירות מוגבלת ($value1) עבור $value2';
  }

  @override
  String get legacyUi56a2285c5b => 'שומר…';

  @override
  String legacyUia1f38b12bb(Object value1) {
    return '$value1 טורקיה';
  }

  @override
  String legacyUic3b516d33c(Object value1) {
    return '$value1 ג\'יפ';
  }

  @override
  String get legacyUi010f99630a => 'Edit Track קישור';

  @override
  String get legacyUibb53b1c483 => 'קישור חדש ל-Track Link';

  @override
  String legacyUi9287b718c6(Object value1) {
    return '$value1 בחירה';
  }

  @override
  String get legacyUib948ff19e4 => 'פתח כיכר';

  @override
  String get legacyUi85a3ef0c3f => 'כיכר Lock';

  @override
  String get legacyUi9dd7a6b201 => 'יצירת Geofence';

  @override
  String get legacyUidccb573a71 => 'מסלול צ\'יפס';

  @override
  String legacyUi4c91961249(Object value1) {
    return '$value1 רצועות';
  }

  @override
  String legacyUi0ff9c73519(Object value1) {
    return '$value1 תוצאות';
  }

  @override
  String legacyUifa7ec0ed62(Object value1) {
    return '$value1 חולים';
  }

  @override
  String legacyUi1483db1240(Object value1) {
    return '$value1 תקין';
  }

  @override
  String legacyUi2c661fac7f(Object value1) {
    return '$value1נכשל';
  }

  @override
  String get legacyUi7e613c0b85 => 'מקום POI';

  @override
  String get legacyUi4405592a72 => 'תנועות POI';

  @override
  String get legacyUi91fbb41bfb => 'השתמש במיקום זה';

  @override
  String get legacyUif05f282071 => 'מפת המקום POI';

  @override
  String get legacyUie8f485c68a => 'נסה להתאים את המסננים או טווח התאריכים.';

  @override
  String get legacyUia0c0bb9e85 => 'אין עסקאות זמינות לתקופה זו.';

  @override
  String legacyUid7d6dade2a(Object value1) {
    return 'הצלחה: $value1';
  }

  @override
  String legacyUi3a0d457cee(Object value1) {
    return 'ממתין: $value1';
  }

  @override
  String legacyUi07d104432b(Object value1) {
    return 'נכשל: $value1';
  }

  @override
  String get legacyUi3fb75e3bfe => 'איפוס סיסמה';

  @override
  String get legacyUif99d98e85f => 'שכחת סיסמה';

  @override
  String get legacyUi0d2afda86b => 'פתיחת Demo Workspace';

  @override
  String get legacyUif06ccf010d => 'Login מוצלח';

  @override
  String get legacyUifc45091249 => 'החלפת אל Light Mode';

  @override
  String get legacyUic29220f958 => 'החלפת למצב האפל';

  @override
  String get legacyUi257616b8e4 => 'לא לקרוא הודעות';

  @override
  String get legacyUid2609b6af1 => 'אין עדיין התראות.';

  @override
  String get legacyUi04d956a670 =>
      'הכל מסומן כקרא. אזהרות חדשות יופיעו כאן כאשר הם מגיעים.';

  @override
  String get legacyUi7fe220bd95 =>
      'אזהרות רכב, אירועים במערכת ועדכונים תפעוליים יופיעו כאן.';

  @override
  String get legacyUib2f3a86e84 => 'כל קריאה';

  @override
  String get legacyUicbf6939e9e => 'סימן…';

  @override
  String get legacyUi8958e22c23 => 'מארק קראו הכל';

  @override
  String legacyUicb9ae54e8a(Object value1, Object value2) {
    return 'מציג $value1 מתוך $value2';
  }

  @override
  String legacyUie5b28b8ae4(Object value1, Object value2) {
    return 'עמוד $value1 מתוך $value2';
  }

  @override
  String get legacyUic1d317a815 => 'אין כרטיסים מתאימים';

  @override
  String get legacyUiae9e814889 => 'אין כרטיסים';

  @override
  String get legacyUicc80739f43 => 'נסה חיפוש אחר או מסנן מצב.';

  @override
  String get legacyUib1ac2d29f2 => 'תנו כרטיס והצוות ימשיך כאן.';

  @override
  String legacyUia6864fdac8(Object value1) {
    return '$value1 רול';
  }

  @override
  String get legacyUi8f26c6520d => 'טוען';

  @override
  String legacyUie7a93c340a(Object value1) {
    return '$value1 אירועים';
  }

  @override
  String get legacyUia4ab77ad86 => 'OpenVTS אירועים';

  @override
  String get legacyUif55aae5a86 => 'IMEI לא זמין';

  @override
  String get legacyUib8eb4a7ee3 => 'הוראות לטעון…';

  @override
  String get legacyUif7933da683 => 'אין פקודות תואמות';

  @override
  String get legacyUi4be4430e57 => 'בחירת פקודה';

  @override
  String legacyUi70ac5dd63e(Object value1) {
    return 'תזמון ($value1)';
  }

  @override
  String legacyUi24d8fbef9d(Object value1, Object value2) {
    return '$value1 ${value2}x';
  }

  @override
  String legacyUibde2a7e880(Object value1, Object value2, Object value3) {
    return 'עמוד $value1 מתוך $value2 · $value3 טיולים';
  }

  @override
  String legacyUi08343b3fe7(Object value1) {
    return '$value1 נשארים';
  }

  @override
  String legacyUi843b148bbc(Object value1) {
    return 'אמה $value1';
  }

  @override
  String legacyUi46d11990c5(Object value1) {
    return 'עדכון $value1';
  }

  @override
  String legacyUiecd87f34a4(Object value1) {
    return 'תגיות$value1 ?';
  }

  @override
  String legacyUi666b616488(Object value1) {
    return 'תגיות $value1';
  }

  @override
  String get legacyUic7ac551ef0 => 'מוחק…';

  @override
  String legacyUi27015ac78b(Object value1, Object value2) {
    return '$value1 לא נצפה · $value2 הודעות אחרונות';
  }

  @override
  String legacyUi46b0a7d4ca(Object value1, Object value2) {
    return '$value1 / $value2 עצירות הושלמה';
  }

  @override
  String get legacyUidc7f2c3785 => 'תאריך בלתי זמין';

  @override
  String get legacyUib11b062b52 => 'להורדה Trip Proof';

  @override
  String get legacyUi8f1a9ca44a => 'PDF, JPG, PNG או WebP · עד 5 MB';

  @override
  String get legacyUi91df716a6b => 'PDF, JPG, PNG, WebP, DOC או DOCX · עד 5 MB';

  @override
  String get legacyUid921a79afa => 'מעלה…';

  @override
  String legacyUiba9b85b92a(Object value1) {
    return 'עדכון אחרון $value1';
  }

  @override
  String legacyUib9f8dfe265(Object value1) {
    return 'מרחק היום: $value1';
  }

  @override
  String legacyUif0ea529a1a(Object value1) {
    return '$value1 ימים';
  }

  @override
  String legacyUi387c4ee271(Object value1, Object value2) {
    return '$value1 · $value2 ימים';
  }

  @override
  String get legacyUideba3e1d0f => 'רשימת תוצאות';

  @override
  String get legacyUia7d0c36803 => 'ניקיון אחרון';

  @override
  String legacyUia24243eb0c(Object value1) {
    return 'סדנאות ($value1)';
  }

  @override
  String get legacyUic74a3012a0 => 'בדוק את המצב…';

  @override
  String get legacyUie991a76914 => 'מצב לא ידוע';

  @override
  String get legacyUia722bd6476 =>
      'צמיחת הפלטפורמה בין משתמשים, כלי רכב ורישיונות.';

  @override
  String legacyUi852c487a99(Object value1) {
    return 'רישיון פיק $value1';
  }

  @override
  String legacyUic44efcae53(Object value1) {
    return 'האם ניתן להסיר את $value1 מהפלטפורמה? פעולה זו לא יכולה להימנע.';
  }

  @override
  String legacyUicac4f1ac56(Object value1) {
    return '$value1 admin';
  }

  @override
  String legacyUi68401f3c9e(Object value1, Object value2) {
    return '$value1$value2 על ידי עסקה';
  }

  @override
  String get legacyUi526698fef7 => 'לא ניתן להקפיא את הרכב.';

  @override
  String legacyUie9b7179dd3(Object value1) {
    return 'תגיות ($value1)';
  }

  @override
  String get legacyUiefd8314874 => 'לא מצליחים להקפיא מסמכים.';

  @override
  String get legacyUie214b8a299 => 'מסמך';

  @override
  String legacyUidb4675bc22(Object value1) {
    return 'סעיף $value1';
  }

  @override
  String legacyUi16be827cb6(Object value1) {
    return 'רכב$value1';
  }

  @override
  String get legacyUibd5caf1601 => 'מעקב הוא חסום על ידי המגבלת רישיון התוכנה.';

  @override
  String get legacyUid8663517be => 'בדיקה אחרונה -';

  @override
  String get legacyUi1be0035c25 => 'משלה';

  @override
  String get legacyUi5f1184f7df => 'גלובלית';

  @override
  String get legacyUif5f940cfe2 => 'שמור על רישיונות';

  @override
  String legacyUi8a9135d5ad(Object value1) {
    return '$value1% תוצאות';
  }

  @override
  String legacyUi3b0c54fa00(Object value1) {
    return 'תוכנית $value1';
  }

  @override
  String legacyUi16ff2e7fa9(Object value1) {
    return 'דלתא $value1';
  }

  @override
  String legacyUi4956298616(Object value1, Object value2) {
    return '$value1 חבילות נופש $value2';
  }

  @override
  String legacyUi120d777276(Object value1) {
    return 'תשלום $value1';
  }

  @override
  String legacyUi617d0ebe3d(Object value1, Object value2) {
    return '$value1 מתוך $value2 תוכניות';
  }

  @override
  String get legacyUi25422daedb => 'רכב ללא שם';

  @override
  String legacyUicbbe928bb9(Object value1) {
    return 'תקציב השנה: $value1';
  }

  @override
  String legacyUiec60ebb81f(Object value1) {
    return 'שירות לקוחות: $value1';
  }

  @override
  String legacyUiced28bc228(Object value1) {
    return 'מספר חשבונות: $value1';
  }

  @override
  String get legacyUic1a90693df => 'עקבו אחרי Active Tracking Active Tracking';

  @override
  String legacyUi4bdc33e519(Object value1, Object value2) {
    return '$value1 · $value2 ימים';
  }

  @override
  String get legacyUi889f282a7d => 'בחר תאריך ושעת';

  @override
  String get legacyUi83cbbbc297 => 'שמור שינויים בשירות';

  @override
  String get legacyUi69feaaf8cd => 'כל התאריכים';

  @override
  String get legacyUi0c6c4102d4 => 'אופציונלי';

  @override
  String legacyUic57882f9c9(Object value1) {
    return 'סטטוס: $value1';
  }

  @override
  String legacyUiae3c1f8817(Object value1) {
    return 'שלח את ההוראה הזו ל-$value1?';
  }

  @override
  String legacyUic51f739b4e(Object value1) {
    return 'משתמשים נבחרים ($value1)';
  }

  @override
  String get legacyUibc7819b34f => 'לא ידוע';

  @override
  String legacyUi46aece3259(Object value1) {
    return 'האם ניתן להסיר את $value1 מהרכב הזה?';
  }

  @override
  String legacyUi3d2bb84b75(Object value1, Object value2) {
    return 'ערך חי: $value1 $value2';
  }

  @override
  String legacyUieb3a3daafa(Object value1) {
    return 'קוד: $value1';
  }

  @override
  String legacyUi93aa5178d6(Object value1) {
    return 'סוג המסמך: $value1';
  }

  @override
  String legacyUi0e12da1c5e(Object value1) {
    return 'קובץ: $value1';
  }

  @override
  String legacyUi3ce1585208(Object value1) {
    return 'תגיות: $value1';
  }

  @override
  String legacyUiaeafae8a12(Object value1) {
    return 'תצפית: $value1';
  }

  @override
  String legacyUi39d7217391(Object value1) {
    return 'תגיות: $value1';
  }

  @override
  String legacyUi4439ddf5a2(Object value1) {
    return 'יצירה : $value1';
  }

  @override
  String legacyUid5c6adaee3(Object value1) {
    return 'האם ניתן להסיר את $value1 מהנהג הזה?';
  }

  @override
  String get legacyUieb7eb7a819 => 'בחר קובץ';

  @override
  String get legacyUi8f8dd8dbd3 => 'נעלם מ admin';

  @override
  String get legacyUi65d06317e9 => 'משתמשי admin יכולים לראות את המסמך הזה';

  @override
  String get legacyUic0e9577a75 => 'רק הבעלים יוכל לראות';

  @override
  String legacyUi864cf8bc08(Object value1) {
    return 'תגיות: $value1';
  }

  @override
  String legacyUi90d40c4249(Object value1) {
    return 'גולן: $value1';
  }

  @override
  String get legacyUia4d06ed284 => 'אירוע רכב';

  @override
  String legacyUifba61e1a50(Object value1, Object value2, Object value3,
      Object value4, Object value5, Object value6) {
    return '$value1 • $value2 • נשלח $value3 • מסופק $value4 • מחדש $value5$value6';
  }

  @override
  String legacyUi9c07a085f8(Object value1, Object value2) {
    return '$value1 מתוך $value2 עסקאות';
  }

  @override
  String legacyUi26b3b5dfb3(Object value1) {
    return '$value1 חזר';
  }

  @override
  String legacyUi05563fda41(Object value1, Object value2, Object value3) {
    return 'תגיות: $value1 • $value2 $value3';
  }

  @override
  String legacyUi26400a7353(Object value1, Object value2) {
    return '$value1 רכב$value2 נבחר';
  }

  @override
  String legacyUi8f4ab245d3(Object value1, Object value2) {
    return 'מכונית: $value1 $value2';
  }

  @override
  String get legacyUi493de0b548 => 'ציטוטים נעלמים';

  @override
  String legacyUi78218dbd5f(Object value1, Object value2, Object value3) {
    return '$value1 · $value2 · $value3 ימים';
  }

  @override
  String legacyUi13e7357d18(Object value1) {
    return 'קיבלתי $value1';
  }

  @override
  String get legacyUi7e72a446c4 => 'הסתרת מסנני תשלום';

  @override
  String get legacyUi8f642c1d28 => 'הצג תשלומים מסננים';

  @override
  String legacyUi184c3f0cbb(Object value1) {
    return 'מסמך העסקה: $value1';
  }

  @override
  String legacyUi281961b9ee(Object value1) {
    return 'מספר: $value1';
  }

  @override
  String legacyUib40416c0af(Object value1) {
    return 'סוג התשלום: $value1';
  }

  @override
  String legacyUia0d65517a6(Object value1) {
    return 'שיטת תשלום: $value1';
  }

  @override
  String legacyUic2d62e9f71(Object value1) {
    return 'תגיות: $value1';
  }

  @override
  String legacyUib0f627962a(Object value1) {
    return 'תגיות: $value1';
  }

  @override
  String legacyUie802a1b0a0(Object value1) {
    return 'תגית: Ref $value1';
  }

  @override
  String legacyUi2751887374(Object value1) {
    return 'מתוך: $value1';
  }

  @override
  String legacyUi250106ee83(Object value1) {
    return 'עד: $value1';
  }

  @override
  String legacyUi5ff8e9357b(Object value1) {
    return 'נרשמה על ידי: $value1';
  }

  @override
  String legacyUi7565bbdff9(Object value1) {
    return 'רכב$value1';
  }

  @override
  String legacyUi2b542f8050(Object value1) {
    return 'IMEI: $value1';
  }

  @override
  String legacyUi76e24a00cf(Object value1) {
    return 'תגיות: $value1';
  }

  @override
  String legacyUi972db7d65e(Object value1) {
    return 'קוד התעללות: $value1';
  }

  @override
  String legacyUif147c11396(Object value1) {
    return 'הודעה לא נכונה: $value1';
  }

  @override
  String get legacyUic3146cdbec => 'צור כרטיס כדי להתחיל שיחה תמיכה.';

  @override
  String legacyUi2cbdc50885(Object value1) {
    return 'הסר את $value1 מהחשבון של מנהל זה?';
  }

  @override
  String legacyUi073ab8a05c(Object value1, Object value2) {
    return '$value1 מועמד - $value2 זמין';
  }

  @override
  String legacyUidcc59f9fcf(Object value1) {
    return 'בחירת $value1';
  }

  @override
  String get legacyUi7a19b6deae => 'אין אפשרויות זמינות';

  @override
  String get legacyUif28cfb8eb0 => '1 כרטיס';

  @override
  String legacyUidf08f563b7(Object value1) {
    return 'קבצים אופציונליים, עד $value1';
  }

  @override
  String get legacyUi5f2b4010d1 => '1 תשלום';

  @override
  String get legacyUi876081608a => 'רכבים - 1 רכב';

  @override
  String legacyUia034f3f5e5(Object value1) {
    return 'סך הכל $value1';
  }

  @override
  String legacyUic07d143675(Object value1) {
    return 'מכוניות חשמליות ($value1)';
  }

  @override
  String legacyUiff384c8aa4(Object value1) {
    return 'הסר את $value1 מהמשתמש הזה?';
  }

  @override
  String legacyUicb6d241451(Object value1, Object value2) {
    return '$value1 קבצים - $value2 סוגים של משתמשים';
  }

  @override
  String get legacyUif63f04564a => 'סוגים של משתמשים לטעון';

  @override
  String get legacyUi74b1d89d85 => 'בחר קובץ';

  @override
  String get legacyUi62783d600b => 'מוצג במסמכי המשתמש';

  @override
  String get legacyUi38fc177e28 => 'הסתתר מהמשתמש';

  @override
  String legacyUibce346e856(Object value1, Object value2) {
    return '$value1 משתמשים$value2';
  }

  @override
  String get legacyUi674b652fca => 'שינוי תאריכים';

  @override
  String get legacyUi08d0e4f72a => 'טוען transactions…';

  @override
  String get legacyUib3a56d64d2 => 'אין עסקאות התואמות לסמלים אלה.';

  @override
  String get legacyUi049ac820da => 'עבודה…';

  @override
  String legacyUie783127bc1(Object value1) {
    return 'תגיות$value1';
  }

  @override
  String legacyUieb587f7802(Object value1) {
    return 'פרופיל עדכון $value1';
  }

  @override
  String get legacyUi1dfc507715 =>
      'התייחסות למדינות ומקדמי טלפון ניידים אינן זמינות. אפשר עדיין לערוך באופן ידני.';

  @override
  String get legacyUia7c1498ab2 => 'אתה מנוי להודעות דואר אלקטרוני פרופיל.';

  @override
  String get legacyUi77653a7db4 =>
      'הרשמו לקבלת עדכונים בפרופיל וכתובת דואר אלקטרוני.';

  @override
  String get legacyUid3b8add13e => 'אפשרויות לא זמינות';

  @override
  String legacyUi08b544b680(Object value1) {
    return 'נהיגה $value1';
  }

  @override
  String legacyUi6c783ae69f(Object value1) {
    return 'מציג 10 מתוך $value1 הודעות אחרונות';
  }

  @override
  String get legacyUi45ef37a941 => 'אין מסר שניתן.';

  @override
  String get legacyUia2ae39a298 => 'ערוץ לא ידוע';

  @override
  String get legacyUiceafde86d6 => 'שידור';

  @override
  String get legacyUi46cefb25e2 => 'שלח פקודות';

  @override
  String legacyUib3d1704245(Object value1) {
    return 'יום יומי: $value1';
  }

  @override
  String legacyUi735f148a9a(Object value1) {
    return 'סוג: $value1';
  }

  @override
  String legacyUi828a91effc(Object value1, Object value2, Object value3) {
    return '$value1 מתוך $value2 כלי רכב • $value3 נבחרו';
  }

  @override
  String legacyUia0ebdc2307(Object value1, Object value2, Object value3) {
    return '$value1 נראית • $value2/$value3 הורד';
  }

  @override
  String legacyUi1d483a1343(Object value1) {
    return 'הסר $value1 מתוך משתמש תת-משתמש זה?';
  }

  @override
  String legacyUi02b84d460d(Object value1) {
    return '$value1 זמינים להורדה';
  }

  @override
  String get legacyUi65ad788d45 => 'תשלום לא זמין';

  @override
  String get legacyUi7bb4f2808b => 'משתמשים יכולים לגשת לרכבים המוקצרים';

  @override
  String get legacyUi26b21a0d91 => 'משתמש מוגבלת';

  @override
  String legacyUibceb1630f0(Object value1, Object value2) {
    return '$value1 קבצים - $value2 סוגים של מסמכים';
  }

  @override
  String get legacyUi107b9056eb => 'סוגים של נהגים';

  @override
  String legacyUifd7e37cf51(Object value1, Object value2) {
    return '$value1 מתוך $value2 נהגים';
  }

  @override
  String legacyUi14b274c7ae(Object value1, Object value2) {
    return '$value1 מתוך $value2 כלי רכב';
  }

  @override
  String legacyUi79a100acf7(Object value1) {
    return 'תתפוס את $value1?';
  }

  @override
  String legacyUi26875fe2e3(Object value1, Object value2) {
    return '$value1 קבצים - $value2 סוגי כלי רכב';
  }

  @override
  String legacyUi7970bd3e0b(Object value1) {
    return '$value1 לא ניתן להוריד.';
  }

  @override
  String get legacyUi5eaf2646c3 => 'סוגים של כלי רכב';

  @override
  String get legacyUi6ca60537ae => 'מוצגים במסמכי הרכב';

  @override
  String get legacyUi4e3d045a97 => 'הסתתר מהמשתמשים';

  @override
  String get legacyUid3ce77345e => 'היסטוריה של חיישן';

  @override
  String legacyUi5aba89cd2f(Object value1) {
    return '$value1 נקודות';
  }

  @override
  String get legacyUie86a33f16a => 'כל הגיאוגרפיה';

  @override
  String legacyUi5321a316d0(Object value1) {
    return 'מקור: $value1';
  }

  @override
  String legacyUifabeb88d9c(Object value1) {
    return '$value1 בחר';
  }

  @override
  String legacyUi343ceded71(Object value1) {
    return 'אירועים על ידי Geofence (Top $value1)';
  }

  @override
  String legacyUide36170209(Object value1) {
    return 'סוגי האזהרה (Top $value1)';
  }

  @override
  String legacyUi019e5212ef(Object value1, Object value2) {
    return '$value1 km/h (גבול $value2)';
  }

  @override
  String legacyUicaae0add4a(Object value1, Object value2) {
    return '$value1 פעיל יום$value2';
  }

  @override
  String legacyUi7911e1ad0c(Object value1, Object value2) {
    return '$value1 תוצאות$value2';
  }

  @override
  String legacyUi15b175bbc9(Object value1) {
    return 'נוצר ב $value1';
  }

  @override
  String legacyUi92a50db48d(Object value1) {
    return '$value1 דוח';
  }

  @override
  String legacyUida6472ea1a(Object value1) {
    return 'כל $value1 כלי הרכב יכללו';
  }

  @override
  String get legacyUib0c379b2f8 => 'בחר קבוצת רכב';

  @override
  String get legacyUi23d6943e8b => 'בחירת כלי רכב';

  @override
  String legacyUi47b7508acb(Object value1) {
    return 'חברי ($value1)';
  }

  @override
  String legacyUid495bed9d8(Object value1) {
    return 'בחר את כל הנראות ($value1)';
  }

  @override
  String legacyUi096909f019(Object value1, Object value2) {
    return '$value1 רכב$value2';
  }

  @override
  String legacyUie003b8a491(Object value1) {
    return 'מקסימום $value1 ימים עבור סוג זה של דו\"ח';
  }

  @override
  String legacyUif386fe6e70(Object value1) {
    return 'נקי ($value1)';
  }

  @override
  String get legacyUi706049c6a9 => 'בחר את הסנטור';

  @override
  String legacyUi2841c7f501(Object value1) {
    return 'לא נמצאו כתבות על \"$value1\"';
  }

  @override
  String legacyUi8002c1aa36(Object value1) {
    return 'זמן שימוש $value1';
  }

  @override
  String legacyUieaa190f343(Object value1) {
    return '$value1 אפשרויות';
  }

  @override
  String legacyUidc179fe07f(Object value1) {
    return 'הגבלת המהירות חייבת להיות לפחות 1 $value1.';
  }

  @override
  String legacyUi11003e8471(Object value1) {
    return '$value1 ערוצים של משלוח';
  }

  @override
  String legacyUidc7454d672(Object value1) {
    return 'הצלת $value1';
  }

  @override
  String get legacyUi7968beb979 => 'קוד -';

  @override
  String legacyUi0528ad37c9(Object value1, Object value2) {
    return '$value1 מתוך $value2 עמודים';
  }

  @override
  String get legacyUiac2a036e38 => 'אין פעילות עדיין';

  @override
  String legacyUi3a4361ec75(Object value1) {
    return '\"$value1\" יימחק באופן קבוע';
  }

  @override
  String get legacyUi50a9e13fce => 'Geofence ללא שם';

  @override
  String legacyUi760cb5d683(Object value1, Object value2) {
    return '$value1 נקודות$value2';
  }

  @override
  String legacyUifa6e784713(Object value1) {
    return 'תגיות #$value1';
  }

  @override
  String legacyUi27a25269f5(Object value1) {
    return 'תת-התאמה מעולה ($value1 מטר)';
  }

  @override
  String get legacyUi39706b5a17 => 'לא ג\'ימינג עדיין';

  @override
  String get legacyUi1bf6cb6c45 => 'גיאומטריה מוכנה';

  @override
  String get legacyUi5d437ca98b => 'אירועים יגרמו לגיאוגרפיה זו.';

  @override
  String get legacyUi6d8b4724c6 => 'ג\'יפונס מתעכב';

  @override
  String get legacyUi7e9f5c3026 => 'צייר לפחות 2 נקודות על המפה.';

  @override
  String get legacyUi28134edb87 => 'Edit על המפה';

  @override
  String get legacyUi0f873fbc31 => 'צייר על המפה';

  @override
  String legacyUi48f6c8c8ac(Object value1) {
    return '$value1 מטר';
  }

  @override
  String legacyUicde59da67c(Object value1) {
    return '$value1 דקות';
  }

  @override
  String get legacyUi4bd1e22ea7 => 'מסלול ללא שם';

  @override
  String legacyUi198f442dfb(Object value1) {
    return 'Vertex $value1 תגיות';
  }

  @override
  String legacyUibae08b3767(Object value1, Object value2) {
    return 'עמודים $value1 - $value2';
  }

  @override
  String get legacyUi93039e609d => 'לא קובעת';

  @override
  String get legacyUid33a96e366 => 'בואו נבחן על המפה';

  @override
  String get legacyUiecd575d434 => 'ניתן לראות במפה חיה ותיעוד קרוב.';

  @override
  String get legacyUi92a172ce15 => 'הסתתר מההודעות; להישאר ברשימה.';

  @override
  String get legacyUi8019307fe5 => 'תגיותPOI';

  @override
  String get legacyUid14e0c02a9 => 'מעקב חי זמין';

  @override
  String legacyUic814ea2b6e(Object value1) {
    return 'תחילת שירות: $value1';
  }

  @override
  String legacyUic926abedfd(Object value1) {
    return 'שירות לקוחות פועל: $value1';
  }

  @override
  String legacyUiae0052da76(Object value1) {
    return 'תוצאות חיפוש: $value1';
  }

  @override
  String legacyUi633ec01c21(Object value1, Object value2) {
    return '$value1 • $value2 ימים';
  }

  @override
  String get legacyUicf765512cc => 'שידור…';

  @override
  String get legacyUi50756f98a3 => 'בקשה לחדש';

  @override
  String legacyUid52adacef9(Object value1) {
    return 'תגיות #$value1';
  }

  @override
  String get legacyUicfeb791a76 => 'בקשה מתמשכת';

  @override
  String legacyUif0d8958371(Object value1, Object value2, Object value3,
      Object value4, Object value5) {
    return '$value1\n$value2 • $value3 ימים\n$value4 $value5\n\nמנהל המערכת שלך חייב לאשר את התשלום לפני שהשירות נמשך.';
  }

  @override
  String get legacyUifdb17036d5 => 'OpenVTS משתמשים';

  @override
  String legacyUif7e83b3f19(Object value1) {
    return 'להורדה מחדש לתחתית ($value1)';
  }

  @override
  String legacyUi54e519da7f(Object value1) {
    return 'טעות: $value1';
  }

  @override
  String get legacyUi7eb29d3565 => 'תאריך & שעה';

  @override
  String get legacyUib1deb07e61 => 'Geofence פתוחה';

  @override
  String get legacyUi1dce4bf43b => 'פתוח POI';

  @override
  String get legacyUi4a0d050737 => 'מסלול פתוח';

  @override
  String get legacyUib6bd42e4e7 => 'בתהליך';

  @override
  String get legacyUi91edf8aff9 => 'על טיול';

  @override
  String get legacyUi20c7c5522f => 'מוכנים';

  @override
  String get legacyUi0a2b58e839 => 'ללא תרומה';

  @override
  String get legacyUi6cf3d41f08 => 'כל הטרייפים';

  @override
  String get legacyUif7a616a336 => 'גישה חסומה';

  @override
  String get legacyUiac7b5dd3a8 => 'קבלן לא זמין';

  @override
  String get legacyUi936d2e8552 => 'נושא הרכב';

  @override
  String get legacyUi51cea59031 => 'נושא הדרכים';

  @override
  String get legacyUia972b55b1a => 'תיאר את הנושא עבור דיספירציה.';

  @override
  String get legacyUie0cdc02f99 => '12 שעות';

  @override
  String get legacyUif910251f7c => '24 שעות';

  @override
  String get legacyUi34ce147724 => 'שמאל ימין';

  @override
  String get legacyUida502a644e => 'ימין לשמאל';

  @override
  String get legacyUiec45717e13 => 'צור קשר עם המשלוח לפרטים';

  @override
  String get legacyUi8a783eb3d6 => 'הוועדה הוכרזה';

  @override
  String get legacyUi00e1e19595 => 'התחל טיול';

  @override
  String get legacyUi0015b1903d =>
      'טיולים בדרך כלל מתחילים עם טלמטיקה של כלי רכב. השתמש ב-Fallback ידני זה רק בתחילת הנסיעה.';

  @override
  String get legacyUib20bd98ae2 => 'הוסף הערה';

  @override
  String get legacyUi42477e82cf => 'לא ניתן לפתוח את הים.';

  @override
  String get legacyUiea0bd6ff3d => 'הפסקת מוחלטת';

  @override
  String get legacyUi3d93beaa39 => 'בחר קובץ שאינו ריק עד 5 MB.';

  @override
  String get legacyUid2085cce0d => 'בחר קובץ כדי להעלות.';

  @override
  String get legacyUid0193e6956 => 'בחר סוג מסמך.';

  @override
  String get legacyUif378218081 => 'הכנס לפחות 2 דמויות.';

  @override
  String get legacyUi63f72dce85 => 'בחר קובץ';

  @override
  String get legacyUi1255774559 => 'משימות היום';

  @override
  String get legacyUi3528465759 => 'סיום של Trips';

  @override
  String get legacyUi28793a4155 => 'הפסקות מושלמות';

  @override
  String get legacyUi1683af6ce8 => 'מחכה לעצור';

  @override
  String mobilePluralTrips(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count נסיעות',
      one: '$count נסיעה',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralBlockedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הוחרגו $count כלי רכב חסומים.',
      one: 'הוחרג רכב חסום אחד.',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralSelectedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נבחרו $count כלי רכב',
      one: 'נבחר רכב אחד',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralUsers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משתמשים',
      one: 'משתמש אחד',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralActiveDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ימים פעילים',
      one: 'יום פעיל אחד',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralResults(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תוצאות',
      one: 'תוצאה אחת',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count כלי רכב',
      one: 'רכב אחד',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count נקודות',
      one: 'נקודה אחת',
    );
    return '$_temp0';
  }

  @override
  String get relativeJustNow => 'רק עכשיו';

  @override
  String relativeMinutesAgo(int count) {
    return 'לפני $count מ\'';
  }

  @override
  String relativeHoursAgo(int count) {
    return 'לפני $count שעות';
  }

  @override
  String relativeDaysAgo(int count) {
    return 'לפני ${count}D';
  }

  @override
  String get relativeYesterday => 'אתמול';

  @override
  String savingChangesForTab(String tab) {
    return '$tab שינויים…';
  }

  @override
  String unsavedChangesForTab(String tab) {
    return 'לא שמרת $tab שינויים.';
  }

  @override
  String get saving => 'שומר…';

  @override
  String validationRequired(String field) {
    return '$field נדרש';
  }

  @override
  String validationAscii(String field) {
    return '$field חייב להכיל רק תווים ASCII';
  }

  @override
  String validationMinCharacters(String field, int count) {
    return '$field חייב להיות לפחות $count תווים';
  }

  @override
  String validationMaxCharacters(String field, int count) {
    return '$field חייב להיות $count תווים או פחות';
  }

  @override
  String validationMinDigits(String field, int count) {
    return '$field חייב להיות לפחות $count ספרות';
  }

  @override
  String validationMaxDigits(String field, int count) {
    return '$field חייב להיות $count ספרות או פחות';
  }

  @override
  String validationNumeric(String field) {
    return '$field צריך להיות מספר';
  }

  @override
  String validationMinimumCharacters(int count) {
    return 'מינימום $count תווים';
  }

  @override
  String get validationValidEmail => 'הזן כתובת דואר אלקטרוני תקפה';

  @override
  String get validationValidNumber => 'הזן מספר תוקף';

  @override
  String get validationNonnegativeCredits => 'ההלוואה לא יכולה להיות שלילית';

  @override
  String get validationConfirmPassword => 'אנא אישר את הסיסמה';

  @override
  String get validationPasswordsMismatch => 'סיסמאות לא מתאימות';

  @override
  String get validationStandardVin =>
      'VIN חייב להיות 17 תווים אלפאנומריים (לא כולל I, O, Q)';

  @override
  String get validationVinAlphanumeric => 'VIN חייב להכיל רק אותיות ומספרים';

  @override
  String get validationThisField => 'שדה זה';

  @override
  String get validationFieldSimNumber => 'מספר SIM';

  @override
  String get mobileDataBackup => 'נתונים Backup';

  @override
  String get mobileEffectiveRetention => 'שימור יעיל';

  @override
  String get mobileAdministratorLimit => 'מנהל גבול';

  @override
  String get mobilePolicySource => 'המקור הפוליטי';

  @override
  String mobileUseAdministratorPolicy(String value1) {
    return 'שימוש במדיניות מנהל ($value1)';
  }

  @override
  String get mobileRetentionCleanupNotice =>
      'טלמטיקה היסטורית שגרה יותר משעה האחסון נמחקת על ידי ניקוי מתוכנן. הגדלת אחסון אינה מחזירה נתונים שנמחקו.';

  @override
  String mobileRetentionLimitError(String value1) {
    return 'תקופת האחסון לא יכולה להיות ארוכה מ $value1 ימים.';
  }

  @override
  String get mobileRetentionLoadError => 'אי אפשרות לשמור על נתונים';

  @override
  String get mobileRetentionSaveError => 'אי אפשר לשמור את אחסון הנתונים';

  @override
  String get mobileRetentionSaved => 'נתונים מעודכנים';

  @override
  String get mobileRetentionUnsupported =>
      'השרת החזיר מדיניות שמירה שאינה נתמכת. העיתונאי אינו מוגבל.';

  @override
  String get mobileDiscardDetailChanges => 'השינויים ייעלמו. להמשיך הלאה?';

  @override
  String get mobileLiveTrackingReconnecting =>
      'מתבצע חיבור מחדש למעקב בזמן אמת…';

  @override
  String get mobileLastConnection => 'הקשר האחרון';

  @override
  String get mobileTeamLoadError => 'לא ניתן היה להעלות את הקבוצה.';

  @override
  String get mobilePermissionsLoadError => 'אישורים לא ניתן להעלות.';

  @override
  String get mobileActivityLoadError => 'לא ניתן היה להעלות את הפעילות.';

  @override
  String get mobilePermissionsRetryError =>
      'אי אפשר להעלות או לשמור רשיונות. אנא נסה שוב.';

  @override
  String get mobilePermissionMaps => 'מפות';

  @override
  String get mobilePermissionLandmarks => 'מפתחי';

  @override
  String get mobilePermissionShareTracking => 'עקבו אחרי link tracking link';

  @override
  String get mobilePrivacyPolicyLink => 'מדיניות פרטיות';

  @override
  String get mobilePageLinkError => 'אי אפשר לפתוח דף זה. אנא נסה שוב.';

  @override
  String get mobileInvalidServerQr => 'קוד QR זה אינו מכיל שרת URL תקף.';

  @override
  String get mobileServerUrlUpdated => 'URL עדכון';

  @override
  String get mobileServerUrlSaveFailed =>
      'לא ניתן לשמור את השרת הזה URL. נסה שוב';

  @override
  String get mobileCameraConfigureManually =>
      'מצלמה לא זמינה. הגדר את השרת URL באופן ידני.';

  @override
  String get mobileScanServerQr => 'סריקת קוד QR Server';

  @override
  String get mobileServerQrInstruction =>
      'מצלמתך תדגיש את הקוד QR המכיל את API URL המלא.';

  @override
  String get mobileCameraPermissionManual =>
      'מצלמה לא זמינה. בדוק את הרשאות המצלמה או להגדיר באופן ידני.';

  @override
  String get mobileCameraUnavailableDevice =>
      'סריקת מצלמה אינה זמינה במכשיר זה.';

  @override
  String get mobileConfigureManually => 'הגדרת ידנית';

  @override
  String get mobileScanServerQrAction => 'סורק QR קוד';

  @override
  String get mobileTrackingVehicleUnavailable =>
      'הרכב הזה אינו זמין או כבר לא מוקצה לחשבון שלך.';

  @override
  String get mobileClusterSafetyDescription =>
      'קבוצת כלי רכב קרובים. תצוגות צפופות מאוחדות באופן אוטומטי כדי לשמור על מפת התגובה.';

  @override
  String get mobileWaitingForVehicle => 'מחכה לרכב…';

  @override
  String get mobileLicenseTrackingBlocked => 'מעקב לא זמין: רישיון חסום';

  @override
  String get mobileServiceTrackingBlocked => 'עקוב לא זמין: שירות חסום';

  @override
  String get mobileNoTrackingDevice => 'אין מכשיר מעקב מיועד';

  @override
  String get mobileVehicleTracking => 'עקבות רכב';

  @override
  String get mobileLastGps => 'GPS אחרונה';

  @override
  String get mobileCurrentMonthTransactionsEmpty => 'אין עסקאות בחודש זה.';

  @override
  String get mobileViewAllHistory => 'צפו בכל ההיסטוריה';

  @override
  String get mobileTrackVehicle => 'רכבת רכבים';

  @override
  String get mobileGpsTimeUnavailable => 'GPS ש\"ח לא זמינים';

  @override
  String get mobileWaitingGps => 'GPS מקומות עבודה';

  @override
  String get mobileLiveConnectionConnected => 'חיבור חי חי חיבור חי';

  @override
  String get mobilePauseFollowVehicle => 'הפסקה אחרי רכב';

  @override
  String get mobileFollowVehicle => 'מעקב אחר הרכב';

  @override
  String get mobileVehicleNoLocation => 'לרכב זה אין עדיין מיקום תקין.';

  @override
  String get mobileLoadingVehicle => 'מכונית מטען…';

  @override
  String get mobileVehicleLoadRetry => 'אי אפשר להוריד את הרכב הזה. רטרי';

  @override
  String get mobileErrorSessionExpired => 'הפגישה שלך הסתיימה. נא לחתום שוב.';

  @override
  String get mobileErrorAccessDenied => 'אין לך גישה למידע זה.';

  @override
  String get mobileErrorUnavailable => 'מידע זה אינו זמין עוד.';

  @override
  String get mobileErrorTimeout => 'הבקשה הושלמה בזמן. אנא נסה שוב.';

  @override
  String get mobileErrorRateLimit => 'יותר מדי בקשות. אנא חכו רגע ונסו שוב.';

  @override
  String get mobileErrorServiceUnavailable =>
      'מידע זה אינו זמין באופן זמני. נא לנסות שוב מאוחר יותר.';

  @override
  String get mobileErrorConnection =>
      'אי אפשר להתחבר. בדוק את חיבור האינטרנט שלך ולנסות שוב.';

  @override
  String get mobileErrorSecureConnection =>
      'לא ניתן היה ליצור חיבור מאובטח. נא לנסות שוב מאוחר יותר.';

  @override
  String get mobileErrorCancelled => 'הבקשה בוטלה. אנא נסה שוב.';

  @override
  String get mobileErrorRequest => 'אי אפשר להשלים את הבקשה. אנא נסה שוב.';

  @override
  String get mobileErrorTimeZone =>
      'אי אפשר לזהות את אזור הזמן שלך. הפעל מחדש את האפליקציה ונסה שוב.';

  @override
  String get adminLogBilling => 'חיוב';

  @override
  String get adminAddDevice => 'הוסף מכשיר';

  @override
  String get mobileBlockedOnPage => 'חוסם בדף';

  @override
  String get mobileExpiringOnPage => 'תגיות:';

  @override
  String get validationAccountNameLetter => 'שם משפחה חייב להכיל לפחות אות אחת';

  @override
  String get validationAccountNameCharacters =>
      'שם המשתמש מכיל תווים בלתי חוקיים';

  @override
  String get validationAccountNameSpaces => 'שם לא יכול להכיל מרחקים רצופים';

  @override
  String get validationAccountUsernameLetter =>
      'שם המשתמש חייב להכיל לפחות אות אחת';

  @override
  String get validationAccountUsernameCharacters =>
      'שם משתמש מכיל תווים לא חוקיים';

  @override
  String get validationAccountAddressText => 'כתובת מכילה טקסט לא חוקי';

  @override
  String get validationAccountPostal => 'הזן קוד דואר תקף';

  @override
  String get mobileCreateDriverError => 'לא מצליחים ליצור נהג.';

  @override
  String get mobileCreateSubuserError => 'לא ניתן ליצור משתמש תת.';

  @override
  String get mobileLabelErrorRetry => 'ניסיון חוזר';

  @override
  String get mobileLabelLoadMore => 'Load More';

  @override
  String get mobileLabelDateEnd => 'תאריך סוף';

  @override
  String get mobileLabelValidationScopeRequired => 'בחר לפחות one רכב';

  @override
  String get mobileLabelFilterAlertSeverity => 'סרביות';

  @override
  String get mobileLabelFilterAlertAckAcknowledged => 'מוכר';

  @override
  String get mobileLabelFilterLogsCategory => 'קטגוריה';

  @override
  String get mobileLabelFilterSensorSensor => 'סנטור';

  @override
  String get mobileLabelCatalogDetailsTitle => 'פרטי רכב';

  @override
  String get mobileLabelCatalogOverspeedTitle => 'חריגה מהמהירות';

  @override
  String get mobileLabelCatalogGeofenceTitle => 'גיאופנס';

  @override
  String get mobileLabelCatalogSensorTitle => 'סנטור';

  @override
  String get mobileLabelKpiEngineHours => 'שעות מנוע';

  @override
  String get mobileLabelKpiCritical => 'ביקורת';

  @override
  String get mobileLabelKpiAcknowledged => 'מוכר';

  @override
  String get mobileLabelDetailCopied => 'עותק';

  @override
  String get mobileLabelDetailCopy => 'העתקה';

  @override
  String get mobileConfigureSensor => 'הגדרת חיישן';

  @override
  String get mobileCommandType => 'סוג הפיקוד';

  @override
  String get mobileCommandFields => 'החלפת מחזיקי המקומות של פקודות לפני שליחת';

  @override
  String get backendDiskPool => 'דיסק פול Backend';

  @override
  String get listenerDiskPool => 'שומע דיסק פול';

  @override
  String get diskPoolData => 'דיסק פול נתונים';

  @override
  String get poolUnavailable => 'מחשבון לא זמין';

  @override
  String get poolPending => 'רשומות ממתינות לעיבוד';

  @override
  String get jobVehicleId => 'תעודת זהות רכב';

  @override
  String get jobDistance => 'מרחק';

  @override
  String get jobMoving => 'בנסיעה';

  @override
  String get jobTrips => 'נסיעות';

  @override
  String get jobStatus => 'סטטוס';

  @override
  String get jobVehicle => 'רכב';

  @override
  String get jobVelocity => 'מהירות';

  @override
  String get jobEngine => 'מנוע';

  @override
  String get jobIdle => 'מנוע בסרק';

  @override
  String get jobStopped => 'עצירה';

  @override
  String get jobAlerts => 'התראות';

  @override
  String get jobType => 'סוג';

  @override
  String get jobTop => 'מהירות מקסימלית';

  @override
  String get jobAverage => 'מהירות ממוצעת';

  @override
  String get jobStart => 'התחל';

  @override
  String get jobEnd => 'סוף';

  @override
  String get jobLocation => 'מיקום';

  @override
  String get jobDriver => 'נהג';

  @override
  String get jobTimestamp => 'תאריך ושעת';

  @override
  String get jobCreateError => 'לא ניתן היה ליצור דוח.';

  @override
  String get jobSeeSaved => 'צפו בדוחות ששמרו';

  @override
  String get jobSpeedLimit => 'גבול מהירות';

  @override
  String get jobUnavailable => 'הבחירה כבר לא זמינה.';

  @override
  String get mobileAcknowledgement => 'הכרה';

  @override
  String get fleetAllLabel => 'הכול';

  @override
  String get fleetTimeline => 'תאריך';

  @override
  String get homeVersion => 'גרסה';

  @override
  String get jobEmptyPlan => 'אין תשלום בתקופה זו';

  @override
  String get jobEventTime => 'זמן האירוע';

  @override
  String get jobLast => 'עדכון אחרון';

  @override
  String get jobGaps => 'דיווח על חסרונות';

  @override
  String get jobIgnition => 'הצתה';

  @override
  String get jobPacketType => 'סוג חבילה';

  @override
  String get jobNotes => 'הערות';

  @override
  String get jobLocalTime => 'זמן המוצג במכשיר בזמן מקומי';

  @override
  String get jobZone => 'אזור זמן';

  @override
  String get jobYes => 'כן';

  @override
  String get jobNo => 'לא';

  @override
  String get jobLoadError => 'לא ניתן היה להעלות את הדוח.';

  @override
  String get mapFloat => 'מפת פתוחה של פלוארטים';

  @override
  String get mapFloatError =>
      'לא ניתן לפתוח את המפה הפלוארית. בדוק את הרשאת התמונה בתמונה עבור OpenVTS בהגדרות Android.';

  @override
  String get cameraLive => 'וידאו בשידור חי';

  @override
  String get cameraLiveBadge => 'שידור חי';

  @override
  String get cameraOffline =>
      'תגית: DASH CAM OFFLINE. חיבור מחדש כדי להציג סרטוני וידאו חיים או רשומים.';

  @override
  String get cameraReplayFailed =>
      'לא הצלחתי להוריד את הקלטה. בדוק את החיבור ונסה שוב.';

  @override
  String get cameraMute => 'השתקה';

  @override
  String get cameraUnmute => 'ביטול השתקה';

  @override
  String get cameraVolume => 'עוצמת הקול בסרטון';

  @override
  String get cameraTalk => 'שיחה עם הנהג';

  @override
  String get cameraStopTalk => 'כיבוי המיקרופון';

  @override
  String get cameraMicPermission =>
      'מאפשר גישה למיקרופון בהגדרות כדי לדבר עם הנהג.';

  @override
  String get cameraTalkFailed => 'Intercom לא זמין. מורידים את המיקרופון.';

  @override
  String get cameraResize => 'גרירה לשינוי הגודל';

  @override
  String get cameraMove => 'גרירה להזזת הסרטון';

  @override
  String get cameraSpeed => 'מהירות הפעלה';

  @override
  String get cameraReconnect => 'מחדש להתחבר…';

  @override
  String get cameraChannel => 'ערוץ';

  @override
  String get cameraAddWindow => 'פתיחת ערוץ בחלון חדש';

  @override
  String get cameraFloat => 'פתיחת סרטון במצב תמונה בתוך תמונה';

  @override
  String get cameraFloatError =>
      'אי אפשר לפתוח וידאו זורם. בדוק את הרשאת התמונה בתמונה עבור OpenVTS בהגדרות Android.';

  @override
  String get cameraShowWindow => 'להביא חלון לפניה';

  @override
  String cameraWindowLimit(int count) {
    return 'ניתן לפתוח עד $count חלונות וידאו בבת אחת. סגור חלון כדי לפתוח ערוץ נוסף.';
  }

  @override
  String get cameraWait => 'חיבור למצלמה…';

  @override
  String get cameraRecordingWait => 'להורדה של הקלטות…';

  @override
  String get cameraNoFrames => 'אין וידאו מהצילום. בדקו את החיבור והחזרה.';

  @override
  String get cameraPaused => 'הסרטון הפסיק בזמן שהאפליקציה הייתה ברקע.';

  @override
  String get cameraFailed =>
      'וידאו חי אינו זמין. בדוק את המצלמה ואת הגישה שלך.';

  @override
  String get cameraReplay => 'צפייה בהקלטה';

  @override
  String get cameraRange => 'בחר הפסקה של עד 24 שעות.';

  @override
  String get cameraNoVideo =>
      'אין קלטות עבור הזמן הזה ואיכות. נסה זמן או איכות אחרת.';

  @override
  String get cameraBusy =>
      'מצלמה עסוקה או לא מקוונת. סגור חלונות אחרים לחיות או לשחק מחדש ולנסות שוב.';

  @override
  String get cameraReplayEnd => 'סוף ההקלטה שנבחרה';

  @override
  String get cameraPlay => 'הפעלת סרטון';

  @override
  String get cameraExpand => 'מסך מלא';

  @override
  String get cameraShrink => 'יציאה ממסך מלא';

  @override
  String get cameraQuality => 'איכות ההקלטה';

  @override
  String get cameraOptimized => 'אופטימיזציה';

  @override
  String get mapReplayLabel => 'צפייה חוזרת';

  @override
  String get mapEventsLabel => 'אירועים';
}
