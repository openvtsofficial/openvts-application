// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get networkOffline => 'بدون اتصال به اینترنت';

  @override
  String get shareTrackAction => 'اشتراک‌گذاری';

  @override
  String get shareTrackFailure => 'نمی توانم این لینک را به اشتراک بگذارم.';

  @override
  String get fleetRunningFor => 'دویدن برای';

  @override
  String get fleetStoppedFor => 'متوقف شد برای';

  @override
  String get fleetHistoryChooseDay =>
      'یک روز را انتخاب کنید تا مسیر، ایستگاه ها و زمان را ببینید.';

  @override
  String get fleetHistorySelectDate => 'انتخاب تاریخ';

  @override
  String get fleetHistoryEmptyDay => 'تاریخ برای امروز نیست.';

  @override
  String get fleetHistoryRouteSaved => 'راه نجات یافت';

  @override
  String get fleetHistoryOptions => 'تاریخ انتخاب';

  @override
  String get fleetHistoryFilters => 'متوقف کردن و بیش از حد سرعت';

  @override
  String get fleetHistorySaveRoute => 'ذخیره as مسیر';

  @override
  String get fleetHistoryExports => 'تاریخ کامل صادرات';

  @override
  String get fleetHistoryExportRequestFailed =>
      'نمی توان درخواست صادرات را تکمیل کرد. سعی کنید دوباره';

  @override
  String get fleetHistoryCancelExport => 'حذف صادرات';

  @override
  String get fleetHistoryDownload => 'دانلود';

  @override
  String get fleetHistoryRows => 'ردیف‌ها';

  @override
  String get fleetHistorySaveFailed => 'نمی توان راه را نجات داد.';

  @override
  String get fleetHistoryExportFailed => 'نمی توان تاریخ را صادر کرد.';

  @override
  String get fleetHistoryStartPoint => 'نقطه شروع';

  @override
  String get fleetHistoryEndPoint => 'پایان نقطه';

  @override
  String get fleetHistoryMinimum => 'حداقل ایستگاه (min)';

  @override
  String get fleetHistoryData => 'داده ها';

  @override
  String get fleetHistoryProvisional => 'موقتی';

  @override
  String get fleetHistoryEstimated => 'ارزیابی';

  @override
  String get fleetHistoryAverage => 'Avg سرعت';

  @override
  String get fleetHistoryMaximum => 'Max سرعت';

  @override
  String get fleetHistoryDurations => 'طولانی';

  @override
  String get fleetHistoryMinStop => 'من ایستاده ام';

  @override
  String get fleetVehicleDetails => 'جزئیات خودرو';

  @override
  String get fleetSpeed => 'سرعت';

  @override
  String get fleetFrom => 'از';

  @override
  String get fleetTo => 'تا';

  @override
  String get fleetEventDetails => 'جزئیات رویداد';

  @override
  String get jobR01 => 'فعالیت و استفاده از خودرو';

  @override
  String get jobR02 => 'گزارش Trip';

  @override
  String get jobR03 => 'گزارش Landmark';

  @override
  String get jobR04 => 'گزارش های سریع';

  @override
  String get jobR05 => 'گزارش Timeline';

  @override
  String get jobR06 => 'گزارش سینسر';

  @override
  String get jobR07 => 'گزارش هشدار';

  @override
  String get jobR08 => 'گزارش های Logs';

  @override
  String get jobR09 => 'GPS کیفیت و کیفیت';

  @override
  String get jobR10 => 'رفتار راننده و امنیت';

  @override
  String get jobR11 => 'گزارش فعالیت کاربران';

  @override
  String get jobR12 => 'گزارش های پیش بینی شده vs گزارش های فعلی';

  @override
  String get jobR13 => 'مجموعه ای از افق های اجرایی';

  @override
  String get jobSaved => 'گزارش های نجات یافته';

  @override
  String get jobAvailable => 'گزارش های موجود';

  @override
  String get jobNoSaved => 'هنوز گزارش های نجات یافته نشده';

  @override
  String get jobQueued => 'چوب';

  @override
  String get jobRunning => 'تولید';

  @override
  String get jobCancelling => 'لغو کردن';

  @override
  String get jobCancelled => 'لغو شد';

  @override
  String get jobFailed => 'ناموفق';

  @override
  String get jobComplete => 'تکمیل شد';

  @override
  String get jobDaily => 'پنجره ی روزمره';

  @override
  String get jobAdvanced => 'گزارش تنظیمات';

  @override
  String get jobMine => 'فعالیت من';

  @override
  String get jobEveryone => 'تمامی کاربران مجاز';

  @override
  String get jobPlaces => 'جغرافیایی ها و مکان های';

  @override
  String get jobRadius => 'POI ریشه (m)';

  @override
  String get jobSensor => 'حسگرها';

  @override
  String get jobMin => 'حداقل';

  @override
  String get jobMax => 'حداکثر';

  @override
  String get jobGap => 'گزارش های مربوط به عدم اطلاع رسانی (min)';

  @override
  String get jobDelay => 'زمان (min)';

  @override
  String get jobQuiet => 'هیچ اطلاعاتی (H)';

  @override
  String get jobJump => 'وضعیت فرودگاه (km/h)';

  @override
  String get jobDrift => 'GPS تاسیسات (m)';

  @override
  String get jobReview => 'بررسی انتخاب، تاریخ و محدودیت ها.';

  @override
  String get jobNarrow =>
      'جستجو را به صورت کامل برای مشاهده بیشتر بازی ها باز کنید.';

  @override
  String get jobJourney => 'نگاهی به سفر';

  @override
  String get jobRoute => 'سفر';

  @override
  String get jobDelete => 'این گزارش ذخیره شده را حذف کنید؟';

  @override
  String get jobCancel => 'حذف گزارش نسل';

  @override
  String get jobCheck => 'بررسی گزارش های ذخیره شده قبل از ایجاد دوباره.';

  @override
  String get jobFull => 'گزارش کامل صادرات';

  @override
  String get jobResults => 'نتایج';

  @override
  String get jobRecords => 'رکورد';

  @override
  String get jobSpeed => 'سرعت محدود (km/h)';

  @override
  String get jobDeviceTime => 'دستگاه های منطقه زمان';

  @override
  String get jobPrevious => 'صفحه قبلی';

  @override
  String get jobNext => 'صفحه بعدی';

  @override
  String get jobActive =>
      'ایجاد در زمینه. شما می توانید از گزارش های ذخیره شده برگردید.';

  @override
  String get fleetHourUnit => 'h';

  @override
  String get fleetSecondUnit => 's';

  @override
  String get fleetList => 'فهرست';

  @override
  String get fleetIdle => 'درجا کار می‌کند';

  @override
  String get fleetNoData => 'اطلاعاتی نیست';

  @override
  String get fleetSearch => 'جستجو نام یا پلتفرم';

  @override
  String get fleetRestricted => 'محدودیت';

  @override
  String get fleetNotReported => 'هنوز به روز رسانی نیست';

  @override
  String get fleetSpeedUnit => 'km/h';

  @override
  String get fleetDistanceToday => 'فاصله امروز';

  @override
  String get fleetEngineOn => 'سوئیچ باز';

  @override
  String get fleetEngineOff => 'سوئیچ بسته';

  @override
  String get fleetUpdated => 'آخرین update';

  @override
  String get fleetAllApps => 'همه ی Apps';

  @override
  String get fleetOpenMap => 'نقشه باز';

  @override
  String get fleetResetFilters => 'فیلترهای روشن';

  @override
  String get date => 'تاریخ';

  @override
  String get time => 'زمان';

  @override
  String get direction => 'راهنمای';

  @override
  String get units => 'واحدها';

  @override
  String get appTitle => 'OpenVTS';

  @override
  String get settings => 'تنظیمات';

  @override
  String get localization => 'بومی‌سازی';

  @override
  String get language => 'زبان';

  @override
  String get theme => 'پوسته';

  @override
  String get dateFormat => 'قالب تاریخ';

  @override
  String get timeFormat => 'قالب زمان';

  @override
  String get timezone => 'منطقه زمانی';

  @override
  String get use24Hour => '24 ساعت زمان';

  @override
  String get save => 'ذخیره';

  @override
  String get cancel => 'لغو';

  @override
  String get edit => 'ویرایش';

  @override
  String get search => 'جستجو';

  @override
  String get delete => 'حذف';

  @override
  String get reset => 'بازنشانی';

  @override
  String get close => 'بستن';

  @override
  String get back => 'بازگشت';

  @override
  String get next => 'بعدی';

  @override
  String get prev => 'قبلی';

  @override
  String get loading => 'در حال بارگیری…';

  @override
  String get error => 'خطا';

  @override
  String get success => 'موفقیت';

  @override
  String get warning => 'هشدار';

  @override
  String get light => 'روشن';

  @override
  String get dark => 'تیره';

  @override
  String get system => 'مطابق سیستم';

  @override
  String get en => 'انگلیسی';

  @override
  String get hi => 'هندی';

  @override
  String get ar => 'عربی';

  @override
  String get es => 'اسپانیایی';

  @override
  String get fr => 'فرانسوی';

  @override
  String get pt => 'پرتغال';

  @override
  String get profile => 'پروفایل';

  @override
  String get logout => 'خروج';

  @override
  String get login => 'ورود';

  @override
  String get register => 'ثبت‌نام';

  @override
  String get administrators => 'مدیران';

  @override
  String get payments => 'پرداخت';

  @override
  String get support => 'پشتیبانی';

  @override
  String get tickets => 'بلیط ها';

  @override
  String get home => 'خانه';

  @override
  String get dashboard => 'داشبورد';

  @override
  String get keepEditing => 'ادامه ارسال';

  @override
  String get discardChanges => 'حذف تغییرات';

  @override
  String get unsavedChanges => 'تغییرات ناپذیر';

  @override
  String get refresh => 'تازه‌سازی';

  @override
  String get selectLanguage => 'انتخاب زبان';

  @override
  String get selectTheme => 'انتخاب موضوع';

  @override
  String get selectDateFormat => 'قالب تاریخ را انتخاب کنید';

  @override
  String get selectTimeFormat => 'انتخاب فرم زمان';

  @override
  String get selectTimezone => 'منطقه زمانی را انتخاب کنید';

  @override
  String previewDate(String date) {
    return 'پیش بینی : $date';
  }

  @override
  String previewTime(String time) {
    return 'پیش بینی : $time';
  }

  @override
  String get settingsUpdated => 'تنظیمات به روز رسانی';

  @override
  String get profileUpdated => 'پروفایل به‌روزرسانی شد.';

  @override
  String get localizationUpdated => 'تنظیمات مکان سازی به روز رسانی';

  @override
  String get failedToUpdate => 'به روز رسانی نرسید. لطفاً دوباره امتحان کنید.';

  @override
  String get noData => 'داده‌ای موجود نیست';

  @override
  String get retry => 'تلاش مجدد';

  @override
  String get confirmDiscard => 'تغییر های غیر قابل توجه را حذف کنید؟';

  @override
  String confirmDiscardMessage(String tab) {
    return '$tab نفر از ناشران غیرقانونی. حذف این تغییرات را از دست خواهد داد.';
  }

  @override
  String get reportsTitle => 'گزارش‌ها';

  @override
  String get reportsSearchHint => 'گزارش های جستجو…';

  @override
  String reportsNoResultsFor(Object query) {
    return 'هیچ گزارشی برای \"$query\" پیدا نشد';
  }

  @override
  String get reportsGenerate => 'گزارش تولید';

  @override
  String get reportsGenerating => 'تولید…';

  @override
  String get reportsReset => 'بازنشانی';

  @override
  String get reportsNoResults =>
      'هیچ نتایجی برای فیلتر های انتخاب شده پیدا نشد.';

  @override
  String get reportsScopeAll => 'همه وسایل نقلیه';

  @override
  String get reportsScopeSingle => 'ماشین واحد';

  @override
  String get reportsScopeMultiple => 'انواع مختلف خودروها';

  @override
  String get reportsScopeGroup => 'گروه';

  @override
  String get reportsScopeSelectVehicle => 'انتخاب خودرو';

  @override
  String get reportsScopeSelectVehicles => 'انتخاب خودرو';

  @override
  String get reportsScopeSelectGroup => 'انتخاب گروه';

  @override
  String get reportsScopeSearchHint => 'جستجو با نام، صفحه یا IMEI…';

  @override
  String get reportsScopeDone => 'انجام شد';

  @override
  String reportsScopeNVehiclesSelected(Object count) {
    return '$count خودرو انتخاب شده';
  }

  @override
  String get reportsDateFrom => 'شروع';

  @override
  String get reportsDateTo => 'پایان';

  @override
  String get adminRole => 'admin';

  @override
  String get users => 'کاربران';

  @override
  String get vehicles => 'خودروها';

  @override
  String get drivers => 'رانندگان';

  @override
  String get team => 'تیم';

  @override
  String get inventory => 'موجودی';

  @override
  String get map => 'نقشه';

  @override
  String get transactions => 'معاملات';

  @override
  String get calendar => 'تقویم';

  @override
  String get logs => 'گزارش‌های سیستم';

  @override
  String get plans => 'برنامه ها';

  @override
  String get roles => 'نقش ها';

  @override
  String get smtp => 'SMTP';

  @override
  String get settingsDescription => 'مدیریت پروفایل، مکان و SMTP تنظیمات.';

  @override
  String get localizationDescription =>
      'زبان، تاریخ/ زمان، واحد ها و تمرکز نقشه پیش فرض.';

  @override
  String get whiteLabel => 'وایت لیبل';

  @override
  String get saveChanges => 'ذخیره تغییرات';

  @override
  String get textDirection => 'جهت متن';

  @override
  String get languageAndDirection => 'زبان و هدایت';

  @override
  String get languageAndDirectionSubtitle => 'زبان رابط و راهنمای متن';

  @override
  String get dateAndTime => 'تاریخ & زمان';

  @override
  String get dateAndTimeSubtitle => 'تاریخ، سبک زمان و منطقه وقت';

  @override
  String get unitsAndTheme => 'واحد ها و موضوعات';

  @override
  String get unitsAndThemeSubtitle => 'دستگاه های دور و ظاهر برنامه';

  @override
  String get defaultMapFocus => 'نقشه متمرکز';

  @override
  String get defaultMapFocusSubtitle => 'مرکز نقشه و سطح زوم';

  @override
  String get couldNotLoadLocalization => 'نمی توان به محل کارکردی رسید.';

  @override
  String get localizationSaved => 'مکان های نجات یافته';

  @override
  String get quickPresets => 'پیش بینی های سریع';

  @override
  String get settingsHeaderSubtitle =>
      'پروفایل، برند، پست، مکان گذاری و ترجیحات پلتفرم.';

  @override
  String get localizationPreview => 'مکان های پیش بینی';

  @override
  String get latitude => 'عرض جغرافیایی';

  @override
  String get longitude => 'طول جغرافیایی';

  @override
  String get mapZoom => 'نقشه Zoom';

  @override
  String get mapCenter => 'مرکز نقشه';

  @override
  String get kilometers => 'کیلومترها';

  @override
  String get miles => 'مایل';

  @override
  String get latitudeRequired => 'لاتین نیاز دارد.';

  @override
  String get validLatitude => 'در یک لاتینیت قابل اجرا وارد شوید.';

  @override
  String get latitudeRange => 'عرض جغرافیایی باید بین -90 و 90. باشد';

  @override
  String get longitudeRequired => 'طولانی بودن لازم است.';

  @override
  String get validLongitude => 'یک لون مناسب را وارد کنید.';

  @override
  String get longitudeRange => 'طول جغرافیایی باید بین -180 و 180. باشد';

  @override
  String get mapZoomRequired => 'Zoom Map لازم است.';

  @override
  String get validMapZoom => 'یک سطح Zoom مناسب را وارد کنید.';

  @override
  String get mapZoomRange => 'زوم نقشه باید بین 1 و 22 باشد.';

  @override
  String get unsupportedLanguageFallback =>
      'زبان ذخیره شده در برنامه قابل دسترسی نیست. یک زبان پشتیبانی شده را انتخاب کنید؛ انگلیسی در حال حاضر استفاده می شود.';

  @override
  String homeWorkspace(Object role) {
    return '$role کارآفرینی';
  }

  @override
  String get homeAccessUnavailable =>
      'امکان دسترسی به فضای کار را نمی توان تجدید کرد. دانلود بازی Retry';

  @override
  String get homeCopyright => '© 2026 Open VTS تمام حقوق محفوظ است.';

  @override
  String get lightMode => 'روشنی مد';

  @override
  String get darkMode => 'مد تاریک';

  @override
  String get landmarksStudio => 'طراحی Studio Landmarks';

  @override
  String get trackLinks => 'مسیر چپ';

  @override
  String get messages => 'پیام های';

  @override
  String get accounts => 'حسابداری';

  @override
  String get notifications => 'اعلان‌ها';

  @override
  String get operations => 'عملیات';

  @override
  String get server => 'سرور';

  @override
  String get trips => 'سفرها';

  @override
  String get documents => 'اسناد';

  @override
  String get userRole => 'کاربر';

  @override
  String get subuserRole => 'زیر استفاده';

  @override
  String get driverRole => 'راننده';

  @override
  String get superadminRole => 'سوپرمن';

  @override
  String get demoReadOnly => 'دانلود کتاب Read-Only';

  @override
  String get security => 'امنیت';

  @override
  String get routeBuilderCreate => 'ایجاد مسیر';

  @override
  String get routeBuilderEdit => 'ویرایش مسیر';

  @override
  String get routeBuilderName => 'مسیر نام';

  @override
  String get routeBuilderNameHint => 'به عنوان مثال، تحویل صبحانه';

  @override
  String get routeBuilderNameError => 'نام مسیر را با حداقل 2 شخصیت وارد کنید.';

  @override
  String get routeBuilderStops => 'ایستگاه';

  @override
  String get routeBuilderAddStop => 'اضافه کردن Stop';

  @override
  String get routeBuilderEditStop => 'Edit Stop';

  @override
  String get routeBuilderStopName => 'نام متوقف';

  @override
  String get routeBuilderStopNameError =>
      'نام را بین 1 تا 160 شخصیت وارد کنید.';

  @override
  String get routeBuilderAddress => 'آدرس (optional)';

  @override
  String get routeBuilderCoordinates => 'هماهنگی ها';

  @override
  String get routeBuilderLatitude => 'عرض جغرافیایی';

  @override
  String get routeBuilderLongitude => 'طول جغرافیایی';

  @override
  String get routeBuilderCoordinateError =>
      'یک لاریتیک معتبر (−90 تا 90) و لاریتیک (−180 تا 180) را وارد کنید.';

  @override
  String get routeBuilderMap => 'انتخاب نقشه';

  @override
  String get routeBuilderMapHint =>
      'روی نقشه کلیک کنید تا مکان ایستادگی را انتخاب کنید.';

  @override
  String get routeBuilderUseLocation => 'استفاده از مکان';

  @override
  String get routeBuilderPoi => 'نقطه علاقه';

  @override
  String get routeBuilderGeofence => 'ژئوفنس';

  @override
  String get routeBuilderLandmarkSearch => 'جستجو برای ثبت نام های ذخیره شده';

  @override
  String get routeBuilderNoLandmarks =>
      'هیچ نقطه ای با هماهنگی های معتبر متفق نیست.';

  @override
  String get routeBuilderLandmarkError =>
      'نمی توان از نشانه های ذخیره شده استفاده کرد. لطفاً دوباره امتحان کنید.';

  @override
  String get routeBuilderStopLimit =>
      'یک مسیر می تواند تا 100 ایستگاه، از جمله ایستگاه بازگشت را شامل شود.';

  @override
  String get routeBuilderMinimumStops => 'حداقل دو مرحله مختلف را اضافه کنید.';

  @override
  String get routeBuilderRoundTrip => 'بازگشت به آغاز';

  @override
  String get routeBuilderRoundTripHint =>
      'نقطه شروع را به عنوان مقصد نهایی اضافه کنید.';

  @override
  String get routeBuilderOptimize => 'Optimize Order را انتخاب کنید';

  @override
  String get routeBuilderOptimizeHint =>
      'Reorders با استفاده از فاصله جغرافیایی متوقف می شود و شروع و مقصد شما را حفظ می کند. فاصله جاده به صورت جداگانه محاسبه می شود.';

  @override
  String get routeBuilderRoadPath => 'پیش بینی مسیر راه';

  @override
  String get routeBuilderRouting => 'محاسبه مسیر رانندگی…';

  @override
  String get routeBuilderRoutingError =>
      'هیچ مسیر رانندگی در دسترس نیست. مکان های متوقف یا اتصال خود را بررسی کنید و سپس دوباره سعی کنید.';

  @override
  String get routeBuilderReady => 'راهبرد رانندگی آماده';

  @override
  String get routeBuilderChanged =>
      'متوقف تغییر کرد. پیش بینی مسیر رانندگی جدید قبل از صرفه جویی.';

  @override
  String get routeBuilderSaveError =>
      'نمی توان راه را نجات داد. لطفاً دوباره امتحان کنید.';

  @override
  String get routeBuilderAccessDenied =>
      'شما اجازه ایجاد یا تغییر مسیر ندارید.';

  @override
  String get routeBuilderOrigin => 'شروع';

  @override
  String get routeBuilderDestination => 'مقصد';

  @override
  String get routeBuilderWaypoint => 'توقف';

  @override
  String get routeBuilderShapePoint => 'شکل مسیر';

  @override
  String get routeBuilderMoveUp => 'قبل از حرکت';

  @override
  String get routeBuilderMoveDown => 'بعداً حرکت کنید';

  @override
  String get routeBuilderRemove => 'حذف کردن استراحت';

  @override
  String get routeBuilderNoStops =>
      'اضافه کردن نقطه شروع و مقصد خود را، سپس هر ایستگاه در طول راه.';

  @override
  String get routeBuilderSavedGeometry => 'راه نجات یافت';

  @override
  String get routeBuilderEditingLoadError =>
      'نمی توانیم مسیر کامل را به کار ببریم. بروید و دوباره سعی کنید.';

  @override
  String get routeBuilderDiscardTitle => 'تغییر مسیر را حذف کنید؟';

  @override
  String get routeBuilderDiscardMessage =>
      'تغییرات مسیر شما که هنوز نگهداری نشده اند، از دست خواهد گرفت.';

  @override
  String get routeBuilderDiscard => 'فرار';

  @override
  String get routeBuilderKeepEditing => 'ادامه ارسال';

  @override
  String get routeBuilderClose => 'بستن';

  @override
  String get routeBuilderRetry => 'دوباره امتحان کنید';

  @override
  String get routeBuilderMapAttribution =>
      '© OpenStreetMap معاونان · راه اندازی: OSRM';

  @override
  String get routeBuilderRouteDetails => 'جزئیات مسیر';

  @override
  String get routeBuilderMinutes => 'من';

  @override
  String get routeBuilderDistanceUnit => 'km';

  @override
  String get routeBuilderChooseSource => 'یک ایستگاه از';

  @override
  String get routeBuilderLandmarksPermission =>
      'برای ذخیره کردن نشانه ها نیاز به اجازه نشانه ها است.';

  @override
  String get routeBuilderShapeHint =>
      'نقاط شکل هدایت مسیر جاده. این ها توقف های تحویل نیستند. بهینه سازی نقطه های شکل را حذف می کند.';

  @override
  String get routeBuilderGeofenceHint =>
      'استفاده از مرکز جغرافیایی. مطمئن شوید که از طریق جاده قابل دسترسی است.';

  @override
  String selectField(Object field) {
    return 'انتخاب $field';
  }

  @override
  String searchField(Object field) {
    return 'جستجو $field';
  }

  @override
  String noMatchingField(Object field) {
    return 'ناتوان $field';
  }

  @override
  String fieldRequired(Object field) {
    return '$field الزامی است';
  }

  @override
  String get clearSelection => 'پاک کردن';

  @override
  String get clearSearch => 'پاک کردن جستجو';

  @override
  String get noResults => 'نتیجه‌ای یافت نشد';

  @override
  String get select => 'انتخاب';

  @override
  String get unableToLoad => 'نمی توان بارگیری کرد';

  @override
  String get mobileApiToken => 'API تیتر';

  @override
  String get mobileTokenOnce =>
      'این تکیه فقط یک بار نشان داده می شود. آن را به صورت امن ذخیره کنید. هر کسی که از آن استفاده کند می تواند به API مجوز انتخاب شده دسترسی داشته باشد.';

  @override
  String get mobileSaveRecovery => 'دانلود کد های بازسازی خود را';

  @override
  String get mobileRecoveryHelp =>
      'هر کد یک بار کار می کند اگر شما تصدیق کننده خود را از دست دهید. آنها کد های قبل از بازسازی را جایگزین می کنند. آنها را در یک مکان امن نگه دارید.';

  @override
  String get mobileCopiedSecurely => 'کپی شد. این را به صورت امن ذخیره کنید.';

  @override
  String get mobileSavedSecurely => 'این را به صورت امن حفظ کردم';

  @override
  String get mobileDone => 'انجام شد';

  @override
  String get mobileRevokeTokenQuestion => 'API تیتر را حذف کنید';

  @override
  String mobileTokenStops(Object name) {
    return '$name به زودی کار را متوقف خواهد کرد.';
  }

  @override
  String get mobileRevoke => 'بازداشت';

  @override
  String get mobileMfa => 'شناسایی چند عامل';

  @override
  String get mobileMfaOn => 'MFA در حال حاضر';

  @override
  String get mobileMfaOff => 'MFA حذف شده';

  @override
  String get mobileMfaHelp => 'از ورود خود با برنامه شناسایی خود محافظت کنید.';

  @override
  String get mobileSecuritySessions =>
      'تغییرات امنیتی، جلسات دیگر را ثبت می کنند و API تیک وجود دارد را غیرفعال می سازند.';

  @override
  String mobileAddedDate(Object date) {
    return 'اضافه شده $date';
  }

  @override
  String get mobileRemoveAuthenticator => 'حذف آگاه کننده';

  @override
  String get mobileAddAuthenticator => 'اضافه کردن Authenticator';

  @override
  String get mobileSetupMfa => 'ساخت MFA';

  @override
  String mobileRecoveryRemaining(Object count) {
    return '$count کد بازسازی نامناسب';
  }

  @override
  String get mobileReplaceRecovery => 'تغییر کد های بازسازی';

  @override
  String get mobileTurnOffMfa => 'MFA را حذف کنید';

  @override
  String get mobileApiAccess => 'API دسترسی';

  @override
  String get mobileApiHelp =>
      'ایجاد اعتبارات برای ادغام با اجازه های حساب شما.';

  @override
  String get mobileReadWrite => 'خواندن و نوشتن';

  @override
  String get mobileReadOnly => 'فقط بخوانید';

  @override
  String get mobileExpires => 'پایان';

  @override
  String get mobileInactive => 'غیرفعال';

  @override
  String get mobileRevokeToken => 'حذف تیکن';

  @override
  String get mobileCreateToken => 'API تیتر';

  @override
  String get mobileDeleteAccount => 'حسابداری را حذف کنید';

  @override
  String get mobileDeleteWorkspaceHelp =>
      'حذف حساب و دسترسی به فضای کار خود، از جمله کاربران ثانویه. تمام جلسات پایان می یابد. این کار را نمی توان در برنامه حذف کرد.';

  @override
  String get mobileDeleteSelfHelp =>
      'حساب خود را حذف کنید و جلسات آن را پایان دهید. این کار را نمی توان در برنامه حذف کرد.';

  @override
  String get mobileDeleteMyAccount => 'حذف حساب من';

  @override
  String get mobilePasswordOnly =>
      'در آینده، تنها رمز عبور شما نیاز خواهد داشت.';

  @override
  String get mobileRecoveryReplaced =>
      'کد های قبل از شما کار را متوقف خواهد کرد.';

  @override
  String get mobileTokenName => 'نام Token';

  @override
  String get mobileAuthenticatorName => 'نام آگاه کننده';

  @override
  String get mobileEnterName => 'نام را وارد کنید.';

  @override
  String get mobileAccess => 'دسترسی';

  @override
  String get mobileExpiresAfter => 'پایان بعد از';

  @override
  String mobileDays(Object count) {
    return '$count روز';
  }

  @override
  String get mobileCurrentPassword => 'کلمه ی فعلی Password';

  @override
  String get mobileEnterPassword => 'رمز عبور خود را وارد کنید.';

  @override
  String get mobileAuthenticatorOrRecovery => 'رمز تحویل یا کد تحویل';

  @override
  String get mobileEnterVerification => 'کد تصدیق خود را وارد کنید.';

  @override
  String get mobileDeleteConfirmation =>
      'من می دانم که حساب و دسترسی به فضای کار من حذف خواهد شد.';

  @override
  String get mobileContinue => 'ادامه';

  @override
  String get mobileSixDigits => 'هر ۶ رقم را وارد کنید.';

  @override
  String get mobileConnectAuthenticator => 'اتصال به آگاه کننده خود';

  @override
  String get mobileScanQrHelp =>
      'کد QR را با دستگاه دیگری اسکن کنید یا کلید راه‌اندازی را در برنامه احراز هویت خود کپی کنید. فرصت راه‌اندازی پس از ۱۰ دقیقه به پایان می‌رسد.';

  @override
  String get mobileCopySetup => 'کلید کپی را انتخاب کنید';

  @override
  String get mobileNewAuthenticatorCode => 'کد جدید آگاه کننده';

  @override
  String get mobileVerifying => 'بررسی…';

  @override
  String get mobileConfirm => 'تأیید';

  @override
  String get mobileVerifySignIn => 'تأیید ورود';

  @override
  String get mobileUnusedRecovery =>
      'یکی از کد های بازسازی نامحدود خود را وارد کنید.';

  @override
  String get mobileAuthenticatorInstructions =>
      'کد شش عددی را از برنامه تصدیق کننده خود وارد کنید.';

  @override
  String get mobileRecoveryCode => 'کد بازیابی';

  @override
  String get mobileAuthenticatorCode => 'کد برنامه احراز هویت';

  @override
  String get mobileCompleteRecovery => 'یک کد کامل بازسازی را وارد کنید.';

  @override
  String get mobileVerifyAndSignIn => 'تأیید و ورود';

  @override
  String get mobileUseAuthenticator => 'استفاده از کد تصدیق کننده';

  @override
  String get mobileUseRecovery => 'استفاده از کد بازیابی';

  @override
  String get mobileBackSignIn => 'بازگشت به ورود';

  @override
  String get mobileName => 'نام';

  @override
  String get mobileCallingCode => 'کد کشور';

  @override
  String get mobileMobileNumber => 'شماره موبایل';

  @override
  String get mobileAddress => 'آدرس';

  @override
  String get mobileCountry => 'کشور';

  @override
  String get mobileState => 'کشور / استان';

  @override
  String get mobileCity => 'شهر';

  @override
  String get mobilePostcode => 'کد پست';

  @override
  String get mobileChangePassword => 'تغییر رمز عبور';

  @override
  String get mobileRequired => 'این زمینه مورد نیاز است.';

  @override
  String get mobileValidEmail => 'آدرس ایمیل انگلیسی قابل اجرا را وارد کنید.';

  @override
  String get mobilePasswordSessions =>
      'تغییر رمز عبور شما را از تمام جلسات خارج می کند.';

  @override
  String get mobileNewPassword => 'رمز عبور جدید';

  @override
  String get mobilePasswordCharacters =>
      'از 6 تا 72 شخصیت انگلیسی استفاده کنید.';

  @override
  String get mobileDifferentPassword => 'یک رمز عبور متفاوت انتخاب کنید.';

  @override
  String get mobileConfirmPassword => 'تأیید رمز عبور جدید';

  @override
  String get mobilePasswordMismatch => 'رمز عبور با هم متفق نیست.';

  @override
  String get mobileChangesSaved => 'تغییرات نجات یافته';

  @override
  String get mobileLanguageCodeHelp => 'کد زبان مانند en یا hi را وارد کنید.';

  @override
  String get mobileReload => 'بازگرداندن';

  @override
  String get mobileEnterYourName => 'نام خود را وارد کنید.';

  @override
  String get mobileEnterCallingCode => 'کد تماس را وارد کنید.';

  @override
  String get mobileValidMobile => 'شماره موبایل معتبر را وارد کنید.';

  @override
  String get mobileSaveProfile => 'حفاظت از پروفایل';

  @override
  String get mobileDisplayPreferences => 'نمایش ترجیحات';

  @override
  String get mobileDateFormat => 'قالب تاریخ';

  @override
  String get mobileTimeFormat => 'قالب زمان';

  @override
  String get mobileDistanceUnit => 'واحد فاصله';

  @override
  String get mobileTextDirection => 'جهت متن';

  @override
  String get mobileTimeOffset => 'منطقه زمان Offset';

  @override
  String get mobileLanguageCode => 'کد زبان';

  @override
  String get mobileSavePreferences => 'حفظ ترجیحات';

  @override
  String get mobileProofAccountChanged =>
      'دسترسی به حساب کاربری تغییر کرد. این سفر را دوباره باز کنید.';

  @override
  String get mobileActivity => 'فعالیت';

  @override
  String get mobileAllStatuses => 'همه وضعیت ها';

  @override
  String get mobileApproximateRoute => 'صفحه اصلی / مجموعه / تعداد متغیر';

  @override
  String get mobileAttention => 'توجه';

  @override
  String get mobileChooseRoute => 'راهی را انتخاب کنید';

  @override
  String get mobileValidSchedule => 'یک برنامه مناسب را انتخاب کنید.';

  @override
  String get mobileValidStartTime => 'زمان شروع مناسب را انتخاب کنید.';

  @override
  String get mobileChooseVehicle => 'انتخاب یک ماشین';

  @override
  String get mobileChooseVehicleRoute => 'یک ماشین و مسیر را انتخاب کنید.';

  @override
  String get mobileChooseEligibleVehicle => 'انتخاب یک ماشین مناسب';

  @override
  String get mobileEndDateAfterStart =>
      'یک تاریخ پایان را در یا بعد از تاریخ شروع انتخاب کنید.';

  @override
  String get mobileChooseWeekday => 'حداقل یک روز هفته را انتخاب کنید.';

  @override
  String get mobileChooseDate => 'انتخاب تاریخ';

  @override
  String get mobileChooseDateRange => 'انتخاب تاریخ راجع به';

  @override
  String get mobileChooseDay => 'روز انتخاب کنید';

  @override
  String get mobileMultiDayHelp =>
      'تاریخ و زمان شروع و پایان سفر چند روزه را انتخاب کنید.';

  @override
  String get mobileFutureDate => 'امروز یا یک تاریخ بعد از آن را انتخاب کنید.';

  @override
  String get mobileCompleted => 'تکمیل شد';

  @override
  String get mobileCompletionAfterStart => 'پایان باید بعد از آغاز باشد.';

  @override
  String get mobileCreateRouteFirst => 'راهی برای شروع برنامه ریزی ایجاد کنید.';

  @override
  String get mobileCreateSchedule => 'ایجاد برنامه';

  @override
  String get mobileCreateTrip => 'ایجاد Trip';

  @override
  String get mobileDeleteSchedule => 'برنامه ریزی حذف';

  @override
  String get mobileDiscardChanges => 'حذف تغییرات';

  @override
  String get mobileDiscardTrip => 'تغییر سفر را حذف کنید؟';

  @override
  String get mobileEditRecurring => 'Edit برنامه های تکراری';

  @override
  String get mobileEditSchedule => 'برنامه ریزی Edit';

  @override
  String get mobileEndDate => 'پایان تاریخ';

  @override
  String get mobileEndSchedule => 'پایان برنامه';

  @override
  String get mobileEndTime => 'End زمان';

  @override
  String get mobileEndTimeAfterStart => 'زمان پایان باید بعد از شروع باشد.';

  @override
  String get mobileEndsOptional => 'پایان (مقابله انتخابی)';

  @override
  String get mobileTripTitleLength => 'عنوان را بین 2 تا 120 شخصیت وارد کنید.';

  @override
  String get mobileAtLeastTwo => 'حداقل 2 شخصیت وارد کنید';

  @override
  String get mobileAtLeastThree => 'حداقل 3 شخصیت وارد کنید';

  @override
  String get mobileExpandRoute => 'نقشه راهبرد گسترش';

  @override
  String get mobileFitRoute => 'مسیر مناسب';

  @override
  String get mobileNoGpsPlanning =>
      'GPS به هیچ وجه متصل نمی شود. سفر می تواند برنامه ریزی شود، اما پیگیری زنده در دسترس نخواهد بود.';

  @override
  String get mobileKeepEditing => 'ادامه ارسال';

  @override
  String get mobileKeepSchedule => 'برنامه ریزی کنید';

  @override
  String get mobileLastKnownPosition => 'آخرین مکان شناخته شده خودرو';

  @override
  String get mobileLatestStart => 'آخرین زمان شروع';

  @override
  String get mobileNextMonth => 'ماه آینده';

  @override
  String get mobileNoEligible => 'هیچ خودرو مناسب در دسترس نیست.';

  @override
  String get mobileNoEligibleHelp =>
      'هیچ خودرو مناسب در دسترس نیست. یک راننده فعال را قبل از برنامه ریزی به یک ماشین فعال اختصاص دهید.';

  @override
  String get mobileNoRecordsView => 'هیچ ریکارډ برای این دیدگاه وجود ندارد.';

  @override
  String get mobileNoRouteGps =>
      'هیچ مسیر و یا GPS هماهنگی برای این سفر در دسترس نیست.';

  @override
  String get mobileStopsWithoutGeometry =>
      'ایستگاه های شماره بندی شده • جغرافیای مسیر غیر قابل دسترسی';

  @override
  String get mobilePause => 'مکث';

  @override
  String get mobilePlanTrip => 'برنامه Trip';

  @override
  String get mobilePlannedNumbered =>
      'مسیر برنامه ریزی شده • ایستگاه های شماره بندی شده';

  @override
  String get mobilePreviousMonth => 'ماه گذشته';

  @override
  String get mobileReasonRemark => 'دلیل / نظرات';

  @override
  String get mobileRecurring => 'تکرار';

  @override
  String get mobileRecurringSchedule => 'برنامه های تکراری';

  @override
  String get mobileRecurringActions => 'برنامه ریزی تکراری فعالیت ها';

  @override
  String get mobileRefreshPlanning => 'گزینه های برنامه ریزی تازه سازی';

  @override
  String get mobileRefreshSchedule =>
      'قبل از تغییر این برنامه، آن را تازه کنید.';

  @override
  String get mobileRemarkOptional => 'برچسب ها (مختار)';

  @override
  String get mobileRemoveEndDate => 'حذف تاریخ پایان';

  @override
  String get mobileRepeatOn => 'تکرار';

  @override
  String get mobileResume => 'خلاصه';

  @override
  String get mobileRoute => 'مسیر';

  @override
  String get mobileRunning => 'در حرکت';

  @override
  String get mobileSaveShareProof => 'Save or Share اثبات';

  @override
  String get mobileSaveSchedule => 'برنامه ریزی را حفظ کنید';

  @override
  String get mobileSchedule => 'برنامه ریزی';

  @override
  String get mobileScheduleSaved => 'برنامه های نجات یافته';

  @override
  String get mobileSearchRoutes => 'جستجوی مسیرها';

  @override
  String get mobileSearchVehicleDriver => 'جستجو برای ماشین، صفحه یا راننده';

  @override
  String get mobileSkipDates => 'تاریخ های Skip (مقصد انتخابی)';

  @override
  String get mobileSkipDatesRange =>
      'تاریخ های Skip باید در طیف تاریخ برنامه ریزی قرار گیرد.';

  @override
  String get mobileStartTime => 'شروع زمان';

  @override
  String get mobileStarts => 'آغاز';

  @override
  String get mobileStatus => 'وضعیت';

  @override
  String get mobileSubmittedProofs => 'شواهد ارائه شده';

  @override
  String get mobileAnyTimeDay =>
      'راننده می تواند در هر زمان روز انتخاب شده شروع کند.';

  @override
  String get mobileStartWindowHelp =>
      'راننده می تواند در این پنجره زمان شروع کند. پایان پنجره زمان تکمیل سفر نیست.';

  @override
  String get mobileRequestFailed =>
      'درخواست را نمی توان به پایان رسانید. لطفا تازه سازی کنید و دوباره سعی کنید.';

  @override
  String get mobileRouteUnavailable =>
      'مسیر ذخیره شده برای برنامه ریزی در دسترس نیست. مسیرها را تازه کنید و دوباره سعی کنید.';

  @override
  String get mobileAccountTimeHelp =>
      'سفر در یک زمان مشخصی در منطقه وقت حساب آغاز می شود.';

  @override
  String get mobilePdfPreviewFailed =>
      'این PDF را نمی توان پیش بینی کرد. از Save یا Share برای باز کردن آن در یک برنامه دیگر استفاده کنید.';

  @override
  String get mobileImagePreviewFailed =>
      'این تصویر نمی توانست پیش بینی شود. از Save یا Share برای باز کردن آن در یک برنامه دیگر استفاده کنید.';

  @override
  String get mobileToday => 'امروز';

  @override
  String get mobileTripCreated => 'Trip ایجاد شده';

  @override
  String get mobileTripDetails => 'جزئیات Trip';

  @override
  String get mobileTripRoute => 'مسیر Trip';

  @override
  String get mobileTripTitle => 'عنوان Trip';

  @override
  String get mobileProofShareFailed =>
      'نمی توانیم این شواهد را به اشتراک بگذاریم. لطفاً دوباره امتحان کنید.';

  @override
  String get mobileUnavailableVehicles => 'خودروهای غیر قابل دسترسی';

  @override
  String get mobileMaxSkipDates => 'استفاده از بیشتر از 100 تاریخ سوپ';

  @override
  String get mobileRemarkLength =>
      'حداکثر 600 شخصیت برای این نظر استفاده کنید.';

  @override
  String get mobileValidDates => 'استفاده از تاریخ های معتبر در فرمت YYY-MM-DD';

  @override
  String get mobileVehicleGpsPosition => 'GPS ماشین آلات';

  @override
  String get mobileVehicleDriver => 'ماشین و راننده';

  @override
  String get mobileVehicleRoute => 'ماشین و مسیر';

  @override
  String get mobileViewTrip => 'نگاهی به Trip';

  @override
  String get mobileDatesPerLine => 'YYYY-MM-DD, YYY-MM-DD، یک تاریخ در هر خط';

  @override
  String get mobileDiscardPlanningHelp =>
      'تغییرات برنامه ریزی غیر محفوظ شما از دست خواهد شد. راه های نجات یافته در دسترس خواهد بود.';

  @override
  String mobileTimesTimezone(Object timezone) {
    return 'استفاده از $timezone';
  }

  @override
  String mobileStopsCount(Object count) {
    return '$count ایستگاه';
  }

  @override
  String mobileTripsCount(Object count) {
    return '$count تریپ';
  }

  @override
  String mobileLoadMoreCount(Object loaded, Object total) {
    return 'دانلود بیشتر ($loaded از $total)';
  }

  @override
  String mobileScheduledDate(Object date) {
    return 'برنامه ریزی: $date';
  }

  @override
  String mobileEndsDate(Object date) {
    return 'پایان: $date';
  }

  @override
  String mobileNextDate(Object date) {
    return 'بعدی: $date';
  }

  @override
  String mobileGpsStatus(Object status) {
    return 'وسیله نقلیه GPS: $status';
  }

  @override
  String mobileLastPosition(Object date) {
    return 'آخرین موقعیت: $date';
  }

  @override
  String mobileActualDistance(Object distance) {
    return 'فاصله فعلی: $distance کیلومتر';
  }

  @override
  String mobileTripScore(Object value) {
    return 'تعداد بازدید : $value';
  }

  @override
  String mobileStopsProgress(Object completed, Object total) {
    return '$completed/$total ایستگاه';
  }

  @override
  String mobileScheduleAction(Object action) {
    return '$action برنامه ریزی در حال اجرا';
  }

  @override
  String get dateRangeSelect => 'انتخاب بازه تاریخ';

  @override
  String get dateRangeChoose => 'انتخاب تاریخ دور';

  @override
  String get dateTimeRangeChoose => 'انتخاب تاریخ و زمان';

  @override
  String get dateRangeFrom => 'از';

  @override
  String get dateRangeTo => 'تا';

  @override
  String get dateRangeSelected => 'انتخاب راند';

  @override
  String get dateRangeStartTime => 'شروع زمان';

  @override
  String get dateRangeEndTime => 'End زمان';

  @override
  String get dateRangeSelectStartTime => 'انتخاب زمان شروع';

  @override
  String get dateRangeSelectEndTime => 'انتخاب زمان پایان';

  @override
  String get dateRangeInvalidTime => 'زمان پایان باید بعد از زمان شروع باشد.';

  @override
  String get dateRangeCustom => 'کاسانی';

  @override
  String get dateRangeLastHour => 'ساعت گذشته';

  @override
  String get dateRangeLast3Hours => 'سه ساعت گذشته';

  @override
  String get dateRangeLast6Hours => '6 ساعت گذشته';

  @override
  String get dateRangeLast12Hours => '12 ساعت گذشته';

  @override
  String get dateRangeLast24Hours => '24 ساعت گذشته';

  @override
  String get dateRangeToday => 'امروز';

  @override
  String get dateRangeYesterday => 'دیروز';

  @override
  String get dateRangeThisWeek => 'این هفته';

  @override
  String get dateRangeLastWeek => 'هفته گذشته';

  @override
  String get dateRangeLast7Days => '7 روز گذشته';

  @override
  String get dateRangeLast30Days => '30 روز گذشته';

  @override
  String get apply => 'اعمال';

  @override
  String get calendarToday => 'امروز';

  @override
  String get calendarPreviousMonth => 'ماه گذشته';

  @override
  String get calendarNextMonth => 'ماه آینده';

  @override
  String get calendarExpiry => 'Expiry';

  @override
  String get legacyUi869d62ddcd => ' برای فعال کردن دکمه';

  @override
  String get legacyUi7f4f41c8c3 => '#RRGGBB';

  @override
  String get legacyUi9515360684 => '+ اضافه کردن دستگاه جدید';

  @override
  String get legacyUi6116c134de => '+ ایجاد یک برنامه جدید';

  @override
  String get legacyUic10e9a1c41 => '+ ایجاد کاربر جدید';

  @override
  String get legacyUi5e9a7040e4 => '2 دیجیتال';

  @override
  String get legacyUia0483eec37 => '۳ دیجیتال';

  @override
  String get legacyUi3994dbd48e => '6 - 35 شخصیت';

  @override
  String get legacyUi250e268e83 => '7 تا 15 عدد';

  @override
  String get legacyUie69a9a5ee9 => '7 روز استفاده';

  @override
  String get legacyUib8cee60c75 =>
      'یک کاربر ثانویه فقط می تواند از ویژگی ها و گزارش های موجود در حساب کاربری شما استفاده کند. تنظیمات و امنیت حساب باقی می ماند.';

  @override
  String get legacyUif0ee13e963 => 'دسترسی محدود';

  @override
  String get legacyUi6e702cb4e0 => 'وضعیت حسابداری';

  @override
  String get legacyUi6d6eba9279 => 'دسترسی به حساب';

  @override
  String get legacyUi82cf8a5fc7 => 'حسابداری تنظیمات';

  @override
  String get legacyUi9beb96dac8 => 'شناختن';

  @override
  String get legacyUibf539b1d10 => 'Acme Logistics Pvt. Ltd.';

  @override
  String get legacyUic3cd636a58 => 'اقدامات';

  @override
  String get legacyUia733b809d2 => 'فعال';

  @override
  String get legacyUi15cf579b89 => 'مدت زمان فعال';

  @override
  String get legacyUifaa171bc07 => 'فعال وسیله نقلیه';

  @override
  String get legacyUibde34d0278 => 'فعال وضعیت';

  @override
  String get legacyUi14c5b09cd4 => 'فعالیت های جزئی';

  @override
  String get legacyUifbed23bc25 => 'گزارش‌های فعالیت';

  @override
  String get legacyUie35effbf63 => 'تاریخ فعالیت های رده';

  @override
  String get legacyUicbd19b5c39 => 'بازیگر';

  @override
  String get legacyUi7980ca2475 => 'بازیگر کاربر';

  @override
  String get legacyUi4ac5084db4 => 'دستگاه یا SIM';

  @override
  String get legacyUiaa752d14b8 => 'افزودن راننده';

  @override
  String get legacyUi224f2486e6 => 'اضافه کردن inventory';

  @override
  String get legacyUi1836b111cd => 'اضافه کردن Meta Row';

  @override
  String get legacyUi31dd5bb29e => 'اضافه کردن تیم جدید';

  @override
  String get legacyUi47b2149c9c => 'برنامه اضافه کنید';

  @override
  String get legacyUic08d1e9d3f => 'اضافه کردن سنسور';

  @override
  String get legacyUi12071f1c87 =>
      'یک برنامه جدید اضافه کنید یا جستجو را تغییر دهید.';

  @override
  String get legacyUic0c181937e => 'اضافه کردن ویژگی ها';

  @override
  String get legacyUi5367d642e2 => 'اضافه کردن اعتبار';

  @override
  String get legacyUi1fa55e4562 => 'اضافه کردن متاژ ROW';

  @override
  String get legacyUi7be087b7a7 => 'اضافه کردن اثبات';

  @override
  String get legacyUib68734c259 => 'اضافه کردن';

  @override
  String get legacyUi41b5f2e6ae => 'نوار اضافی';

  @override
  String get legacyUid5e920a5cb => 'آدرس خط';

  @override
  String get legacyUi7748043229 => 'آدرس و جغرافیای جزئیات';

  @override
  String get legacyUi4faa35048a => 'درخواست Login Admin کامل شد';

  @override
  String get legacyUi1eda23758b => 'مدیر';

  @override
  String get legacyUi3df513225f => 'مدیر عامل ایجاد شده است.';

  @override
  String get legacyUif981236722 => 'خودروهای تحت تاثیر';

  @override
  String get legacyUib7fb586ff2 => 'فرودگاه';

  @override
  String get legacyUi25f8c55de8 => 'آراء';

  @override
  String get legacyUib5faca3a78 => 'نوع هشدار';

  @override
  String get legacyUic03d80790d => 'همه آگاهی';

  @override
  String get legacyUi0b313a76be => 'همه کشورها';

  @override
  String get legacyUiffeed47b5a => 'همه ارائه دهندگان';

  @override
  String get legacyUi4745c5dce5 => 'همه وقت';

  @override
  String get legacyUieb672cb3ba => 'همه نوع';

  @override
  String get legacyUib4f25a1426 => 'همه کاربران';

  @override
  String get legacyUidd9eb32418 => 'همه وسایل نقلیه';

  @override
  String get legacyUi060be00f4f => 'همه دسته بندی ها';

  @override
  String get legacyUi0aaede0bb1 =>
      'همه اطلاعات به عنوان خوانده شده نشان داده شده اند.';

  @override
  String get legacyUi30c8a0fc9c => 'همه نوع';

  @override
  String get legacyUice832d9b31 => 'همه کاربران';

  @override
  String get legacyUie512a2f10a => 'اجازه تاریخ';

  @override
  String get legacyUif8f993b052 => 'دسترسی به تاریخ راه را فراهم کنید.';

  @override
  String get legacyUi1ffee134b1 =>
      'اجازه دهید بازدیدکنندگان به یک فضای کار دمو وارد شوند.';

  @override
  String get legacyUie5d30dc481 => 'تعداد اجازه داده شده: 10 - 300';

  @override
  String get legacyUi22786d42cc => 'ارتفاع';

  @override
  String get legacyUi43dc8532f7 => 'مقدار';

  @override
  String get legacyUi76aa32f207 => 'مقدار *';

  @override
  String get legacyUia01154a861 => 'مقدار فراوان';

  @override
  String get legacyUi7d66157b06 => 'مبلغ باید بین 0.01 و 9999999.99 باشد';

  @override
  String get legacyUib34440b2cd => 'مقدار فراوان';

  @override
  String get legacyUib757c50159 => 'پشتیبانی از تا 2 مکان دسیمی';

  @override
  String get legacyUic8c3ba95bb =>
      'تحلیل ها زمانی که پرداخت های موجود به صورت رایگان ظاهر می شوند.';

  @override
  String get legacyUif6c665f4fe =>
      'تحلیل ها هنگامی که معاملات در دسترس هستند ظاهر می شوند.';

  @override
  String get legacyUi6b2a78a8f7 => 'اعمال فیلترها';

  @override
  String get legacyUi2444928438 => 'اختصاصی';

  @override
  String get legacyUi561f6317fe => 'راننده را اختصاص دهید';

  @override
  String get legacyUi3d2183f9ae => 'انتخاب شده';

  @override
  String get legacyUi5e97289597 => 'استفاده کننده اختصاصی';

  @override
  String get legacyUib8db201262 => 'اجاره خودرو';

  @override
  String get legacyUi20b5675c39 => 'اجاره خودرو';

  @override
  String get legacyUic403a13c66 =>
      'یک یا چند دستگاه را به این کاربران اختصاص دهید.';

  @override
  String get legacyUie12261bf18 => 'کاربران را به این راننده اختصاص دهید.';

  @override
  String get legacyUi41c90cdeef => 'کاربران را به این ماشین اختصاص دهید.';

  @override
  String get legacyUi32265d6dad =>
      'برای تنظیم اطلاعات اولیه، خودروها را اختصاص دهید.';

  @override
  String get legacyUi117326ffd2 =>
      'برای تنظیم اطلاع رسانی طولانی مدت، خودروها را اختصاص دهید.';

  @override
  String get legacyUi74dfd6593f =>
      'برای تنظیم اطلاع رسانی Geofence، خودروها را اختصاص دهید.';

  @override
  String get legacyUi8c6586176a =>
      'برای تنظیم اطلاع رسانی های بیش از سرعت، خودروها را اختصاص دهید.';

  @override
  String get legacyUi086854873d =>
      'برای تنظیم اطلاع رسانی راه را به خودروها اختصاص دهید.';

  @override
  String get legacyUie24e824b68 => 'اختصاصی';

  @override
  String get legacyUie94ba984c3 => 'خودروهای اختصاصی';

  @override
  String get legacyUie55df441e8 => 'اختصاصی';

  @override
  String get legacyUi0c686b74d7 => 'حداقل 5 شخصیت. تغییرات را بررسی می کنند.';

  @override
  String get legacyUi1afff0157c => 'آتشی';

  @override
  String get legacyUi0c431f4969 => 'فایل های اضافه';

  @override
  String get legacyUi137135dbf6 => 'فایل های اضافه';

  @override
  String get legacyUi2286866966 => 'URL در دسترس نیست.';

  @override
  String get legacyUib6b6277691 => 'مسیر فرمت به دسترس نیست.';

  @override
  String get legacyUi1b30607d41 => 'کلید های خصوصی باید منحصر به فرد باشند.';

  @override
  String get legacyUia6652617f2 => 'ویژگی ها';

  @override
  String get legacyUi7c62a14244 => 'دستیابی';

  @override
  String get legacyUicdc93143c6 => 'AVG';

  @override
  String get legacyUib1ff8731de => 'Avg سرعت';

  @override
  String get legacyUi3e6e9b59e4 => 'پشتیبان Tokens';

  @override
  String get legacyUib15950ccc9 => 'پشتیبان Tokens';

  @override
  String get legacyUief5c48114b => 'بررسی پشتیبان';

  @override
  String get legacyUidd96994d01 => 'پشتیبان';

  @override
  String get legacyUi775fe0e609 => 'Backup / حفظ داده ها';

  @override
  String get legacyUi17ef50d8f8 => 'انتقال بانکی';

  @override
  String get legacyUi1007a1a728 => 'Bank ref / UTR / ID معاملات';

  @override
  String get legacyUi5be1ae92e8 => 'حساب بانکی / UTR / ref';

  @override
  String get legacyUi6b57349e97 => 'URL صفحه اصلی';

  @override
  String get legacyUiaa2c96dacf => 'پایه';

  @override
  String get legacyUic73c27be48 => 'اطلاعات اصلی برای Login driver';

  @override
  String get legacyUi904d23cb6a => 'شناسایی اولیه برای خودرو جدید';

  @override
  String get legacyUi99613c74ce => 'مسدود';

  @override
  String get legacyUi584522b903 => 'برند و اطلاعات تماس';

  @override
  String get legacyUibfc8921ede => 'رنگ برانکو';

  @override
  String get legacyUi54a2cf5e63 => 'Browser';

  @override
  String get legacyUi73e0b16797 =>
      'دانلود آیفون Browser Tab. ICO، PNG یا SVG. Max 2 MB.';

  @override
  String get legacyUicfadbd7a57 => 'از';

  @override
  String get legacyUi42878ce3fa => 'استفاده از CPU';

  @override
  String get legacyUi37efa8a990 => 'قهوه';

  @override
  String get legacyUi26b937c51d => 'درخواست بازسازی حذف کنید؟';

  @override
  String get legacyUi84837a2168 => 'درخواست حذف';

  @override
  String get legacyUi2738a0a1db =>
      'نمی توان بدون اطلاعات خودرو، دستورالعمل ها را بارگذاری کرد.';

  @override
  String get legacyUi4d4ce73b15 => 'کارت';

  @override
  String get legacyUi758ec54e43 => 'نقدی';

  @override
  String get legacyUi6ccb60071b => 'دسته بندی';

  @override
  String get legacyUi49289db43e => 'تغییر رمز عبور';

  @override
  String get legacyUi6fc0529f2d => 'تغییر وضعیت';

  @override
  String get legacyUica5df1dad1 => 'انتخاب تاریخ زمان';

  @override
  String get legacyUid2174d8075 => 'انتخاب راند Replay';

  @override
  String get legacyUi66542fe55c =>
      'یک برنامه، تاریخ ثبت نام و دلیل 5-500 شخصیت را انتخاب کنید.';

  @override
  String get legacyUi7db804aa37 =>
      'گزینه های خودرو، پایان زمان و اشتراک گذاری را انتخاب کنید.';

  @override
  String get legacyUi037c5eba86 => 'شهر (optional)';

  @override
  String get legacyUief153831d1 => 'شهر الزامی است';

  @override
  String get legacyUi8da6bb0466 => 'پاکسازی کامل';

  @override
  String get legacyUi381c4bf1d4 => 'فیلترهای روشن';

  @override
  String get legacyUicdb64ef80e => 'تاریخ روشنایی';

  @override
  String get legacyUid3c69afc35 => 'تاریخ روشن';

  @override
  String get legacyUi1bf7452cd6 => 'روشن شدن';

  @override
  String get legacyUi40b66a41b8 => 'تاریخ پایان مشخص';

  @override
  String get legacyUi92e60a4db3 => 'پاک کردن بازپخش';

  @override
  String get legacyUi53dde4f2c0 =>
      'درآمد مشتری پس از ثبت پرداخت به نمایش می آید.';

  @override
  String get legacyUide4e7f6fad => 'قفل کردن دایره';

  @override
  String get legacyUi3dc631324c => 'نقشه نزدیک';

  @override
  String get legacyUid75dc68bbd => 'کلستر';

  @override
  String get legacyUiadac69379a => 'کد';

  @override
  String get legacyUiea6ac41a6a => 'کد لازم است.';

  @override
  String get legacyUi5b0f7590d0 => 'جمع آوری';

  @override
  String get legacyUi8901895fb1 => 'فرمانده';

  @override
  String get legacyUif7e08456d0 => 'اطلاعات فرماندهی';

  @override
  String get legacyUi6c4cb3de03 => 'دستورالعمل متن';

  @override
  String get legacyUibfed234d46 => 'فرماندهی غیر قابل دسترسی';

  @override
  String get legacyUi45e5f3f72e => 'فرماندهی';

  @override
  String get legacyUi7a1994999d => 'شرکت';

  @override
  String get legacyUi8599f5cc48 => 'نام شرکت';

  @override
  String get legacyUi1e5f7dc45c => 'نام شرکت';

  @override
  String get legacyUib55887f633 => 'شرکت های جدید';

  @override
  String get legacyUi657063c67c => 'شرکت به روز رسانی';

  @override
  String get legacyUif1ab0a6f4e => 'کامل دستاورد';

  @override
  String get legacyUif14ebb39ce => 'Config نسخه';

  @override
  String get legacyUi755bea99c0 => 'Config به روز رسانی';

  @override
  String get legacyUic69463a5a9 => 'ارسال ایمیل های خارج شده';

  @override
  String get legacyUic2d404cb7b => 'تأیید رمز عبور';

  @override
  String get legacyUiea3723a45c => 'افزایش دسترسی به تایید';

  @override
  String get legacyUi4a7c565d4c => 'تأیید رمز عبور';

  @override
  String get legacyUi5febc18b54 => 'تایید پرداخت';

  @override
  String get legacyUi05a7fffae1 => 'تایید پرداخت دریافت شده';

  @override
  String get legacyUi90d96c7cec => 'کلمه تایید';

  @override
  String get legacyUic2f9b7b489 => 'ارتباطی';

  @override
  String get legacyUib37456c453 => 'ارتباطات';

  @override
  String get legacyUicc11b3a28f => 'زمینه';

  @override
  String get legacyUi3cf29aa7f5 => 'Idle متوقف';

  @override
  String get legacyUic352b92e1f => 'فرار مداوم';

  @override
  String get legacyUi347d3dbf17 => 'متوقف دائمی';

  @override
  String get legacyUi49fdb038f4 => 'کنترل آنچه که تماشاگران می توانند ببینند.';

  @override
  String get legacyUi02c6c04dec => 'چاپ KML';

  @override
  String get legacyUi44fe06869f => 'دانلود Header';

  @override
  String get legacyUi3a9d77c901 => 'نمی توانم URL';

  @override
  String get legacyUi0c09a7eccc => 'نمی توانم باز کردن لینک را';

  @override
  String get legacyUif2344997aa => 'نمی توانم یک سند باز کنم.';

  @override
  String get legacyUi2209ab63ce => 'نمی توان فایل را باز کرد.';

  @override
  String get legacyUi5905ce4109 => 'نمی توان فایل را باز کرد. لینک کپی شده';

  @override
  String get legacyUi9b09f53bdd => 'نمی توان لینک را باز کرد.';

  @override
  String get legacyUi72be0e8616 => 'نمی توان فایل را انتخاب کرد';

  @override
  String get legacyUi76e835f8c3 => 'نمی توان فایل را انتخاب کرد.';

  @override
  String get legacyUiaef46d6729 => 'نمی توان فایل انتخاب شده را خواند';

  @override
  String get legacyUi280c98ccef => 'فیلتر کشور';

  @override
  String get legacyUi1c9a9315c9 => 'کشور الزامی است';

  @override
  String get legacyUid82b56cad9 => 'مسیر حرکت';

  @override
  String get legacyUi6e157c5da4 => 'ایجاد';

  @override
  String get legacyUi318d1da4e0 => 'ایجاد Admin';

  @override
  String get legacyUi0a62dd4d37 => 'ایجاد راننده';

  @override
  String get legacyUie3429ab78d => 'ایجاد Geofence';

  @override
  String get legacyUidb7c457634 => 'ایجاد POI';

  @override
  String get legacyUicdd060d443 => 'ایجاد طرح قیمت';

  @override
  String get legacyUi5d16c5ffd7 => 'ایجاد تحت کاربر';

  @override
  String get legacyUiafe9a7ae15 => 'ایجاد بلیط';

  @override
  String get legacyUib25c91fe61 => 'ایجاد کاربر';

  @override
  String get legacyUi705b0946b2 => 'ساخت ماشین';

  @override
  String get legacyUi22a6b9d964 =>
      'یک صفحه نمایش از برنامه وب برای مشاهده آن در اینجا ایجاد کنید.';

  @override
  String get legacyUi769479a4d5 =>
      'ایجاد یک لینک عمومی برای اشتراک گذاری پیگیری خودرو زنده.';

  @override
  String get legacyUi50aab1f7b5 => 'یک سنسور برای این ماشین ایجاد کنید.';

  @override
  String get legacyUi0d2cd08b59 => 'ایجاد مدیر';

  @override
  String get legacyUi6f876ff9c0 =>
      'حداقل یک محصول را قبل از صادرات ایجاد کنید.';

  @override
  String get legacyUic42adee4d7 => 'ایجاد دستگاه بدون ترک این فرم';

  @override
  String get legacyUiaba922c9b5 => 'ایجاد راننده';

  @override
  String get legacyUi6efd8652f4 =>
      'ایجاد رانندگان، مدیریت خودروهای اختصاص داده شده، اسناد و فعالیت راننده.';

  @override
  String get legacyUiba98384ac3 =>
      'ایجاد Geofence برای تنظیم اطلاع رسانی Geofence';

  @override
  String get legacyUif7b868f7d4 =>
      'ایجاد نقاط علاقه با دسته بندی، آیکون، رنگ و فاصله تنوع.';

  @override
  String get legacyUie42ed33e33 => 'ایجاد یک طرح قیمت بدون ترک این فرم';

  @override
  String get legacyUie40f966076 =>
      'ایجاد خطوط مسیر به صورت دستی یا از منبع و مقصد در جایی که پشتیبانی می شود.';

  @override
  String get legacyUi567e040ce2 =>
      'ایجاد مسیرها برای تنظیم اطلاع رسانی از راه دور.';

  @override
  String get legacyUica09bbf34d =>
      'ایجاد کاربران زیر و کنترل چه وسایل می توانند به آن دسترسی داشته باشند.';

  @override
  String get legacyUi3afcbed7e6 => 'ایجاد بلیط';

  @override
  String get legacyUibdbcfa0af0 => 'ایجاد کاربر';

  @override
  String get legacyUie7358de58e => 'ایجاد کاربر بدون ترک این فرم ماشین';

  @override
  String get legacyUi505a950fbb => 'ساخت ماشین';

  @override
  String get legacyUi1ef0c932b3 =>
      'اولین راننده خود را برای شروع کارهای ایجاد کنید.';

  @override
  String get legacyUi7d3ca14313 =>
      'اولین جغرافیای خود را برای تعیین مرزهای عملیاتی ایجاد کنید.';

  @override
  String get legacyUi60a39e1fde =>
      'اولین مکان خود را برای دنبال کردن نقاط عملیات ایجاد کنید.';

  @override
  String get legacyUi4fbf4f09cd =>
      'اولین کاربر زیر خود را برای اشتراک گذاری دسترسی انتخاب شده ایجاد کنید.';

  @override
  String get legacyUiaccf40c89b => 'ایجاد شده';

  @override
  String get legacyUia5682ef199 => 'ایجاد شده : ';

  @override
  String get legacyUi5db1542e68 => 'ساخته شده در';

  @override
  String get legacyUif1c69716be => 'ساخته شده در';

  @override
  String get legacyUidd097a2297 => 'اعتبارات';

  @override
  String get legacyUi9f58b9e39b =>
      'در این صورت، مدیر عامل می تواند برای ثبت نام OpenVTS استفاده کند.';

  @override
  String get legacyUiec535bab6f =>
      'کاربران می توانند از این کد برای ثبت نام OpenVTS استفاده کنند.';

  @override
  String get legacyUi8a45d339a6 => 'اعتبار';

  @override
  String get legacyUic3dc6e3ef9 =>
      'اعتبار، پرداخت و یا روز رسانی حسابداری در اینجا ظاهر خواهد شد.';

  @override
  String get legacyUibfac50d642 => 'اعتبارات';

  @override
  String get legacyUie070de2244 => 'ارز';

  @override
  String get legacyUiea4b114ac6 => 'دولت فعلی';

  @override
  String get legacyUieeed986410 => 'اعتبار های فعلی';

  @override
  String get legacyUibe1ac4e322 => 'قدم های فعلی';

  @override
  String get legacyUi9c378938cd => 'فرماندهی کاسه';

  @override
  String get legacyUi28be3fd018 => 'Domain Custom';

  @override
  String get legacyUif130609dfc => 'راندهای Custom';

  @override
  String get legacyUia9d9e61bf2 =>
      'دسته بندی های مورد نیاز (به عنوان مثال \"مورد\")';

  @override
  String get legacyUi0354c8896b => 'Domain Custom';

  @override
  String get legacyUi3a55eba66f => 'رنگ دامنه و رنگ برند';

  @override
  String get legacyUi9f1d0368da => 'مشتری expiry';

  @override
  String get legacyUi1588fe44aa => 'تاریخ پایان مشتری';

  @override
  String get legacyUib13a49701d => 'درخواست های مشتری برای بازسازی';

  @override
  String get legacyUi0c919bd08d => 'خدمات مشتری پایان می یابد';

  @override
  String get legacyUidce04fd315 => 'کاسه…';

  @override
  String get legacyUi118de3988f => 'کاشت';

  @override
  String get legacyUi5c487cb2d8 =>
      'نقاط درآمد روزانه برای این بخش در دسترس نیست.';

  @override
  String get legacyUi99c0019cc6 => 'آلوگو سیاه';

  @override
  String get legacyUia167278399 => 'آلبوم Dark Logo Update';

  @override
  String get legacyUi2b197ef6be =>
      'پایگاه داده و تاریخچه های تلسمی زنده در اینجا ظاهر خواهد شد.';

  @override
  String get legacyUi6bb4b674b3 => 'بازه تاریخ';

  @override
  String get legacyUie3d06ca6a1 => 'تاریخ زمان Range';

  @override
  String get legacyUic65ea4ae01 => 'بازه تاریخ';

  @override
  String get legacyUi853aab7f56 => 'تاریخ / زمان';

  @override
  String get legacyUi842b7b5d71 => 'تاریخ';

  @override
  String get legacyUi987b9ced08 => 'روز';

  @override
  String get legacyUi82c29dd5fa => 'مقایسه روز / شب';

  @override
  String get legacyUibfb1ba6e3e => 'روز / شب دور';

  @override
  String get legacyUicf558941e0 => 'بدهی';

  @override
  String get legacyUibb3cec5175 => 'اعتبارات دکمه';

  @override
  String get legacyUi6bccca646f => 'از دست دادن';

  @override
  String get legacyUi1dcab135ef => 'دکوراسیون';

  @override
  String get legacyUi15462a4954 => 'دانلود بازی DUPLICATE EVENTS';

  @override
  String get legacyUi6184deb041 => 'برنامه های ناپذیر';

  @override
  String get legacyUiee1b9a9f23 => 'حسابداری را حذف کنید';

  @override
  String get legacyUie81c14c990 => 'حذف راننده';

  @override
  String get legacyUi749f8e14e3 => 'حذف زیر کاربر';

  @override
  String get legacyUi0a0a90f6c5 => 'حذف کاربران';

  @override
  String get legacyUi4bcd1233a1 => 'حذف admin';

  @override
  String get legacyUi6fd38c1fb9 => 'حذف مدیر';

  @override
  String get legacyUie8df0b7902 => 'حذف سند?';

  @override
  String get legacyUi4ecae3e148 => 'حذف سند?';

  @override
  String get legacyUid1571af327 => 'دانلود حساب راننده';

  @override
  String get legacyUia34ada32da => 'دانلود سینسر';

  @override
  String get legacyUi1ce5593800 => 'این سند را حذف کنید؟';

  @override
  String get legacyUi6a58093cab => 'دانلود لینک Track';

  @override
  String get legacyUi9afe6c7b95 => 'حذف کاربر';

  @override
  String get legacyUif7ff7065a9 => 'حذف وسیله نقلیه';

  @override
  String get legacyUi441bda6cd8 => 'حذف شده';

  @override
  String get legacyUif7c094a571 => 'ربات های حذف شده';

  @override
  String get legacyUic6bdaac949 => 'دلیلی';

  @override
  String get legacyUibc4f986ecb => 'تحویل ها';

  @override
  String get legacyUi921a6f6b55 => 'ارسال رساله';

  @override
  String get legacyUib2c4e6cb46 => 'دانلود Login';

  @override
  String get legacyUi4675a25777 => 'دانلود Login';

  @override
  String get legacyUi59013d16af => 'شرح درخواست یا مشکل';

  @override
  String get legacyUi55f8ebc805 => 'توضیحات';

  @override
  String get legacyUi388de6fa3a => 'توضیحات (optional)';

  @override
  String get legacyUi763630a9ce => 'توضیحات لازم است.';

  @override
  String get legacyUi8a96cce5e5 => 'توضیحات باید حداقل یک حرف یا شماره باشد.';

  @override
  String get legacyUidc3decbb93 => 'جزئیات';

  @override
  String get legacyUia5a74a6df0 => 'دستگاه';

  @override
  String get legacyUid69ba8a9eb => 'دستگاه +SIM';

  @override
  String get legacyUic587837fda => 'دستگاه IMEI';

  @override
  String get legacyUif59a7a21bb => 'دستگاه نصب';

  @override
  String get legacyUi219288726d => 'فقط در این دستگاه';

  @override
  String get legacyUi554dd558bd => 'دستگاه خلاصه';

  @override
  String get legacyUi20d5df8b4a => 'نوع دستگاه';

  @override
  String get legacyUi30de920ef1 => 'دستگاه ساخته شده و انتخاب شده';

  @override
  String get legacyUi3c47b57c83 => 'پاسخ دستگاه';

  @override
  String get legacyUi6d2870160a => 'دستگاه زمان';

  @override
  String get legacyUi21fe5a18d0 => 'دستگاه به‌روزرسانی شد.';

  @override
  String get legacyUidf485c8713 => 'دستگاه‌ها';

  @override
  String get legacyUibb73469225 => 'بدون حذف لینک را غیر فعال کنید.';

  @override
  String get legacyUid3e4b30e10 => 'دانلود و دانلود';

  @override
  String get legacyUi427dc4f0cd => 'بازداشت مدیر جدید؟';

  @override
  String get legacyUid1b8679c63 => 'حذف کاربران جدید';

  @override
  String get legacyUi6012a2d760 => 'ماشین جدید را حذف کنید؟';

  @override
  String get legacyUifb0a3e6787 => 'استفاده از دیسک';

  @override
  String get legacyUi70afe9eff3 => 'ردیابی';

  @override
  String get legacyUi515aa7ad86 => 'نمایش زمینه های Geofence اختصاص داده شده';

  @override
  String get legacyUi37bbdde1a6 => 'نمایش مرزهای جغرافیایی در نقشه';

  @override
  String get legacyUi2eebf5225a => 'نمایش مسیر های ذخیره شده در نقشه';

  @override
  String get legacyUifb71a3779e => 'فاصله چندان';

  @override
  String get legacyUib3262ecb53 => 'فاصله های متغیر';

  @override
  String get legacyUiac3f0eb0ea => 'فاصله / ساعت';

  @override
  String get legacyUi2c21f68832 => 'سند نوع';

  @override
  String get legacyUi7615530d7a => 'URL به دست نمی آید.';

  @override
  String get legacyUi6dad05c10e => 'دستاورد های عمل';

  @override
  String get legacyUibd9a0f027e => 'سند حذف شد.';

  @override
  String get legacyUi3859bdaa8c => 'عنوان مقاله';

  @override
  String get legacyUi300b6ef0cd => 'سند نوع';

  @override
  String get legacyUi9b10914d8b => 'Domain';

  @override
  String get legacyUifb349182fc => 'Domain & رنگ';

  @override
  String get legacyUi8b58eea04e => 'رنگ دامنه و برند ذخیره شده';

  @override
  String get legacyUi0ec2ae5cda => 'Domain، Favicon و Brand Color';

  @override
  String get legacyUibfa50c7a38 => 'تری';

  @override
  String get legacyUi2e617aeb36 =>
      'حلقه ها، چندگانه ها، کثیف ها و مرزهای خط را روی نقشه نقاشی کنید.';

  @override
  String get legacyUid952b9d3da =>
      'اولین راه را برای شروع به دنبال کردن طراحی کنید.';

  @override
  String get legacyUi0ecf1d5bc0 => 'رانندگی';

  @override
  String get legacyUi845a6bd3ab => 'پروفایل راننده';

  @override
  String get legacyUi450d68e4fe => 'راننده های اقدام';

  @override
  String get legacyUid1ba6aea38 => 'راننده به دست آورد';

  @override
  String get legacyUifbaa386fbc =>
      'کارآفرینی راننده و فعالیت پروفایل در اینجا ظاهر خواهد شد.';

  @override
  String get legacyUi017bb97653 => 'راننده ساخته شده است.';

  @override
  String get legacyUif8acdd5348 =>
      'ایجاد راننده یا به روز رسانی راننده در اینجا ظاهر خواهد شد.';

  @override
  String get legacyUib057fefdc2 => 'راننده حذف شد.';

  @override
  String get legacyUi63a7342acd => 'راننده نام';

  @override
  String get legacyUi8d30cc59a1 => 'راننده بدون نام';

  @override
  String get legacyUia010b0a25f => 'راننده به روز رسانی';

  @override
  String get legacyUifdd68e9960 => 'راننده فضای کار';

  @override
  String get legacyUi3d14659ca9 => 'راند';

  @override
  String get legacyUi87bd16c150 => 'پایان دادن به ریت';

  @override
  String get legacyUi91310be76f => 'دبی';

  @override
  String get legacyUi1370004da7 => 'طولانی';

  @override
  String get legacyUia051787af6 => 'هر فایل باید 5MB یا کمتر باشد.';

  @override
  String get legacyUi9bb58b2d1b => 'شرق';

  @override
  String get legacyUi7de491bedc => 'شرکت Edit';

  @override
  String get legacyUi5b7faa9d61 => 'دستگاه Edit';

  @override
  String get legacyUicf5ddc10b3 => 'ویرایش راننده';

  @override
  String get legacyUi13a7a7c3a7 => 'برنامه ای Edit';

  @override
  String get legacyUicd280a41f7 => 'ویرایش پروفایل';

  @override
  String get legacyUi19d57bd021 => 'ایتالیایی SIM';

  @override
  String get legacyUi4a0fe224b9 => 'Edit سینسر';

  @override
  String get legacyUic8e262db5b => 'Edit Sub User (در مورد استفاده از';

  @override
  String get legacyUi38a1cb0f89 => 'Edit Team عضو';

  @override
  String get legacyUi0e457253ad => 'Edit User استفاده';

  @override
  String get legacyUib213eb6d7b => 'Edit ماشین';

  @override
  String get legacyUid03750ccbf => 'شرکت Edit';

  @override
  String get legacyUi15141eab3a => 'ویرایش پروفایل';

  @override
  String get legacyUi84add5b295 => 'ایمیل';

  @override
  String get legacyUi5c10b588a9 => 'ایمیل (optional)';

  @override
  String get legacyUi094f6a5934 => 'ایمیل یا نام کاربری';

  @override
  String get legacyUi79d1feaf62 => 'وضعیت ایمیل';

  @override
  String get legacyUia674e88b73 => 'Email Verification بررسی';

  @override
  String get legacyUic1feb155ec => 'قابلیت Demo Login';

  @override
  String get legacyUi7cf7a0d02a => 'امکان ثبت نام عمومی';

  @override
  String get legacyUif6321257f1 => 'این لینک عمومی را فعال کنید.';

  @override
  String get legacyUid093b28018 => 'دانلود / Refrigerate';

  @override
  String get legacyUi0af149c2ed => 'رمزگذاری';

  @override
  String get legacyUic1f65ddb75 => 'موتور';

  @override
  String get legacyUi49dda3d71a => 'ساعت موتور';

  @override
  String get legacyUi4c9c7856d1 => 'کد 6 عدد وارد کنید';

  @override
  String get legacyUibc96ad8350 =>
      'یک عدد دسیمی با حداکثر 2 مکان دسیمی وارد کنید';

  @override
  String get legacyUib0e59c93d7 => 'یک مقدار قابل اجرا را وارد کنید.';

  @override
  String get legacyUi6d59e6aee7 => 'یک دلیل زیر را از 5 تا 500 شخصیت وارد کنید';

  @override
  String get legacyUi571c7347b7 =>
      'یک دلیل زیر را از 5 تا 500 شخصیت وارد کنید.';

  @override
  String get legacyUi18b809c9fb => 'ارسال دستورالعمل متن';

  @override
  String get legacyUid5cd51c7b9 => 'واردات مبلغ اعتبار';

  @override
  String get legacyUibe7572b6c5 => 'وارد کشور یا منطقه';

  @override
  String get legacyUid148321ad7 => 'کد 6 عدد را وارد کنید';

  @override
  String get legacyUi0d639c50f1 =>
      'کد 6 عدد را که به شما ارسال کرده ایم وارد کنید';

  @override
  String get legacyUi6d1e849865 => 'OTP را به تماس ثبت شده خود ارسال کنید.';

  @override
  String get legacyUied634c4edc =>
      'آدرس ایمیل یا نام کاربر را که برای ثبت نام استفاده شده است وارد کنید. اگر حساب وجود دارد، ما یک لینک بازگرداندن محدود به زمان را ارسال خواهیم کرد.';

  @override
  String get legacyUi1378167d52 => 'رمز عبور خود را وارد کنید';

  @override
  String get legacyUib6334ab817 => 'نام کاربری یا ایمیل خود را وارد کنید';

  @override
  String get legacyUic7fb317725 => 'یکتایی';

  @override
  String get legacyUi04d694e298 => 'شناسه ی فرد';

  @override
  String get legacyUi948542c1d6 => 'اشتباه / انتقادات';

  @override
  String get legacyUic250d77524 => 'جزئیات رویداد';

  @override
  String get legacyUi894b1c749d => 'ID رویداد';

  @override
  String get legacyUif8e451a5d0 => 'رویداد های غیر قابل دسترسی';

  @override
  String get legacyUief09596668 => 'Demo Exit';

  @override
  String get legacyUia689a999a5 => 'پایان';

  @override
  String get legacyUib98d67213b => 'از دست دادن';

  @override
  String get legacyUi57fe01159c => 'تاریخ پایان (مختار)';

  @override
  String get legacyUi1275b51587 => 'تاریخ پایان/ زمان';

  @override
  String get legacyUi6b440cd506 => 'تاریخ پایان';

  @override
  String get legacyUic9f6710324 => 'باید در آینده از دست بدهیم.';

  @override
  String get legacyUif3e4fadb9e => 'خروجی گرفتن';

  @override
  String get legacyUi416a52a386 => 'خروجی گرفتن KML';

  @override
  String get legacyUi09b28aeb8d => 'FCM Token';

  @override
  String get legacyUic2bf1a9df5 => 'FCM آخرین 10';

  @override
  String get legacyUi82da67b211 => 'فیسبوک';

  @override
  String get legacyUi09fef5d8d9 => 'ناموفق';

  @override
  String get legacyUid68666787d => 'میز های شکست خورده';

  @override
  String get legacyUi706b9a59b6 => 'شکست خوردن شهرهای';

  @override
  String get legacyUi6eb9516fdf => 'شکست خوردن کشورها';

  @override
  String get legacyUi4bc4b2e555 => 'عدم دسترسی به جزئیات';

  @override
  String get legacyUia7bc426a05 => 'عدم دسترسی به تمام جزئیات خودرو';

  @override
  String get legacyUia17267ffa7 => 'شکست خوردن کشورها';

  @override
  String get legacyUi6bb1f1d9fb => 'به‌روزرسانی وضعیت ناموفق بود';

  @override
  String get legacyUi1656649117 => 'شکست';

  @override
  String get legacyUib7ef43c84d => 'کد شکست';

  @override
  String get legacyUi41510b1b21 => 'پیام شکست';

  @override
  String get legacyUi8db6a2f1d3 => 'سریع';

  @override
  String get legacyUiadc7ac2ae5 => 'سریع تر';

  @override
  String get legacyUib0f47aaf77 => 'Favicon';

  @override
  String get legacyUi7d9baea15f => 'Favicon به روز رسانی';

  @override
  String get legacyUi2c3cafa4db => 'فایل';

  @override
  String get legacyUi55fee60744 => 'فایل URL در دسترس نیست.';

  @override
  String get legacyUif76f22f075 =>
      'فایل های زیر حدود 10 MB را فراتر از حد می گیرند.';

  @override
  String get legacyUi7e184124be => 'فایل مورد نیاز است.';

  @override
  String get legacyUi36f2202687 => 'فایل باید 10MB یا کمتر باشد.';

  @override
  String get legacyUi937fd74b36 => 'SIM کارت های فیلتر';

  @override
  String get legacyUi15db08d15e => 'فیلتر گزارش‌های فعالیت';

  @override
  String get legacyUi582198fab2 => 'فیلترهای مدیریت';

  @override
  String get legacyUi9911a4c0ed => 'فیلتر دستگاه';

  @override
  String get legacyUi6a7fe2dc2c => 'فیلتر راننده';

  @override
  String get legacyUi5439ccf95d => 'فیلتر جغرافیایی';

  @override
  String get legacyUif1fe9835a2 => 'تیم فیلتر';

  @override
  String get legacyUi8cfc14a859 => 'فیلترهای کاربران';

  @override
  String get legacyUia9d1432d0d => 'فیلترهای خودرو';

  @override
  String get legacyUiaa234fb61d => 'آتش نشانی';

  @override
  String get legacyUib15839eae8 => 'آتش سوزی آغاز شده';

  @override
  String get legacyUi916a78d701 => 'اولا';

  @override
  String get legacyUic617ebad3b => 'حل مشکلات تایید قبل از تست';

  @override
  String get legacyUi4d4e9621c4 => 'ناوگان وضعیت';

  @override
  String get legacyUi1cc8d18151 => 'رمز عبور را فراموش کرده‌اید؟';

  @override
  String get legacyUibaa0e2872d => 'ثبت نام رایگان اعتبار';

  @override
  String get legacyUi236ddee138 => 'از admin';

  @override
  String get legacyUi19fe826cc8 => 'از ایمیل';

  @override
  String get legacyUi64346b483c => 'نام کامل';

  @override
  String get legacyUi9f8ce19bf4 => 'آدرس کامل';

  @override
  String get legacyUieeb692087d => 'نام کامل';

  @override
  String get legacyUifcee5b52cc => 'GMTتصاویر';

  @override
  String get legacyUi590df4df1f => 'GMT Offset باید از +05:30 استفاده کند.';

  @override
  String get legacyUi0933ed5657 => 'GPS مدل';

  @override
  String get legacyUicbb0014411 => 'ایستگاه گاز';

  @override
  String get legacyUifc45f9b7a9 => 'ژنراتور';

  @override
  String get legacyUi549f31c53e => 'راه تولید';

  @override
  String get legacyUidfde035f40 => 'جغرافیایی';

  @override
  String get legacyUi5cdf1dbd7e => 'جغرافیایی';

  @override
  String get legacyUic09b487feb => 'بازی را تکرار کنید';

  @override
  String get legacyUi5442e2b64f => 'Github';

  @override
  String get legacyUi1efbf15894 => 'گروهی از وسایل نقلیه در محدوده ی پایین';

  @override
  String get legacyUiac69db7d02 => 'نقشه رشد';

  @override
  String get legacyUibc4359231d => 'جیمز';

  @override
  String get legacyUifa8a6b01e3 => 'Header کپی';

  @override
  String get legacyUi071c1366b0 => 'دقت بالا استفاده از بیشتر نگاه ها.';

  @override
  String get legacyUi90ccd64974 => 'تاریخچه';

  @override
  String get legacyUic3669ffe53 =>
      'تاریخ نیاز به یک ماشین با IMEI از دورنظر زنده دارد.';

  @override
  String get legacyUi8d4a22ea2b => 'ارزش های تاریخ، اعدادی نیستند.';

  @override
  String get legacyUidbb927867e => 'بیمارستان';

  @override
  String get legacyUi3960ec4ca5 => 'مهمان';

  @override
  String get legacyUiadd03be31a => 'Host، Port و Encryption';

  @override
  String get legacyUi9c4ba7d047 => 'هتل';

  @override
  String get legacyUi1e3beed01c =>
      'مدت زمان نگهداری داده های تاریخی قبل از پاکسازی';

  @override
  String get legacyUi2635a51635 => 'چگونه مدیر در این پلتفرم شناسایی می شود.';

  @override
  String get legacyUi0f053057ee => 'چگونه کاربر در پلتفرم شناسایی می شود.';

  @override
  String get legacyUi077f5f9dad => 'من در حال حاضر یک لینک بازگردانده شده ام';

  @override
  String get legacyUibff7cfa991 => 'ICCID (مقابله انتخابی)';

  @override
  String get legacyUidc7458a51a => 'IMEI برای بارگذاری روزهای تلوتری لازم است.';

  @override
  String get legacyUif4c88fb92e => 'IMEI نیاز به بارگذاری از کارهای خودرو است.';

  @override
  String get legacyUi7e77081c51 => 'IMEI برای ارسال دستورالعمل نیاز دارد.';

  @override
  String get legacyUif44426c787 =>
      'IMEI برای این ماشین موجود نیست. نمایش فقط خلاصه ی نقشه زنده';

  @override
  String get legacyUi8a4b9cf4a9 => 'IMEI ناپدید شدن';

  @override
  String get legacyUi11da2cb7f0 => 'IMSI (مقابله انتخابی)';

  @override
  String get legacyUi716f63b96e => 'آیفون';

  @override
  String get legacyUi7e5a975b6a => 'هویت';

  @override
  String get legacyUi2d40c36445 => 'سوئیچ';

  @override
  String get legacyUif2d738d99c => 'منبع سوختگی';

  @override
  String get legacyUi4157fc56ab => 'تصویر خیلی بزرگ. Max 2 MB.';

  @override
  String get legacyUifcf7141427 => 'تصویر خیلی بزرگ. Max 5 MB بازدید';

  @override
  String get legacyUieeec98db23 => 'صادرات CSV';

  @override
  String get legacyUieebd26ef51 => 'عدم فعالیت - 48 ساعت';

  @override
  String get legacyUi4b631f6984 => 'اطلاعات';

  @override
  String get legacyUi29981bf033 =>
      '◄ توازن اولیه اعتبار به این حساب مدیر اختصاص داده شده است.';

  @override
  String get legacyUi58984ab1ac => 'اعتبارات اولیه';

  @override
  String get legacyUi5721bbef40 => 'Instagram';

  @override
  String get legacyUi9b5ca633e8 => 'اعتبار های حسابداری ناخوشایند';

  @override
  String get legacyUi2ab95a4afe => 'نامدارنده ای که نامشخص است';

  @override
  String get legacyUicfa3e9c7e1 => 'ماده تخمین ایجاد شده است.';

  @override
  String get legacyUi32091e3797 => 'وضعیت اختراع';

  @override
  String get legacyUia430dcf58c => 'جین اسمیت';

  @override
  String get legacyUi049874e4f7 => 'KML بازدید از Clipboard';

  @override
  String get legacyUi62fc561458 => 'درخواست را ادامه دهید';

  @override
  String get legacyUic67dd20ee8 => 'کلید';

  @override
  String get legacyUi52c4afe84f => 'دانلود';

  @override
  String get legacyUid1c69a859a => 'آخرین';

  @override
  String get legacyUi43df3046ba => 'آخرین تغییرات';

  @override
  String get legacyUi7a78ad49d8 => 'درآمد ماه گذشته';

  @override
  String get legacyUicec3d948d9 => 'آخرین پرداخت';

  @override
  String get legacyUiada1b72559 => 'آخرین چک';

  @override
  String get legacyUi43dab84ff6 => 'آخرین Login';

  @override
  String get legacyUib916a123cc => 'درآمد ماه گذشته';

  @override
  String get legacyUi76c1ed9309 => 'هفته گذشته';

  @override
  String get legacyUieb3a622ae8 => 'طولانی / Long';

  @override
  String get legacyUi1e5421b5bc => 'لاتین / Lng';

  @override
  String get legacyUidecd7ca800 => 'آخرین';

  @override
  String get legacyUiefaed3a1b0 =>
      'بلیط را بگذارید تا رمز عبور فعلی را حفظ کنید';

  @override
  String get legacyUib8100f5ba8 => 'کتابخانه';

  @override
  String get legacyUi3229609e15 => 'مجوز';

  @override
  String get legacyUi99929a05d8 => 'مجوز ممنوع';

  @override
  String get legacyUi7452738cf9 => 'مجوز صادر شده';

  @override
  String get legacyUibbe96bcfaa => 'مجوز استفاده شده';

  @override
  String get legacyUib957e7bd7b => 'مجوز ممنوع';

  @override
  String get legacyUiee92c8a4b6 => 'مجوز';

  @override
  String get legacyUi6731d7cd1a => 'نور Logo';

  @override
  String get legacyUi6a1c6c8807 => 'دانلود Logo Update';

  @override
  String get legacyUi24d948e4bd => 'محدودیت';

  @override
  String get legacyUied1ed2b68d => 'لینک کپی شده';

  @override
  String get legacyUi36d1b59b88 =>
      'اتصال ماشین به یک کاربر اولیه، GPS دستگاه و برنامه قیمت.';

  @override
  String get legacyUi6b6390a441 => 'لینکدین';

  @override
  String get legacyUi4ac08d16b8 => 'دانلود پیام های قبلی';

  @override
  String get legacyUidfe60ca92e => 'بارگذاری بیشتر';

  @override
  String get legacyUifc53db81a0 => 'دانلود بیشتر از سرور';

  @override
  String get legacyUi949d7ee41c => 'بارگیری بزرگسالان';

  @override
  String get legacyUi6db90a0ab6 => 'بارگذاری';

  @override
  String get legacyUi326ad2f9f8 => 'حمل و نقل از وسایل نقلیه';

  @override
  String get legacyUi8936529136 => 'حمل و نقل از وسایل موجود';

  @override
  String get legacyUi9f1e0ce448 => 'دانلود اسناد';

  @override
  String get legacyUide261e9b89 => 'لوکس بارگذاری';

  @override
  String get legacyUi324989adf0 => 'در حال بارگذاری حسگرها';

  @override
  String get legacyUid219c68101 => 'مکان';

  @override
  String get legacyUi2350df02c2 => 'Log جزئیات';

  @override
  String get legacyUiaacbd6aa68 => 'ثبت نام ID';

  @override
  String get legacyUia3d749050e => 'Login به عنوان کاربر';

  @override
  String get legacyUi31a519ee99 =>
      'Login، Password یا تغییر وضعیت حساب در اینجا ظاهر خواهد شد.';

  @override
  String get legacyUi16b583cf21 => 'دانلود نامناسب';

  @override
  String get legacyUi4c57f0c88d => 'لندن';

  @override
  String get legacyUi3bf98fa618 => 'مارک خواندن';

  @override
  String get legacyUia95e85aed5 => 'مککس';

  @override
  String get legacyUi35f72dc38d => 'Max سرعت';

  @override
  String get legacyUi03a68b7d8b => 'استفاده از حافظه';

  @override
  String get legacyUi68f4145fee => 'پیام';

  @override
  String get legacyUi54a144c1dd => 'ارسال پیام';

  @override
  String get legacyUi23b9e4546e => 'مدیر نیروی دریایی خود را اینجا ارسال کنید.';

  @override
  String get legacyUi8d546a6dea => 'هدف';

  @override
  String get legacyUi251edc0eb5 => 'فراداده';

  @override
  String get legacyUic0b8960edf => 'متاژیک کپی';

  @override
  String get legacyUi7eb0cee888 => 'من';

  @override
  String get legacyUib6bcd4535a => 'حداقل ۳ نویسه…';

  @override
  String get legacyUi925c181c00 => 'حداقل 6 شخصیت';

  @override
  String get legacyUi092f99ea11 => 'دقیقه ها';

  @override
  String get legacyUib1d7024593 => 'موبایل';

  @override
  String get legacyUia0d9c28a1e => 'موبایل (مختار)';

  @override
  String get legacyUi5968acfb01 => 'شماره موبایل';

  @override
  String get legacyUic242b24d94 => 'Mobile Prefix را انتخاب کنید';

  @override
  String get legacyUi802cdad736 => 'موبایل push';

  @override
  String get legacyUi00618b3856 =>
      'تلفن همراه و ایمیل برای ارتباط استفاده می شود.';

  @override
  String get legacyUi5d96299833 => 'شماره تلفن همراه (مختار)';

  @override
  String get legacyUi2ab961738f => 'موبایل پیشکسوت';

  @override
  String get legacyUi90ee975346 => 'پیشگام موبایل (مختار)';

  @override
  String get legacyUiaa6630b79b => 'دانلود فایل Push Request';

  @override
  String get legacyUia1e34f9157 => 'بیشتر فعالیت ها';

  @override
  String get legacyUi86c0a35ec8 => 'گزینه های بیشتر';

  @override
  String get legacyUi69d9f3e5ae => 'موزه';

  @override
  String get legacyUi4ff2aa7688 => 'بلیط های من';

  @override
  String get legacyUi2e65b706ae => 'نام و کد مورد نیاز است.';

  @override
  String get legacyUi1eee3afea2 => 'مسیریابی';

  @override
  String get legacyUiccfb5f0286 => 'جدید POI';

  @override
  String get legacyUi4894cb39ee => 'رمز عبور جدید';

  @override
  String get legacyUidcaa5db473 => 'بلیط جدید';

  @override
  String get legacyUib85e445f60 => 'کاربران جدید';

  @override
  String get legacyUia273c96341 => 'ماشین جدید';

  @override
  String get legacyUie0725b6664 => 'New ژئوفنس';

  @override
  String get legacyUif39fa269a9 => 'New مسیر';

  @override
  String get legacyUi395e182389 => 'کاربران جدید در اینجا ظاهر خواهند شد.';

  @override
  String get legacyUi2213317245 => 'ماشین های جدید در اینجا عرضه می شوند.';

  @override
  String get legacyUi4bfc194b68 => 'صفحه بعدی';

  @override
  String get legacyUi1097b553dc => 'شب';

  @override
  String get legacyUi4276e6ab2a => 'بدون داده';

  @override
  String get legacyUi3de93f521b => 'بدون دستگاه';

  @override
  String get legacyUi79858167e6 => 'هنوز هم هیچ وقت';

  @override
  String get legacyUia434e9985c => 'ارائه دهنده نیست';

  @override
  String get legacyUi7094ba4f01 =>
      'بدون تعهدات فعال. سفرهای جدید در اینجا ظاهر می شوند هنگامی که dispatch آنها را اختصاص می دهد.';

  @override
  String get legacyUia9206f399a => 'بدون گزارش‌های فعالیت';

  @override
  String get legacyUi8bd5b910e5 => 'گزارش‌های فعالیت یافت نشد';

  @override
  String get legacyUic38a37a193 => 'هیچ فعالیتی با فیلترهای شما مطابقت ندارد.';

  @override
  String get legacyUibff9905096 => 'هنوز هیچ فعالیت ثبت نشده است.';

  @override
  String get legacyUi0f5cca70f8 => 'مدیر یافت نشد';

  @override
  String get legacyUi31d3df94ab => 'مدیر یافت نشد';

  @override
  String get legacyUic0d322c2b0 => 'هیچ اطلاعاتی از adoption';

  @override
  String get legacyUie5d64448e5 => 'هشدارها';

  @override
  String get legacyUi501176c9f8 => 'بدون تحلیل اطلاعات';

  @override
  String get legacyUi63f5349bb8 => 'هیچ کاربر اختصاص داده نشده';

  @override
  String get legacyUi852751d61f => 'بدون ماشین های اختصاصی';

  @override
  String get legacyUi7546829892 => 'هیچ فعالیت حسابداری یافت نشد';

  @override
  String get legacyUi657275c0c1 => 'هیچ شهر برای این کشور در دسترس نیست';

  @override
  String get legacyUia130e0f01b => 'هیچ فرماندهی تاریخ';

  @override
  String get legacyUi92db635f14 => 'هنوز دستورالعمل نداریم';

  @override
  String get legacyUi14a4bfc72c => 'این ماه هیچ سفر کامل نشده است.';

  @override
  String get legacyUiee9c2e1df0 => 'نه کنفریزی';

  @override
  String get legacyUic3017a3316 => 'هنوز حرف زدن نداریم';

  @override
  String get legacyUic140165b8f => 'هنوز تاریخچه اعتبار نداریم';

  @override
  String get legacyUic8114767e8 => 'بدون Dashboard تنظیم شده';

  @override
  String get legacyUi7be70212b0 =>
      'هیچ اطلاعات روز و شب برای این بخش وجود ندارد.';

  @override
  String get legacyUi2a4eb69350 => 'جزئیات نیست';

  @override
  String get legacyUi03ca0261ac => 'بدون دستگاه';

  @override
  String get legacyUi893d388d16 =>
      'هیچ دستگاهی برای این ماشین اختصاص داده نشده است.';

  @override
  String get legacyUi8386fe15ef => 'هیچ سند';

  @override
  String get legacyUi017ce6604c => 'هیچ سندی که بالا رفته';

  @override
  String get legacyUiec7eb3c93e => 'بدون اسناد آپلود شد yet.';

  @override
  String get legacyUi54e1079e44 =>
      'هنوز هیچ اسناد. اولین فایل خود را با استفاده از دکمه ی اپلیکیشن بالا ببرید.';

  @override
  String get legacyUia419748e62 => 'هیچ فعالیت راننده یافت نشد';

  @override
  String get legacyUi98e6629503 =>
      'هیچ نوع سند راننده را تنظیم نمی کند. از مدیر خود بخواهید یکی را اضافه کند.';

  @override
  String get legacyUi36f5cbf894 => 'بدون سند راننده';

  @override
  String get legacyUic5dc9718a6 => 'بدون رانندگان';

  @override
  String get legacyUi7a127d70b3 => 'راننده های موجود نیست';

  @override
  String get legacyUi9c8198d34d => 'راننده یافت نشد';

  @override
  String get legacyUi208ffc64d1 => 'هیچ جزئیات رویداد یافت نشد';

  @override
  String get legacyUiec11a02374 =>
      'هیچ اتفاقی برای طیف تاریخ و فیلتر های انتخاب شده وجود ندارد.';

  @override
  String get legacyUia48cbba615 => 'هیچ اتفاقی یافت نشد';

  @override
  String get legacyUi81ab95b9f0 => 'هنوز هیچ رویداد';

  @override
  String get legacyUi774a252215 => 'هیچ فایل در دسترس نیست';

  @override
  String get legacyUi35f65e1e57 => 'هیچ جغرافیایی در دسترس نیست.';

  @override
  String get legacyUi019549899f => 'هنوز جغرافیایی نداریم';

  @override
  String get legacyUi5358cec56d => 'هیچ نقطه تاریخ';

  @override
  String get legacyUia0ed9c8031 => 'هیچ نقطه تاریخی برای این بخش وجود ندارد.';

  @override
  String get legacyUi8bf09d954a => 'هیچ خودروهای متصل در دسترس نیست';

  @override
  String get legacyUif48787eb30 => 'هیچ رگ های یافت شده';

  @override
  String get legacyUi6b68d448a0 => 'هیچ صفحه ای برای این ماشین یافت نشد';

  @override
  String get legacyUic7462a9dac => 'هنوز هیچ رگ';

  @override
  String get legacyUi1db215fbaa => 'هیچ بازی برای جستجو شما وجود ندارد.';

  @override
  String get legacyUia734fde29a => 'هیچ وقت متناوب نمی شود';

  @override
  String get legacyUi2d928306c1 => 'بدون رانندگان متعادل';

  @override
  String get legacyUid6e8839481 => 'هیچ جغرافیایی در برابر جغرافیای';

  @override
  String get legacyUif6830db2e7 => 'هیچ رگ های متفاوتی';

  @override
  String get legacyUi748bd377da => 'هیچ ریکارډی متفق';

  @override
  String get legacyUi6590e5eab8 => 'هیچ راهی متفاوتی';

  @override
  String get legacyUid17e9558cf => 'هیچ گونه مقایسه با کاربران زیر';

  @override
  String get legacyUif1d8690cd7 =>
      'هیچ خودرو مطابقتی پیدا نکرد. یک جستجو یا فیلتر متفاوت را امتحان کنید.';

  @override
  String get legacyUic04921f8d9 => 'هنوز پیام نداریم';

  @override
  String get legacyUi2449a03436 => 'بدون اطلاعات مد';

  @override
  String get legacyUi50806db52e => 'هیچ تنظیمات اطلاع رسانی یافت نشد';

  @override
  String get legacyUic1f531f996 => 'هیچ پرداخت یافت نشد';

  @override
  String get legacyUiaf4a7f06d0 => 'هیچ برنامه ای یافت نشد';

  @override
  String get legacyUi4ae157aff3 => 'هشدار های اخیر وجود ندارد.';

  @override
  String get legacyUi26776d0320 => 'هیچ کاربر جدید';

  @override
  String get legacyUi42ec1ecf96 => 'بدون ماشین های جدید';

  @override
  String get legacyUi9833364a35 => 'هیچ مسیر در دسترس نیست.';

  @override
  String get legacyUid233dd5d9f => 'هنوز راه ها نیستند';

  @override
  String get legacyUic9bfb1492b => 'فعالیت امنیتی یافت نشد';

  @override
  String get legacyUid07b6b93d6 => 'بدون انتخاب خودرو';

  @override
  String get legacyUi5653bf7251 => 'هیچ سایز سینسر برای این رده وجود ندارد.';

  @override
  String get legacyUi1ef59c9c2b => 'بدون حسگرها';

  @override
  String get legacyUi3c30b80f16 => 'هیچ سینسر برای این خودرو طراحی نشده است.';

  @override
  String get legacyUicbae766d34 => 'هیچ فعالیت تنظیمات یافت نشد.';

  @override
  String get legacyUicd0c79d188 => 'اشتراک گذاری لینک';

  @override
  String get legacyUi9eac2f6695 => 'هیچ کشور برای این کشور در دسترس نیست';

  @override
  String get legacyUid05ab60501 => 'هیچ اطلاعاتی';

  @override
  String get legacyUi4b78e836ec => 'هیچ کاربر زیر';

  @override
  String get legacyUib30adf9758 => 'هیچ کاربر زیر در دسترس نیست';

  @override
  String get legacyUi3a1fa8f145 => 'هیچ عضو تیم یافت نشد';

  @override
  String get legacyUi12c6f10a41 => 'جزئیات تلسمی یافت نشده';

  @override
  String get legacyUi429d6e6ece => 'هیچ صفحه نمایش تلوزیون یافت نشد';

  @override
  String get legacyUiea04e18b66 => 'هیچ دارایی برای این بخش وجود ندارد.';

  @override
  String get legacyUi48d2d8da35 => 'هیچ معامله ای';

  @override
  String get legacyUid60c045dd2 => 'هیچ معامله ای یافت نشد';

  @override
  String get legacyUif794b6c6d1 => 'هنوز معامله ای نداریم';

  @override
  String get legacyUi8d92589518 => 'اطلاعاتی از روند';

  @override
  String get legacyUi7d3e5f72b8 => 'هیچ تری در این دیدگاه وجود ندارد.';

  @override
  String get legacyUib4c96ae04e => 'هیچ کاربر غیر مرتبط یافت نشد';

  @override
  String get legacyUi4b3155e704 =>
      'هیچ کاربر بدون لینک با جستجوی شما مطابقت ندارد.';

  @override
  String get legacyUid9c71203a5 =>
      'هیچ اطلاعات استفاده برای طیف انتخاب شده وجود ندارد.';

  @override
  String get legacyUic4b060bd59 => 'هیچ کاربر';

  @override
  String get legacyUi5cc2b29f54 => 'هیچ کاربر اختصاص داده نشده';

  @override
  String get legacyUi3b614a59c7 => 'هیچ کاربر در دسترس نیست';

  @override
  String get legacyUi612eb3c64c => 'هیچ کاربر یافت نشد';

  @override
  String get legacyUie611ef5702 => 'کاربران پیدا نشد';

  @override
  String get legacyUif800dfd722 =>
      'هیچ مارک GPS یا علامت متوقف قابل اجرا را باز نمی کند.';

  @override
  String get legacyUib96ee669b0 => 'هیچ فعالیت خودرو یافت نشد';

  @override
  String get legacyUi748eafd21d => 'بدون وسایل نقلیه';

  @override
  String get legacyUi8fbc8deb7a =>
      'در حال حاضر هیچ ماشین در نقشه دیده نمی شود.';

  @override
  String get legacyUi72ed5bbcdf =>
      'تاکنون هیچ ماشین ای به دست نیاورده نشده است.';

  @override
  String get legacyUi7223e6b8cb => 'بدون وسایل نقلیه assigned.';

  @override
  String get legacyUiac0e4dbd5b => 'هیچ ماشین موجود';

  @override
  String get legacyUic578cfdbd5 => 'وسایل نقلیه یافت نشد';

  @override
  String get legacyUie1de5f8ce2 => 'هیچ خودرو با جستجوی شما مطابقت ندارد.';

  @override
  String get legacyUia41b297cf1 => 'هیچ اطلاعاتی از هفته های مقایسه ای';

  @override
  String get legacyUi35163920f3 => 'هیچ widgetی متصل به';

  @override
  String get legacyUi45e118d056 => 'معمول';

  @override
  String get legacyUif8e45b2be2 => 'شمال';

  @override
  String get legacyUi2c924e3088 => 'نوار';

  @override
  String get legacyUi2fd5716446 => 'برچسب ها (مختار)';

  @override
  String get legacyUicf62dbc83d => 'برچسب ها / Description';

  @override
  String get legacyUi3e56dbb775 => 'یادداشت های مربوط به این سند';

  @override
  String get legacyUi7faf33fcca => 'هیچ چیز برای صادرات';

  @override
  String get legacyUi76544814eb => 'اقدام اطلاع رسانی';

  @override
  String get legacyUi4eb32de6c9 =>
      'تنظیمات اطلاع رسانی با موفقیت ذخیره شده است.';

  @override
  String get legacyUi8ca2cb9290 => 'کیلومترشمار';

  @override
  String get legacyUi6c3a72eaf6 => 'دفتر';

  @override
  String get legacyUi63f34dd211 => 'پیرمرد';

  @override
  String get legacyUi35c5d4307a => 'رده های قدیمی';

  @override
  String get legacyUi9f8f7411e8 => 'یک یا چند خودرو انتخاب شده غیرفعال هستند.';

  @override
  String get legacyUie81cd61ea1 => 'فقط خودروهای کاربران اختصاص داده می شود.';

  @override
  String get legacyUicf9b77061f => 'باز';

  @override
  String get legacyUi8f5f529938 => 'باز کردن / Save';

  @override
  String get legacyUi55d00c31ab => 'باز وسایل نقلیه';

  @override
  String get legacyUicc6b7ec50c => 'دانلود بازی های شکست ناپذیر CSV';

  @override
  String get legacyUi99bd9c01d7 => 'OpenVTS گزارش';

  @override
  String get legacyUic1b94f880c => 'مقدار انتخابی';

  @override
  String get legacyUi7afdcf3257 => 'ایمیل انتخابی';

  @override
  String get legacyUic553137ef5 => 'انتخاب موبایل';

  @override
  String get legacyUi410d481882 => 'نوارهای انتخابی';

  @override
  String get legacyUi4f8f9c2bba => 'دریافت یا نوسان انتخابی';

  @override
  String get legacyUi3494a60f96 => 'نام کاربری اختیاری';

  @override
  String get legacyUia493c04fb5 => 'انتخابی: حداقل 3 شخصیت وارد کنید';

  @override
  String get legacyUi6bf5da9c08 => 'گزینه های';

  @override
  String get legacyUidefe0db589 => 'دستورالعمل';

  @override
  String get legacyUi6e6a6f2086 => 'سایر';

  @override
  String get legacyUi4bed336194 => 'تولید';

  @override
  String get legacyUi9e339da256 => 'سرعت فراوان امکان پذیر';

  @override
  String get legacyUi0efc2e6be4 => 'نگاهی به';

  @override
  String get legacyUi3e90e4cbf4 => 'مالکیت';

  @override
  String get legacyUi07afcc61d8 => 'بسته بندی نوع';

  @override
  String get legacyUif92c24e8df => 'پارک';

  @override
  String get legacyUi07ba1bef85 => 'حزب';

  @override
  String get legacyUi8be3c943b1 => 'رمز عبور';

  @override
  String get legacyUi408255ed02 => 'رمز عبور (مطالبانه)';

  @override
  String get legacyUi092a16e7af => 'رمز عبور تغییر';

  @override
  String get legacyUi47fa528931 => 'رمز عبور تغییر کرد';

  @override
  String get legacyUi3efdbb2011 => 'رمز عبور به‌روزرسانی شد!';

  @override
  String get legacyUi8ac0c75d5e =>
      'لینک کامل یا تیکن را از ایمیل خود نصب کنید. لینک های بازگرداندن یکبار استفاده می شوند و به طور خودکار پایان می گیرند.';

  @override
  String get legacyUi5616b61bb7 => 'پایتخت JSON';

  @override
  String get legacyUif8c3596eab => 'Payload باید JSON object باشد.';

  @override
  String get legacyUi23b35c414a => 'روش پرداخت';

  @override
  String get legacyUi670d2a76c7 => 'روش پرداخت *';

  @override
  String get legacyUi662210d869 => 'روش پرداخت تقسیم بندی';

  @override
  String get legacyUia629fd8a2e => 'نوع پرداخت';

  @override
  String get legacyUi43f8c9c90f => 'فعالیت پرداخت در اینجا ظاهر خواهد شد.';

  @override
  String get legacyUi8fbf2ec0dd => 'روش پرداخت';

  @override
  String get legacyUi653c04fc42 =>
      'تقسیم حالت پرداخت برای این طیف در دسترس نیست.';

  @override
  String get legacyUidbc3c0ca72 => 'پرداخت ثبت شده';

  @override
  String get legacyUi197b45d161 => 'پرداخت reference';

  @override
  String get legacyUi96f608c16c => 'در انتظار';

  @override
  String get legacyUid1240d2832 => 'شکست / Failed';

  @override
  String get legacyUi9126c119ae => 'انتظار پرداخت';

  @override
  String get legacyUib4ebfb2f75 => 'پرداخت های منتظره';

  @override
  String get legacyUi167a47ff3e => 'انجام شده توسط';

  @override
  String get legacyUi1785713451 => 'اجازه';

  @override
  String get legacyUid06d555709 => 'مجوزهای';

  @override
  String get legacyUi1e99c04657 => 'مجوز های جدید';

  @override
  String get legacyUi0219adf447 => 'اطلاعات شخصی و آدرس';

  @override
  String get legacyUib1b9e59387 => 'اطلاعات شخصی';

  @override
  String get legacyUi77064d5265 => 'تلفن';

  @override
  String get legacyUi26730cddc4 => 'پیتر CSV';

  @override
  String get legacyUif2c5ca7b8c => 'کد پستی';

  @override
  String get legacyUifd25c49d56 => 'کد پستی (optional)';

  @override
  String get legacyUiae2f98a099 => 'برنامه';

  @override
  String get legacyUiec0632cbbf => 'برنامه نام';

  @override
  String get legacyUi2b366a2f95 => 'برنامه قیمت';

  @override
  String get legacyUi7f97f6a268 => 'برنامه ای که ساخته و انتخاب شده';

  @override
  String get legacyUi2db331cefa => 'پرداخت';

  @override
  String get legacyUi7d86677521 => 'شماره پرداخت';

  @override
  String get legacyUia6b7aa4d9c => 'شماره ی صفحه (مختار)';

  @override
  String get legacyUif2ce282e2d => 'شماره پرداخت';

  @override
  String get legacyUi09d9c23846 => 'شماره ی صفحه (مختار)';

  @override
  String get legacyUi123a7f2fcc => 'پلی استراتژی';

  @override
  String get legacyUi16596c477e => 'رفتار پلتفرم، ثبت نام، جغرافیایی و حفظ.';

  @override
  String get legacyUid095e279b3 =>
      'لطفا قبل از ادامه، زمینه های نشان داده شده را اصلاح کنید.';

  @override
  String get legacyUi51668149ea => 'لطفا یک مدیر را انتخاب کنید.';

  @override
  String get legacyUife035157cd => 'بندر';

  @override
  String get legacyUi16c2eb4dbb => 'بندرها';

  @override
  String get legacyUib629d4165b => 'کد پست / ZIP';

  @override
  String get legacyUib86b6a2b3b => 'کد پست (مختار)';

  @override
  String get legacyUi90eceb016c => 'پیشکسوت';

  @override
  String get legacyUif1fbb2b43d => 'پیش بینی';

  @override
  String get legacyUiba3e0b4a86 => 'پیش بینی به روز رسانی';

  @override
  String get legacyUi81f547195b => 'صفحه قبلی';

  @override
  String get legacyUi3e8248e32e => 'قیمت';

  @override
  String get legacyUi15ac0c0a27 => 'برنامه قیمت';

  @override
  String get legacyUid3dcce7d10 => 'رنگ اصلی';

  @override
  String get legacyUi170f443f36 => 'کاربران اصلی';

  @override
  String get legacyUia1055f11a9 => 'رنگ اصلی';

  @override
  String get legacyUic1ee865b42 => 'رنگ اصلی (Hex)';

  @override
  String get legacyUi0554f68465 => 'کاربران اصلی';

  @override
  String get legacyUi1e5947a051 =>
      'کاربر اولیه، دستگاه، نوع خودرو و طرح قیمت مورد نیاز است.';

  @override
  String get legacyUi886cbff9d9 => 'اولویت';

  @override
  String get legacyUi7e7302bb73 => 'پروفایل هنوز نصب نشده است.';

  @override
  String get legacyUi5049e8f42b => 'عکس پروفایل جدید';

  @override
  String get legacyUi49ba5b4d7b => 'صفحه نمایش پروفایل غیر قابل دسترسی';

  @override
  String get legacyUibcf7629607 => 'پروفایل به‌روزرسانی شد.';

  @override
  String get legacyUibda244507b =>
      'تغییر پروفایل، شرکت یا تنظیمات در اینجا ظاهر خواهد شد.';

  @override
  String get legacyUi204be1a53a => 'پروژه';

  @override
  String get legacyUi5c620cdb78 => 'نوع اثبات';

  @override
  String get legacyUi1ed77c3f7f => 'پروتکل';

  @override
  String get legacyUi7ceee3f361 => 'ارائه دهنده';

  @override
  String get legacyUi767359109d => 'ارائه دهنده REF';

  @override
  String get legacyUi8d80f9c731 => 'پوشش ارائه دهنده پایان می یابد';

  @override
  String get legacyUi8a87202949 => 'URL به هیچ وجه قابل استفاده نیست.';

  @override
  String get legacyUi411c13db3b => 'ثبت نام عمومی و استقبال اعتبارات.';

  @override
  String get legacyUicf0a64d03d =>
      'دانلود کنید و دوباره از پروفایل خود استفاده کنید.';

  @override
  String get legacyUic8f58b21ae =>
      'برای بازسازی یا اضافه کردن یک راننده جدید، آن را کشید.';

  @override
  String get legacyUi011bc421c2 => 'دانلود یا ایجاد یک کاربر جدید';

  @override
  String get legacyUi6a599877d7 => 'چوب';

  @override
  String get legacyUia16c5bbe4b => 'راند';

  @override
  String get legacyUida433cd41e => 'Raw';

  @override
  String get legacyUice09c15f57 => 'بسته های Raw';

  @override
  String get legacyUia3ccb33027 => 'ربات';

  @override
  String get legacyUi2af51c3e17 => 'بازگرداندن رمز عبور';

  @override
  String get legacyUi852b438f91 => 'خواندن';

  @override
  String get legacyUid14d593883 => 'همه بخوانید';

  @override
  String get legacyUi00db810078 => 'دلیل اصلاحات';

  @override
  String get legacyUid4835a2d13 => 'دلیل افزایش مقدار (5-500 شخصیت)';

  @override
  String get legacyUi03c3ccd3ff => 'هشدار های اخیر';

  @override
  String get legacyUi3abf211c93 => 'پرداخت های اخیر';

  @override
  String get legacyUi93c62de33f => 'کاربران اخیر';

  @override
  String get legacyUi6b33999078 => 'خودروهای اخیر';

  @override
  String get legacyUi790a1b9e7b =>
      'فعالیت اخیر در اینجا ظاهر خواهد شد هنگامی که پشتیبان آن را بازگرداند.';

  @override
  String get legacyUic1541851a1 => 'فعالیت های اخیر خدمات';

  @override
  String get legacyUi204110a010 =>
      'کاربران اخیر در اینجا به صورت کلی در نظر گرفته می شوند.';

  @override
  String get legacyUida67fde0f7 => 'اخیراً';

  @override
  String get legacyUi7df7c0bb40 => 'دریافت ایمیل';

  @override
  String get legacyUi8ee92c936a => 'کاربر / User';

  @override
  String get legacyUi6577ced3c0 => 'پرداخت ریکارډ';

  @override
  String get legacyUib19313692e => 'ثبت شده توسط';

  @override
  String get legacyUi471b94d402 => 'انجام دوباره';

  @override
  String get legacyUidb1c784524 => 'مرجع';

  @override
  String get legacyUic9dc8442d5 => 'مرجع (optional)';

  @override
  String get legacyUie3039b8476 => 'مرجع (optional)';

  @override
  String get legacyUid8b2ee1dcd => 'طول max 200';

  @override
  String get legacyUi7a8e2a362c => 'این مطلب باید 100 شخصیت یا کمتر باشد.';

  @override
  String get legacyUi483e715402 => 'مدیریت تازه سازی';

  @override
  String get legacyUif2b5787c06 => 'بازخوانی داشبورد';

  @override
  String get legacyUie75f05fced => 'رانندگان تازه';

  @override
  String get legacyUiebbc55f9ce => 'تاریخچه ی تجدید نظر';

  @override
  String get legacyUid0512701b2 => 'تجدید نظر در مورد Inventory';

  @override
  String get legacyUif6cf59106a => 'تازه سازی پیام ها';

  @override
  String get legacyUid7cb2b4eea => 'گزینه های گزارش تازه سازی';

  @override
  String get legacyUi323540a087 => 'تنظیمات تجدید نظر';

  @override
  String get legacyUiade15a52e2 => 'وضعیت تازه سازی';

  @override
  String get legacyUie4d3b8b5ff => 'تیم Refresh';

  @override
  String get legacyUi12f92ceb6e => 'ترافیک تازه سازی';

  @override
  String get legacyUi3367ca735f => 'تجدید نظر معاملات';

  @override
  String get legacyUi892f6f322d => 'استفاده از Refresh User';

  @override
  String get legacyUidf50facb6a => 'تازه سازی خودرو';

  @override
  String get legacyUid42d9c1932 => 'دانلود ویجت های تازه';

  @override
  String get legacyUia844fcf834 => 'ثبت نام';

  @override
  String get legacyUi9aba73febb => 'ثبت نام آخرین 10';

  @override
  String get legacyUic498221a5a => 'تاریخ ثبت نام';

  @override
  String get legacyUi20e264f6a1 => 'متوقف کردن مرتبط';

  @override
  String get legacyUi62d14389b3 => 'دانلود انواع فایل های جدید';

  @override
  String get legacyUia2653dac4a => 'توجه';

  @override
  String get legacyUie963907dac => 'حذف';

  @override
  String get legacyUi0fcc6594fc => 'حذف attachment';

  @override
  String get legacyUi48666118ca => 'حذف MetaData Roo';

  @override
  String get legacyUif96ba1e583 =>
      'آیا از این راننده به صورت رسمی استفاده می شود؟';

  @override
  String get legacyUi0165f7088a => 'بازسازی';

  @override
  String get legacyUib219a06163 => 'خودروهای جدید';

  @override
  String get legacyUi4913250b6c => 'پوشش سالانه جدید';

  @override
  String get legacyUif192fe3e94 => 'بازسازی سالانه ی پوشش';

  @override
  String get legacyUi1cce449350 => 'به مدت یک بار تا 100 خودرو را بازسازی کنید';

  @override
  String get legacyUi714c2b126f => 'تا 100 خودرو را در یک زمان بازسازی کنید.';

  @override
  String get legacyUibb47b991fe => 'درخواست های تجدید نظر';

  @override
  String get legacyUiac2377c0dd => 'سرعت بازسازی';

  @override
  String get legacyUi5cc45fda55 =>
      'پاسخ ها در اینجا به صورت یک بار شروع گفتگو می شود.';

  @override
  String get legacyUid7a41420c8 =>
      'پاسخ ها در اینجا به صورت یک بار شروع گفتگو با بلیط ظاهر خواهد شد.';

  @override
  String get legacyUi1f21d9edca => 'پاسخ خیلی طولانی است.';

  @override
  String get legacyUi4c7c79f6a9 => 'پاسخ پیام لازم است.';

  @override
  String get legacyUic9e8dd4159 => 'پاسخ به موفقیت فرستاده شد.';

  @override
  String get legacyUi5ce1bacd48 => 'پاسخ ارسال شده است.';

  @override
  String get legacyUi49072e5767 => 'پاسخ دادن به (مقصد)';

  @override
  String get legacyUi6e2c712363 => 'گزارش موضوع';

  @override
  String get legacyUi0ca4fce136 => 'گزارش نوع';

  @override
  String get legacyUi4857497af3 => 'درخواست لینک جدید Reset';

  @override
  String get legacyUida30a140cc => 'درخواست بازسازی خودرو';

  @override
  String get legacyUic26bf60fed => 'درخواست';

  @override
  String get legacyUi1d3cb8a962 => 'کد بازگرداندن';

  @override
  String get legacyUi56553100b0 => 'دانلود Filter';

  @override
  String get legacyUibb02ea158c => 'لینک یا Token را بازگردانید';

  @override
  String get legacyUi3ddc852b26 => 'بازگرداندن شمال';

  @override
  String get legacyUi5c4bc97ee5 => 'بازنشانی رمز عبور';

  @override
  String get legacyUi4f21821190 => 'پاسخ';

  @override
  String get legacyUi966ea65ee9 => 'پاسخ هیکس';

  @override
  String get legacyUi3585d7553d => 'رستوران';

  @override
  String get legacyUiab6d02bfbb => 'محدودیت توسط مدیر شما';

  @override
  String get legacyUic7199d9e95 => 'بازداشت';

  @override
  String get legacyUi9393bfa8e2 => 'مدت حفظ';

  @override
  String get legacyUibf1c27deea => 'دانلود ترافیک ارز';

  @override
  String get legacyUi2e84dd3c7d => 'ثبت نام RETRY';

  @override
  String get legacyUic507a566fc => 'جغرافیایی با دقت برگردانده';

  @override
  String get legacyUi7148d08646 => 'ریپل';

  @override
  String get legacyUic3f104d136 => 'نقش';

  @override
  String get legacyUib1b392607d => 'رنج';

  @override
  String get legacyUi26c35575bf => '- سوار کردن سینسر';

  @override
  String get legacyUiba51f0a9fa => 'جستجو در تاریخ را اجرا کنید';

  @override
  String get legacyUia84c30c93c => 'راه رفتن پاکسازی';

  @override
  String get legacyUibd4e4bc9f2 => 'SIM شماره';

  @override
  String get legacyUi135447fb8f => 'SIM فقط';

  @override
  String get legacyUi3454bbef7f => 'SIM ارائه دهنده';

  @override
  String get legacyUi0366e95ddf => 'SIM ارائه دهنده (مختار)';

  @override
  String get legacyUi4636ab9e9a => 'SIM صفحه جدید منتشر شد';

  @override
  String get legacyUi12897d0b88 => 'SIM وضعیت';

  @override
  String get legacyUi1f4f5e7e3c => 'SMTP حساب کاربری';

  @override
  String get legacyUi7d08205aa6 => 'SMTP بازدید از ذخیره شده';

  @override
  String get legacyUia70c3bcf1d => 'San Francisco';

  @override
  String get legacyUi340bbc7875 => 'ماهواره‌ها';

  @override
  String get legacyUidb95397447 => 'دانلود .kml';

  @override
  String get legacyUifa2984b367 => 'ذخیره تغییرات';

  @override
  String get legacyUi78fe0922d6 => 'شرکت نجات';

  @override
  String get legacyUic6606cd51c => 'ذخیره Config';

  @override
  String get legacyUi909bf3e807 => 'حفاظت از پروفایل';

  @override
  String get legacyUif2f3d66a79 => 'مدرسه';

  @override
  String get legacyUid09c8bca28 => 'جستجو SIM شماره…';

  @override
  String get legacyUiabddbf1811 => 'جستجو در مورد فعالیت های لیورپول…';

  @override
  String get legacyUi9a99566535 => 'فعالیت های جستجو…';

  @override
  String get legacyUi1321daf435 => 'جستجو برای رانندگان اختصاص داده شده';

  @override
  String get legacyUie6ac2b6800 => 'جستجو برای خودروهای اختصاصی';

  @override
  String get legacyUi3a97577679 => 'جستجو برای رانندگان موجود';

  @override
  String get legacyUiacd1382ab4 => 'جستجو برای خودروهای موجود';

  @override
  String get legacyUi03ef7546a9 => 'جستجوی by IMEI…';

  @override
  String get legacyUia8854d5f97 => 'جستجو با کد…';

  @override
  String get legacyUi411482b8e7 => 'جستجو با تاریخ، فعالیت، اعتبارات، ماشین و…';

  @override
  String get legacyUi28abc0313d => 'جستجو با نام';

  @override
  String get legacyUi28f3d064ea => 'جستجو با نام یا دسته بندی';

  @override
  String get legacyUi4120e178da => 'جستجو با نام یا پلاس…';

  @override
  String get legacyUibb6cfd804d => 'جستجو با نام، ایمیل…';

  @override
  String get legacyUi1c1d641fe8 => 'جستجو با نام، صفحه، IMEI یا VIN';

  @override
  String get legacyUife32b8f32a => 'جستجو با نام، صفحه، IMEI…';

  @override
  String get legacyUibdc6551409 => 'جستجو با نام، صفحه، VIN, IMEI, SIM…';

  @override
  String get legacyUiba20cfd893 => 'جستجو با توجه به آدرس یا admin…';

  @override
  String get legacyUi45b6baaad3 => 'جستجو برای رکورد روزانه…';

  @override
  String get legacyUie43926680a => 'جستجو برای دستگاه های Logs';

  @override
  String get legacyUi26eb1d222b => 'نوع دستگاه جستجو…';

  @override
  String get legacyUi98110e65a0 => 'جستجو برای لوکس های بارگذاری شده';

  @override
  String get legacyUi48225af1f4 => 'جستجو درگ';

  @override
  String get legacyUi20f28ed35b => 'نام جستجو، IMEI، SIM، نوع';

  @override
  String get legacyUic60723c651 => 'نام جستجو، صفحه یا IMEI';

  @override
  String get legacyUi3dadc5cddf =>
      'جستجو نام، نام کاربر، ایمیل، موبایل، ماشین، پلتفرم…';

  @override
  String get legacyUi0417c5f97b => 'جستجو نام کاربری، ایمیل، موبایل…';

  @override
  String get legacyUi5196e5c8da => 'جستجو مکان یا آدرس…';

  @override
  String get legacyUic3290fb221 => 'جستجوی مکان…';

  @override
  String get legacyUi60c8ce351b => 'برنامه های جستجو، ارز، طولانی مدت، قیمت…';

  @override
  String get legacyUie5483c71e7 => 'ارائه دهنده جستجو…';

  @override
  String get legacyUi98e27d7b41 => 'جستجو برای ارائه دهنده، مشتری، متقاضی…';

  @override
  String get legacyUidd77f6ecc1 => 'جستجو برای ارائه دهنده، کاربر، ماشین';

  @override
  String get legacyUi0066a752cb => 'جستجو مسیرها به نام';

  @override
  String get legacyUi502e6eaf2c => 'جستجوی حسگرها';

  @override
  String get legacyUi0cfffb61af => 'جستجوی حسگرها…';

  @override
  String get legacyUi233ad2b14f => 'جستجو موضوع، شماره، وضعیت';

  @override
  String get legacyUid320d41a03 => 'جستجو برای بلیط';

  @override
  String get legacyUi65da39d5f0 => 'جستجو برای معاملات…';

  @override
  String get legacyUi25dfae4e3a => 'جستجو trips';

  @override
  String get legacyUida80ead473 => 'جستجو برای کاربران غیر مرتبط…';

  @override
  String get legacyUie5b2404515 => 'جستجو کاربران، ماشین آلات…';

  @override
  String get legacyUi8cdc4c0930 => 'جستجوی Users…';

  @override
  String get legacyUi2e4b72c10c => 'جستجو برای خودرو';

  @override
  String get legacyUi1bd54471c2 => 'جستجو برای خودروهای…';

  @override
  String get legacyUiba537c59ae =>
      'جستجو برای ماشین، صفحه نمایش، VIN, IMEI, SIM, کاربر…';

  @override
  String get legacyUi4a54a9e6db => 'ماشین جستجو، صفحه، VIN, IMEI, SIM…';

  @override
  String get legacyUi5780b5d6bf => 'جستجوی وسایل نقلیه';

  @override
  String get legacyUi50efae1b5f =>
      'جستجو برای خودروها به عنوان نام، پلاس، برنامه…';

  @override
  String get legacyUib09b43245d => 'جستجوی وسایل نقلیه…';

  @override
  String get legacyUif54fbca187 => 'جستجو…';

  @override
  String get legacyUifaaee5e23e => 'انتخاب SIM';

  @override
  String get legacyUi69cc521201 => 'انتخاب یک کشور';

  @override
  String get legacyUi400a58f1cc => 'یک سری را برای بارگذاری تاریخ انتخاب کنید.';

  @override
  String get legacyUie216b735f0 => 'اول یک کاربر را انتخاب کنید.';

  @override
  String get legacyUie965317576 => 'اول یک ماشین را انتخاب کنید.';

  @override
  String get legacyUia72bd23c12 =>
      'یک ماشین، حداکثر ایستادن و دوره تاریخ را انتخاب کنید.';

  @override
  String get legacyUi29c9360313 => 'انتخاب مدیر';

  @override
  String get legacyUi8a152d2c3f =>
      'حداقل یک ماشین قابل تجدید پذیر را انتخاب کنید';

  @override
  String get legacyUi5573da8514 => 'انتخاب حداقل one وسیله نقلیه';

  @override
  String get legacyUi42303635fc => 'انتخاب شهر';

  @override
  String get legacyUi9915f6e5c2 => 'رنگ انتخاب';

  @override
  String get legacyUia96ce92893 => 'انتخاب دستورالعمل Template';

  @override
  String get legacyUi59ee76bad1 => 'انتخاب کشور';

  @override
  String get legacyUi74c388ab91 => 'انتخاب تاریخ زمان';

  @override
  String get legacyUi46bfa11b12 => 'انتخاب نوع دستگاه';

  @override
  String get legacyUidba2e6bd04 => 'انتخاب نوع سند';

  @override
  String get legacyUi386f8ba9d0 => 'انتخاب کاربر اصلی';

  @override
  String get legacyUic7a9e8ea6a => 'ارائه دهنده انتخاب';

  @override
  String get legacyUib350802ae1 => 'انتخاب استان';

  @override
  String get legacyUi905d012288 => 'انتخاب نوع';

  @override
  String get legacyUib8a1d9de7d => 'انتخاب کاربر';

  @override
  String get legacyUie574e3a29d => 'انتخاب خودرو با همان پول برنامه';

  @override
  String get legacyUi07f0f61db9 => 'فایل انتخاب شده خالی است.';

  @override
  String get legacyUi9bc2575c39 => 'ارسال';

  @override
  String get legacyUi0ad7c21624 => 'ارسال فرمان';

  @override
  String get legacyUi9b48248439 => 'ارسال یک دستور برای مشاهده تاریخ';

  @override
  String get legacyUi724aa54b02 => 'ارسال فرمان به ماشین';

  @override
  String get legacyUic70a890d14 => 'ارسال پیام';

  @override
  String get legacyUia89d641794 => 'ارسال درخواست';

  @override
  String get legacyUib8ec554332 => 'ارسال لینک Reset';

  @override
  String get legacyUi1aba33d6c2 => 'ارسال تست';

  @override
  String get legacyUifc552c754d => 'ارسال ایمیل تست';

  @override
  String get legacyUi17b874d289 => 'ارسال';

  @override
  String get legacyUi679e8f61b9 => 'ارسال نام';

  @override
  String get legacyUi73dcba5635 => 'تاریخچه سینسر';

  @override
  String get legacyUia14460cfb3 => 'سنسور تاریخ Range';

  @override
  String get legacyUia9bc44292f => 'فعالیت های سینسر';

  @override
  String get legacyUi18d80b838f => 'سنسور حذف شده';

  @override
  String get legacyUi711bf35988 => 'حسگرها';

  @override
  String get legacyUi48380dd0e2 => 'سینسر های غیر قابل دسترسی';

  @override
  String get legacyUi35f49dcfbf => 'ارسال';

  @override
  String get legacyUi2d7bb03171 =>
      'ارسال فرمان ها و پاسخ های دستگاه در اینجا ظاهر می شود.';

  @override
  String get legacyUi1d5d1effa9 => 'سرور URL';

  @override
  String get legacyUif85e6f1bdc => 'سرور Uptime';

  @override
  String get legacyUi10802e852c => 'سرور زمان';

  @override
  String get legacyUi7ef53dd844 => 'پایان خدمت باید بعد از ثبت نام باشد.';

  @override
  String get legacyUi2ad34ef4cf => 'برنامه خدمات';

  @override
  String get legacyUi2bacd5f581 => 'خدمات آغاز';

  @override
  String get legacyUiaa02a8d843 => 'ساعت موتور';

  @override
  String get legacyUi837c0d47b5 => 'از Odometer';

  @override
  String get legacyUiaef97bb06a => 'تنظیمات نجات یافته';

  @override
  String get legacyUi96a0dc481b => 'خرید';

  @override
  String get legacyUi5e65ca08ed => 'عنوان موضوع کوتاه';

  @override
  String get legacyUi4c742d5133 => 'نمایش Geofence';

  @override
  String get legacyUi5abbf34ba3 => 'نمایش تاریخ';

  @override
  String get legacyUi8268618610 =>
      'نمایش هیجان انگیز با ضربه ای در اطراف خودروهای رانندگی';

  @override
  String get legacyUi25911d48e0 => 'نمایش بیشتر';

  @override
  String get legacyUi50b47f1483 => 'نشان دادن نقاط علاقه';

  @override
  String get legacyUib7f93469b9 => 'نمایش مسیر Trail';

  @override
  String get legacyUi510904927e => 'نمایش نام خودرو در کنار آیکون روی نقشه';

  @override
  String get legacyUi6e61e47d5c =>
      'در زمینه های تاریک نمایش داده می شود. PNG، JPG، SVG و WEBP. Max 5 MB بازدید';

  @override
  String get legacyUi39e4052ecf =>
      'در زمینه های روشن نمایش داده می شود. PNG، JPG، SVG و WEBP. Max 5 MB بازدید';

  @override
  String get legacyUi894bc414e6 => 'امضا';

  @override
  String get legacyUi69c2037890 => 'پایان Skip';

  @override
  String get legacyUia8522e4c9d => 'شروع کشتی';

  @override
  String get legacyUi33dcec9ce4 => 'آهسته';

  @override
  String get legacyUicf606d0913 => 'آهسته تر';

  @override
  String get legacyUi339c1ea94b => 'چپهای اجتماعی';

  @override
  String get legacyUi3db7211438 => 'SIM کارت های';

  @override
  String get legacyUi66758a74bc => 'مدیرهای سیاه';

  @override
  String get legacyUi3655295cb4 => 'دستگاه های سیاه';

  @override
  String get legacyUi3a21e72182 => 'راننده سیاه';

  @override
  String get legacyUi1e891a0102 => 'تیم سیاه';

  @override
  String get legacyUi6d1ba980e8 => 'استفاده کنندگان سیاه';

  @override
  String get legacyUi2512bda9e7 => 'ماشین آلات سیاه';

  @override
  String get legacyUi6da13addb0 => 'منبع';

  @override
  String get legacyUi6ace449732 => 'جنوب';

  @override
  String get legacyUi2d2cb022bc => 'سرعت';

  @override
  String get legacyUi8a14aeec13 => 'سرعت چندان';

  @override
  String get legacyUid6a0aaa660 => 'سرعت تغییر';

  @override
  String get legacyUi09a7707087 => 'شروع به کارهای دستی';

  @override
  String get legacyUi7e244fee11 => 'زمان شروع باید قبل از زمان پایان باشد.';

  @override
  String get legacyUia725020675 => 'استان';

  @override
  String get legacyUi4e5c9805af => 'استان (optional)';

  @override
  String get legacyUic01247416e => 'استان الزامی است';

  @override
  String get legacyUiedde30a0b6 => 'وضعیت ';

  @override
  String get legacyUia0539c7e7a =>
      'توزیع وضعیت برای این بخش قابل استفاده نیست.';

  @override
  String get legacyUie4fe064446 => 'دکمه های دقیقه';

  @override
  String get legacyUif32715a2f1 => 'نشانه های متوقف';

  @override
  String get legacyUi5ca845e914 => 'خیابان، ساختمان، منطقه…';

  @override
  String get legacyUi4d08ec5874 => 'Stripe';

  @override
  String get legacyUi8de713bd12 => 'زیر کاربران';

  @override
  String get legacyUi97a0373212 => 'در صورت ایجاد کاربر';

  @override
  String get legacyUi5cae4f427b => 'استفاده از زیر حذف شده';

  @override
  String get legacyUi2cc74ff5c3 => 'نام کاربر زیر';

  @override
  String get legacyUie44d50f72d => 'کاربران جدید به روزرسانی';

  @override
  String get legacyUibd3159ff21 => 'موضوع مورد نیاز است.';

  @override
  String get legacyUi6844979e4f => 'موضوع باید حداقل یک حرف یا شماره باشد.';

  @override
  String get legacyUid6981f7476 => 'امضا';

  @override
  String get legacyUia547aab586 => 'ثبت نام به ایمیل Update';

  @override
  String get legacyUid7932a2917 => 'موفق';

  @override
  String get legacyUib879505819 => 'پشتیبانی از بلیط';

  @override
  String get legacyUi848eed0fbd => 'روزهای';

  @override
  String get legacyUi8c7e01ee22 => 'Tags (Comma جدا شده)';

  @override
  String get legacyUi1df356a49e =>
      'روی نقشه کلیک کنید یا به هماهنگی ها وارد شوید تا POI را قرار دهید.';

  @override
  String get legacyUi61ad50a9b9 => 'هدف';

  @override
  String get legacyUi78560d88ef => 'تیم فعال شد';

  @override
  String get legacyUid8f82f6030 => 'فعالیت تیم';

  @override
  String get legacyUi8aef227384 => 'تیمی که از بین رفته است.';

  @override
  String get legacyUi72df525608 => 'گروهی که تشکیل شده اند.';

  @override
  String get legacyUi07fed9d9b3 => 'تیمی که به روزرسانی شده است.';

  @override
  String get legacyUi0194c31b6d => 'اجازه های تیم به روز رسانی';

  @override
  String get legacyUi6730423d83 => 'تلسکوپ تفصیلی';

  @override
  String get legacyUieef4095d19 => 'برچسب ها:';

  @override
  String get legacyUif8d42e6122 => 'تاریخچه های دورانی';

  @override
  String get legacyUi3ec1ae061c => 'معبد';

  @override
  String get legacyUi7200f86ae5 => 'تست موبایل push';

  @override
  String get legacyUi8b9bbdf230 => 'تست push';

  @override
  String get legacyUi8135cd8fa3 =>
      'مشتری می تواند یک درخواست تازه ایجاد کند. هیچ خدمات خودرو گسترش داده نمی شود.';

  @override
  String get legacyUidc46c2859b => 'لینک به طور خودکار پایان می یابد.';

  @override
  String get legacyUic77eaa41ef =>
      'این سازمان در OpenVTS سالگی توسط مدیر عامل مدیریت می شود.';

  @override
  String get legacyUi461197e42e =>
      'این کاربر به سازمانی که در OpenVTS عضو است، تعلق دارد.';

  @override
  String get legacyUia491398fbb => 'پاسخ کلی هنوز شامل نقاط گراف نیست.';

  @override
  String get legacyUi214cddfadb => 'پاسخ کلی هنوز شامل خودروهای جدید نیست.';

  @override
  String get legacyUi9e4a7b1c4c =>
      'کاتالوگ مجوز در دسترس نیست. نوشتن نادرست است.';

  @override
  String get legacyUiac4a475bbb =>
      'سرور یک کاتالوگ مجوز غیر پشتیبانی شده را بازگردانده است. نوشتن نادرست است.';

  @override
  String get legacyUi8895c1d4b6 =>
      'دانلود کامل شد، اما عکس جدید پروفایل توسط سرور بازگردانده نشده است.';

  @override
  String get legacyUidbc2f6bd85 => 'در حال حاضر هیچ هشدار موجود نیست.';

  @override
  String get legacyUi9b519b14b9 => 'هیچ اتفاقی در این روز وجود ندارد';

  @override
  String get legacyUi354cfe028c =>
      'این تغییرات اجازه دسترسی جهانی یا حذف. اینها را برای اعضای تیم استفاده کنید؟';

  @override
  String get legacyUi0f6cc3a89c => 'این ماه';

  @override
  String get legacyUi77528c94d9 => 'امسال';

  @override
  String get legacyUi951f495b34 => 'این اقدام نمی تواند از بین برود.';

  @override
  String get legacyUi9b646010b8 => 'این نوع فایل اجازه داده نمی شود.';

  @override
  String get legacyUi1b4785331d => 'این ماه';

  @override
  String get legacyUi0e606e3993 => 'این صفحه نمایش هنوز هیچ ویجت را ندارد.';

  @override
  String get legacyUi1e191e95f4 => 'این بلیط بسته است.';

  @override
  String get legacyUi8866cb1e0a =>
      'این کار با استفاده از یک اعتبار حساب زمانی که خودرو مناسب است.';

  @override
  String get legacyUi7b72883e07 => 'این هفته';

  @override
  String get legacyUi261bd2f51b => 'تیتر گفتگوی';

  @override
  String get legacyUie1b858991f => 'تیتر ساخته شده است.';

  @override
  String get legacyUi61322c9a86 => 'جزئیات بلیط';

  @override
  String get legacyUif1e8e34245 => 'جزئیات بلیط در دسترس نیست';

  @override
  String get legacyUiaa27494c39 => 'وضعیت بلیط به روز رسانی شد';

  @override
  String get legacyUiedcd363083 => 'زمان خارج شدن';

  @override
  String get legacyUi768e0c1c69 => 'عنوان';

  @override
  String get legacyUie39bf0152d => 'امروزه فاصله';

  @override
  String get legacyUif43482f042 => 'امروز همگام است. ساعت ها';

  @override
  String get legacyUi7adacb5405 => 'وضعیت Toggle';

  @override
  String get legacyUi6d91e0bb03 => 'تحمل';

  @override
  String get legacyUid1bbcb6c01 => 'مقاومت (متر)';

  @override
  String get legacyUi63cfb27f40 => 'مشتریان برتر';

  @override
  String get legacyUibc6debbc28 => 'بهترین فعالیت های دارایی';

  @override
  String get legacyUib25928c699 => 'کل';

  @override
  String get legacyUia672e7faed => 'کامل است. ساعت ها';

  @override
  String get legacyUie9511a6560 => 'دریافت کل';

  @override
  String get legacyUia028fce203 => 'کاربران کل';

  @override
  String get legacyUi5bcce6c936 => 'همه وسایل نقلیه';

  @override
  String get legacyUi7b777b27e0 => 'ساعت های کل موتور';

  @override
  String get legacyUi8578188376 => 'کل لوکس';

  @override
  String get legacyUi0538b10824 => 'لینک QR';

  @override
  String get legacyUi070fb0b6ea => 'لینک های زیر حذف شده است.';

  @override
  String get legacyUief1f899cb2 => 'جزئیات معاملات';

  @override
  String get legacyUi06d8ffe653 => 'ID معاملات';

  @override
  String get legacyUi105b1510d9 =>
      'فعالیت معاملات در اینجا به صورت دستیابی ظاهر خواهد شد.';

  @override
  String get legacyUid016e453e5 => 'جزئیات معاملات';

  @override
  String get legacyUiab39260fea => 'انتقال ها';

  @override
  String get legacyUic10d76c9a4 => 'حمل و نقل';

  @override
  String get legacyUie82c27ca1d => 'Trip لغو شد';

  @override
  String get legacyUi4a9e77914e => 'با نام یا پستی متفاوت استفاده کنید.';

  @override
  String get legacyUi4e653834fa => 'یک جستجو یا فیلتر متفاوت را امتحان کنید.';

  @override
  String get legacyUi39d6420eaa => 'یک اصطلاح جستجو متفاوت را امتحان کنید';

  @override
  String get legacyUi0ba628a33e => 'به دنبال یک اصطلاح مختلف جستجو کنید.';

  @override
  String get legacyUi10239b38b5 =>
      'سعی کنید فیلتر های فعلی یا سوال جستجو را تنظیم کنید.';

  @override
  String get legacyUi2253479cff => 'سعی کنید فیلترهای خود را تنظیم کنید.';

  @override
  String get legacyUie3f4c649b5 => 'نام یا شماره صفحه دیگری را امتحان کنید.';

  @override
  String get legacyUi10f570e880 =>
      'سعی کنید فیلترها و یا جستجوی را تغییر دهید.';

  @override
  String get legacyUif28432df1f => 'سعی کنید فیلترهای خود را عوض کنید.';

  @override
  String get legacyUi3c86b09439 => 'سعی کنید از جستجو یا فیلترهای تغییر دهید.';

  @override
  String get legacyUi0ba0bd18bf =>
      'سعی کنید فیلتر های جستجو یا وضعیت را پاک کنید.';

  @override
  String get legacyUi7a2fe508f6 =>
      'تجدید نظر را امتحان کنید. اگر این حالت ادامه یابد، ممکن است حساب شما هنوز ترجیحات اطلاع رسانی را داشته باشد.';

  @override
  String get legacyUia0b470cb00 => 'Twitter / X';

  @override
  String get legacyUi8981df4d6a => 'Twitter/X';

  @override
  String get legacyUi3deb745651 => 'نوع';

  @override
  String get legacyUie298b0ec36 => 'نوع ';

  @override
  String get legacyUi4b3072dd4e => 'نوع فرمان Payload';

  @override
  String get legacyUi5712bb4ea1 => 'نوع دستکاری';

  @override
  String get legacyUi968be8d576 => 'نمی توان رمز عبور را تغییر داد.';

  @override
  String get legacyUi1da33a6b30 => 'نمی توان شهرها را به کار برد.';

  @override
  String get legacyUia4c5468d38 =>
      'نمی توان اطلاعات شرکت را به صورت کامل ارسال کرد.';

  @override
  String get legacyUicbae41853b => 'امکان انتخاب گزینه های فرم را ندارید.';

  @override
  String get legacyUid06763ac1a => 'نمی توانم کشور را به کار ببریم.';

  @override
  String get legacyUia471ebf750 => 'امکان بارگذاری کاربران';

  @override
  String get legacyUibf0bc28bdb => 'نمی توان ماشین های خود را حمل کرد.';

  @override
  String get legacyUid73d7a7c96 => 'امکان باز فایل. وجود ندارد';

  @override
  String get legacyUi8ace6e9280 => 'نمی توان تصویر پیتر را باز کرد.';

  @override
  String get legacyUidcbaa0588e =>
      'نمی توان برای این خودرو راه اندازی کردن ناوگان را باز کرد.';

  @override
  String get legacyUi14fdbab84b => 'نمی توان این لینک را باز کرد.';

  @override
  String get legacyUia457295e9f => 'نمی توان تصویر انتخاب شده را خواند.';

  @override
  String get legacyUi9e97e5bfed => 'امکان تجدید نظر کاربران';

  @override
  String get legacyUi800f200671 => 'امکان به روز رسانی وضعیت';

  @override
  String get legacyUice1c9c972b => 'امکان به روز رسانی وضعیت عضو تیم';

  @override
  String get legacyUib5f12c7d4f => 'امکان به روز رسانی اعضای تیم';

  @override
  String get legacyUia046b8ac56 => 'امکان استفاده از سرور URL';

  @override
  String get legacyUi896bfd3a9a => 'ناخوشایند';

  @override
  String get legacyUi7be6acc7f8 => 'کاربر غیرمجاز؟';

  @override
  String get legacyUi05027a8753 => 'استفاده کننده غیر قابل توجه';

  @override
  String get legacyUi2d5a96092e => 'ماشین آلات غیر قابل حمل';

  @override
  String get legacyUi39fc721248 => 'واگردانی';

  @override
  String get legacyUice77c2f42c => 'کد منحصر به فرد';

  @override
  String get legacyUif6b935ab33 => 'واحد';

  @override
  String get legacyUi07b032b56f => 'نشنیده';

  @override
  String get legacyUi100cb4d890 => 'فایل های غیر پشتیبانی شده';

  @override
  String get legacyUicb9925a338 =>
      'فرمت های پشتیبانی نشده. استفاده از PNG، JPG، JPEG یا WEBP.';

  @override
  String get legacyUi99974d3476 => 'Widget های غیر پشتیبانی شده';

  @override
  String get legacyUieb27a190c0 => 'غیر تصدیق';

  @override
  String get legacyUi61dcf34e70 => 'به‌روزرسانی رمز عبور';

  @override
  String get legacyUieae1f5caf5 => 'وضعیت Update';

  @override
  String get legacyUif2f8570ddd => 'به‌روزرسانی شد';

  @override
  String get legacyUi22714274a4 => 'به روز رسانی در';

  @override
  String get legacyUi8bdf057f91 => 'آپلود';

  @override
  String get legacyUi9e2628eec4 => 'آپلود سند';

  @override
  String get legacyUidcad7d982a => 'یک فایل را برای شروع به کار ببرید.';

  @override
  String get legacyUi73183a7050 => 'آپلود سند';

  @override
  String get legacyUid714896782 => 'دانلود اسناد برای این خودرو';

  @override
  String get legacyUi4b87ccd949 =>
      'دانلود فایل های راننده مانند مجوز یا اثبات هویت.';

  @override
  String get legacyUi6aafa80cab => 'زمان';

  @override
  String get legacyUif1f71137de => 'استفاده از یک رمز عبور قوی و منحصر به فرد';

  @override
  String get legacyUid81b6af542 => 'استفاده از همه';

  @override
  String get legacyUi5895bc72eb =>
      'برای استانداردهای منطقه ای مانند ارز، منطقه زمان و راه اندازی استفاده می شود.';

  @override
  String get legacyUi81c9245d46 => 'کاربران بلیط';

  @override
  String get legacyUi81939432dd => 'استفاده از اقدامات';

  @override
  String get legacyUi0abfc13cb8 => 'کاربران اختصاص داده شده';

  @override
  String get legacyUi6188702f9e => 'کاربران ایجاد و انتخاب شده';

  @override
  String get legacyUi0ba72d0bce => 'کاربران حذف شده';

  @override
  String get legacyUi8fd72dd6f9 => 'کاربر نیاز به';

  @override
  String get legacyUi5ed13310cc => 'کاربر نیاز دارد.';

  @override
  String get legacyUib0b238b57a => 'مجوزهای کاربر به روز رسانی';

  @override
  String get legacyUia42cd2f9d5 => 'کاربران غیر قابل توجه';

  @override
  String get legacyUi2355aced23 => 'کاربران به روزرسانی';

  @override
  String get legacyUi84c29015de => 'نام کاربری';

  @override
  String get legacyUib1974b83bc => 'نام کاربری (مختار)';

  @override
  String get legacyUi2c7ab350b3 => 'ایمیل یا نام کاربری';

  @override
  String get legacyUi73dbef356e => 'VIN (مقابله انتخابی)';

  @override
  String get legacyUi39852971ee => 'VIN شماره';

  @override
  String get legacyUia4aefa35c3 => 'معتبر';

  @override
  String get legacyUi8dce170de2 => 'مقدار';

  @override
  String get legacyUi7bac966778 => 'ماشین / برنامه';

  @override
  String get legacyUi43188a5960 => 'ماشین آلات تفصیلی';

  @override
  String get legacyUi2d80c33ed3 => 'خودروهای رویداد';

  @override
  String get legacyUi4d461104bf => 'ماشین آلات پایان';

  @override
  String get legacyUi9e47ccbff4 =>
      'IMEI برای بارگذاری این کارها نیاز به ماشین است.';

  @override
  String get legacyUi2b51e72835 => 'IMEI برای بارگذاری سنسورها مورد نیاز است.';

  @override
  String get legacyUief04c2235a =>
      'IMEI برای بارگذاری روزنامه های تلوماسیون مورد نیاز است.';

  @override
  String get legacyUi62dc158d0e => 'برچسب های خودرو';

  @override
  String get legacyUicb4e4154e4 => 'هدف ماشین';

  @override
  String get legacyUi92dc53a1bc => 'وسیله نقلیه نام';

  @override
  String get legacyUi441399c250 => 'انتخاب خودرو';

  @override
  String get legacyUi2d6ca00998 => 'نوع وسیله نقلیه';

  @override
  String get legacyUi5c931770ef => 'حملات خودرو';

  @override
  String get legacyUi6ac26355c9 =>
      'فعالیت خودرو و روزنامه های سیستم در اینجا ظاهر خواهد شد.';

  @override
  String get legacyUi4e4942337f => 'ماشین و برنامه';

  @override
  String get legacyUi6ec60a25f7 => 'ماشین های اجاره شده';

  @override
  String get legacyUia31471cef9 =>
      'اطلاعات و یا اطلاعات جدید از خودرو در اینجا منتشر خواهد شد.';

  @override
  String get legacyUib7975a2537 => 'وسیله نقلیه حذف شد.';

  @override
  String get legacyUiff47117f38 => 'جزئیات خودرو';

  @override
  String get legacyUia1fbfba50c => 'جزئیات خودرو در دسترس نیست.';

  @override
  String get legacyUi79c500fa20 => 'تاریخ نمایش خودرو';

  @override
  String get legacyUie981db4fa0 => 'در این جا خودروها ظاهر خواهند شد.';

  @override
  String get legacyUi7eefc642f4 => 'گروه خودرو';

  @override
  String get legacyUi5cd0230ee5 => 'شناسه ی ماشین از دست رفته است.';

  @override
  String get legacyUi39ea43c097 => 'شماره شناسایی خودرو';

  @override
  String get legacyUida83429197 => 'وسیله نقلیه نام';

  @override
  String get legacyUi750a5503ac => 'مکان ماشین';

  @override
  String get legacyUi40a1e7dd80 => 'ثبت نام خودرو در دسترس نیست.';

  @override
  String get legacyUi686853d97d => 'پرداخت خودرو جدید ارائه شده';

  @override
  String get legacyUie1071916e2 => 'ماشین آلات ثبت شده';

  @override
  String get legacyUibf31403ac2 => 'خودروهای مقیاس';

  @override
  String get legacyUi3c760a5151 => 'خدمات خودرو';

  @override
  String get legacyUi9aafada9ec =>
      'بازرسی خودرو در دسترس نیست. دانلود قبل از ارسال';

  @override
  String get legacyUia0d9ad9324 => 'خدمات خودرو به روز رسانی';

  @override
  String get legacyUi97d4120359 => 'خدمات خودرو';

  @override
  String get legacyUif9709ba7c4 =>
      'به طور خودکار تلسکوپی های خودرو را به روز رسانی می کند. تکمیل دستی فقط برای ایستگاه فعلی در دسترس است.';

  @override
  String get legacyUi9644381920 => 'نوع وسیله نقلیه';

  @override
  String get legacyUi8b26242493 => 'انواع فیلتر ماشین';

  @override
  String get legacyUi2a37343d0a => 'ماشین بدون تعویض';

  @override
  String get legacyUif28657d034 => 'ماشین های غیر قابل دسترسی';

  @override
  String get legacyUi917981e400 => 'ماشین های جدید به روزرسانی';

  @override
  String get legacyUi02236966b5 => 'خودروهای مورد تاثیر';

  @override
  String get legacyUi776abb6631 => 'وسایل نقلیه assigned';

  @override
  String get legacyUi433457e28d => 'ماشین ها نمی توانند بارگذاری کنند.';

  @override
  String get legacyUi03128bed90 => 'بررسی';

  @override
  String get legacyUiaed3b8c6a7 => 'بررسی';

  @override
  String get legacyUidda6ac27b9 => 'بررسی';

  @override
  String get legacyUi69bd4ef9fb => 'مشاهده';

  @override
  String get legacyUi5b9306d29c => 'نگاهی به پرداخت';

  @override
  String get legacyUie3c9374cd6 => 'مشاهده تمام trips';

  @override
  String get legacyUib1614cb4e6 => 'مشاهده / دانلود';

  @override
  String get legacyUi1b6cc58781 => 'نقض جدی بودن';

  @override
  String get legacyUi1fe59390ac => 'بینایی';

  @override
  String get legacyUi4fc5a421da => 'مشاهده شده توسط admin';

  @override
  String get legacyUi1448afee1d => 'مشاهده راننده';

  @override
  String get legacyUib60862f485 => 'کیف پول';

  @override
  String get legacyUic4fe2a7498 => 'WEB push';

  @override
  String get legacyUi2e8a57cc5c => 'وب‌سایت';

  @override
  String get legacyUib32233ad82 => 'وب‌سایت URL';

  @override
  String get legacyUica976c5dc6 => 'مقایسه هفته ای';

  @override
  String get legacyUidd322f2dc7 => 'غرب';

  @override
  String get legacyUib336fc5587 => 'WhatsApp';

  @override
  String get legacyUi16ec75e229 => 'چه کسانی در جعبه های دریافتی می بینند';

  @override
  String get legacyUi682d44be54 => 'با دستگاه';

  @override
  String get legacyUi0a58e1d0a2 => 'نوشتن پاسخ';

  @override
  String get legacyUi126cd2cd36 => 'یک پاسخ را بنویسید…';

  @override
  String get legacyUib58c0082b4 => 'همه شما را گرفتند.';

  @override
  String get legacyUi558865a16f => 'یوتیوب';

  @override
  String get legacyUid3639ca4df => 'حساب شما اجازه مشاهده این بخش را ندارد.';

  @override
  String get legacyUice100fe123 =>
      'تغییرات شما از دست خواهد گرفت. این اقدام نمی تواند از بین برود.';

  @override
  String get legacyUi9b3cbed5c4 => 'بزرگ‌نمایی';

  @override
  String get legacyUi4fc05f2763 => 'Zoom در';

  @override
  String get legacyUia4ae4b24a1 => 'Zoom بیرون';

  @override
  String get legacyUib6958e3c52 => 'Apikey یا نام کاربری';

  @override
  String get legacyUib5f203a910 => 'CMDD';

  @override
  String get legacyUif05135d639 => 'بیمه، اجازه';

  @override
  String get legacyUid127ec8ef2 => 'jane@company.com';

  @override
  String get legacyUi216fb6179a => 'km/h, C, V';

  @override
  String get legacyUi7252f9e8d5 => '7 روز گذشته';

  @override
  String get legacyUibbdead93fb => 'شناسایی، شناختی، مجوز';

  @override
  String get legacyUid7cb0327fd => 'بیمه، مجوز';

  @override
  String get legacyUica62660225 => 'noreply@example.com';

  @override
  String get legacyUid043e53c7d => 'کاسه';

  @override
  String get legacyUi11c8ce1244 => 'recipient@example.com';

  @override
  String get legacyUi4b329f8934 => 'سرعت، سوخت';

  @override
  String get legacyUi65e012062c => 'support@example.com';

  @override
  String get legacyUi0bd41b4761 => 'این ماه';

  @override
  String get legacyUie92d4d638a => 'WK / MO';

  @override
  String get legacyUia126722ec0 => 'نیاز به توجه';

  @override
  String get legacyUi51eab2420d => 'فعالیت های دیپلماتیک';

  @override
  String get legacyUi8bdea32153 => 'هنوز فعالیت نداریم';

  @override
  String get legacyUi05e3a866c3 =>
      'برنامه ای ذخیره شد، اما برخی از سفرها نمی توانستند تولید شوند.';

  @override
  String get legacyUi2924d70976 => 'تاریخ تنها';

  @override
  String get legacyUi63f39eeeb7 => 'زمان ثابت';

  @override
  String get legacyUi6930391c64 => 'زمان قفل';

  @override
  String get legacyUi601d153162 => 'چند روز';

  @override
  String get legacyUif61eadaf15 => 'در حال انجام';

  @override
  String get legacyUia1bf92eff4 => 'لغو شد';

  @override
  String get legacyUic7dfb6f1d9 => 'استراحت';

  @override
  String get legacyUi90303d8df2 => 'پایان';

  @override
  String get legacyUi59f1111618 => 'در Trip';

  @override
  String get legacyUi2b613fb829 => 'هیچ تعهدی';

  @override
  String get legacyUib564001a58 => 'گمشده';

  @override
  String get legacyUi736d1eee8e => 'ماشین آلات غیر فعال';

  @override
  String get legacyUif4330844fd => 'مجوز رانندگی ممنوع';

  @override
  String get legacyUiabf81c35d4 => 'راننده مورد نیاز';

  @override
  String get legacyUi2c9c1f7914 => 'غیر قابل دسترسی';

  @override
  String get legacyUi8e9f1d6e54 => 'آغاز نشده';

  @override
  String get legacyUi4310ed540c => 'دیر';

  @override
  String get legacyUiaccac60339 => 'راننده غیرقانونی';

  @override
  String get legacyUi6b535fa681 => 'بدون تله‌متری';

  @override
  String get legacyUi38a9e21ed9 => 'راه رفتن از راه';

  @override
  String get legacyUi1f5a1abf2f => 'کامل';

  @override
  String get legacyUi5a436b7939 => 'اضافه کردن توجه';

  @override
  String get legacyUi65c821a596 => 'زنده';

  @override
  String get legacyUi189cc40c22 => 'استرس';

  @override
  String get legacyUi41c8e43d9e => 'ماشین GPS';

  @override
  String get legacyUic1220e845b => 'مدیر فلیپ';

  @override
  String get legacyUi601f5ff70b => 'سیستم اتوماتیک';

  @override
  String get legacyUi8b57ec8c92 => 'تعهد ایجاد شده';

  @override
  String get legacyUi368e5b125f => 'وظیفه پذیرفته شده';

  @override
  String get legacyUid00c8926f5 => 'سفر با ماشین آغاز شد';

  @override
  String get legacyUic4b75c3924 => 'سفر با ماشین کامل شد';

  @override
  String get legacyUif98c835c4f => 'راننده سفر کامل';

  @override
  String get legacyUi4bb573b356 => 'ماشین آویزان شد';

  @override
  String get legacyUi52cd528ad4 => 'اتومبیل متوقف شده';

  @override
  String get legacyUicf338ebe5c => 'راننده اتوبوس پایان یافت';

  @override
  String get legacyUi7ef2940c95 => 'راهبرد راهبرد آغاز شد';

  @override
  String get legacyUi55d93aed45 => 'راهی از راه دور روشن شد';

  @override
  String get legacyUi654c568718 => 'آغاز تلوزیون';

  @override
  String get legacyUi66676d64b0 => 'تلسکوپ روشن نشده';

  @override
  String get legacyUi2a398797b5 => 'سرعت شروع';

  @override
  String get legacyUif7d315eb62 => 'سرعت بالا و پاک';

  @override
  String get legacyUia22d66c857 => 'آمد';

  @override
  String get legacyUi5a000ad7bd => 'اسکپت';

  @override
  String get legacyUi4028c0c8b4 => 'در دسترس نیست';

  @override
  String get legacyUi5f174de1cc => 'اثبات';

  @override
  String get legacyUi4e91ee6122 => 'حساب های زمان';

  @override
  String get legacyUi4dda6a4505 => 'کل Trips';

  @override
  String get legacyUi523baab918 => 'آینده';

  @override
  String get legacyUicc6e7b6a29 => 'دیر شدن';

  @override
  String get legacyUie9fab1cf3a => 'در زمان کامل Trips';

  @override
  String get legacyUibbb47a7157 => 'در درصد زمان';

  @override
  String get legacyUi944b223791 => 'فاصله کیلومتر';

  @override
  String get legacyUi7c9352eed6 =>
      'یک پیام کوتاه با استفاده از SMTP config فعلی ارسال می شود.';

  @override
  String get legacyUid173234df0 =>
      'ACC به معنای Wire/ACC است. Motion به معنای motion fallback است.';

  @override
  String get legacyUi598ed2889b => 'مجوز دسترسی';

  @override
  String get legacyUi9a6d95b0c5 => 'حساب فعال';

  @override
  String get legacyUi8d00c06a55 =>
      'فعالیت، رویداد خودرو و تاریخچه های تلوماسیون';

  @override
  String get legacyUi61cc55aa04 => 'افزودن';

  @override
  String get legacyUiee01d7c402 => 'اضافه کردن یک مدیر جدید';

  @override
  String get legacyUib9b1e23f27 => 'اضافه کردن یک کاربر جدید';

  @override
  String get legacyUif2f8674f8a => 'اضافه کردن یک ماشین جدید';

  @override
  String get legacyUi23a75918ab => 'پذیرش و رشد';

  @override
  String get legacyUi80643ec204 => 'پاکسازی پیشرفته';

  @override
  String get legacyUicf963e5241 => 'فیلترهای پیشرفته';

  @override
  String get legacyUi3aea7b29d9 =>
      'ویژگی های گزارش رسانی پیشرفته در دمو عمومی موجود نیستند. با یک حساب OpenVTS ثبت نام کنید تا گزارش های فلات را اجرا، صفحه، مشاهده و صادر کنید.';

  @override
  String get legacyUi056677c12f => 'هشدار از سنگین شدن';

  @override
  String get legacyUif89ae580e8 => 'همه بازیگران';

  @override
  String get legacyUiaeae2d71be => 'همه هشدارها';

  @override
  String get legacyUic0e8e58c1a => 'همه منابع';

  @override
  String get legacyUic1cbbe0c5d => 'امکان انتقال اجازه';

  @override
  String get legacyUi826499f6b1 => 'پوشش سالانه و خدمات مشتری جداگانه است.';

  @override
  String get legacyUi40e69b5db3 => 'خودروهای اختصاصی';

  @override
  String get legacyUi6771ade6e8 => 'پیوست‌ها';

  @override
  String get legacyUi52b258c824 =>
      'به طور خلاصه مشکل را توصیف کنید و اگر لازم باشد فایل های مربوطه را اضافه کنید.';

  @override
  String get legacyUi2f3b5c55bc => 'بروکسل';

  @override
  String get legacyUi00189ab9b2 => 'CSV معبد';

  @override
  String get legacyUi19db82215d =>
      'رمز عبور خود را برای دسترسی به حساب های امنیتی تغییر دهید.';

  @override
  String get legacyUi3f657f29e6 => 'انتخاب یک رمز عبور جدید';

  @override
  String get legacyUicbd1538094 =>
      'انتخاب کنید که چگونه هشدار های خودرو، اتفاقات بیش از سرعت و اتفاقات جغرافیایی به شما برسند.';

  @override
  String get legacyUic7cd13c042 =>
      'صفحات و گزارش های موجود برای این کاربر را انتخاب کنید. تغییرات همچنین محدودیت دسترسی را که آنها می توانند به کاربران زیر ارائه دهند.';

  @override
  String get legacyUibe10f5c042 =>
      'انتخاب آنچه که این عضو می تواند مشاهده، ترمیم و حذف. خود را برای رکورد های آنها اعمال می کند؛ Global در تمام حساب شما اعمال می شود.';

  @override
  String get legacyUi7834f4a6f4 =>
      'انتخاب کنید که در کجا هشدار ها برای این گروه هشدار ارسال می شود.';

  @override
  String get legacyUic23350ccde => 'اطلاعات فرماندهی';

  @override
  String get legacyUib2c253ba1c =>
      'بخش های زیر را تکمیل کنید. زمینه های مورد نیاز با ستاره (*) نشان داده شده اند.';

  @override
  String get legacyUia2b4ac96b2 =>
      'سفرهای تکمیل شده با تاریخ خدمت. برنامه های بعدی در Trips ارائه می شود.';

  @override
  String get legacyUib3feb31fcb => 'گزارش خود را تنظیم کنید';

  @override
  String get legacyUi878b163022 => 'تایید تمیز کردن';

  @override
  String get legacyUi9041d3c666 =>
      'با مدیر خود تماس بگیرید تا وسایل را اختصاص دهید.';

  @override
  String get legacyUi8e2fc0ffdc =>
      'ایجاد یک پروفایل ثبت نام با دسترسی کنترل شده';

  @override
  String get legacyUi93c1ed632d =>
      'ایجاد و مدیریت جغرافیایی، نقاط علاقه و مسیرها.';

  @override
  String get legacyUie4781f0bde => 'ایجاد و مدیریت راه های عملیاتی راه آهن.';

  @override
  String get legacyUi6571e94148 =>
      'ایجاد لینک های عمومی امن برای پیگیری خودروهای زنده';

  @override
  String get legacyUie09271eeb7 => 'ایجاد شده : ';

  @override
  String get legacyUidb0d2488de => 'وظایف فعلی';

  @override
  String get legacyUif8ece934c7 => 'فاصله روزانه کل';

  @override
  String get legacyUicb47dca7e3 => 'تعداد کل روزانه برای طیف انتخاب شده';

  @override
  String get legacyUi71d6e89bcc => 'رانندگی شبانه روز';

  @override
  String get legacyUi2f3c38363d => 'حذف POI';

  @override
  String get legacyUi30c6c6352a => 'حذف ژئوفنس';

  @override
  String get legacyUic6f82fca90 => 'حذف مسیر';

  @override
  String get legacyUie543c4fd0c => 'دانلود بازی';

  @override
  String get legacyUi50dd7fb720 => 'دستگاه Config';

  @override
  String get legacyUi0cf40756a6 => 'ایجاد و مدیریت مرزهای عملیاتی';

  @override
  String get legacyUi243f6cfeec => 'راه اندازی کیلومتر';

  @override
  String get legacyUie30d463652 => 'جزئیات راننده در دسترس نیست.';

  @override
  String get legacyUi251b80c58c => 'ایمیل ثبت نام';

  @override
  String get legacyUibe482973b9 => 'امکانات SMTP';

  @override
  String get legacyUi21685f000f => 'پایان این جلسه در این دستگاه';

  @override
  String get legacyUide4f0c9387 => 'فیلم های Event Filter';

  @override
  String get legacyUi6e74f5ccbd => 'رویدادها به نوع';

  @override
  String get legacyUi74bbe75120 => 'به زودی پایان می یابد';

  @override
  String get legacyUi8d00705083 => 'تاریخ پایان';

  @override
  String get legacyUi0da7bfa1a0 => 'تاریخ پایان (مختار)';

  @override
  String get legacyUi86baf678e1 => 'شکستن ربات ها';

  @override
  String get legacyUi2b1d93a2c6 => 'فیلتر گزارش‌های فعالیت';

  @override
  String get legacyUi9a4184cef3 => 'فیلتر توسط مدیر و تاریخ.';

  @override
  String get legacyUi96e578211a => 'فیلترها';

  @override
  String get legacyUi5360d40661 => 'ناوگان OS';

  @override
  String get legacyUi03d25e01e5 => 'ایجاد از جستجو';

  @override
  String get legacyUi4d8abbdc5d => 'گزارش تولید';

  @override
  String get legacyUie16305f8b0 => 'نسل شکست خورده';

  @override
  String get legacyUid81feb6ae1 => 'تاریخ را دریافت کنید';

  @override
  String get legacyUi6fa6308619 =>
      'در صورت عدم استفاده از خودروها، اطلاع رسانی کنید.';

  @override
  String get legacyUi4b6d6a3015 => 'مهم';

  @override
  String get legacyUic5288872fd =>
      'مسیر های غیر فعال بازداشت شده اما قابل مشاهده هستند.';

  @override
  String get legacyUi44caf74675 => 'Inbox';

  @override
  String get legacyUi3f33f2e865 =>
      'شامل مسیر کامل، به عنوان مثال http://192.168.1.10:3000/api';

  @override
  String get legacyUi1919090902 => 'آخرین لینک: ';

  @override
  String get legacyUi1c747b4f98 => 'آخرین سرویس های سرور';

  @override
  String get legacyUi9e1bba7129 => 'آخرین دوره';

  @override
  String get legacyUi72da77c7b7 =>
      'هماهنگی های زنده برای این خودرو در دسترس نیست.';

  @override
  String get legacyUi3e893cdfd5 => 'انواع دستگاه های حمل و نقل و ارائه دهنده…';

  @override
  String get legacyUi93fe7c05af => 'در حال بارگذاری سند types…';

  @override
  String get legacyUi75e940ee30 => 'تاریخ بارگذاری';

  @override
  String get legacyUi59c3981787 => 'بارگذاری تاریخ…';

  @override
  String get legacyUibbe4cbd55c => 'در حال بارگذاری پروفایل';

  @override
  String get legacyUica88017dfa => 'دانلود وضعیت ثبت نام…';

  @override
  String get legacyUid1ccf4c3e4 => 'در حال بارگذاری وسایل نقلیه…';

  @override
  String get legacyUif4e14815b1 => 'Login به عنوان admin';

  @override
  String get legacyUi353bd1ef01 => 'برچسب ها: Category';

  @override
  String get legacyUib2af2f11de => 'برچسب ها: Level';

  @override
  String get legacyUi8c97e4f07d =>
      'مدیریت رانندگان و کاربران زیر مرتبط با فلات شما.';

  @override
  String get legacyUi41948edc3a => 'مدیریت رانندگان، وظایف، اسناد و فعالیت ها.';

  @override
  String get legacyUi93b23afae0 => 'مدیریت نقاط مهم و نقاط عملیاتی';

  @override
  String get legacyUi68669149c0 => 'مدیریت دسترسی به کاربران و وسایل نقلیه';

  @override
  String get legacyUi9fcd87c64d => 'مدیریت برنامه های قیمت سفارش';

  @override
  String get legacyUi274ef56d8e => 'مدیریت معاملات و تجدید نظر از خرید خودرو';

  @override
  String get legacyUiff92dafaaf =>
      'مدیریت کاربران، دسترسی به ثبت نام، تماس ها و وسایل حمل و نقل اختصاص داده شده.';

  @override
  String get legacyUib42578bf99 =>
      'پرداخت های دستی بعد از ارسال موفق، معاملات و تحلیل ها را به روز می آورند.';

  @override
  String get legacyUi421878a774 => 'اطلاعات نقشه © Google';

  @override
  String get legacyUi2cf55e0f5b => 'نقشه جزئیات';

  @override
  String get legacyUi9a3aa11de5 => 'نقشه نوع';

  @override
  String get legacyUi09d3670056 => 'max 10 MB. خطوط: Exe، JS، HTML و HTC';

  @override
  String get legacyUife0c6bc7dd => 'تشخیص Push Diagnostics';

  @override
  String get legacyUif6f444180f =>
      'نظارت بر زمان فعالیت، بستگی ها و اقدامات خدمات امن';

  @override
  String get legacyUi1a63cbf994 => 'لینک جدید';

  @override
  String get legacyUia40ad15529 => 'بلیط جدید پشتیبانی';

  @override
  String get legacyUi9f2d2d7331 => 'هیچ نوع از فایل های کاربر متعادل نیست.';

  @override
  String get legacyUi9ec5ec0752 =>
      'هیچ جغرافیایی فعال نیست - همه جغرافیای شامل است.';

  @override
  String get legacyUi0a181de203 =>
      'هیچ مدیر موجود نیست. برای تجدید نظر و دوباره سعی کنید.';

  @override
  String get legacyUi43f32b9b9d => 'اطلاعات تماس ندارد';

  @override
  String get legacyUie55a0728f0 => 'هیچ جغرافیایی برای پیش بینی';

  @override
  String get legacyUi115fe0fac7 => 'گروه ها یافت نشد';

  @override
  String get legacyUida501f43fd => 'هنوز اطلاعات رشد نداریم';

  @override
  String get legacyUi454fe267a7 => 'بدون متاژ';

  @override
  String get legacyUi2540cc1f1a => 'بدون درخواست های تجدید نظر';

  @override
  String get legacyUi7cd1d44b3c => 'هیچ ریکارډی یافت نشد';

  @override
  String get legacyUi658e79f9dc => 'هیچ نتایج یافت نشد';

  @override
  String get legacyUif018f94f6e =>
      'هیچ خطی با فیلتر های گزارش انتخاب شده مطابقت نکرد.';

  @override
  String get legacyUibddbb17fc4 => 'انتخاب نیست = همه';

  @override
  String get legacyUi9aba7bbe44 => 'هیچ انتخابی = همه جغرافیایی ها.';

  @override
  String get legacyUifd548f1c32 => 'هیچ سینسر برای این ماشین تنظیم نشده است';

  @override
  String get legacyUi162d1ddec0 => 'هیچ فعالیت تیمی یافت نشد';

  @override
  String get legacyUi8f91f15684 => 'GPS مکان قابل اجرا';

  @override
  String get legacyUi74ac3b3d0d => 'هیچ ماشین ای که به دست آورده بود';

  @override
  String get legacyUia26d9edac3 => 'هیچ خودرو به حساب شما اختصاص داده نشده است';

  @override
  String get legacyUie4b1dbf423 => 'وسایل نقلیه یافت نشد';

  @override
  String get legacyUi6eef664840 => 'هیچ';

  @override
  String get legacyUif8ae6c8bbe => 'عدم پذیرش';

  @override
  String get legacyUia92e15bc0a => 'ترجیحات اطلاع رسانی';

  @override
  String get legacyUic71ffe5d22 => 'اطلاعات Cooldown';

  @override
  String get legacyUicb88cbc310 =>
      'اطلاع رسانی زمانی که ماشین از مسیر خارج می شود';

  @override
  String get legacyUi0049196b0b => 'ناخن 10 متر';

  @override
  String get legacyUia49d76ddc1 => 'یک ماشین';

  @override
  String get legacyUi0080aaa977 => 'Open VTS';

  @override
  String get legacyUi032a6dcfd8 =>
      'یک بلیط پشتیبانی را باز کنید تا گفتگو کامل را بررسی کنید.';

  @override
  String get legacyUi50f8c47b2b => 'باز کردن در ناوگان';

  @override
  String get legacyUi89202c7fd8 => 'سایر سند';

  @override
  String get legacyUi27b4bf6d1b =>
      'ایمیل خارج از این سرور زمانی که فعال است استفاده می کند.';

  @override
  String get legacyUi619d7adc2c =>
      'پرداخت به صورت فوری در لیست معاملات ظاهر خواهد شد.';

  @override
  String get legacyUidc32a816e9 =>
      'برای همیشه خطوط تاریخی قدیمی تر از دوره حفظ حذف کنید.';

  @override
  String get legacyUic2ff2762ca => 'لطفاً a فایل را انتخاب کنید';

  @override
  String get legacyUi3585d74456 => 'حفظ زمان فعلی';

  @override
  String get legacyUia9a96ec019 => 'اولویت';

  @override
  String get legacyUi668c4636aa => 'اثبات تحویل';

  @override
  String get legacyUif702b26481 => 'رتبه بندی توسط حساب معاملات';

  @override
  String get legacyUid03c65244f => 'بازسازی از برنامه';

  @override
  String get legacyUi72d5617f3f => 'فعالیت های اخیر';

  @override
  String get legacyUi255e5788a2 => 'بازگرداندن حساب شما';

  @override
  String get legacyUi505dddc915 => 'خنک کننده';

  @override
  String get legacyUi54dd5046d0 =>
      'تازه سازی تغییرات خبرنامه موجودی شما را با آخرین تنظیمات سرور جایگزین می کند.';

  @override
  String get legacyUi199ed09ba9 => 'گزارش دسترسی';

  @override
  String get legacyUibd7b4f006d => 'گزارش یک موضوع';

  @override
  String get legacyUi8115c55b47 => 'گزارش های محدود در حالت دمو';

  @override
  String get legacyUi6b5890ba0b =>
      'درخواست و تایید OTP برای تایید ایمیل و شماره WhatsApp.';

  @override
  String get legacyUif7194e6a0d => 'درخواست ها';

  @override
  String get legacyUif25bbab45d => 'پیش بینی درآمد';

  @override
  String get legacyUiec40affa3e => 'درآمد روند';

  @override
  String get legacyUic53c3605a0 =>
      'بررسی درخواست های بازسازی مشتری. فقط پرداخت هایی را که در واقع خارج از برنامه دریافت کرده اند، تایید کنید.';

  @override
  String get legacyUiffbfe1e822 => 'مسیر متوقف';

  @override
  String get legacyUi50eec1a359 => 'نتایج Run';

  @override
  String get legacyUi339225895f =>
      'پاک کردن اطلاعات به طور دائمی حذف می شود. همیشه اول پیش بینی کنید.';

  @override
  String get legacyUifee1dff0c6 => 'راه رفتن vs Stop';

  @override
  String get legacyUi0fb59422f6 => 'نمونه ها';

  @override
  String get legacyUide6472b8d3 => 'انتخاب بازه تاریخ';

  @override
  String get legacyUia35cfe395a => 'انتخاب گروه';

  @override
  String get legacyUi2564e1a2c5 => 'انتخاب سنسور';

  @override
  String get legacyUifea7a520f3 => 'انتخاب خودرو';

  @override
  String get legacyUi70037936c0 => 'انتخاب یک بلیط';

  @override
  String get legacyUieeaf903bb8 => 'اول ماشین را انتخاب کنید';

  @override
  String get legacyUiad7a8a1750 =>
      'یک مدیر را انتخاب کنید، مشکل را توصیف کنید و اگر لازم باشد فایل ها را اضافه کنید.';

  @override
  String get legacyUi9bb7b69035 => 'حداقل یک کشور را انتخاب کنید';

  @override
  String get legacyUifcfe92e583 => 'انتخاب Dashboard';

  @override
  String get legacyUif9f50c1c30 =>
      'خودروها، دوره تاریخ و فیلتر ها را انتخاب کنید و سپس تولید کنید تا نتایج را مشاهده کنید.';

  @override
  String get legacyUi0e40d8b0bf => 'خودروهای انتخاب شده';

  @override
  String get legacyUi43e146fb62 => 'خدمات بهداشت سرور';

  @override
  String get legacyUi644899c565 =>
      'سیستم کنترل فرودگاه Live Tracking. برای بازسازی با مدیر خود تماس بگیرید. یک درخواست تجدیدنظر، سرویس را تا زمان تایید پرداخت به مدت طولانی نمی کند.';

  @override
  String get legacyUi5cbd584046 => 'خدمات';

  @override
  String get legacyUi758d7f7281 => 'Set فعال';

  @override
  String get legacyUi7c9275ee4b => 'Set غیرفعال';

  @override
  String get legacyUiddbe3ed1a3 => 'دانلود متن کامل Expiry';

  @override
  String get legacyUi7b53693e94 => 'اشتراک گذاری مسیر چپ';

  @override
  String get legacyUidc1649a16c => 'خروج از حساب';

  @override
  String get legacyUi2f32be1dc7 => 'امضا';

  @override
  String get legacyUi51070e69d1 => 'سایت عکس';

  @override
  String get legacyUi93773568cf => 'محدودیت سرعت';

  @override
  String get legacyUicb672694bb => 'فیلترهای دولتی';

  @override
  String get legacyUi511404ce3b => 'وضعیت توزیع';

  @override
  String get legacyUie54e98e0cb => 'متوقف کردن';

  @override
  String get legacyUie48d04b2b6 =>
      'جلوگیری از Frontend/Backend/Listener می تواند شما را از برنامه خارج کند. این صفحه برای شروع و راه اندازی دوباره این سرویس ها امکان می دهد، اما متوقف شده است.';

  @override
  String get legacyUi16b45ef102 => 'موفقیت، انتظار و شکست بخش';

  @override
  String get legacyUi12b71c3e0f => 'خلاصه';

  @override
  String get legacyUied9177cab1 => 'سیستم مترییک';

  @override
  String get legacyUie20a879f45 => 'دانلود برنامه Geofence Notifications';

  @override
  String get legacyUiac8b906fca => 'هدف خودرو';

  @override
  String get legacyUib644561145 => 'دانلود فیلم Telemetria';

  @override
  String get legacyUi7840676a23 => 'دانلود فیلم Telemetria';

  @override
  String get legacyUi4ee3736ca6 =>
      'این اقدام نمی تواند از بین برود. راننده و مسئولیت های مربوط به آن حذف خواهد شد.';

  @override
  String get legacyUi3575c0aec8 =>
      'این اقدام به طور دائمی از زیر کاربر حذف می شود و دسترسی خودرو را رد می کند. این را نمی توان حذف کرد.';

  @override
  String get legacyUi7f3d98b829 =>
      'این لینک نمی تواند حذف شود زیرا ID آن ناپدید است.';

  @override
  String get legacyUi4e81e87c37 =>
      'این امر به طور دائمی داده های قدیمی تر از دوره نگهداری را حذف می کند. نمی تواند ناخوشایند باشد.';

  @override
  String get legacyUid8b029df5c =>
      'این لینک بازاریابی عمومی بلافاصله کار را متوقف خواهد کرد. این اقدام نمی تواند از بین برود.';

  @override
  String get legacyUida735ce16c => 'این گزارش برای حساب شما در دسترس نیست.';

  @override
  String get legacyUidf3e8a5fdd =>
      'این بلیط بسته یا حل شده است. پاسخ های منفی است.';

  @override
  String get legacyUif9c732c3c6 =>
      'این بلیط بسته است. پاسخ می تواند دوباره باز شود یا آن را به In Progress بر اساس رفتار پشت سر حرکت کند.';

  @override
  String get legacyUif3a8370f38 => 'درآمد کل';

  @override
  String get legacyUie273941b29 => 'کل حساب های پول';

  @override
  String get legacyUiaa7d3d7dd9 => 'تاریخچه معاملات';

  @override
  String get legacyUib174443b0e => 'معاملات و درآمد';

  @override
  String get legacyUi9dda9aa776 => 'Trip';

  @override
  String get legacyUic948ed8076 => 'مدارک سفر';

  @override
  String get legacyUid67a44f68d =>
      'سعی کنید فیلترهای خود را یا دوره تاریخ را تنظیم کنید.';

  @override
  String get legacyUi078f02fe7b => 'عدم توانایی بارگذاری اسناد';

  @override
  String get legacyUi3b37311cd6 => 'نمی توان تاریخ را بارگذاری کرد';

  @override
  String get legacyUicaa5bd27e5 => 'نمی توان از رگ های کمرش استفاده کرد';

  @override
  String get legacyUi92078d350e => 'عدم توانایی پرداخت هزینه';

  @override
  String get legacyUi5db77ece1a => 'امکان دانلود پروفایل';

  @override
  String get legacyUi081863e321 => 'امکان دانلود بلیط های';

  @override
  String get legacyUi11f14b7638 => '– به روز رسانی هویت شرکت و روابط اجتماعی';

  @override
  String get legacyUieb58c61a89 =>
      'به روز رسانی اطلاعات شخصی و آدرس. تغییرات فقط زمانی که شما تایید می کنید ذخیره می شوند.';

  @override
  String get legacyUid19cf73ae1 => 'به‌روزرسانی شد ';

  @override
  String get legacyUi9db8e8ec0b =>
      'از لیست خودروهای نقشه های زنده استفاده کنید، سپس حداکثر ایستگاه و مدت زمان تاریخ را انتخاب کنید.';

  @override
  String get legacyUid337d1a0d6 => 'پیش بینی های متغیر';

  @override
  String get legacyUi63dfad55e0 => 'اطلاعات خودرو';

  @override
  String get legacyUi7f4567c8c2 => 'وضعیت زنده خودرو';

  @override
  String get legacyUiceedc505bd => 'وسیله نقلیه وضعیت';

  @override
  String get legacyUi1f41948d84 => 'خودروهای رویداد';

  @override
  String get legacyUid3aee04e65 => 'ماشین آلات جغرافیایی Matrix';

  @override
  String get legacyUiefd8355920 => 'مشاهده همه';

  @override
  String get legacyUi50ad3280e1 => 'مشاهده ماشین';

  @override
  String get legacyUi2c3c7c93f8 =>
      'مشاهده پرداخت ها، اعتبارات، بدهی ها و ریکاردهای حسابداری.';

  @override
  String get legacyUi7d9ff4f0de => 'دیدنی';

  @override
  String get legacyUi79c6a6033a => 'مشاهده شده توسط admin';

  @override
  String get legacyUied0069155f => 'قابل مشاهده برای کاربران';

  @override
  String get legacyUia56d85fb20 =>
      'مرورگرهای وب نیاز به سرور برای اجازه درخواست های cross-origin (CORS) دارند. اگر ثبت نام با خطای اتصال ناکام می شود، CORS را در سرور خود فعال کنید.';

  @override
  String get legacyUi4dd079044f => 'تمام سفر';

  @override
  String get legacyUi4515b6c7b7 => 'روز شما';

  @override
  String get legacyUi50f19ac0b4 =>
      'دستورات و اسناد خود را به اشتراک گذاشته توسط مدیر فلات شما.';

  @override
  String get legacyUi4e697d55ce => 'معاملات شما با صاحب نرم افزار';

  @override
  String get legacyUi678830983a => '- پایداری برای نمایش متوقف شده -';

  @override
  String legacyUi1e22f79cd9(Object value1) {
    return 'حمل $value1';
  }

  @override
  String legacyUi57fdb35e30(Object value1) {
    return '$value1 عدم وجود';
  }

  @override
  String legacyUi1fd3e5084a(Object value1) {
    return '$value1 بازدید';
  }

  @override
  String get legacyUie16f97dcfd => 'تاریخ روشن';

  @override
  String legacyUiabd4cd39b9(Object value1) {
    return '$value1 امتیاز';
  }

  @override
  String legacyUi90eaac7e8b(Object value1) {
    return '$value1 ایستگاه';
  }

  @override
  String legacyUi865d65baea(Object value1) {
    return '$value1 بازدید';
  }

  @override
  String legacyUi7326be7e87(Object value1, Object value2) {
    return '$value1$value2 مکزیک';
  }

  @override
  String legacyUi5fd7f54937(Object value1, Object value2) {
    return '$value1$value2 آفرینش';
  }

  @override
  String legacyUi5f2ee53a4c(Object value1) {
    return '$value1 راه رفتن';
  }

  @override
  String legacyUi5c24a04874(Object value1) {
    return '$value1 بازدید';
  }

  @override
  String legacyUi2b4b82c8bb(Object value1) {
    return 'طول عمر : $value1';
  }

  @override
  String legacyUi27a82a7136(Object value1) {
    return '$value1 رانندگی';
  }

  @override
  String legacyUi92edf7854b(Object value1) {
    return '$value1وسایل نقلیه';
  }

  @override
  String get legacyUi5d12bd5355 => 'پخش';

  @override
  String get legacyUi4e39567064 => 'برچسب ها (مختار)';

  @override
  String get legacyUi932fc13e7f => 'عنوان (مقصد انتخابی)';

  @override
  String legacyUi2c904359f5(Object value1) {
    return 'فایل بیش از محدودیت ${value1}MB';
  }

  @override
  String legacyUi66db457b99(Object value1) {
    return 'فرمت های پشتیبانی نشده. امکان پذیر: $value1';
  }

  @override
  String get legacyUia7cf7b25a7 => 'جایگزین';

  @override
  String legacyUidf1d5f2730(Object value1) {
    return 'ارسال ایمیل به $value1';
  }

  @override
  String get legacyUi044b852f30 => 'نمایش رمز عبور';

  @override
  String get legacyUie40123b4e7 => 'رمز عبور پنهان';

  @override
  String get legacyUi82f47c3d4d => 'ایمیل بررسی شده';

  @override
  String get legacyUib1a273086c => 'WhatsApp بررسی';

  @override
  String legacyUi908e5c8ce5(Object value1) {
    return 'دانلود شده از $value1';
  }

  @override
  String get legacyUi33ce417454 => 'در حال بارگذاری…';

  @override
  String get legacyUi71ae0ec96e => 'دانلود بازی Unable to Load - RETRY';

  @override
  String get legacyUi67c4d0506a => 'غیر قابل اجرا';

  @override
  String get legacyUia0b1fb2afb => 'نمایش تایید رمز عبور';

  @override
  String get legacyUie2196c3942 => 'پنهان کردن رمز عبور تایید';

  @override
  String get legacyUi7c073937c6 => 'OTP ارسال به ایمیل شما';

  @override
  String get legacyUi8532209c49 => 'OTP ارسال از طریق WhatsApp';

  @override
  String get legacyUi0d455a4e26 => 'بررسی ایمیل';

  @override
  String get legacyUi9cb68a6dd3 => 'بررسی WhatsApp';

  @override
  String legacyUi8cf58d99c1(Object value1) {
    return 'از $value1';
  }

  @override
  String legacyUif41a1a65a6(Object value1) {
    return '$value1 را';
  }

  @override
  String legacyUia801634da8(Object value1) {
    return '$value1 حذف شد.';
  }

  @override
  String legacyUi73f15343e6(Object value1) {
    return 'در این صورت $value1';
  }

  @override
  String get legacyUi48138f08cd => 'مدیریت غیر فعال';

  @override
  String get legacyUif9494a277e => 'فعال کردن مدیر';

  @override
  String get legacyUi13a84a7390 => 'مدیر فعال شد';

  @override
  String get legacyUi8181bbb7c7 => 'مدیر فعال شده است.';

  @override
  String get legacyUid65ded9428 => 'غیرفعال‌سازی';

  @override
  String get legacyUi92ef08325a => 'فعال‌سازی';

  @override
  String get legacyUiacfd05ab80 => 'ایمیل غیر قابل تایید';

  @override
  String get legacyUi23c9dd8809 =>
      'نمی توان ماشین های خود را حمل کرد. بازگرداندن';

  @override
  String legacyUib089c07088(Object value1) {
    return 'GMT $value1';
  }

  @override
  String legacyUi73585fdb6f(Object value1) {
    return 'اضافه شده $value1';
  }

  @override
  String get legacyUi410bebb5ea =>
      'نمی توان دستورات را بارگذاری کرد. بازگرداندن';

  @override
  String get legacyUi7f10270c45 =>
      'نمی توان از انواع اسناد استفاده کرد. بازگرداندن';

  @override
  String get legacyUid4c2792a72 => 'پنهان';

  @override
  String get legacyUi1b7cd8a9bf => 'سند به‌روزرسانی شد.';

  @override
  String get legacyUi895a77b095 => 'سند آپلود شد.';

  @override
  String get legacyUief6604a13d => 'ویرایش سند';

  @override
  String get legacyUif6769b696e => 'اعتبارات اضافه شده';

  @override
  String get legacyUib16dd3b790 => 'اعتبارات اخراج شده';

  @override
  String get legacyUie890b12b34 =>
      'هیچ معامله ای با فیلتر های شما مطابقت ندارد';

  @override
  String get legacyUib71113c83a =>
      'هیچ پرداختی برای این admin یافت نشده است. سعی کنید فیلترهای خود را تمیز کنید.';

  @override
  String get legacyUi472af48c6d => 'یک پرداخت دستی برای شروع ثبت کنید.';

  @override
  String legacyUi46f7e02bd0(Object value1) {
    return '$value1 کپی';
  }

  @override
  String legacyUi70d9eead51(Object value1) {
    return 'موضوع باید $value1 شخصیت یا کمتر باشد.';
  }

  @override
  String legacyUifee6584f1b(Object value1) {
    return 'توضیحات باید $value1 شخصیت یا کمتر باشد.';
  }

  @override
  String legacyUi830e676993(Object value1) {
    return 'شما می توانید تا $value1 فایل را دانلود کنید.';
  }

  @override
  String legacyUi4e5f407ec5(Object value1) {
    return 'فایل های متوقف شده حذف شده: $value1';
  }

  @override
  String legacyUib5d0b873d0(Object value1) {
    return 'فایل های ناشی از پشتیبانی حذف شده: $value1';
  }

  @override
  String legacyUid1740cec1d(Object value1) {
    return 'فایل های بیش از 5MB: $value1';
  }

  @override
  String legacyUie33e0ec27a(Object value1) {
    return 'پاسخ باید $value1 شخصیت یا کمتر باشد.';
  }

  @override
  String legacyUid9e484645b(Object value1) {
    return 'قیمت این بلیط $value1 دلار است.';
  }

  @override
  String legacyUiebbf66ef0e(Object value1, Object value2) {
    return 'از: $value1$value2';
  }

  @override
  String legacyUi94cf932307(Object value1) {
    return 'ایجاد $value1';
  }

  @override
  String legacyUib5ae5701b9(Object value1) {
    return 'به‌روزرسانی شد$value1';
  }

  @override
  String legacyUi1a150ff203(Object value1) {
    return 'بند $value1';
  }

  @override
  String get legacyUiec6952e09b => 'Update';

  @override
  String legacyUi190040d9d3(Object value1) {
    return 'برخی از فایل ها بیش از 5MB هستند و $value1 حذف شده اند.';
  }

  @override
  String legacyUi2a432bdd06(Object value1) {
    return 'تعداد کارگران : $value1';
  }

  @override
  String get legacyUi3adb8e50db => 'یک عضو تیم برای شروع ایجاد کنید.';

  @override
  String legacyUiabad5c010f(Object value1) {
    return '$value1 مجوز';
  }

  @override
  String get legacyUifb91e24fa5 => 'به‌روزرسانی';

  @override
  String get legacyUia9d4f0d3b6 => 'امکان تحویل مجوز های جدید';

  @override
  String get legacyUi918bffea2f => 'نمایش رمز عبور فعلی';

  @override
  String get legacyUifa0245c379 => 'پنهان کردن رمز عبور فعلی';

  @override
  String get legacyUi9a569782b5 => 'نمایش رمز عبور جدید';

  @override
  String get legacyUiaa10918381 => 'پنهان کردن رمز عبور جدید';

  @override
  String get legacyUi39b0c83afa => 'نمایش تایید رمز عبور جدید';

  @override
  String get legacyUiea6f8ea221 => 'پنهان کردن تایید رمز عبور جدید';

  @override
  String legacyUie30362677c(Object value1) {
    return '$value1 ثبت نام';
  }

  @override
  String legacyUi060250e9ba(Object value1) {
    return '$value1 بازدید';
  }

  @override
  String get legacyUi53e337d44c => 'برنامه ای را حفظ کنید';

  @override
  String get legacyUi4fc636d1bb => 'برنامه ای به روزرسانی';

  @override
  String get legacyUidc5a367e83 => 'برنامه ای که ساخته شد';

  @override
  String get legacyUi2325fc9152 => 'انواع خودروهای موجود نیست';

  @override
  String get legacyUi4e4664e8e9 => 'انتخاب نوع وسیله نقلیه';

  @override
  String get legacyUi37282b63dd => 'در حال بارگذاری Users…';

  @override
  String get legacyUide2b4561e4 => 'عدم نصب کاربران';

  @override
  String get legacyUif1b918acaf => 'ایجاد یا انتخاب کاربر اصلی';

  @override
  String get legacyUic96ec8c8a6 => 'هیچ دستگاه در دسترس نیست';

  @override
  String get legacyUieeed87c94b => 'GPS دستگاه انتخاب کنید';

  @override
  String get legacyUie5a3dc6c41 => 'هیچ برنامه ای در دسترس نیست';

  @override
  String get legacyUi509d83b55f => 'انتخاب طرح قیمت';

  @override
  String legacyUi91c69c8c0d(Object value1) {
    return 'ماشین «$value1» ساخته شده است.';
  }

  @override
  String get legacyUi048e2d12ad => 'ماشین های غیر فعال';

  @override
  String get legacyUib042915cc0 => 'ماشین فعال شده است.';

  @override
  String get legacyUi3741f56c60 => 'ایجاد سنسور';

  @override
  String get legacyUi996e719712 => 'حفاظت از سنسور';

  @override
  String get legacyUiaa9bf6a127 => 'امکان به روز رسانی سرویس';

  @override
  String legacyUif17fe09e18(Object value1) {
    return '$value1 سالگی بازسازی';
  }

  @override
  String get legacyUid55d13471f => 'سالانه بازسازی شکست خورد';

  @override
  String get legacyUi2caa5892b7 => 'وضعیت رای دادن…';

  @override
  String get legacyUid56ae084ba => 'ویرایش سند';

  @override
  String get legacyUi47396c4fcf => 'یک راننده برای شروع کار را ایجاد کنید.';

  @override
  String get legacyUie4c5584c2a => 'راننده فعال شد';

  @override
  String get legacyUi255f9b5d50 => 'راننده را غیر فعال کرد';

  @override
  String legacyUi2c5ad08780(Object value1) {
    return 'اسپورت: $value1';
  }

  @override
  String get legacyUifc3606d535 => 'راننده را غیر فعال کنید';

  @override
  String get legacyUic82a768102 => 'راننده فعال';

  @override
  String legacyUi3c2dd46009(Object value1) {
    return '$value1 (در حال حاضر)';
  }

  @override
  String get legacyUi9e9d25ea74 => 'اولین کشور را انتخاب کنید';

  @override
  String get legacyUi789073b300 => 'انتخاب کشور اول';

  @override
  String get legacyUie0c7a349f8 => 'حذف همه فیلتر شده';

  @override
  String get legacyUi30a4c62f4d => 'انتخاب تمام فیلتر';

  @override
  String get legacyUi303e32bfd9 => 'پرداخت تایید شده و خدمات بازسازی شده';

  @override
  String get legacyUiad3c7489f5 => 'درخواست بازسازی حذف شد';

  @override
  String get legacyUi91027c0a9a => 'درخواست نمی تواند به روز رسانی شود';

  @override
  String get legacyUi3fb82cbe4b => 'جستجو برای کاربران بلیط';

  @override
  String get legacyUi3263ab8929 => 'جستجو برای بلیط های من';

  @override
  String get legacyUi24cae41f13 => 'کاربران فعال شده اند.';

  @override
  String get legacyUi48d348ab09 => 'کاربران فعال شده';

  @override
  String legacyUi515200de54(Object value1) {
    return 'حداقل $value1 شخصیت';
  }

  @override
  String get legacyUiea03fca475 => 'اولین کشور را انتخاب کنید';

  @override
  String get legacyUi01d9797a19 => 'هیچ کشور در دسترس نیست';

  @override
  String get legacyUic234150a07 => 'انتخاب یک کشور';

  @override
  String get legacyUida9ca145a1 => 'اول کشور را انتخاب کنید';

  @override
  String get legacyUi12fb8b7d21 => 'شهرهای موجود نیست';

  @override
  String get legacyUia8ab373cf7 => 'انتخاب یک شهر';

  @override
  String legacyUi99c1db6636(Object value1) {
    return 'استفاده از «$value1» ایجاد شده است.';
  }

  @override
  String get legacyUi6ea66e7cf8 => 'راننده های ناخواسته';

  @override
  String get legacyUi6b4d2e8347 => 'هیچ راننده ای با جستجوی شما مطابقت ندارد';

  @override
  String legacyUic7a9755928(Object value1) {
    return 'مجوز $value1';
  }

  @override
  String get legacyUi530530a405 => 'راننده های موجود نیست';

  @override
  String legacyUied9f265a0a(Object value1) {
    return 'جستجو $value1…';
  }

  @override
  String get legacyUia269afc99c => 'هیچ کارت های یافت نشده';

  @override
  String get legacyUifd0ab9a284 => 'هیچ تری با جستجوی شما مطابقت ندارد';

  @override
  String legacyUic93cd16b9b(Object value1) {
    return 'آخرین $value1';
  }

  @override
  String legacyUib68af38cf0(Object value1) {
    return 'این تیتر $value1 است.';
  }

  @override
  String get legacyUi9ddc709693 => 'استفاده از غیر فعال';

  @override
  String get legacyUiaebaaf50f8 => 'فعال کردن کاربران';

  @override
  String get legacyUi8ed321fdf0 => 'عدم توانایی حفظ مجوز';

  @override
  String get legacyUi51c4b07667 => 'هیچ خودرو با جستجوی شما مطابقت ندارد';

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
    return 'دانلود $value1';
  }

  @override
  String get legacyUif0dc6b09f8 => 'بدون ماشین های موجود';

  @override
  String get legacyUi39d436aaba => 'بدون اختلال';

  @override
  String get legacyUic15c47e4c9 => 'جستجو IMEI، نوع دستگاه، شماره SIM…';

  @override
  String get legacyUibc139b1c14 => 'جستجو SIM، IMSI، ICCID، ارائه دهنده…';

  @override
  String get legacyUiaa729739dd => 'هیچ دستگاه یافت نشد';

  @override
  String get legacyUi679d782d32 => 'SIM کارت یافت نشده';

  @override
  String get legacyUi613b9215a5 => 'اضافه کردن inventory برای شروع';

  @override
  String get legacyUi9f91b0dc33 => 'در حال بارگذاری دستگاه types…';

  @override
  String legacyUi9ba6bfee17(Object value1) {
    return 'استفاده از امنیت بدون نیاز $value1';
  }

  @override
  String get legacyUi2919b3cdf5 => 'ایمیل های متوقف';

  @override
  String get legacyUidfd4099c87 => 'WhatsApp در حال حاضر';

  @override
  String legacyUif0dd87cef8(Object value1) {
    return 'دانلود $value1 TAB';
  }

  @override
  String legacyUi364cdce6f9(Object value1) {
    return '$value1 اعتبار';
  }

  @override
  String get legacyUi070e328ec8 => 'اپل…';

  @override
  String get legacyUie8d33553f6 => 'تغییر آوااتور';

  @override
  String legacyUi56b3825e50(Object value1) {
    return 'استفاده از پیش فرض $value1';
  }

  @override
  String get legacyUi28e40daab7 => 'ارسال…';

  @override
  String get legacyUib707b694b2 => 'بازگرداندن OTP';

  @override
  String legacyUia648c7bbe2(Object value1) {
    return '$value1 پیتر';
  }

  @override
  String get legacyUidd1242a8fc => 'امضا';

  @override
  String get legacyUibbf5d78203 => 'امضا نشده';

  @override
  String get legacyUi0e42454279 => 'همه وسایل نقلیه';

  @override
  String get legacyUi12e7d6beac => 'منبع ناشناخته';

  @override
  String get legacyUifb2269d326 => 'هیچ ماشین عملیاتی در دسترس نیست.';

  @override
  String get legacyUi9dd705b078 => 'بدون وسایل نقلیه available';

  @override
  String legacyUi8879fce2e7(Object value1, Object value2) {
    return '$value1 ماشین های ممنوع شده$value2';
  }

  @override
  String legacyUif039d146e6(Object value1) {
    return '$value1 ماشین آلات';
  }

  @override
  String get legacyUi02b460b2cf => 'بدون اتومبیل های متفاوتی';

  @override
  String get legacyUi537da7f70e =>
      'همه خودروها در حال حاضر به این کاربران زیر اختصاص داده شده اند.';

  @override
  String get legacyUif614a2e6b5 => 'یک جستجوی مختلف را امتحان کنید.';

  @override
  String get legacyUi28516f977e => 'استفاده از سیستم عامل غیر فعال';

  @override
  String get legacyUi7841e93192 => 'استفاده از نرم افزار فعال شده';

  @override
  String get legacyUi87e328dc94 => 'پاک کردن جستجو';

  @override
  String get legacyUi72556ffa55 => 'مشاهده راننده';

  @override
  String get legacyUi355f129929 => 'پنهان شدن از راننده';

  @override
  String get legacyUib68e795ff9 => 'تغییر ماشین';

  @override
  String get legacyUi0cb329674a => 'مشاهده در دسترس های کاربران';

  @override
  String get legacyUi7ab98ca9b9 => 'پنهان از دستورات کاربران';

  @override
  String get legacyUi5f22178640 => 'راننده می تواند این فایل را ببیند';

  @override
  String get legacyUiaf7ad5ad5c => 'راننده نمی تواند این سند را ببیند';

  @override
  String get legacyUib544cc3e95 => 'بدون ماشین های غیر قابل حمل';

  @override
  String get legacyUidf10a27148 => 'همه خودروها در حال حاضر به دست آمده اند.';

  @override
  String get legacyUic3763af773 => 'نه به روز رسانی';

  @override
  String get legacyUia1f5a8dbd3 => 'هیچ سینسر یافت نشد';

  @override
  String get legacyUi6a3625800c => 'هیچ سینسر برای این خودرو طراحی نشده است.';

  @override
  String get legacyUi5fdd1b0855 => 'تنظیمات سینسر';

  @override
  String get legacyUi2524c34a0d => 'سنسور جدید';

  @override
  String get legacyUiae7e887517 => 'در حال ذخیره…';

  @override
  String get legacyUi126eda8b21 => 'در حال حرکت…';

  @override
  String get legacyUi7745774c38 => 'سینسر ساخته شده است.';

  @override
  String get legacyUi2a367dafb5 => 'سینسر جدیدی را به روز می آوریم.';

  @override
  String get legacyUi4abc320492 => 'دانلود Config';

  @override
  String get legacyUic0ae8f6ea8 => 'نجات';

  @override
  String get legacyUif352418f58 => 'در حال بارگذاری types…';

  @override
  String get legacyUi82385d8917 => 'در حال بارگیری مناطق زمانی…';

  @override
  String get legacyUi22e6340f2c => 'منطقه زمانی را انتخاب کنید';

  @override
  String get legacyUicc4889261c => 'تاریخ را بازگردانید';

  @override
  String get legacyUi9e8a1c5b7b => 'در حال بارگذاری حسگرها…';

  @override
  String legacyUic0a743750e(Object value1) {
    return '$value1 گزارش های مختلف';
  }

  @override
  String legacyUi26362a69a0(Object value1) {
    return 'راه اندازی: $value1';
  }

  @override
  String legacyUicbbef93382(Object value1) {
    return 'ثبت نام : $value1';
  }

  @override
  String legacyUic1d252d58b(Object value1) {
    return '$value1 - سرعت';
  }

  @override
  String legacyUidf3ab0c2d9(Object value1) {
    return 'روز: $value1';
  }

  @override
  String legacyUi20076143b6(Object value1) {
    return 'شبانه: $value1';
  }

  @override
  String legacyUie296339b1e(Object value1, Object value2) {
    return '$value1 سفر$value2';
  }

  @override
  String legacyUib4c5c14ddb(Object value1) {
    return 'Max $value1 km/h';
  }

  @override
  String legacyUi491fa657c5(Object value1, Object value2) {
    return '$value1: $value2 کیلومتر';
  }

  @override
  String legacyUia6587e8e7b(Object value1) {
    return 'فاصله از ماشین (توسط) $value1)';
  }

  @override
  String legacyUi6eca89289b(Object value1) {
    return '$value1 km/h';
  }

  @override
  String legacyUib9a5d6824c(Object value1, Object value2) {
    return 'Geofence $value1 برای $value2';
  }

  @override
  String legacyUi4d24bcb058(Object value1, Object value2) {
    return 'محدودیت سرعت ($value1) برای $value2';
  }

  @override
  String get legacyUi56a2285c5b => 'در حال ذخیره…';

  @override
  String legacyUia1f38b12bb(Object value1) {
    return '$value1 تگ';
  }

  @override
  String legacyUic3b516d33c(Object value1) {
    return '$value1 جغرافیای';
  }

  @override
  String get legacyUi010f99630a => 'دانلود لینک Track';

  @override
  String get legacyUibb53b1c483 => 'لینک جدید';

  @override
  String legacyUi9287b718c6(Object value1) {
    return '$value1 انتخاب';
  }

  @override
  String get legacyUib948ff19e4 => 'دانلود صفحه نمایش';

  @override
  String get legacyUi85a3ef0c3f => 'قفل ساحل';

  @override
  String get legacyUi9dd7a6b201 => 'ایجاد جغرافیایی';

  @override
  String get legacyUidccb573a71 => 'راه را بزنید';

  @override
  String legacyUi4c91961249(Object value1) {
    return 'دانلود $value1 رویداد';
  }

  @override
  String legacyUi0ff9c73519(Object value1) {
    return '$value1 ارزش';
  }

  @override
  String legacyUifa7ec0ed62(Object value1) {
    return '$value1 نادر';
  }

  @override
  String legacyUi1483db1240(Object value1) {
    return '$value1 خوب';
  }

  @override
  String legacyUi2c661fac7f(Object value1) {
    return '$value1ناموفق';
  }

  @override
  String get legacyUi7e613c0b85 => 'مکان POI';

  @override
  String get legacyUi4405592a72 => 'حرکت POI';

  @override
  String get legacyUi91fbb41bfb => 'استفاده از این مکان';

  @override
  String get legacyUif05f282071 => 'نقشه به محل POI';

  @override
  String get legacyUie8f485c68a =>
      'سعی کنید فیلتر ها یا دوره تاریخ را تنظیم کنید.';

  @override
  String get legacyUia0c0bb9e85 => 'هیچ معامله ای برای این دوره در دسترس نیست.';

  @override
  String legacyUid7d6dade2a(Object value1) {
    return 'موفقیت: $value1';
  }

  @override
  String legacyUi3a0d457cee(Object value1) {
    return 'در انتظار: $value1';
  }

  @override
  String legacyUi07d104432b(Object value1) {
    return 'ناموفق: $value1';
  }

  @override
  String get legacyUi3fb75e3bfe => 'بازنشانی رمز عبور';

  @override
  String get legacyUif99d98e85f => 'رمز عبور را فراموش کرده‌اید';

  @override
  String get legacyUi0d2afda86b => 'Demo Workspace باز شد';

  @override
  String get legacyUif06ccf010d => 'Login موفق';

  @override
  String get legacyUifc45091249 => 'تغییر به روش روشن';

  @override
  String get legacyUic29220f958 => 'تغییر به Dark Mode';

  @override
  String get legacyUi257616b8e4 => 'بدون اطلاع رسانی';

  @override
  String get legacyUid2609b6af1 => 'هنوز اعلان‌ها وجود ندارد.';

  @override
  String get legacyUi04d956a670 =>
      'همه چیز به عنوان خوانده شده نشان داده می شود. هشدار های جدید به عنوان آنها در اینجا ظاهر خواهد شد.';

  @override
  String get legacyUi7fe220bd95 =>
      'هشدار های خودرو، رویدادهای سیستم و روز رسانی های عملیاتی در اینجا ظاهر خواهد شد.';

  @override
  String get legacyUib2f3a86e84 => 'همه خوانده';

  @override
  String get legacyUicbf6939e9e => 'مارکینگ…';

  @override
  String get legacyUi8958e22c23 => 'مارک همه خوانده';

  @override
  String legacyUicb9ae54e8a(Object value1, Object value2) {
    return 'نمایش $value1 از $value2';
  }

  @override
  String legacyUie5b28b8ae4(Object value1, Object value2) {
    return 'صفحه $value1 از $value2';
  }

  @override
  String get legacyUic1d317a815 => 'هیچ تیتر متعادل';

  @override
  String get legacyUiae9e814889 => 'بدون بلیط';

  @override
  String get legacyUicc80739f43 =>
      'یک فیلتر جستجو یا وضعیت متفاوت را امتحان کنید.';

  @override
  String get legacyUib1ac2d29f2 =>
      'یک بلیط ایجاد کنید و تیم به دنبال آن خواهد بود.';

  @override
  String legacyUia6864fdac8(Object value1) {
    return '$value1 ریت';
  }

  @override
  String get legacyUi8f26c6520d => 'در حال بارگیری';

  @override
  String legacyUie7a93c340a(Object value1) {
    return '$value1 اتفاقاتی';
  }

  @override
  String get legacyUia4ab77ad86 => 'OpenVTS اتفاق';

  @override
  String get legacyUif55aae5a86 => 'IMEI عدم وجود';

  @override
  String get legacyUib8eb4a7ee3 => 'بارگذاری فرمان ها…';

  @override
  String get legacyUif7933da683 => 'هیچ دستورالعمل متوافق';

  @override
  String get legacyUi4be4430e57 => 'انتخاب فرمان';

  @override
  String legacyUi70ac5dd63e(Object value1) {
    return 'زمانه ی آن ($value1)';
  }

  @override
  String legacyUi24d8fbef9d(Object value1, Object value2) {
    return '$value1${value2}X';
  }

  @override
  String legacyUibde2a7e880(Object value1, Object value2, Object value3) {
    return 'صفحه $value1 از $value2 · $value3 سفر';
  }

  @override
  String legacyUi08343b3fe7(Object value1) {
    return '$value1 باقی مانده';
  }

  @override
  String legacyUi843b148bbc(Object value1) {
    return 'ایت $value1';
  }

  @override
  String legacyUi46d11990c5(Object value1) {
    return 'وضعیت جدید $value1';
  }

  @override
  String legacyUiecd87f34a4(Object value1) {
    return '$value1 را حذف کنید؟';
  }

  @override
  String legacyUi666b616488(Object value1) {
    return 'پایان نامه $value1';
  }

  @override
  String get legacyUic7ac551ef0 => 'در حال حذف…';

  @override
  String legacyUi27015ac78b(Object value1, Object value2) {
    return '$value1 unread · آخرین $value2 اطلاع رسانی';
  }

  @override
  String legacyUi46b0a7d4ca(Object value1, Object value2) {
    return '$value1 / $value2 ایستگاه ها تکمیل شده است';
  }

  @override
  String get legacyUidc7f2c3785 => 'تاریخ غیر قابل دسترسی';

  @override
  String get legacyUib11b062b52 => 'دانلود Trip Proof';

  @override
  String get legacyUi8f1a9ca44a => 'PDF، JPG، PNG یا WebP · تا 5MB';

  @override
  String get legacyUi91df716a6b => 'PDF، JPG، PNG، WebP، DOC یا DOCX · تا 5MB';

  @override
  String get legacyUid921a79afa => 'اپل…';

  @override
  String legacyUiba9b85b92a(Object value1) {
    return 'آخرین روز رسانی $value1';
  }

  @override
  String legacyUib9f8dfe265(Object value1) {
    return 'فاصله امروز: $value1';
  }

  @override
  String legacyUif0ea529a1a(Object value1) {
    return '$value1 روز';
  }

  @override
  String legacyUi387c4ee271(Object value1, Object value2) {
    return '$value1 · $value2 روز';
  }

  @override
  String get legacyUideba3e1d0f => 'خلاصه ی سرخپوش';

  @override
  String get legacyUia7d0c36803 => 'آخرین تمیز کردن';

  @override
  String legacyUia24243eb0c(Object value1) {
    return 'تاسیسات ($value1)';
  }

  @override
  String get legacyUic74a3012a0 => 'بررسی وضعیت…';

  @override
  String get legacyUie991a76914 => 'وضعیت ناشناخته';

  @override
  String get legacyUia722bd6476 =>
      'رشد پلتفرم در میان کاربران، وسایل و مجوز ها.';

  @override
  String legacyUi852c487a99(Object value1) {
    return 'دانلود کتاب Peak $value1';
  }

  @override
  String legacyUic44efcae53(Object value1) {
    return '$value1 را از پلتفرم حذف کنید؟ این اقدام نمی تواند از بین برود.';
  }

  @override
  String legacyUicac4f1ac56(Object value1) {
    return '$value1 admin';
  }

  @override
  String legacyUi68401f3c9e(Object value1, Object value2) {
    return '$value1$value2 از هر معامله';
  }

  @override
  String get legacyUi526698fef7 => 'نمی توان ماشین های تازه ای را به کار برد.';

  @override
  String legacyUie9b7179dd3(Object value1) {
    return 'مقالات ($value1)';
  }

  @override
  String get legacyUiefd8314874 => 'نمی توان از دستورات تازه استفاده کرد.';

  @override
  String get legacyUie214b8a299 => 'سند';

  @override
  String legacyUidb4675bc22(Object value1) {
    return 'توازن $value1';
  }

  @override
  String legacyUi16be827cb6(Object value1) {
    return 'وسیله نقلیه$value1';
  }

  @override
  String get legacyUibd5caf1601 =>
      'پیگیری توسط محدودیت مجوز نرم افزار متوقف می شود.';

  @override
  String get legacyUid8663517be => 'آخرین بررسی ها:';

  @override
  String get legacyUi1be0035c25 => 'خود';

  @override
  String get legacyUi5f1184f7df => 'جهانی';

  @override
  String get legacyUif5f940cfe2 => 'نجات اجازه ها';

  @override
  String legacyUi8a9135d5ad(Object value1) {
    return '$value1 درصد جمع آوری شده';
  }

  @override
  String legacyUi3b0c54fa00(Object value1) {
    return 'برنامه ریزی $value1';
  }

  @override
  String legacyUi16ff2e7fa9(Object value1) {
    return 'دالاس $value1';
  }

  @override
  String legacyUi4956298616(Object value1, Object value2) {
    return '$value1 تریال $value2';
  }

  @override
  String legacyUi120d777276(Object value1) {
    return 'پرداخت $value1';
  }

  @override
  String legacyUi617d0ebe3d(Object value1, Object value2) {
    return '$value1 از $value2 برنامه';
  }

  @override
  String get legacyUi25422daedb => 'ماشین بدون نام';

  @override
  String legacyUicbbe928bb9(Object value1) {
    return 'تعداد بازدید: $value1';
  }

  @override
  String legacyUiec60ebb81f(Object value1) {
    return 'خدمات مشتری: $value1';
  }

  @override
  String legacyUiced28bc228(Object value1) {
    return 'اعتبارات حساب: $value1';
  }

  @override
  String get legacyUic1a90693df => 'دنبال کردن فعال';

  @override
  String legacyUi4bdc33e519(Object value1, Object value2) {
    return '$value1 · $value2 روز';
  }

  @override
  String get legacyUi889f282a7d => 'انتخاب تاریخ و زمان';

  @override
  String get legacyUi83cbbbc297 => 'تغییر خدمات Save';

  @override
  String get legacyUi69feaaf8cd => 'همه تاریخ ها';

  @override
  String get legacyUi0c6c4102d4 => 'انتخابی';

  @override
  String legacyUic57882f9c9(Object value1) {
    return 'وضعیت: $value1';
  }

  @override
  String legacyUiae3c1f8817(Object value1) {
    return 'این دستور را به شماره $value1 ارسال کنید.';
  }

  @override
  String legacyUic51f739b4e(Object value1) {
    return 'کاربران متعهد ($value1)';
  }

  @override
  String get legacyUibc7819b34f => 'نامشخص';

  @override
  String legacyUi46aece3259(Object value1) {
    return '$value1 از این ماشین حذف کنید؟';
  }

  @override
  String legacyUi3d2bb84b75(Object value1, Object value2) {
    return 'ارزش زنده: $value1 $value2';
  }

  @override
  String legacyUieb3a3daafa(Object value1) {
    return 'کد : $value1';
  }

  @override
  String legacyUi93aa5178d6(Object value1) {
    return 'نوع فایل : $value1';
  }

  @override
  String legacyUi0e12da1c5e(Object value1) {
    return 'فایل : $value1';
  }

  @override
  String legacyUi3ce1585208(Object value1) {
    return 'دانلود : $value1';
  }

  @override
  String legacyUiaeafae8a12(Object value1) {
    return 'مشاهده : $value1';
  }

  @override
  String legacyUi39d7217391(Object value1) {
    return 'روزهای : $value1';
  }

  @override
  String legacyUi4439ddf5a2(Object value1) {
    return 'تولید: $value1';
  }

  @override
  String legacyUid5c6adaee3(Object value1) {
    return '$value1 از این راننده حذف کنید؟';
  }

  @override
  String get legacyUieb7eb7a819 => 'انتخاب فایل';

  @override
  String get legacyUi8f8dd8dbd3 => 'پنهان از admin';

  @override
  String get legacyUi65d06317e9 =>
      'کاربران آدرنال می توانند این مقاله را ببینند';

  @override
  String get legacyUic0e9577a75 => 'فقط صاحب کار می تواند ببیند';

  @override
  String legacyUi864cf8bc08(Object value1) {
    return 'امتیازها : $value1';
  }

  @override
  String legacyUi90d40c4249(Object value1) {
    return 'ریشه : $value1';
  }

  @override
  String get legacyUia4d06ed284 => 'ماجرای خودرو';

  @override
  String legacyUifba61e1a50(Object value1, Object value2, Object value3,
      Object value4, Object value5, Object value6) {
    return '$value1 • $value2 • ارسال $value3 • ارسال $value4 • بازگرداندن $value5$value6';
  }

  @override
  String legacyUi9c07a085f8(Object value1, Object value2) {
    return '$value1 از $value2 کسب و کار';
  }

  @override
  String legacyUi26b3b5dfb3(Object value1) {
    return '$value1 بازگرداندن';
  }

  @override
  String legacyUi05563fda41(Object value1, Object value2, Object value3) {
    return 'شماره: $value1 • $value2 $value3';
  }

  @override
  String legacyUi26400a7353(Object value1, Object value2) {
    return '$value1 خودروهای انتخاب شده $value2';
  }

  @override
  String legacyUi8f4ab245d3(Object value1, Object value2) {
    return 'ماشین آلات : $value1$value2';
  }

  @override
  String get legacyUi493de0b548 => 'شرح پایان یافت';

  @override
  String legacyUi78218dbd5f(Object value1, Object value2, Object value3) {
    return '$value1 · $value2 · $value3 روز';
  }

  @override
  String legacyUi13e7357d18(Object value1) {
    return 'دریافت $value1';
  }

  @override
  String get legacyUi7e72a446c4 => 'فیلترهای پرداخت پنهان';

  @override
  String get legacyUi8f642c1d28 => 'نمایش فیلتر پرداخت';

  @override
  String legacyUi184c3f0cbb(Object value1) {
    return 'شماره حساب کاربری: $value1';
  }

  @override
  String legacyUi281961b9ee(Object value1) {
    return 'تعداد : $value1';
  }

  @override
  String legacyUib40416c0af(Object value1) {
    return 'نوع پرداخت: $value1';
  }

  @override
  String legacyUia0d65517a6(Object value1) {
    return 'روش پرداخت: $value1';
  }

  @override
  String legacyUic2d62e9f71(Object value1) {
    return 'برچسب ها: $value1';
  }

  @override
  String legacyUib0f627962a(Object value1) {
    return 'ارائه دهنده : $value1';
  }

  @override
  String legacyUie802a1b0a0(Object value1) {
    return 'ارائه دهنده Ref: $value1';
  }

  @override
  String legacyUi2751887374(Object value1) {
    return 'از : $value1';
  }

  @override
  String legacyUi250106ee83(Object value1) {
    return 'تا: $value1';
  }

  @override
  String legacyUi5ff8e9357b(Object value1) {
    return 'ثبت شده توسط: $value1';
  }

  @override
  String legacyUi7565bbdff9(Object value1) {
    return 'وسیله نقلیه$value1';
  }

  @override
  String legacyUi2b542f8050(Object value1) {
    return 'IMEI: $value1';
  }

  @override
  String legacyUi76e24a00cf(Object value1) {
    return 'برنامه: $value1';
  }

  @override
  String legacyUi972db7d65e(Object value1) {
    return 'کد اشتباه: $value1';
  }

  @override
  String legacyUif147c11396(Object value1) {
    return 'پیام های ناخوشایند: $value1';
  }

  @override
  String get legacyUic3146cdbec =>
      'یک بلیط برای شروع یک مکالمه پشتیبانی ایجاد کنید.';

  @override
  String legacyUi2cbdc50885(Object value1) {
    return '$value1 از این حساب مدیر حذف کنید؟';
  }

  @override
  String legacyUi073ab8a05c(Object value1, Object value2) {
    return '$value1 امتیاز - $value2 امتیاز';
  }

  @override
  String legacyUidcc59f9fcf(Object value1) {
    return 'انتخاب $value1';
  }

  @override
  String get legacyUi7a19b6deae => 'هیچ گزینه ای در دسترس نیست';

  @override
  String get legacyUif28cfb8eb0 => '1 تیتر';

  @override
  String legacyUidf08f563b7(Object value1) {
    return 'فایل های انتخابی، تا $value1';
  }

  @override
  String get legacyUi5f2b4010d1 => '1 پرداخت';

  @override
  String get legacyUi876081608a => 'ماشین آلات - 1';

  @override
  String legacyUia034f3f5e5(Object value1) {
    return 'تعداد کل $value1';
  }

  @override
  String legacyUic07d143675(Object value1) {
    return 'ماشین آلات جدید ($value1)';
  }

  @override
  String legacyUiff384c8aa4(Object value1) {
    return '$value1 بازدید از این سایت';
  }

  @override
  String legacyUicb6d241451(Object value1, Object value2) {
    return '$value1 فایل - $value2 نوع کاربر';
  }

  @override
  String get legacyUif63f04564a => 'نوع کاربر را دانلود کنید';

  @override
  String get legacyUi74b1d89d85 => 'فایل را انتخاب کنید';

  @override
  String get legacyUi62783d600b => 'نمایش در دسترس کاربران';

  @override
  String get legacyUi38fc177e28 => 'پنهان از کاربران';

  @override
  String legacyUibce346e856(Object value1, Object value2) {
    return '$value1 کاربر$value2';
  }

  @override
  String get legacyUi674b652fca => 'تغییر تاریخ';

  @override
  String get legacyUi08d0e4f72a => 'در حال بارگذاری transactions…';

  @override
  String get legacyUib3a56d64d2 =>
      'هیچ معامله ای با این فیلتر ها مطابقت ندارد.';

  @override
  String get legacyUi049ac820da => 'کار کردن…';

  @override
  String legacyUie783127bc1(Object value1) {
    return 'ثبت نام $value1';
  }

  @override
  String legacyUieb587f7802(Object value1) {
    return 'صفحه نمایش جدید $value1';
  }

  @override
  String get legacyUi1dfc507715 =>
      'دستورالعمل کشور و قبل از تلفن همراه در دسترس نیست. شما می توانید به صورت دستی نیز آن را تنظیم کنید.';

  @override
  String get legacyUia7c1498ab2 =>
      'شما برای اطلاع رسانی ایمیل پروفایل ثبت شده اید.';

  @override
  String get legacyUi77653a7db4 =>
      'برای دریافت اطلاعات جدید از ایمیل و حساب کاربری خود ثبت نام کنید.';

  @override
  String get legacyUid3b8add13e => 'گزینه های غیر قابل دسترس';

  @override
  String legacyUi08b544b680(Object value1) {
    return 'رانندگی $value1';
  }

  @override
  String legacyUi6c783ae69f(Object value1) {
    return 'نمایش 10 از $value1 آخرین هشدارها';
  }

  @override
  String get legacyUi45ef37a941 => 'هیچ پیام ارائه نشده است.';

  @override
  String get legacyUia2ae39a298 => 'کانال ناشناخته';

  @override
  String get legacyUiceafde86d6 => 'ارسال';

  @override
  String get legacyUi46cefb25e2 => 'ارسال فرمان';

  @override
  String legacyUib3d1704245(Object value1) {
    return 'ساعت های روز: $value1';
  }

  @override
  String legacyUi735f148a9a(Object value1) {
    return 'نوع : $value1';
  }

  @override
  String legacyUi828a91effc(Object value1, Object value2, Object value3) {
    return '$value1 از $value2 خودرو • $value3 انتخاب شده';
  }

  @override
  String legacyUia0ebdc2307(Object value1, Object value2, Object value3) {
    return '$value1 مشاهده شده • $value2/$value3 بارگذاری شده';
  }

  @override
  String legacyUi1d483a1343(Object value1) {
    return '$value1 از این کاربران حذف کنید';
  }

  @override
  String legacyUi02b84d460d(Object value1) {
    return '$value1 امکان پذیر برای ارسال';
  }

  @override
  String get legacyUi65ad788d45 => 'پرداخت غیر قابل دسترسی';

  @override
  String get legacyUi7bb4f2808b =>
      'کاربران می توانند به خودروهای اختصاص داده دسترسی داشته باشند';

  @override
  String get legacyUi26b21a0d91 => 'کاربران زیر غیر فعال هستند';

  @override
  String legacyUibceb1630f0(Object value1, Object value2) {
    return '$value1 فایل - $value2 نوع سند';
  }

  @override
  String get legacyUi107b9056eb => 'نوع راننده های حمل';

  @override
  String legacyUifd7e37cf51(Object value1, Object value2) {
    return '$value1 از $value2 راننده';
  }

  @override
  String legacyUi14b274c7ae(Object value1, Object value2) {
    return '$value1 از $value2 خودرو';
  }

  @override
  String legacyUi79a100acf7(Object value1) {
    return '$value1 حذف کنید';
  }

  @override
  String legacyUi26875fe2e3(Object value1, Object value2) {
    return '$value1 فایل - $value2 نوع خودرو';
  }

  @override
  String legacyUi7970bd3e0b(Object value1) {
    return '$value1 نمی توان به کار برد.';
  }

  @override
  String get legacyUi5eaf2646c3 => 'نوع حمل و نقل خودرو';

  @override
  String get legacyUi6ca60537ae => 'نشان دادن در اسناد خودرو';

  @override
  String get legacyUi4e3d045a97 => 'پنهان از کاربران';

  @override
  String get legacyUid3ce77345e => 'تاریخچه سنسور';

  @override
  String legacyUi5aba89cd2f(Object value1) {
    return '$value1 امتیاز';
  }

  @override
  String get legacyUie86a33f16a => 'همه جغرافیای';

  @override
  String legacyUi5321a316d0(Object value1) {
    return 'منبع : $value1';
  }

  @override
  String legacyUifabeb88d9c(Object value1) {
    return '$value1 انتخاب شده';
  }

  @override
  String legacyUi343ceded71(Object value1) {
    return 'برچسب ها: Geofence (Top $value1)';
  }

  @override
  String legacyUide36170209(Object value1) {
    return 'انواع هشدار (Top $value1)';
  }

  @override
  String legacyUi019e5212ef(Object value1, Object value2) {
    return '$value1 km/h (تاریخ $value2)';
  }

  @override
  String legacyUicaae0add4a(Object value1, Object value2) {
    return '$value1 روز فعال$value2';
  }

  @override
  String legacyUi7911e1ad0c(Object value1, Object value2) {
    return '$value1 نتیجه $value2';
  }

  @override
  String legacyUi15b175bbc9(Object value1) {
    return 'تولید شده $value1';
  }

  @override
  String legacyUi92a50db48d(Object value1) {
    return 'گزارش $value1 گزارش';
  }

  @override
  String legacyUida6472ea1a(Object value1) {
    return '$value1 خودرو در این شرکت قرار دارد.';
  }

  @override
  String get legacyUib0c379b2f8 => 'انتخاب گروه خودرو';

  @override
  String get legacyUi23d6943e8b => 'انتخاب خودروها';

  @override
  String legacyUi47b7508acb(Object value1) {
    return 'کارآفرینی ($value1)';
  }

  @override
  String legacyUid495bed9d8(Object value1) {
    return 'انتخاب همه بینایی ($value1)';
  }

  @override
  String legacyUi096909f019(Object value1, Object value2) {
    return '$value1 ماشین$value2';
  }

  @override
  String legacyUie003b8a491(Object value1) {
    return 'Max $value1 روز برای این نوع گزارش';
  }

  @override
  String legacyUif386fe6e70(Object value1) {
    return 'روشنایی ($value1)';
  }

  @override
  String get legacyUi706049c6a9 => 'انتخاب یک سنسور';

  @override
  String legacyUi2841c7f501(Object value1) {
    return 'هیچ گزارشی برای \"$value1\" پیدا نشد';
  }

  @override
  String legacyUi8002c1aa36(Object value1) {
    return 'استفاده از $value1';
  }

  @override
  String legacyUieaa190f343(Object value1) {
    return '$value1 امکان';
  }

  @override
  String legacyUidc179fe07f(Object value1) {
    return 'محدودیت سرعت باید حداقل 1 $value1 باشد.';
  }

  @override
  String legacyUi11003e8471(Object value1) {
    return '$value1 کانال های تحویل';
  }

  @override
  String legacyUidc7454d672(Object value1) {
    return 'آخرین بازدید $value1';
  }

  @override
  String get legacyUi7968beb979 => 'کد -';

  @override
  String legacyUi0528ad37c9(Object value1, Object value2) {
    return '$value1 از $value2 لینک';
  }

  @override
  String get legacyUiac2a036e38 => 'هنوز فعالیت نداریم';

  @override
  String legacyUi3a4361ec75(Object value1) {
    return '«$value1» به طور دائم حذف خواهد شد.';
  }

  @override
  String get legacyUi50a9e13fce => 'نام نام Geofence';

  @override
  String legacyUi760cb5d683(Object value1, Object value2) {
    return '$value1 امتیاز$value2';
  }

  @override
  String legacyUifa6e784713(Object value1) {
    return 'حذف #$value1';
  }

  @override
  String legacyUi27a25269f5(Object value1) {
    return 'تمیز کردن ($value1 متر)';
  }

  @override
  String get legacyUi39706b5a17 => 'هنوز جغرافیایی نداریم';

  @override
  String get legacyUi1bf6cb6c45 => 'جغرافیای آماده';

  @override
  String get legacyUi5d437ca98b =>
      'این اتفاق برای جغرافیای این کشور رخ خواهد داد.';

  @override
  String get legacyUi6d8b4724c6 => 'جغرافیایی متوقف شد';

  @override
  String get legacyUi7e9f5c3026 => 'حداقل دو نقطه را در نقشه قرار دهید.';

  @override
  String get legacyUi28134edb87 => 'Edit در نقشه';

  @override
  String get legacyUi0f873fbc31 => 'دانلود روی نقشه';

  @override
  String legacyUi48f6c8c8ac(Object value1) {
    return '$value1متر';
  }

  @override
  String legacyUicde59da67c(Object value1) {
    return '$value1 دقیقه';
  }

  @override
  String get legacyUi4bd1e22ea7 => 'مسیر نامحدود';

  @override
  String legacyUi198f442dfb(Object value1) {
    return 'آرتور $value1';
  }

  @override
  String legacyUibae08b3767(Object value1, Object value2) {
    return 'خط $value1: $value2';
  }

  @override
  String get legacyUi93039e609d => 'نه قرار';

  @override
  String get legacyUid33a96e366 => 'انتخاب روی نقشه';

  @override
  String get legacyUiecd575d434 =>
      'در نقشه های زنده و هشدار های نزدیک بودن مشاهده می شود.';

  @override
  String get legacyUi92a172ce15 =>
      'از هشدارها پنهان شده است؛ در لیست باقی می ماند.';

  @override
  String get legacyUi8019307fe5 => 'نام POI';

  @override
  String get legacyUid14e0c02a9 => 'Tracking در دسترس';

  @override
  String legacyUic814ea2b6e(Object value1) {
    return 'شروع کار : $value1';
  }

  @override
  String legacyUic926abedfd(Object value1) {
    return 'خدمات مشتری: $value1';
  }

  @override
  String legacyUiae0052da76(Object value1) {
    return 'تعداد بازدید کنندگان : $value1';
  }

  @override
  String legacyUi633ec01c21(Object value1, Object value2) {
    return '$value1 • $value2 روز';
  }

  @override
  String get legacyUicf765512cc => 'ارسال…';

  @override
  String get legacyUi50756f98a3 => 'درخواست تجدید نظر';

  @override
  String legacyUid52adacef9(Object value1) {
    return 'درخواست #$value1';
  }

  @override
  String get legacyUicfeb791a76 => 'درخواست های متوقف شده';

  @override
  String legacyUif0d8958371(Object value1, Object value2, Object value3,
      Object value4, Object value5) {
    return '$value1\n$value2 • $value3 روز\n$value4 $value5\n\nمدیر شما باید پرداخت را قبل از گسترش خدمات تایید کند.';
  }

  @override
  String get legacyUifdb17036d5 => 'OpenVTS کاربر';

  @override
  String legacyUif7e83b3f19(Object value1) {
    return 'دانلود بازی با نام خود را باز کنید ($value1)';
  }

  @override
  String legacyUi54e519da7f(Object value1) {
    return 'اشتباهات : $value1';
  }

  @override
  String get legacyUi7eb29d3565 => 'تاریخ & زمان';

  @override
  String get legacyUib1deb07e61 => 'Open Geofence';

  @override
  String get legacyUi1dce4bf43b => 'باز کردن POI';

  @override
  String get legacyUi4a0d050737 => 'راه باز';

  @override
  String get legacyUib6bd42e4e7 => 'در حال انجام';

  @override
  String get legacyUi91edf8aff9 => 'در یک سفر';

  @override
  String get legacyUi20c7c5522f => 'آماده';

  @override
  String get legacyUi0a2b58e839 => 'هیچ تعهدی';

  @override
  String get legacyUi6cf3d41f08 => 'همه trips';

  @override
  String get legacyUif7a616a336 => 'دسترسی ممنوع';

  @override
  String get legacyUiac7b5dd3a8 => 'دریافت کننده غیر قابل دسترسی';

  @override
  String get legacyUi936d2e8552 => 'موضوع خودرو';

  @override
  String get legacyUi51cea59031 => 'موضوع مسیر';

  @override
  String get legacyUia972b55b1a => 'موضوع را برای فرستادن توضیح دهید.';

  @override
  String get legacyUie0cdc02f99 => 'ساعت 12';

  @override
  String get legacyUif910251f7c => '24 ساعته';

  @override
  String get legacyUi34ce147724 => 'چپ به راست';

  @override
  String get legacyUida502a644e => 'حق به چپ';

  @override
  String get legacyUiec45717e13 => 'تماس با فرستنده برای جزئیات';

  @override
  String get legacyUi8a783eb3d6 => 'تعهدات پذیرفته شده';

  @override
  String get legacyUi00e1e19595 => 'آغاز سفر';

  @override
  String get legacyUi0015b1903d =>
      'سفرها معمولاً از تلسمی خودرو شروع می شود. این دستاورد را تنها در هنگام شروع سفر استفاده کنید.';

  @override
  String get legacyUib20bd98ae2 => 'اضافه کردن نظرات';

  @override
  String get legacyUi42477e82cf => 'نمی توان از ناحیه ی دریایی استفاده کرد.';

  @override
  String get legacyUiea0bd6ff3d => 'پایان کامل';

  @override
  String get legacyUi3d93beaa39 => 'یک فایل غیر خالی را تا 5MB انتخاب کنید.';

  @override
  String get legacyUid2085cce0d => 'یک فایل را برای اپل انتخاب کنید.';

  @override
  String get legacyUid0193e6956 => 'نوع یک سند را انتخاب کنید.';

  @override
  String get legacyUif378218081 => 'حداقل 2 شخصیت را وارد کنید.';

  @override
  String get legacyUi63f72dce85 => 'فایل انتخاب';

  @override
  String get legacyUi1255774559 => 'وظایف امروز';

  @override
  String get legacyUi3528465759 => 'پایان دادن trips';

  @override
  String get legacyUi28793a4155 => 'پایان دادن متوقف';

  @override
  String get legacyUi1683af6ce8 => 'انتظار متوقف کردن';

  @override
  String mobilePluralTrips(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سفر',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralBlockedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خودروی مسدودشده حذف شد.',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralSelectedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خودرو انتخاب شد',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralUsers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کاربر',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralActiveDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روز فعال',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralResults(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتیجه',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خودرو',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نقطه',
    );
    return '$_temp0';
  }

  @override
  String get relativeJustNow => 'فقط الان';

  @override
  String relativeMinutesAgo(int count) {
    return '${count}m پیش';
  }

  @override
  String relativeHoursAgo(int count) {
    return '$count ساعت پیش';
  }

  @override
  String relativeDaysAgo(int count) {
    return '${count}d قبل';
  }

  @override
  String get relativeYesterday => 'دیروز';

  @override
  String savingChangesForTab(String tab) {
    return '$tab تغییر در…';
  }

  @override
  String unsavedChangesForTab(String tab) {
    return 'شما $tab تغییر را ذخیره نکرده اید.';
  }

  @override
  String get saving => 'در حال ذخیره…';

  @override
  String validationRequired(String field) {
    return '$field الزامی است';
  }

  @override
  String validationAscii(String field) {
    return '$field باید شامل فقط شخصیت های ASCII باشد';
  }

  @override
  String validationMinCharacters(String field, int count) {
    return '$field باید حداقل $count شخصیت باشد';
  }

  @override
  String validationMaxCharacters(String field, int count) {
    return '$field باید $count شخصیت یا کمتر باشد';
  }

  @override
  String validationMinDigits(String field, int count) {
    return '$field باید حداقل $count عدد باشد';
  }

  @override
  String validationMaxDigits(String field, int count) {
    return '$field باید $count عدد یا کمتر باشد';
  }

  @override
  String validationNumeric(String field) {
    return '$field باید عدد باشد';
  }

  @override
  String validationMinimumCharacters(int count) {
    return 'حداقل $count شخصیت';
  }

  @override
  String get validationValidEmail => 'ارسال آدرس ایمیل معتبر';

  @override
  String get validationValidNumber => 'شماره قابل اجرا را وارد کنید';

  @override
  String get validationNonnegativeCredits => 'اعتبارات نمی توانند منفی باشند';

  @override
  String get validationConfirmPassword => 'لطفاً رمز عبور را تایید کنید';

  @override
  String get validationPasswordsMismatch => 'رمز عبور با هم مطابقت ندارد';

  @override
  String get validationStandardVin =>
      'VIN باید 17 شخصیت آلپانمومی باشد (با عدم I، O، Q)';

  @override
  String get validationVinAlphanumeric =>
      'VIN فقط حروف و اعداد را باید شامل باشد';

  @override
  String get validationThisField => 'این زمینه';

  @override
  String get validationFieldSimNumber => 'SIM شماره';

  @override
  String get mobileDataBackup => 'اطلاعات Backup';

  @override
  String get mobileEffectiveRetention => 'حفظ موثر';

  @override
  String get mobileAdministratorLimit => 'مدیریت محدودیت';

  @override
  String get mobilePolicySource => 'منبع سیاست';

  @override
  String mobileUseAdministratorPolicy(String value1) {
    return 'استفاده از سیاست های مدیر ($value1)';
  }

  @override
  String get mobileRetentionCleanupNotice =>
      'تلسمی تاریخی که قدیمی تر از دوره نگهداری است، با پاکسازی برنامه ریزی شده حذف می شود. افزایش نگهداری اطلاعات حذف شده را بازگرداندن نمی کند.';

  @override
  String mobileRetentionLimitError(String value1) {
    return 'مدت نگهداری نباید بیش از $value1 روز باشد.';
  }

  @override
  String get mobileRetentionLoadError => 'امکان نگهداری اطلاعات';

  @override
  String get mobileRetentionSaveError => 'امکان حفظ اطلاعات بدون ذخیره سازی';

  @override
  String get mobileRetentionSaved => 'اطلاعات حفظ شده به روز رسانی';

  @override
  String get mobileRetentionUnsupported =>
      'سرور یک سیاست نگهداری ناپذیر را بازگردانده است. نوشتن نادرست است.';

  @override
  String get mobileDiscardDetailChanges =>
      'تغییرات از دست خواهند گرفت. ادامه می دهید؟';

  @override
  String get mobileLiveTrackingReconnecting =>
      'بازسازی ارتباطات با بازگرداندن…';

  @override
  String get mobileLastConnection => 'آخرین ارتباط';

  @override
  String get mobileTeamLoadError => 'تیم نمی توانست باردار شود.';

  @override
  String get mobilePermissionsLoadError =>
      'اجازه ها نمی توانستند بارگذاری شوند.';

  @override
  String get mobileActivityLoadError => 'فعالیت نمی تواند بارگذاری شود.';

  @override
  String get mobilePermissionsRetryError =>
      'امکان بارگذاری یا ذخیره کردن مجوز. لطفاً دوباره امتحان کنید.';

  @override
  String get mobilePermissionMaps => 'نقشه‌ها';

  @override
  String get mobilePermissionLandmarks => 'مکان های';

  @override
  String get mobilePermissionShareTracking => 'اشتراک گذاری لینک های پیگیری';

  @override
  String get mobilePrivacyPolicyLink => 'سیاست حفظ حریم خصوصی';

  @override
  String get mobilePageLinkError =>
      'نمی توانم این صفحه را باز کنم. لطفاً دوباره امتحان کنید.';

  @override
  String get mobileInvalidServerQr => 'این کد QR شامل یک سرور URL معتبر نیست.';

  @override
  String get mobileServerUrlUpdated => 'URL روز رسانی';

  @override
  String get mobileServerUrlSaveFailed =>
      'نمی توان این سرور را ذخیره کرد URL. سعی کنید دوباره';

  @override
  String get mobileCameraConfigureManually =>
      'دوربین غیر قابل دسترسی. سیستم عامل URL را به صورت دستی تنظیم کنید.';

  @override
  String get mobileScanServerQr => 'دانلود کد QR Server';

  @override
  String get mobileServerQrInstruction =>
      'به دوربین خود را به کد QR نشان دهید که شامل کل API URL است.';

  @override
  String get mobileCameraPermissionManual =>
      'دوربین غیر قابل دسترسی. اجازه دوربین را بررسی کنید یا به صورت دستی تنظیم کنید.';

  @override
  String get mobileCameraUnavailableDevice =>
      'دوربین اسکن در این دستگاه قابل استفاده نیست.';

  @override
  String get mobileConfigureManually => 'تنظیمات دستی';

  @override
  String get mobileScanServerQrAction => 'دانلود کد QR';

  @override
  String get mobileTrackingVehicleUnavailable =>
      'این خودرو در دسترس نیست یا دیگر به حساب شما اختصاص داده نشده است.';

  @override
  String get mobileClusterSafetyDescription =>
      'گروه های نزدیک از خودروها. دیدهای عمیق به طور خودکار گروه بندی می شوند تا نقشه را پاسخگوی نگه داشته باشند.';

  @override
  String get mobileWaitingForVehicle => 'منتظر ماشین…';

  @override
  String get mobileLicenseTrackingBlocked => 'دانلود متن کامل: License Blocked';

  @override
  String get mobileServiceTrackingBlocked =>
      'دنبال کردن غیر قابل دسترسی: سرویس متوقف شده';

  @override
  String get mobileNoTrackingDevice => 'هیچ دستگاه پیگیری اختصاص داده نشده';

  @override
  String get mobileVehicleTracking => 'موتورهای پیگیری';

  @override
  String get mobileLastGps => 'آخرین GPS';

  @override
  String get mobileCurrentMonthTransactionsEmpty => 'این ماه هیچ معامله ای';

  @override
  String get mobileViewAllHistory => 'مشاهده تمام تاریخ';

  @override
  String get mobileTrackVehicle => 'راه آهن';

  @override
  String get mobileGpsTimeUnavailable => 'GPS ساعته بدون نیاز';

  @override
  String get mobileWaitingGps => 'انتظار GPS مکان';

  @override
  String get mobileLiveConnectionConnected => 'ارتباطات زنده مرتبط';

  @override
  String get mobilePauseFollowVehicle => 'استراحت بعد از ماشین';

  @override
  String get mobileFollowVehicle => 'دنبال کردن خودرو';

  @override
  String get mobileVehicleNoLocation => 'این ماشین هنوز محل قابل اجرا ندارد.';

  @override
  String get mobileLoadingVehicle => 'حمل و نقل خودرو…';

  @override
  String get mobileVehicleLoadRetry =>
      'نمی توان این ماشین را حمل کرد. بازگرداندن';

  @override
  String get mobileErrorSessionExpired =>
      'جلسه شما به پایان رسید. لطفا دوباره امضا کنید.';

  @override
  String get mobileErrorAccessDenied => 'شما دسترسی به این اطلاعات ندارید.';

  @override
  String get mobileErrorUnavailable => 'این اطلاعات دیگر در دسترس نیست.';

  @override
  String get mobileErrorTimeout =>
      'درخواست به وقت رسیده است. لطفاً دوباره امتحان کنید.';

  @override
  String get mobileErrorRateLimit =>
      'درخواست های زیاد. لطفا یک لحظه صبر کنید و دوباره سعی کنید.';

  @override
  String get mobileErrorServiceUnavailable =>
      'این اطلاعات به طور موقت در دسترس نیست. لطفا بعداً دوباره امتحان کنید.';

  @override
  String get mobileErrorConnection =>
      'نمی توان ارتباط کرد. اتصال اینترنت خود را بررسی کنید و دوباره سعی کنید.';

  @override
  String get mobileErrorSecureConnection =>
      'امکان ایجاد یک اتصال امن وجود ندارد. لطفا بعداً دوباره امتحان کنید.';

  @override
  String get mobileErrorCancelled =>
      'درخواست حذف شد. لطفاً دوباره امتحان کنید.';

  @override
  String get mobileErrorRequest =>
      'نمی توان درخواست را تکمیل کرد. لطفاً دوباره امتحان کنید.';

  @override
  String get mobileErrorTimeZone =>
      'نمی توانم منطقه زمان خود را شناسایی کنم. اپلیکیشن را باز کنید و دوباره سعی کنید.';

  @override
  String get adminLogBilling => 'صورتحساب';

  @override
  String get adminAddDevice => 'افزودن دستگاه';

  @override
  String get mobileBlockedOnPage => 'بلوک در صفحه';

  @override
  String get mobileExpiringOnPage => 'پایان نامه در صفحه';

  @override
  String get validationAccountNameLetter => 'نام باید حداقل یک حرف باشد';

  @override
  String get validationAccountNameCharacters => 'نام شامل حروف غیر قابل اجرا';

  @override
  String get validationAccountNameSpaces =>
      'نام ها نمی توانند فضای متناوبی را داشته باشند';

  @override
  String get validationAccountUsernameLetter =>
      'نام کاربری باید حداقل یک نامه باشد';

  @override
  String get validationAccountUsernameCharacters =>
      'نام کاربری شامل شخصیت های غیر قابل اجرا';

  @override
  String get validationAccountAddressText => 'آدرس شامل متن غیر قابل اجرا';

  @override
  String get validationAccountPostal => 'یک کد پست قابل اجرا وارد کنید';

  @override
  String get mobileCreateDriverError => 'نمی توان راننده را ایجاد کرد.';

  @override
  String get mobileCreateSubuserError => 'امکان ایجاد یک کاربر زیر را ندارید.';

  @override
  String get mobileLabelErrorRetry => 'تلاش مجدد';

  @override
  String get mobileLabelLoadMore => 'بارگذاری بیشتر';

  @override
  String get mobileLabelDateEnd => 'پایان تاریخ';

  @override
  String get mobileLabelValidationScopeRequired =>
      'لطفاً حداقل one وسیله نقلیه را انتخاب کنید';

  @override
  String get mobileLabelFilterAlertSeverity => 'سنگین';

  @override
  String get mobileLabelFilterAlertAckAcknowledged => 'شناخته شده';

  @override
  String get mobileLabelFilterLogsCategory => 'دسته‌بندی';

  @override
  String get mobileLabelFilterSensorSensor => 'سنسور';

  @override
  String get mobileLabelCatalogDetailsTitle => 'جزئیات خودرو';

  @override
  String get mobileLabelCatalogOverspeedTitle => 'سرعت غیرمجاز';

  @override
  String get mobileLabelCatalogGeofenceTitle => 'ژئوفنس';

  @override
  String get mobileLabelCatalogSensorTitle => 'سنسور';

  @override
  String get mobileLabelKpiEngineHours => 'ساعت موتور';

  @override
  String get mobileLabelKpiCritical => 'انتقاد';

  @override
  String get mobileLabelKpiAcknowledged => 'شناخته شده';

  @override
  String get mobileLabelDetailCopied => 'کاپی';

  @override
  String get mobileLabelDetailCopy => 'کپی';

  @override
  String get mobileConfigureSensor => 'تنظیمات سینسر';

  @override
  String get mobileCommandType => 'نوع فرمان';

  @override
  String get mobileCommandFields => 'تغییر فرماندهی ها قبل از ارسال';

  @override
  String get backendDiskPool => 'دانلود بازی';

  @override
  String get listenerDiskPool => 'دانلود فیلم Disk Pool';

  @override
  String get diskPoolData => 'اطلاعات Disk Pool';

  @override
  String get poolUnavailable => 'حسابداری غیر قابل دسترسی';

  @override
  String get poolPending => 'گزارش های پیش بینی شده در انتظار پردازش';

  @override
  String get jobVehicleId => 'شناسه ی خودرو';

  @override
  String get jobDistance => 'مسافت';

  @override
  String get jobMoving => 'در حرکت';

  @override
  String get jobTrips => 'سفرها';

  @override
  String get jobStatus => 'وضعیت';

  @override
  String get jobVehicle => 'خودرو';

  @override
  String get jobVelocity => 'سرعت';

  @override
  String get jobEngine => 'موتور';

  @override
  String get jobIdle => 'درجا کار می‌کند';

  @override
  String get jobStopped => 'متوقف';

  @override
  String get jobAlerts => 'هشدارها';

  @override
  String get jobType => 'نوع';

  @override
  String get jobTop => 'سرعت حداکثر';

  @override
  String get jobAverage => 'سرعت متوسط';

  @override
  String get jobStart => 'شروع';

  @override
  String get jobEnd => 'پایان';

  @override
  String get jobLocation => 'مکان';

  @override
  String get jobDriver => 'راننده';

  @override
  String get jobTimestamp => 'تاریخ و زمان';

  @override
  String get jobCreateError => 'گزارش نمی توانست تولید شود.';

  @override
  String get jobSeeSaved => 'مشاهده گزارش های ذخیره شده';

  @override
  String get jobSpeedLimit => 'محدودیت سرعت';

  @override
  String get jobUnavailable => 'انتخاب دیگر در دسترس نیست.';

  @override
  String get mobileAcknowledgement => 'شناختن';

  @override
  String get fleetAllLabel => 'همه';

  @override
  String get fleetTimeline => 'زمانه';

  @override
  String get homeVersion => 'نسخه';

  @override
  String get jobEmptyPlan => 'هیچ تعهدی در این دوره';

  @override
  String get jobEventTime => 'زمان اتفاق';

  @override
  String get jobLast => 'آخرین update';

  @override
  String get jobGaps => 'گزارش های غیرا';

  @override
  String get jobIgnition => 'سوئیچ';

  @override
  String get jobPacketType => 'بسته بندی نوع';

  @override
  String get jobNotes => 'نوار';

  @override
  String get jobLocalTime => 'زمان نمایش در زمان محلی دستگاه';

  @override
  String get jobZone => 'منطقه زمان';

  @override
  String get jobYes => 'بله';

  @override
  String get jobNo => 'خیر';

  @override
  String get jobLoadError => 'گزارش نمی توانست بارگذاری شود.';

  @override
  String get mapFloat => 'نقشه پرتابی باز';

  @override
  String get mapFloatError =>
      'نمی توان نقشه پرتابی را باز کرد. اجازه تصویر در عکس برای OpenVTS را در تنظیمات Android بررسی کنید.';

  @override
  String get cameraLive => 'ویدیوی زنده';

  @override
  String get cameraLiveBadge => 'زنده';

  @override
  String get cameraOffline =>
      'دانلود بازی Dashcam offline. برای تماشای ویدیو زنده یا ضبط شده، آن را دوباره متصل کنید.';

  @override
  String get cameraReplayFailed =>
      'نمی توانم ضبط را نصب کنم. ارتباط را بررسی کنید و دوباره سعی کنید.';

  @override
  String get cameraMute => 'قطع صدا';

  @override
  String get cameraUnmute => 'وصل صدا';

  @override
  String get cameraVolume => 'بلندی صدای ویدیو';

  @override
  String get cameraTalk => 'گفتگو با راننده';

  @override
  String get cameraStopTalk => 'خاموش کردن میکروفون';

  @override
  String get cameraMicPermission =>
      'اجازه دسترسی میکروفون در تنظیمات برای صحبت کردن با راننده.';

  @override
  String get cameraTalkFailed =>
      'Intercom غیر قابل دسترسی. میکروفون را خاموش کنید.';

  @override
  String get cameraResize => 'برای تغییر اندازه بکشید';

  @override
  String get cameraMove => 'برای جابه‌جایی ویدیو بکشید';

  @override
  String get cameraSpeed => 'سرعت پخش';

  @override
  String get cameraReconnect => 'بازسازی…';

  @override
  String get cameraChannel => 'کانال';

  @override
  String get cameraAddWindow => 'باز کردن کانال در پنجره جدید';

  @override
  String get cameraFloat => 'باز کردن ویدیو در حالت تصویر در تصویر';

  @override
  String get cameraFloatError =>
      'نمی توان ویدئو پرتابی را باز کرد. اجازه تصویر در عکس برای OpenVTS را در تنظیمات Android بررسی کنید.';

  @override
  String get cameraShowWindow => 'پنجره ای به جلو برسانید';

  @override
  String cameraWindowLimit(int count) {
    return 'تا $count پنجره ویدئویی می توانند در یک زمان باز شوند. یک پنجره را ببندید تا کانال دیگری باز شود.';
  }

  @override
  String get cameraWait => 'ارتباط با دوربین…';

  @override
  String get cameraRecordingWait => 'دانلود فیلم های بارگذاری…';

  @override
  String get cameraNoFrames =>
      'هیچ ویدئو از Dashcam. بررسی ارتباط و بازگرداندن آن';

  @override
  String get cameraPaused => 'ویدئو در حالی که برنامه در پشت سر بود، متوقف شد.';

  @override
  String get cameraFailed =>
      'ویدئو زنده در دسترس نیست. دوربین و دسترسی شما را بررسی کنید.';

  @override
  String get cameraReplay => 'بازپخش ویدیو';

  @override
  String get cameraRange => 'یک دوره گذشته تا 24 ساعت را انتخاب کنید.';

  @override
  String get cameraNoVideo =>
      'هیچ ثبت نام برای این زمان و کیفیت. زمان و یا کیفیت دیگری را امتحان کنید.';

  @override
  String get cameraBusy =>
      'دوربین ها در حال کار و یا offline. پنجره های دیگر را باز کنید و دوباره سعی کنید.';

  @override
  String get cameraReplayEnd => 'پایان ثبت نام انتخاب شده';

  @override
  String get cameraPlay => 'پخش ویدیو';

  @override
  String get cameraExpand => 'تمام‌صفحه';

  @override
  String get cameraShrink => 'خروج از حالت تمام‌صفحه';

  @override
  String get cameraQuality => 'کیفیت ضبط';

  @override
  String get cameraOptimized => 'Optimize';

  @override
  String get mapReplayLabel => 'بازپخش';

  @override
  String get mapEventsLabel => 'رویدادها';
}
