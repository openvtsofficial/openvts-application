// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get networkOffline => 'ไม่มีการเชื่อมต่ออินเทอร์เน็ต';

  @override
  String get shareTrackAction => 'แชร์';

  @override
  String get shareTrackFailure => 'ไม่สามารถแบ่งปันลิงค์นี้ได้';

  @override
  String get fleetRunningFor => 'การวิ่งสําหรับ';

  @override
  String get fleetStoppedFor => 'ปิดสําหรับ';

  @override
  String get fleetHistoryChooseDay => 'เลือกวันเพื่อดูเส้นทางหยุดและเวลา';

  @override
  String get fleetHistorySelectDate => 'เลือก วันที่';

  @override
  String get fleetHistoryEmptyDay => 'ไม่มีประวัติศาสตร์สําหรับวันนี้';

  @override
  String get fleetHistoryRouteSaved => 'ถนนที่บันทึกไว้';

  @override
  String get fleetHistoryOptions => 'ตัวเลือกประวัติศาสตร์';

  @override
  String get fleetHistoryFilters => 'สแตนด์บายและเร่งด่วน';

  @override
  String get fleetHistorySaveRoute => 'บันทึก as เส้นทาง';

  @override
  String get fleetHistoryExports => 'ประวัติการส่งออกเต็มรูปแบบ';

  @override
  String get fleetHistoryExportRequestFailed =>
      'ไม่สามารถตอบสนองคําขอการส่งออกได้ ลองอีกครั้ง';

  @override
  String get fleetHistoryCancelExport => 'ปิดการส่งออก';

  @override
  String get fleetHistoryDownload => 'ดาวน์โหลด';

  @override
  String get fleetHistoryRows => 'แถว';

  @override
  String get fleetHistorySaveFailed => 'ไม่สามารถบันทึกเส้นทาง';

  @override
  String get fleetHistoryExportFailed => 'ไม่สามารถส่งออกประวัติศาสตร์';

  @override
  String get fleetHistoryStartPoint => 'จุดเริ่มต้น';

  @override
  String get fleetHistoryEndPoint => 'จุดสิ้นสุด';

  @override
  String get fleetHistoryMinimum => 'การหยุดชะงักขั้นต่ํา (มิน)';

  @override
  String get fleetHistoryData => 'ข้อมูล';

  @override
  String get fleetHistoryProvisional => 'ระยะเวลา';

  @override
  String get fleetHistoryEstimated => 'ประเมิน';

  @override
  String get fleetHistoryAverage => 'Avg ความเร็ว';

  @override
  String get fleetHistoryMaximum => 'Max ความเร็ว';

  @override
  String get fleetHistoryDurations => 'ระยะเวลา';

  @override
  String get fleetHistoryMinStop => 'ปิด';

  @override
  String get fleetVehicleDetails => 'รายละเอียดรถ';

  @override
  String get fleetSpeed => 'ความเร็ว';

  @override
  String get fleetFrom => 'จาก';

  @override
  String get fleetTo => 'ถึง';

  @override
  String get fleetEventDetails => 'รายละเอียดเหตุการณ์';

  @override
  String get jobR01 => 'กิจกรรมยานพาหนะ & การใช้งาน';

  @override
  String get jobR02 => 'รายงาน Trip';

  @override
  String get jobR03 => 'รายงาน Landmark';

  @override
  String get jobR04 => 'รายงานความเร็วสูง';

  @override
  String get jobR05 => 'รายงาน Timeline';

  @override
  String get jobR06 => 'รายงานเซ็นเซอร์';

  @override
  String get jobR07 => 'รายงานเตือนภัย';

  @override
  String get jobR08 => 'รายงาน Logs';

  @override
  String get jobR09 => 'การติดตาม & GPS คุณภาพ';

  @override
  String get jobR10 => 'การปฏิบัติของคนขับรถ & ความปลอดภัย';

  @override
  String get jobR11 => 'รายงานกิจกรรมของผู้ใช้';

  @override
  String get jobR12 => 'รายงานที่วางแผน vs รายงานปัจจุบัน';

  @override
  String get jobR13 => 'ผลงานของกองทัพเรือ';

  @override
  String get jobSaved => 'รายงานที่บันทึกไว้';

  @override
  String get jobAvailable => 'รายงานที่มีอยู่';

  @override
  String get jobNoSaved => 'ไม่มีการบันทึกรายงาน';

  @override
  String get jobQueued => 'ตูด';

  @override
  String get jobRunning => 'การสร้าง';

  @override
  String get jobCancelling => 'การยกเลิก';

  @override
  String get jobCancelled => 'ปิดการลงทะเบียน';

  @override
  String get jobFailed => 'ล้มเหลว';

  @override
  String get jobComplete => 'เสร็จสมบูรณ์';

  @override
  String get jobDaily => 'หน้าต่างเวลาประจําวัน';

  @override
  String get jobAdvanced => 'รายงานการตั้งค่า';

  @override
  String get jobMine => 'กิจกรรมของฉัน';

  @override
  String get jobEveryone => 'ผู้ใช้ที่ได้รับอนุญาตทั้งหมด';

  @override
  String get jobPlaces => 'Geofences และสถานที่';

  @override
  String get jobRadius => 'POI เส้นผ่าศูนย์กลาง (m)';

  @override
  String get jobSensor => 'เซ็นเซอร์';

  @override
  String get jobMin => 'การลดลง';

  @override
  String get jobMax => 'สูงสุด';

  @override
  String get jobGap => 'ความแตกต่างในการรายงาน (min)';

  @override
  String get jobDelay => 'การล่าช้า (มิน)';

  @override
  String get jobQuiet => 'ไม่มีข้อมูล (h)';

  @override
  String get jobJump => 'การยิงตําแหน่ง (km/h)';

  @override
  String get jobDrift => 'GPS การขับเคลื่อน (m)';

  @override
  String get jobReview => 'ตรวจสอบการเลือกวันที่และข้อ จํากัด';

  @override
  String get jobNarrow => 'ปรับปรุงการค้นหาของคุณเพื่อดูการแข่งขันเพิ่มเติม';

  @override
  String get jobJourney => 'ดูการเดินทาง';

  @override
  String get jobRoute => 'การเดินทาง';

  @override
  String get jobDelete => 'ลบรายงานที่บันทึกไว้นี้หรือไม่';

  @override
  String get jobCancel => 'การยกเลิกรายงานรุ่น';

  @override
  String get jobCheck => 'ตรวจสอบรายงานที่บันทึกไว้ก่อนที่จะสร้างอีกครั้ง';

  @override
  String get jobFull => 'รายงานการส่งออกเต็มรูปแบบ';

  @override
  String get jobResults => 'ผลลัพธ์';

  @override
  String get jobRecords => 'บันทึก';

  @override
  String get jobSpeed => 'ความเร็ว จํากัด (km/h)';

  @override
  String get jobDeviceTime => 'อุปกรณ์โซนเวลา';

  @override
  String get jobPrevious => 'หน้าแรก';

  @override
  String get jobNext => 'หน้าต่อไป';

  @override
  String get jobActive => 'สร้างในพื้นหลัง คุณสามารถกลับจากรายงานที่บันทึกไว้';

  @override
  String get fleetHourUnit => 'h';

  @override
  String get fleetSecondUnit => 's';

  @override
  String get fleetList => 'รายการ';

  @override
  String get fleetIdle => 'จอดติดเครื่อง';

  @override
  String get fleetNoData => 'ไม่มีข้อมูล';

  @override
  String get fleetSearch => 'ค้นหาชื่อหรือแผ่น';

  @override
  String get fleetRestricted => 'ขีด จํากัด';

  @override
  String get fleetNotReported => 'ไม่มีการปรับปรุง';

  @override
  String get fleetSpeedUnit => 'km/h';

  @override
  String get fleetDistanceToday => 'ระยะทางของวันนี้';

  @override
  String get fleetEngineOn => 'เปิดสวิตช์กุญแจ';

  @override
  String get fleetEngineOff => 'ปิดสวิตช์กุญแจ';

  @override
  String get fleetUpdated => 'อัพเดทล่าสุด';

  @override
  String get fleetAllApps => 'แอปพลิเคชันทั้งหมด';

  @override
  String get fleetOpenMap => 'แผนที่เปิด';

  @override
  String get fleetResetFilters => 'กรองที่ชัดเจน';

  @override
  String get date => 'วันที่';

  @override
  String get time => 'เวลา';

  @override
  String get direction => 'การออกแบบ';

  @override
  String get units => 'หน่วย';

  @override
  String get appTitle => 'OpenVTS';

  @override
  String get settings => 'การตั้งค่า';

  @override
  String get localization => 'การแปลภาษา';

  @override
  String get language => 'ภาษา';

  @override
  String get theme => 'ธีม';

  @override
  String get dateFormat => 'รูปแบบวันที่';

  @override
  String get timeFormat => 'รูปแบบเวลา';

  @override
  String get timezone => 'เขตเวลา';

  @override
  String get use24Hour => 'เวลา 24 ชั่วโมง';

  @override
  String get save => 'บันทึก';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get edit => 'แก้ไข';

  @override
  String get search => 'ค้นหา';

  @override
  String get delete => 'ลบ';

  @override
  String get reset => 'รีเซ็ต';

  @override
  String get close => 'ปิด';

  @override
  String get back => 'ย้อนกลับ';

  @override
  String get next => 'ถัดไป';

  @override
  String get prev => 'ก่อนหน้า';

  @override
  String get loading => 'กำลังโหลด…';

  @override
  String get error => 'ข้อผิดพลาด';

  @override
  String get success => 'สำเร็จ';

  @override
  String get warning => 'คำเตือน';

  @override
  String get light => 'สว่าง';

  @override
  String get dark => 'มืด';

  @override
  String get system => 'ตามระบบ';

  @override
  String get en => 'ภาษาอังกฤษ';

  @override
  String get hi => 'ภาษาฮินดี';

  @override
  String get ar => 'อาร์บีคิว';

  @override
  String get es => 'สเปน';

  @override
  String get fr => 'ภาษาฝรั่งเศส';

  @override
  String get pt => 'ภาษาโปรตุเกส';

  @override
  String get profile => 'โปรไฟล์';

  @override
  String get logout => 'ออกจากระบบ';

  @override
  String get login => 'เข้าสู่ระบบ';

  @override
  String get register => 'ลงทะเบียน';

  @override
  String get administrators => 'ผู้ดูแลระบบ';

  @override
  String get payments => 'การชําระเงิน';

  @override
  String get support => 'สนับสนุน';

  @override
  String get tickets => 'ตั๋ว';

  @override
  String get home => 'หน้าหลัก';

  @override
  String get dashboard => 'แดชบอร์ด';

  @override
  String get keepEditing => 'ให้ออกแบบ';

  @override
  String get discardChanges => 'การเปลี่ยนแปลงการยกเลิก';

  @override
  String get unsavedChanges => 'การเปลี่ยนแปลงที่ไม่สามารถแก้ไขได้';

  @override
  String get refresh => 'รีเฟรช';

  @override
  String get selectLanguage => 'เลือกภาษา';

  @override
  String get selectTheme => 'เลือกธีม';

  @override
  String get selectDateFormat => 'เลือกรูปแบบวันที่';

  @override
  String get selectTimeFormat => 'เลือกรูปแบบเวลา';

  @override
  String get selectTimezone => 'เลือกเขตเวลา';

  @override
  String previewDate(String date) {
    return 'ครั้งที่เข้าดู: $date';
  }

  @override
  String previewTime(String time) {
    return 'ครั้งที่เข้าดู: $time';
  }

  @override
  String get settingsUpdated => 'การตั้งค่าอัปเดต';

  @override
  String get profileUpdated => 'โปรไฟล์ อัปเดตแล้ว.';

  @override
  String get localizationUpdated => 'การตั้งค่าตําแหน่งปรับปรุง';

  @override
  String get failedToUpdate => 'ไม่สามารถปรับปรุงได้ โปรดลองอีกครั้ง';

  @override
  String get noData => 'ไม่มีข้อมูล';

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String get confirmDiscard => 'ลบการเปลี่ยนแปลงที่ไม่ได้บันทึกหรือไม่';

  @override
  String confirmDiscardMessage(String tab) {
    return '$tab ไม่ได้บันทึก edits การยกเลิกจะสูญเสียการเปลี่ยนแปลงเหล่านี้';
  }

  @override
  String get reportsTitle => 'รายงาน';

  @override
  String get reportsSearchHint => 'รายงานการค้นหา…';

  @override
  String reportsNoResultsFor(Object query) {
    return 'ไม่มีข้อความที่พบสําหรับ \"$query\"';
  }

  @override
  String get reportsGenerate => 'สร้างรายงาน';

  @override
  String get reportsGenerating => 'สร้าง…';

  @override
  String get reportsReset => 'รีเซ็ต';

  @override
  String get reportsNoResults => 'ไม่พบผลสําหรับตัวกรองที่เลือก';

  @override
  String get reportsScopeAll => 'ทั้งหมด ยานพาหนะ';

  @override
  String get reportsScopeSingle => 'รถยนต์เดี่ยว';

  @override
  String get reportsScopeMultiple => 'รถยนต์หลาย';

  @override
  String get reportsScopeGroup => 'กลุ่ม';

  @override
  String get reportsScopeSelectVehicle => 'เลือกรถ';

  @override
  String get reportsScopeSelectVehicles => 'เลือกยานพาหนะ';

  @override
  String get reportsScopeSelectGroup => 'เลือกกลุ่ม';

  @override
  String get reportsScopeSearchHint => 'ค้นหาโดยชื่อแผ่นหรือ IMEI…';

  @override
  String get reportsScopeDone => 'เสร็จสิ้น';

  @override
  String reportsScopeNVehiclesSelected(Object count) {
    return '$count รถยนต์ที่เลือก';
  }

  @override
  String get reportsDateFrom => 'เริ่ม';

  @override
  String get reportsDateTo => 'ปลาย';

  @override
  String get adminRole => 'อดัม';

  @override
  String get users => 'ผู้ใช้';

  @override
  String get vehicles => 'ยานพาหนะ';

  @override
  String get drivers => 'คนขับ';

  @override
  String get team => 'ทีม';

  @override
  String get inventory => 'คลังอุปกรณ์';

  @override
  String get map => 'แผนที่';

  @override
  String get transactions => 'การทําธุรกรรม';

  @override
  String get calendar => 'ปฏิทิน';

  @override
  String get logs => 'บันทึกระบบ';

  @override
  String get plans => 'แผน';

  @override
  String get roles => 'บทบาท';

  @override
  String get smtp => 'SMTP';

  @override
  String get settingsDescription => 'จัดการโปรไฟล์ตําแหน่งและ SMTP การตั้งค่า';

  @override
  String get localizationDescription =>
      'ภาษาวันที่ / เวลา หน่วยและจุดมุ่งเน้นแผนที่เริ่มต้น';

  @override
  String get whiteLabel => 'ไวท์เลเบล';

  @override
  String get saveChanges => 'บันทึกการเปลี่ยนแปลง';

  @override
  String get textDirection => 'ทิศทางข้อความ';

  @override
  String get languageAndDirection => 'ภาษาและทิศทาง';

  @override
  String get languageAndDirectionSubtitle => 'อินเตอร์เฟซภาษาและทิศทางข้อความ';

  @override
  String get dateAndTime => 'วันที่ & เวลา';

  @override
  String get dateAndTimeSubtitle => 'รูปแบบวันที่สไตล์เวลาและโซนเวลา';

  @override
  String get unitsAndTheme => 'หน่วยและธีม';

  @override
  String get unitsAndThemeSubtitle => 'หน่วยระยะไกลและลักษณะของแอป';

  @override
  String get defaultMapFocus => 'แผนที่เริ่มต้น Focus';

  @override
  String get defaultMapFocusSubtitle => 'ระดับการตั้งค่าแผนที่และระดับ zoom';

  @override
  String get couldNotLoadLocalization => 'ไม่สามารถโหลดการตั้งค่า';

  @override
  String get localizationSaved => 'การเก็บรักษาที่ตั้ง';

  @override
  String get quickPresets => 'การตั้งค่าอย่างรวดเร็ว';

  @override
  String get settingsHeaderSubtitle =>
      'โปรไฟล์แบรนด์อีเมลตําแหน่งและพาร์ทเมนต์ตั้งค่าแพลตฟอร์ม';

  @override
  String get localizationPreview => 'การตั้งถิ่นฐาน Preview';

  @override
  String get latitude => 'ละติจูด';

  @override
  String get longitude => 'ลองจิจูด';

  @override
  String get mapZoom => 'แผนที่ Zoom';

  @override
  String get mapCenter => 'จุดกึ่งกลางแผนที่';

  @override
  String get kilometers => 'กิโลเมตร';

  @override
  String get miles => 'ไมล์';

  @override
  String get latitudeRequired => 'ความกว้างเป็นสิ่งจําเป็น';

  @override
  String get validLatitude => 'ป้อนความกว้างที่ถูกต้อง';

  @override
  String get latitudeRange => 'ละติจูด ต้องเป็น ระหว่าง -90 และ 90.';

  @override
  String get longitudeRequired => 'ความยาวต้องใช้';

  @override
  String get validLongitude => 'ป้อนความยาวที่ถูกต้อง';

  @override
  String get longitudeRange => 'ลองจิจูด ต้องเป็น ระหว่าง -180 และ 180.';

  @override
  String get mapZoomRequired => 'การ์ด Zoom เป็นสิ่งจําเป็น';

  @override
  String get validMapZoom => 'ใส่ระดับ zoom ที่ถูกต้อง';

  @override
  String get mapZoomRange => 'การเพิ่มขนาดแผนที่ต้องอยู่ระหว่าง 1 และ 22';

  @override
  String get unsupportedLanguageFallback =>
      'ภาษาที่บันทึกไว้ไม่สามารถใช้ได้ในแอป เลือกภาษาที่สนับสนุน; ภาษาอังกฤษใช้ในขณะนี้';

  @override
  String homeWorkspace(Object role) {
    return '$role พื้นที่ทํางาน';
  }

  @override
  String get homeAccessUnavailable =>
      'การเข้าถึงพื้นที่ทํางานไม่สามารถปรับปรุงได้ ลากลงเพื่อรีท';

  @override
  String get homeCopyright => '© 2026 Open VTS สงวนลิขสิทธิ์.';

  @override
  String get lightMode => 'โมเดลแสง';

  @override
  String get darkMode => 'โหมดมืด';

  @override
  String get landmarksStudio => 'สตูดิโอ Landmarks';

  @override
  String get trackLinks => 'แทร็คด้านซ้าย';

  @override
  String get messages => 'ข้อความ';

  @override
  String get accounts => 'บัญชี';

  @override
  String get notifications => 'การแจ้งเตือน';

  @override
  String get operations => 'การดําเนินงาน';

  @override
  String get server => 'เซิร์ฟเวอร์';

  @override
  String get trips => 'เที่ยวเดินทาง';

  @override
  String get documents => 'เอกสาร';

  @override
  String get userRole => 'ผู้ใช้';

  @override
  String get subuserRole => 'ผู้ใช้';

  @override
  String get driverRole => 'คนขับ';

  @override
  String get superadminRole => 'ซูเปอร์แอดมิน';

  @override
  String get demoReadOnly => 'Demo • Read-only';

  @override
  String get security => 'ความปลอดภัย';

  @override
  String get routeBuilderCreate => 'สร้าง เส้นทาง';

  @override
  String get routeBuilderEdit => 'แก้ไข เส้นทาง';

  @override
  String get routeBuilderName => 'เส้นทาง ชื่อ';

  @override
  String get routeBuilderNameHint => 'ตัวอย่างเช่นการจัดส่งตอนเช้า';

  @override
  String get routeBuilderNameError => 'ใส่ชื่อเส้นทางที่มีอย่างน้อย 2 ตัวอักษร';

  @override
  String get routeBuilderStops => 'ปิด';

  @override
  String get routeBuilderAddStop => 'ปิดการหยุด';

  @override
  String get routeBuilderEditStop => 'Edit ปิด';

  @override
  String get routeBuilderStopName => 'ชื่อ Stop';

  @override
  String get routeBuilderStopNameError => 'ใส่ชื่อระหว่าง 1 ถึง 160 ตัวอักษร';

  @override
  String get routeBuilderAddress => 'ที่อยู่ (optional)';

  @override
  String get routeBuilderCoordinates => 'คอมโพเนต';

  @override
  String get routeBuilderLatitude => 'ละติจูด';

  @override
  String get routeBuilderLongitude => 'ลองจิจูด';

  @override
  String get routeBuilderCoordinateError =>
      'ป้อนความกว้างที่ถูกต้อง (−90 ถึง 90) และความยาว (−180 ถึง 180)';

  @override
  String get routeBuilderMap => 'เลือกบนแผนที่';

  @override
  String get routeBuilderMapHint => 'คลิกที่แผนที่เพื่อเลือกตําแหน่งหยุด';

  @override
  String get routeBuilderUseLocation => 'ใช้ตําแหน่ง';

  @override
  String get routeBuilderPoi => 'จุดความสนใจ';

  @override
  String get routeBuilderGeofence => 'ขอบเขตภูมิศาสตร์';

  @override
  String get routeBuilderLandmarkSearch => 'ค้นหาบันทึกสถาปัตยกรรม';

  @override
  String get routeBuilderNoLandmarks =>
      'ไม่มีจุดหมายปลายทางที่ตรงกับค่านิยมที่มีค่าใช้จ่าย';

  @override
  String get routeBuilderLandmarkError =>
      'ไม่สามารถโหลดจุดหมายเหตุที่บันทึกไว้ โปรดลองอีกครั้ง';

  @override
  String get routeBuilderStopLimit =>
      'เส้นทางสามารถมีได้ถึง 100 สถานีรวมทั้งสถานีกลับ';

  @override
  String get routeBuilderMinimumStops => 'เพิ่มอย่างน้อย 2 หยุดที่แตกต่างกัน';

  @override
  String get routeBuilderRoundTrip => 'กลับไปที่เริ่มต้น';

  @override
  String get routeBuilderRoundTripHint => 'เพิ่มจุดเริ่มต้นเป็นปลายทางสุดท้าย';

  @override
  String get routeBuilderOptimize => 'การปรับแต่งการสั่งซื้อ';

  @override
  String get routeBuilderOptimizeHint =>
      'Reorders ปิดโดยใช้ระยะทางภูมิศาสตร์รักษาจุดเริ่มต้นและปลายทางของคุณ ระยะทางทางจะคํานวณแยกต่างหาก';

  @override
  String get routeBuilderRoadPath => 'การตรวจสอบถนน';

  @override
  String get routeBuilderRouting => 'การคํานวณเส้นทางขับรถ…';

  @override
  String get routeBuilderRoutingError =>
      'ไม่มีเส้นทางขับรถที่สามารถใช้ได้ ตรวจสอบตําแหน่งหยุดหรือการเชื่อมต่อของคุณแล้วลองอีกครั้ง';

  @override
  String get routeBuilderReady => 'การขับรถถนนพร้อม';

  @override
  String get routeBuilderChanged =>
      'ปิดเปลี่ยน การคาดการณ์เส้นทางขับรถใหม่ก่อนที่จะประหยัด';

  @override
  String get routeBuilderSaveError => 'ไม่สามารถบันทึกเส้นทาง โปรดลองอีกครั้ง';

  @override
  String get routeBuilderAccessDenied =>
      'คุณไม่มีสิทธิ์ในการสร้างหรือแก้ไขเส้นทาง';

  @override
  String get routeBuilderOrigin => 'เริ่ม';

  @override
  String get routeBuilderDestination => 'จุดหมายปลายทาง';

  @override
  String get routeBuilderWaypoint => 'หยุด';

  @override
  String get routeBuilderShapePoint => 'เส้นทาง Shape';

  @override
  String get routeBuilderMoveUp => 'ข้ามก่อน';

  @override
  String get routeBuilderMoveDown => 'การเคลื่อนไหวต่อมา';

  @override
  String get routeBuilderRemove => 'ลบ Stop';

  @override
  String get routeBuilderNoStops =>
      'เพิ่มจุดเริ่มต้นและปลายทางของคุณแล้วหยุดใด ๆ ในทาง';

  @override
  String get routeBuilderSavedGeometry => 'ทางเดินที่บันทึกไว้';

  @override
  String get routeBuilderEditingLoadError =>
      'ไม่สามารถโหลดเส้นทางทั้งหมด กลับมาและลองอีกครั้ง';

  @override
  String get routeBuilderDiscardTitle => 'การยกเลิกการเปลี่ยนแปลงเส้นทาง';

  @override
  String get routeBuilderDiscardMessage =>
      'การเปลี่ยนแปลงเส้นทางที่คุณไม่บันทึกจะหายไป';

  @override
  String get routeBuilderDiscard => 'การยกเลิก';

  @override
  String get routeBuilderKeepEditing => 'ติดต่อการแก้ไข';

  @override
  String get routeBuilderClose => 'ปิด';

  @override
  String get routeBuilderRetry => 'ลองอีกครั้ง';

  @override
  String get routeBuilderMapAttribution =>
      '© OpenStreetMap ผู้ช่วย · การจัดการ: OSRM';

  @override
  String get routeBuilderRouteDetails => 'รายละเอียดเส้นทาง';

  @override
  String get routeBuilderMinutes => 'มิน';

  @override
  String get routeBuilderDistanceUnit => 'km';

  @override
  String get routeBuilderChooseSource => 'เพิ่มการหยุดจาก';

  @override
  String get routeBuilderLandmarksPermission =>
      'หมายเหตุที่บันทึกไว้ต้องได้รับอนุญาตจาก Landmarks';

  @override
  String get routeBuilderShapeHint =>
      'จุดรูปร่างนําเส้นทาง พวกเขาไม่ได้หยุดการจัดส่ง การเพิ่มประสิทธิภาพลบจุดรูปทรง';

  @override
  String get routeBuilderGeofenceHint =>
      'ใช้ศูนย์ Geofence ตรวจสอบให้แน่ใจว่าสามารถเข้าถึงได้ทางถนน';

  @override
  String selectField(Object field) {
    return 'เลือก $field';
  }

  @override
  String searchField(Object field) {
    return 'การค้นหา $field';
  }

  @override
  String noMatchingField(Object field) {
    return 'ไม่จับคู่ $field';
  }

  @override
  String fieldRequired(Object field) {
    return 'จำเป็นต้องระบุ $field';
  }

  @override
  String get clearSelection => 'ล้าง';

  @override
  String get clearSearch => 'ล้าง ค้นหา';

  @override
  String get noResults => 'ไม่พบผลลัพธ์';

  @override
  String get select => 'เลือก';

  @override
  String get unableToLoad => 'ไม่สามารถโหลดได้';

  @override
  String get mobileApiToken => 'API ตุ๊กตา';

  @override
  String get mobileTokenOnce =>
      'Token นี้จะแสดงเพียงครั้งเดียว เก็บมันได้อย่างปลอดภัย ทุกคนที่มีมันสามารถเข้าถึงสิทธิ์ที่เลือก API';

  @override
  String get mobileSaveRecovery => 'บันทึกรหัสกู้คืนของคุณ';

  @override
  String get mobileRecoveryHelp =>
      'แต่ละรหัสทํางานครั้งเดียวถ้าคุณสูญเสียตัวรับรองความถูกต้องของคุณ พวกเขาแทนที่รหัสกู้คืนก่อนหน้านี้ เก็บไว้ในที่ปลอดภัย';

  @override
  String get mobileCopiedSecurely => 'คัดลอก เก็บข้อมูลนี้ได้อย่างปลอดภัย';

  @override
  String get mobileSavedSecurely => 'ฉันบันทึกเรื่องนี้ได้อย่างปลอดภัย';

  @override
  String get mobileDone => 'เสร็จสิ้น';

  @override
  String get mobileRevokeTokenQuestion => 'การถอนการชําระเงิน API token';

  @override
  String mobileTokenStops(Object name) {
    return '$name จะหยุดทํางานทันที';
  }

  @override
  String get mobileRevoke => 'การยกเลิก';

  @override
  String get mobileMfa => 'การรับรองความถูกต้องหลายปัจจัย';

  @override
  String get mobileMfaOn => 'MFA เป็น';

  @override
  String get mobileMfaOff => 'MFA ปิด';

  @override
  String get mobileMfaHelp =>
      'ปกป้องการเข้าสู่ระบบด้วยแอปผู้รับรองความถูกต้องของคุณ';

  @override
  String get mobileSecuritySessions =>
      'การเปลี่ยนแปลงความปลอดภัยลงทะเบียนเซสชั่นอื่น ๆ และยกเลิกการใช้งานของ API โค้กที่อยู่แล้ว';

  @override
  String mobileAddedDate(Object date) {
    return 'การเพิ่ม $date';
  }

  @override
  String get mobileRemoveAuthenticator => 'ลบ Authenticator';

  @override
  String get mobileAddAuthenticator => 'เพิ่ม Authenticator';

  @override
  String get mobileSetupMfa => 'การตั้งค่า MFA';

  @override
  String mobileRecoveryRemaining(Object count) {
    return '$count รหัสการกู้คืนที่ไม่ได้ใช้';
  }

  @override
  String get mobileReplaceRecovery => 'เปลี่ยนรหัสกู้คืน';

  @override
  String get mobileTurnOffMfa => 'ปิด MFA';

  @override
  String get mobileApiAccess => 'API การเข้าถึง';

  @override
  String get mobileApiHelp =>
      'สร้างข้อมูลเชื่อถือสําหรับการรวมกับสิทธิ์ของบัญชีของคุณ';

  @override
  String get mobileReadWrite => 'อ่านและเขียน';

  @override
  String get mobileReadOnly => 'อ่านเฉพาะ';

  @override
  String get mobileExpires => 'อัตราการหมดอายุ';

  @override
  String get mobileInactive => 'ไม่ใช้งาน';

  @override
  String get mobileRevokeToken => 'การถอนการทําเหมืองแร่';

  @override
  String get mobileCreateToken => 'สร้าง API token';

  @override
  String get mobileDeleteAccount => 'บัญชีลบ';

  @override
  String get mobileDeleteWorkspaceHelp =>
      'ลบบัญชีของคุณและเข้าถึงพื้นที่ทํางานรวมทั้งผู้ใช้ภายนอก การประชุมทั้งหมดจะจบลง การกระทํานี้ไม่สามารถยกเลิกได้ในแอป';

  @override
  String get mobileDeleteSelfHelp =>
      'ลบบัญชีของคุณและปิดการประชุม การกระทํานี้ไม่สามารถยกเลิกได้ในแอป';

  @override
  String get mobileDeleteMyAccount => 'ลบบัญชีของฉัน';

  @override
  String get mobilePasswordOnly =>
      'เข้าสู่ระบบในอนาคตจะต้องใช้รหัสผ่านของคุณเท่านั้น';

  @override
  String get mobileRecoveryReplaced => 'รหัสกู้คืนก่อนหน้าของคุณจะหยุดทํางาน';

  @override
  String get mobileTokenName => 'ชื่อของ Token';

  @override
  String get mobileAuthenticatorName => 'ชื่อผู้รับรอง';

  @override
  String get mobileEnterName => 'ใส่ชื่อ';

  @override
  String get mobileAccess => 'การเข้าถึง';

  @override
  String get mobileExpiresAfter => 'หมดอายุหลังจาก';

  @override
  String mobileDays(Object count) {
    return '$count วัน';
  }

  @override
  String get mobileCurrentPassword => 'รหัสผ่านปัจจุบัน';

  @override
  String get mobileEnterPassword => 'ใส่รหัสผ่านของคุณ';

  @override
  String get mobileAuthenticatorOrRecovery => 'เครื่องรับรองหรือรหัสกู้คืน';

  @override
  String get mobileEnterVerification => 'ใส่รหัสตรวจสอบของคุณ';

  @override
  String get mobileDeleteConfirmation =>
      'ฉันเข้าใจว่าบัญชีและการเข้าถึงพื้นที่ทํางานของฉันจะถูกลบ';

  @override
  String get mobileContinue => 'ดำเนินการต่อ';

  @override
  String get mobileSixDigits => 'กรอกรหัสให้ครบ 6 หลัก';

  @override
  String get mobileConnectAuthenticator => 'เชื่อมต่อตัวรับรองของคุณ';

  @override
  String get mobileScanQrHelp =>
      'สแกนรหัส QR ด้วยอุปกรณ์อื่น หรือคัดลอกคีย์การตั้งค่าไปยังแอปยืนยันตัวตน การตั้งค่าจะหมดอายุใน 10 นาที';

  @override
  String get mobileCopySetup => 'คัดลอกการตั้งค่าคีย์';

  @override
  String get mobileNewAuthenticatorCode => 'รหัสผู้รับรองใหม่';

  @override
  String get mobileVerifying => 'ตรวจสอบ…';

  @override
  String get mobileConfirm => 'ยืนยัน';

  @override
  String get mobileVerifySignIn => 'ยืนยันการเข้าสู่ระบบ';

  @override
  String get mobileUnusedRecovery => 'ใส่รหัสการกู้คืนที่ไม่ใช้';

  @override
  String get mobileAuthenticatorInstructions =>
      'ป้อนรหัส 6 หมายเลขจากแอปรับรองของคุณ';

  @override
  String get mobileRecoveryCode => 'รหัสกู้คืน';

  @override
  String get mobileAuthenticatorCode => 'รหัสจากแอปยืนยันตัวตน';

  @override
  String get mobileCompleteRecovery => 'ใส่รหัสการกู้คืนที่สมบูรณ์';

  @override
  String get mobileVerifyAndSignIn => 'ยืนยันและเข้าสู่ระบบ';

  @override
  String get mobileUseAuthenticator => 'ใช้รหัสการรับรอง';

  @override
  String get mobileUseRecovery => 'ใช้รหัสกู้คืน';

  @override
  String get mobileBackSignIn => 'กลับไปเข้าสู่ระบบ';

  @override
  String get mobileName => 'ชื่อ';

  @override
  String get mobileCallingCode => 'รหัสโทรประเทศ';

  @override
  String get mobileMobileNumber => 'หมายเลขมือถือ';

  @override
  String get mobileAddress => 'ที่อยู่';

  @override
  String get mobileCountry => 'ประเทศ';

  @override
  String get mobileState => 'ภูมิภาค / ภูมิภาค';

  @override
  String get mobileCity => 'เมือง';

  @override
  String get mobilePostcode => 'รหัสทางไปรษณีย์';

  @override
  String get mobileChangePassword => 'เปลี่ยนรหัสผ่าน';

  @override
  String get mobileRequired => 'พื้นที่นี้เป็นสิ่งจําเป็น';

  @override
  String get mobileValidEmail => 'ใส่ที่อยู่อีเมลภาษาอังกฤษที่มีประสิทธิภาพ';

  @override
  String get mobilePasswordSessions =>
      'การเปลี่ยนแปลงรหัสผ่านของคุณจะปิดการใช้งานทั้งหมด';

  @override
  String get mobileNewPassword => 'รหัสผ่านใหม่';

  @override
  String get mobilePasswordCharacters => 'ใช้ 6-72 ตัวอักษรภาษาอังกฤษ';

  @override
  String get mobileDifferentPassword => 'เลือกรหัสผ่านที่แตกต่างกัน';

  @override
  String get mobileConfirmPassword => 'ยืนยัน รหัสผ่านใหม่';

  @override
  String get mobilePasswordMismatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get mobileChangesSaved => 'การเปลี่ยนแปลงที่บันทึกไว้';

  @override
  String get mobileLanguageCodeHelp => 'ป้อนรหัสภาษาเช่น en หรือ hi';

  @override
  String get mobileReload => 'การโหลด';

  @override
  String get mobileEnterYourName => 'ใส่ชื่อของคุณ';

  @override
  String get mobileEnterCallingCode => 'ใส่รหัสโทร';

  @override
  String get mobileValidMobile => 'ใส่หมายเลขโทรศัพท์มือถือที่ถูกต้อง';

  @override
  String get mobileSaveProfile => 'บันทึกโปรไฟล์';

  @override
  String get mobileDisplayPreferences => 'แสดงความต้องการ';

  @override
  String get mobileDateFormat => 'รูปแบบวันที่';

  @override
  String get mobileTimeFormat => 'รูปแบบเวลา';

  @override
  String get mobileDistanceUnit => 'หน่วยระยะทาง';

  @override
  String get mobileTextDirection => 'ทิศทางข้อความ';

  @override
  String get mobileTimeOffset => 'โซนเวลาออฟฟเซ็ต';

  @override
  String get mobileLanguageCode => 'รหัสภาษา';

  @override
  String get mobileSavePreferences => 'เก็บความชอบ';

  @override
  String get mobileProofAccountChanged =>
      'การเข้าถึงบัญชีได้เปลี่ยนแปลง เปิดการทดสอบการเดินทางนี้อีกครั้ง';

  @override
  String get mobileActivity => 'กิจกรรม';

  @override
  String get mobileAllStatuses => 'สตั๊ดทั้งหมด';

  @override
  String get mobileApproximateRoute => 'สะพานย้อนกลับ • ปิดหมายเลข';

  @override
  String get mobileAttention => 'ความสนใจ';

  @override
  String get mobileChooseRoute => 'เลือกเส้นทาง';

  @override
  String get mobileValidSchedule => 'เลือกเวลาที่ถูกต้อง';

  @override
  String get mobileValidStartTime => 'เลือกเวลาเริ่มต้นที่ถูกต้อง';

  @override
  String get mobileChooseVehicle => 'เลือกยานพาหนะ';

  @override
  String get mobileChooseVehicleRoute => 'เลือกยานพาหนะและเส้นทาง';

  @override
  String get mobileChooseEligibleVehicle => 'เลือกยานพาหนะที่เหมาะสม';

  @override
  String get mobileEndDateAfterStart =>
      'เลือกวันที่สิ้นสุดในหรือหลังวันที่เริ่มต้น';

  @override
  String get mobileChooseWeekday => 'เลือกวันหนึ่งในสัปดาห์อย่างน้อย';

  @override
  String get mobileChooseDate => 'เลือกวันที่';

  @override
  String get mobileChooseDateRange => 'เลือกช่วงวันที่';

  @override
  String get mobileChooseDay => 'เลือกวัน';

  @override
  String get mobileMultiDayHelp =>
      'เลือกวันที่เริ่มต้นและเวลาการเสร็จสิ้นสําหรับเดินทางหลายวัน';

  @override
  String get mobileFutureDate => 'เลือกวันนี้หรือวันที่ถัดไป';

  @override
  String get mobileCompleted => 'เสร็จสมบูรณ์';

  @override
  String get mobileCompletionAfterStart =>
      'การเสร็จสิ้นต้องเกิดขึ้นหลังจากเริ่มต้น';

  @override
  String get mobileCreateRouteFirst => 'สร้างเส้นทางเพื่อเริ่มต้นการวางแผน';

  @override
  String get mobileCreateSchedule => 'สร้างตารางเวลา';

  @override
  String get mobileCreateTrip => 'สร้าง Trip';

  @override
  String get mobileDeleteSchedule => 'ปฏิทินลบ';

  @override
  String get mobileDiscardChanges => 'การเปลี่ยนแปลงการยกเลิก';

  @override
  String get mobileDiscardTrip => 'การยกเลิกการเปลี่ยนแปลงการเดินทาง';

  @override
  String get mobileEditRecurring => 'Edit การตั้งค่าที่ซ้ํากัน';

  @override
  String get mobileEditSchedule => 'Edit แผนที่';

  @override
  String get mobileEndDate => 'วันที่สิ้นสุด';

  @override
  String get mobileEndSchedule => 'ปฏิทิน';

  @override
  String get mobileEndTime => 'End เวลา';

  @override
  String get mobileEndTimeAfterStart => 'เวลาสิ้นสุดควรจะเร็วกว่าเวลาเริ่มต้น';

  @override
  String get mobileEndsOptional => 'ปลาย (ตัวเลือก)';

  @override
  String get mobileTripTitleLength => 'ใส่ชื่อระหว่าง 2 และ 120 ตัว';

  @override
  String get mobileAtLeastTwo => 'ใส่ตัวละครอย่างน้อย 2 ตัว';

  @override
  String get mobileAtLeastThree => 'ใส่ตัวอักษรอย่างน้อย 3 ตัว';

  @override
  String get mobileExpandRoute => 'การขยายเส้นทางแผนที่';

  @override
  String get mobileFitRoute => 'เส้นทางที่เหมาะสม';

  @override
  String get mobileNoGpsPlanning =>
      'GPS ไม่เชื่อมโยง การเดินทางสามารถวางแผนได้ แต่การติดตามสดจะไม่สามารถใช้ได้';

  @override
  String get mobileKeepEditing => 'ติดต่อการแก้ไข';

  @override
  String get mobileKeepSchedule => 'ปฏิทิน';

  @override
  String get mobileLastKnownPosition => 'ตําแหน่งยานพาหนะที่รู้จักกันล่าสุด';

  @override
  String get mobileLatestStart => 'เวลาเริ่มต้นล่าสุด';

  @override
  String get mobileNextMonth => 'เดือนถัดไป';

  @override
  String get mobileNoEligible => 'ไม่มียานพาหนะที่เหมาะสม';

  @override
  String get mobileNoEligibleHelp =>
      'ไม่มียานพาหนะที่เหมาะสม กําหนดผู้ขับรถที่ใช้งานอยู่กับยานพาหนะที่ใช้งานอยู่ก่อนที่จะวางแผน';

  @override
  String get mobileNoRecordsView => 'ไม่มีบันทึกสําหรับมุมมองนี้';

  @override
  String get mobileNoRouteGps =>
      'ไม่มีเส้นทางหรือ GPS ค่าประสานที่สามารถใช้ได้สําหรับเที่ยวบินนี้';

  @override
  String get mobileStopsWithoutGeometry =>
      'สถานีที่ตั้งอยู่ •เส้นทางเรขาคณิตไม่สามารถใช้ได้';

  @override
  String get mobilePause => 'หยุดชั่วคราว';

  @override
  String get mobilePlanTrip => 'แผนทริป';

  @override
  String get mobilePlannedNumbered => 'เส้นทางที่วางแผน • สถานีที่หยุดหมายเลข';

  @override
  String get mobilePreviousMonth => 'เดือนที่ผ่านมา';

  @override
  String get mobileReasonRemark => 'เหตุผล / ความเห็น';

  @override
  String get mobileRecurring => 'การกู้คืน';

  @override
  String get mobileRecurringSchedule => 'แผนผังการทํางานที่ซ้ํากัน';

  @override
  String get mobileRecurringActions => 'การดําเนินการตามแผนการที่ซ้ํากัน';

  @override
  String get mobileRefreshPlanning => 'ตัวเลือกการวางแผน Refresh';

  @override
  String get mobileRefreshSchedule => 'อัพเดทตารางนี้ก่อนแก้ไข';

  @override
  String get mobileRemarkOptional => 'ความคิดเห็น (ตัวเลือก)';

  @override
  String get mobileRemoveEndDate => 'ลบวันที่สิ้นสุด';

  @override
  String get mobileRepeatOn => 'การทําซ้ํา';

  @override
  String get mobileResume => 'บรรยาย';

  @override
  String get mobileRoute => 'เส้นทาง';

  @override
  String get mobileRunning => 'กำลังวิ่ง';

  @override
  String get mobileSaveShareProof => 'บันทึกหรือแบ่งปันหลักฐาน';

  @override
  String get mobileSaveSchedule => 'บันทึกตารางเวลา';

  @override
  String get mobileSchedule => 'แผนที่';

  @override
  String get mobileScheduleSaved => 'แผนที่บันทึก';

  @override
  String get mobileSearchRoutes => 'ค้นหาเส้นทาง';

  @override
  String get mobileSearchVehicleDriver => 'ค้นหายานพาหนะแผ่นหรือคนขับรถ';

  @override
  String get mobileSkipDates => 'วันที่ Skip (ตัวเลือก)';

  @override
  String get mobileSkipDatesRange =>
      'วันที่ Skip ควรอยู่ในช่วงวันที่กําหนดเวลา';

  @override
  String get mobileStartTime => 'เริ่ม เวลา';

  @override
  String get mobileStarts => 'เริ่มต้น';

  @override
  String get mobileStatus => 'สถานะ';

  @override
  String get mobileSubmittedProofs => 'ข้อพิสูจน์ที่นําเสนอ';

  @override
  String get mobileAnyTimeDay =>
      'ผู้ขับรถสามารถเริ่มต้นได้ตลอดเวลาในวันที่เลือก';

  @override
  String get mobileStartWindowHelp =>
      'ผู้ขับรถสามารถเริ่มต้นภายในหน้าต่างเวลานี้ ปลายหน้าต่างไม่ได้เป็นเวลาการเดินทางเสร็จสิ้น';

  @override
  String get mobileRequestFailed =>
      'การร้องขอไม่สามารถเสร็จสิ้นได้ โปรดระบายความร้อนและลองอีกครั้ง';

  @override
  String get mobileRouteUnavailable =>
      'เส้นทางที่บันทึกไว้ไม่สามารถวางแผนได้ อัพเดทเส้นทางและลองอีกครั้ง';

  @override
  String get mobileAccountTimeHelp =>
      'การเดินทางเริ่มต้นที่เวลาเฉพาะในโซนเวลาของบัญชี';

  @override
  String get mobilePdfPreviewFailed =>
      'PDF นี้ไม่สามารถดูได้ ใช้ Save หรือ Share เพื่อเปิดในแอปอื่น';

  @override
  String get mobileImagePreviewFailed =>
      'รูปภาพนี้ไม่สามารถมองเห็นได้ ใช้ Save หรือ Share เพื่อเปิดในแอปอื่น';

  @override
  String get mobileToday => 'วันนี้';

  @override
  String get mobileTripCreated => 'Trip สร้างขึ้น';

  @override
  String get mobileTripDetails => 'รายละเอียด Trip';

  @override
  String get mobileTripRoute => 'ทริปถนน';

  @override
  String get mobileTripTitle => 'ชื่อ Trip';

  @override
  String get mobileProofShareFailed =>
      'ไม่สามารถแบ่งปันหลักฐานนี้ได้ โปรดลองอีกครั้ง';

  @override
  String get mobileUnavailableVehicles => 'รถยนต์ที่ไม่มี';

  @override
  String get mobileMaxSkipDates => 'ใช้เวลาสูงสุด 100 วันสปิน';

  @override
  String get mobileRemarkLength =>
      'ใช้เป็นสูงสุด 600 ตัวอักษรสําหรับความคิดเห็น';

  @override
  String get mobileValidDates => 'ใช้วันที่ถูกต้องในรูปแบบ YYYY-MM-DD';

  @override
  String get mobileVehicleGpsPosition => 'รถยนต์ GPS ตําแหน่ง';

  @override
  String get mobileVehicleDriver => 'รถยนต์และคนขับรถ';

  @override
  String get mobileVehicleRoute => 'รถยนต์และเส้นทาง';

  @override
  String get mobileViewTrip => 'ดูทริป';

  @override
  String get mobileDatesPerLine => 'YYYY-MM-DD, 1 วันที่ต่อสาย';

  @override
  String get mobileDiscardPlanningHelp =>
      'การเปลี่ยนแปลงการวางแผนที่ไม่ได้บันทึกจะหายไป เส้นทางที่บันทึกไว้จะยังคงมีอยู่';

  @override
  String mobileTimesTimezone(Object timezone) {
    return 'เวลาใช้ $timezone';
  }

  @override
  String mobileStopsCount(Object count) {
    return '$count หยุด';
  }

  @override
  String mobileTripsCount(Object count) {
    return '$count วินเทจ';
  }

  @override
  String mobileLoadMoreCount(Object loaded, Object total) {
    return 'โหลดเพิ่มเติม ($loaded ของ $total)';
  }

  @override
  String mobileScheduledDate(Object date) {
    return 'การจัดตั้ง: $date';
  }

  @override
  String mobileEndsDate(Object date) {
    return 'การสําเร็จ: $date';
  }

  @override
  String mobileNextDate(Object date) {
    return 'ถัดไป: $date';
  }

  @override
  String mobileGpsStatus(Object status) {
    return 'รถยนต์ GPS: $status';
  }

  @override
  String mobileLastPosition(Object date) {
    return 'ตําแหน่งสุดท้าย: $date';
  }

  @override
  String mobileActualDistance(Object distance) {
    return 'ระยะทางปัจจุบัน: $distance กม';
  }

  @override
  String mobileTripScore(Object value) {
    return 'การเดินทางคะแนน: $value';
  }

  @override
  String mobileStopsProgress(Object completed, Object total) {
    return '$completed / $total หยุด';
  }

  @override
  String mobileScheduleAction(Object action) {
    return '$action การตั้งค่าการทํางาน';
  }

  @override
  String get dateRangeSelect => 'เลือก ช่วงวันที่';

  @override
  String get dateRangeChoose => 'เลือกช่วงวันที่';

  @override
  String get dateTimeRangeChoose => 'เลือกช่วงวันที่และเวลา';

  @override
  String get dateRangeFrom => 'จาก';

  @override
  String get dateRangeTo => 'ถึง';

  @override
  String get dateRangeSelected => 'ช่วงที่เลือก';

  @override
  String get dateRangeStartTime => 'เริ่ม เวลา';

  @override
  String get dateRangeEndTime => 'End เวลา';

  @override
  String get dateRangeSelectStartTime => 'เลือกเวลาเริ่มต้น';

  @override
  String get dateRangeSelectEndTime => 'เลือกเวลาสิ้นสุด';

  @override
  String get dateRangeInvalidTime => 'เวลาสิ้นสุดต้องเป็นหลังเวลาเริ่มต้น';

  @override
  String get dateRangeCustom => 'คูปอง';

  @override
  String get dateRangeLastHour => 'ชั่วโมงสุดท้าย';

  @override
  String get dateRangeLast3Hours => '3 ชั่วโมงที่ผ่านมา';

  @override
  String get dateRangeLast6Hours => '6 ชั่วโมงที่ผ่านมา';

  @override
  String get dateRangeLast12Hours => '12 ชั่วโมงที่ผ่านมา';

  @override
  String get dateRangeLast24Hours => '24 ชั่วโมงที่ผ่านมา';

  @override
  String get dateRangeToday => 'วันนี้';

  @override
  String get dateRangeYesterday => 'เมื่อวาน';

  @override
  String get dateRangeThisWeek => 'สัปดาห์นี้';

  @override
  String get dateRangeLastWeek => 'สัปดาห์ที่ผ่านมา';

  @override
  String get dateRangeLast7Days => '7 วันที่ผ่านมา';

  @override
  String get dateRangeLast30Days => '30 วันที่ผ่านมา';

  @override
  String get apply => 'ใช้';

  @override
  String get calendarToday => 'วันนี้';

  @override
  String get calendarPreviousMonth => 'เดือนที่ผ่านมา';

  @override
  String get calendarNextMonth => 'เดือนถัดไป';

  @override
  String get calendarExpiry => 'อัตราการออกกําลังกาย';

  @override
  String get legacyUi869d62ddcd => ' เพื่อเปิดใช้งานปุ่ม';

  @override
  String get legacyUi7f4f41c8c3 => '#RRGGBB';

  @override
  String get legacyUi9515360684 => '+ เพิ่มอุปกรณ์ใหม่';

  @override
  String get legacyUi6116c134de => '+ สร้างแผนใหม่';

  @override
  String get legacyUic10e9a1c41 => '+ สร้างผู้ใช้ใหม่';

  @override
  String get legacyUi5e9a7040e4 => '2 ดิจิตอล';

  @override
  String get legacyUia0483eec37 => '3 ดิจิตอล';

  @override
  String get legacyUi3994dbd48e => '6 - 35 ตัวอักษร';

  @override
  String get legacyUi250e268e83 => '7 ถึง 15 หมายเลข';

  @override
  String get legacyUie69a9a5ee9 => '7 วันการใช้';

  @override
  String get legacyUib8cee60c75 =>
      'ผู้ใช้ย่อยสามารถใช้คุณสมบัติและรายงานเท่านั้นที่ใช้งานได้กับบัญชีของคุณ การตั้งค่าและการรักษาความปลอดภัยบัญชียังคงมีอยู่';

  @override
  String get legacyUif0ee13e963 => 'การเข้าถึงที่ จํากัด';

  @override
  String get legacyUi6e702cb4e0 => 'สถานะบัญชี';

  @override
  String get legacyUi6d6eba9279 => 'การเข้าถึงบัญชี';

  @override
  String get legacyUi82cf8a5fc7 => 'การตั้งค่าบัญชี';

  @override
  String get legacyUi9beb96dac8 => 'การยอมรับ';

  @override
  String get legacyUibf539b1d10 => 'Acme Logistics Pvt. Ltd.';

  @override
  String get legacyUic3cd636a58 => 'การดำเนินการ';

  @override
  String get legacyUia733b809d2 => 'ใช้งานอยู่';

  @override
  String get legacyUi15cf579b89 => 'ระยะเวลาการใช้งาน';

  @override
  String get legacyUifaa171bc07 => 'ใช้งานอยู่ ยานพาหนะ';

  @override
  String get legacyUibde34d0278 => 'ใช้งานอยู่ สถานะ';

  @override
  String get legacyUi14c5b09cd4 => 'รายละเอียดกิจกรรม';

  @override
  String get legacyUifbed23bc25 => 'บันทึกกิจกรรม';

  @override
  String get legacyUie35effbf63 => 'ระยะเวลาการทํางาน';

  @override
  String get legacyUicbd19b5c39 => 'นักแสดง';

  @override
  String get legacyUi7980ca2475 => 'ผู้ใช้ผู้เล่น';

  @override
  String get legacyUi4ac5084db4 => 'เพิ่มอุปกรณ์หรือ SIM';

  @override
  String get legacyUiaa752d14b8 => 'เพิ่ม คนขับ';

  @override
  String get legacyUi224f2486e6 => 'เพิ่มการสํารวจ';

  @override
  String get legacyUi1836b111cd => 'เพิ่ม Meta Row';

  @override
  String get legacyUi31dd5bb29e => 'เพิ่มทีมงานใหม่';

  @override
  String get legacyUi47b2149c9c => 'เพิ่มแผน';

  @override
  String get legacyUic08d1e9d3f => 'เพิ่มเซ็นเซอร์';

  @override
  String get legacyUi12071f1c87 => 'เพิ่มแผนใหม่หรือเปลี่ยนการค้นหาของคุณ';

  @override
  String get legacyUic0c181937e => 'เพิ่มคุณสมบัติ';

  @override
  String get legacyUi5367d642e2 => 'เพิ่มเครดิต';

  @override
  String get legacyUi1fa55e4562 => 'เพิ่ม Metadata ROW';

  @override
  String get legacyUi7be087b7a7 => 'เพิ่มหลักฐาน';

  @override
  String get legacyUib68734c259 => 'เพิ่ม';

  @override
  String get legacyUi41b5f2e6ae => 'ข้อสังเกตเพิ่มเติม';

  @override
  String get legacyUid5e920a5cb => 'ที่อยู่สาย';

  @override
  String get legacyUi7748043229 => 'ที่อยู่และรายละเอียดภูมิศาสตร์';

  @override
  String get legacyUi4faa35048a => 'Admin Login Request เสร็จสิ้น';

  @override
  String get legacyUi1eda23758b => 'ผู้ดูแลระบบ';

  @override
  String get legacyUi3df513225f => 'ผู้ดูแลระบบสร้าง';

  @override
  String get legacyUif981236722 => 'รถยนต์ที่ได้รับผลกระทบ';

  @override
  String get legacyUib7fb586ff2 => 'สนามบิน';

  @override
  String get legacyUi25f8c55de8 => 'สัญญาณเตือนภัย';

  @override
  String get legacyUib5faca3a78 => 'ประเภทเตือนภัย';

  @override
  String get legacyUic03d80790d => 'ทุกคนรับรู้';

  @override
  String get legacyUi0b313a76be => 'ประเทศทั้งหมด';

  @override
  String get legacyUiffeed47b5a => 'ผู้ให้บริการทั้งหมด';

  @override
  String get legacyUi4745c5dce5 => 'ทุกเวลา';

  @override
  String get legacyUieb672cb3ba => 'ชนิดทั้งหมด';

  @override
  String get legacyUib4f25a1426 => 'ผู้ใช้ทั้งหมด';

  @override
  String get legacyUidd9eb32418 => 'ทั้งหมด ยานพาหนะ';

  @override
  String get legacyUi060be00f4f => 'หมวดหมู่ทั้งหมด';

  @override
  String get legacyUi0aaede0bb1 =>
      'การแจ้งเตือนทั้งหมดที่ทําเครื่องหมายเป็นอ่าน';

  @override
  String get legacyUi30c8a0fc9c => 'ชนิดทั้งหมด';

  @override
  String get legacyUice832d9b31 => 'ผู้ใช้ทั้งหมด';

  @override
  String get legacyUie512a2f10a => 'อนุญาตให้ประวัติศาสตร์';

  @override
  String get legacyUif8f993b052 => 'ช่วยให้การเข้าถึงประวัติเส้นทาง';

  @override
  String get legacyUi1ffee134b1 =>
      'อนุญาตให้ผู้เข้าชมเข้าสู่ระบบในพื้นที่ทํางานแบบ demo';

  @override
  String get legacyUie5d30dc481 => 'ช่วงที่อนุญาต: 10–300';

  @override
  String get legacyUi22786d42cc => 'ระดับความสูง';

  @override
  String get legacyUi43dc8532f7 => 'จํานวนเงิน';

  @override
  String get legacyUi76aa32f207 => 'จํานวนเงิน *';

  @override
  String get legacyUia01154a861 => 'จํานวนเงินที่ผ่าน';

  @override
  String get legacyUi7d66157b06 =>
      'จํานวนเงินต้องอยู่ระหว่าง 0.01 และ 9999999.99';

  @override
  String get legacyUib34440b2cd => 'จํานวนเงินที่ผ่านการยกเลิก';

  @override
  String get legacyUib757c50159 => 'จํานวนสนับสนุนได้ถึง 2 พื้นที่ decimal';

  @override
  String get legacyUic8c3ba95bb => 'Analytics จะปรากฏเมื่อการชําระเงินมีอยู่';

  @override
  String get legacyUif6c665f4fe =>
      'Analytics จะปรากฏเมื่อการทําธุรกรรมสามารถใช้ได้';

  @override
  String get legacyUi6b2a78a8f7 => 'ใช้ ตัวกรอง';

  @override
  String get legacyUi2444928438 => 'การรับรอง';

  @override
  String get legacyUi561f6317fe => 'ไดร์เวอร์ที่กําหนด';

  @override
  String get legacyUi3d2183f9ae => 'การรับรองที่เลือก';

  @override
  String get legacyUi5e97289597 => 'ผู้ใช้ที่กําหนด';

  @override
  String get legacyUib8db201262 => 'รถยนต์ที่กําหนด';

  @override
  String get legacyUi20b5675c39 => 'การมอบหมายยานพาหนะ';

  @override
  String get legacyUic403a13c66 =>
      'กําหนดหนึ่งหรือหลายยานพาหนะให้กับผู้ใช้ย่อยนี้';

  @override
  String get legacyUie12261bf18 => 'กําหนดผู้ใช้ให้ไดรเวอร์นี้';

  @override
  String get legacyUi41c90cdeef => 'กําหนดผู้ใช้ไปยังยานพาหนะนี้';

  @override
  String get legacyUi32265d6dad =>
      'การกําหนดค่ายานพาหนะเพื่อกําหนดค่าการแจ้งเตือนพื้นฐาน';

  @override
  String get legacyUi117326ffd2 =>
      'การกําหนดค่ายานพาหนะเพื่อกําหนดค่าการแจ้งเตือนระยะเวลา';

  @override
  String get legacyUi74dfd6593f =>
      'การกําหนดค่ายานพาหนะเพื่อกําหนดค่าการแจ้งเตือน Geofence';

  @override
  String get legacyUi8c6586176a =>
      'การกําหนดค่ายานพาหนะเพื่อกําหนดค่าการแจ้งเตือนความเร็วเกินไป';

  @override
  String get legacyUi086854873d =>
      'การกําหนดค่ายานพาหนะเพื่อกําหนดค่าการแจ้งเตือนเส้นทาง';

  @override
  String get legacyUie24e824b68 => 'การกําหนด';

  @override
  String get legacyUie94ba984c3 => 'รถยนต์ที่ได้รับอนุญาต';

  @override
  String get legacyUie55df441e8 => 'การรับรอง';

  @override
  String get legacyUi0c686b74d7 =>
      'อย่างน้อย 5 ตัวละคร การเปลี่ยนแปลงจะได้รับการตรวจสอบ';

  @override
  String get legacyUi1afff0157c => 'แพทย์';

  @override
  String get legacyUi0c431f4969 => 'ไฟล์ที่แนบมา';

  @override
  String get legacyUi137135dbf6 => 'ไฟล์ที่แนบมา';

  @override
  String get legacyUi2286866966 => 'หมายเลข URL ไม่สามารถใช้ได้';

  @override
  String get legacyUib6b6277691 => 'เส้นทางการเชื่อมต่อไม่สามารถใช้ได้';

  @override
  String get legacyUi1b30607d41 => 'คีย์คุณสมบัติต้องเป็นเอกลักษณ์';

  @override
  String get legacyUia6652617f2 => 'คุณสมบัติ';

  @override
  String get legacyUi7c62a14244 => 'มีจําหน่าย';

  @override
  String get legacyUicdc93143c6 => 'อัปเกรด';

  @override
  String get legacyUib1ff8731de => 'Avg ความเร็ว';

  @override
  String get legacyUi3e6e9b59e4 => 'Tokens ด้านหลัง';

  @override
  String get legacyUib15950ccc9 => 'Tokens ด้านหลัง';

  @override
  String get legacyUief5c48114b => 'การตรวจสอบ Backend';

  @override
  String get legacyUidd96994d01 => 'การสนับสนุน';

  @override
  String get legacyUi775fe0e609 => 'การสํารองข้อมูล / การเก็บรักษาข้อมูล';

  @override
  String get legacyUi17ef50d8f8 => 'การโอนเงินจากธนาคาร';

  @override
  String get legacyUi1007a1a728 => 'บัตร ref / UTR / ID การทําธุรกรรม';

  @override
  String get legacyUi5be1ae92e8 =>
      'บัญชีการโอนเงินผ่านธนาคาร / UTR / transaction ref';

  @override
  String get legacyUi6b57349e97 => 'ฐาน URL การตั้งค่า';

  @override
  String get legacyUiaa2c96dacf => 'หลัก';

  @override
  String get legacyUic73c27be48 =>
      'การเชื่อมต่อบัญชีขั้นพื้นฐานสําหรับผู้ขับรถ';

  @override
  String get legacyUi904d23cb6a => 'การระบุข้อมูลพื้นฐานสําหรับยานพาหนะใหม่';

  @override
  String get legacyUi99613c74ce => 'ถูกบล็อก';

  @override
  String get legacyUi584522b903 => 'แบรนด์และรายละเอียดการติดต่อ';

  @override
  String get legacyUibfc8921ede => 'สีสี';

  @override
  String get legacyUi54a2cf5e63 => 'บราซิล';

  @override
  String get legacyUi73e0b16797 =>
      'Browser Tab ไอคอน ICO, PNG หรือ SVG แม็กซ์ 2 MB';

  @override
  String get legacyUicfadbd7a57 => 'โดย';

  @override
  String get legacyUi42878ce3fa => 'การใช้ CPU';

  @override
  String get legacyUi37efa8a990 => 'คาแฟ';

  @override
  String get legacyUi26b937c51d => 'การยกเลิกการร้องขอการต่ออายุ';

  @override
  String get legacyUi84837a2168 => 'การยกเลิกการร้องขอ';

  @override
  String get legacyUi2738a0a1db =>
      'ไม่สามารถโหลดคําสั่งได้โดยไม่ต้องรายละเอียดยานพาหนะ';

  @override
  String get legacyUi4d4ce73b15 => 'บัตร';

  @override
  String get legacyUi758ec54e43 => 'เงินสด';

  @override
  String get legacyUi6ccb60071b => 'หมวดหมู่';

  @override
  String get legacyUi49289db43e => 'เปลี่ยนรหัสผ่าน';

  @override
  String get legacyUi6fc0529f2d => 'เปลี่ยนสถานะ';

  @override
  String get legacyUica5df1dad1 => 'เลือกช่วงเวลาวันที่';

  @override
  String get legacyUid2174d8075 => 'เลือกช่วงการเล่น';

  @override
  String get legacyUi66542fe55c => 'เลือกแผนวันที่ลงทะเบียนและเหตุผล 5-500 ตัว';

  @override
  String get legacyUi7db804aa37 =>
      'เลือกยานพาหนะ, การหมดอายุและตัวเลือกการแชร์';

  @override
  String get legacyUi037c5eba86 => 'เมือง (optional)';

  @override
  String get legacyUief153831d1 => 'จำเป็นต้องระบุ เมือง';

  @override
  String get legacyUi8da6bb0466 => 'การทําความสะอาดเสร็จสิ้น';

  @override
  String get legacyUi381c4bf1d4 => 'กรองที่ชัดเจน';

  @override
  String get legacyUicdb64ef80e => 'ระยะเวลาที่ชัดเจน';

  @override
  String get legacyUid3c69afc35 => 'วันที่ที่ชัดเจน';

  @override
  String get legacyUi1bf7452cd6 => 'สัญญาณที่ชัดเจน';

  @override
  String get legacyUi40b66a41b8 => 'วันที่หมดอายุที่ชัดเจน';

  @override
  String get legacyUi92e60a4db3 => 'ล้าง เล่นย้อนหลัง';

  @override
  String get legacyUi53dde4f2c0 =>
      'รายได้ของลูกค้าจะปรากฏหลังจากที่การชําระเงินได้รับการบันทึก';

  @override
  String get legacyUide4e7f6fad => 'ล็อคตู้';

  @override
  String get legacyUi3dc631324c => 'แผนที่ใกล้เคียง';

  @override
  String get legacyUid75dc68bbd => 'คลัสเตอร์';

  @override
  String get legacyUiadac69379a => 'รหัส';

  @override
  String get legacyUiea6ac41a6a => 'รหัสที่จําเป็น';

  @override
  String get legacyUi5b0f7590d0 => 'การรวบรวม';

  @override
  String get legacyUi8901895fb1 => 'การสั่ง';

  @override
  String get legacyUif7e08456d0 => 'รายละเอียดการสั่ง';

  @override
  String get legacyUi6c4cb3de03 => 'คําสั่งข้อความ';

  @override
  String get legacyUibfed234d46 => 'การสั่งซื้อไม่สามารถใช้ได้';

  @override
  String get legacyUi45e5f3f72e => 'คําสั่ง';

  @override
  String get legacyUi7a1994999d => 'บริษัท';

  @override
  String get legacyUi8599f5cc48 => 'ชื่อบริษัท';

  @override
  String get legacyUi1e5f7dc45c => 'ชื่อบริษัท';

  @override
  String get legacyUib55887f633 => 'บริษัท อัพเดท';

  @override
  String get legacyUi657063c67c => 'บริษัท อัพเดท';

  @override
  String get legacyUif1ab0a6f4e => 'ทํางานด้วยตนเอง';

  @override
  String get legacyUif14ebb39ce => 'เวอร์ชัน Config';

  @override
  String get legacyUi755bea99c0 => 'Config ปรับปรุง';

  @override
  String get legacyUic69463a5a9 => 'การกําหนดค่าการส่งมอบอีเมลออก';

  @override
  String get legacyUic2d404cb7b => 'ยืนยันรหัสผ่าน';

  @override
  String get legacyUiea3723a45c => 'ตรวจสอบการเข้าถึงเพิ่มขึ้น';

  @override
  String get legacyUi4a7c565d4c => 'ยืนยันรหัสผ่าน';

  @override
  String get legacyUi5febc18b54 => 'การชําระเงินยืนยัน';

  @override
  String get legacyUi05a7fffae1 => 'รับประกันการชําระเงิน';

  @override
  String get legacyUi90d96c7cec => 'คํายืนยัน';

  @override
  String get legacyUic2f9b7b489 => 'เชื่อมต่อ';

  @override
  String get legacyUib37456c453 => 'ติดต่อ';

  @override
  String get legacyUicc11b3a28f => 'ภูมิทัศน์';

  @override
  String get legacyUi3cf29aa7f5 => 'Idle แบบต่อเนื่อง';

  @override
  String get legacyUic352b92e1f => 'การวิ่งอย่างต่อเนื่อง';

  @override
  String get legacyUi347d3dbf17 => 'ปิดการทํางานอย่างต่อเนื่อง';

  @override
  String get legacyUi49fdb038f4 => 'ควบคุมสิ่งที่ผู้ชมสามารถเห็น';

  @override
  String get legacyUi02c6c04dec => 'คัดลอก KML';

  @override
  String get legacyUi44fe06869f => 'คัดลอก header';

  @override
  String get legacyUi3a9d77c901 => 'ไม่สามารถเปิด URL';

  @override
  String get legacyUi0c09a7eccc => 'ไม่สามารถเปิดการเชื่อมโยง';

  @override
  String get legacyUif2344997aa => 'ไม่สามารถเปิดเอกสารได้';

  @override
  String get legacyUi2209ab63ce => 'ไม่สามารถเปิดไฟล์ได้';

  @override
  String get legacyUi5905ce4109 => 'ไม่สามารถเปิดไฟล์ได้ คัดลอกลิงค์';

  @override
  String get legacyUi9b09f53bdd => 'ไม่สามารถเปิดลิงค์ได้';

  @override
  String get legacyUi72be0e8616 => 'ไม่สามารถเลือกไฟล์';

  @override
  String get legacyUi76e835f8c3 => 'ไม่สามารถเลือกไฟล์ได้';

  @override
  String get legacyUiaef46d6729 => 'ไม่สามารถอ่านไฟล์ที่เลือกได้';

  @override
  String get legacyUi280c98ccef => 'กรองประเทศ';

  @override
  String get legacyUi1c9a9315c9 => 'จำเป็นต้องระบุ ประเทศ';

  @override
  String get legacyUid82b56cad9 => 'ทิศทาง';

  @override
  String get legacyUi6e157c5da4 => 'สร้าง';

  @override
  String get legacyUi318d1da4e0 => 'สร้าง Admin';

  @override
  String get legacyUi0a62dd4d37 => 'สร้าง คนขับ';

  @override
  String get legacyUie3429ab78d => 'สร้าง Geofence';

  @override
  String get legacyUidb7c457634 => 'สร้าง POI';

  @override
  String get legacyUicdd060d443 => 'สร้างแผนราคา';

  @override
  String get legacyUi5d16c5ffd7 => 'สร้าง Sub User';

  @override
  String get legacyUiafe9a7ae15 => 'สร้างตั๋ว';

  @override
  String get legacyUib25c91fe61 => 'สร้างผู้ใช้';

  @override
  String get legacyUi705b0946b2 => 'สร้างยานพาหนะ';

  @override
  String get legacyUi22a6b9d964 =>
      'สร้าง Dashboard จากแอพพลิเคชันเว็บเพื่อดูที่นี่';

  @override
  String get legacyUi769479a4d5 =>
      'สร้างลิงก์ติดตามสาธารณะเพื่อแบ่งปันการติดตามยานพาหนะสด';

  @override
  String get legacyUi50aab1f7b5 => 'สร้างเซ็นเซอร์สําหรับยานพาหนะนี้';

  @override
  String get legacyUi0d2cd08b59 => 'สร้างผู้ดูแลระบบ';

  @override
  String get legacyUi6f876ff9c0 => 'สร้างรายการอย่างน้อยหนึ่งรายการก่อนส่งออก';

  @override
  String get legacyUic42adee4d7 => 'สร้างอุปกรณ์โดยไม่ต้องออกจากแบบฟอร์มนี้';

  @override
  String get legacyUiaba922c9b5 => 'สร้าง คนขับ';

  @override
  String get legacyUi6efd8652f4 =>
      'สร้างไดรเวอร์จัดการยานพาหนะที่กําหนดเอกสารและกิจกรรมของคนขับรถ';

  @override
  String get legacyUiba98384ac3 =>
      'สร้าง Geofence เพื่อกําหนดค่าการแจ้งเตือน Geofence';

  @override
  String get legacyUif7b868f7d4 =>
      'สร้างจุดสนใจด้วยหมวดหมู่ไอคอนสีและช่วงความอดทน';

  @override
  String get legacyUie42ed33e33 => 'สร้างแผนราคาโดยไม่ต้องออกจากแบบฟอร์มนี้';

  @override
  String get legacyUie40f966076 =>
      'สร้างเส้นทางด้วยตนเองหรือจากแหล่งที่มาและปลายทางเมื่อได้รับการสนับสนุน';

  @override
  String get legacyUi567e040ce2 =>
      'สร้างเส้นทางเพื่อกําหนดค่าการแจ้งเตือนการขัดไปของเส้นทาง';

  @override
  String get legacyUica09bbf34d =>
      'สร้างผู้ใช้ส่วนประกอบและควบคุมยานพาหนะที่พวกเขาสามารถเข้าถึงได้';

  @override
  String get legacyUi3afcbed7e6 => 'สร้างตั๋ว';

  @override
  String get legacyUibdbcfa0af0 => 'สร้างผู้ใช้';

  @override
  String get legacyUie7358de58e =>
      'สร้างผู้ใช้โดยไม่ต้องออกจากแบบฟอร์มยานพาหนะนี้';

  @override
  String get legacyUi505a950fbb => 'สร้างยานพาหนะ';

  @override
  String get legacyUi1ef0c932b3 =>
      'สร้างไดรเวอร์ครั้งแรกของคุณเพื่อเริ่มต้นการรับรอง';

  @override
  String get legacyUi7d3ca14313 =>
      'สร้าง Geofence ของคุณครั้งแรกเพื่อกําหนดขอบเขตการดําเนินงาน';

  @override
  String get legacyUi60a39e1fde =>
      'สร้างสถานที่แรกของคุณเพื่อติดตามจุดปฏิบัติการ';

  @override
  String get legacyUi4fbf4f09cd =>
      'สร้าง subuser ของคุณแรกเพื่อแบ่งปันการเข้าถึงที่เลือก';

  @override
  String get legacyUiaccf40c89b => 'สร้าง';

  @override
  String get legacyUia5682ef199 => 'สร้าง : ';

  @override
  String get legacyUi5db1542e68 => 'สร้างขึ้นใน';

  @override
  String get legacyUif1c69716be => 'สร้างขึ้นใน';

  @override
  String get legacyUidd097a2297 => 'การเชื่อมโยง';

  @override
  String get legacyUi9f58b9e39b =>
      'การรับรองผู้ดูแลระบบจะใช้ในการลงทะเบียน OpenVTS';

  @override
  String get legacyUiec535bab6f =>
      'การรับรองที่ผู้ใช้จะใช้ในการลงทะเบียน OpenVTS';

  @override
  String get legacyUi8a45d339a6 => 'ใบรับรอง';

  @override
  String get legacyUic3dc6e3ef9 =>
      'การชําระเงินหรือการเรียกเก็บเงินอัปเดตจะปรากฏที่นี่';

  @override
  String get legacyUibfac50d642 => 'ใบรับรอง';

  @override
  String get legacyUie070de2244 => 'สกุลเงิน';

  @override
  String get legacyUiea4b114ac6 => 'สภาพปัจจุบัน';

  @override
  String get legacyUieeed986410 => 'เครดิตปัจจุบัน';

  @override
  String get legacyUibe1ac4e322 => 'ขั้นตอนปัจจุบัน';

  @override
  String get legacyUi9c378938cd => 'คําสั่งที่กําหนดเอง';

  @override
  String get legacyUi28be3fd018 => 'โดเมนที่กําหนดเอง';

  @override
  String get legacyUif130609dfc => 'ช่วง Custom';

  @override
  String get legacyUia9d9e61bf2 => 'ประเภทที่กําหนดเอง (เช่น “ผู้ขาย”)';

  @override
  String get legacyUi0354c8896b => 'Domain ที่กําหนดเอง';

  @override
  String get legacyUi3a55eba66f => 'โดเมนที่กําหนดเองและสีแบรนด์';

  @override
  String get legacyUi9f1d0368da => 'ลูกค้า expiry';

  @override
  String get legacyUi1588fe44aa => 'วันที่หมดอายุของลูกค้า';

  @override
  String get legacyUib13a49701d => 'ลูกค้าขอการต่ออายุ';

  @override
  String get legacyUi0c919bd08d => 'บริการลูกค้าหมดอายุ';

  @override
  String get legacyUidce04fd315 => 'การกําหนดเอง…';

  @override
  String get legacyUi118de3988f => 'ตัด';

  @override
  String get legacyUi5c487cb2d8 =>
      'จุดรายได้ประจําวันไม่สามารถใช้ได้สําหรับช่วงนี้';

  @override
  String get legacyUi99c0019cc6 => 'โลโก้สีดํา';

  @override
  String get legacyUia167278399 => 'โลโก้สีดําอัปเดต';

  @override
  String get legacyUi2b197ef6be =>
      'ฐานข้อมูลและบันทึกการโทรเมตริกสดจะปรากฏที่นี่';

  @override
  String get legacyUi6bb4b674b3 => 'ช่วงวันที่';

  @override
  String get legacyUie3d06ca6a1 => 'ระยะเวลาวันที่';

  @override
  String get legacyUic65ea4ae01 => 'ช่วงวันที่';

  @override
  String get legacyUi853aab7f56 => 'วันที่ / เวลา';

  @override
  String get legacyUi842b7b5d71 => 'วันที่';

  @override
  String get legacyUi987b9ced08 => 'วัน';

  @override
  String get legacyUi82c29dd5fa => 'การเปรียบเทียบวัน / คืน';

  @override
  String get legacyUibfb1ba6e3e => 'ช่วงกลางวัน / คืน';

  @override
  String get legacyUicf558941e0 => 'ภาระ';

  @override
  String get legacyUibb3cec5175 => 'การลดเครดิต';

  @override
  String get legacyUi6bccca646f => 'การลด';

  @override
  String get legacyUi1dcab135ef => 'ระยํา';

  @override
  String get legacyUi15462a4954 => 'ปล่อยให้เกิดเหตุการณ์ที่ซ้ํากัน';

  @override
  String get legacyUi6184deb041 => 'แผนที่ผิดพลาด';

  @override
  String get legacyUiee1b9a9f23 => 'บัญชีที่ถูกลบ';

  @override
  String get legacyUie81c14c990 => 'ลบ คนขับ';

  @override
  String get legacyUi749f8e14e3 => 'ลบ Sub ผู้ใช้';

  @override
  String get legacyUi0a0a90f6c5 => 'ลบผู้ใช้';

  @override
  String get legacyUi4bcd1233a1 => 'การยกเลิก admin';

  @override
  String get legacyUi6fd38c1fb9 => 'ผู้ดูแลระบบลบ';

  @override
  String get legacyUie8df0b7902 => 'ลบ เอกสาร?';

  @override
  String get legacyUi4ecae3e148 => 'ลบ เอกสาร?';

  @override
  String get legacyUid1571af327 => 'ลบบัญชีผู้ขับรถ';

  @override
  String get legacyUia34ada32da => 'เซ็นเซอร์ลบ';

  @override
  String get legacyUi1ce5593800 => 'ลบเอกสารนี้';

  @override
  String get legacyUi6a58093cab => 'ลบ Track Link';

  @override
  String get legacyUi9afe6c7b95 => 'ลบผู้ใช้';

  @override
  String get legacyUif7ff7065a9 => 'ลบ ยานพาหนะ';

  @override
  String get legacyUi441bda6cd8 => 'ลบ';

  @override
  String get legacyUif7c094a571 => 'รูเลียนแบบลบ';

  @override
  String get legacyUic6bdaac949 => 'ดิลเลย์';

  @override
  String get legacyUibc4f986ecb => 'จัดส่ง';

  @override
  String get legacyUi921a6f6b55 => 'จัดส่ง Logs';

  @override
  String get legacyUib2c4e6cb46 => 'โดม Login';

  @override
  String get legacyUi4675a25777 => 'โลกอินโดนีเซีย';

  @override
  String get legacyUi59013d16af => 'ลักษณะคําขอหรือปัญหา';

  @override
  String get legacyUi55f8ebc805 => 'คำอธิบาย';

  @override
  String get legacyUi388de6fa3a => 'คำอธิบาย (optional)';

  @override
  String get legacyUi763630a9ce => 'คําอธิบายที่จําเป็น';

  @override
  String get legacyUi8a96cce5e5 =>
      'คําอธิบายต้องมีอย่างน้อยหนึ่งตัวอักษรหรือหมายเลข';

  @override
  String get legacyUidc3decbb93 => 'รายละเอียด';

  @override
  String get legacyUia5a74a6df0 => 'อุปกรณ์';

  @override
  String get legacyUid69ba8a9eb => 'อุปกรณ์ + SIM';

  @override
  String get legacyUic587837fda => 'อุปกรณ์ IMEI';

  @override
  String get legacyUif59a7a21bb => 'อุปกรณ์ติดตั้ง';

  @override
  String get legacyUi219288726d => 'เฉพาะอุปกรณ์นี้';

  @override
  String get legacyUi554dd558bd => 'อุปกรณ์สรุป';

  @override
  String get legacyUi20d5df8b4a => 'ประเภทอุปกรณ์';

  @override
  String get legacyUi30de920ef1 => 'อุปกรณ์ที่สร้างและเลือก';

  @override
  String get legacyUi3c47b57c83 => 'อุปกรณ์ตอบสนอง';

  @override
  String get legacyUi6d2870160a => 'อุปกรณ์ เวลา';

  @override
  String get legacyUi21fe5a18d0 => 'อุปกรณ์ อัปเดตแล้ว.';

  @override
  String get legacyUidf485c8713 => 'อุปกรณ์';

  @override
  String get legacyUibb73469225 => 'ปิดการใช้งานโดยไม่ต้องลบลิงก์';

  @override
  String get legacyUid3e4b30e10 => 'การ์ด';

  @override
  String get legacyUi427dc4f0cd => 'การยกเลิกผู้บริหารใหม่';

  @override
  String get legacyUid1b8679c63 => 'การยกเลิกผู้ใช้ใหม่';

  @override
  String get legacyUi6012a2d760 => 'ลบรถใหม่';

  @override
  String get legacyUifb0a3e6787 => 'การใช้ดิสก์';

  @override
  String get legacyUi70afe9eff3 => 'การยกเลิก';

  @override
  String get legacyUi515aa7ad86 => 'แสดงการกําหนดค่า geofence context';

  @override
  String get legacyUi37bbdde1a6 => 'แสดงขอบเขต Geofence บนแผนที่';

  @override
  String get legacyUi2eebf5225a => 'แสดงเส้นทางที่บันทึกไว้บนแผนที่';

  @override
  String get legacyUifb71a3779e => 'ระยะทาง Multiplier';

  @override
  String get legacyUib3262ecb53 => 'ความแตกต่างระยะทาง';

  @override
  String get legacyUiac3f0eb0ea => 'ระยะทาง / ชั่วโมง';

  @override
  String get legacyUi2c21f68832 => 'เอกสาร ประเภท';

  @override
  String get legacyUi7615530d7a => 'หมายเลข URL ไม่สามารถใช้ได้';

  @override
  String get legacyUi6dad05c10e => 'การกระทําเอกสาร';

  @override
  String get legacyUibd9a0f027e => 'เอกสาร ลบแล้ว.';

  @override
  String get legacyUi3859bdaa8c => 'ชื่อเอกสาร';

  @override
  String get legacyUi300b6ef0cd => 'เอกสาร ประเภท';

  @override
  String get legacyUi9b10914d8b => 'โดเมน';

  @override
  String get legacyUifb349182fc => 'Domain & สี';

  @override
  String get legacyUi8b58eea04e => 'โดเมนและสีแบรนด์ที่บันทึกไว้';

  @override
  String get legacyUi0ec2ae5cda => 'โดเมนโลโก้ favicon และสีแบรนด์';

  @override
  String get legacyUibfa50c7a38 => 'ระบาย';

  @override
  String get legacyUi2e617aeb36 =>
      'การวาดวงกลมหลายมุมสี่เหลี่ยมและเส้นขอบเขตบนแผนที่';

  @override
  String get legacyUid952b9d3da =>
      'การวาดเส้นทางแรกของคุณเพื่อเริ่มต้นการติดตาม';

  @override
  String get legacyUi0ecf1d5bc0 => 'ไฟ';

  @override
  String get legacyUi845a6bd3ab => 'โปรไฟล์ผู้ขับรถ';

  @override
  String get legacyUi450d68e4fe => 'การกระทําของคนขับรถ';

  @override
  String get legacyUid1ba6aea38 => 'ไดรเวอร์ที่กําหนด';

  @override
  String get legacyUifbaa386fbc =>
      'การกําหนดค่าไดรเวอร์และการใช้งานโปรไฟล์จะปรากฏที่นี่';

  @override
  String get legacyUi017bb97653 => 'ไดรเวอร์ที่สร้างขึ้น';

  @override
  String get legacyUif8acdd5348 =>
      'การสร้างไดรเวอร์หรือการปรับปรุงไดรเวอร์จะปรากฏที่นี่';

  @override
  String get legacyUib057fefdc2 => 'คนขับ ลบแล้ว.';

  @override
  String get legacyUi63a7342acd => 'คนขับ ชื่อ';

  @override
  String get legacyUi8d30cc59a1 => 'ไดรเวอร์ที่ไม่ได้รับอนุญาต';

  @override
  String get legacyUia010b0a25f => 'ไดรเวอร์อัปเดต';

  @override
  String get legacyUifdd68e9960 => 'พื้นที่ทํางานของไดรเวอร์';

  @override
  String get legacyUi3d14659ca9 => 'ระบายน้ํา';

  @override
  String get legacyUi87bd16c150 => 'Dry-run เสร็จสิ้น';

  @override
  String get legacyUi91310be76f => 'ดับเบิล';

  @override
  String get legacyUi1370004da7 => 'ระยะเวลา';

  @override
  String get legacyUia051787af6 =>
      'ไฟล์แนบแต่ละไฟล์ต้องมีขนาด 5MB หรือน้อยกว่า';

  @override
  String get legacyUi9bb58b2d1b => 'ตะวันออก';

  @override
  String get legacyUi7de491bedc => 'บริษัท Edit';

  @override
  String get legacyUi5b7faa9d61 => 'อุปกรณ์ Edit';

  @override
  String get legacyUicf5ddc10b3 => 'แก้ไข คนขับ';

  @override
  String get legacyUi13a7a7c3a7 => 'แผน EDIT';

  @override
  String get legacyUicd280a41f7 => 'แก้ไข โปรไฟล์';

  @override
  String get legacyUi19d57bd021 => 'การ์ตูน SIM';

  @override
  String get legacyUi4a0fe224b9 => 'Edit เซนเซอร์';

  @override
  String get legacyUic8e262db5b => 'Edit Sub ผู้ใช้';

  @override
  String get legacyUi38a1cb0f89 => 'Edit ทีมสมาชิก';

  @override
  String get legacyUi0e457253ad => 'Edit ผู้ใช้';

  @override
  String get legacyUib213eb6d7b => 'Edit รถยนต์';

  @override
  String get legacyUid03750ccbf => 'Edit บริษัท';

  @override
  String get legacyUi15141eab3a => 'แก้ไข โปรไฟล์';

  @override
  String get legacyUi84add5b295 => 'อีเมล';

  @override
  String get legacyUi5c10b588a9 => 'อีเมล (optional)';

  @override
  String get legacyUi094f6a5934 => 'อีเมลหรือชื่อผู้ใช้';

  @override
  String get legacyUi79d1feaf62 => 'สถานะอีเมล';

  @override
  String get legacyUia674e88b73 => 'การตรวจสอบอีเมล';

  @override
  String get legacyUic1feb155ec => 'เปิดใช้งานการเข้าสู่ระบบ Demo';

  @override
  String get legacyUi7cf7a0d02a => 'เปิดใช้งานการลงนามของประชาชน';

  @override
  String get legacyUif6321257f1 => 'เปิดใช้งานลิงก์สาธารณะนี้';

  @override
  String get legacyUid093b28018 => 'เปิดใช้งาน / ปรับปรุง';

  @override
  String get legacyUi0af149c2ed => 'การเข้ารหัส';

  @override
  String get legacyUic1f65ddb75 => 'เครื่องยนต์';

  @override
  String get legacyUi49dda3d71a => 'เครื่องยนต์ชั่วโมง';

  @override
  String get legacyUi4c9c7856d1 => 'ใส่รหัส 6 หมายเลข';

  @override
  String get legacyUibc96ad8350 =>
      'ป้อนจํานวนสิบประการที่มีสูงสุด 2 สถานที่สิบประการ';

  @override
  String get legacyUib0e59c93d7 => 'ใส่จํานวนเงินที่ถูกต้อง';

  @override
  String get legacyUi6d59e6aee7 => 'ป้อนเหตุผลการห่อตัวของ 5-500 ตัวอักษร';

  @override
  String get legacyUi571c7347b7 => 'ใส่เหตุผลการวางแผนขนาด 5-500 ตัวอักษร';

  @override
  String get legacyUi18b809c9fb => 'ใส่ข้อความคําสั่ง';

  @override
  String get legacyUid5cd51c7b9 => 'ใส่จํานวนเงินเครดิต';

  @override
  String get legacyUibe7572b6c5 => 'เข้าสู่ประเทศหรือภูมิภาค';

  @override
  String get legacyUid148321ad7 => 'ใส่รหัส 6 หมายเลข';

  @override
  String get legacyUi0d639c50f1 => 'ใส่รหัส 6 หมายเลขที่เราส่งให้คุณ';

  @override
  String get legacyUi6d1e849865 =>
      'ใส่ OTP ที่ส่งไปยังติดต่อที่ลงทะเบียนของคุณ';

  @override
  String get legacyUied634c4edc =>
      'ป้อนที่อยู่อีเมลหรือชื่อผู้ใช้ที่ใช้ในการเข้าสู่ระบบ หากบัญชีมีอยู่เราจะส่งลิงก์รีเซ็ตที่ จํากัด ในเวลา';

  @override
  String get legacyUi1378167d52 => 'ใส่รหัสผ่านของคุณ';

  @override
  String get legacyUib6334ab817 => 'ใส่ชื่อผู้ใช้หรืออีเมลของคุณ';

  @override
  String get legacyUic7fb317725 => 'องค์ประกอบ';

  @override
  String get legacyUi04d694e298 => 'ID Entity';

  @override
  String get legacyUi948542c1d6 => 'ข้อผิดพลาด / ความสําคัญ';

  @override
  String get legacyUic250d77524 => 'รายละเอียดเหตุการณ์';

  @override
  String get legacyUi894b1c749d => 'ID กิจกรรม';

  @override
  String get legacyUif8e451a5d0 => 'กิจกรรมไม่สามารถใช้ได้';

  @override
  String get legacyUief09596668 => 'ออกเดมโอดัม';

  @override
  String get legacyUia689a999a5 => 'ระยะเวลา';

  @override
  String get legacyUib98d67213b => 'การออกกําลังกาย';

  @override
  String get legacyUi57fe01159c => 'วันที่หมดอายุ (ตัวเลือก)';

  @override
  String get legacyUi1275b51587 => 'วันที่หมดอายุ / เวลา';

  @override
  String get legacyUi6b440cd506 => 'วันที่หมดอายุ';

  @override
  String get legacyUic9f6710324 => 'การหมดอายุควรจะอยู่ในอนาคต';

  @override
  String get legacyUif3e4fadb9e => 'ส่งออก';

  @override
  String get legacyUi416a52a386 => 'ส่งออก KML';

  @override
  String get legacyUi09b28aeb8d => 'FCM Token';

  @override
  String get legacyUic2bf1a9df5 => 'FCM Token ล่าสุด 10';

  @override
  String get legacyUi82da67b211 => 'Facebook บรรดา';

  @override
  String get legacyUi09fef5d8d9 => 'ล้มเหลว';

  @override
  String get legacyUid68666787d => 'ตารางที่ผิดพลาด';

  @override
  String get legacyUi706b9a59b6 => 'ไม่สามารถโหลดเมือง';

  @override
  String get legacyUi6eb9516fdf => 'ไม่สามารถโหลดประเทศได้';

  @override
  String get legacyUi4bc4b2e555 => 'ไม่สามารถโหลดรายละเอียด';

  @override
  String get legacyUia7bc426a05 => 'ไม่สามารถโหลดรายละเอียดของยานพาหนะทั้งหมด';

  @override
  String get legacyUia17267ffa7 => 'ไม่สามารถโหลดรัฐ';

  @override
  String get legacyUi6bb1f1d9fb => 'อัปเดต สถานะ ล้มเหลว';

  @override
  String get legacyUi1656649117 => 'ความล้มเหลว';

  @override
  String get legacyUib7ef43c84d => 'รหัสล้มเหลว';

  @override
  String get legacyUi41510b1b21 => 'ข้อความที่ผิดพลาด';

  @override
  String get legacyUi8db6a2f1d3 => 'ฟรี';

  @override
  String get legacyUiadc7ac2ae5 => 'รวดเร็ว';

  @override
  String get legacyUib0f47aaf77 => 'มือสมัครเล่น';

  @override
  String get legacyUi7d9baea15f => 'Favicon อัพเดท';

  @override
  String get legacyUi2c3cafa4db => 'ไฟล์';

  @override
  String get legacyUi55fee60744 => 'ไฟล์ URL ไม่สามารถใช้ได้';

  @override
  String get legacyUif76f22f075 => 'ไฟล์เกินขีด จํากัด 10MB';

  @override
  String get legacyUi7e184124be => 'ต้องใช้ไฟล์';

  @override
  String get legacyUi36f2202687 => 'ไฟล์ต้องมีขนาด 10MB หรือน้อยกว่า';

  @override
  String get legacyUi937fd74b36 => 'กรอง SIM บัตร';

  @override
  String get legacyUi15db08d15e => 'ตัวกรอง บันทึกกิจกรรม';

  @override
  String get legacyUi582198fab2 => 'ผู้ดูแลระบบตัวกรอง';

  @override
  String get legacyUi9911a4c0ed => 'อุปกรณ์กรอง';

  @override
  String get legacyUi6a7fe2dc2c => 'ตัวกรองไดรเวอร์';

  @override
  String get legacyUi5439ccf95d => 'ฟิลเตอร์ Geofences';

  @override
  String get legacyUif1fe9835a2 => 'ทีมกรอง';

  @override
  String get legacyUi8cfc14a859 => 'ผู้ใช้กรอง';

  @override
  String get legacyUia9d1432d0d => 'กรองยานพาหนะ';

  @override
  String get legacyUiaa234fb61d => 'ไฟเบอร์ออปติก';

  @override
  String get legacyUib15839eae8 => 'Firebase เริ่มต้น';

  @override
  String get legacyUi916a78d701 => 'ก่อน';

  @override
  String get legacyUic617ebad3b => 'แก้ไขปัญหาการตรวจสอบก่อนทดสอบ';

  @override
  String get legacyUi4d4e9621c4 => 'ฟลีท สถานะ';

  @override
  String get legacyUi1cc8d18151 => 'ลืมรหัสผ่าน?';

  @override
  String get legacyUibaa0e2872d => 'ฟรี Signup Credits';

  @override
  String get legacyUi236ddee138 => 'จาก admin';

  @override
  String get legacyUi19fe826cc8 => 'จากอีเมล';

  @override
  String get legacyUi64346b483c => 'ชื่อเต็ม';

  @override
  String get legacyUi9f8ce19bf4 => 'ที่อยู่เต็มรูปแบบ';

  @override
  String get legacyUieeb692087d => 'ชื่อเต็ม';

  @override
  String get legacyUifcee5b52cc => 'GMT ออฟเซ็ต';

  @override
  String get legacyUi590df4df1f => 'GMT ออฟเซ็ตต้องใช้รูปแบบ +05:30';

  @override
  String get legacyUi0933ed5657 => 'GPS แบบ';

  @override
  String get legacyUicbb0014411 => 'สถานีก๊าซ';

  @override
  String get legacyUifc45f9b7a9 => 'การสร้าง';

  @override
  String get legacyUi549f31c53e => 'สร้างเส้นทาง';

  @override
  String get legacyUidfde035f40 => 'การเข้ารหัสทางภูมิศาสตร์';

  @override
  String get legacyUi5cdf1dbd7e => 'การป้องกันทางภูมิศาสตร์';

  @override
  String get legacyUic09b487feb => 'รับ Replay';

  @override
  String get legacyUi5442e2b64f => 'GitHub';

  @override
  String get legacyUi1efbf15894 =>
      'กลุ่มยานพาหนะใกล้เคียงลงในกลุ่มที่ zoom ระดับต่ํา';

  @override
  String get legacyUiac69db7d02 => 'แผนภูมิการเจริญเติบโต';

  @override
  String get legacyUibc4359231d => 'กิม';

  @override
  String get legacyUifa8a6b01e3 => 'Header คัดลอก';

  @override
  String get legacyUi071c1366b0 => 'ความแม่นยําสูงใช้การมองเห็นมากขึ้น';

  @override
  String get legacyUi90ccd64974 => 'ประวัติ';

  @override
  String get legacyUic3669ffe53 =>
      'ประวัติศาสตร์ต้องการยานพาหนะที่มี IMEI จากการตรวจจับระยะไกลสด';

  @override
  String get legacyUi8d4a22ea2b => 'หลักฐานประวัติศาสตร์ไม่ได้เป็นจํานวน';

  @override
  String get legacyUidbb927867e => 'โรงพยาบาล';

  @override
  String get legacyUi3960ec4ca5 => 'โฮสติ้ง';

  @override
  String get legacyUiadd03be31a => 'โฮสติ้งพอร์ตและการเข้ารหัส';

  @override
  String get legacyUi9c4ba7d047 => 'โรงแรม';

  @override
  String get legacyUi1e3beed01c =>
      'ระยะเวลาที่ข้อมูลประวัติศาสตร์จะถูกเก็บไว้ก่อนทําความสะอาด';

  @override
  String get legacyUi2635a51635 => 'วิธีผู้ดูแลระบบจะถูกระบุไว้บนแพลตฟอร์ม';

  @override
  String get legacyUi0f053057ee => 'วิธีที่ผู้ใช้จะถูกระบุไว้บนแพลตฟอร์ม';

  @override
  String get legacyUi077f5f9dad => 'ฉันมีลิงค์รีเซ็ตแล้ว';

  @override
  String get legacyUibff7cfa991 => 'ICCID (ตัวเลือก)';

  @override
  String get legacyUidc7458a51a =>
      'IMEI เป็นสิ่งจําเป็นในการโหลดบันทึกการโทรเมตริก';

  @override
  String get legacyUif4c88fb92e => 'IMEI ต้องการในการโหลดเหตุการณ์ยานพาหนะ';

  @override
  String get legacyUi7e77081c51 => 'IMEI ต้องส่งคําสั่ง';

  @override
  String get legacyUif44426c787 =>
      'IMEI ไม่สามารถใช้ได้สําหรับยานพาหนะนี้ แสดงเฉพาะภาพวาดสด';

  @override
  String get legacyUi8a4b9cf4a9 => 'IMEI คนที่หายไป';

  @override
  String get legacyUi11da2cb7f0 => 'IMSI (ตัวเลือก)';

  @override
  String get legacyUi716f63b96e => 'ไอคอน';

  @override
  String get legacyUi7e5a975b6a => 'ความเป็นส่วนตัว';

  @override
  String get legacyUi2d40c36445 => 'สวิตช์กุญแจ';

  @override
  String get legacyUif2d738d99c => 'แหล่งกําเนิดการลุก';

  @override
  String get legacyUi4157fc56ab => 'ภาพใหญ่เกินไป แม็กซ์ 2 MB';

  @override
  String get legacyUifcf7141427 => 'ภาพใหญ่เกินไป แม็กซ์ 5 MB.';

  @override
  String get legacyUieeec98db23 => 'การนําเข้า CSV';

  @override
  String get legacyUieebd26ef51 => 'การทํางานที่ไม่ได้ใช้งาน - 48 ชั่วโมง';

  @override
  String get legacyUi4b631f6984 => 'ข้อมูล';

  @override
  String get legacyUi29981bf033 =>
      'ระดับเงินฝากเริ่มต้นที่กําหนดไว้กับบัญชีผู้ดูแลระบบนี้';

  @override
  String get legacyUi58984ab1ac => 'หลักสูตรการเชื่อมต่อ';

  @override
  String get legacyUi5721bbef40 => 'Instagram บรรดา';

  @override
  String get legacyUi9b5ca633e8 => 'บัญชีเครดิตไม่เพียงพอ';

  @override
  String get legacyUi2ab95a4afe => 'ผู้ดูแลระบบ ID ที่ไม่ถูกต้อง';

  @override
  String get legacyUicfa3e9c7e1 => 'รายการการสํารวจที่สร้างขึ้น';

  @override
  String get legacyUi32091e3797 => 'สถานะการสํารวจ';

  @override
  String get legacyUia430dcf58c => 'จีนสมาส์';

  @override
  String get legacyUi049874e4f7 => 'KML คัดลอกไปยังคลิปบอร์ด';

  @override
  String get legacyUi62fc561458 => 'ปฏิบัติตามคําขอ';

  @override
  String get legacyUic67dd20ee8 => 'คีย์';

  @override
  String get legacyUi52c4afe84f => 'สตูดิโอ Landmark';

  @override
  String get legacyUid1c69a859a => 'ล่าสุด';

  @override
  String get legacyUi43df3046ba => 'การเปลี่ยนแปลงล่าสุด';

  @override
  String get legacyUi7a78ad49d8 => 'รายได้เดือนที่ผ่านมา';

  @override
  String get legacyUicec3d948d9 => 'การชําระเงินครั้งสุดท้าย';

  @override
  String get legacyUiada1b72559 => 'ตรวจสอบล่าสุด';

  @override
  String get legacyUi43dab84ff6 => 'โลกอินเตอร์เน็ต';

  @override
  String get legacyUib916a123cc => 'รายได้เดือนที่ผ่านมา';

  @override
  String get legacyUi76c1ed9309 => 'สัปดาห์ที่ผ่านมา';

  @override
  String get legacyUieb3a622ae8 => 'ภาษาไทย / ยาว';

  @override
  String get legacyUi1e5421b5bc => 'ภาษาไทย / Lng';

  @override
  String get legacyUidecd7ca800 => 'ล่าสุด';

  @override
  String get legacyUiefaed3a1b0 => 'ปล่อยให้ว่างเพื่อรักษารหัสผ่านปัจจุบัน';

  @override
  String get legacyUib8100f5ba8 => 'ห้องสมุด';

  @override
  String get legacyUi3229609e15 => 'ใบอนุญาต';

  @override
  String get legacyUi99929a05d8 => 'ใบอนุญาตที่ถูกบล็อก';

  @override
  String get legacyUi7452738cf9 => 'ใบอนุญาตที่ออก';

  @override
  String get legacyUibbe96bcfaa => 'ใบอนุญาตที่ใช้';

  @override
  String get legacyUib957e7bd7b => 'ใบอนุญาตบล็อก';

  @override
  String get legacyUiee92c8a4b6 => 'ใบอนุญาต';

  @override
  String get legacyUi6731d7cd1a => 'โลโก้แสง';

  @override
  String get legacyUi6a1c6c8807 => 'โลโก้ Light ปรับปรุง';

  @override
  String get legacyUi24d948e4bd => 'ขีด จํากัด';

  @override
  String get legacyUied1ed2b68d => 'คัดลอกลิงค์';

  @override
  String get legacyUi36d1b59b88 =>
      'เชื่อมต่อยานพาหนะกับผู้ใช้หลัก GPS อุปกรณ์และแผนราคา';

  @override
  String get legacyUi6b6390a441 => 'ลิงค์';

  @override
  String get legacyUi4ac08d16b8 => 'โหลดข้อความก่อนหน้านี้';

  @override
  String get legacyUidfe60ca92e => 'โหลดเพิ่มเติม';

  @override
  String get legacyUifc53db81a0 => 'โหลดเพิ่มเติมจากเซิร์ฟเวอร์';

  @override
  String get legacyUi949d7ee41c => 'โหลด เก่า';

  @override
  String get legacyUi6db90a0ab6 => 'โหลด';

  @override
  String get legacyUi326ad2f9f8 => 'การโหลดยานพาหนะที่กําหนดไว้';

  @override
  String get legacyUi8936529136 => 'การโหลดยานพาหนะที่มีอยู่';

  @override
  String get legacyUi9f1e0ce448 => 'การโหลดเอกสาร';

  @override
  String get legacyUide261e9b89 => 'โหลด Logs';

  @override
  String get legacyUi324989adf0 => 'กำลังโหลด เซ็นเซอร์';

  @override
  String get legacyUid219c68101 => 'สถานที่ตั้ง';

  @override
  String get legacyUi2350df02c2 => 'Log รายละเอียด';

  @override
  String get legacyUiaacbd6aa68 => 'หมายเลขประจําตัว';

  @override
  String get legacyUia3d749050e => 'Login เป็นผู้ใช้';

  @override
  String get legacyUi31a519ee99 =>
      'การเปลี่ยนแปลงการเข้าสู่ระบบรหัสผ่านหรือสถานะบัญชีจะปรากฏที่นี่';

  @override
  String get legacyUi16b583cf21 => 'โลโก้ไม่สามารถใช้ได้';

  @override
  String get legacyUi4c57f0c88d => 'ภาษาลอนดอน';

  @override
  String get legacyUi3bf98fa618 => 'แอคตตาล็อก';

  @override
  String get legacyUia95e85aed5 => 'แม็กซ์';

  @override
  String get legacyUi35f72dc38d => 'Max ความเร็ว';

  @override
  String get legacyUi03a68b7d8b => 'การใช้หน่วยความจํา';

  @override
  String get legacyUi68f4145fee => 'ข้อความ';

  @override
  String get legacyUi54a144c1dd => 'ข้อความ Dispatch';

  @override
  String get legacyUi23b9e4546e => 'ข้อความผู้จัดการเรือเฟอร์รี่ของคุณที่นี่';

  @override
  String get legacyUi8d546a6dea => 'เป้าหมาย';

  @override
  String get legacyUi251edc0eb5 => 'เมตาดาตา';

  @override
  String get legacyUic0b8960edf => 'การคัดลอกข้อมูลเมตาเดท';

  @override
  String get legacyUi7eb0cee888 => 'มิน';

  @override
  String get legacyUib6bcd4535a => 'อย่างน้อย 3 ตัวอักษร…';

  @override
  String get legacyUi925c181c00 => 'มินิ 6 ตัวอักษร';

  @override
  String get legacyUi092f99ea11 => 'นาที';

  @override
  String get legacyUib1d7024593 => 'มือถือ';

  @override
  String get legacyUia0d9c28a1e => 'โทรศัพท์มือถือ (ตัวเลือก)';

  @override
  String get legacyUi5968acfb01 => 'หมายเลขมือถือ';

  @override
  String get legacyUic242b24d94 => 'โทรศัพท์มือถือ Prefix';

  @override
  String get legacyUi802cdad736 => 'ปุ่มเคลื่อนที่';

  @override
  String get legacyUi00618b3856 =>
      'โทรศัพท์มือถือและอีเมลที่ใช้สําหรับการสื่อสาร';

  @override
  String get legacyUi5d96299833 => 'หมายเลขโทรศัพท์มือถือ (ตัวเลือก)';

  @override
  String get legacyUi2ab961738f => 'โทรศัพท์มือถือ Prefix';

  @override
  String get legacyUi90ee975346 => 'ตัวเลือก Mobile Prefix (ตัวเลือก)';

  @override
  String get legacyUiaa6630b79b => 'การลงทะเบียน Push Mobile รีเซ็ต';

  @override
  String get legacyUia1e34f9157 => 'การกระทําเพิ่มเติม';

  @override
  String get legacyUi86c0a35ec8 => 'ตัวเลือกเพิ่มเติม';

  @override
  String get legacyUi69d9f3e5ae => 'พิพิธภัณฑ์';

  @override
  String get legacyUi4ff2aa7688 => 'ตั๋วของฉัน';

  @override
  String get legacyUi2e65b706ae => 'ชื่อและรหัสต้องใช้';

  @override
  String get legacyUi1eee3afea2 => 'นำทาง';

  @override
  String get legacyUiccfb5f0286 => 'ใหม่ POI';

  @override
  String get legacyUi4894cb39ee => 'รหัสผ่านใหม่';

  @override
  String get legacyUidcaa5db473 => 'ตั๋วใหม่';

  @override
  String get legacyUib85e445f60 => 'ผู้ใช้ใหม่';

  @override
  String get legacyUia273c96341 => 'รถยนต์ใหม่';

  @override
  String get legacyUie0725b6664 => 'New ขอบเขตภูมิศาสตร์';

  @override
  String get legacyUif39fa269a9 => 'New เส้นทาง';

  @override
  String get legacyUi395e182389 => 'ผู้ใช้ใหม่จะปรากฏที่นี่';

  @override
  String get legacyUi2213317245 => 'รถใหม่จะปรากฏที่นี่';

  @override
  String get legacyUi4bfc194b68 => 'หน้าต่อไป';

  @override
  String get legacyUi1097b553dc => 'คืน';

  @override
  String get legacyUi4276e6ab2a => 'ไม่มีข้อมูล';

  @override
  String get legacyUi3de93f521b => 'ไม่มี อุปกรณ์';

  @override
  String get legacyUi79858167e6 => 'ไม่ได้มีเวลา';

  @override
  String get legacyUia434e9985c => 'ไม่ใช่ผู้ให้บริการ';

  @override
  String get legacyUi7094ba4f01 =>
      'ไม่มีการรับรองที่ใช้งาน ทริปใหม่ปรากฏที่นี่เมื่อ dispatch กําหนดพวกเขา';

  @override
  String get legacyUia9206f399a => 'ไม่มี บันทึกกิจกรรม';

  @override
  String get legacyUi8bd5b910e5 => 'ไม่พบ บันทึกกิจกรรม';

  @override
  String get legacyUic38a37a193 => 'ไม่มีกิจกรรมที่ตรงกับตัวกรองของคุณ';

  @override
  String get legacyUibff9905096 => 'ไม่มีกิจกรรมที่บันทึกไว้';

  @override
  String get legacyUi0f5cca70f8 => 'ไม่พบผู้ดูแลระบบ';

  @override
  String get legacyUi31d3df94ab => 'ไม่พบผู้ดูแลระบบ';

  @override
  String get legacyUic0d322c2b0 => 'ไม่มีข้อมูล adoption';

  @override
  String get legacyUie5d64448e5 => 'ไม่มีการเตือน';

  @override
  String get legacyUi501176c9f8 => 'ไม่มีข้อมูลวิเคราะห์';

  @override
  String get legacyUi63f5349bb8 => 'ไม่มีผู้ใช้ที่กําหนด';

  @override
  String get legacyUi852751d61f => 'ไม่มียานพาหนะที่กําหนด';

  @override
  String get legacyUi7546829892 => 'ไม่มีกิจกรรมการเรียกเก็บเงินที่พบ';

  @override
  String get legacyUi657275c0c1 => 'ไม่มีเมืองที่สามารถใช้ได้สําหรับรัฐนี้';

  @override
  String get legacyUia130e0f01b => 'ไม่มีคําสั่งประวัติศาสตร์';

  @override
  String get legacyUi92db635f14 => 'ไม่มีการสั่ง';

  @override
  String get legacyUi14a4bfc72c => 'ไม่มีการเดินทางเสร็จสิ้นในเดือนนี้';

  @override
  String get legacyUiee9c2e1df0 => 'ไม่ Config';

  @override
  String get legacyUic3017a3316 => 'ไม่มีการสนทนา';

  @override
  String get legacyUic140165b8f => 'ไม่ได้มีประวัติการเครดิต';

  @override
  String get legacyUic8114767e8 => 'ไม่มี Dashboard ที่กําหนดเอง';

  @override
  String get legacyUi7be70212b0 => 'ไม่มีข้อมูลวันหรือคืนสําหรับช่วงนี้';

  @override
  String get legacyUi2a4eb69350 => 'ไม่มีรายละเอียด';

  @override
  String get legacyUi03ca0261ac => 'ไม่มี อุปกรณ์';

  @override
  String get legacyUi893d388d16 => 'ไม่มีอุปกรณ์ที่กําหนดไว้สําหรับยานพาหนะนี้';

  @override
  String get legacyUi8386fe15ef => 'ไม่มีเอกสาร';

  @override
  String get legacyUi017ce6604c => 'ไม่มีเอกสารอัปโหลด';

  @override
  String get legacyUiec7eb3c93e => 'ไม่มี เอกสาร อัปโหลดแล้ว yet.';

  @override
  String get legacyUi54e1079e44 =>
      'ไม่มีเอกสาร อัปโหลดเอกสารครั้งแรกของคุณโดยใช้ปุ่มอัปโหลด';

  @override
  String get legacyUia419748e62 => 'ไม่มีกิจกรรมขับรถที่พบ';

  @override
  String get legacyUi98e6629503 =>
      'ไม่มีการกําหนดค่าประเภทเอกสารไดรเวอร์ ขอให้ผู้ดูแลระบบของคุณเพิ่มหนึ่ง';

  @override
  String get legacyUi36f5cbf894 => 'ไม่มีเอกสารขับรถ';

  @override
  String get legacyUic5dc9718a6 => 'ไม่มี คนขับ';

  @override
  String get legacyUi7a127d70b3 => 'ไม่มีไดรเวอร์ที่พร้อมใช้งาน';

  @override
  String get legacyUi9c8198d34d => 'ไม่มีคนขับรถที่พบ';

  @override
  String get legacyUi208ffc64d1 => 'ไม่มีเหตุการณ์รายละเอียดที่พบ';

  @override
  String get legacyUiec11a02374 =>
      'ไม่มีการเกิดขึ้นสําหรับช่วงวันที่และตัวกรองที่เลือก';

  @override
  String get legacyUia48cbba615 => 'ไม่มีเหตุการณ์ที่พบ';

  @override
  String get legacyUi81ab95b9f0 => 'ไม่มีการจัดกิจกรรม';

  @override
  String get legacyUi774a252215 => 'ไม่มีไฟล์ที่สามารถใช้ได้';

  @override
  String get legacyUi35f65e1e57 => 'ไม่มี Geofensions ที่สามารถใช้ได้';

  @override
  String get legacyUi019549899f => 'ไม่ใช่ geofencers';

  @override
  String get legacyUi5358cec56d => 'ไม่มีจุดประวัติศาสตร์';

  @override
  String get legacyUia0ed9c8031 => 'ไม่มีจุดประวัติศาสตร์สําหรับช่วงนี้';

  @override
  String get legacyUi8bf09d954a => 'ไม่มีรถเชื่อมต่อที่พร้อมใช้งาน';

  @override
  String get legacyUif48787eb30 => 'ไม่มีบันทึกที่พบ';

  @override
  String get legacyUi6b68d448a0 => 'ไม่มีบันทึกที่พบสําหรับยานพาหนะนี้';

  @override
  String get legacyUic7462a9dac => 'ไม่ได้บันทึกไว้';

  @override
  String get legacyUi1db215fbaa => 'ไม่มีการแข่งขันสําหรับค้นหาของคุณ';

  @override
  String get legacyUia734fde29a => 'ไม่สอดคล้องกับ POI';

  @override
  String get legacyUi2d928306c1 => 'ไม่มีคู่แข่ง';

  @override
  String get legacyUid6e8839481 => 'ไม่มีการจับคู่ Geofences';

  @override
  String get legacyUif6830db2e7 => 'ไม่สอดคล้องกับโลโก้';

  @override
  String get legacyUi748bd377da => 'ไม่สอดคล้องกับบันทึก';

  @override
  String get legacyUi6590e5eab8 => 'ไม่มีเส้นทางที่สอดคล้องกัน';

  @override
  String get legacyUid17e9558cf => 'ไม่มีคู่กับ sub ผู้ใช้';

  @override
  String get legacyUif1d8690cd7 =>
      'ไม่มีรถที่จับคู่พบ ลองค้นหาหรือกรองที่แตกต่างกัน';

  @override
  String get legacyUic04921f8d9 => 'ไม่มีการส่งข้อความ';

  @override
  String get legacyUi2449a03436 => 'ไม่มีแฟชั่นข้อมูล';

  @override
  String get legacyUi50806db52e => 'ไม่มีการตั้งค่าการแจ้งเตือนพบ';

  @override
  String get legacyUic1f531f996 => 'ไม่มีเงินชําระที่พบ';

  @override
  String get legacyUiaf4a7f06d0 => 'ไม่มีแผนที่พบ';

  @override
  String get legacyUi4ae157aff3 => 'ไม่มีการเตือนภัยล่าสุด';

  @override
  String get legacyUi26776d0320 => 'ไม่มีผู้ใช้ล่าสุด';

  @override
  String get legacyUi42ec1ecf96 => 'ไม่มียานพาหนะล่าสุด';

  @override
  String get legacyUi9833364a35 => 'ไม่มีเส้นทางที่สามารถใช้ได้';

  @override
  String get legacyUid233dd5d9f => 'ไม่ได้ถนน';

  @override
  String get legacyUic9bfb1492b => 'ไม่มีกิจกรรมความปลอดภัยที่พบ';

  @override
  String get legacyUid07b6b93d6 => 'ไม่มียานพาหนะที่เลือก';

  @override
  String get legacyUi5653bf7251 => 'ไม่มีจุดเซ็นเซอร์สําหรับช่วงนี้';

  @override
  String get legacyUi1ef59c9c2b => 'ไม่มี เซ็นเซอร์';

  @override
  String get legacyUi3c30b80f16 =>
      'ไม่มีเซ็นเซอร์ที่กําหนดค่าสําหรับยานพาหนะนี้';

  @override
  String get legacyUicbae766d34 => 'ไม่มีกิจกรรมการตั้งค่าที่พบ';

  @override
  String get legacyUicd0c79d188 => 'ไม่มีส่วนแบ่ง Links';

  @override
  String get legacyUi9eac2f6695 => 'ไม่มีประเทศที่สามารถใช้ได้สําหรับประเทศนี้';

  @override
  String get legacyUid05ab60501 => 'ไม่มีข้อมูลสถานะ';

  @override
  String get legacyUi4b78e836ec => 'ไม่มีผู้ใช้ภายใต้';

  @override
  String get legacyUib30adf9758 => 'ไม่มีผู้ใช้ที่อยู่ภายใต้';

  @override
  String get legacyUi3a1fa8f145 => 'ไม่มีสมาชิกทีมที่พบ';

  @override
  String get legacyUi12c6f10a41 => 'ไม่มีรายละเอียด Telemetry พบ';

  @override
  String get legacyUi429d6e6ece => 'ไม่มีบันทึกโทรเมตริกที่พบ';

  @override
  String get legacyUiea04e18b66 => 'ไม่มีสินทรัพย์ชั้นนําสําหรับช่วงนี้';

  @override
  String get legacyUi48d2d8da35 => 'ไม่มีธุรกรรม';

  @override
  String get legacyUid60c045dd2 => 'ไม่มีธุรกรรมที่พบ';

  @override
  String get legacyUif794b6c6d1 => 'ไม่มีการทําธุรกรรม';

  @override
  String get legacyUi8d92589518 => 'ไม่มีข้อมูลแนวโน้ม';

  @override
  String get legacyUi7d3e5f72b8 => 'ไม่มี trips ในมุมมองนี้';

  @override
  String get legacyUib4c96ae04e => 'ไม่มีผู้ใช้ที่เชื่อมโยง';

  @override
  String get legacyUi4b3155e704 =>
      'ไม่มีผู้ใช้ที่ไม่มีการเชื่อมโยงเข้ากับคําค้นหาของคุณ';

  @override
  String get legacyUid9c71203a5 => 'ไม่มีข้อมูลการใช้งานสําหรับช่วงที่เลือก';

  @override
  String get legacyUic4b060bd59 => 'ไม่มีผู้ใช้';

  @override
  String get legacyUi5cc2b29f54 => 'ไม่มีผู้ใช้ที่กําหนด';

  @override
  String get legacyUi3b614a59c7 => 'ไม่มีผู้ใช้ที่สามารถใช้งานได้';

  @override
  String get legacyUi612eb3c64c => 'ไม่มีผู้ใช้ที่พบ';

  @override
  String get legacyUie611ef5702 => 'ไม่มีผู้ใช้ที่พบ';

  @override
  String get legacyUif800dfd722 =>
      'ไม่ได้กลับเครื่องหมายการหยุดหรือเส้นทางที่ถูกต้อง GPS';

  @override
  String get legacyUib96ee669b0 => 'ไม่มีกิจกรรมยานพาหนะที่พบ';

  @override
  String get legacyUi748eafd21d => 'ไม่มี ยานพาหนะ';

  @override
  String get legacyUi8fbc8deb7a => 'ไม่มียานพาหนะที่มองเห็นบนแผนที่ในขณะนี้';

  @override
  String get legacyUi72ed5bbcdf => 'ไม่มียานพาหนะที่กําหนดไว้แล้ว';

  @override
  String get legacyUi7223e6b8cb => 'ไม่มี ยานพาหนะ assigned.';

  @override
  String get legacyUiac0e4dbd5b => 'ไม่มียานพาหนะที่สามารถใช้ได้';

  @override
  String get legacyUic578cfdbd5 => 'ไม่พบ ยานพาหนะ';

  @override
  String get legacyUie1de5f8ce2 => 'ไม่มียานพาหนะที่ตรงกับการค้นหาของคุณ';

  @override
  String get legacyUia41b297cf1 => 'ไม่มีข้อมูลเปรียบเทียบรายสัปดาห์';

  @override
  String get legacyUi35163920f3 => 'ไม่มีการกําหนดค่า Widgets';

  @override
  String get legacyUi45e118d056 => 'ปกติ';

  @override
  String get legacyUif8e45b2be2 => 'พื้นที่เหนือ';

  @override
  String get legacyUi2c924e3088 => 'หมายเหตุ';

  @override
  String get legacyUi2fd5716446 => 'บันทึก (ตัวเลือก)';

  @override
  String get legacyUicf62dbc83d => 'คําอธิบาย / คําอธิบาย';

  @override
  String get legacyUi3e56dbb775 => 'ความคิดเห็นเกี่ยวกับเอกสารนี้';

  @override
  String get legacyUi7faf33fcca => 'ไม่มีอะไรที่จะส่งออก';

  @override
  String get legacyUi76544814eb => 'การดําเนินการแจ้งเตือน';

  @override
  String get legacyUi4eb32de6c9 =>
      'การตั้งค่าการแจ้งเตือนได้รับการบันทึกได้อย่างประสบความสําเร็จ';

  @override
  String get legacyUi8ca2cb9290 => 'มาตรวัดระยะทาง';

  @override
  String get legacyUi6c3a72eaf6 => 'สํานักงาน';

  @override
  String get legacyUi63f34dd211 => 'อายุ';

  @override
  String get legacyUi35c5d4307a => 'อายุการใช้งาน';

  @override
  String get legacyUi9f8f7411e8 =>
      'รถหนึ่งหรือมากกว่ารถที่เลือกจะไม่มีการใช้งาน';

  @override
  String get legacyUie81cd61ea1 => 'รถใช้ที่ได้รับอนุญาตให้แบ่งปันเท่านั้น';

  @override
  String get legacyUicf9b77061f => 'เปิด';

  @override
  String get legacyUi8f5f529938 => 'เปิด / บันทึก';

  @override
  String get legacyUi55d00c31ab => 'เปิด ยานพาหนะ';

  @override
  String get legacyUicc6b7ec50c => 'เปิดรากล้มเหลว CSV';

  @override
  String get legacyUi99bd9c01d7 => 'OpenVTS การแจ้งเตือน';

  @override
  String get legacyUic1b94f880c => 'จํานวนเงินที่เลือก';

  @override
  String get legacyUi7afdcf3257 => 'อีเมลแบบเลือก';

  @override
  String get legacyUic553137ef5 => 'ตัวเลือกมือถือ';

  @override
  String get legacyUi410d481882 => 'หมายเหตุทางเลือก';

  @override
  String get legacyUi4f8f9c2bba => 'รับรองหรือหมายเหตุแบบออฟชั่น';

  @override
  String get legacyUi3494a60f96 => 'ชื่อผู้ใช้แบบเลือก';

  @override
  String get legacyUia493c04fb5 => 'ตัวเลือก: ใส่อย่างน้อย 3 ตัวอักษร';

  @override
  String get legacyUi6bf5da9c08 => 'ตัวเลือก';

  @override
  String get legacyUidefe0db589 => 'คําสั่ง';

  @override
  String get legacyUi6e6a6f2086 => 'อื่น ๆ';

  @override
  String get legacyUi4bed336194 => 'การส่งออก';

  @override
  String get legacyUi9e339da256 => 'ความเร็วสูงที่อนุญาต';

  @override
  String get legacyUi0efc2e6be4 => 'ภาพรวม';

  @override
  String get legacyUi3e90e4cbf4 => 'ความเป็นเจ้าของ';

  @override
  String get legacyUi07afcc61d8 => 'ชนิดแพ็คเก็ต';

  @override
  String get legacyUif92c24e8df => 'สวน';

  @override
  String get legacyUi07ba1bef85 => 'อนุญาโตตุลาการ';

  @override
  String get legacyUi8be3c943b1 => 'รหัสผ่าน';

  @override
  String get legacyUi408255ed02 => 'รหัสผ่าน (ตัวเลือก)';

  @override
  String get legacyUi092a16e7af => 'รหัสผ่านเปลี่ยน';

  @override
  String get legacyUi47fa528931 => 'รหัสผ่านเปลี่ยน';

  @override
  String get legacyUi3efdbb2011 => 'รหัสผ่าน อัปเดตแล้ว!';

  @override
  String get legacyUi8ac0c75d5e =>
      'แปลงลิงก์หรือโทเค็นการรีเซ็ตที่สมบูรณ์จากอีเมลของคุณ เชื่อมโยงรีเซ็ตเป็นแบบใช้เดียวและหมดอายุโดยอัตโนมัติ';

  @override
  String get legacyUi5616b61bb7 => 'แปรง JSON';

  @override
  String get legacyUif8c3596eab => 'Payload ควรเป็น JSON object ที่ถูกต้อง';

  @override
  String get legacyUi23b35c414a => 'วิธีการชําระเงิน';

  @override
  String get legacyUi670d2a76c7 => 'วิธีการชําระเงิน *';

  @override
  String get legacyUi662210d869 => 'การทําลายโหมดการชําระเงิน';

  @override
  String get legacyUia629fd8a2e => 'ประเภทการชําระเงิน';

  @override
  String get legacyUi43f8c9c90f => 'กิจกรรมการชําระเงินจะปรากฏที่นี่';

  @override
  String get legacyUi8fbf2ec0dd => 'วิธีการชําระเงิน';

  @override
  String get legacyUi653c04fc42 =>
      'การแบ่งปันโหมดการชําระเงินไม่สามารถใช้ได้สําหรับช่วงนี้';

  @override
  String get legacyUidbc3c0ca72 => 'การชําระเงินที่บันทึกไว้';

  @override
  String get legacyUi197b45d161 => 'การชําระเงินอ้างอิง';

  @override
  String get legacyUi96f608c16c => 'รอดำเนินการ';

  @override
  String get legacyUid1240d2832 => 'การคาดหวัง / ไร้ความสําเร็จ';

  @override
  String get legacyUi9126c119ae => 'การชําระเงินในขณะที่รอ';

  @override
  String get legacyUib4ebfb2f75 => 'การชําระเงินในขณะที่รอ';

  @override
  String get legacyUi167a47ff3e => 'ประสิทธิภาพโดย';

  @override
  String get legacyUi1785713451 => 'อนุญาต';

  @override
  String get legacyUid06d555709 => 'อนุญาต';

  @override
  String get legacyUi1e99c04657 => 'การอนุญาตปรับปรุง';

  @override
  String get legacyUi0219adf447 => 'รายละเอียดส่วนบุคคลและที่อยู่';

  @override
  String get legacyUib1b9e59387 => 'ข้อมูลส่วนบุคคล';

  @override
  String get legacyUi77064d5265 => 'โทรศัพท์';

  @override
  String get legacyUi26730cddc4 => 'เลือก CSV';

  @override
  String get legacyUif2c5ca7b8c => 'รหัสไปรษณีย์';

  @override
  String get legacyUifd25c49d56 => 'รหัสไปรษณีย์ (optional)';

  @override
  String get legacyUiae2f98a099 => 'แผน';

  @override
  String get legacyUiec0632cbbf => 'ชื่อแผน';

  @override
  String get legacyUi2b366a2f95 => 'แผนราคา';

  @override
  String get legacyUi7f97f6a268 => 'แผนที่สร้างและเลือก';

  @override
  String get legacyUi2db331cefa => 'ใบเสนอราคา';

  @override
  String get legacyUi7d86677521 => 'หมายเลขเงินฝาก';

  @override
  String get legacyUia6b7aa4d9c => 'หมายเลขแผ่น (ตัวเลือก)';

  @override
  String get legacyUif2ce282e2d => 'หมายเลขเงินฝาก';

  @override
  String get legacyUi09d9c23846 => 'หมายเลขแผ่น (ตัวเลือก)';

  @override
  String get legacyUi123a7f2fcc => 'แพลตฟอร์ม';

  @override
  String get legacyUi16596c477e =>
      'พื้นที่พฤติกรรมการลงทะเบียนการเข้ารหัสภูมิศาสตร์และการเก็บรักษา';

  @override
  String get legacyUid095e279b3 =>
      'โปรดแก้ไขฟิลด์ที่เน้นก่อนที่จะดําเนินการต่อ';

  @override
  String get legacyUi51668149ea => 'โปรดเลือกผู้ดูแลระบบ';

  @override
  String get legacyUife035157cd => 'พอร์ต';

  @override
  String get legacyUi16c2eb4dbb => 'พอร์ต';

  @override
  String get legacyUib629d4165b => 'รหัสไปรษณีย์';

  @override
  String get legacyUib86b6a2b3b => 'รหัสทางไปรษณีย์ (ตัวเลือก)';

  @override
  String get legacyUi90eceb016c => 'เคล็ดลับ';

  @override
  String get legacyUif1fbb2b43d => 'การตรวจสอบ';

  @override
  String get legacyUiba3e0b4a86 => 'การปรับปรุงการแสดงผล';

  @override
  String get legacyUi81f547195b => 'หน้าแรก';

  @override
  String get legacyUi3e8248e32e => 'ราคา';

  @override
  String get legacyUi15ac0c0a27 => 'แผนราคา';

  @override
  String get legacyUid3dcce7d10 => 'สีหลัก';

  @override
  String get legacyUi170f443f36 => 'ผู้ใช้หลัก';

  @override
  String get legacyUia1055f11a9 => 'สีหลัก';

  @override
  String get legacyUic1ee865b42 => 'สีหลัก (hex)';

  @override
  String get legacyUi0554f68465 => 'ผู้ใช้หลัก';

  @override
  String get legacyUi1e5947a051 =>
      'ผู้ใช้หลักอุปกรณ์ประเภทยานพาหนะและแผนราคาจําเป็น';

  @override
  String get legacyUi886cbff9d9 => 'ลำดับความสำคัญ';

  @override
  String get legacyUi7e7302bb73 => 'โปรไฟล์ที่ยังไม่ได้โหลด';

  @override
  String get legacyUi5049e8f42b => 'ภาพโปรไฟล์อัปเดต';

  @override
  String get legacyUi49ba5b4d7b => 'การตั้งค่าโปรไฟล์ไม่สามารถใช้ได้';

  @override
  String get legacyUibcf7629607 => 'โปรไฟล์ อัปเดตแล้ว.';

  @override
  String get legacyUibda244507b =>
      'การเปลี่ยนแปลงโปรไฟล์ บริษัท หรือการกําหนดค่าจะปรากฏที่นี่';

  @override
  String get legacyUi204be1a53a => 'โครงการ';

  @override
  String get legacyUi5c620cdb78 => 'ประเภทการพิสูจน์';

  @override
  String get legacyUi1ed77c3f7f => 'โปรโตคอล';

  @override
  String get legacyUi7ceee3f361 => 'ผู้ให้บริการ';

  @override
  String get legacyUi767359109d => 'ผู้ให้บริการ Ref';

  @override
  String get legacyUi8d80f9c731 => 'การครอบคลุมผู้ให้บริการหมดอายุ';

  @override
  String get legacyUi8a87202949 => 'สาธารณะ URL ไม่สามารถใช้ได้';

  @override
  String get legacyUi411c13db3b => 'การลงทะเบียนสาธารณะและเครดิตต้อนรับ';

  @override
  String get legacyUicf0a64d03d =>
      'ลากเพื่อให้สดชื่นและพยายามโหลดโปรไฟล์ของคุณอีกครั้ง';

  @override
  String get legacyUic8f58b21ae => 'ลากเพื่อปรับปรุงหรือเพิ่มไดรเวอร์ใหม่';

  @override
  String get legacyUi011bc421c2 => 'ลากเพื่อปรับปรุงหรือสร้าง subuser ใหม่';

  @override
  String get legacyUi6a599877d7 => 'ตูด';

  @override
  String get legacyUia16c5bbe4b => 'ช่วง';

  @override
  String get legacyUida433cd41e => 'รุนแรง';

  @override
  String get legacyUice09c15f57 => 'แพคเกจ Raw';

  @override
  String get legacyUia3ccb33027 => 'การชําระเงิน';

  @override
  String get legacyUi2af51c3e17 => 'ใส่รหัสผ่านใหม่';

  @override
  String get legacyUi852b438f91 => 'อ่าน';

  @override
  String get legacyUid14d593883 => 'อ่านทั้งหมด';

  @override
  String get legacyUi00db810078 => 'เหตุผลสําหรับการปรับตัว';

  @override
  String get legacyUid4835a2d13 =>
      'เหตุผลสําหรับการห้ามจํานวน (5-500 ตัวอักษร)';

  @override
  String get legacyUi03c3ccd3ff => 'การเตือนล่าสุด';

  @override
  String get legacyUi3abf211c93 => 'การชําระเงินล่าสุด';

  @override
  String get legacyUi93c62de33f => 'ผู้ใช้ล่าสุด';

  @override
  String get legacyUi6b33999078 => 'รถยนต์ล่าสุด';

  @override
  String get legacyUi790a1b9e7b =>
      'กิจกรรมล่าสุดจะปรากฏที่นี่เมื่อ backend จะกลับมัน';

  @override
  String get legacyUic1541851a1 => 'กิจกรรมบริการล่าสุด';

  @override
  String get legacyUi204110a010 =>
      'ผู้ใช้ล่าสุดจะปรากฏที่นี่เมื่อภาพรวมแผงควบคุมกลับพวกเขา';

  @override
  String get legacyUida67fde0f7 => 'สัปดาห์ที่ผ่านมา';

  @override
  String get legacyUi7df7c0bb40 => 'รับอีเมล';

  @override
  String get legacyUi8ee92c936a => 'ผู้รับ / ผู้ใช้';

  @override
  String get legacyUi6577ced3c0 => 'การชําระเงินที่บันทึก';

  @override
  String get legacyUib19313692e => 'บันทึกโดย';

  @override
  String get legacyUi471b94d402 => 'ทำซ้ำ';

  @override
  String get legacyUidb1c784524 => 'ข้อมูลอ้างอิง';

  @override
  String get legacyUic9dc8442d5 => 'ข้อมูลอ้างอิง (optional)';

  @override
  String get legacyUie3039b8476 => 'ข้อมูลอ้างอิง (optional)';

  @override
  String get legacyUid8b2ee1dcd => 'ความยาวอ้างอิงสูงสุดคือ 200';

  @override
  String get legacyUi7a8e2a362c => 'ข้อเสนอแนะต้องมี 100 ตัวอักษรหรือน้อยกว่า';

  @override
  String get legacyUi483e715402 => 'ผู้ดูแลระบบ Refresh';

  @override
  String get legacyUif2b5787c06 => 'รีเฟรช แดชบอร์ด';

  @override
  String get legacyUie75f05fced => 'รถยนต์ Refresh';

  @override
  String get legacyUiebbc55f9ce => 'ประวัติศาสตร์สดชื่น';

  @override
  String get legacyUid0512701b2 => 'อัปเดตสด';

  @override
  String get legacyUif6cf59106a => 'ข้อความสดชื่น';

  @override
  String get legacyUid7cb2b4eea => 'ตัวเลือกการรายงาน Refresh';

  @override
  String get legacyUi323540a087 => 'การปรับปรุงการตั้งค่า';

  @override
  String get legacyUiade15a52e2 => 'สภาพการฟื้นฟู';

  @override
  String get legacyUie4d3b8b5ff => 'ทีม Refresh';

  @override
  String get legacyUi12f92ceb6e => 'ตั๋วสด';

  @override
  String get legacyUi3367ca735f => 'การทําธุรกรรมสด';

  @override
  String get legacyUi892f6f322d => 'ผู้ใช้สดชื่น';

  @override
  String get legacyUidf50facb6a => 'รถยนต์สดชื่น';

  @override
  String get legacyUid42d9c1932 => 'การปรับปรุง Widget';

  @override
  String get legacyUia844fcf834 => 'ลงทะเบียน';

  @override
  String get legacyUi9aba73febb => 'บันทึก token ล่าสุด 10';

  @override
  String get legacyUic498221a5a => 'วันที่ลงทะเบียน';

  @override
  String get legacyUi20e264f6a1 => 'ติดต่อ Stop';

  @override
  String get legacyUi62d14389b3 => 'ประเภทเอกสาร Reload';

  @override
  String get legacyUia2653dac4a => 'ความคิดเห็น';

  @override
  String get legacyUie963907dac => 'นำออก';

  @override
  String get legacyUi0fcc6594fc => 'ลบการติดผูก';

  @override
  String get legacyUi48666118ca => 'ลบข้อมูลเมตาเดทรี่ส์';

  @override
  String get legacyUif96ba1e583 => 'ลบการกําหนดค่ายานพาหนะจากคนขับรถนี้';

  @override
  String get legacyUi0165f7088a => 'ใหม่';

  @override
  String get legacyUib219a06163 => 'รถยนต์ใหม่';

  @override
  String get legacyUi4913250b6c => 'การครอบคลุมประจําปีใหม่';

  @override
  String get legacyUif192fe3e94 => 'การปกคลุมประจําปีใหม่?';

  @override
  String get legacyUi1cce449350 => 'การปรับปรุงถึง 100 รถในเวลาเดียวกัน';

  @override
  String get legacyUi714c2b126f => 'การปรับปรุงถึง 100 รถในเวลาเดียวกัน';

  @override
  String get legacyUibb47b991fe => 'การร้องขอการต่ออายุ';

  @override
  String get legacyUiac2377c0dd => 'ความเร็วในการเล่น';

  @override
  String get legacyUi5cc45fda55 => 'คําตอบจะปรากฏที่นี่เมื่อการสนทนาเริ่มขึ้น';

  @override
  String get legacyUid7a41420c8 =>
      'คําตอบจะปรากฏที่นี่เมื่อการสนทนาตั๋วเริ่มขึ้น';

  @override
  String get legacyUi1f21d9edca => 'คําตอบที่ยาวเกินไป';

  @override
  String get legacyUi4c7c79f6a9 => 'ข้อความการตอบสนองเป็นสิ่งจําเป็น';

  @override
  String get legacyUic9e8dd4159 => 'คําตอบที่ส่งมาประสบความสําเร็จ';

  @override
  String get legacyUi5ce1bacd48 => 'คําตอบที่ส่ง';

  @override
  String get legacyUi49072e5767 => 'ตอบกลับ (ตัวเลือก)';

  @override
  String get legacyUi6e2c712363 => 'รายงานเรื่อง';

  @override
  String get legacyUi0ca4fce136 => 'ประเภทรายงาน';

  @override
  String get legacyUi4857497af3 => 'ขอการรีเซ็ตลิงก์ใหม่';

  @override
  String get legacyUida30a140cc => 'ต้องการรีไซเคิลยานพาหนะ';

  @override
  String get legacyUic26bf60fed => 'ใบสมัคร';

  @override
  String get legacyUi1d3cb8a962 => 'รหัสส่ง';

  @override
  String get legacyUi56553100b0 => 'ฟิลเตอร์รีเซ็ต';

  @override
  String get legacyUibb02ea158c => 'การรีเซ็ตลิงค์หรือโทเค็น';

  @override
  String get legacyUi3ddc852b26 => 'รีสอร์ท';

  @override
  String get legacyUi5c4bc97ee5 => 'รีเซ็ตรหัสผ่าน';

  @override
  String get legacyUi4f21821190 => 'ตอบ';

  @override
  String get legacyUi966ea65ee9 => 'คําตอบ Hex';

  @override
  String get legacyUi3585d7553d => 'ร้านอาหาร';

  @override
  String get legacyUiab6d02bfbb => 'จํากัด โดยผู้ดูแลระบบของคุณ';

  @override
  String get legacyUic7199d9e95 => 'การเก็บรักษา';

  @override
  String get legacyUi9393bfa8e2 => 'ระยะเวลาการเก็บรักษา';

  @override
  String get legacyUibf1c27deea => 'Retry Loading สกุลเงิน';

  @override
  String get legacyUi2e84dd3c7d => 'การลงทะเบียน Retry';

  @override
  String get legacyUic507a566fc => 'ความแม่นยําการเข้ารหัสทางภูมิศาสตร์แบบกลับ';

  @override
  String get legacyUi7148d08646 => 'ริปเปิล';

  @override
  String get legacyUic3f104d136 => 'บทบาท';

  @override
  String get legacyUib1b392607d => 'การวิ่ง';

  @override
  String get legacyUi26c35575bf => 'เซ็นเซอร์ Run';

  @override
  String get legacyUiba51f0a9fa => 'ดําเนินการค้นหาประวัติศาสตร์';

  @override
  String get legacyUia84c30c93c => 'ลําดับการทําความสะอาด';

  @override
  String get legacyUibd4e4bc9f2 => 'หมายเลข SIM';

  @override
  String get legacyUi135447fb8f => 'SIM เท่านั้น';

  @override
  String get legacyUi3454bbef7f => 'ผู้ให้บริการ SIM';

  @override
  String get legacyUi0366e95ddf => 'SIM ผู้ให้บริการ (ตัวเลือก)';

  @override
  String get legacyUi4636ab9e9a => 'SIM บัตรปรับปรุง';

  @override
  String get legacyUi12897d0b88 => 'SIM สถานะ';

  @override
  String get legacyUi1f4f5e7e3c => 'SMTP บัญชี Login';

  @override
  String get legacyUi7d08205aa6 => 'SMTP การตั้งค่าที่บันทึกไว้';

  @override
  String get legacyUia70c3bcf1d => 'San Francisco';

  @override
  String get legacyUi340bbc7875 => 'ดาวเทียม';

  @override
  String get legacyUidb95397447 => 'บันทึก .kml';

  @override
  String get legacyUifa2984b367 => 'บันทึกการเปลี่ยนแปลง';

  @override
  String get legacyUi78fe0922d6 => 'สะพาน บริษัท';

  @override
  String get legacyUic6606cd51c => 'บันทึก Config';

  @override
  String get legacyUi909bf3e807 => 'บันทึกโปรไฟล์';

  @override
  String get legacyUif2f3d66a79 => 'โรงเรียน';

  @override
  String get legacyUid09c8bca28 => 'ค้นหา SIM หมายเลข…';

  @override
  String get legacyUiabddbf1811 => 'ค้นหากิจกรรมบันทึก…';

  @override
  String get legacyUi9a99566535 => 'การค้นหากิจกรรม…';

  @override
  String get legacyUi1321daf435 => 'ค้นหาผู้ขับรถที่กําหนดไว้';

  @override
  String get legacyUie6ac2b6800 => 'ค้นหายานพาหนะที่ได้รับอนุญาต';

  @override
  String get legacyUi3a97577679 => 'ค้นหาผู้ขับรถที่มีอยู่';

  @override
  String get legacyUiacd1382ab4 => 'ค้นหายานพาหนะที่มีอยู่';

  @override
  String get legacyUi03ef7546a9 => 'ค้นหา by IMEI…';

  @override
  String get legacyUia8854d5f97 => 'ค้นหาโดยรหัส…';

  @override
  String get legacyUi411482b8e7 => 'ค้นหาตามวันที่กิจกรรมเครดิตยานพาหนะ…';

  @override
  String get legacyUi28abc0313d => 'ค้นหาตามชื่อ';

  @override
  String get legacyUi28f3d064ea => 'ค้นหาตามชื่อหรือหมวดหมู่';

  @override
  String get legacyUi4120e178da => 'ค้นหาตามชื่อหรือแผ่น…';

  @override
  String get legacyUibb6cfd804d => 'ค้นหาตามชื่อ อีเมล…';

  @override
  String get legacyUi1c1d641fe8 => 'ค้นหาโดยชื่อแผ่น IMEI หรือ VIN';

  @override
  String get legacyUife32b8f32a => 'ค้นหาโดย ชื่อ, plate, IMEI…';

  @override
  String get legacyUibdc6551409 => 'ค้นหาโดยชื่อ, plate, VIN, IMEI, SIM…';

  @override
  String get legacyUiba20cfd893 => 'ค้นหาโดยอ้างอิงหรือ admin…';

  @override
  String get legacyUi45b6baaad3 => 'ค้นหาบันทึกประจําวัน…';

  @override
  String get legacyUie43926680a => 'ค้นหาอุปกรณ์บันทึก';

  @override
  String get legacyUi26eb1d222b => 'เครื่องมือค้นหาประเภท…';

  @override
  String get legacyUi98110e65a0 => 'ค้นหา โลโก้โหลด';

  @override
  String get legacyUi48225af1f4 => 'ค้นหาบันทึก';

  @override
  String get legacyUi20f28ed35b => 'ชื่อค้นหา, IMEI, SIM, ชนิด';

  @override
  String get legacyUic60723c651 => 'ค้นหาชื่อแผ่นหรือ IMEI';

  @override
  String get legacyUi3dadc5cddf =>
      'ค้นหาชื่อผู้ใช้อีเมลโทรศัพท์มือถือยานพาหนะแพลตฟอร์ม…';

  @override
  String get legacyUi0417c5f97b => 'ค้นหาชื่อผู้ใช้อีเมลโทรศัพท์มือถือ…';

  @override
  String get legacyUi5196e5c8da => 'ค้นหาสถานที่หรือที่อยู่…';

  @override
  String get legacyUic3290fb221 => 'ค้นหาสถานที่…';

  @override
  String get legacyUi60c8ce351b => 'แผนการค้นหา สกุลเงิน ระยะเวลา ราคา…';

  @override
  String get legacyUie5483c71e7 => 'ผู้ให้บริการค้นหา…';

  @override
  String get legacyUi98e27d7b41 =>
      'ค้นหาผู้ให้บริการ, ผู้จัดจําหน่าย, ผู้ค้าปลีก…';

  @override
  String get legacyUidd77f6ecc1 =>
      'ค้นหา Reference, ผู้ให้บริการ, ผู้ใช้, รถยนต์';

  @override
  String get legacyUi0066a752cb => 'ค้นหาเส้นทางตามชื่อ';

  @override
  String get legacyUi502e6eaf2c => 'ค้นหา เซ็นเซอร์';

  @override
  String get legacyUi0cfffb61af => 'ค้นหา เซ็นเซอร์…';

  @override
  String get legacyUi233ad2b14f => 'ค้นหาหัวข้อหมายเลขสถานะ';

  @override
  String get legacyUid320d41a03 => 'ค้นหาตั๋ว';

  @override
  String get legacyUi65da39d5f0 => 'ค้นหาการทําธุรกรรม…';

  @override
  String get legacyUi25dfae4e3a => 'ค้นหา trips';

  @override
  String get legacyUida80ead473 => 'ค้นหาผู้ใช้ที่ไม่เชื่อมโยง…';

  @override
  String get legacyUie5b2404515 => 'ค้นหาผู้ใช้ยานพาหนะ…';

  @override
  String get legacyUi8cdc4c0930 => 'ค้นหา Users…';

  @override
  String get legacyUi2e4b72c10c => 'รถยนต์ค้นหา';

  @override
  String get legacyUi1bd54471c2 => 'ค้นหาเหตุการณ์ยานพาหนะ…';

  @override
  String get legacyUiba537c59ae =>
      'ค้นหายานพาหนะ, แผ่น, VIN, IMEI, SIM, ผู้ใช้…';

  @override
  String get legacyUi4a54a9e6db => 'รถค้นหา, แผ่น, VIN, IMEI, SIM…';

  @override
  String get legacyUi5780b5d6bf => 'ค้นหา ยานพาหนะ';

  @override
  String get legacyUi50efae1b5f => 'ค้นหายานพาหนะตามชื่อแผ่นแผน…';

  @override
  String get legacyUib09b43245d => 'ค้นหา ยานพาหนะ…';

  @override
  String get legacyUif54fbca187 => 'ค้นหา…';

  @override
  String get legacyUifaaee5e23e => 'เลือก SIM';

  @override
  String get legacyUi69cc521201 => 'เลือกประเทศ';

  @override
  String get legacyUi400a58f1cc => 'เลือกช่วงเพื่อโหลดประวัติ';

  @override
  String get legacyUie216b735f0 => 'เลือกผู้ใช้ก่อน';

  @override
  String get legacyUie965317576 => 'เลือกยานพาหนะก่อน';

  @override
  String get legacyUia72bd23c12 => 'เลือกยานพาหนะขอบเขตหยุดและช่วงเวลาวันที่';

  @override
  String get legacyUi29c9360313 => 'ผู้ดูแลระบบเลือก';

  @override
  String get legacyUi8a152d2c3f => 'เลือกยานพาหนะแบบย่อยสลายได้อย่างน้อยหนึ่ง';

  @override
  String get legacyUi5573da8514 => 'เลือก อย่างน้อย one ยานพาหนะ';

  @override
  String get legacyUi42303635fc => 'เลือก เมือง';

  @override
  String get legacyUi9915f6e5c2 => 'เลือกสี';

  @override
  String get legacyUia96ce92893 => 'เลือก Command Template';

  @override
  String get legacyUi59ee76bad1 => 'เลือก ประเทศ';

  @override
  String get legacyUi74c388ab91 => 'เลือกช่วงเวลาวันที่';

  @override
  String get legacyUi46bfa11b12 => 'เลือก ประเภทอุปกรณ์';

  @override
  String get legacyUidba2e6bd04 => 'เลือกประเภทเอกสาร';

  @override
  String get legacyUi386f8ba9d0 => 'เลือกผู้ใช้หลัก';

  @override
  String get legacyUic7a9e8ea6a => 'ผู้ให้บริการที่เลือก';

  @override
  String get legacyUib350802ae1 => 'เลือก รัฐ';

  @override
  String get legacyUi905d012288 => 'เลือก ประเภท';

  @override
  String get legacyUib8a1d9de7d => 'ผู้ใช้ที่เลือก';

  @override
  String get legacyUie574e3a29d => 'เลือกยานพาหนะที่มีสกุลเงินแผนเดียวกัน';

  @override
  String get legacyUi07f0f61db9 => 'ไฟล์ที่เลือกอยู่ว่างเปล่า';

  @override
  String get legacyUi9bc2575c39 => 'ส่ง';

  @override
  String get legacyUi0ad7c21624 => 'ส่งคําสั่ง';

  @override
  String get legacyUi9b48248439 => 'ส่งคําสั่งเพื่อดูประวัติศาสตร์';

  @override
  String get legacyUi724aa54b02 => 'ส่งคําสั่งไปยังรถ';

  @override
  String get legacyUic70a890d14 => 'ส่งข้อความ';

  @override
  String get legacyUia89d641794 => 'ส่งคําขอ';

  @override
  String get legacyUib8ec554332 => 'ส่งลิงก์รีเซ็ต';

  @override
  String get legacyUi1aba33d6c2 => 'ส่งทดสอบ';

  @override
  String get legacyUifc552c754d => 'ส่งอีเมลทดสอบ';

  @override
  String get legacyUi17b874d289 => 'ส่ง';

  @override
  String get legacyUi679e8f61b9 => 'ชื่อผู้ส่ง';

  @override
  String get legacyUi73dcba5635 => 'ประวัติของเซ็นเซอร์';

  @override
  String get legacyUia14460cfb3 => 'เซ็นเซอร์ประวัติ Range';

  @override
  String get legacyUia9bc44292f => 'การกระทําเซ็นเซอร์';

  @override
  String get legacyUi18d80b838f => 'เซ็นเซอร์ถอดออก';

  @override
  String get legacyUi711bf35988 => 'เซ็นเซอร์';

  @override
  String get legacyUi48380dd0e2 => 'เซนเซอร์ไม่สามารถใช้ได้';

  @override
  String get legacyUi35f49dcfbf => 'สัมผัส';

  @override
  String get legacyUi2d7bb03171 => 'คําสั่งที่ส่งและคําตอบอุปกรณ์จะปรากฏที่นี่';

  @override
  String get legacyUi1d5d1effa9 => 'เซิร์ฟเวอร์ URL';

  @override
  String get legacyUif85e6f1bdc => 'เซิร์ฟเวอร์ Uptime';

  @override
  String get legacyUi10802e852c => 'เซิร์ฟเวอร์ เวลา';

  @override
  String get legacyUi7ef53dd844 => 'ระยะเวลาการให้บริการต้องตามการลงทะเบียน';

  @override
  String get legacyUi2ad34ef4cf => 'แผนบริการ';

  @override
  String get legacyUi2bacd5f581 => 'บริการเริ่มต้น';

  @override
  String get legacyUiaa02a8d843 => 'ระยะเวลาของเครื่องยนต์';

  @override
  String get legacyUi837c0d47b5 => 'ตาราง ODOMETER';

  @override
  String get legacyUiaef97bb06a => 'การตั้งค่าที่บันทึกไว้';

  @override
  String get legacyUi96a0dc481b => 'การช้อปปิ้ง';

  @override
  String get legacyUi5e65ca08ed => 'ชื่อเรื่องสั้น';

  @override
  String get legacyUi4c742d5133 => 'แสดง Geofence';

  @override
  String get legacyUi5abbf34ba3 => 'แสดงประวัติศาสตร์';

  @override
  String get legacyUi8268618610 => 'แสดงการเคลื่อนไหวของปัสซั่มรอบ ๆ รถขับรถ';

  @override
  String get legacyUi25911d48e0 => 'แสดงเพิ่มเติม';

  @override
  String get legacyUi50b47f1483 => 'แสดงจุดของเครื่องหมายความสนใจ';

  @override
  String get legacyUib7f93469b9 => 'แสดง Route Trail';

  @override
  String get legacyUi510904927e =>
      'แสดงชื่อยานพาหนะอยู่ด้านข้างของไอคอนบนแผนที่';

  @override
  String get legacyUi6e61e47d5c =>
      'แสดงบนพื้นหลังสีเข้ม รองรับ PNG, JPG, SVG, WEBP สูงสุด 5 MB';

  @override
  String get legacyUi39e4052ecf =>
      'แสดงบนพื้นหลังสีอ่อน รองรับ PNG, JPG, SVG, WEBP สูงสุด 5 MB';

  @override
  String get legacyUi894bc414e6 => 'หมายเลข';

  @override
  String get legacyUi69c2037890 => 'สปริง End';

  @override
  String get legacyUia8522e4c9d => 'เริ่มต้นเรือ';

  @override
  String get legacyUi33dcec9ce4 => 'อัตราการช้า';

  @override
  String get legacyUicf606d0913 => 'อัตราการเคลื่อนไหว';

  @override
  String get legacyUi339c1ea94b => 'ลิงค์ทางสังคม';

  @override
  String get legacyUi3db7211438 => 'สีดํา SIM บัตร';

  @override
  String get legacyUi66758a74bc => 'ผู้ดูแลระบบสีดํา';

  @override
  String get legacyUi3655295cb4 => 'อุปกรณ์สีดํา';

  @override
  String get legacyUi3a21e72182 => 'คนขับรถสีดํา';

  @override
  String get legacyUi1e891a0102 => 'ทีมสีดํา';

  @override
  String get legacyUi6d1ba980e8 => 'ผู้ใช้สีดํา';

  @override
  String get legacyUi2512bda9e7 => 'รถยนต์สีดํา';

  @override
  String get legacyUi6da13addb0 => 'แหล่งที่มา';

  @override
  String get legacyUi6ace449732 => 'ภาคใต้';

  @override
  String get legacyUi2d2cb022bc => 'ความเร็ว';

  @override
  String get legacyUi8a14aeec13 => 'ความเร็ว Multiplier';

  @override
  String get legacyUid6a0aaa660 => 'ความเร็วการเปลี่ยนแปลง';

  @override
  String get legacyUi09a7707087 => 'เริ่มต้นด้วยตนเอง';

  @override
  String get legacyUi7e244fee11 => 'เวลาเริ่มต้นควรเป็นก่อนเวลาสิ้นสุด';

  @override
  String get legacyUia725020675 => 'รัฐ';

  @override
  String get legacyUi4e5c9805af => 'รัฐ (optional)';

  @override
  String get legacyUic01247416e => 'จำเป็นต้องระบุ รัฐ';

  @override
  String get legacyUiedde30a0b6 => 'สถานะ ';

  @override
  String get legacyUia0539c7e7a =>
      'การกระจายสถานะไม่สามารถใช้ได้สําหรับช่วงนี้';

  @override
  String get legacyUie4fe064446 => 'ปิดนาที';

  @override
  String get legacyUif32715a2f1 => 'ป้ายหยุด';

  @override
  String get legacyUi5ca845e914 => 'ถนนอาคารพื้นที่…';

  @override
  String get legacyUi4d08ec5874 => 'สิทธิ์';

  @override
  String get legacyUi8de713bd12 => 'ผู้ใช้ภายใต้';

  @override
  String get legacyUi97a0373212 => 'ผู้ใช้ที่สร้างขึ้น';

  @override
  String get legacyUi5cae4f427b => 'ภายใต้ผู้ใช้ถูกลบ';

  @override
  String get legacyUi2cc74ff5c3 => 'ชื่อผู้ใช้';

  @override
  String get legacyUie44d50f72d => 'ผู้ใช้ที่อัปเดต';

  @override
  String get legacyUibd3159ff21 => 'วัตถุที่จําเป็น';

  @override
  String get legacyUi6844979e4f =>
      'หลักสูตรต้องมีอย่างน้อยหนึ่งตัวอักษรหรือหมายเลข';

  @override
  String get legacyUid6981f7476 => 'หมายเลขรุ่น';

  @override
  String get legacyUia547aab586 => 'ลงทะเบียนเพื่อรับอีเมลอัปเดต';

  @override
  String get legacyUid7932a2917 => 'สำเร็จ';

  @override
  String get legacyUib879505819 => 'สนับสนุนตั๋ว';

  @override
  String get legacyUi848eed0fbd => 'ช่วงเวลา';

  @override
  String get legacyUi8c7e01ee22 => 'Tags (comma separated)';

  @override
  String get legacyUi1df356a49e =>
      'คลิกที่แผนที่หรือป้อนการตั้งค่าเพื่อวาง POI';

  @override
  String get legacyUi61ad50a9b9 => 'เป้าหมาย';

  @override
  String get legacyUi78560d88ef => 'ทีมเปิดใช้งาน';

  @override
  String get legacyUid8f82f6030 => 'กิจกรรมทีม';

  @override
  String get legacyUi8aef227384 => 'ทีมปิดการใช้งาน';

  @override
  String get legacyUi72df525608 => 'สมาชิกทีมสร้าง';

  @override
  String get legacyUi07fed9d9b3 => 'สมาชิกทีมอัปเดต';

  @override
  String get legacyUi0194c31b6d => 'การอนุญาตทีมอัปเดต';

  @override
  String get legacyUi6730423d83 => 'รายละเอียด Telemetry';

  @override
  String get legacyUieef4095d19 => 'โลโก้โทรเมตริก';

  @override
  String get legacyUif8d42e6122 => 'ระยะเวลาการโทรเมตริก';

  @override
  String get legacyUi3ec1ae061c => 'โบสถ์';

  @override
  String get legacyUi7200f86ae5 => 'การทดสอบ Mobile Push';

  @override
  String get legacyUi8b9bbdf230 => 'การทดสอบ Push';

  @override
  String get legacyUi8135cd8fa3 =>
      'ลูกค้าสามารถสร้างคําขอใหม่ได้ ไม่มีการขยายบริการรถ';

  @override
  String get legacyUidc46c2859b => 'การเชื่อมโยงจะหมดอายุโดยอัตโนมัติ';

  @override
  String get legacyUic77eaa41ef => 'ผู้ดูแลระบบนี้จัดการองค์กรภายใน OpenVTS';

  @override
  String get legacyUi461197e42e => 'ผู้ใช้นี้เป็นสมาชิกขององค์กรที่ OpenVTS';

  @override
  String get legacyUia491398fbb => 'คําตอบการดูรวมไม่รวมจุดกราฟ';

  @override
  String get legacyUi214cddfadb => 'คําตอบโดยรวมไม่รวมยานพาหนะล่าสุด';

  @override
  String get legacyUi9e4a7b1c4c =>
      'แคตตาล็อกอนุญาตไม่สามารถใช้ได้ การแก้ไขเป็นคนไม่สามารถทํางานได้';

  @override
  String get legacyUiac4a475bbb =>
      'เซิร์ฟเวอร์กลับแคตตาล็อกอนุญาตที่ไม่สนับสนุน การแก้ไขเป็นคนไม่สามารถทํางานได้';

  @override
  String get legacyUi8895c1d4b6 =>
      'การอัปโหลดเสร็จสิ้น แต่ภาพโปรไฟล์ใหม่ไม่ได้กลับจากเซิร์ฟเวอร์';

  @override
  String get legacyUidbc2f6bd85 => 'ไม่มีแถลงเตือนในขณะนี้';

  @override
  String get legacyUi9b519b14b9 => 'ไม่มีเหตุการณ์ในวันนี้';

  @override
  String get legacyUi354cfe028c =>
      'การเปลี่ยนแปลงเหล่านี้ให้การเข้าถึงทั่วโลกหรือลบ แอปพลิเคชันเหล่านี้สําหรับสมาชิกทีมนี้';

  @override
  String get legacyUi0f6cc3a89c => 'เดือนนี้';

  @override
  String get legacyUi77528c94d9 => 'ปีนี้';

  @override
  String get legacyUi951f495b34 => 'การกระทํานี้ไม่สามารถถอนได้';

  @override
  String get legacyUi9b646010b8 => 'ไม่อนุญาตให้ใช้ประเภทไฟล์นี้';

  @override
  String get legacyUi1b4785331d => 'เดือนนี้';

  @override
  String get legacyUi0e606e3993 => 'แดชบอร์ดที่บันทึกไว้นี้ไม่มีวิดเจ็ต';

  @override
  String get legacyUi1e191e95f4 => 'ตั๋วนี้ปิด';

  @override
  String get legacyUi8866cb1e0a =>
      'นี้ใช้เครดิตบัญชีหนึ่งครั้งเมื่อยานพาหนะมีสิทธิ์';

  @override
  String get legacyUi7b72883e07 => 'สัปดาห์นี้';

  @override
  String get legacyUi261bd2f51b => 'การพูดคุยตั๋ว';

  @override
  String get legacyUie1b858991f => 'ตั๋วที่สร้างขึ้น';

  @override
  String get legacyUi61322c9a86 => 'รายละเอียดตั๋ว';

  @override
  String get legacyUif1e8e34245 => 'รายละเอียดตั๋วไม่สามารถใช้ได้';

  @override
  String get legacyUiaa27494c39 => 'การปรับปรุงสถานะตั๋ว';

  @override
  String get legacyUiedcd363083 => 'อัตราการออก';

  @override
  String get legacyUi768e0c1c69 => 'ชื่อเรื่อง';

  @override
  String get legacyUie39bf0152d => 'วันนี้ระยะทาง';

  @override
  String get legacyUif43482f042 => 'วันนี้ Eng ชั่วโมง';

  @override
  String get legacyUi7adacb5405 => 'สถิติ Toggle';

  @override
  String get legacyUi6d91e0bb03 => 'ความอดทน';

  @override
  String get legacyUid1bbcb6c01 => 'ความอดทน (เมตร)';

  @override
  String get legacyUi63cfb27f40 => 'ลูกค้าชั้นนํา';

  @override
  String get legacyUibc6debbc28 => 'คุณสมบัติการทํางานสูงสุด';

  @override
  String get legacyUib25928c699 => 'รวม';

  @override
  String get legacyUia672e7faed => 'เกรดเต็ม ชั่วโมง';

  @override
  String get legacyUie9511a6560 => 'รับรางวัลทั้งหมด';

  @override
  String get legacyUia028fce203 => 'ผู้ใช้ทั้งหมด';

  @override
  String get legacyUi5bcce6c936 => 'ทั้งหมด ยานพาหนะ';

  @override
  String get legacyUi7b777b27e0 => 'เวลาเครื่องยนต์ทั้งหมด';

  @override
  String get legacyUi8578188376 => 'โลโก้ทั้งหมด';

  @override
  String get legacyUi0538b10824 => 'การติดตามลิงค์ QR';

  @override
  String get legacyUi070fb0b6ea => 'ติดตามลิงก์ถูกลบ';

  @override
  String get legacyUief1f899cb2 => 'รายละเอียดการทําธุรกรรม';

  @override
  String get legacyUi06d8ffe653 => 'ID การทําธุรกรรม';

  @override
  String get legacyUi105b1510d9 => 'กิจกรรมการทําธุรกรรมจะปรากฏที่นี่เมื่อมี';

  @override
  String get legacyUid016e453e5 => 'รายละเอียดการทําธุรกรรม';

  @override
  String get legacyUiab39260fea => 'การเปลี่ยนแปลง';

  @override
  String get legacyUic10d76c9a4 => 'การขนส่ง';

  @override
  String get legacyUie82c27ca1d => 'Trip อบแร่';

  @override
  String get legacyUi4a9e77914e => 'ลองใช้ชื่อหรือแผ่นที่แตกต่างกัน';

  @override
  String get legacyUi4e653834fa => 'ลองค้นหาหรือกรองที่แตกต่างกัน';

  @override
  String get legacyUi39d6420eaa => 'ลองคําค้นหาที่แตกต่างกัน';

  @override
  String get legacyUi0ba628a33e => 'ลองใช้คําค้นหาที่แตกต่างกัน';

  @override
  String get legacyUi10239b38b5 => 'ลองปรับตัวกรองปัจจุบันหรือคําถามค้นหา';

  @override
  String get legacyUi2253479cff => 'ลองปรับตัวกรองของคุณ';

  @override
  String get legacyUie3f4c649b5 => 'ลองชื่อหรือหมายเลขแผ่นอื่น ๆ';

  @override
  String get legacyUi10f570e880 => 'ลองเปลี่ยนตัวกรองหรือคําถามค้นหา';

  @override
  String get legacyUif28432df1f => 'ลองเปลี่ยนตัวกรอง';

  @override
  String get legacyUi3c86b09439 => 'ลองเปลี่ยนการค้นหาหรือตัวกรอง';

  @override
  String get legacyUi0ba0bd18bf => 'ลองลบตัวกรองการค้นหาหรือสถานะ';

  @override
  String get legacyUi7a2fe508f6 =>
      'ลองทําความเย็น หากยังคงอยู่แล้วบัญชีของคุณอาจไม่มีตัวเลือกการแจ้งเตือน';

  @override
  String get legacyUia0b470cb00 => 'Twitter / X';

  @override
  String get legacyUi8981df4d6a => 'Twitter/X';

  @override
  String get legacyUi3deb745651 => 'ประเภท';

  @override
  String get legacyUie298b0ec36 => 'ประเภท ';

  @override
  String get legacyUi4b3072dd4e => 'ประเภทคําสั่ง Payload';

  @override
  String get legacyUi5712bb4ea1 => 'ประเภทการทําด้วยตนเอง';

  @override
  String get legacyUi968be8d576 => 'ไม่สามารถเปลี่ยนรหัสผ่านได้';

  @override
  String get legacyUi1da33a6b30 => 'ไม่สามารถโหลดเมือง';

  @override
  String get legacyUia4c5468d38 => 'ไม่สามารถโหลดรายละเอียดของ บริษัท';

  @override
  String get legacyUicbae41853b => 'ไม่สามารถโหลดตัวเลือกรูปแบบ';

  @override
  String get legacyUid06763ac1a => 'ไม่สามารถโหลดรัฐ';

  @override
  String get legacyUia471ebf750 => 'ไม่สามารถโหลดผู้ใช้';

  @override
  String get legacyUibf0bc28bdb => 'ไม่สามารถโหลดยานพาหนะได้';

  @override
  String get legacyUid73d7a7c96 => 'ไม่สามารถ เปิด ไฟล์.';

  @override
  String get legacyUi8ace6e9280 => 'ไม่สามารถเปิดเครื่องมือ Picker รูปภาพได้';

  @override
  String get legacyUidcbaa0588e =>
      'ไม่สามารถเปิดการนําทางสําหรับยานพาหนะนี้ได้';

  @override
  String get legacyUi14fdbab84b => 'ไม่สามารถเปิดการเชื่อมต่อนี้ได้';

  @override
  String get legacyUia457295e9f => 'ไม่สามารถอ่านภาพที่เลือกได้';

  @override
  String get legacyUi9e97e5bfed => 'ไม่สามารถปรับปรุงผู้ใช้ได้';

  @override
  String get legacyUi800f200671 => 'ไม่สามารถปรับปรุงสถานะได้';

  @override
  String get legacyUice1c9c972b => 'ไม่สามารถปรับปรุงสถานะสมาชิกในทีมได้';

  @override
  String get legacyUib5f12c7d4f => 'ไม่สามารถปรับปรุงสมาชิกในทีมได้';

  @override
  String get legacyUia046b8ac56 => 'ไม่สามารถปรับปรุงเซิร์ฟเวอร์ URL ได้';

  @override
  String get legacyUi896bfd3a9a => 'ไม่ได้กําหนด';

  @override
  String get legacyUi7be6acc7f8 => 'ผู้ใช้ที่ไม่ระบุไว้';

  @override
  String get legacyUi05027a8753 => 'ผู้ใช้ที่ไม่ระบุ';

  @override
  String get legacyUi2d5a96092e => 'รถยนต์ที่ไม่ได้รับอนุญาต';

  @override
  String get legacyUi39fc721248 => 'เลิกทำ';

  @override
  String get legacyUice77c2f42c => 'รหัสเฉพาะ';

  @override
  String get legacyUif6b935ab33 => 'หน่วยงาน';

  @override
  String get legacyUi07b032b56f => 'ไม่อ่าน';

  @override
  String get legacyUi100cb4d890 => 'ประเภทไฟล์ที่ไม่ได้รับการสนับสนุน';

  @override
  String get legacyUicb9925a338 =>
      'รูปแบบที่ไม่สนับสนุน ใช้ PNG, JPG, JPEG หรือ WEBP';

  @override
  String get legacyUi99974d3476 => 'Widget ไม่สนับสนุน';

  @override
  String get legacyUieb27a190c0 => 'ไม่ตรวจสอบ';

  @override
  String get legacyUi61dcf34e70 => 'อัปเดต รหัสผ่าน';

  @override
  String get legacyUieae1f5caf5 => 'การปรับปรุงสถานะ';

  @override
  String get legacyUif2f8570ddd => 'อัปเดตแล้ว';

  @override
  String get legacyUi22714274a4 => 'อัปเดตที่';

  @override
  String get legacyUi8bdf057f91 => 'อัปโหลด';

  @override
  String get legacyUi9e2628eec4 => 'อัปโหลด เอกสาร';

  @override
  String get legacyUidcad7d982a => 'อัปโหลดเอกสารเพื่อเริ่มต้น';

  @override
  String get legacyUi73183a7050 => 'อัปโหลด เอกสาร';

  @override
  String get legacyUid714896782 => 'อัปโหลดเอกสารสําหรับยานพาหนะนี้';

  @override
  String get legacyUi4b87ccd949 =>
      'อัปโหลดไฟล์ไดรเวอร์เช่นใบอนุญาตหรือหลักฐานบุคลิกภาพ';

  @override
  String get legacyUi6aafa80cab => 'อัปไทม์';

  @override
  String get legacyUif1f71137de => 'ใช้รหัสผ่านที่แข็งแกร่งและเป็นเอกลักษณ์';

  @override
  String get legacyUid81b6af542 => 'ใช้ทั้งหมด';

  @override
  String get legacyUi5895bc72eb =>
      'ใช้สําหรับค่าเริ่มต้นในภูมิภาคเช่นสกุลเงินโซนเวลาและเส้นทาง';

  @override
  String get legacyUi81c9245d46 => 'ผู้ใช้ตั๋ว';

  @override
  String get legacyUi81939432dd => 'การกระทําของผู้ใช้';

  @override
  String get legacyUi0abfc13cb8 => 'ผู้ใช้ที่กําหนด';

  @override
  String get legacyUi6188702f9e => 'ผู้ใช้ที่สร้างและเลือก';

  @override
  String get legacyUi0ba72d0bce => 'ผู้ใช้ถูกลบ';

  @override
  String get legacyUi8fd72dd6f9 => 'ผู้ใช้ต้อง';

  @override
  String get legacyUi5ed13310cc => 'ผู้ใช้ต้อง';

  @override
  String get legacyUib0b238b57a => 'การปรับปรุงสิทธิ์ผู้ใช้';

  @override
  String get legacyUia42cd2f9d5 => 'ผู้ใช้ที่ไม่ระบุ';

  @override
  String get legacyUi2355aced23 => 'ผู้ใช้อัปเดต';

  @override
  String get legacyUi84c29015de => 'ชื่อผู้ใช้';

  @override
  String get legacyUib1974b83bc => 'ชื่อผู้ใช้ (ตัวเลือก)';

  @override
  String get legacyUi2c7ab350b3 => 'อีเมลหรือชื่อผู้ใช้';

  @override
  String get legacyUi73dbef356e => 'VIN (ตัวเลือก)';

  @override
  String get legacyUi39852971ee => 'VIN หมายเลข';

  @override
  String get legacyUia4aefa35c3 => 'ถูกต้อง';

  @override
  String get legacyUi8dce170de2 => 'ค่า';

  @override
  String get legacyUi7bac966778 => 'รถยนต์ / แผน';

  @override
  String get legacyUi43188a5960 => 'รถยนต์เหตุการณ์รายละเอียด';

  @override
  String get legacyUi2d80c33ed3 => 'รถยนต์เหตุการณ์';

  @override
  String get legacyUi4d461104bf => 'รถบรรทุกหมดอายุ';

  @override
  String get legacyUi9e47ccbff4 => 'รถ IMEI เป็นสิ่งจําเป็นในการโหลดเหตุการณ์';

  @override
  String get legacyUi2b51e72835 => 'รถยนต์ IMEI ต้องการที่จะโหลดเซ็นเซอร์';

  @override
  String get legacyUief04c2235a =>
      'รถยนต์ IMEI ต้องการที่จะโหลดบันทึกโทรเมตริก';

  @override
  String get legacyUi62dc158d0e => 'หมายเลขยานพาหนะ';

  @override
  String get legacyUicb4e4154e4 => 'รถยนต์เป้าหมาย';

  @override
  String get legacyUi92dc53a1bc => 'ยานพาหนะ ชื่อ';

  @override
  String get legacyUi441399c250 => 'การเลือกยานพาหนะ';

  @override
  String get legacyUi2d6ca00998 => 'ประเภทยานพาหนะ';

  @override
  String get legacyUi5c931770ef => 'การกระทํายานพาหนะ';

  @override
  String get legacyUi6ac26355c9 =>
      'การทํางานของยานพาหนะและบันทึกระบบจะปรากฏที่นี่';

  @override
  String get legacyUi4e4942337f => 'รถยนต์และแผน';

  @override
  String get legacyUi6ec60a25f7 => 'รถยนต์ที่กําหนดเอง';

  @override
  String get legacyUia31471cef9 =>
      'การกําหนดค่ายานพาหนะหรือการปรับปรุงยานพาหนะจะปรากฏที่นี่';

  @override
  String get legacyUib7975a2537 => 'ยานพาหนะ ลบแล้ว.';

  @override
  String get legacyUiff47117f38 => 'รายละเอียดรถ';

  @override
  String get legacyUia1fbfba50c => 'รายละเอียดยานพาหนะไม่สามารถใช้ได้';

  @override
  String get legacyUi79c500fa20 => 'ยานพาหนะเหตุการณ์วันที่ช่วง';

  @override
  String get legacyUie981db4fa0 => 'กิจกรรมยานพาหนะจะปรากฏที่นี่';

  @override
  String get legacyUi7eefc642f4 => 'กลุ่มยานพาหนะ';

  @override
  String get legacyUi5cd0230ee5 => 'ID รถยนต์ที่หายไป';

  @override
  String get legacyUi39ea43c097 => 'หมายเลขประจําตัวยานพาหนะ';

  @override
  String get legacyUida83429197 => 'ยานพาหนะ ชื่อ';

  @override
  String get legacyUi750a5503ac => 'ตําแหน่งยานพาหนะ';

  @override
  String get legacyUi40a1e7dd80 => 'ใบรับรองยานพาหนะไม่สามารถใช้ได้';

  @override
  String get legacyUi686853d97d => 'การชําระเงินการต่ออายุยานพาหนะที่ส่ง';

  @override
  String get legacyUie1071916e2 => 'การรีไซเคิลยานพาหนะที่บันทึกไว้';

  @override
  String get legacyUibf31403ac2 => 'ระดับยานพาหนะ';

  @override
  String get legacyUi3c760a5151 => 'บริการรถ';

  @override
  String get legacyUi9aafada9ec =>
      'การตรวจสอบบริการรถไม่สามารถใช้ได้ รีโหลดก่อนการแก้ไข';

  @override
  String get legacyUia0d9ad9324 => 'บริการรถปรับปรุง';

  @override
  String get legacyUi97d4120359 => 'บริการยานพาหนะ';

  @override
  String get legacyUif9709ba7c4 =>
      'การอัปเดต Telemetry ของยานพาหนะอัตโนมัติ การเสร็จสมบูรณ์แบบด้วยตนเองสามารถใช้ได้สําหรับสถานีหยุดปัจจุบันเท่านั้น';

  @override
  String get legacyUi9644381920 => 'ประเภทยานพาหนะ';

  @override
  String get legacyUi8b26242493 => 'กรองประเภทยานพาหนะ';

  @override
  String get legacyUi2a37343d0a => 'รถยนต์ที่ไม่ได้รับอนุญาต';

  @override
  String get legacyUif28657d034 => 'รถยนต์ไม่สามารถใช้ได้';

  @override
  String get legacyUi917981e400 => 'รถยนต์อัปเดต';

  @override
  String get legacyUi02236966b5 => 'รถยนต์ที่ได้รับผลกระทบ';

  @override
  String get legacyUi776abb6631 => 'ยานพาหนะ assigned';

  @override
  String get legacyUi433457e28d => 'รถยนต์ไม่สามารถโหลดได้';

  @override
  String get legacyUi03128bed90 => 'การตรวจสอบ';

  @override
  String get legacyUiaed3b8c6a7 => 'ตรวจสอบ';

  @override
  String get legacyUidda6ac27b9 => 'ตรวจสอบ';

  @override
  String get legacyUi69bd4ef9fb => 'ดู';

  @override
  String get legacyUi5b9306d29c => 'ดูการชําระเงิน';

  @override
  String get legacyUie3c9374cd6 => 'ดูทั้งหมด Trips';

  @override
  String get legacyUib1614cb4e6 => 'ดู / ดาวน์โหลด';

  @override
  String get legacyUi1b6cc58781 => 'การละเมิดโดยความรุนแรง';

  @override
  String get legacyUi1fe59390ac => 'แสดง';

  @override
  String get legacyUi4fc5a421da => 'ดูที่ Admin';

  @override
  String get legacyUi1448afee1d => 'ดูได้สําหรับคนขับรถ';

  @override
  String get legacyUib60862f485 => 'กระเป๋าสตางค์';

  @override
  String get legacyUic4fe2a7498 => 'เว็บไซต์ Push';

  @override
  String get legacyUi2e8a57cc5c => 'เว็บไซต์';

  @override
  String get legacyUib32233ad82 => 'เว็บไซต์ URL';

  @override
  String get legacyUica976c5dc6 => 'การเปรียบเทียบรายสัปดาห์';

  @override
  String get legacyUidd322f2dc7 => 'สหรัฐอเมริกา';

  @override
  String get legacyUib336fc5587 => 'WhatsApp';

  @override
  String get legacyUi16ec75e229 => 'ผู้รับที่เห็นในกล่องเข้า';

  @override
  String get legacyUi682d44be54 => 'ด้วยอุปกรณ์';

  @override
  String get legacyUi0a58e1d0a2 => 'เขียนคําตอบ';

  @override
  String get legacyUi126cd2cd36 => 'เขียนคําตอบ…';

  @override
  String get legacyUib58c0082b4 => 'คุณทั้งหมดถูกจับ';

  @override
  String get legacyUi558865a16f => 'วิดีโอ';

  @override
  String get legacyUid3639ca4df => 'บัญชีของคุณไม่ได้รับอนุญาตให้ดูส่วนนี้';

  @override
  String get legacyUice100fe123 =>
      'การเปลี่ยนแปลงของคุณจะหายไป การกระทํานี้ไม่สามารถถอนได้';

  @override
  String get legacyUi9b3cbed5c4 => 'ซูม';

  @override
  String get legacyUi4fc05f2763 => 'Zoom ใน';

  @override
  String get legacyUia4ae4b24a1 => 'Zoom ออก';

  @override
  String get legacyUib6958e3c52 => 'apikey หรือชื่อผู้ใช้';

  @override
  String get legacyUib5f203a910 => 'ชิ้นส่วน';

  @override
  String get legacyUif05135d639 => 'การประกันภัย, อนุญาต';

  @override
  String get legacyUid127ec8ef2 => 'jane@company.com';

  @override
  String get legacyUi216fb6179a => 'km/h, C, V';

  @override
  String get legacyUi7252f9e8d5 => '7 วันที่ผ่านมา';

  @override
  String get legacyUibbdead93fb => 'ใบอนุญาต, การระบุตัวตน, ใบอนุญาต';

  @override
  String get legacyUid7cb0327fd => 'ใบอนุญาต, การประกัน';

  @override
  String get legacyUica62660225 => 'noreply@example.com';

  @override
  String get legacyUid043e53c7d => 'ใบสมัคร';

  @override
  String get legacyUi11c8ce1244 => 'recipient@example.com';

  @override
  String get legacyUi4b329f8934 => 'ความเร็ว, ปั๊ม';

  @override
  String get legacyUi65e012062c => 'support@example.com';

  @override
  String get legacyUi0bd41b4761 => 'เดือนนี้';

  @override
  String get legacyUie92d4d638a => 'แปรง / mo';

  @override
  String get legacyUia126722ec0 => 'ต้องการความสนใจ';

  @override
  String get legacyUi51eab2420d => 'การกระทํา Dispatcher';

  @override
  String get legacyUi8bdea32153 => 'ไม่มีการดําเนินงาน';

  @override
  String get legacyUi05e3a866c3 =>
      'การวางแผนถูกบันทึกไว้ แต่ไม่สามารถสร้างการเดินทางบางอย่างได้';

  @override
  String get legacyUi2924d70976 => 'วันที่เฉพาะ';

  @override
  String get legacyUi63f39eeeb7 => 'เวลาที่กําหนด';

  @override
  String get legacyUi6930391c64 => 'ช่วงเวลาล็อค';

  @override
  String get legacyUi601d153162 => 'หลายวัน';

  @override
  String get legacyUif61eadaf15 => 'กำลังดำเนินการ';

  @override
  String get legacyUia1bf92eff4 => 'ปิดการลงทะเบียน';

  @override
  String get legacyUic7dfb6f1d9 => 'ปิด';

  @override
  String get legacyUi90303d8df2 => 'หมดอายุ';

  @override
  String get legacyUi59f1111618 => 'การเดินทาง';

  @override
  String get legacyUi2b613fb829 => 'ไม่มีการรับรอง';

  @override
  String get legacyUib564001a58 => 'ลืม';

  @override
  String get legacyUi736d1eee8e => 'รถยนต์ไม่ใช้งาน';

  @override
  String get legacyUif4330844fd => 'ใบอนุญาตรถถูกบล็อก';

  @override
  String get legacyUiabf81c35d4 => 'รถขับขี่ที่จําเป็น';

  @override
  String get legacyUi2c9c1f7914 => 'ไม่สามารถใช้ได้';

  @override
  String get legacyUi8e9f1d6e54 => 'ไม่ได้เริ่มต้น';

  @override
  String get legacyUi4310ed540c => 'ระยํา';

  @override
  String get legacyUiaccac60339 => 'ไดรเวอร์ข้อยกเว้น';

  @override
  String get legacyUi6b535fa681 => 'ไม่มี เทเลเมทรี';

  @override
  String get legacyUi38a9e21ed9 => 'การยกเว้นทาง';

  @override
  String get legacyUi1f5a1abf2f => 'เต็มรูปแบบ';

  @override
  String get legacyUi5a436b7939 => 'เพิ่มความคิดเห็น';

  @override
  String get legacyUi65c821a596 => 'สด';

  @override
  String get legacyUi189cc40c22 => 'เติม';

  @override
  String get legacyUi41c8e43d9e => 'GPS รถยนต์';

  @override
  String get legacyUic1220e845b => 'ผู้จัดการเรือ';

  @override
  String get legacyUi601f5ff70b => 'ระบบอัตโนมัติ';

  @override
  String get legacyUi8b57ec8c92 => 'การรับรองที่สร้างขึ้น';

  @override
  String get legacyUi368e5b125f => 'การรับรองที่ยอมรับ';

  @override
  String get legacyUid00c8926f5 => 'รถจักรยานยนต์ Trip เริ่มต้น';

  @override
  String get legacyUic4b75c3924 => 'Trip รถเสร็จสิ้น';

  @override
  String get legacyUif98c835c4f => 'Trip Driver ปิดการใช้งาน';

  @override
  String get legacyUi4bb573b356 => 'ปิดรถมาถึง';

  @override
  String get legacyUi52cd528ad4 => 'ปิดรถยนต์เสร็จสิ้น';

  @override
  String get legacyUicf338ebe5c => 'หยุดขับขี่เสร็จสิ้น';

  @override
  String get legacyUi7ef2940c95 => 'การขัดแย้งทางเดินเริ่มต้น';

  @override
  String get legacyUi55d93aed45 => 'เส้นทาง deviation ทําความสะอาด';

  @override
  String get legacyUi654c568718 => 'ไม่มีการเริ่มต้น Telemetry';

  @override
  String get legacyUi66676d64b0 => 'ไม่มีการทําความสะอาด Telemetry';

  @override
  String get legacyUi2a398797b5 => 'การเริ่มต้นความเร็วสูง';

  @override
  String get legacyUif7d315eb62 => 'ความเร็วสูง Cleared';

  @override
  String get legacyUia22d66c857 => 'มา';

  @override
  String get legacyUi5a000ad7bd => 'สกิป';

  @override
  String get legacyUi4028c0c8b4 => 'ไม่สามารถใช้ได้';

  @override
  String get legacyUi5f174de1cc => 'สัญญาณ';

  @override
  String get legacyUi4e91ee6122 => 'บัญชีชิม';

  @override
  String get legacyUi4dda6a4505 => 'ทริปส์ทั้งหมด';

  @override
  String get legacyUi523baab918 => 'การประชุม';

  @override
  String get legacyUicc6e7b6a29 => 'การล่าช้า';

  @override
  String get legacyUie9fab1cf3a => 'ในเวลาเสร็จสิ้น Trips';

  @override
  String get legacyUibbb47a7157 => 'ในเวลา อัตราส่วน';

  @override
  String get legacyUi944b223791 => 'ระยะทาง กิโลเมตร';

  @override
  String get legacyUi7c9352eed6 =>
      'ข้อความสั้นจะถูกส่งโดยใช้ SMTP config ที่ปัจจุบัน';

  @override
  String get legacyUid173234df0 =>
      'ACC หมายถึง Wire / ACC Motion หมายถึง motion fallback';

  @override
  String get legacyUi598ed2889b => 'การอนุญาตการเข้าถึง';

  @override
  String get legacyUi9a6d95b0c5 => 'บัญชีที่ใช้งาน';

  @override
  String get legacyUi8d00c06a55 =>
      'การทํางาน, กิจกรรมยานพาหนะและบันทึกการตรวจจับระยะไกล';

  @override
  String get legacyUi61cc55aa04 => 'เพิ่ม';

  @override
  String get legacyUiee01d7c402 => 'เพิ่มผู้ดูแลระบบใหม่';

  @override
  String get legacyUib9b1e23f27 => 'เพิ่มผู้ใช้ใหม่';

  @override
  String get legacyUif2f8674f8a => 'เพิ่มรถใหม่';

  @override
  String get legacyUi23a75918ab => 'การ adoption & การเจริญเติบโต';

  @override
  String get legacyUi80643ec204 => 'การทําความสะอาดขั้นสูง';

  @override
  String get legacyUicf963e5241 => 'ตัวกรองขั้นสูง';

  @override
  String get legacyUi3aea7b29d9 =>
      'คุณสมบัติการรายงานขั้นสูงไม่สามารถใช้ได้ในเดโมสาธารณะ เข้าสู่ระบบด้วยบัญชี OpenVTS เพื่อเรียกใช้หน้าแสดงและส่งออกรายงานเรือ';

  @override
  String get legacyUi056677c12f => 'การเตือนความรุนแรง';

  @override
  String get legacyUif89ae580e8 => 'ผู้เล่นทั้งหมด';

  @override
  String get legacyUiaeae2d71be => 'การเตือนภัยทั้งหมด';

  @override
  String get legacyUic0e8e58c1a => 'แหล่งที่มาทั้งหมด';

  @override
  String get legacyUic1cbbe0c5d => 'การยกเว้นที่อนุญาต';

  @override
  String get legacyUi826499f6b1 =>
      'การครอบคลุมประจําปีและบริการลูกค้าเป็นแยกต่างหาก';

  @override
  String get legacyUi40e69b5db3 => 'รถยนต์ที่ได้รับอนุญาต';

  @override
  String get legacyUi6771ade6e8 => 'ไฟล์แนบ';

  @override
  String get legacyUi52b258c824 => 'อธิบายปัญหาในสั้น ๆ และแนบไฟล์หากจําเป็น';

  @override
  String get legacyUi2f3b5c55bc => 'บราซิล';

  @override
  String get legacyUi00189ab9b2 => 'CSV โบสถ์';

  @override
  String get legacyUi19db82215d =>
      'เปลี่ยนรหัสผ่านของคุณเพื่อรักษาความปลอดภัยการเข้าถึงบัญชี';

  @override
  String get legacyUi3f657f29e6 => 'เลือกรหัสผ่านใหม่';

  @override
  String get legacyUicbd1538094 =>
      'เลือกวิธีการแจ้งเตือนยานพาหนะเหตุการณ์ความเร็วเกินไปและเหตุการณ์ geofence เข้าถึงคุณ';

  @override
  String get legacyUic7cd13c042 =>
      'เลือกหน้าและรายงานที่มีให้แก่ผู้ใช้นี้ การเปลี่ยนแปลงยัง จํากัด การเข้าถึงที่พวกเขาสามารถให้แก่ผู้ใช้ภายใต้';

  @override
  String get legacyUibe10f5c042 =>
      'เลือกสิ่งที่สมาชิกนี้สามารถดูแก้ไขและลบ ของตัวเองใช้กับบันทึกของพวกเขา Global ใช้ทั่วบัญชีของคุณ';

  @override
  String get legacyUi7834f4a6f4 =>
      'เลือกที่แจ้งเตือนจะส่งมาสําหรับกลุ่มการแจ้งเตือนนี้';

  @override
  String get legacyUic23350ccde => 'รายละเอียดการสั่ง';

  @override
  String get legacyUib2c253ba1c =>
      'เสร็จสิ้นส่วนด้านล่าง ฟิลด์ที่จําเป็นได้รับการทําเครื่องหมายด้วยดาว (*)';

  @override
  String get legacyUia2b4ac96b2 =>
      'การเดินทางเสร็จสิ้นตามวันที่บริการ งานอนาคตที่มีอยู่ใน Trips';

  @override
  String get legacyUib3feb31fcb => 'สร้างรายงานของคุณ';

  @override
  String get legacyUi878b163022 => 'ตรวจสอบการทําความสะอาด';

  @override
  String get legacyUi9041d3c666 =>
      'ติดต่อผู้ดูแลระบบของคุณเพื่อกําหนดค่ายานพาหนะ';

  @override
  String get legacyUi8e2fc0ffdc =>
      'สร้างโปรไฟล์การเข้าสู่ระบบขนาดกะทัดรัดพร้อมการเข้าถึงที่ควบคุม';

  @override
  String get legacyUi93c1ed632d => 'สร้างและจัดการ Geofences จุดสนใจและเส้นทาง';

  @override
  String get legacyUie4781f0bde => 'สร้างและจัดการเส้นทางการดําเนินงาน';

  @override
  String get legacyUi6571e94148 =>
      'สร้างลิงก์สาธารณะที่ปลอดภัยสําหรับการติดตามยานพาหนะสด';

  @override
  String get legacyUie09271eeb7 => 'สร้างขึ้น : ';

  @override
  String get legacyUidb0d2488de => 'การรับรองปัจจุบัน';

  @override
  String get legacyUif8ece934c7 => 'ความห่างทั้งหมดทุกวัน';

  @override
  String get legacyUicb47dca7e3 => 'จํานวนรวมรายวันสําหรับช่วงที่เลือก';

  @override
  String get legacyUi71d6e89bcc => 'การขับรถในเวลากลางคืน';

  @override
  String get legacyUi2f3c38363d => 'ลบ POI';

  @override
  String get legacyUi30c6c6352a => 'ลบ ขอบเขตภูมิศาสตร์';

  @override
  String get legacyUic6f82fca90 => 'ลบ เส้นทาง';

  @override
  String get legacyUie543c4fd0c => 'พื้นที่สาธิต • อ่านอย่างเดียว';

  @override
  String get legacyUi50dd7fb720 => 'อุปกรณ์ Config';

  @override
  String get legacyUi0cf40756a6 => 'การวาดและจัดการขอบเขตการดําเนินงาน';

  @override
  String get legacyUi243f6cfeec => 'กีฬา';

  @override
  String get legacyUie30d463652 => 'รายละเอียดของคนขับรถไม่สามารถใช้ได้';

  @override
  String get legacyUi251b80c58c => 'การสมัครสมาชิกอีเมล';

  @override
  String get legacyUibe482973b9 => 'ความสามารถ SMTP';

  @override
  String get legacyUi21685f000f => 'ปิดการประชุมนี้บนอุปกรณ์นี้';

  @override
  String get legacyUide4f0c9387 => 'กรองเหตุการณ์';

  @override
  String get legacyUi6e74f5ccbd => 'ประวัติตามประเภท';

  @override
  String get legacyUi74bbe75120 => 'หมดอายุเร็ว ๆ นี้';

  @override
  String get legacyUi8d00705083 => 'วันที่หมดอายุ';

  @override
  String get legacyUi0da7bfa1a0 => 'วันที่หมดอายุ (ตัวเลือก)';

  @override
  String get legacyUi86baf678e1 => 'ละลายราก';

  @override
  String get legacyUi2b1d93a2c6 => 'ตัวกรอง บันทึกกิจกรรม';

  @override
  String get legacyUi9a4184cef3 => 'กรองตามผู้ดูแลระบบและช่วงวันที่';

  @override
  String get legacyUi96e578211a => 'ตัวกรอง';

  @override
  String get legacyUi5360d40661 => 'ฟลีท OS';

  @override
  String get legacyUi03d25e01e5 => 'สร้างจากค้นหา';

  @override
  String get legacyUi4d8abbdc5d => 'สร้างรายงาน';

  @override
  String get legacyUie16305f8b0 => 'รุ่นที่ล้มเหลว';

  @override
  String get legacyUid81feb6ae1 => 'รับประวัติศาสตร์';

  @override
  String get legacyUi6fa6308619 =>
      'ได้รับการแจ้งเตือนเมื่อยานพาหนะที่กําหนดจะขจัด';

  @override
  String get legacyUi4b6d6a3015 => 'หลัก';

  @override
  String get legacyUic5288872fd =>
      'เส้นทางที่ไม่ได้ใช้งานยังคงเก็บข้อมูล แต่สามารถมองเห็นได้';

  @override
  String get legacyUi44caf74675 => 'กล่อง';

  @override
  String get legacyUi3f33f2e865 =>
      'รวมเส้นทางเต็มรูปแบบเช่น http://192.168.1.10:3000/api';

  @override
  String get legacyUi1919090902 => 'โลกอินน์ล่าสุด: ';

  @override
  String get legacyUi1c747b4f98 => 'การดําเนินการเซิร์ฟเวอร์ล่าสุด';

  @override
  String get legacyUi9e1bba7129 => 'ระยะเวลาล่าสุด';

  @override
  String get legacyUi72da77c7b7 => 'คู่มือสดไม่สามารถใช้ได้สําหรับยานพาหนะนี้';

  @override
  String get legacyUi3e893cdfd5 => 'Loading อุปกรณ์ประเภทและผู้ให้บริการ…';

  @override
  String get legacyUi93fe7c05af => 'กำลังโหลด เอกสาร types…';

  @override
  String get legacyUi75e940ee30 => 'ประวัติการโหลด';

  @override
  String get legacyUi59c3981787 => 'การโหลดประวัติศาสตร์…';

  @override
  String get legacyUibbe4cbd55c => 'กำลังโหลด โปรไฟล์';

  @override
  String get legacyUica88017dfa => 'โหลดสถานะการสมัครสมาชิก…';

  @override
  String get legacyUid1ccf4c3e4 => 'กำลังโหลด ยานพาหนะ…';

  @override
  String get legacyUif4e14815b1 => 'โลกอินโดนีเซีย';

  @override
  String get legacyUi353bd1ef01 => 'โลโก้ตามหมวดหมู่';

  @override
  String get legacyUib2af2f11de => 'โลโก้ตามระดับ';

  @override
  String get legacyUi8c97e4f07d =>
      'จัดการไดรเวอร์และผู้ใช้ส่วนประกอบที่เกี่ยวข้องกับกองทัพของคุณ';

  @override
  String get legacyUi41948edc3a => 'จัดการไดรเวอร์งานเอกสารและกิจกรรม';

  @override
  String get legacyUi93b23afae0 => 'จัดการสถานที่สําคัญและจุดปฏิบัติการ';

  @override
  String get legacyUi68669149c0 => 'จัดการผู้ใช้ส่วนล่างและการเข้าถึงยานพาหนะ';

  @override
  String get legacyUi9fcd87c64d => 'จัดการแผนราคาสมัครสมาชิก';

  @override
  String get legacyUi274ef56d8e => 'จัดการธุรกรรมและต่ออายุใบสมัครยานพาหนะ';

  @override
  String get legacyUiff92dafaaf =>
      'จัดการผู้ใช้ การเข้าถึงการเข้าสู่ระบบ ติดต่อและยานพาหนะที่กําหนดไว้';

  @override
  String get legacyUib42578bf99 =>
      'การชําระเงินด้วยตนเองอัปเดตการทําธุรกรรมและข้อมูลวิเคราะห์หลังจากส่งมอบที่ประสบความสําเร็จ';

  @override
  String get legacyUi421878a774 => 'แผนที่ข้อมูล © Google';

  @override
  String get legacyUi2cf55e0f5b => 'รายละเอียดแผนที่';

  @override
  String get legacyUi9a3aa11de5 => 'ชนิดแผนที่';

  @override
  String get legacyUi09d3670056 => 'แม็กซ์ 10MB บล็อก: exe, js, html, htm';

  @override
  String get legacyUife0c6bc7dd => 'การวินิจฉัยแบบพกพา';

  @override
  String get legacyUif6f444180f =>
      'ตรวจสอบเวลาทํางานการพึ่งพาและการดําเนินการบริการที่ปลอดภัย';

  @override
  String get legacyUi1a63cbf994 => 'ลิงค์ใหม่';

  @override
  String get legacyUia40ad15529 => 'ตั๋วสนับสนุนใหม่';

  @override
  String get legacyUi9f2d2d7331 => 'ไม่มีประเภทเอกสารผู้ใช้ที่กําหนดค่า';

  @override
  String get legacyUi9ec5ec0752 =>
      'ไม่มี Geofences ที่ใช้งานอยู่ - รวม Geofences ทั้งหมด';

  @override
  String get legacyUi0a181de203 =>
      'ไม่มีผู้ดูแลระบบที่พร้อมใช้งาน ลากเพื่อระบายความร้อนและลองอีกครั้ง';

  @override
  String get legacyUi43f32b9b9d => 'ไม่มีข้อมูลติดต่อ';

  @override
  String get legacyUie55a0728f0 => 'ไม่มี Geofences ไปยัง preview';

  @override
  String get legacyUi115fe0fac7 => 'ไม่มีกลุ่มที่พบ';

  @override
  String get legacyUida501f43fd => 'ไม่มีข้อมูลการเจริญเติบโต';

  @override
  String get legacyUi454fe267a7 => 'ไม่มีเมตาเดท';

  @override
  String get legacyUi2540cc1f1a => 'ไม่มีการร้องขอการต่ออายุ';

  @override
  String get legacyUi7cd1d44b3c => 'ไม่พบบันทึก';

  @override
  String get legacyUi658e79f9dc => 'ไม่มีผลลัพธ์ที่พบ';

  @override
  String get legacyUif018f94f6e => 'ไม่มีแถวที่ตรงกับตัวกรองรายงานที่เลือก';

  @override
  String get legacyUibddbb17fc4 => 'ไม่มีตัวเลือก = ทั้งหมด';

  @override
  String get legacyUi9aba7bbe44 => 'ไม่มีการเลือก = ทั้งหมด Geofences';

  @override
  String get legacyUifd548f1c32 =>
      'ไม่มีเซ็นเซอร์ที่กําหนดค่าสําหรับยานพาหนะนี้';

  @override
  String get legacyUi162d1ddec0 => 'ไม่มีกิจกรรมทีมที่พบ';

  @override
  String get legacyUi8f91f15684 => 'ไม่มีที่อยู่อาศัย GPS ที่ถูกต้อง';

  @override
  String get legacyUi74ac3b3d0d => 'ไม่มียานพาหนะที่กําหนด';

  @override
  String get legacyUia26d9edac3 => 'ไม่มียานพาหนะที่กําหนดไว้ในบัญชีของคุณ';

  @override
  String get legacyUie4b1dbf423 => 'ไม่พบ ยานพาหนะ';

  @override
  String get legacyUi6eef664840 => 'ไม่ได้';

  @override
  String get legacyUif8ae6c8bbe => 'ไม่ยอมรับ';

  @override
  String get legacyUia92e15bc0a => 'ความต้องการการแจ้งเตือน';

  @override
  String get legacyUic71ffe5d22 => 'การแจ้งเตือน Cooldown';

  @override
  String get legacyUicb88cbc310 => 'สัญญาณเมื่อยานพาหนะออกจากเส้นทาง';

  @override
  String get legacyUi0049196b0b => 'โกนเกี้ยน 10 เมตร';

  @override
  String get legacyUia49d76ddc1 => 'รถยนต์หนึ่ง';

  @override
  String get legacyUi0080aaa977 => 'Open VTS';

  @override
  String get legacyUi032a6dcfd8 => 'เปิดตั๋วสนับสนุนเพื่อดูการสนทนาเต็มรูปแบบ';

  @override
  String get legacyUi50f8c47b2b => 'เปิดใน การนําทาง';

  @override
  String get legacyUi89202c7fd8 => 'หมายเลขเอกสารอื่น ๆ';

  @override
  String get legacyUi27b4bf6d1b => 'การส่งอีเมลออกใช้เซิร์ฟเวอร์นี้เมื่อใช้งาน';

  @override
  String get legacyUi619d7adc2c =>
      'การชําระเงินจะปรากฏในรายการการทําธุรกรรมทันที';

  @override
  String get legacyUidc32a816e9 =>
      'ลบแถวประวัติที่เก่ากว่าระยะเวลาการเก็บรักษาอย่างถาวร';

  @override
  String get legacyUic2ff2762ca => 'โปรดเลือก a ไฟล์';

  @override
  String get legacyUi3585d74456 => 'บันทึกการหมดอายุปัจจุบัน';

  @override
  String get legacyUia9a96ec019 => 'หลัก';

  @override
  String get legacyUi668c4636aa => 'หลักฐานการจัดส่ง';

  @override
  String get legacyUif702b26481 => 'การจัดอันดับตามการทําธุรกรรม count';

  @override
  String get legacyUid03c65244f => 'การคํานวณใหม่จากแผน';

  @override
  String get legacyUi72d5617f3f => 'กิจกรรมล่าสุด';

  @override
  String get legacyUi255e5788a2 => 'การกู้คืนบัญชีของคุณ';

  @override
  String get legacyUi505dddc915 => 'การทําความเย็น';

  @override
  String get legacyUi54dd5046d0 =>
      'การปรับปรุงใหม่จะแทนที่การแก้ไขการแจ้งเตือนที่ไม่บันทึกไว้ปัจจุบันของคุณด้วยการตั้งค่าเซิร์ฟเวอร์ล่าสุด';

  @override
  String get legacyUi199ed09ba9 => 'รายงานการเข้าถึง';

  @override
  String get legacyUibd7b4f006d => 'รายงานปัญหา';

  @override
  String get legacyUi8115c55b47 => 'รายงานถูก จํากัด ในโหมดเดโม';

  @override
  String get legacyUi6b5890ba0b =>
      'ขอและยืนยัน OTP เพื่อตรวจสอบอีเมลและหมายเลข WhatsApp';

  @override
  String get legacyUif7194e6a0d => 'การร้องขอ';

  @override
  String get legacyUif25bbab45d => 'การคาดการณ์รายได้';

  @override
  String get legacyUiec40affa3e => 'การพัฒนารายได้';

  @override
  String get legacyUic53c3605a0 =>
      'ตรวจสอบคําขอการต่ออายุของลูกค้า ตรวจสอบการชําระเงินเท่านั้นที่ได้รับจริงนอกแอป';

  @override
  String get legacyUiffbfe1e822 => 'ถนนหยุด';

  @override
  String get legacyUi50eec1a359 => 'ผลการทํางาน';

  @override
  String get legacyUi339225895f =>
      'การเรียกใช้การทําความสะอาดจะลบข้อมูลอย่างถาวร แสดงให้เห็นก่อนเสมอ';

  @override
  String get legacyUifee1dff0c6 => 'Running vs Stop';

  @override
  String get legacyUi0fb59422f6 => 'ตัวอย่าง';

  @override
  String get legacyUide6472b8d3 => 'เลือก ช่วงวันที่';

  @override
  String get legacyUia35cfe395a => 'เลือกกลุ่ม';

  @override
  String get legacyUi2564e1a2c5 => 'ตัวเลือกเซนเซอร์';

  @override
  String get legacyUifea7a520f3 => 'เลือกรถ';

  @override
  String get legacyUi70037936c0 => 'เลือกตั๋ว';

  @override
  String get legacyUieeaf903bb8 => 'เลือกยานพาหนะก่อน';

  @override
  String get legacyUiad7a8a1750 =>
      'เลือกผู้ดูแลระบบอธิบายปัญหาและแนบไฟล์หากจําเป็น';

  @override
  String get legacyUi9bb7b69035 => 'เลือกรัฐอย่างน้อยหนึ่ง';

  @override
  String get legacyUifcfe92e583 => 'เลือก Dashboard';

  @override
  String get legacyUif9f50c1c30 =>
      'เลือกยานพาหนะช่วงวันที่และตัวกรองแล้วสร้างเพื่อดูผลลัพธ์';

  @override
  String get legacyUi0e40d8b0bf => 'รถยนต์ที่เลือก';

  @override
  String get legacyUi43e146fb62 => 'การตรวจสอบสุขภาพเซิร์ฟเวอร์';

  @override
  String get legacyUi644899c565 =>
      'การควบคุมการหมดอายุของบริการ Live Tracking ติดต่อผู้ดูแลระบบของคุณเพื่อรับการปรับปรุง คําขอการต่ออายุไม่ขยายบริการจนกว่าจะได้รับการยืนยันการชําระเงิน';

  @override
  String get legacyUi5cbd584046 => 'บริการ';

  @override
  String get legacyUi758d7f7281 => 'Set ใช้งานอยู่';

  @override
  String get legacyUi7c9275ee4b => 'Set ไม่ใช้งาน';

  @override
  String get legacyUiddbe3ed1a3 => 'กําหนดค่า Expiry';

  @override
  String get legacyUi7b53693e94 => 'แพคเกจ Track Links';

  @override
  String get legacyUidc1649a16c => 'ออกจากระบบ';

  @override
  String get legacyUi2f32be1dc7 => 'ใบสมัคร';

  @override
  String get legacyUi51070e69d1 => '© ภาพถ่าย';

  @override
  String get legacyUi93773568cf => 'ความเร็ว จํากัด';

  @override
  String get legacyUicb672694bb => 'กรองรัฐ';

  @override
  String get legacyUi511404ce3b => 'การกระจายสถานะ';

  @override
  String get legacyUie54e98e0cb => 'ปิด';

  @override
  String get legacyUie48d04b2b6 =>
      'การหยุด Frontend / Backend / Listener สามารถล็อคคุณออกจากแอปพลิเคชัน หน้านี้อนุญาตให้เริ่มต้นและรีสตาร์ทสําหรับบริการเหล่านี้ แต่หยุดถูกปิดใช้งาน';

  @override
  String get legacyUi16b45ef102 => 'ความสําเร็จ, หยุดและล้มเหลวแบ่งปัน';

  @override
  String get legacyUi12b71c3e0f => 'คําอธิบาย';

  @override
  String get legacyUied9177cab1 => 'ระบบเมตริก';

  @override
  String get legacyUie20a879f45 => 'คลิกเพื่อแก้ไขการแจ้งเตือน Geofence';

  @override
  String get legacyUiac8b906fca => 'รถบรรทุกเป้าหมาย';

  @override
  String get legacyUib644561145 => 'โลโก้โทรเมตริก';

  @override
  String get legacyUi7840676a23 => 'โลโก้โทรเมตริก';

  @override
  String get legacyUi4ee3736ca6 =>
      'การกระทํานี้ไม่สามารถถอนได้ ผู้ขับรถและงานที่เกี่ยวข้องจะถูกลบออก';

  @override
  String get legacyUi3575c0aec8 =>
      'การกระทํานี้ลบผู้ใช้ย่อยอย่างถาวรและยกเลิกการเข้าถึงยานพาหนะ สิ่งนี้ไม่สามารถถอดออกได้';

  @override
  String get legacyUi7f3d98b829 =>
      'ลิงก์นี้ไม่สามารถลบได้เนื่องจาก ID ของมันหายไป';

  @override
  String get legacyUi4e81e87c37 =>
      'นี้จะลบข้อมูลเก่ากว่าระยะเวลาการเก็บรักษาอย่างถาวร ไม่สามารถถอดออกได้';

  @override
  String get legacyUid8b029df5c =>
      'การติดตามลิงก์สาธารณะนี้จะหยุดทํางานทันที การกระทํานี้ไม่สามารถถอนได้';

  @override
  String get legacyUida735ce16c => 'รายงานนี้ไม่สามารถใช้ได้สําหรับบัญชีของคุณ';

  @override
  String get legacyUidf3e8a5fdd =>
      'ตั๋วนี้ถูกปิดหรือแก้ไข คําตอบไม่สามารถใช้งานได้';

  @override
  String get legacyUif9c732c3c6 =>
      'ตั๋วนี้ปิด คําตอบสามารถเปิดใหม่หรือย้ายไปยัง In Progress ขึ้นอยู่กับพฤติกรรมด้านหลัง';

  @override
  String get legacyUif3a8370f38 => 'ผลกําไรทั้งหมด';

  @override
  String get legacyUie273941b29 => 'รวมตามสกุลเงิน';

  @override
  String get legacyUiaa7d3d7dd9 => 'ประวัติการทําธุรกรรม';

  @override
  String get legacyUib174443b0e => 'การทําธุรกรรมและรายได้';

  @override
  String get legacyUi9dda9aa776 => 'ทริป';

  @override
  String get legacyUic948ed8076 => 'ทริป Proofs';

  @override
  String get legacyUid67a44f68d => 'ลองปรับตัวกรองหรือช่วงวันที่ของคุณ';

  @override
  String get legacyUi078f02fe7b => 'ไม่สามารถโหลดเอกสารได้';

  @override
  String get legacyUi3b37311cd6 => 'ไม่สามารถโหลดประวัติศาสตร์';

  @override
  String get legacyUicaa5bd27e5 => 'ไม่สามารถโหลดบันทึก';

  @override
  String get legacyUi92078d350e => 'ไม่สามารถโหลดการชําระเงิน';

  @override
  String get legacyUi5db77ece1a => 'ไม่สามารถโหลดโปรไฟล์';

  @override
  String get legacyUi081863e321 => 'ไม่สามารถโหลดตั๋ว';

  @override
  String get legacyUi11f14b7638 =>
      'ปรับปรุงบุคลิกภาพของ บริษัท และลิงก์ทางสังคม';

  @override
  String get legacyUieb58c61a89 =>
      'ปรับปรุงข้อมูลส่วนบุคคลและที่อยู่ การเปลี่ยนแปลงจะถูกบันทึกเฉพาะเมื่อคุณยืนยัน';

  @override
  String get legacyUid19cf73ae1 => 'อัปเดตแล้ว ';

  @override
  String get legacyUi9db8e8ec0b =>
      'ใช้รายการรถบนแผนที่สดแล้วเลือกขอบเขตการหยุดและช่วงเวลาวันที่';

  @override
  String get legacyUid337d1a0d6 => 'การเปลี่ยนแปลงการแสดงผล';

  @override
  String get legacyUi63dfad55e0 => 'ข้อมูลยานพาหนะ';

  @override
  String get legacyUi7f4567c8c2 => 'สถานะของยานพาหนะสด';

  @override
  String get legacyUiceedc505bd => 'ยานพาหนะ สถานะ';

  @override
  String get legacyUi1f41948d84 => 'ยานพาหนะเหตุการณ์';

  @override
  String get legacyUid3aee04e65 => 'รถยนต์ Geofence Matrix';

  @override
  String get legacyUiefd8355920 => 'ดู ทั้งหมด';

  @override
  String get legacyUi50ad3280e1 => 'ดูรถ';

  @override
  String get legacyUi2c3c7c93f8 =>
      'ดูการชําระเงินเครดิตค่าธรรมเนียมและบันทึกการเรียกเก็บเงิน';

  @override
  String get legacyUi7d9ff4f0de => 'ความเห็น';

  @override
  String get legacyUi79c6a6033a => 'ดูที่ admin';

  @override
  String get legacyUied0069155f => 'เห็นได้แก่ผู้ใช้';

  @override
  String get legacyUia56d85fb20 =>
      'เบราว์เซอร์เว็บต้องใช้เซิร์ฟเวอร์เพื่ออนุญาตให้มีการร้องขอ cross-origin (CORS) หากการเข้าสู่ระบบไม่ประสบความสําเร็จด้วยข้อผิดพลาดในการเชื่อมต่อเปิดใช้งาน CORS บนเซิร์ฟเวอร์ของคุณ';

  @override
  String get legacyUi4dd079044f => 'ทัวร์ทั้งหมด';

  @override
  String get legacyUi4515b6c7b7 => 'วันของคุณ';

  @override
  String get legacyUi50f19ac0b4 =>
      'ใบรับรองและเอกสารของคุณถูกแบ่งปันโดยผู้จัดการเรือเฟอร์รี่';

  @override
  String get legacyUi4e697d55ce => 'การทําธุรกรรมของคุณกับเจ้าของซอฟต์แวร์';

  @override
  String get legacyUi678830983a => '— payload truncated สําหรับการแสดงผล -';

  @override
  String legacyUi1e22f79cd9(Object value1) {
    return 'การโหลด $value1';
  }

  @override
  String legacyUi57fdb35e30(Object value1) {
    return '$value1 ไม่สามารถใช้ได้';
  }

  @override
  String legacyUi1fd3e5084a(Object value1) {
    return '$value1 หมายเลขที่พบ';
  }

  @override
  String get legacyUie16f97dcfd => 'ประวัติศาสตร์ที่ชัดเจน';

  @override
  String legacyUiabd4cd39b9(Object value1) {
    return '$value1 จุด';
  }

  @override
  String legacyUi90eaac7e8b(Object value1) {
    return '$value1 หยุด';
  }

  @override
  String legacyUi865d65baea(Object value1) {
    return '$value1 ความเร็วสูง';
  }

  @override
  String legacyUi7326be7e87(Object value1, Object value2) {
    return '$value1 $value2 แม็กซ์';
  }

  @override
  String legacyUi5fd7f54937(Object value1, Object value2) {
    return '$value1 $value2 อัลบั้มย่อย';
  }

  @override
  String legacyUi5f2ee53a4c(Object value1) {
    return '$value1 การวิ่ง';
  }

  @override
  String legacyUi5c24a04874(Object value1) {
    return '$value1 หยุด';
  }

  @override
  String legacyUi2b4b82c8bb(Object value1) {
    return 'ระยะเวลา: $value1';
  }

  @override
  String legacyUi27a82a7136(Object value1) {
    return '$value1 การขับรถ';
  }

  @override
  String legacyUi92edf7854b(Object value1) {
    return '$value1ยานพาหนะ';
  }

  @override
  String get legacyUi5d12bd5355 => 'เล่น';

  @override
  String get legacyUi4e39567064 => 'หมายเหตุ (ตัวเลือก)';

  @override
  String get legacyUi932fc13e7f => 'ชื่อ (ตัวเลือก)';

  @override
  String legacyUi2c904359f5(Object value1) {
    return 'ไฟล์เกินขีด จํากัด $value1 MB';
  }

  @override
  String legacyUi66db457b99(Object value1) {
    return 'รูปแบบที่ไม่สนับสนุน ยอดนิยม: $value1';
  }

  @override
  String get legacyUia7cf7b25a7 => 'เปลี่ยน';

  @override
  String legacyUidf1d5f2730(Object value1) {
    return 'การทดสอบอีเมลส่งไปยัง $value1';
  }

  @override
  String get legacyUi044b852f30 => 'แสดงรหัสผ่าน';

  @override
  String get legacyUie40123b4e7 => 'ซ่อนรหัสผ่าน';

  @override
  String get legacyUi82f47c3d4d => 'อีเมลที่ตรวจสอบ';

  @override
  String get legacyUib1a273086c => 'WhatsApp ตรวจสอบ';

  @override
  String legacyUi908e5c8ce5(Object value1) {
    return 'เข้าสู่ระบบออกจาก $value1';
  }

  @override
  String get legacyUi33ce417454 => 'กำลังโหลด…';

  @override
  String get legacyUi71ae0ec96e => 'ไม่สามารถโหลดได้ - retry';

  @override
  String get legacyUi67c4d0506a => 'ไม่สามารถใช้ได้';

  @override
  String get legacyUia0b1fb2afb => 'แสดงยืนยันรหัสผ่าน';

  @override
  String get legacyUie2196c3942 => 'ซ่อนรหัสผ่านยืนยัน';

  @override
  String get legacyUi7c073937c6 => 'OTP ส่งไปยังอีเมลของคุณ';

  @override
  String get legacyUi8532209c49 => 'OTP ส่งผ่าน WhatsApp';

  @override
  String get legacyUi0d455a4e26 => 'ตรวจสอบอีเมล';

  @override
  String get legacyUi9cb68a6dd3 => 'ตรวจสอบ WhatsApp';

  @override
  String legacyUi8cf58d99c1(Object value1) {
    return 'จาก $value1';
  }

  @override
  String legacyUif41a1a65a6(Object value1) {
    return '$value1 ชิ้น';
  }

  @override
  String legacyUia801634da8(Object value1) {
    return '$value1 ลบแล้ว.';
  }

  @override
  String legacyUi73f15343e6(Object value1) {
    return 'ลงทะเบียนใน $value1';
  }

  @override
  String get legacyUi48138f08cd => 'การปิดใช้งานผู้ดูแลระบบ';

  @override
  String get legacyUif9494a277e => 'ผู้ดูแลระบบ';

  @override
  String get legacyUi13a84a7390 => 'ผู้ดูแลระบบเปิดใช้งาน';

  @override
  String get legacyUi8181bbb7c7 => 'ผู้ดูแลระบบปิดใช้งาน';

  @override
  String get legacyUid65ded9428 => 'ปิดใช้งาน';

  @override
  String get legacyUi92ef08325a => 'เปิดใช้งาน';

  @override
  String get legacyUiacfd05ab80 => 'อีเมลไม่ตรวจสอบ';

  @override
  String get legacyUi23c9dd8809 => 'ไม่สามารถโหลดยานพาหนะได้ ระยํา';

  @override
  String legacyUib089c07088(Object value1) {
    return 'GMT $value1';
  }

  @override
  String legacyUi73585fdb6f(Object value1) {
    return 'การเพิ่ม $value1';
  }

  @override
  String get legacyUi410bebb5ea => 'ไม่สามารถโหลดเอกสารได้ ระยํา';

  @override
  String get legacyUi7f10270c45 => 'ไม่สามารถโหลดประเภทเอกสาร ระยํา';

  @override
  String get legacyUid4c2792a72 => 'ซ่อนอยู่';

  @override
  String get legacyUi1b7cd8a9bf => 'เอกสาร อัปเดตแล้ว.';

  @override
  String get legacyUi895a77b095 => 'เอกสาร อัปโหลดแล้ว.';

  @override
  String get legacyUief6604a13d => 'แก้ไข เอกสาร';

  @override
  String get legacyUif6769b696e => 'เครดิตเพิ่ม';

  @override
  String get legacyUib16dd3b790 => 'ใบรับรองที่ถูกลบ';

  @override
  String get legacyUie890b12b34 => 'ไม่มีธุรกรรมที่ตรงกับตัวกรองของคุณ';

  @override
  String get legacyUib71113c83a =>
      'ไม่พบการชําระเงินสําหรับ admin นี้ ลองทําความสะอาดตัวกรอง';

  @override
  String get legacyUi472af48c6d => 'บันทึกการชําระเงินแบบมืออาชีพเพื่อเริ่มต้น';

  @override
  String legacyUi46f7e02bd0(Object value1) {
    return '$value1 คัดลอก';
  }

  @override
  String legacyUi70d9eead51(Object value1) {
    return 'ธีมต้องมี $value1 ตัวอักษรหรือน้อยกว่า';
  }

  @override
  String legacyUifee6584f1b(Object value1) {
    return 'คําอธิบายต้องมี $value1 ตัวอักษรหรือน้อยกว่า';
  }

  @override
  String legacyUi830e676993(Object value1) {
    return 'คุณสามารถอัปโหลดไฟล์ได้ถึง $value1 ไฟล์';
  }

  @override
  String legacyUi4e5f407ec5(Object value1) {
    return 'การลบไฟล์ที่ถูกบล็อก: $value1';
  }

  @override
  String legacyUib5d0b873d0(Object value1) {
    return 'ไฟล์ที่ไม่ได้รับการสนับสนุน ลบ: $value1';
  }

  @override
  String legacyUid1740cec1d(Object value1) {
    return 'ไฟล์ที่เกิน 5MB: $value1';
  }

  @override
  String legacyUie33e0ec27a(Object value1) {
    return 'คําตอบต้องมี $value1 ตัวอักษรหรือน้อยกว่า';
  }

  @override
  String legacyUid9e484645b(Object value1) {
    return 'การเข้าชมตั๋วแล้ว $value1';
  }

  @override
  String legacyUiebbf66ef0e(Object value1, Object value2) {
    return 'จาก: $value1$value2';
  }

  @override
  String legacyUi94cf932307(Object value1) {
    return 'สร้าง $value1';
  }

  @override
  String legacyUib5ae5701b9(Object value1) {
    return 'อัปเดตแล้ว$value1';
  }

  @override
  String legacyUi1a150ff203(Object value1) {
    return 'ปิด $value1';
  }

  @override
  String get legacyUiec6952e09b => 'การปรับปรุง';

  @override
  String legacyUi190040d9d3(Object value1) {
    return 'ไฟล์บางส่วนมีขนาดมากกว่า 5MB และถูกลบออก$value1.';
  }

  @override
  String legacyUi2a432bdd06(Object value1) {
    return 'พนักงานท้องถิ่น: $value1';
  }

  @override
  String get legacyUi3adb8e50db => 'สร้างสมาชิกทีมเพื่อเริ่มต้น';

  @override
  String legacyUiabad5c010f(Object value1) {
    return '$value1 · อนุญาต';
  }

  @override
  String get legacyUifb91e24fa5 => 'อัปเดต';

  @override
  String get legacyUia9d4f0d3b6 => 'ไม่สามารถปรับปรุงสิทธิ์';

  @override
  String get legacyUi918bffea2f => 'แสดงรหัสผ่านปัจจุบัน';

  @override
  String get legacyUifa0245c379 => 'ซ่อนรหัสผ่านปัจจุบัน';

  @override
  String get legacyUi9a569782b5 => 'แสดงรหัสผ่านใหม่';

  @override
  String get legacyUiaa10918381 => 'ซ่อนรหัสผ่านใหม่';

  @override
  String get legacyUi39b0c83afa => 'Show ระบุรหัสผ่านใหม่';

  @override
  String get legacyUiea6f8ea221 => 'หมายเลขรุ่น:';

  @override
  String legacyUie30362677c(Object value1) {
    return '$value1 รายชื่อ';
  }

  @override
  String legacyUi060250e9ba(Object value1) {
    return '$value1 ค่าใช้จ่าย';
  }

  @override
  String get legacyUi53e337d44c => 'บันทึกแผน';

  @override
  String get legacyUi4fc636d1bb => 'แผนการปรับปรุง';

  @override
  String get legacyUidc5a367e83 => 'แผนที่สร้างขึ้น';

  @override
  String get legacyUi2325fc9152 => 'ไม่มีประเภทยานพาหนะที่พร้อมใช้งาน';

  @override
  String get legacyUi4e4664e8e9 => 'เลือก ประเภทยานพาหนะ';

  @override
  String get legacyUi37282b63dd => 'กำลังโหลด Users…';

  @override
  String get legacyUide2b4561e4 => 'ไม่สามารถโหลดผู้ใช้';

  @override
  String get legacyUif1b918acaf => 'สร้างหรือเลือกผู้ใช้หลัก';

  @override
  String get legacyUic96ec8c8a6 => 'ไม่มีอุปกรณ์ที่สามารถใช้ได้';

  @override
  String get legacyUieeed87c94b => 'เลือก GPS อุปกรณ์';

  @override
  String get legacyUie5a3dc6c41 => 'ไม่มีแผนที่พร้อมใช้งาน';

  @override
  String get legacyUi509d83b55f => 'เลือกแผนราคา';

  @override
  String legacyUi91c69c8c0d(Object value1) {
    return 'รถยนต์ \"$value1\" สร้างขึ้น';
  }

  @override
  String get legacyUi048e2d12ad => 'รถยนต์ถูกปิดการใช้งาน';

  @override
  String get legacyUib042915cc0 => 'รถยนต์เปิดใช้งาน';

  @override
  String get legacyUi3741f56c60 => 'สร้างเซ็นเซอร์';

  @override
  String get legacyUi996e719712 => 'ซ่อมแซมเซ็นเซอร์';

  @override
  String get legacyUiaa9bf6a127 => 'บริการไม่สามารถปรับปรุงได้';

  @override
  String legacyUif17fe09e18(Object value1) {
    return '$value1 การครอบคลุมประจําปีที่ปรับปรุง';
  }

  @override
  String get legacyUid55d13471f => 'การต่ออายุประจําปีล้มเหลว';

  @override
  String get legacyUi2caa5892b7 => 'สถานะการเลือกตั้ง…';

  @override
  String get legacyUid56ae084ba => 'แก้ไข เอกสาร';

  @override
  String get legacyUi47396c4fcf => 'สร้างไดรเวอร์เพื่อเริ่มต้น';

  @override
  String get legacyUie4c5584c2a => 'ไดรเวอร์เปิดใช้งาน';

  @override
  String get legacyUi255f9b5d50 => 'ไดรเวอร์ปิดใช้งาน';

  @override
  String legacyUi2c5ad08780(Object value1) {
    return 'เอพีเอส: $value1';
  }

  @override
  String get legacyUifc3606d535 => 'ลบขับรถ';

  @override
  String get legacyUic82a768102 => 'เปิดใช้งานไดรเวอร์';

  @override
  String legacyUi3c2dd46009(Object value1) {
    return '$value1 (ปัจจุบัน)';
  }

  @override
  String get legacyUi9e9d25ea74 => 'เลือกประเทศแรก';

  @override
  String get legacyUi789073b300 => 'เลือกรัฐแรก';

  @override
  String get legacyUie0c7a349f8 => 'ลบตัวเลือกทั้งหมด กรอง';

  @override
  String get legacyUi30a4c62f4d => 'เลือกทั้งหมด กรอง';

  @override
  String get legacyUi303e32bfd9 =>
      'การชําระเงินได้รับการยืนยันและบริการต่ออายุ';

  @override
  String get legacyUiad3c7489f5 => 'การร้องขอการต่ออายุถอน';

  @override
  String get legacyUi91027c0a9a => 'ไม่สามารถปรับปรุงคําขอ';

  @override
  String get legacyUi3fb82cbe4b => 'ค้นหาผู้ใช้ตั๋ว';

  @override
  String get legacyUi3263ab8929 => 'ค้นหาตั๋วของฉัน';

  @override
  String get legacyUi24cae41f13 => 'ผู้ใช้เปิดใช้งาน';

  @override
  String get legacyUi48d348ab09 => 'ผู้ใช้ปิดใช้งาน';

  @override
  String legacyUi515200de54(Object value1) {
    return 'หมายเลขรุ่น: $value1 characters';
  }

  @override
  String get legacyUiea03fca475 => 'เลือกประเทศแรก';

  @override
  String get legacyUi01d9797a19 => 'ไม่มีรัฐที่มี';

  @override
  String get legacyUic234150a07 => 'เลือกรัฐ';

  @override
  String get legacyUida9ca145a1 => 'เลือกรัฐแรก';

  @override
  String get legacyUi12fb8b7d21 => 'ไม่มีเมืองที่สามารถใช้ได้';

  @override
  String get legacyUia8ab373cf7 => 'เลือกเมือง';

  @override
  String legacyUi99c1db6636(Object value1) {
    return 'ผู้ใช้ \"$value1\" สร้างขึ้น';
  }

  @override
  String get legacyUi6ea66e7cf8 => 'ไม่มีผู้ขับรถที่กําหนด';

  @override
  String get legacyUi6b4d2e8347 => 'ไม่มีไดรเวอร์ที่ตรงกับการค้นหาของคุณ';

  @override
  String legacyUic7a9755928(Object value1) {
    return 'ใบอนุญาต $value1';
  }

  @override
  String get legacyUi530530a405 => 'ไม่มีผู้ขับรถที่พร้อมใช้งาน';

  @override
  String legacyUied9f265a0a(Object value1) {
    return 'ค้นหา $value1…';
  }

  @override
  String get legacyUia269afc99c => 'ไม่มีตั๋วที่พบ';

  @override
  String get legacyUifd0ab9a284 => 'ไม่มีตั๋วตรงกับการค้นหาของคุณ';

  @override
  String legacyUic93cd16b9b(Object value1) {
    return '$value1 ครั้งที่เข้าดู';
  }

  @override
  String legacyUib68af38cf0(Object value1) {
    return 'ตั๋วแล้ว $value1';
  }

  @override
  String get legacyUi9ddc709693 => 'ปิดใช้งานผู้ใช้';

  @override
  String get legacyUiaebaaf50f8 => 'ผู้ใช้ที่ใช้งาน';

  @override
  String get legacyUi8ed321fdf0 => 'ไม่สามารถบันทึกอนุญาต';

  @override
  String get legacyUi51c4b07667 => 'ไม่มียานพาหนะที่ตรงกับการค้นหาของคุณ';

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
    return 'การออกกําลังกาย $value1';
  }

  @override
  String get legacyUif0dc6b09f8 => 'ไม่มีรถที่สามารถใช้ได้';

  @override
  String get legacyUi39d436aaba => 'ไม่หมดอายุ';

  @override
  String get legacyUic15c47e4c9 => 'ค้นหา IMEI ชนิดอุปกรณ์ SIM หมายเลข…';

  @override
  String get legacyUibc139b1c14 => 'ค้นหา SIM IMSI, ICCID ผู้ให้บริการ…';

  @override
  String get legacyUiaa729739dd => 'ไม่มีอุปกรณ์ที่พบ';

  @override
  String get legacyUi679d782d32 => 'ไม่มี SIM บัตรที่พบ';

  @override
  String get legacyUi613b9215a5 => 'เพิ่มรายการเพื่อเริ่มต้น';

  @override
  String get legacyUi9f91b0dc33 => 'กำลังโหลด อุปกรณ์ types…';

  @override
  String legacyUi9ba6bfee17(Object value1) {
    return 'การใช้ default ที่ปลอดภัย $value1';
  }

  @override
  String get legacyUi2919b3cdf5 => 'อีเมลที่รอ';

  @override
  String get legacyUidfd4099c87 => 'WhatsApp ยืดหยุ่น';

  @override
  String legacyUif0dd87cef8(Object value1) {
    return 'สลับไปยัง $value1 tab';
  }

  @override
  String legacyUi364cdce6f9(Object value1) {
    return '$value1 เครดิต';
  }

  @override
  String get legacyUi070e328ec8 => 'การอัพโหลด…';

  @override
  String get legacyUie8d33553f6 => 'เปลี่ยน avatar';

  @override
  String legacyUi56b3825e50(Object value1) {
    return 'การใช้ Preset $value1';
  }

  @override
  String get legacyUi28e40daab7 => 'การส่งมอบ…';

  @override
  String get legacyUib707b694b2 => 'การส่งออก OTP';

  @override
  String legacyUia648c7bbe2(Object value1) {
    return '$value1 คิ๊ก';
  }

  @override
  String get legacyUidd1242a8fc => 'หมายเลขรุ่น';

  @override
  String get legacyUibbf5d78203 => 'ไม่ได้ลงนาม';

  @override
  String get legacyUi0e42454279 => 'ทั้งหมด ยานพาหนะ';

  @override
  String get legacyUi12e7d6beac => 'แหล่งที่ไม่ได้รับการทราบ';

  @override
  String get legacyUifb2269d326 => 'ไม่มียานพาหนะการดําเนินงานที่พร้อมใช้งาน';

  @override
  String get legacyUi9dd705b078 => 'ไม่มี ยานพาหนะ available';

  @override
  String legacyUi8879fce2e7(Object value1, Object value2) {
    return '$value1 ยานพาหนะที่ถูกบล็อก$value2 ยกเว้น';
  }

  @override
  String legacyUif039d146e6(Object value1) {
    return '$value1 รถรับส่ง';
  }

  @override
  String get legacyUi02b460b2cf => 'ไม่มีรถที่สอดคล้องกัน';

  @override
  String get legacyUi537da7f70e =>
      'รถยนต์ทั้งหมดได้รับการจัดสรรแล้วให้กับผู้ใช้ย่อยนี้';

  @override
  String get legacyUif614a2e6b5 => 'ลองค้นหาแบบฟอร์มการค้นหาที่แตกต่างกัน';

  @override
  String get legacyUi28516f977e => 'ผู้ใช้ที่ปิดใช้งาน';

  @override
  String get legacyUi7841e93192 => 'ผู้ใช้ที่เปิดใช้งาน';

  @override
  String get legacyUi87e328dc94 => 'ล้าง ค้นหา';

  @override
  String get legacyUi72556ffa55 => 'ดูได้สําหรับคนขับรถ';

  @override
  String get legacyUi355f129929 => 'ซ่อนอยู่จากคนขับรถ';

  @override
  String get legacyUib68e795ff9 => 'เปลี่ยนยานพาหนะ';

  @override
  String get legacyUi0cb329674a => 'เห็นได้ในเอกสารผู้ใช้';

  @override
  String get legacyUi7ab98ca9b9 => 'ซ่อนจากเอกสารผู้ใช้';

  @override
  String get legacyUi5f22178640 => 'ผู้ขับรถสามารถดูเอกสารนี้ได้';

  @override
  String get legacyUiaf7ad5ad5c => 'ผู้ขับรถไม่สามารถดูเอกสารนี้ได้';

  @override
  String get legacyUib544cc3e95 => 'ไม่มียานพาหนะที่ไม่กําหนด';

  @override
  String get legacyUidf10a27148 => 'รถทั้งหมดได้รับการจัดสรรแล้ว';

  @override
  String get legacyUic3763af773 => 'ไม่ปรับปรุง';

  @override
  String get legacyUia1f5a8dbd3 => 'ไม่มีเซ็นเซอร์ที่พบ';

  @override
  String get legacyUi6a3625800c =>
      'ไม่มีเซ็นเซอร์ที่กําหนดค่าสําหรับยานพาหนะนี้';

  @override
  String get legacyUi5fdd1b0855 => 'การตั้งค่าเซนเซอร์';

  @override
  String get legacyUi2524c34a0d => 'เซนเซอร์ใหม่';

  @override
  String get legacyUiae7e887517 => 'กำลังบันทึก…';

  @override
  String get legacyUi126eda8b21 => 'กำลังทำงาน…';

  @override
  String get legacyUi7745774c38 => 'เซ็นเซอร์ที่สร้างขึ้น';

  @override
  String get legacyUi2a367dafb5 => 'เซ็นเซอร์ปรับปรุง';

  @override
  String get legacyUi4abc320492 => 'การโหลด Config';

  @override
  String get legacyUic0ae8f6ea8 => 'บันทึก';

  @override
  String get legacyUif352418f58 => 'กำลังโหลด types…';

  @override
  String get legacyUi82385d8917 => 'กำลังโหลดเขตเวลา…';

  @override
  String get legacyUi22e6340f2c => 'เลือกเขตเวลา';

  @override
  String get legacyUicc4889261c => 'การโหลดประวัติศาสตร์';

  @override
  String get legacyUi9e8a1c5b7b => 'กำลังโหลด เซ็นเซอร์…';

  @override
  String legacyUic0a743750e(Object value1) {
    return 'เลือกช่วงการรายงาน $value1';
  }

  @override
  String legacyUi26362a69a0(Object value1) {
    return 'การแข่งขัน: $value1';
  }

  @override
  String legacyUicbbef93382(Object value1) {
    return 'ปิด: $value1';
  }

  @override
  String legacyUic1d252d58b(Object value1) {
    return '$value1 - ความเร็วเกินไป';
  }

  @override
  String legacyUidf3ab0c2d9(Object value1) {
    return 'วัน: $value1';
  }

  @override
  String legacyUi20076143b6(Object value1) {
    return 'คืน: $value1';
  }

  @override
  String legacyUie296339b1e(Object value1, Object value2) {
    return '$value1 การเดินทาง$value2';
  }

  @override
  String legacyUib4c5c14ddb(Object value1) {
    return 'แม็กซ์ $value1 km/h';
  }

  @override
  String legacyUi491fa657c5(Object value1, Object value2) {
    return '$value1: $value2 กม';
  }

  @override
  String legacyUia6587e8e7b(Object value1) {
    return 'ระยะทางโดยยานพาหนะ (สูงสุด $value1)';
  }

  @override
  String legacyUi6eca89289b(Object value1) {
    return '$value1 km/h';
  }

  @override
  String legacyUib9a5d6824c(Object value1, Object value2) {
    return 'Geofence $value1 สําหรับ $value2';
  }

  @override
  String legacyUi4d24bcb058(Object value1, Object value2) {
    return 'ขีด จํากัด ความเร็วเกิน ($value1) สําหรับ $value2';
  }

  @override
  String get legacyUi56a2285c5b => 'กำลังบันทึก…';

  @override
  String legacyUia1f38b12bb(Object value1) {
    return '$value1 วาง';
  }

  @override
  String legacyUic3b516d33c(Object value1) {
    return '$value1 การป้องกันทางภูมิศาสตร์';
  }

  @override
  String get legacyUi010f99630a => 'Edit Track ลิงค์';

  @override
  String get legacyUibb53b1c483 => 'ลิงค์ติดตามใหม่';

  @override
  String legacyUi9287b718c6(Object value1) {
    return '$value1 เลือก';
  }

  @override
  String get legacyUib948ff19e4 => 'ห้างสรรพสินค้า';

  @override
  String get legacyUi85a3ef0c3f => 'ล็อคสแควร์';

  @override
  String get legacyUi9dd7a6b201 => 'สร้าง Geofence';

  @override
  String get legacyUidccb573a71 => 'เส้นทาง';

  @override
  String legacyUi4c91961249(Object value1) {
    return '$value1 รอบ';
  }

  @override
  String legacyUi0ff9c73519(Object value1) {
    return '$value1 ใบรับรอง';
  }

  @override
  String legacyUifa7ec0ed62(Object value1) {
    return '$value1 คนไม่สามารถ';
  }

  @override
  String legacyUi1483db1240(Object value1) {
    return '$value1 ใช่';
  }

  @override
  String legacyUi2c661fac7f(Object value1) {
    return '$value1ล้มเหลว';
  }

  @override
  String get legacyUi7e613c0b85 => 'สถานที่ POI';

  @override
  String get legacyUi4405592a72 => 'การเคลื่อนไหว POI';

  @override
  String get legacyUi91fbb41bfb => 'ใช้สถานที่นี้';

  @override
  String get legacyUif05f282071 => 'แป้นแผนที่ไปยังสถานที่ POI';

  @override
  String get legacyUie8f485c68a => 'ลองปรับตัวกรองหรือช่วงวันที่';

  @override
  String get legacyUia0c0bb9e85 =>
      'ไม่มีธุรกรรมที่สามารถใช้ได้สําหรับช่วงเวลานี้';

  @override
  String legacyUid7d6dade2a(Object value1) {
    return 'สำเร็จ: $value1';
  }

  @override
  String legacyUi3a0d457cee(Object value1) {
    return 'รอดำเนินการ: $value1';
  }

  @override
  String legacyUi07d104432b(Object value1) {
    return 'ล้มเหลว: $value1';
  }

  @override
  String get legacyUi3fb75e3bfe => 'รีเซ็ตรหัสผ่าน';

  @override
  String get legacyUif99d98e85f => 'ลืมรหัสผ่าน';

  @override
  String get legacyUi0d2afda86b => 'Demo Workspace เปิดตัว';

  @override
  String get legacyUif06ccf010d => 'โลกอินโดนีเซีย';

  @override
  String get legacyUifc45091249 => 'สลับไปโหมดแสง';

  @override
  String get legacyUic29220f958 => 'สลับไป Dark Mode';

  @override
  String get legacyUi257616b8e4 => 'ไม่มีข้อความที่ยังไม่ได้อ่าน';

  @override
  String get legacyUid2609b6af1 => 'ยังไม่มี การแจ้งเตือน';

  @override
  String get legacyUi04d956a670 =>
      'ทุกอย่างได้รับการทําเครื่องหมายตามที่อ่าน การแจ้งเตือนใหม่จะปรากฏที่นี่เมื่อพวกเขามาถึง';

  @override
  String get legacyUi7fe220bd95 =>
      'การแจ้งเตือนยานพาหนะเหตุการณ์ระบบและการปรับปรุงการดําเนินงานจะปรากฏที่นี่';

  @override
  String get legacyUib2f3a86e84 => 'อ่านทั้งหมด';

  @override
  String get legacyUicbf6939e9e => 'การทําเครื่องหมาย…';

  @override
  String get legacyUi8958e22c23 => 'แคตตาล็อก All Read';

  @override
  String legacyUicb9ae54e8a(Object value1, Object value2) {
    return 'แสดง $value1 ของ $value2';
  }

  @override
  String legacyUie5b28b8ae4(Object value1, Object value2) {
    return 'หน้า $value1 จาก $value2';
  }

  @override
  String get legacyUic1d317a815 => 'ไม่มีตั๋วที่จับคู่';

  @override
  String get legacyUiae9e814889 => 'ไม่มีตั๋ว';

  @override
  String get legacyUicc80739f43 =>
      'ลองใช้ตัวกรองการค้นหาหรือสถานะที่แตกต่างกัน';

  @override
  String get legacyUib1ac2d29f2 => 'สร้างตั๋วและทีมจะติดตามที่นี่';

  @override
  String legacyUia6864fdac8(Object value1) {
    return '$value1 รูเลีย';
  }

  @override
  String get legacyUi8f26c6520d => 'กำลังโหลด';

  @override
  String legacyUie7a93c340a(Object value1) {
    return '$value1 กิจกรรม';
  }

  @override
  String get legacyUia4ab77ad86 => 'OpenVTS การกระทํา';

  @override
  String get legacyUif55aae5a86 => 'IMEI ไม่สามารถใช้ได้';

  @override
  String get legacyUib8eb4a7ee3 => 'การโหลดคําสั่ง…';

  @override
  String get legacyUif7933da683 => 'ไม่มีการสั่งที่เข้ากันได้';

  @override
  String get legacyUi4be4430e57 => 'เลือกคําสั่ง';

  @override
  String legacyUi70ac5dd63e(Object value1) {
    return 'ฤดูใบไม้ผลิ ($value1)';
  }

  @override
  String legacyUi24d8fbef9d(Object value1, Object value2) {
    return '$value1 ${value2}x';
  }

  @override
  String legacyUibde2a7e880(Object value1, Object value2, Object value3) {
    return 'หน้า $value1 ของ $value2 · $value3 ทริป';
  }

  @override
  String legacyUi08343b3fe7(Object value1) {
    return '$value1 อื่น ๆ';
  }

  @override
  String legacyUi843b148bbc(Object value1) {
    return 'การใช้เวลา $value1';
  }

  @override
  String legacyUi46d11990c5(Object value1) {
    return 'ตําแหน่งปรับปรุง $value1';
  }

  @override
  String legacyUiecd87f34a4(Object value1) {
    return 'ลบ $value1?';
  }

  @override
  String legacyUi666b616488(Object value1) {
    return 'หมดอายุ $value1';
  }

  @override
  String get legacyUic7ac551ef0 => 'กำลังลบ…';

  @override
  String legacyUi27015ac78b(Object value1, Object value2) {
    return '$value1 ไม่อ่าน · ข้อเสนอล่าสุด $value2';
  }

  @override
  String legacyUi46b0a7d4ca(Object value1, Object value2) {
    return '$value1 / $value2 หยุดเสร็จสิ้น';
  }

  @override
  String get legacyUidc7f2c3785 => 'วันที่ไม่สามารถใช้ได้';

  @override
  String get legacyUib11b062b52 => 'ดาวน์โหลด Trip Proof';

  @override
  String get legacyUi8f1a9ca44a => 'PDF, JPG, PNG หรือ WebP · ถึง 5 MB';

  @override
  String get legacyUi91df716a6b =>
      'PDF, JPG, PNG, WebP, DOC หรือ DOCX · ถึง 5 MB';

  @override
  String get legacyUid921a79afa => 'การอัพโหลด…';

  @override
  String legacyUiba9b85b92a(Object value1) {
    return 'อัพเดทล่าสุด $value1';
  }

  @override
  String legacyUib9f8dfe265(Object value1) {
    return 'ระยะทางวันนี้: $value1';
  }

  @override
  String legacyUif0ea529a1a(Object value1) {
    return '$value1 วัน';
  }

  @override
  String legacyUi387c4ee271(Object value1, Object value2) {
    return '$value1 · $value2 วัน';
  }

  @override
  String get legacyUideba3e1d0f => 'Dry-run คําอธิบาย';

  @override
  String get legacyUia7d0c36803 => 'การทําความสะอาดล่าสุด';

  @override
  String legacyUia24243eb0c(Object value1) {
    return 'ตาราง ($value1)';
  }

  @override
  String get legacyUic74a3012a0 => 'ตรวจสอบสถานะ…';

  @override
  String get legacyUie991a76914 => 'สถานะที่ไม่รู้จัก';

  @override
  String get legacyUia722bd6476 =>
      'การเติบโตของแพลตฟอร์มทั่วผู้ใช้ยานพาหนะและใบอนุญาต';

  @override
  String legacyUi852c487a99(Object value1) {
    return 'ใบอนุญาต Peak $value1';
  }

  @override
  String legacyUic44efcae53(Object value1) {
    return 'ลบ $value1 จากแพลตฟอร์ม การกระทํานี้ไม่สามารถถอนได้';
  }

  @override
  String legacyUicac4f1ac56(Object value1) {
    return '$value1 ผู้ดูแลระบบ';
  }

  @override
  String legacyUi68401f3c9e(Object value1, Object value2) {
    return 'Avg $value1 $value2 ต่อการซื้อขาย';
  }

  @override
  String get legacyUi526698fef7 => 'ไม่สามารถทําความเย็นรถ';

  @override
  String legacyUie9b7179dd3(Object value1) {
    return 'ใบสมัคร ($value1)';
  }

  @override
  String get legacyUiefd8314874 => 'ไม่สามารถปรับปรุงเอกสารได้';

  @override
  String get legacyUie214b8a299 => 'เอกสาร';

  @override
  String legacyUidb4675bc22(Object value1) {
    return 'ความสมดุล $value1';
  }

  @override
  String legacyUi16be827cb6(Object value1) {
    return 'ยานพาหนะ$value1';
  }

  @override
  String get legacyUibd5caf1601 =>
      'การติดตามถูกบล็อกโดย จํากัด ใบอนุญาตซอฟต์แวร์';

  @override
  String get legacyUid8663517be => 'ตรวจสอบล่าสุด: -';

  @override
  String get legacyUi1be0035c25 => 'ภรรยา';

  @override
  String get legacyUi5f1184f7df => 'ทั่วโลก';

  @override
  String get legacyUif5f940cfe2 => 'บันทึกอนุญาต';

  @override
  String legacyUi8a9135d5ad(Object value1) {
    return '$value1% การเก็บรวบรวม';
  }

  @override
  String legacyUi3b0c54fa00(Object value1) {
    return 'การออกแบบ $value1';
  }

  @override
  String legacyUi16ff2e7fa9(Object value1) {
    return 'ดิลโด้ $value1';
  }

  @override
  String legacyUi4956298616(Object value1, Object value2) {
    return '$value1 รถยนต์ · $value2';
  }

  @override
  String legacyUi120d777276(Object value1) {
    return 'การชําระเงิน $value1';
  }

  @override
  String legacyUi617d0ebe3d(Object value1, Object value2) {
    return '$value1 จาก $value2 แผน';
  }

  @override
  String get legacyUi25422daedb => 'รถยนต์ที่ไม่ได้รับชื่อ';

  @override
  String legacyUicbbe928bb9(Object value1) {
    return 'การครอบคลุมประจําปี: $value1';
  }

  @override
  String legacyUiec60ebb81f(Object value1) {
    return 'บริการลูกค้า: $value1';
  }

  @override
  String legacyUiced28bc228(Object value1) {
    return 'บัญชีเครดิต: $value1';
  }

  @override
  String get legacyUic1a90693df => 'การติดตามสด';

  @override
  String legacyUi4bdc33e519(Object value1, Object value2) {
    return '$value1 · $value2 วัน';
  }

  @override
  String get legacyUi889f282a7d => 'เลือกวันที่และเวลา';

  @override
  String get legacyUi83cbbbc297 => 'บันทึกการเปลี่ยนแปลงบริการ';

  @override
  String get legacyUi69feaaf8cd => 'วันที่ทั้งหมด';

  @override
  String get legacyUi0c6c4102d4 => 'ตัวเลือก';

  @override
  String legacyUic57882f9c9(Object value1) {
    return 'สถานะ: $value1';
  }

  @override
  String legacyUiae3c1f8817(Object value1) {
    return 'ส่งคําสั่งนี้ไปยัง $value1';
  }

  @override
  String legacyUic51f739b4e(Object value1) {
    return 'ผู้ใช้ที่กําหนดไว้ ($value1)';
  }

  @override
  String get legacyUibc7819b34f => 'ไม่ทราบ';

  @override
  String legacyUi46aece3259(Object value1) {
    return 'ลบ $value1 จากรถนี้';
  }

  @override
  String legacyUi3d2bb84b75(Object value1, Object value2) {
    return 'ค่าใช้จ่ายสด: $value1 $value2';
  }

  @override
  String legacyUieb3a3daafa(Object value1) {
    return 'รหัส: $value1';
  }

  @override
  String legacyUi93aa5178d6(Object value1) {
    return 'ประเภทเอกสาร: $value1';
  }

  @override
  String legacyUi0e12da1c5e(Object value1) {
    return 'ไฟล์: $value1';
  }

  @override
  String legacyUi3ce1585208(Object value1) {
    return 'การออกกําลังกาย: $value1';
  }

  @override
  String legacyUiaeafae8a12(Object value1) {
    return 'ความเห็น: $value1';
  }

  @override
  String legacyUi39d7217391(Object value1) {
    return 'ช่วงเวลา: $value1';
  }

  @override
  String legacyUi4439ddf5a2(Object value1) {
    return 'สร้าง: $value1';
  }

  @override
  String legacyUid5c6adaee3(Object value1) {
    return 'ลบ $value1 จากไดรเวอร์นี้';
  }

  @override
  String get legacyUieb7eb7a819 => 'เลือก ไฟล์';

  @override
  String get legacyUi8f8dd8dbd3 => 'ซ่อนอยู่ จาก admin';

  @override
  String get legacyUi65d06317e9 => 'ผู้ใช้ Admin สามารถดูเอกสารนี้ได้';

  @override
  String get legacyUic0e9577a75 => 'ผู้ถือเท่านั้นที่สามารถดู';

  @override
  String legacyUi864cf8bc08(Object value1) {
    return 'ความสามารถในการเข้าถึง: $value1';
  }

  @override
  String legacyUi90d40c4249(Object value1) {
    return 'รุนแรง: $value1';
  }

  @override
  String get legacyUia4d06ed284 => 'ยานพาหนะเหตุการณ์';

  @override
  String legacyUifba61e1a50(Object value1, Object value2, Object value3,
      Object value4, Object value5, Object value6) {
    return '$value1 • $value2 • ส่ง $value3 •ส่ง $value4 • retry $value5$value6';
  }

  @override
  String legacyUi9c07a085f8(Object value1, Object value2) {
    return '$value1 ของ $value2 การทําธุรกรรม';
  }

  @override
  String legacyUi26b3b5dfb3(Object value1) {
    return '$value1 การกู้คืน';
  }

  @override
  String legacyUi05563fda41(Object value1, Object value2, Object value3) {
    return 'แผน: $value1 • $value2 $value3';
  }

  @override
  String legacyUi26400a7353(Object value1, Object value2) {
    return '$value1 รถยนต์$value2 เลือก';
  }

  @override
  String legacyUi8f4ab245d3(Object value1, Object value2) {
    return 'รถยนต์รวม: $value1 $value2';
  }

  @override
  String get legacyUi493de0b548 => 'คําพูดหมดอายุ';

  @override
  String legacyUi78218dbd5f(Object value1, Object value2, Object value3) {
    return '$value1 · $value2 · $value3 วัน';
  }

  @override
  String legacyUi13e7357d18(Object value1) {
    return 'ฉันได้รับ $value1';
  }

  @override
  String get legacyUi7e72a446c4 => 'ซ่อนตัวกรองการชําระเงิน';

  @override
  String get legacyUi8f642c1d28 => 'แสดงตัวกรองการชําระเงิน';

  @override
  String legacyUi184c3f0cbb(Object value1) {
    return 'ID การทําธุรกรรม: $value1';
  }

  @override
  String legacyUi281961b9ee(Object value1) {
    return 'จํานวน: $value1';
  }

  @override
  String legacyUib40416c0af(Object value1) {
    return 'ประเภทการชําระเงิน: $value1';
  }

  @override
  String legacyUia0d65517a6(Object value1) {
    return 'วิธีการชําระเงิน: $value1';
  }

  @override
  String legacyUic2d62e9f71(Object value1) {
    return 'คําอธิบาย: $value1';
  }

  @override
  String legacyUib0f627962a(Object value1) {
    return 'ผู้ให้บริการ: $value1';
  }

  @override
  String legacyUie802a1b0a0(Object value1) {
    return 'ผู้ให้บริการ Ref: $value1';
  }

  @override
  String legacyUi2751887374(Object value1) {
    return 'จาก: $value1';
  }

  @override
  String legacyUi250106ee83(Object value1) {
    return 'ถึง: $value1';
  }

  @override
  String legacyUi5ff8e9357b(Object value1) {
    return 'บันทึกโดย: $value1';
  }

  @override
  String legacyUi7565bbdff9(Object value1) {
    return 'ยานพาหนะ$value1';
  }

  @override
  String legacyUi2b542f8050(Object value1) {
    return 'IMEI: $value1';
  }

  @override
  String legacyUi76e24a00cf(Object value1) {
    return 'แผน: $value1';
  }

  @override
  String legacyUi972db7d65e(Object value1) {
    return 'รหัสความผิดพลาด: $value1';
  }

  @override
  String legacyUif147c11396(Object value1) {
    return 'ข้อความที่ผิดพลาด: $value1';
  }

  @override
  String get legacyUic3146cdbec => 'สร้างตั๋วเพื่อเริ่มต้นการสนทนาการสนับสนุน';

  @override
  String legacyUi2cbdc50885(Object value1) {
    return 'ลบ $value1 จากบัญชีผู้ดูแลระบบนี้';
  }

  @override
  String legacyUi073ab8a05c(Object value1, Object value2) {
    return '$value1 ที่กําหนด - $value2 มี';
  }

  @override
  String legacyUidcc59f9fcf(Object value1) {
    return 'เลือก $value1';
  }

  @override
  String get legacyUi7a19b6deae => 'ไม่มีตัวเลือกที่พร้อมใช้งาน';

  @override
  String get legacyUif28cfb8eb0 => '1 ตั๋ว';

  @override
  String legacyUidf08f563b7(Object value1) {
    return 'ไฟล์ตัวเลือกได้ถึง $value1';
  }

  @override
  String get legacyUi5f2b4010d1 => '1 การชําระเงิน';

  @override
  String get legacyUi876081608a => 'การปรับปรุง - 1 รถ';

  @override
  String legacyUia034f3f5e5(Object value1) {
    return 'ประเมินรวม $value1';
  }

  @override
  String legacyUic07d143675(Object value1) {
    return 'รถยนต์ใหม่ ($value1)';
  }

  @override
  String legacyUiff384c8aa4(Object value1) {
    return 'ลบ $value1 จากผู้ใช้นี้';
  }

  @override
  String legacyUicb6d241451(Object value1, Object value2) {
    return '$value1 ไฟล์ - $value2 ประเภทผู้ใช้';
  }

  @override
  String get legacyUif63f04564a => 'Loading ประเภทผู้ใช้';

  @override
  String get legacyUi74b1d89d85 => 'เลือกไฟล์';

  @override
  String get legacyUi62783d600b => 'แสดงในเอกสารผู้ใช้';

  @override
  String get legacyUi38fc177e28 => 'ซ่อนจากผู้ใช้';

  @override
  String legacyUibce346e856(Object value1, Object value2) {
    return '$value1 ผู้ใช้$value2';
  }

  @override
  String get legacyUi674b652fca => 'เปลี่ยนวันที่';

  @override
  String get legacyUi08d0e4f72a => 'กำลังโหลด transactions…';

  @override
  String get legacyUib3a56d64d2 => 'ไม่มีธุรกรรมที่ตรงกับตัวกรองเหล่านี้';

  @override
  String get legacyUi049ac820da => 'การทํางาน…';

  @override
  String legacyUie783127bc1(Object value1) {
    return 'เข้าร่วม $value1';
  }

  @override
  String legacyUieb587f7802(Object value1) {
    return 'โปรไฟล์อัปเดต $value1';
  }

  @override
  String get legacyUi1dfc507715 =>
      'การอ้างอิง Country และ Mobile Prefix ไม่สามารถใช้ได้ คุณยังสามารถแก้ไขด้วยตนเอง';

  @override
  String get legacyUia7c1498ab2 =>
      'คุณสมัครสมาชิกเพื่อรับการแจ้งเตือนทางอีเมลโปรไฟล์';

  @override
  String get legacyUi77653a7db4 =>
      'ลงทะเบียนเพื่อรับการอัปเดตโปรไฟล์และอีเมลบัญชี';

  @override
  String get legacyUid3b8add13e => 'ตัวเลือกที่ไม่มี';

  @override
  String legacyUi08b544b680(Object value1) {
    return 'ขับเคลื่อน $value1';
  }

  @override
  String legacyUi6c783ae69f(Object value1) {
    return 'แสดง 10 จาก $value1 การแจ้งเตือนล่าสุด';
  }

  @override
  String get legacyUi45ef37a941 => 'ไม่มีการส่งข้อความ';

  @override
  String get legacyUia2ae39a298 => 'ช่องไม่รู้จัก';

  @override
  String get legacyUiceafde86d6 => 'การส่ง';

  @override
  String get legacyUi46cefb25e2 => 'ส่งคําสั่ง';

  @override
  String legacyUib3d1704245(Object value1) {
    return 'หน้าต่างวัน: $value1';
  }

  @override
  String legacyUi735f148a9a(Object value1) {
    return 'ประเภท: $value1';
  }

  @override
  String legacyUi828a91effc(Object value1, Object value2, Object value3) {
    return '$value1 ของ $value2 รถ • $value3 เลือก';
  }

  @override
  String legacyUia0ebdc2307(Object value1, Object value2, Object value3) {
    return '$value1 เห็น • $value2/$value3 โหลด';
  }

  @override
  String legacyUi1d483a1343(Object value1) {
    return 'ลบ $value1 จาก subuser นี้?';
  }

  @override
  String legacyUi02b84d460d(Object value1) {
    return '$value1 มีให้เลือก';
  }

  @override
  String get legacyUi65ad788d45 => 'แผนที่ไม่สามารถใช้ได้';

  @override
  String get legacyUi7bb4f2808b =>
      'ผู้ใช้ Sub สามารถเข้าถึงยานพาหนะที่ได้รับอนุญาต';

  @override
  String get legacyUi26b21a0d91 => 'ผู้ใช้ Sub มีความผิดปกติ';

  @override
  String legacyUibceb1630f0(Object value1, Object value2) {
    return '$value1 ไฟล์ - $value2 ประเภทเอกสาร';
  }

  @override
  String get legacyUi107b9056eb => 'ประเภทของคนขับรถโหลด';

  @override
  String legacyUifd7e37cf51(Object value1, Object value2) {
    return '$value1 ของ $value2 คนขับรถ';
  }

  @override
  String legacyUi14b274c7ae(Object value1, Object value2) {
    return '$value1 ของ $value2 รถยนต์';
  }

  @override
  String legacyUi79a100acf7(Object value1) {
    return 'การลบ $value1';
  }

  @override
  String legacyUi26875fe2e3(Object value1, Object value2) {
    return '$value1 ไฟล์ - $value2 ประเภทยานพาหนะ';
  }

  @override
  String legacyUi7970bd3e0b(Object value1) {
    return '$value1 ไม่สามารถโหลดได้';
  }

  @override
  String get legacyUi5eaf2646c3 => 'ประเภทยานพาหนะโหลด';

  @override
  String get legacyUi6ca60537ae => 'แสดงในเอกสารยานพาหนะ';

  @override
  String get legacyUi4e3d045a97 => 'ซ่อนจากผู้ใช้';

  @override
  String get legacyUid3ce77345e => 'ประวัติของเซ็นเซอร์';

  @override
  String legacyUi5aba89cd2f(Object value1) {
    return '$value1 หมายเลขจุด';
  }

  @override
  String get legacyUie86a33f16a => 'ทั้งหมด Geofences';

  @override
  String legacyUi5321a316d0(Object value1) {
    return 'แหล่งที่มา: $value1';
  }

  @override
  String legacyUifabeb88d9c(Object value1) {
    return 'ใช้ $value1 เลือก';
  }

  @override
  String legacyUi343ceded71(Object value1) {
    return 'เหตุการณ์โดย Geofence (Top $value1)';
  }

  @override
  String legacyUide36170209(Object value1) {
    return 'ประเภทการเตือนภัย (Top $value1)';
  }

  @override
  String legacyUi019e5212ef(Object value1, Object value2) {
    return '$value1 km/h ( จํากัด $value2)';
  }

  @override
  String legacyUicaae0add4a(Object value1, Object value2) {
    return '$value1 วันที่ใช้งาน$value2';
  }

  @override
  String legacyUi7911e1ad0c(Object value1, Object value2) {
    return '$value1 ผล$value2';
  }

  @override
  String legacyUi15b175bbc9(Object value1) {
    return 'สร้างขึ้นเมื่อ $value1';
  }

  @override
  String legacyUi92a50db48d(Object value1) {
    return 'รายงานการส่งออก $value1';
  }

  @override
  String legacyUida6472ea1a(Object value1) {
    return 'ทั้ง $value1 รถจะรวม';
  }

  @override
  String get legacyUib0c379b2f8 => 'เลือกกลุ่มยานพาหนะ';

  @override
  String get legacyUi23d6943e8b => 'เลือกยานพาหนะ';

  @override
  String legacyUi47b7508acb(Object value1) {
    return 'เหล่านี้ ($value1)';
  }

  @override
  String legacyUid495bed9d8(Object value1) {
    return 'เลือกทั้งหมดที่มองเห็นได้ ($value1)';
  }

  @override
  String legacyUi096909f019(Object value1, Object value2) {
    return '$value1 รถยนต์$value2';
  }

  @override
  String legacyUie003b8a491(Object value1) {
    return 'แม็กซ์ $value1 วันสําหรับประเภทรายงานนี้';
  }

  @override
  String legacyUif386fe6e70(Object value1) {
    return 'สัญญาณที่ชัดเจน ($value1)';
  }

  @override
  String get legacyUi706049c6a9 => 'เลือกเซ็นเซอร์';

  @override
  String legacyUi2841c7f501(Object value1) {
    return 'ไม่มีข้อความที่พบสําหรับ \"$value1\"';
  }

  @override
  String legacyUi8002c1aa36(Object value1) {
    return 'เวลาใช้ $value1';
  }

  @override
  String legacyUieaa190f343(Object value1) {
    return '$value1 อนุญาต';
  }

  @override
  String legacyUidc179fe07f(Object value1) {
    return 'ขีด จํากัด ความเร็วต้องมีอย่างน้อย 1 $value1';
  }

  @override
  String legacyUi11003e8471(Object value1) {
    return '$value1 ช่องการจัดส่ง';
  }

  @override
  String legacyUidc7454d672(Object value1) {
    return 'บันทึกล่าสุด $value1';
  }

  @override
  String get legacyUi7968beb979 => 'รหัส -';

  @override
  String legacyUi0528ad37c9(Object value1, Object value2) {
    return '$value1 ของ $value2 ลิงค์';
  }

  @override
  String get legacyUiac2a036e38 => 'ไม่มีการดําเนินงาน';

  @override
  String legacyUi3a4361ec75(Object value1) {
    return '\"$value1\" จะถูกลบออกอย่างถาวร';
  }

  @override
  String get legacyUi50a9e13fce => 'Geofence ไม่ระบุชื่อ';

  @override
  String legacyUi760cb5d683(Object value1, Object value2) {
    return '$value1 จุด$value2';
  }

  @override
  String legacyUifa6e784713(Object value1) {
    return 'ลบ #$value1';
  }

  @override
  String legacyUi27a25269f5(Object value1) {
    return 'การปรับขนาดเล็ก ($value1 เมตร)';
  }

  @override
  String get legacyUi39706b5a17 => 'ไม่มี Geometry ยัง';

  @override
  String get legacyUi1bf6cb6c45 => 'จีเมติกพร้อม';

  @override
  String get legacyUi5d437ca98b => 'เหตุการณ์จะเปิดตัวสําหรับ geofence นี้';

  @override
  String get legacyUi6d8b4724c6 => 'Geofence ระงับ';

  @override
  String get legacyUi7e9f5c3026 => 'ดึงจุดอย่างน้อย 2 จุดบนแผนที่';

  @override
  String get legacyUi28134edb87 => 'Edit บนแผนที่';

  @override
  String get legacyUi0f873fbc31 => 'การวาดบนแผนที่';

  @override
  String legacyUi48f6c8c8ac(Object value1) {
    return '$value1 เมตร';
  }

  @override
  String legacyUicde59da67c(Object value1) {
    return '$value1 นาที';
  }

  @override
  String get legacyUi4bd1e22ea7 => 'เส้นทางที่ไม่มีชื่อ';

  @override
  String legacyUi198f442dfb(Object value1) {
    return 'แปรง $value1';
  }

  @override
  String legacyUibae08b3767(Object value1, Object value2) {
    return 'รอบ $value1: $value2';
  }

  @override
  String get legacyUi93039e609d => 'ไม่ตั้ง';

  @override
  String get legacyUid33a96e366 => 'เลือกบนแผนที่';

  @override
  String get legacyUiecd575d434 => 'เห็นได้บนแผนที่สดและเตือนความใกล้ชิด';

  @override
  String get legacyUi92a172ce15 => 'ซ่อนอยู่จากการแจ้งเตือน; เก็บอยู่ในรายการ';

  @override
  String get legacyUi8019307fe5 => 'หมายเลขรุ่น POI';

  @override
  String get legacyUid14e0c02a9 => 'การติดตามสด';

  @override
  String legacyUic814ea2b6e(Object value1) {
    return 'การให้บริการเริ่มต้น: $value1';
  }

  @override
  String legacyUic926abedfd(Object value1) {
    return 'บริการลูกค้าหมดอายุ: $value1';
  }

  @override
  String legacyUiae0052da76(Object value1) {
    return 'การครอบคลุมผู้ให้บริการหมดอายุ: $value1';
  }

  @override
  String legacyUi633ec01c21(Object value1, Object value2) {
    return '$value1 • $value2 วัน';
  }

  @override
  String get legacyUicf765512cc => 'ส่ง…';

  @override
  String get legacyUi50756f98a3 => 'การร้องขอการต่ออายุ';

  @override
  String legacyUid52adacef9(Object value1) {
    return 'คําถาม #$value1';
  }

  @override
  String get legacyUicfeb791a76 => 'การร้องขอที่หมดอายุ';

  @override
  String legacyUif0d8958371(Object value1, Object value2, Object value3,
      Object value4, Object value5) {
    return '$value1\n$value2 • $value3 วัน\n$value4 $value5\n\nผู้ดูแลระบบของคุณต้องยืนยันการชําระเงินก่อนที่จะขยายบริการ';
  }

  @override
  String get legacyUifdb17036d5 => 'OpenVTS ผู้ใช้';

  @override
  String legacyUif7e83b3f19(Object value1) {
    return 'การตั้งค่าการตั้งค่า ($value1)';
  }

  @override
  String legacyUi54e519da7f(Object value1) {
    return 'ข้อผิดพลาด: $value1';
  }

  @override
  String get legacyUi7eb29d3565 => 'วันที่ & เวลา';

  @override
  String get legacyUib1deb07e61 => 'Geofence เปิด';

  @override
  String get legacyUi1dce4bf43b => 'เปิด POI';

  @override
  String get legacyUi4a0d050737 => 'ถนนเปิด';

  @override
  String get legacyUib6bd42e4e7 => 'กำลังดำเนินการ';

  @override
  String get legacyUi91edf8aff9 => 'ใน การเดินทาง';

  @override
  String get legacyUi20c7c5522f => 'พร้อม';

  @override
  String get legacyUi0a2b58e839 => 'ไม่มีการรับรอง';

  @override
  String get legacyUi6cf3d41f08 => 'ทริปส์';

  @override
  String get legacyUif7a616a336 => 'การเข้าถึงที่ถูกบล็อก';

  @override
  String get legacyUiac7b5dd3a8 => 'ผู้รับไม่สามารถใช้ได้';

  @override
  String get legacyUi936d2e8552 => 'ปัญหายานพาหนะ';

  @override
  String get legacyUi51cea59031 => 'ปัญหาทางเดิน';

  @override
  String get legacyUia972b55b1a => 'ลักษณะปัญหาสําหรับการจัดส่ง';

  @override
  String get legacyUie0cdc02f99 => 'เวลา 12 ชั่วโมง';

  @override
  String get legacyUif910251f7c => 'เวลา 24 ชั่วโมง';

  @override
  String get legacyUi34ce147724 => 'ลาดี';

  @override
  String get legacyUida502a644e => 'ขวา ไปยัง left';

  @override
  String get legacyUiec45717e13 => 'ติดต่อ Dispatch สําหรับรายละเอียด';

  @override
  String get legacyUi8a783eb3d6 => 'การรับรองได้รับการยอมรับ';

  @override
  String get legacyUi00e1e19595 => 'เริ่มต้นการเดินทาง';

  @override
  String get legacyUi0015b1903d =>
      'ทริปมักจะเริ่มต้นจากระบบโทรเมติกยานพาหนะ ใช้ Fallback แบบคู่มือนี้เฉพาะเมื่อเริ่มการเดินทาง';

  @override
  String get legacyUib20bd98ae2 => 'เพิ่มความคิดเห็น';

  @override
  String get legacyUi42477e82cf => 'ไม่สามารถเปิดการนําทางได้';

  @override
  String get legacyUiea0bd6ff3d => 'ปิดการทํางานอย่างเต็มที่';

  @override
  String get legacyUi3d93beaa39 => 'เลือกไฟล์ที่ไม่ว่างได้ถึง 5 MB';

  @override
  String get legacyUid2085cce0d => 'เลือกไฟล์เพื่ออัปโหลด';

  @override
  String get legacyUid0193e6956 => 'เลือกประเภทเอกสาร';

  @override
  String get legacyUif378218081 => 'ใส่ตัวละครอย่างน้อย 2 ตัว';

  @override
  String get legacyUi63f72dce85 => 'เลือกไฟล์';

  @override
  String get legacyUi1255774559 => 'การรับรองวันนี้';

  @override
  String get legacyUi3528465759 => 'การสําเร็จการ trips';

  @override
  String get legacyUi28793a4155 => 'ปิดการหยุด';

  @override
  String get legacyUi1683af6ce8 => 'การหยุดพัก';

  @override
  String mobilePluralTrips(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count เที่ยว',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralBlockedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ไม่รวมรถที่ถูกบล็อก $count คัน',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralSelectedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เลือกรถแล้ว $count คัน',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralUsers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ผู้ใช้ $count คน',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralActiveDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ใช้งาน $count วัน',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralResults(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ผลลัพธ์',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รถ $count คัน',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count จุด',
    );
    return '$_temp0';
  }

  @override
  String get relativeJustNow => 'เพียงแค่ตอนนี้';

  @override
  String relativeMinutesAgo(int count) {
    return '${count}m ก่อน';
  }

  @override
  String relativeHoursAgo(int count) {
    return '$count ชั่วโมงที่ผ่านมา';
  }

  @override
  String relativeDaysAgo(int count) {
    return '${count}d ก่อน';
  }

  @override
  String get relativeYesterday => 'เมื่อวาน';

  @override
  String savingChangesForTab(String tab) {
    return 'บันทึก $tab การเปลี่ยนแปลง…';
  }

  @override
  String unsavedChangesForTab(String tab) {
    return 'คุณไม่บันทึก $tab เปลี่ยน';
  }

  @override
  String get saving => 'กำลังบันทึก…';

  @override
  String validationRequired(String field) {
    return 'จำเป็นต้องระบุ $field';
  }

  @override
  String validationAscii(String field) {
    return '$field ควรมีตัวอักษร ASCII เท่านั้น';
  }

  @override
  String validationMinCharacters(String field, int count) {
    return '$field ควรมีอย่างน้อย $count ตัวอักษร';
  }

  @override
  String validationMaxCharacters(String field, int count) {
    return '$field ควรมี $count ตัวอักษรหรือน้อยกว่า';
  }

  @override
  String validationMinDigits(String field, int count) {
    return '$field ควรมีค่าอย่างน้อย $count หมายเลข';
  }

  @override
  String validationMaxDigits(String field, int count) {
    return '$field ควรเป็น $count หมายเลขหรือน้อยกว่า';
  }

  @override
  String validationNumeric(String field) {
    return '$field ควรเป็นตัวเลข';
  }

  @override
  String validationMinimumCharacters(int count) {
    return 'หมายเลขรุ่น: $count characters';
  }

  @override
  String get validationValidEmail => 'ใส่ที่อยู่อีเมลที่มีประสิทธิภาพ';

  @override
  String get validationValidNumber => 'ใส่หมายเลขที่ถูกต้อง';

  @override
  String get validationNonnegativeCredits => 'ใบรับรองไม่สามารถเป็นลบ';

  @override
  String get validationConfirmPassword => 'กรุณายืนยันรหัสผ่าน';

  @override
  String get validationPasswordsMismatch => 'รหัสผ่านไม่ตรงกับ';

  @override
  String get validationStandardVin =>
      'VIN ควรเป็น 17 ตัวอักษรอัลฟานุค (ไม่รวม I, O, Q)';

  @override
  String get validationVinAlphanumeric => 'VIN ควรมีตัวอักษรและหมายเลขเท่านั้น';

  @override
  String get validationThisField => 'พื้นที่นี้';

  @override
  String get validationFieldSimNumber => 'หมายเลข SIM';

  @override
  String get mobileDataBackup => 'การสํารองข้อมูล';

  @override
  String get mobileEffectiveRetention => 'การเก็บรักษาที่มีประสิทธิภาพ';

  @override
  String get mobileAdministratorLimit => 'ผู้ดูแลระบบ จํากัด';

  @override
  String get mobilePolicySource => 'แหล่งที่มาของนโยบาย';

  @override
  String mobileUseAdministratorPolicy(String value1) {
    return 'ใช้นโยบายผู้ดูแลระบบ ($value1)';
  }

  @override
  String get mobileRetentionCleanupNotice =>
      'การตรวจจับระยะไกลในประวัติที่เก่ากว่าช่วงเวลาในการเก็บรักษาจะถูกลบโดยการทําความสะอาดตามกําหนด การเพิ่มการเก็บรักษาไม่สามารถกู้คืนข้อมูลที่ถูกลบได้';

  @override
  String mobileRetentionLimitError(String value1) {
    return 'ระยะเวลาในการเก็บรักษาไม่สามารถเกิน $value1 วัน';
  }

  @override
  String get mobileRetentionLoadError => 'ไม่สามารถโหลดการเก็บรักษาข้อมูล';

  @override
  String get mobileRetentionSaveError => 'ไม่สามารถบันทึกข้อมูลที่เก็บไว้';

  @override
  String get mobileRetentionSaved => 'การเก็บรักษาข้อมูลอัปเดต';

  @override
  String get mobileRetentionUnsupported =>
      'เซิร์ฟเวอร์กลับนโยบายการเก็บรักษาที่ไม่สนับสนุน การแก้ไขเป็นคนไม่สามารถทํางานได้';

  @override
  String get mobileDiscardDetailChanges => 'การเปลี่ยนแปลงจะหายไป ขั้นตอนต่อไป';

  @override
  String get mobileLiveTrackingReconnecting => 'การติดตามการเชื่อมต่อสด…';

  @override
  String get mobileLastConnection => 'การเชื่อมต่อล่าสุด';

  @override
  String get mobileTeamLoadError => 'ทีมไม่สามารถโหลดได้';

  @override
  String get mobilePermissionsLoadError => 'อนุญาตไม่สามารถโหลดได้';

  @override
  String get mobileActivityLoadError => 'กิจกรรมไม่สามารถโหลดได้';

  @override
  String get mobilePermissionsRetryError =>
      'ไม่สามารถโหลดหรือบันทึกอนุญาต โปรดลองอีกครั้ง';

  @override
  String get mobilePermissionMaps => 'แผนที่';

  @override
  String get mobilePermissionLandmarks => 'ภูมิทัศน์';

  @override
  String get mobilePermissionShareTracking => 'Share ติดตามลิงก์';

  @override
  String get mobilePrivacyPolicyLink => 'นโยบายความเป็นส่วนตัว';

  @override
  String get mobilePageLinkError => 'ไม่สามารถเปิดหน้านี้ได้ โปรดลองอีกครั้ง';

  @override
  String get mobileInvalidServerQr =>
      'รหัส QR นี้ไม่รวมเซิร์ฟเวอร์ URL ที่ถูกต้อง';

  @override
  String get mobileServerUrlUpdated => 'เซิร์ฟเวอร์ URL ปรับปรุง';

  @override
  String get mobileServerUrlSaveFailed =>
      'ไม่สามารถบันทึกเซิร์ฟเวอร์นี้ URL ลองอีกครั้ง';

  @override
  String get mobileCameraConfigureManually =>
      'กล้องไม่สามารถใช้ได้ กําหนดค่าเซิร์ฟเวอร์ URL ด้วยตนเอง';

  @override
  String get mobileScanServerQr => 'Scan Server QR รหัส';

  @override
  String get mobileServerQrInstruction =>
      'แสดงกล้องของคุณไปที่รหัส QR ซึ่งมี API URL เต็ม';

  @override
  String get mobileCameraPermissionManual =>
      'กล้องไม่สามารถใช้ได้ ตรวจสอบอนุญาตกล้องหรือกําหนดค่าด้วยตนเอง';

  @override
  String get mobileCameraUnavailableDevice =>
      'การสแกนกล้องไม่สามารถใช้ได้ในอุปกรณ์นี้';

  @override
  String get mobileConfigureManually => 'การกําหนดค่าด้วยตนเอง';

  @override
  String get mobileScanServerQrAction => 'เซิร์ฟเวอร์สแกน QR รหัส';

  @override
  String get mobileTrackingVehicleUnavailable =>
      'รถนี้ไม่สามารถใช้ได้หรือไม่ได้รับการเชื่อมโยงกับบัญชีของคุณอีกต่อไป';

  @override
  String get mobileClusterSafetyDescription =>
      'กลุ่มยานพาหนะใกล้เคียง ครั้งที่เข้าดูหนาจะถูกกลุ่มโดยอัตโนมัติเพื่อให้แผนที่ตอบสนองได้';

  @override
  String get mobileWaitingForVehicle => 'การรอรถ…';

  @override
  String get mobileLicenseTrackingBlocked =>
      'ติดตามไม่สามารถใช้ได้: ใบอนุญาตถูกบล็อก';

  @override
  String get mobileServiceTrackingBlocked =>
      'ติดตามไม่สามารถใช้ได้: บริการถูกบล็อก';

  @override
  String get mobileNoTrackingDevice => 'ไม่มีอุปกรณ์ติดตามที่กําหนด';

  @override
  String get mobileVehicleTracking => 'การติดตามยานพาหนะ';

  @override
  String get mobileLastGps => 'GPS ครั้งที่เข้าดู';

  @override
  String get mobileCurrentMonthTransactionsEmpty => 'ไม่มีธุรกรรมในเดือนนี้';

  @override
  String get mobileViewAllHistory => 'ดูประวัติศาสตร์ทั้งหมด';

  @override
  String get mobileTrackVehicle => 'รถบรรทุก';

  @override
  String get mobileGpsTimeUnavailable =>
      'GPS เวลาการทําเครื่องหมายไม่สามารถใช้ได้';

  @override
  String get mobileWaitingGps => 'การรอการตั้งค่า GPS';

  @override
  String get mobileLiveConnectionConnected => 'การเชื่อมต่อแบบสด';

  @override
  String get mobilePauseFollowVehicle => 'ปิดเวลาติดตามรถ';

  @override
  String get mobileFollowVehicle => 'ติดตามรถ';

  @override
  String get mobileVehicleNoLocation => 'รถนี้ยังไม่มีที่ตั้งที่ถูกต้อง';

  @override
  String get mobileLoadingVehicle => 'รถบรรทุก…';

  @override
  String get mobileVehicleLoadRetry => 'ไม่สามารถโหลดยานพาหนะนี้ ระยํา';

  @override
  String get mobileErrorSessionExpired =>
      'การประชุมของคุณหมดอายุ กรุณาลงนามอีกครั้ง';

  @override
  String get mobileErrorAccessDenied => 'คุณไม่มีการเข้าถึงข้อมูลนี้';

  @override
  String get mobileErrorUnavailable => 'ข้อมูลนี้ไม่สามารถใช้ได้อีกต่อไป';

  @override
  String get mobileErrorTimeout => 'การร้องขอออกเวลา โปรดลองอีกครั้ง';

  @override
  String get mobileErrorRateLimit =>
      'การร้องขอมากเกินไป โปรดรอชั่วโมงและลองอีกครั้ง';

  @override
  String get mobileErrorServiceUnavailable =>
      'ข้อมูลนี้ไม่ได้ใช้ได้ชั่วคราว โปรดลองอีกครั้งในภายหลัง';

  @override
  String get mobileErrorConnection =>
      'ไม่สามารถเชื่อมต่อได้ ตรวจสอบการเชื่อมต่ออินเทอร์เน็ตของคุณและลองอีกครั้ง';

  @override
  String get mobileErrorSecureConnection =>
      'ไม่สามารถสร้างการเชื่อมต่อที่ปลอดภัยได้ โปรดลองอีกครั้งในภายหลัง';

  @override
  String get mobileErrorCancelled => 'การร้องขอถูกยกเลิก โปรดลองอีกครั้ง';

  @override
  String get mobileErrorRequest =>
      'ไม่สามารถดําเนินการตามคําขอ โปรดลองอีกครั้ง';

  @override
  String get mobileErrorTimeZone =>
      'ไม่สามารถตรวจจับโซนเวลาของคุณได้ เปิดแอพใหม่และลองอีกครั้ง';

  @override
  String get adminLogBilling => 'การเรียกเก็บเงิน';

  @override
  String get adminAddDevice => 'เพิ่ม อุปกรณ์';

  @override
  String get mobileBlockedOnPage => 'บล็อกบนหน้า';

  @override
  String get mobileExpiringOnPage => 'การหมดอายุบนหน้า';

  @override
  String get validationAccountNameLetter => 'ชื่อต้องมีอย่างน้อยหนึ่งตัวอักษร';

  @override
  String get validationAccountNameCharacters => 'ชื่อมีตัวอักษรที่ไม่ถูกต้อง';

  @override
  String get validationAccountNameSpaces =>
      'ชื่อไม่สามารถมีช่องว่างที่ต่อเนื่อง';

  @override
  String get validationAccountUsernameLetter =>
      'ชื่อผู้ใช้ต้องมีอย่างน้อยหนึ่งตัวอักษร';

  @override
  String get validationAccountUsernameCharacters =>
      'ชื่อผู้ใช้มีตัวอักษรที่ไม่ถูกต้อง';

  @override
  String get validationAccountAddressText => 'ที่อยู่มีข้อความที่ไม่ถูกต้อง';

  @override
  String get validationAccountPostal => 'ใส่รหัส postal ที่ถูกต้อง';

  @override
  String get mobileCreateDriverError => 'ไม่สามารถสร้างไดรเวอร์ได้';

  @override
  String get mobileCreateSubuserError => 'ไม่สามารถสร้าง subuser ได้';

  @override
  String get mobileLabelErrorRetry => 'ลองอีกครั้ง';

  @override
  String get mobileLabelLoadMore => 'โหลดเพิ่มเติม';

  @override
  String get mobileLabelDateEnd => 'วันที่สิ้นสุด';

  @override
  String get mobileLabelValidationScopeRequired =>
      'โปรดเลือก อย่างน้อย one ยานพาหนะ';

  @override
  String get mobileLabelFilterAlertSeverity => 'ความรุนแรง';

  @override
  String get mobileLabelFilterAlertAckAcknowledged => 'การยอมรับ';

  @override
  String get mobileLabelFilterLogsCategory => 'หมวดหมู่';

  @override
  String get mobileLabelFilterSensorSensor => 'เซนเซอร์';

  @override
  String get mobileLabelCatalogDetailsTitle => 'รายละเอียดรถ';

  @override
  String get mobileLabelCatalogOverspeedTitle => 'ความเร็วเกินกำหนด';

  @override
  String get mobileLabelCatalogGeofenceTitle => 'ขอบเขตภูมิศาสตร์';

  @override
  String get mobileLabelCatalogSensorTitle => 'เซนเซอร์';

  @override
  String get mobileLabelKpiEngineHours => 'มอเตอร์ชั่วโมง';

  @override
  String get mobileLabelKpiCritical => 'ความสําคัญ';

  @override
  String get mobileLabelKpiAcknowledged => 'การยอมรับ';

  @override
  String get mobileLabelDetailCopied => 'คัดลอก';

  @override
  String get mobileLabelDetailCopy => 'คัดลอก';

  @override
  String get mobileConfigureSensor => 'การกําหนดค่าเซ็นเซอร์';

  @override
  String get mobileCommandType => 'ประเภทคําสั่ง';

  @override
  String get mobileCommandFields => 'เปลี่ยนผู้ถือตําแหน่งคําสั่งก่อนส่ง';

  @override
  String get backendDiskPool => 'พื้นหลังสระว่ายน้ําดิสก์';

  @override
  String get listenerDiskPool => 'ลําดับเสียงสลักเกลียว';

  @override
  String get diskPoolData => 'ข้อมูล Disk Pool';

  @override
  String get poolUnavailable => 'ค่าใช้จ่ายไม่สามารถใช้ได้';

  @override
  String get poolPending => 'บันทึกที่คาดว่าจะดําเนินการ';

  @override
  String get jobVehicleId => 'ID รถยนต์';

  @override
  String get jobDistance => 'ระยะทาง';

  @override
  String get jobMoving => 'กำลังวิ่ง';

  @override
  String get jobTrips => 'เที่ยวเดินทาง';

  @override
  String get jobStatus => 'สถานะ';

  @override
  String get jobVehicle => 'รถ';

  @override
  String get jobVelocity => 'ความเร็ว';

  @override
  String get jobEngine => 'เครื่องยนต์';

  @override
  String get jobIdle => 'จอดติดเครื่อง';

  @override
  String get jobStopped => 'หยุดรถ';

  @override
  String get jobAlerts => 'การแจ้งเตือน';

  @override
  String get jobType => 'ประเภท';

  @override
  String get jobTop => 'ความเร็วสูงสุด';

  @override
  String get jobAverage => 'ความเร็วเฉลี่ย';

  @override
  String get jobStart => 'เริ่ม';

  @override
  String get jobEnd => 'ปลาย';

  @override
  String get jobLocation => 'สถานที่ตั้ง';

  @override
  String get jobDriver => 'คนขับ';

  @override
  String get jobTimestamp => 'วันที่และเวลา';

  @override
  String get jobCreateError => 'ไม่สามารถสร้างรายงานได้';

  @override
  String get jobSeeSaved => 'ดูรายงานที่บันทึกไว้';

  @override
  String get jobSpeedLimit => 'ความเร็ว จํากัด';

  @override
  String get jobUnavailable => 'การเลือกไม่สามารถใช้ได้อีกต่อไป';

  @override
  String get mobileAcknowledgement => 'การยอมรับ';

  @override
  String get fleetAllLabel => 'ทั้งหมด';

  @override
  String get fleetTimeline => 'ระยะเวลา';

  @override
  String get homeVersion => 'เวอร์ชัน';

  @override
  String get jobEmptyPlan => 'ไม่มีการรับรองในระยะเวลานี้';

  @override
  String get jobEventTime => 'เวลากิจกรรม';

  @override
  String get jobLast => 'อัพเดทล่าสุด';

  @override
  String get jobGaps => 'รายงานข้อบกพร่อง';

  @override
  String get jobIgnition => 'สวิตช์กุญแจ';

  @override
  String get jobPacketType => 'ชนิดแพ็คเก็ต';

  @override
  String get jobNotes => 'หมายเหตุ';

  @override
  String get jobLocalTime => 'เวลาที่แสดงในเวลาท้องถิ่นของอุปกรณ์';

  @override
  String get jobZone => 'ช่วงเวลา';

  @override
  String get jobYes => 'ใช่';

  @override
  String get jobNo => 'ไม่';

  @override
  String get jobLoadError => 'ไม่สามารถโหลดรายงานได้';

  @override
  String get mapFloat => 'แผนที่การบินเปิด';

  @override
  String get mapFloatError =>
      'ไม่สามารถเปิดแผนที่ลอยได้ ตรวจสอบอนุญาตภาพในรูปภาพสําหรับ OpenVTS ในการตั้งค่า Android';

  @override
  String get cameraLive => 'วิดีโอสด';

  @override
  String get cameraLiveBadge => 'สด';

  @override
  String get cameraOffline =>
      'Dashcam ออฟไลน์ เชื่อมต่อใหม่เพื่อดูวิดีโอสดหรือบันทึก';

  @override
  String get cameraReplayFailed =>
      'ไม่สามารถโหลดบันทึกได้ ตรวจสอบการเชื่อมต่อและลองอีกครั้ง';

  @override
  String get cameraMute => 'ปิดเสียง';

  @override
  String get cameraUnmute => 'เปิดเสียง';

  @override
  String get cameraVolume => 'ระดับเสียงวิดีโอ';

  @override
  String get cameraTalk => 'พูดคุยกับคนขับ';

  @override
  String get cameraStopTalk => 'ปิดไมโครโฟน';

  @override
  String get cameraMicPermission =>
      'อนุญาตให้เข้าถึงไมโครโฟนในเมนูตั้งค่าเพื่อพูดคุยกับคนขับรถ';

  @override
  String get cameraTalkFailed => 'Intercom ไม่สามารถใช้ได้ ไมโครโฟนปิด';

  @override
  String get cameraResize => 'ลากเพื่อปรับขนาด';

  @override
  String get cameraMove => 'ลากเพื่อย้ายวิดีโอ';

  @override
  String get cameraSpeed => 'ความเร็วในการเล่น';

  @override
  String get cameraReconnect => 'การเชื่อมต่อ…';

  @override
  String get cameraChannel => 'ช่อง';

  @override
  String get cameraAddWindow => 'เปิดช่องในหน้าต่างใหม่';

  @override
  String get cameraFloat => 'เปิดวิดีโอแบบภาพซ้อนภาพ';

  @override
  String get cameraFloatError =>
      'ไม่สามารถเปิดวิดีโอลอยได้ ตรวจสอบอนุญาตภาพในรูปภาพสําหรับ OpenVTS ในการตั้งค่า Android';

  @override
  String get cameraShowWindow => 'นําหน้าต่างไปด้านหน้า';

  @override
  String cameraWindowLimit(int count) {
    return 'สามารถเปิดหน้าต่างวิดีโอได้ถึง $count วิดีโอพร้อมกัน ปิดหน้าต่างเพื่อเปิดช่องทางอื่น';
  }

  @override
  String get cameraWait => 'การเชื่อมต่อกับกล้อง…';

  @override
  String get cameraRecordingWait => 'การโหลดบันทึก…';

  @override
  String get cameraNoFrames =>
      'ไม่มีวิดีโอจาก Dashcam ตรวจสอบการเชื่อมต่อและรีท';

  @override
  String get cameraPaused => 'วิดีโอหยุดขณะที่แอปพลิเคชันอยู่ในพื้นหลัง';

  @override
  String get cameraFailed =>
      'วิดีโอสดไม่สามารถใช้ได้ ตรวจสอบกล้องและการเข้าถึงของคุณ';

  @override
  String get cameraReplay => 'ดูวิดีโอย้อนหลัง';

  @override
  String get cameraRange => 'เลือกช่วงเวลาที่ผ่านไปถึง 24 ชั่วโมง';

  @override
  String get cameraNoVideo =>
      'ไม่มีบันทึกสําหรับเวลาและคุณภาพนี้ ลองเวลาหรือคุณภาพอื่น ๆ';

  @override
  String get cameraBusy =>
      'กล้องที่ใช้งานอยู่หรือออฟไลน์ ปิดหน้าต่างอื่น ๆ ที่ใช้งานอยู่หรือเล่นซ้ําและลองอีกครั้ง';

  @override
  String get cameraReplayEnd => 'การปิดการบันทึกที่เลือก';

  @override
  String get cameraPlay => 'เล่นวิดีโอ';

  @override
  String get cameraExpand => 'เต็มหน้าจอ';

  @override
  String get cameraShrink => 'ออกจากเต็มหน้าจอ';

  @override
  String get cameraQuality => 'คุณภาพการบันทึก';

  @override
  String get cameraOptimized => 'การเพิ่มประสิทธิภาพ';

  @override
  String get mapReplayLabel => 'ดูย้อนหลัง';

  @override
  String get mapEventsLabel => 'เหตุการณ์';
}
