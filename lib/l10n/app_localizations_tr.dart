// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get networkOffline => 'internet bağlantısı yok';

  @override
  String get shareTrackAction => 'Paylaş';

  @override
  String get shareTrackFailure => 'Bu bağlantıyı paylaşamıyorum.';

  @override
  String get fleetRunningFor => 'koşmak için';

  @override
  String get fleetStoppedFor => 'durdurulan için';

  @override
  String get fleetHistoryChooseDay =>
      'Rota, durakları ve zaman çizelgesi görmek için bir gün seçin.';

  @override
  String get fleetHistorySelectDate => 'seç tarih';

  @override
  String get fleetHistoryEmptyDay => 'Bu gün için tarih yok.';

  @override
  String get fleetHistoryRouteSaved => 'Kurtarma Yolları';

  @override
  String get fleetHistoryOptions => 'Tarih Seçenekleri';

  @override
  String get fleetHistoryFilters => 'Stop ve Overspeed';

  @override
  String get fleetHistorySaveRoute => 'Yolunu Kurtarma';

  @override
  String get fleetHistoryExports => 'Tam Tarih Ekspor';

  @override
  String get fleetHistoryExportRequestFailed =>
      'İhracat talebi tamamlanamıyor. Tekrar deneyin';

  @override
  String get fleetHistoryCancelExport => 'ihracat iptal';

  @override
  String get fleetHistoryDownload => 'indir';

  @override
  String get fleetHistoryRows => 'satırlar';

  @override
  String get fleetHistorySaveFailed => 'Yolunu kurtaramadı.';

  @override
  String get fleetHistoryExportFailed => 'Tarih ihracat yapamıyor.';

  @override
  String get fleetHistoryStartPoint => 'Başlangıç Noktası';

  @override
  String get fleetHistoryEndPoint => 'Son nokta';

  @override
  String get fleetHistoryMinimum => 'Minimum Duraklama (min)';

  @override
  String get fleetHistoryData => 'Data ile';

  @override
  String get fleetHistoryProvisional => 'geçici';

  @override
  String get fleetHistoryEstimated => 'tahmin edilen';

  @override
  String get fleetHistoryAverage => 'Avg Hız';

  @override
  String get fleetHistoryMaximum => 'Max Hız';

  @override
  String get fleetHistoryDurations => 'Durumlar';

  @override
  String get fleetHistoryMinStop => 'Benim durdum';

  @override
  String get fleetVehicleDetails => 'Araç bilgileri';

  @override
  String get fleetSpeed => 'Hız';

  @override
  String get fleetFrom => 'Başlangıç';

  @override
  String get fleetTo => 'Bitiş';

  @override
  String get fleetEventDetails => 'olay detaylar';

  @override
  String get jobR01 => 'Araç Kullanımı ve Etkinliği';

  @override
  String get jobR02 => 'TRIP Raporu';

  @override
  String get jobR03 => 'Landmark Raporu';

  @override
  String get jobR04 => 'Raporlama Hızlandırma';

  @override
  String get jobR05 => 'Zamanlama Raporu';

  @override
  String get jobR06 => 'Sensör Raporu';

  @override
  String get jobR07 => 'Uyarı Raporu';

  @override
  String get jobR08 => 'Logs Raporu';

  @override
  String get jobR09 => 'GPS Kaliteli ve Güvenli';

  @override
  String get jobR10 => 'Sürücü Davranışları ve Güvenlik';

  @override
  String get jobR11 => 'Kullanıcı Aktivitesi Raporu';

  @override
  String get jobR12 => 'Planlı vs Gerçek Rapor';

  @override
  String get jobR13 => 'Gemi Yönetimi Özetleri';

  @override
  String get jobSaved => 'Kurtarılan raporlar';

  @override
  String get jobAvailable => 'Mevcut Raporlar';

  @override
  String get jobNoSaved => 'Henüz kurtarılmamış raporlar';

  @override
  String get jobQueued => 'Çekiliş';

  @override
  String get jobRunning => 'Generasyon';

  @override
  String get jobCancelling => 'iptal etmek';

  @override
  String get jobCancelled => 'iptal edildi';

  @override
  String get jobFailed => 'Başarısız';

  @override
  String get jobComplete => 'Tamamlandı';

  @override
  String get jobDaily => 'Günlük Zaman Penceri';

  @override
  String get jobAdvanced => 'Raporlama ayarları';

  @override
  String get jobMine => 'Benim aktivitelerim';

  @override
  String get jobEveryone => 'Tüm Kullanıcılar İzin Veriyor';

  @override
  String get jobPlaces => 'Geofence ve Yerler';

  @override
  String get jobRadius => 'POI Tırnak (m)';

  @override
  String get jobSensor => 'Sensörler';

  @override
  String get jobMin => 'Minimum olarak';

  @override
  String get jobMax => 'Maksimum';

  @override
  String get jobGap => 'Raporlama Çözümleri (min)';

  @override
  String get jobDelay => 'Geçici (minimum)';

  @override
  String get jobQuiet => 'Hiçbir bilgi (h)';

  @override
  String get jobJump => 'Yürüyüş Yeri (km/h)';

  @override
  String get jobDrift => 'GPS Çıkış (m)';

  @override
  String get jobReview => 'Seçim, tarih ve sınırları kontrol edin.';

  @override
  String get jobNarrow => 'Daha fazla maç görmek için aramanızı düzeltin.';

  @override
  String get jobJourney => 'Seyahat Görüntüleri';

  @override
  String get jobRoute => 'Yolculuk';

  @override
  String get jobDelete => 'Bu kaydedilen raporu silin?';

  @override
  String get jobCancel => 'Raporlu bir raporu iptal etmek mi?';

  @override
  String get jobCheck =>
      'Yeniden oluşturmadan önce kaydedilen raporları kontrol edin.';

  @override
  String get jobFull => 'Tam Raporlu Ekspor';

  @override
  String get jobResults => 'sonuçlar';

  @override
  String get jobRecords => 'Rekorları';

  @override
  String get jobSpeed => 'Hız sınırı (km/h)';

  @override
  String get jobDeviceTime => 'Zaman Çerçevesi Device';

  @override
  String get jobPrevious => 'Önceki Sayfa';

  @override
  String get jobNext => 'Sonraki Sayfa';

  @override
  String get jobActive =>
      'Arka planda üretmek. Kurtarılmış raporlardan geri dönebilirsiniz.';

  @override
  String get fleetHourUnit => 'h';

  @override
  String get fleetSecondUnit => 's';

  @override
  String get fleetList => 'Liste';

  @override
  String get fleetIdle => 'Rölantide';

  @override
  String get fleetNoData => 'hayır veri';

  @override
  String get fleetSearch => 'Arama Adı veya Plaka';

  @override
  String get fleetRestricted => 'Sınırlı';

  @override
  String get fleetNotReported => 'henüz update yok';

  @override
  String get fleetSpeedUnit => 'km/h';

  @override
  String get fleetDistanceToday => 'Bugünkü mesafe';

  @override
  String get fleetEngineOn => 'Kontak açık';

  @override
  String get fleetEngineOff => 'Kontak kapalı';

  @override
  String get fleetUpdated => 'Son güncellemeler';

  @override
  String get fleetAllApps => 'Tüm Apps';

  @override
  String get fleetOpenMap => 'Açık Harita';

  @override
  String get fleetResetFilters => 'Filtre açık';

  @override
  String get date => 'Tarih';

  @override
  String get time => 'Zaman';

  @override
  String get direction => 'yönü';

  @override
  String get units => 'Birimler';

  @override
  String get appTitle => 'OpenVTS';

  @override
  String get settings => 'Ayarlar';

  @override
  String get localization => 'yerelleştirme';

  @override
  String get language => 'Dil';

  @override
  String get theme => 'Tema';

  @override
  String get dateFormat => 'Tarih biçimi';

  @override
  String get timeFormat => 'Saat biçimi';

  @override
  String get timezone => 'Saat dilimi';

  @override
  String get use24Hour => '24 saatlik zaman';

  @override
  String get save => 'Kaydet';

  @override
  String get cancel => 'İptal';

  @override
  String get edit => 'Düzenle';

  @override
  String get search => 'Ara';

  @override
  String get delete => 'Sil';

  @override
  String get reset => 'Sıfırla';

  @override
  String get close => 'Kapat';

  @override
  String get back => 'Geri';

  @override
  String get next => 'İleri';

  @override
  String get prev => 'Önceki İçerik';

  @override
  String get loading => 'Yükleniyor…';

  @override
  String get error => 'Hata';

  @override
  String get success => 'Başarılı';

  @override
  String get warning => 'Uyarı';

  @override
  String get light => 'Açık';

  @override
  String get dark => 'Koyu';

  @override
  String get system => 'sistem';

  @override
  String get en => 'İngilizce';

  @override
  String get hi => 'Hintli';

  @override
  String get ar => 'Arapça';

  @override
  String get es => 'İspanyolca';

  @override
  String get fr => 'Fransızca';

  @override
  String get pt => 'Portekizce';

  @override
  String get profile => 'Profil';

  @override
  String get logout => 'Çıkış yap';

  @override
  String get login => 'Giriş yap';

  @override
  String get register => 'Kayıt ol';

  @override
  String get administrators => 'Yöneticiler';

  @override
  String get payments => 'Ödemeler';

  @override
  String get support => 'Destek';

  @override
  String get tickets => 'talepler';

  @override
  String get home => 'Ana sayfa';

  @override
  String get dashboard => 'Genel bakış';

  @override
  String get keepEditing => 'Editörlük yapmaya devam';

  @override
  String get discardChanges => 'Değişiklikler Destek';

  @override
  String get unsavedChanges => 'Değişmeyen değişiklikler';

  @override
  String get refresh => 'Yenile';

  @override
  String get selectLanguage => 'Dil seçin';

  @override
  String get selectTheme => 'Seçilen Konu';

  @override
  String get selectDateFormat => 'Tarih biçimini seçin';

  @override
  String get selectTimeFormat => 'Zaman Formatı Seçin';

  @override
  String get selectTimezone => 'Saat dilimi seçin';

  @override
  String previewDate(String date) {
    return 'Önceki İçerikBölüm: $date';
  }

  @override
  String previewTime(String time) {
    return 'Önceki İçerikBölüm: $time';
  }

  @override
  String get settingsUpdated => 'Settings Update Yapıldı';

  @override
  String get profileUpdated => 'profil güncellendi';

  @override
  String get localizationUpdated => 'Lokalizasyon ayarları güncellenmiştir';

  @override
  String get failedToUpdate => 'Güncelleme yapamıyorum. Lütfen tekrar deneyin.';

  @override
  String get noData => 'Bilgi yok mevcut';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get confirmDiscard => 'Kayıp değişiklikler mi yoksa?';

  @override
  String confirmDiscardMessage(String tab) {
    return '$tab Yorum Yapılmamış Oldu. Bu değişiklikleri kaybedecek olanlar var.';
  }

  @override
  String get reportsTitle => 'Raporlar';

  @override
  String get reportsSearchHint => 'Arama raporları…';

  @override
  String reportsNoResultsFor(Object query) {
    return '\"$query\" için hiçbir mesaj bulunamadı';
  }

  @override
  String get reportsGenerate => 'Rapor oluşturma';

  @override
  String get reportsGenerating => 'Üretmek…';

  @override
  String get reportsReset => 'Sıfırla';

  @override
  String get reportsNoResults =>
      'Seçilen filtreler için hiçbir sonuç bulunamadı.';

  @override
  String get reportsScopeAll => 'All araç';

  @override
  String get reportsScopeSingle => 'Tek araç';

  @override
  String get reportsScopeMultiple => 'Çoklu Araçlar';

  @override
  String get reportsScopeGroup => 'Grupları';

  @override
  String get reportsScopeSelectVehicle => 'Araç seçin';

  @override
  String get reportsScopeSelectVehicles => 'Seçilen araçlar';

  @override
  String get reportsScopeSelectGroup => 'Seçilen Grup';

  @override
  String get reportsScopeSearchHint => 'Arama adı, plaka veya IMEI…';

  @override
  String get reportsScopeDone => 'Bitti';

  @override
  String reportsScopeNVehiclesSelected(Object count) {
    return '$count araç seçili';
  }

  @override
  String get reportsDateFrom => 'Başlat';

  @override
  String get reportsDateTo => 'Sonuç';

  @override
  String get adminRole => 'Yönetici';

  @override
  String get users => 'Kullanıcılar';

  @override
  String get vehicles => 'Araçlar';

  @override
  String get drivers => 'Sürücüler';

  @override
  String get team => 'Ekip';

  @override
  String get inventory => 'Envanter';

  @override
  String get map => 'Harita';

  @override
  String get transactions => 'İşlemler';

  @override
  String get calendar => 'Takvim';

  @override
  String get logs => 'Kayıtlar';

  @override
  String get plans => 'planlar';

  @override
  String get roles => 'roller';

  @override
  String get smtp => 'SMTP';

  @override
  String get settingsDescription =>
      'Profili, konumlandırma ve SMTP ayarları yönetin.';

  @override
  String get localizationDescription =>
      'Dil, tarih/saat, birimler ve varsayılan harita odaklanma.';

  @override
  String get whiteLabel => 'beyaz etiket';

  @override
  String get saveChanges => 'Değişiklikleri kaydet';

  @override
  String get textDirection => 'Metin yönü';

  @override
  String get languageAndDirection => 'Dil ve yönlendirme';

  @override
  String get languageAndDirectionSubtitle => 'Dil ve metin yönü ile ilgili.';

  @override
  String get dateAndTime => 'Tarih & Zaman';

  @override
  String get dateAndTimeSubtitle =>
      'Tarih biçimi, zaman tarzı ve zaman dilimi.';

  @override
  String get unitsAndTheme => 'Birlikler & Tema';

  @override
  String get unitsAndThemeSubtitle => 'Uzaklık birimleri ve app görünüm.';

  @override
  String get defaultMapFocus => 'Default Map Focus Kullanımı';

  @override
  String get defaultMapFocusSubtitle => 'İlk haritalar ve zoom seviyeleri.';

  @override
  String get couldNotLoadLocalization => 'Lokalizasyon yapamıyorum.';

  @override
  String get localizationSaved => 'Yerleşim kurtarma';

  @override
  String get quickPresets => 'Hızlı Önlemler';

  @override
  String get settingsHeaderSubtitle =>
      'Profil, Branding, Mail, Lokalizasyon ve Platform Tercihleri.';

  @override
  String get localizationPreview => 'Lokalizasyon Önizleme';

  @override
  String get latitude => 'enlem';

  @override
  String get longitude => 'boylam';

  @override
  String get mapZoom => 'Zoom Haritası';

  @override
  String get mapCenter => 'Harita merkezi';

  @override
  String get kilometers => 'Kilometre';

  @override
  String get miles => 'Mil';

  @override
  String get latitudeRequired => 'Latitude gerektirir.';

  @override
  String get validLatitude => 'Uygun bir genişlik girin.';

  @override
  String get latitudeRange => 'enlem gerekir be arasında -90 and 90.';

  @override
  String get longitudeRequired => 'Uzunluk gerektirir.';

  @override
  String get validLongitude => 'Uygun bir uzunluk girin.';

  @override
  String get longitudeRange => 'boylam gerekir be arasında -180 and 180.';

  @override
  String get mapZoomRequired => 'Zoom haritası gerekmektedir.';

  @override
  String get validMapZoom => 'Zoom seviyesini girin.';

  @override
  String get mapZoomRange => 'Harita zoom 1 ile 22 arasında olmalıdır.';

  @override
  String get unsupportedLanguageFallback =>
      'Kaydetilen dil uygulamada kullanılamaz. Desteklenen bir dil seçin; İngilizce şu anda kullanılmaktadır.';

  @override
  String homeWorkspace(Object role) {
    return '$role İşletme';
  }

  @override
  String get homeAccessUnavailable =>
      'Çalışma alanı erişimi yenilemek mümkün değildir. Retry için aşağı kaydırın.';

  @override
  String get homeCopyright => '© 2026 Open VTS Tüm hakları saklıdır.';

  @override
  String get lightMode => 'Işık Moda';

  @override
  String get darkMode => 'Karanlık Moda';

  @override
  String get landmarksStudio => 'Landmarks Stüdyosu';

  @override
  String get trackLinks => 'Track Sol tarafı';

  @override
  String get messages => 'Mesajlar';

  @override
  String get accounts => 'hesap';

  @override
  String get notifications => 'Bildirimler';

  @override
  String get operations => 'Operasyonlar';

  @override
  String get server => 'Sunucu';

  @override
  String get trips => 'Yolculuklar';

  @override
  String get documents => 'Belgeler';

  @override
  String get userRole => 'Kullanıcı';

  @override
  String get subuserRole => 'Subaylık';

  @override
  String get driverRole => 'Sürücü';

  @override
  String get superadminRole => 'Süper yönetici';

  @override
  String get demoReadOnly => 'Demo - Sadece Okuma';

  @override
  String get security => 'Güvenlik';

  @override
  String get routeBuilderCreate => 'Yol oluşturmak';

  @override
  String get routeBuilderEdit => 'Edit Yolları';

  @override
  String get routeBuilderName => 'Yol Adı';

  @override
  String get routeBuilderNameHint => 'Örneğin sabah teslimatları';

  @override
  String get routeBuilderNameError =>
      'En az 2 karakterli bir rotasyon adı girin.';

  @override
  String get routeBuilderStops => 'durdurma';

  @override
  String get routeBuilderAddStop => 'Stop ekleme';

  @override
  String get routeBuilderEditStop => 'Edit Durdurma';

  @override
  String get routeBuilderStopName => 'Adı durdurun';

  @override
  String get routeBuilderStopNameError =>
      '1 ile 160 karakter arasındaki bir isim girin.';

  @override
  String get routeBuilderAddress => 'adres (isteğe bağlı)';

  @override
  String get routeBuilderCoordinates => 'Koordinatları';

  @override
  String get routeBuilderLatitude => 'enlem';

  @override
  String get routeBuilderLongitude => 'boylam';

  @override
  String get routeBuilderCoordinateError =>
      'Uygun bir genişlik (−90 ile 90) ve uzunluk (−180 ile 180) girin.';

  @override
  String get routeBuilderMap => 'Harita seçin';

  @override
  String get routeBuilderMapHint =>
      'Haritayı tıklatın ve bir durak yeri seçin.';

  @override
  String get routeBuilderUseLocation => 'Kullanım yeri';

  @override
  String get routeBuilderPoi => 'İlgi noktası';

  @override
  String get routeBuilderGeofence => 'Coğrafi çit';

  @override
  String get routeBuilderLandmarkSearch => 'Kurtarılan Yerler Arama';

  @override
  String get routeBuilderNoLandmarks =>
      'Uygun koordinatlarla eşleşen noktalara sahip değil.';

  @override
  String get routeBuilderLandmarkError =>
      'Kurtarılmış markaları yükleyemedi. Lütfen tekrar deneyin.';

  @override
  String get routeBuilderStopLimit =>
      'Bir rota, geri durma da dahil olmak üzere 100 durağı içerebilir.';

  @override
  String get routeBuilderMinimumStops => 'En az 2 ayrı durak ekleme.';

  @override
  String get routeBuilderRoundTrip => 'Başlamak için geri dön';

  @override
  String get routeBuilderRoundTripHint =>
      'Başlangıç noktası son hedefe eklenir.';

  @override
  String get routeBuilderOptimize => 'Optimize Sipariş';

  @override
  String get routeBuilderOptimizeHint =>
      'Reorders, başlangıç ve hedefinizi korumak için coğrafi mesafeyi kullanarak durur. Yol mesafesi ayrı olarak hesaplanır.';

  @override
  String get routeBuilderRoadPath => 'Önceki İçerikTürk Yolları';

  @override
  String get routeBuilderRouting => 'Yol Tarifi Hesaplama…';

  @override
  String get routeBuilderRoutingError =>
      'Araba sürüş yolu mevcut değil. Durma konumlarını veya bağlantınızı kontrol edin ve daha sonra tekrar deneyin.';

  @override
  String get routeBuilderReady => 'Yol hazırlığı';

  @override
  String get routeBuilderChanged =>
      'Duraklar değişti. Tasarruf etmeden önce yeni sürüş yolu tahmin edin.';

  @override
  String get routeBuilderSaveError =>
      'Yolunu kurtaramadı. Lütfen tekrar deneyin.';

  @override
  String get routeBuilderAccessDenied =>
      'Routes oluşturmak veya düzenlemek için izinleriniz yok.';

  @override
  String get routeBuilderOrigin => 'Başlat';

  @override
  String get routeBuilderDestination => 'Destinasyon';

  @override
  String get routeBuilderWaypoint => 'Durdur';

  @override
  String get routeBuilderShapePoint => 'Yol şekli';

  @override
  String get routeBuilderMoveUp => 'Daha önce hareket et';

  @override
  String get routeBuilderMoveDown => 'Daha sonra hareket';

  @override
  String get routeBuilderRemove => 'Stop kaldırmak';

  @override
  String get routeBuilderNoStops =>
      'Başlangıç noktası ve hedefi ekleyin, sonra yol boyunca herhangi bir durak.';

  @override
  String get routeBuilderSavedGeometry => 'Kurtarma Yolları';

  @override
  String get routeBuilderEditingLoadError =>
      'Tamamen yolun tamamını dolduramadım. Geri dön ve tekrar deneyin.';

  @override
  String get routeBuilderDiscardTitle => 'Yol değişikliği yapar mısınız?';

  @override
  String get routeBuilderDiscardMessage =>
      'Kaydetilmemiş rotasyon değişiklikleriniz kaybolacaktır.';

  @override
  String get routeBuilderDiscard => 'Çıkartma';

  @override
  String get routeBuilderKeepEditing => 'Editörlük yapmaya devam';

  @override
  String get routeBuilderClose => 'Kapat';

  @override
  String get routeBuilderRetry => 'Tekrar denemek';

  @override
  String get routeBuilderMapAttribution =>
      '© OpenStreetMap katkısı · Routing: OSRM';

  @override
  String get routeBuilderRouteDetails => 'Rota Detayları';

  @override
  String get routeBuilderMinutes => 'Min ile';

  @override
  String get routeBuilderDistanceUnit => 'km';

  @override
  String get routeBuilderChooseSource => 'Bir duraklama yapın';

  @override
  String get routeBuilderLandmarksPermission =>
      'Kaydetilen yerler, Yerel İşaretlerin izni gerektirir.';

  @override
  String get routeBuilderShapeHint =>
      'Şekil noktaları yolun yolunu yönlendiriyor. Bunlar teslimat durakları değildir. Optimizasyon şekil noktaları ortadan kaldırır.';

  @override
  String get routeBuilderGeofenceHint =>
      'Geofence Center kullanın. Yolda ulaşılabildiğinden emin olun.';

  @override
  String selectField(Object field) {
    return 'Seçim $field';
  }

  @override
  String searchField(Object field) {
    return 'Araştırma $field';
  }

  @override
  String noMatchingField(Object field) {
    return '$field Karşılaştırma';
  }

  @override
  String fieldRequired(Object field) {
    return '$field gerekli';
  }

  @override
  String get clearSelection => 'açık';

  @override
  String get clearSearch => 'Açık Arama';

  @override
  String get noResults => 'Sonuç yok';

  @override
  String get select => 'seç';

  @override
  String get unableToLoad => 'Yükleyemediğim için';

  @override
  String get mobileApiToken => 'API TOKİ';

  @override
  String get mobileTokenOnce =>
      'Bu token sadece bir kez gösterilir. Güvenli bir şekilde saklayın. Herhangi bir kişi API seçilen izinlere erişebilir.';

  @override
  String get mobileSaveRecovery => 'Kurtarma kodlarınızı kaydet';

  @override
  String get mobileRecoveryHelp =>
      'Her kod, kimlik doğrulayıcınızı kaybettiğinizde bir kez çalışır. Bunlar önceki kurtarma kodlarını değiştirir. Onları güvenli bir yerde saklayın.';

  @override
  String get mobileCopiedSecurely => 'kopyalanmış. Bunu güvenle saklayın.';

  @override
  String get mobileSavedSecurely =>
      'Bu konuda güvenli bir şekilde kurtarmıştım';

  @override
  String get mobileDone => 'Bitti';

  @override
  String get mobileRevokeTokenQuestion => 'API TOKEN İÇİN ÇIKARILAN Mİ?';

  @override
  String mobileTokenStops(Object name) {
    return '$name işlemi hemen bitiriyor.';
  }

  @override
  String get mobileRevoke => 'İptal';

  @override
  String get mobileMfa => 'Çok faktörlü kimlik doğrulama';

  @override
  String get mobileMfaOn => 'MFA Bir de';

  @override
  String get mobileMfaOff => 'MFA Çıkış';

  @override
  String get mobileMfaHelp =>
      'Authenticator uygulamasını kullanarak girişinizi koruyun.';

  @override
  String get mobileSecuritySessions =>
      'Güvenlik değişiklikleri diğer oturumları imzalamak ve mevcut API tokenin geçersiz hale getirilmesini sağlar.';

  @override
  String mobileAddedDate(Object date) {
    return '$date eklendi';
  }

  @override
  String get mobileRemoveAuthenticator => 'Authenticator kaldırmak';

  @override
  String get mobileAddAuthenticator => 'Authenticator ekleme';

  @override
  String get mobileSetupMfa => 'MFA Yorum Yap';

  @override
  String mobileRecoveryRemaining(Object count) {
    return '$count Kullanılmamış Kurtarma Kodları';
  }

  @override
  String get mobileReplaceRecovery => 'Geri Dönüşüm Kodları';

  @override
  String get mobileTurnOffMfa => 'MFA Çıkış';

  @override
  String get mobileApiAccess => 'API Yorum Yap';

  @override
  String get mobileApiHelp =>
      'Hesabınızın izinleri ile entegrasyonlar için kimlik bilgilerini oluşturun.';

  @override
  String get mobileReadWrite => 'Okumak ve Yazmak';

  @override
  String get mobileReadOnly => 'Sadece Okumak';

  @override
  String get mobileExpires => 'Sona Erdi';

  @override
  String get mobileInactive => 'Pasif';

  @override
  String get mobileRevokeToken => 'TOKEN İZLEMİ';

  @override
  String get mobileCreateToken => 'API TOKEN YAPILANLAR';

  @override
  String get mobileDeleteAccount => 'Hesap Açma';

  @override
  String get mobileDeleteWorkspaceHelp =>
      'Hesabınızı ve alt kullanıcıları da dahil olmak üzere çalışma alanına erişimi silin. Tüm toplantılar sona erecek. Bu eylem uygulamada iptal edilemez.';

  @override
  String get mobileDeleteSelfHelp =>
      'Hesabınızı silin ve oturumlarını sonlandırın. Bu eylem uygulamada iptal edilemez.';

  @override
  String get mobileDeleteMyAccount => 'Hesabımı Kaldır';

  @override
  String get mobilePasswordOnly => 'Gelecekte sadece şifreniz gerekecektir.';

  @override
  String get mobileRecoveryReplaced =>
      'Önceki kurtarma kodlarınız çalışmayı bırakacaktır.';

  @override
  String get mobileTokenName => 'TOKEN İsimleri';

  @override
  String get mobileAuthenticatorName => 'İsimler Authenticator';

  @override
  String get mobileEnterName => 'Bir isim girin.';

  @override
  String get mobileAccess => 'erişim';

  @override
  String get mobileExpiresAfter => 'Sonrasında sona erer';

  @override
  String mobileDays(Object count) {
    return '$count gün önce';
  }

  @override
  String get mobileCurrentPassword => 'mevcut şifre';

  @override
  String get mobileEnterPassword => 'Şifrenizi girin';

  @override
  String get mobileAuthenticatorOrRecovery => 'Verici veya Kurtarma Kodu';

  @override
  String get mobileEnterVerification => 'Verifikatör kodu girin.';

  @override
  String get mobileDeleteConfirmation =>
      'Hesabım ve çalışma alanı erişimimin silineceğini anlıyorum.';

  @override
  String get mobileContinue => 'Devam et';

  @override
  String get mobileSixDigits => '6 hanenin tamamını girin.';

  @override
  String get mobileConnectAuthenticator => 'Authenticator’u Bağlayın';

  @override
  String get mobileScanQrHelp =>
      'QR kodunu başka bir cihazla tarayın veya kurulum anahtarını kimlik doğrulama uygulamanıza kopyalayın. Kurulum süresi 10 dakika sonra dolacak.';

  @override
  String get mobileCopySetup => 'Kopyalama Anahtarı Kopyalamak';

  @override
  String get mobileNewAuthenticatorCode => 'Yeni kimlik kodları';

  @override
  String get mobileVerifying => 'Kontrol etmek…';

  @override
  String get mobileConfirm => 'Onayla';

  @override
  String get mobileVerifySignIn => 'Girişinizi doğrulayın';

  @override
  String get mobileUnusedRecovery => 'Kullanılmayan kurtarma kodlarını girin.';

  @override
  String get mobileAuthenticatorInstructions =>
      '6 numaralı kodunuzu doğrulama uygulamasından girin.';

  @override
  String get mobileRecoveryCode => 'Kurtarma kodu';

  @override
  String get mobileAuthenticatorCode => 'Kimlik doğrulama kodu';

  @override
  String get mobileCompleteRecovery => 'Tam bir kurtarma kodu girin.';

  @override
  String get mobileVerifyAndSignIn => 'Doğrula ve giriş yap';

  @override
  String get mobileUseAuthenticator => 'Orijinal Veri Kodu Kullanın';

  @override
  String get mobileUseRecovery => 'Kurtarma kodu kullan';

  @override
  String get mobileBackSignIn => 'Girişe dön';

  @override
  String get mobileName => 'Ad';

  @override
  String get mobileCallingCode => 'Ülke kodu çağrı';

  @override
  String get mobileMobileNumber => 'mobil numara';

  @override
  String get mobileAddress => 'Adres';

  @override
  String get mobileCountry => 'Ülke';

  @override
  String get mobileState => 'Bölge / Province';

  @override
  String get mobileCity => 'Şehir';

  @override
  String get mobilePostcode => 'Postal Kodları';

  @override
  String get mobileChangePassword => 'Şifre Değiştirme';

  @override
  String get mobileRequired => 'Bu alan gerekli.';

  @override
  String get mobileValidEmail => 'İngilizce e-posta adresini girin.';

  @override
  String get mobilePasswordSessions =>
      'Şifrenizi değiştirmek tüm oturumlardan çıkartır.';

  @override
  String get mobileNewPassword => 'Yeni şifre';

  @override
  String get mobilePasswordCharacters => 'İngilizce 6-72 karakter kullanın.';

  @override
  String get mobileDifferentPassword => 'Farklı bir şifre seçin.';

  @override
  String get mobileConfirmPassword => 'Yeni şifreyi onayla';

  @override
  String get mobilePasswordMismatch => 'Parolalar eşleşmez.';

  @override
  String get mobileChangesSaved => 'Değişiklikler kurtarıldı';

  @override
  String get mobileLanguageCodeHelp => 'En veya Hi gibi bir dil kodu girin.';

  @override
  String get mobileReload => 'Reload Yap';

  @override
  String get mobileEnterYourName => 'Adınızı girin';

  @override
  String get mobileEnterCallingCode => 'Bir çağrı kodu girin.';

  @override
  String get mobileValidMobile => 'Uygun bir cep telefonu numarası girin.';

  @override
  String get mobileSaveProfile => 'Profile bakın';

  @override
  String get mobileDisplayPreferences => 'Önceki İçerikPreferans';

  @override
  String get mobileDateFormat => 'Tarih biçimi';

  @override
  String get mobileTimeFormat => 'Saat biçimi';

  @override
  String get mobileDistanceUnit => 'Uzaklık Birimi';

  @override
  String get mobileTextDirection => 'Metin yönü';

  @override
  String get mobileTimeOffset => 'Zaman Bölgesi Offset';

  @override
  String get mobileLanguageCode => 'Dil Kodları';

  @override
  String get mobileSavePreferences => 'Önceliği Saklayın';

  @override
  String get mobileProofAccountChanged =>
      'Hesabınıza erişim değişti. Bu yolculuğu yeniden başlatın.';

  @override
  String get mobileActivity => 'aktivite';

  @override
  String get mobileAllStatuses => 'Tüm statüler';

  @override
  String get mobileApproximateRoute => 'Yaklaşık durak izi • sayılı duraklar';

  @override
  String get mobileAttention => 'dikkat';

  @override
  String get mobileChooseRoute => 'Yol Seçin';

  @override
  String get mobileValidSchedule => 'Uygun bir program seçin.';

  @override
  String get mobileValidStartTime => 'Başlangıç zamanı seçin.';

  @override
  String get mobileChooseVehicle => 'Araç Seçin';

  @override
  String get mobileChooseVehicleRoute => 'Bir araç ve bir yol seçin.';

  @override
  String get mobileChooseEligibleVehicle => 'Uygun bir araç seçin';

  @override
  String get mobileEndDateAfterStart =>
      'Başlangıç tarihinden sonra veya başlangıç tarihinin sonunda bir son tarihi seçin.';

  @override
  String get mobileChooseWeekday => 'En az bir haftalık gün seçin.';

  @override
  String get mobileChooseDate => 'Tarih Seçin';

  @override
  String get mobileChooseDateRange => 'Tarih Seçme Range';

  @override
  String get mobileChooseDay => 'Gün Seçin';

  @override
  String get mobileMultiDayHelp =>
      'Birden fazla günlük seyahat için başlama ve bitiş tarihi ve saatini seçin.';

  @override
  String get mobileFutureDate => 'Bugün veya daha sonra bir tarih seçin.';

  @override
  String get mobileCompleted => 'Tamamlandı';

  @override
  String get mobileCompletionAfterStart =>
      'Başlangıçtan sonra tamamlanmalıdır.';

  @override
  String get mobileCreateRouteFirst =>
      'Planlamaya başlamak için bir yol oluşturun.';

  @override
  String get mobileCreateSchedule => 'Programı oluşturun';

  @override
  String get mobileCreateTrip => 'Trip oluşturmak';

  @override
  String get mobileDeleteSchedule => 'Programı silin';

  @override
  String get mobileDiscardChanges => 'Değişiklikler iptal';

  @override
  String get mobileDiscardTrip => 'Uçuş değişikliği yaptırmak mı?';

  @override
  String get mobileEditRecurring => 'Edit Tekrarlayan Program';

  @override
  String get mobileEditSchedule => 'Edit Programı';

  @override
  String get mobileEndDate => 'Son Tarih';

  @override
  String get mobileEndSchedule => 'Sonraki YazıSonraki';

  @override
  String get mobileEndTime => 'Zamanın son';

  @override
  String get mobileEndTimeAfterStart =>
      'Başlangıç saatinden sonra bitiş zamanı olmalıdır.';

  @override
  String get mobileEndsOptional => 'Sonuçlar ( Seçmeli )';

  @override
  String get mobileTripTitleLength =>
      '2 ile 120 karakter arasındaki bir başlık girin.';

  @override
  String get mobileAtLeastTwo => 'En az 2 karakter girin';

  @override
  String get mobileAtLeastThree => 'En az 3 karakter girin';

  @override
  String get mobileExpandRoute => 'Haritayı genişletmek için';

  @override
  String get mobileFitRoute => 'Doğru yol';

  @override
  String get mobileNoGpsPlanning =>
      'GPS bağlantı yok. Seyahat planlanabilir, ancak canlı izleme kullanılamaz.';

  @override
  String get mobileKeepEditing => 'Editörlük yapmaya devam';

  @override
  String get mobileKeepSchedule => 'Programı tutun';

  @override
  String get mobileLastKnownPosition => 'Bilinen son araç konum';

  @override
  String get mobileLatestStart => 'Son Başlangıç Zamanı';

  @override
  String get mobileNextMonth => 'Sonraki ay';

  @override
  String get mobileNoEligible => 'Uygun araç bulunmamaktadır.';

  @override
  String get mobileNoEligibleHelp =>
      'Uygun araç bulunmamaktadır. Planlamadan önce aktif bir sürücüye aktif bir araç atın.';

  @override
  String get mobileNoRecordsView => 'Bu görüş için kayıt yok.';

  @override
  String get mobileNoRouteGps =>
      'Bu seyahat için hiçbir rotası veya GPS koordinat mevcut değildir.';

  @override
  String get mobileStopsWithoutGeometry =>
      'Numaralı duraklar • rotasyon geometri kullanılamıyor';

  @override
  String get mobilePause => 'Duraklat';

  @override
  String get mobilePlanTrip => 'Planı Trip';

  @override
  String get mobilePlannedNumbered =>
      'Planlı rotalar • Sayılandırılmış duraklar';

  @override
  String get mobilePreviousMonth => 'Önceki ay';

  @override
  String get mobileReasonRemark => 'Sebep / Yorum';

  @override
  String get mobileRecurring => 'Tekrarlayan';

  @override
  String get mobileRecurringSchedule => 'Tekrarlayan program';

  @override
  String get mobileRecurringActions => 'Tekrarlayan Eylem Planı';

  @override
  String get mobileRefreshPlanning => 'Planlama seçenekleri refresh';

  @override
  String get mobileRefreshSchedule =>
      'Düzenleme yapmadan önce bu programı güncelleyin.';

  @override
  String get mobileRemarkOptional => 'Yorumlar ( Seçmeli )';

  @override
  String get mobileRemoveEndDate => 'Son Tarihini Kaldır';

  @override
  String get mobileRepeatOn => 'tekrarlıyor';

  @override
  String get mobileResume => 'sürdür';

  @override
  String get mobileRoute => 'Yolları';

  @override
  String get mobileRunning => 'Hareket halinde';

  @override
  String get mobileSaveShareProof => 'Save or share kanıt';

  @override
  String get mobileSaveSchedule => 'Programı kurtarın';

  @override
  String get mobileSchedule => 'Programı';

  @override
  String get mobileScheduleSaved => 'Programı kurtarmak';

  @override
  String get mobileSearchRoutes => 'Yolları aramak';

  @override
  String get mobileSearchVehicleDriver => 'Araç, çanta veya sürücü arama';

  @override
  String get mobileSkipDates => 'Skip Tarihleri (Opsiyonel)';

  @override
  String get mobileSkipDatesRange =>
      'Skip tarihleri, programlama tarih aralığının içinde olmalıdır.';

  @override
  String get mobileStartTime => 'Başlangıç Zamanı';

  @override
  String get mobileStarts => 'Başlıyor';

  @override
  String get mobileStatus => 'Durum';

  @override
  String get mobileSubmittedProofs => 'Gönderilen kanıtlar';

  @override
  String get mobileAnyTimeDay =>
      'Sürücü seçilen günde herhangi bir zamanda başlatabilir.';

  @override
  String get mobileStartWindowHelp =>
      'Sürücü bu saat penceresinde başlatabilir. Pencerenin sonu, seyahat tamamlanma zamanı değildir.';

  @override
  String get mobileRequestFailed =>
      'Talep tamamlanamadı. Lütfen taze olun ve tekrar deneyin.';

  @override
  String get mobileRouteUnavailable =>
      'Kaydedilen rota planlama için kullanılamaz. Yolları yenileyin ve tekrar deneyin.';

  @override
  String get mobileAccountTimeHelp =>
      'Seyahat, hesap zaman alanında belirli bir zamanda başlar.';

  @override
  String get mobilePdfPreviewFailed =>
      'PDF Bu durumun önüne geçilemez. Bir başka uygulamada açmak için Save veya Share kullanın.';

  @override
  String get mobileImagePreviewFailed =>
      'Bu görüntü önceden görülebilir değildi. Bir başka uygulamada açmak için Save veya Share kullanın.';

  @override
  String get mobileToday => 'Bugün';

  @override
  String get mobileTripCreated => 'Trip oluşturuldu';

  @override
  String get mobileTripDetails => 'Trip Detayları';

  @override
  String get mobileTripRoute => 'TRIP YOLU';

  @override
  String get mobileTripTitle => 'Trip Başlık';

  @override
  String get mobileProofShareFailed =>
      'Bu kanıtları paylaşamıyorum. Lütfen tekrar deneyin.';

  @override
  String get mobileUnavailableVehicles => 'Kullanılmayan araçlar';

  @override
  String get mobileMaxSkipDates => '100 adet skip date';

  @override
  String get mobileRemarkLength => 'Not için en fazla 600 karakter kullanın.';

  @override
  String get mobileValidDates =>
      'YYY-MM-DD biçiminde geçerli tarihler kullanın';

  @override
  String get mobileVehicleGpsPosition => 'GPS Araçlar';

  @override
  String get mobileVehicleDriver => 'Araç ve Sürücü';

  @override
  String get mobileVehicleRoute => 'Araç ve Yol';

  @override
  String get mobileViewTrip => 'Trip Görüntüleri';

  @override
  String get mobileDatesPerLine => 'YYYY-MM-DD, bir tarih için bir satır';

  @override
  String get mobileDiscardPlanningHelp =>
      'Kaydedilmemiş plan değişiklikleriniz kaybolacaktır. Kurtarılan yollar kullanılmaya devam edecek.';

  @override
  String mobileTimesTimezone(Object timezone) {
    return '$timezone Kullanım Zamanı';
  }

  @override
  String mobileStopsCount(Object count) {
    return '$count duraklama';
  }

  @override
  String mobileTripsCount(Object count) {
    return '$count Üçlü';
  }

  @override
  String mobileLoadMoreCount(Object loaded, Object total) {
    return 'Daha fazla yükle ($loaded of $total)';
  }

  @override
  String mobileScheduledDate(Object date) {
    return 'Sıralamalar : $date';
  }

  @override
  String mobileEndsDate(Object date) {
    return 'Sonuçlar : $date';
  }

  @override
  String mobileNextDate(Object date) {
    return 'Sonraki: $date';
  }

  @override
  String mobileGpsStatus(Object status) {
    return 'Araç GPS: $status';
  }

  @override
  String mobileLastPosition(Object date) {
    return 'Son Durum : $date';
  }

  @override
  String mobileActualDistance(Object distance) {
    return 'Gerçek mesafe: $distance km';
  }

  @override
  String mobileTripScore(Object value) {
    return 'Trafik Yorumları: $value';
  }

  @override
  String mobileStopsProgress(Object completed, Object total) {
    return '$completed / $total durakları';
  }

  @override
  String mobileScheduleAction(Object action) {
    return '$action Süreli Giriş Tarihi';
  }

  @override
  String get dateRangeSelect => 'Tarih aralığı seçin';

  @override
  String get dateRangeChoose => 'Tarih Aralığı Seçin';

  @override
  String get dateTimeRangeChoose => 'Tarih ve Zaman Aralığı Seçin';

  @override
  String get dateRangeFrom => 'Başlangıç';

  @override
  String get dateRangeTo => 'Bitiş';

  @override
  String get dateRangeSelected => 'Seçilen alan';

  @override
  String get dateRangeStartTime => 'Başlangıç Zamanı';

  @override
  String get dateRangeEndTime => 'Zamanın sonu';

  @override
  String get dateRangeSelectStartTime => 'Başlangıç Zamanı Seçin';

  @override
  String get dateRangeSelectEndTime => 'Son Zaman Seçimi';

  @override
  String get dateRangeInvalidTime =>
      'Başlangıç zamanı başlangıç saatinden sonra olmalıdır.';

  @override
  String get dateRangeCustom => 'KADINLARI';

  @override
  String get dateRangeLastHour => 'Son Saat';

  @override
  String get dateRangeLast3Hours => 'Son 3 saat';

  @override
  String get dateRangeLast6Hours => 'Son 6 saat';

  @override
  String get dateRangeLast12Hours => 'Son 12 saat';

  @override
  String get dateRangeLast24Hours => 'Son 24 saat';

  @override
  String get dateRangeToday => 'Bugün';

  @override
  String get dateRangeYesterday => 'Dün';

  @override
  String get dateRangeThisWeek => 'Bu hafta';

  @override
  String get dateRangeLastWeek => 'Geçen hafta';

  @override
  String get dateRangeLast7Days => 'Son 7 gün';

  @override
  String get dateRangeLast30Days => 'Son 30 gün';

  @override
  String get apply => 'Uygula';

  @override
  String get calendarToday => 'Bugün';

  @override
  String get calendarPreviousMonth => 'Önceki ay';

  @override
  String get calendarNextMonth => 'Sonraki ay';

  @override
  String get calendarExpiry => 'Expiry Hakkında';

  @override
  String get legacyUi869d62ddcd => ' Butonu açmak için.';

  @override
  String get legacyUi7f4f41c8c3 => '#RRGGBB';

  @override
  String get legacyUi9515360684 => '+ Yeni cihaz ekleme';

  @override
  String get legacyUi6116c134de => '+ Yeni bir plan oluşturun';

  @override
  String get legacyUic10e9a1c41 => '+ Yeni Kullanıcı Oluşturma';

  @override
  String get legacyUi5e9a7040e4 => '2 DİGİN';

  @override
  String get legacyUia0483eec37 => '3 DİGİN';

  @override
  String get legacyUi3994dbd48e => '6 - 35 karakterler';

  @override
  String get legacyUi250e268e83 => '7 - 15 adet';

  @override
  String get legacyUie69a9a5ee9 => '7 gün kullanımı';

  @override
  String get legacyUib8cee60c75 =>
      'Bir alt kullanıcı, hesabınız için mevcut olan özellikleri ve raporları kullanabilir. Ayarlar ve hesap güvenliği kullanılabilir kalır.';

  @override
  String get legacyUif0ee13e963 => 'Sınırlı erişim';

  @override
  String get legacyUi6e702cb4e0 => 'Hesap Durumu';

  @override
  String get legacyUi6d6eba9279 => 'Hesap erişim';

  @override
  String get legacyUi82cf8a5fc7 => 'Hesap ayarları';

  @override
  String get legacyUi9beb96dac8 => 'Tanıma';

  @override
  String get legacyUibf539b1d10 => 'Acme Logistics Pvt. Ltd.';

  @override
  String get legacyUic3cd636a58 => 'İşlemler';

  @override
  String get legacyUia733b809d2 => 'Aktif';

  @override
  String get legacyUi15cf579b89 => 'Aktif Süreç';

  @override
  String get legacyUifaa171bc07 => 'aktif araç';

  @override
  String get legacyUibde34d0278 => 'aktif durum';

  @override
  String get legacyUi14c5b09cd4 => 'Detaylı Aktivite';

  @override
  String get legacyUifbed23bc25 => 'aktivite kayıtlar';

  @override
  String get legacyUie35effbf63 => 'Aktivite Tarihi Çerçevesi';

  @override
  String get legacyUicbd19b5c39 => 'Oyuncu';

  @override
  String get legacyUi7980ca2475 => 'Kullanıcı Oyuncu';

  @override
  String get legacyUi4ac5084db4 => 'Ekleme cihazı veya SIM';

  @override
  String get legacyUiaa752d14b8 => 'ekle sürücü';

  @override
  String get legacyUi224f2486e6 => 'İnventor ekleme';

  @override
  String get legacyUi1836b111cd => 'Meta Row’u kullanın';

  @override
  String get legacyUi31dd5bb29e => 'Yeni Ekip Yaptırın';

  @override
  String get legacyUi47b2149c9c => 'Planı ekle';

  @override
  String get legacyUic08d1e9d3f => 'Sensörü kullanın';

  @override
  String get legacyUi12071f1c87 =>
      'Yeni bir plan ekleyin veya arama yaparken değişiklik yapın.';

  @override
  String get legacyUic0c181937e => 'Attribute ekleme';

  @override
  String get legacyUi5367d642e2 => 'Krediler eklemek';

  @override
  String get legacyUi1fa55e4562 => 'Metadata Row\'u Kullanın';

  @override
  String get legacyUi7be087b7a7 => 'kanıt ekleme';

  @override
  String get legacyUib68734c259 => 'ekleme';

  @override
  String get legacyUi41b5f2e6ae => 'Ekstra notlar';

  @override
  String get legacyUid5e920a5cb => 'Adres hattı';

  @override
  String get legacyUi7748043229 => 'Adres ve coğrafya detayları.';

  @override
  String get legacyUi4faa35048a => 'Admin Login İsteği Tamamlandı';

  @override
  String get legacyUi1eda23758b => 'Yönetici';

  @override
  String get legacyUi3df513225f => 'Yönetici oluşturulmuştur';

  @override
  String get legacyUif981236722 => 'Etkilenen araçlar';

  @override
  String get legacyUib7fb586ff2 => 'Havaalanı';

  @override
  String get legacyUi25f8c55de8 => 'Alarmı';

  @override
  String get legacyUib5faca3a78 => 'Alarm türü';

  @override
  String get legacyUic03d80790d => 'Tüm Admins';

  @override
  String get legacyUi0b313a76be => 'Tüm Ülkeler';

  @override
  String get legacyUiffeed47b5a => 'Tüm Tedarikçiler';

  @override
  String get legacyUi4745c5dce5 => 'Tüm zaman';

  @override
  String get legacyUieb672cb3ba => 'All türler';

  @override
  String get legacyUib4f25a1426 => 'All kullanıcılar';

  @override
  String get legacyUidd9eb32418 => 'All araç';

  @override
  String get legacyUi060be00f4f => 'Tüm Kategoriler';

  @override
  String get legacyUi0aaede0bb1 =>
      'Tüm bildirimler okunduğu gibi işaretlenmiştir.';

  @override
  String get legacyUi30c8a0fc9c => 'All türler';

  @override
  String get legacyUice832d9b31 => 'All kullanıcılar';

  @override
  String get legacyUie512a2f10a => 'Tarih İzin Ver';

  @override
  String get legacyUif8f993b052 => 'Rota Tarihi erişimini sağlar.';

  @override
  String get legacyUi1ffee134b1 =>
      'Ziyaretçilerin demo çalışma alanına giriş yapmalarını sağlar.';

  @override
  String get legacyUie5d30dc481 => 'İzin Alımları: 10 - 300';

  @override
  String get legacyUi22786d42cc => 'Yükseklik';

  @override
  String get legacyUi43dc8532f7 => 'Tutar';

  @override
  String get legacyUi76aa32f207 => 'miktarı *';

  @override
  String get legacyUia01154a861 => 'Ödeme miktarı';

  @override
  String get legacyUi7d66157b06 =>
      'Bu miktar 0.01 ile 9999999.99 arasında olmalıdır.';

  @override
  String get legacyUib34440b2cd => 'Ödeme miktarı';

  @override
  String get legacyUib757c50159 => '2 Decimal Place\'a kadar destek';

  @override
  String get legacyUic8c3ba95bb =>
      'Paylaşımlar hazır olduğunda Analytics görünür.';

  @override
  String get legacyUif6c665f4fe =>
      'Analiz işlemleri kullanılabilir olduğunda ortaya çıkacaktır.';

  @override
  String get legacyUi6b2a78a8f7 => 'Filtre Kullanımı';

  @override
  String get legacyUi2444928438 => 'Görevlendirme';

  @override
  String get legacyUi561f6317fe => 'Sürücü Görevlendirme';

  @override
  String get legacyUi3d2183f9ae => 'Seçilen Görev';

  @override
  String get legacyUi5e97289597 => 'Kullanıcıya Göre';

  @override
  String get legacyUib8db201262 => 'Araç Gönderme';

  @override
  String get legacyUi20b5675c39 => 'Araçlar Gönder';

  @override
  String get legacyUic403a13c66 =>
      'Bu alt kullanıcının bir veya daha fazla aracı atar.';

  @override
  String get legacyUie12261bf18 => 'Kullanıcıları bu sürücüye atar.';

  @override
  String get legacyUi41c90cdeef => 'Kullanıcıları bu araçlara atar.';

  @override
  String get legacyUi32265d6dad =>
      'Temel bildirimleri yapılandırmak için araçlara atama.';

  @override
  String get legacyUi117326ffd2 =>
      'Süre bildirimleri yapılandırmak için araçlara atama.';

  @override
  String get legacyUi74dfd6593f =>
      'Geofence bildirimleri yapılandırmak için araçlara atama.';

  @override
  String get legacyUi8c6586176a =>
      'Aracı aşırı hız bildirimlerini yapılandırmak için atar.';

  @override
  String get legacyUi086854873d =>
      'Yol bildirimleri yapılandırmak için araçlara atama.';

  @override
  String get legacyUie24e824b68 => 'atanmış';

  @override
  String get legacyUie94ba984c3 => 'atanmış araç';

  @override
  String get legacyUie55df441e8 => 'Görevlendirme';

  @override
  String get legacyUi0c686b74d7 =>
      'En az 5 karakter. Değişiklikler denetlenmektedir.';

  @override
  String get legacyUi1afff0157c => 'Atakum';

  @override
  String get legacyUi0c431f4969 => 'Dosya Bağlantısı';

  @override
  String get legacyUi137135dbf6 => 'ekle dosya';

  @override
  String get legacyUi2286866966 => 'URL\'ün de bir açıklama yok.';

  @override
  String get legacyUib6b6277691 => 'Bağlantı yolu kullanılamaz.';

  @override
  String get legacyUi1b30607d41 => 'Attribut anahtarları benzersiz olmalıdır.';

  @override
  String get legacyUia6652617f2 => 'Özellikleri';

  @override
  String get legacyUi7c62a14244 => 'mevcut';

  @override
  String get legacyUicdc93143c6 => 'Avg';

  @override
  String get legacyUib1ff8731de => 'Avg Hız';

  @override
  String get legacyUi3e6e9b59e4 => 'Backend Tokenler';

  @override
  String get legacyUib15950ccc9 => 'Backend Tokenler';

  @override
  String get legacyUief5c48114b => 'Bakım Kontrolü';

  @override
  String get legacyUidd96994d01 => 'Backup';

  @override
  String get legacyUi775fe0e609 => 'Backup / Data Retention Hakkında';

  @override
  String get legacyUi17ef50d8f8 => 'Banka Transferleri';

  @override
  String get legacyUi1007a1a728 => 'Bank ref / UTR / Transaction ID Hakkında';

  @override
  String get legacyUi5be1ae92e8 =>
      'Banka Transfer Notu / UTR / Transaction ref';

  @override
  String get legacyUi6b57349e97 => 'URL Yorumlar Temel';

  @override
  String get legacyUiaa2c96dacf => 'Temel';

  @override
  String get legacyUic73c27be48 => 'Sürücü login için temel hesap kimlikleri.';

  @override
  String get legacyUi904d23cb6a => 'Yeni araç için temel tanımlama.';

  @override
  String get legacyUi99613c74ce => 'Engellendi';

  @override
  String get legacyUi584522b903 => 'Marka ve İletişim Detayları';

  @override
  String get legacyUibfc8921ede => 'Marka Renkleri';

  @override
  String get legacyUi54a2cf5e63 => 'Browser Hakkında';

  @override
  String get legacyUi73e0b16797 =>
      'Browser Tab Icon ile ilgili olarak. ICO, PNG veya SVG. Max 2 MB izlenme';

  @override
  String get legacyUicfadbd7a57 => 'tarafından';

  @override
  String get legacyUi42878ce3fa => 'CPU Kullanımı';

  @override
  String get legacyUi37efa8a990 => 'Kahve';

  @override
  String get legacyUi26b937c51d => 'İptal Başvuru Yapılabilir mi?';

  @override
  String get legacyUi84837a2168 => 'İsteği iptal et';

  @override
  String get legacyUi2738a0a1db =>
      'Araç detayları olmadan komutlar yüklenemez.';

  @override
  String get legacyUi4d4ce73b15 => 'Kartı';

  @override
  String get legacyUi758ec54e43 => 'Cash ile';

  @override
  String get legacyUi6ccb60071b => 'Kategoriler';

  @override
  String get legacyUi49289db43e => 'Şifre Değiştirme';

  @override
  String get legacyUi6fc0529f2d => 'Değişen statü';

  @override
  String get legacyUica5df1dad1 => 'Tarih Zamanı Seçin';

  @override
  String get legacyUid2174d8075 => 'Replay Range seçeneği';

  @override
  String get legacyUi66542fe55c =>
      'Bir plan, kayıt tarihini ve 5-500 karakter arasındaki nedenleri seçin.';

  @override
  String get legacyUi7db804aa37 =>
      'Araçlar, süresi ve paylaşım seçenekleri seçin.';

  @override
  String get legacyUi037c5eba86 => 'şehir (isteğe bağlı)';

  @override
  String get legacyUief153831d1 => 'Şehir gerekli';

  @override
  String get legacyUi8da6bb0466 => 'Temizlik tamamlandı';

  @override
  String get legacyUi381c4bf1d4 => 'Filtre açık';

  @override
  String get legacyUicdb64ef80e => 'net tarih aralığı';

  @override
  String get legacyUid3c69afc35 => 'net tarihler';

  @override
  String get legacyUi1bf7452cd6 => 'Açık Expiry';

  @override
  String get legacyUi40b66a41b8 => 'net bir tarih';

  @override
  String get legacyUi92e60a4db3 => 'Açık Replay';

  @override
  String get legacyUi53dde4f2c0 =>
      'Müşteri gelirleri, ödemeler kaydedildikten sonra görünür.';

  @override
  String get legacyUide4e7f6fad => 'Kapalı Kapağı';

  @override
  String get legacyUi3dc631324c => 'Yakın Harita';

  @override
  String get legacyUid75dc68bbd => 'Cluster Hakkında';

  @override
  String get legacyUiadac69379a => 'Kodlama';

  @override
  String get legacyUiea6ac41a6a => 'Kod gerektirir';

  @override
  String get legacyUi5b0f7590d0 => 'Toplanan';

  @override
  String get legacyUi8901895fb1 => 'komut';

  @override
  String get legacyUif7e08456d0 => 'Detaylı Komut';

  @override
  String get legacyUi6c4cb3de03 => 'Komut Yazıları';

  @override
  String get legacyUibfed234d46 => 'Komutlar kullanılamıyor';

  @override
  String get legacyUi45e5f3f72e => 'Komutları';

  @override
  String get legacyUi7a1994999d => 'şirket';

  @override
  String get legacyUi8599f5cc48 => 'şirket ad';

  @override
  String get legacyUi1e5f7dc45c => 'şirket ad';

  @override
  String get legacyUib55887f633 => 'şirket güncellendi';

  @override
  String get legacyUi657063c67c => 'şirket güncellendi';

  @override
  String get legacyUif1ab0a6f4e => 'Manuel olarak tamamlanıyor';

  @override
  String get legacyUif14ebb39ce => 'Config versiyonları';

  @override
  String get legacyUi755bea99c0 => 'Config güncellenmiş';

  @override
  String get legacyUic69463a5a9 => 'Gelen posta gönderimi yapın.';

  @override
  String get legacyUic2d404cb7b => 'Şifreyi onayla';

  @override
  String get legacyUiea3723a45c => 'Gelişmiş erişim sağlar';

  @override
  String get legacyUi4a7c565d4c => 'Şifreyi onayla';

  @override
  String get legacyUi5febc18b54 => 'Ödemeyi onaylayın';

  @override
  String get legacyUi05a7fffae1 => 'Ödemeyi onayladıktan sonra';

  @override
  String get legacyUi90d96c7cec => 'İtiraf cümlesi';

  @override
  String get legacyUic2f9b7b489 => 'Bağlantı';

  @override
  String get legacyUib37456c453 => 'İletişim';

  @override
  String get legacyUicc11b3a28f => 'Konteyner';

  @override
  String get legacyUi3cf29aa7f5 => 'Sürekli idare';

  @override
  String get legacyUic352b92e1f => 'Sürekli koşmak';

  @override
  String get legacyUi347d3dbf17 => 'Sürekli durdurma';

  @override
  String get legacyUi49fdb038f4 =>
      'İzleyicilerin ne görebildiğini kontrol edin.';

  @override
  String get legacyUi02c6c04dec => 'Kayıt KML';

  @override
  String get legacyUi44fe06869f => 'Kopyalama header';

  @override
  String get legacyUi3a9d77c901 => 'URL Açılamıyor';

  @override
  String get legacyUi0c09a7eccc => 'Bağlantı açılamazdı.';

  @override
  String get legacyUif2344997aa => 'Belgeyi açamıyor olabilir.';

  @override
  String get legacyUi2209ab63ce => 'Dosyayı açamıyorum';

  @override
  String get legacyUi5905ce4109 => 'Dosyayı açamıyorum. Link kopyaladı';

  @override
  String get legacyUi9b09f53bdd => 'Link açılamıyor olabilir.';

  @override
  String get legacyUi72be0e8616 => 'Dosya seçemiyorum';

  @override
  String get legacyUi76e835f8c3 => 'Dosya alabildiğim yok.';

  @override
  String get legacyUiaef46d6729 => 'Seçilen dosyayı okumamış';

  @override
  String get legacyUi280c98ccef => 'Ülke Filtresi';

  @override
  String get legacyUi1c9a9315c9 => 'Ülke gerekli';

  @override
  String get legacyUid82b56cad9 => 'koşuş';

  @override
  String get legacyUi6e157c5da4 => 'oluştur';

  @override
  String get legacyUi318d1da4e0 => 'Admin Oluşturma';

  @override
  String get legacyUi0a62dd4d37 => 'oluştur sürücü';

  @override
  String get legacyUie3429ab78d => 'Geofence oluşturun';

  @override
  String get legacyUidb7c457634 => 'Yapım POI';

  @override
  String get legacyUicdd060d443 => 'Fiyat Planı Oluşturma';

  @override
  String get legacyUi5d16c5ffd7 => 'Kullanıcıya Göre Yaratma';

  @override
  String get legacyUiafe9a7ae15 => 'oluştur talep';

  @override
  String get legacyUib25c91fe61 => 'Kullanıcı Oluşturma';

  @override
  String get legacyUi705b0946b2 => 'Araç oluşturmak';

  @override
  String get legacyUi22a6b9d964 =>
      'Web uygulamasından bir denetim paneli oluşturun ve buradan görüntüleyin.';

  @override
  String get legacyUi769479a4d5 =>
      'Canlı araç izlemeyi paylaşmak için kamuya açık bir bağlantı oluşturun.';

  @override
  String get legacyUi50aab1f7b5 => 'Bu araç için bir sensör oluşturun.';

  @override
  String get legacyUi0d2cd08b59 => 'Yönetici Oluşturma';

  @override
  String get legacyUi6f876ff9c0 =>
      'İhracat yapmadan önce en az bir öğe oluşturun.';

  @override
  String get legacyUic42adee4d7 => 'Bu formu bırakmadan cihaz oluşturun';

  @override
  String get legacyUiaba922c9b5 => 'oluştur sürücü';

  @override
  String get legacyUi6efd8652f4 =>
      'Sürücüler oluşturun, atanan araçlar, belgeler ve sürücü faaliyetlerini yönetin.';

  @override
  String get legacyUiba98384ac3 =>
      'Geofence bildirimlerini yapılandırmak için geofences oluşturun.';

  @override
  String get legacyUif7b868f7d4 =>
      'Kategori, simge, renk ve tolerans aralığı ile ilgi noktaları oluşturun.';

  @override
  String get legacyUie42ed33e33 => 'Bu formu bırakmadan fiyat planı oluşturun';

  @override
  String get legacyUie40f966076 =>
      'Yol çizgilerini manuel olarak veya desteklendiğinde kaynağı ve hedefi oluşturun.';

  @override
  String get legacyUi567e040ce2 =>
      'Rota ayrım bildirimleri yapılandırmak için rotalar oluşturun.';

  @override
  String get legacyUica09bbf34d =>
      'Alt kullanıcıları oluşturun ve hangi araçlara erişebileceklerini kontrol edin.';

  @override
  String get legacyUi3afcbed7e6 => 'oluştur talep';

  @override
  String get legacyUibdbcfa0af0 => 'Kullanıcı oluşturma';

  @override
  String get legacyUie7358de58e =>
      'Bu aracı bırakmadan kullanıcının oluşturulması';

  @override
  String get legacyUi505a950fbb => 'Araç oluşturmak';

  @override
  String get legacyUi1ef0c932b3 =>
      'Görevleri başlatmak için ilk sürücünüzü oluşturun.';

  @override
  String get legacyUi7d3ca14313 =>
      'İşletme sınırlarını tanımlamak için ilk geofence oluşturun.';

  @override
  String get legacyUi60a39e1fde =>
      'İşlem noktalarını izlemek için ilk yerinizi oluşturun.';

  @override
  String get legacyUi4fbf4f09cd =>
      'Seçilen erişimleri paylaşmak için ilk alt kullanıcıınızı oluşturun.';

  @override
  String get legacyUiaccf40c89b => 'Oluşturuldu';

  @override
  String get legacyUia5682ef199 => 'Oluşturuldu ';

  @override
  String get legacyUi5db1542e68 => 'Oluşturulma zamanı';

  @override
  String get legacyUif1c69716be => 'Oluşturulma zamanı';

  @override
  String get legacyUidd097a2297 => 'Credentials';

  @override
  String get legacyUi9f58b9e39b =>
      'Yönetici tarafından kullanılacak olan kimlikler OpenVTS\'e kaydolmak için kullanılır.';

  @override
  String get legacyUiec535bab6f =>
      'Kullanıcıların OpenVTS\'e giriş yapması için kullanılacak kimlikler.';

  @override
  String get legacyUi8a45d339a6 => 'Kredi';

  @override
  String get legacyUic3dc6e3ef9 =>
      'Kredi, ödeme veya fatura güncellemeleri burada görünür.';

  @override
  String get legacyUibfac50d642 => 'kredi';

  @override
  String get legacyUie070de2244 => 'Para birimi';

  @override
  String get legacyUiea4b114ac6 => 'Mevcut devlet';

  @override
  String get legacyUieeed986410 => 'mevcut kredi';

  @override
  String get legacyUibe1ac4e322 => 'Mevcut adım';

  @override
  String get legacyUi9c378938cd => 'Custom Komutları';

  @override
  String get legacyUi28be3fd018 => 'Custom Domain Hakkında';

  @override
  String get legacyUif130609dfc => 'Custom Range Çıkış';

  @override
  String get legacyUia9d9e61bf2 => 'Özel kategori (örneğin “satıcı”)';

  @override
  String get legacyUi0354c8896b => 'Kaliteli Domain';

  @override
  String get legacyUi3a55eba66f => 'Özel domain ve marka renk.';

  @override
  String get legacyUi9f1d0368da => 'Müşteri Expiry';

  @override
  String get legacyUi1588fe44aa => 'Müşteri Sonuç Tarihi';

  @override
  String get legacyUib13a49701d => 'Müşteri Yenileme İsteği';

  @override
  String get legacyUi0c919bd08d => 'Müşteri Hizmetleri Sona Erdi';

  @override
  String get legacyUidce04fd315 => 'Kutu…';

  @override
  String get legacyUi118de3988f => 'Kısaltma';

  @override
  String get legacyUi5c487cb2d8 =>
      'Günlük gelir noktaları bu aralığa göre kullanılamaz.';

  @override
  String get legacyUi99c0019cc6 => 'Karanlık Logo';

  @override
  String get legacyUia167278399 => 'Dark Logo Güncellenmiş';

  @override
  String get legacyUi2b197ef6be =>
      'Database ve Live Telemetry logları burada görünür.';

  @override
  String get legacyUi6bb4b674b3 => 'tarih aralık';

  @override
  String get legacyUie3d06ca6a1 => 'Zaman aralığı';

  @override
  String get legacyUic65ea4ae01 => 'tarih aralık';

  @override
  String get legacyUi853aab7f56 => 'Tarih / Zaman';

  @override
  String get legacyUi842b7b5d71 => 'Tarihler';

  @override
  String get legacyUi987b9ced08 => 'gün';

  @override
  String get legacyUi82c29dd5fa => 'Gece / Gün Karşılaştırma';

  @override
  String get legacyUibfb1ba6e3e => 'Gece / Gün Range';

  @override
  String get legacyUicf558941e0 => 'borç';

  @override
  String get legacyUibb3cec5175 => 'kredi dedect';

  @override
  String get legacyUi6bccca646f => 'depreme';

  @override
  String get legacyUi1dcab135ef => 'DİPUT';

  @override
  String get legacyUi15462a4954 => 'Çiftleşmiş Olaylar Destekleme';

  @override
  String get legacyUi6184deb041 => 'Default Planı';

  @override
  String get legacyUiee1b9a9f23 => 'Hesap Açma';

  @override
  String get legacyUie81c14c990 => 'Sürücü Kaldır';

  @override
  String get legacyUi749f8e14e3 => 'Kullanıcıya Ayarlanabilir';

  @override
  String get legacyUi0a0a90f6c5 => 'Kullanıcı Kaldır';

  @override
  String get legacyUi4bcd1233a1 => 'admin ıslatın';

  @override
  String get legacyUi6fd38c1fb9 => 'Yöneticiyi silin';

  @override
  String get legacyUie8df0b7902 => 'Dokümanları silin';

  @override
  String get legacyUi4ecae3e148 => 'Belgeyi siliyor musunuz?';

  @override
  String get legacyUid1571af327 => 'Şoför hesabı silin';

  @override
  String get legacyUia34ada32da => 'Sensörün Çıkışı';

  @override
  String get legacyUi1ce5593800 => 'Bu belgeyi silin mi?';

  @override
  String get legacyUi6a58093cab => 'Track Link İndir';

  @override
  String get legacyUi9afe6c7b95 => 'Kullanıcı Kaldır';

  @override
  String get legacyUif7ff7065a9 => 'Araçlar Düzeltme';

  @override
  String get legacyUi441bda6cd8 => 'Kaldırılan';

  @override
  String get legacyUif7c094a571 => 'Röportajı kaldırdı';

  @override
  String get legacyUic6bdaac949 => 'Delhi Hakkında';

  @override
  String get legacyUibc4f986ecb => 'Teslimat';

  @override
  String get legacyUi921a6f6b55 => 'Teslimat Logosu';

  @override
  String get legacyUib2c4e6cb46 => 'Demo Login Hakkında';

  @override
  String get legacyUi4675a25777 => 'Demo Login Hakkında';

  @override
  String get legacyUi59013d16af => 'Talep veya sorunu tanımlayın';

  @override
  String get legacyUi55f8ebc805 => 'Açıklama';

  @override
  String get legacyUi388de6fa3a => 'açıklama (isteğe bağlı)';

  @override
  String get legacyUi763630a9ce => 'Açıklama gerekmektedir.';

  @override
  String get legacyUi8a96cce5e5 =>
      'Açıklama en az bir harf veya sayı içermelidir.';

  @override
  String get legacyUidc3decbb93 => 'Ayrıntılar';

  @override
  String get legacyUia5a74a6df0 => 'Cihaz';

  @override
  String get legacyUid69ba8a9eb => 'İletişim + SIM';

  @override
  String get legacyUic587837fda => 'Ürünler IMEI';

  @override
  String get legacyUif59a7a21bb => 'cihazlar kuruluyor';

  @override
  String get legacyUi219288726d => 'Yalnızca bu cihazda';

  @override
  String get legacyUi554dd558bd => 'Device Özet';

  @override
  String get legacyUi20d5df8b4a => 'Cihaz türü';

  @override
  String get legacyUi30de920ef1 => 'Yapılan ve seçilen cihazlar';

  @override
  String get legacyUi3c47b57c83 => 'cihaz yanıt';

  @override
  String get legacyUi6d2870160a => 'Zaman ayarları';

  @override
  String get legacyUi21fe5a18d0 => 'cihaz güncellendi';

  @override
  String get legacyUidf485c8713 => 'Cihazlar';

  @override
  String get legacyUibb73469225 => 'Link kaldırmadan kapatın.';

  @override
  String get legacyUid3e4b30e10 => 'Discard & Refresh için';

  @override
  String get legacyUi427dc4f0cd => 'Yeni yöneticiyi iptal mi ediyorsunuz?';

  @override
  String get legacyUid1b8679c63 => 'Yeni kullanıcıları kapatmak mı?';

  @override
  String get legacyUi6012a2d760 => 'Yeni araç çıkarmak mı?';

  @override
  String get legacyUifb0a3e6787 => 'Disk Kullanımı';

  @override
  String get legacyUi70afe9eff3 => 'İptal';

  @override
  String get legacyUi515aa7ad86 =>
      'Geofence kontekstüel olarak belirlenmiş bir görüntü.';

  @override
  String get legacyUi37bbdde1a6 => 'Geofence sınırlarını haritada göster';

  @override
  String get legacyUi2eebf5225a => 'Haritada kaydedilen yolları göster';

  @override
  String get legacyUifb71a3779e => 'Uzun mesafe multiplikasyon';

  @override
  String get legacyUib3262ecb53 => 'Uzaklık Variety';

  @override
  String get legacyUiac3f0eb0ea => 'Mesafe / Saatler';

  @override
  String get legacyUi2c21f68832 => 'Belge türü';

  @override
  String get legacyUi7615530d7a => 'URL sayfa kullanılamaz.';

  @override
  String get legacyUi6dad05c10e => 'Doküman Eylemleri';

  @override
  String get legacyUibd9a0f027e => 'belge deleted.';

  @override
  String get legacyUi3859bdaa8c => 'Belge Başlığı';

  @override
  String get legacyUi300b6ef0cd => 'Belge türü';

  @override
  String get legacyUi9b10914d8b => 'Domain Hakkında';

  @override
  String get legacyUifb349182fc => 'Domain & Renk';

  @override
  String get legacyUi8b58eea04e => 'Domain ve Marka Renkleri Kaydetildi';

  @override
  String get legacyUi0ec2ae5cda => 'Domain, logo, favicon ve marka renkleri';

  @override
  String get legacyUibfa50c7a38 => 'Çekiliş';

  @override
  String get legacyUi2e617aeb36 =>
      'Haritada çevreler, poligonlar, dörtgenler ve çizgi sınırları çizer.';

  @override
  String get legacyUid952b9d3da =>
      'İlk rotası koridorunu çizerek izlemeye başlayın.';

  @override
  String get legacyUi0ecf1d5bc0 => 'Driving';

  @override
  String get legacyUi845a6bd3ab => 'Sürücü Profili';

  @override
  String get legacyUi450d68e4fe => 'Sürücü Eylemleri';

  @override
  String get legacyUid1ba6aea38 => 'Şoförler görevlendirildi';

  @override
  String get legacyUifbaa386fbc =>
      'Sürücü görevlendirme ve profil aktivitesi burada görünür.';

  @override
  String get legacyUi017bb97653 => 'Yaratan sürücü';

  @override
  String get legacyUif8acdd5348 =>
      'Driver Creation veya driver updates burada görünür.';

  @override
  String get legacyUib057fefdc2 => 'sürücü deleted';

  @override
  String get legacyUi63a7342acd => 'sürücü ad';

  @override
  String get legacyUi8d30cc59a1 => 'Sürücü yetkisiz';

  @override
  String get legacyUia010b0a25f => 'Sürücü güncellenmiş';

  @override
  String get legacyUifdd68e9960 => 'Sürücü Çalışma Alanı';

  @override
  String get legacyUi3d14659ca9 => 'Dürüstlük';

  @override
  String get legacyUi87bd16c150 => 'Dry-run tamamlandı';

  @override
  String get legacyUi91310be76f => 'Dubai için';

  @override
  String get legacyUi1370004da7 => 'Süreç';

  @override
  String get legacyUia051787af6 => 'Her dosya 5 MB veya daha küçük olmalıdır.';

  @override
  String get legacyUi9bb58b2d1b => 'Doğu';

  @override
  String get legacyUi7de491bedc => 'düzenle şirket';

  @override
  String get legacyUi5b7faa9d61 => 'Edit cihazı';

  @override
  String get legacyUicf5ddc10b3 => 'düzenle sürücü';

  @override
  String get legacyUi13a7a7c3a7 => 'Edit Planı';

  @override
  String get legacyUicd280a41f7 => 'düzenle profil';

  @override
  String get legacyUi19d57bd021 => 'Edit SIM Yorumları';

  @override
  String get legacyUi4a0fe224b9 => 'Edit Sensörleri';

  @override
  String get legacyUic8e262db5b => 'Edit Sub Kullanıcı';

  @override
  String get legacyUi38a1cb0f89 => 'Ekip üyesini düzenle';

  @override
  String get legacyUi0e457253ad => 'Edit Kullanıcı';

  @override
  String get legacyUib213eb6d7b => 'Edit Araç';

  @override
  String get legacyUid03750ccbf => 'düzenle şirket';

  @override
  String get legacyUi15141eab3a => 'düzenle profil';

  @override
  String get legacyUi84add5b295 => 'E-posta';

  @override
  String get legacyUi5c10b588a9 => 'e-posta (isteğe bağlı)';

  @override
  String get legacyUi094f6a5934 => 'E-posta veya kullanıcı adı';

  @override
  String get legacyUi79d1feaf62 => 'E-posta statüsü';

  @override
  String get legacyUia674e88b73 => 'E-posta doğrulama';

  @override
  String get legacyUic1feb155ec => 'Demo Login Kullanımı';

  @override
  String get legacyUi7cf7a0d02a => 'Public Signup’a İzin Verin';

  @override
  String get legacyUif6321257f1 => 'Bu linkten yayınlayın.';

  @override
  String get legacyUid093b28018 => 'Yenileme / Yenileme';

  @override
  String get legacyUi0af149c2ed => 'şifreleme';

  @override
  String get legacyUic1f65ddb75 => 'motorun';

  @override
  String get legacyUi49dda3d71a => 'Motor saatleri';

  @override
  String get legacyUi4c9c7856d1 => '6 numaralı kod girin';

  @override
  String get legacyUibc96ad8350 => 'En fazla 2 adet onaylı sayıyı girin';

  @override
  String get legacyUib0e59c93d7 => 'geçerli bir miktar girin.';

  @override
  String get legacyUi6d59e6aee7 =>
      '5 - 500 karakter arasındaki bir neden girin';

  @override
  String get legacyUi571c7347b7 =>
      '5 - 500 karakter arasındaki bir neden girin.';

  @override
  String get legacyUi18b809c9fb => 'Komut metni yazın';

  @override
  String get legacyUid5cd51c7b9 => 'Kredi miktarı girin';

  @override
  String get legacyUibe7572b6c5 => 'Ülke veya toprak içine girin';

  @override
  String get legacyUid148321ad7 => '6 numaralı kodun içeriğini girin';

  @override
  String get legacyUi0d639c50f1 => 'Size gönderdiğimiz 6 rakamlı kod girin';

  @override
  String get legacyUi6d1e849865 =>
      'OTP numaralı mesajı kayıtlı kişiye gönderin.';

  @override
  String get legacyUied634c4edc =>
      'Giriş yapmak için kullanılan e-posta adresini veya kullanıcı adını girin. Hesabınız varsa, zamanla sınırlı bir geri yükleme bağlantısı göndereceğiz.';

  @override
  String get legacyUi1378167d52 => 'Şifrenizi girin';

  @override
  String get legacyUib6334ab817 =>
      'Kullanıcı Adınızı veya E-posta Adresinizi girin';

  @override
  String get legacyUic7fb317725 => 'entite';

  @override
  String get legacyUi04d694e298 => 'ID entitesi';

  @override
  String get legacyUi948542c1d6 => 'Hatalar / Kritik';

  @override
  String get legacyUic250d77524 => 'olay detaylar';

  @override
  String get legacyUi894b1c749d => 'Olaylar ID';

  @override
  String get legacyUif8e451a5d0 => 'Olaylar kullanılamıyor';

  @override
  String get legacyUief09596668 => 'Demo çıkış';

  @override
  String get legacyUia689a999a5 => 'Geçmişi';

  @override
  String get legacyUib98d67213b => 'Expiring için';

  @override
  String get legacyUi57fe01159c => 'Tarih Sona Erdi (Opsiyonel)';

  @override
  String get legacyUi1275b51587 => 'Tarih / Zamanı';

  @override
  String get legacyUi6b440cd506 => 'Tarih Sürdürülebilir';

  @override
  String get legacyUic9f6710324 => 'Gelecekte de eksiklikler yaşanmalıdır.';

  @override
  String get legacyUif3e4fadb9e => 'ihracat';

  @override
  String get legacyUi416a52a386 => 'İhracat KML';

  @override
  String get legacyUi09b28aeb8d => 'FCM Token Hakkında';

  @override
  String get legacyUic2bf1a9df5 => 'FCM Token Son 10';

  @override
  String get legacyUi82da67b211 => 'facebook için';

  @override
  String get legacyUi09fef5d8d9 => 'Başarısız';

  @override
  String get legacyUid68666787d => 'Başarısız Masalar';

  @override
  String get legacyUi706b9a59b6 => 'Şehirler Yükleyemedi';

  @override
  String get legacyUi6eb9516fdf => 'Ülkeleri Yükleyenler Olmadı';

  @override
  String get legacyUi4bc4b2e555 => 'Detayları dolduramıyor';

  @override
  String get legacyUia7bc426a05 => 'Araç detaylarını tam olarak bulamadım.';

  @override
  String get legacyUia17267ffa7 => 'Devletin yükünü bozmadı';

  @override
  String get legacyUi6bb1f1d9fb => 'Durum güncellenemedi';

  @override
  String get legacyUi1656649117 => 'başarısızlık';

  @override
  String get legacyUib7ef43c84d => 'KODU ÇOK ÖZÜR';

  @override
  String get legacyUi41510b1b21 => 'Başarısız Mesaj';

  @override
  String get legacyUi8db6a2f1d3 => 'Hızlı';

  @override
  String get legacyUiadc7ac2ae5 => 'Hızlı';

  @override
  String get legacyUib0f47aaf77 => 'Favicon Hakkında';

  @override
  String get legacyUi7d9baea15f => 'Favicon Güncellenmiş';

  @override
  String get legacyUi2c3cafa4db => 'Dosya';

  @override
  String get legacyUi55fee60744 => 'URL dosya kullanılamaz.';

  @override
  String get legacyUif76f22f075 => 'Dosya 10 MB sınırını aşmaktadır.';

  @override
  String get legacyUi7e184124be => 'Dosya gerekli.';

  @override
  String get legacyUi36f2202687 =>
      'Dosya boyutu 10 MB veya daha küçük olmalıdır.';

  @override
  String get legacyUi937fd74b36 => 'SIM Kart Filtresi';

  @override
  String get legacyUi15db08d15e => 'Filtre Aktivite Günlüğü';

  @override
  String get legacyUi582198fab2 => 'Filtre Yöneticileri';

  @override
  String get legacyUi9911a4c0ed => 'Filtre Cihazları';

  @override
  String get legacyUi6a7fe2dc2c => 'Filtre sürücüler';

  @override
  String get legacyUi5439ccf95d => 'Filtre Geofenz';

  @override
  String get legacyUif1fe9835a2 => 'Filtre Takımı';

  @override
  String get legacyUi8cfc14a859 => 'Filtre Kullanıcıları';

  @override
  String get legacyUia9d1432d0d => 'Filtre Araçları';

  @override
  String get legacyUiaa234fb61d => 'Ateşli';

  @override
  String get legacyUib15839eae8 => 'Firebase Başlangıç';

  @override
  String get legacyUi916a78d701 => 'İlk';

  @override
  String get legacyUic617ebad3b =>
      'Testten önce doğrulama sorunlarını düzeltmek';

  @override
  String get legacyUi4d4e9621c4 => 'Donanma statüsü';

  @override
  String get legacyUi1cc8d18151 => 'Parolanızı mı unuttunuz?';

  @override
  String get legacyUibaa0e2872d => 'Ücretsiz Kredi İmza';

  @override
  String get legacyUi236ddee138 => 'Admin tarafından';

  @override
  String get legacyUi19fe826cc8 => 'e-mail ile';

  @override
  String get legacyUi64346b483c => 'Tam ad';

  @override
  String get legacyUi9f8ce19bf4 => 'Tam adresi';

  @override
  String get legacyUieeb692087d => 'Tam ad';

  @override
  String get legacyUifcee5b52cc => 'GMT Yorumlar';

  @override
  String get legacyUi590df4df1f => 'GMT offset +05:30 formatını kullanmalıdır.';

  @override
  String get legacyUi0933ed5657 => 'GPS model';

  @override
  String get legacyUicbb0014411 => 'Gaz istasyonu';

  @override
  String get legacyUifc45f9b7a9 => 'Generatör';

  @override
  String get legacyUi549f31c53e => 'Yol Yaratma';

  @override
  String get legacyUidfde035f40 => 'GeoKodlama';

  @override
  String get legacyUi5cdf1dbd7e => 'GeoFenç';

  @override
  String get legacyUic09b487feb => 'Replay Yapın';

  @override
  String get legacyUi5442e2b64f => 'GitHub Hakkında';

  @override
  String get legacyUi1efbf15894 =>
      'Aşağı zoom ile yakın araçları gruplara toplamak';

  @override
  String get legacyUiac69db7d02 => 'Gelişme Haritası';

  @override
  String get legacyUibc4359231d => 'GYM’de';

  @override
  String get legacyUifa8a6b01e3 => 'header kopyası';

  @override
  String get legacyUi071c1366b0 =>
      'Daha yüksek hassasiyet daha fazla gözlem kullanır.';

  @override
  String get legacyUi90ccd64974 => 'Geçmiş';

  @override
  String get legacyUic3669ffe53 =>
      'Tarih canlı telemetriyle IMEI ile bir araç gerektirir.';

  @override
  String get legacyUi8d4a22ea2b => 'Tarihsel değerler sayısal değillerdir.';

  @override
  String get legacyUidbb927867e => 'hastanede';

  @override
  String get legacyUi3960ec4ca5 => 'misafirler';

  @override
  String get legacyUiadd03be31a => 'Host, Port ve Şifreleme';

  @override
  String get legacyUi9c4ba7d047 => 'Otelde';

  @override
  String get legacyUi1e3beed01c =>
      'Tarihsel veriler temizlenmeden önce ne kadar süre saklanır.';

  @override
  String get legacyUi2635a51635 => 'Platformda yönetici nasıl tanımlanacak.';

  @override
  String get legacyUi0f053057ee => 'Kullanıcı platformda nasıl tanımlanacak.';

  @override
  String get legacyUi077f5f9dad => 'zaten bir link var';

  @override
  String get legacyUibff7cfa991 => 'ICCID (İşlemci İle İlgili)';

  @override
  String get legacyUidc7458a51a =>
      'IMEI telemetri günlükleri yüklemek için gereklidir.';

  @override
  String get legacyUif4c88fb92e =>
      'IMEI araçlar için gerekli olan araçların sayısı.';

  @override
  String get legacyUi7e77081c51 =>
      'IMEI sipariş vermek için bir komut göndermek gerekir.';

  @override
  String get legacyUif44426c787 =>
      'IMEI Bu araç için kullanılamaz. Sadece canlı haritanın özetini gösterir.';

  @override
  String get legacyUi8a4b9cf4a9 => 'IMEI Kayıp';

  @override
  String get legacyUi11da2cb7f0 => 'IMSI (İşlemci Seçenekleri)';

  @override
  String get legacyUi716f63b96e => 'İkon';

  @override
  String get legacyUi7e5a975b6a => 'kimlik';

  @override
  String get legacyUi2d40c36445 => 'Kontak';

  @override
  String get legacyUif2d738d99c => 'İNGİLİZCE SÜRÜ';

  @override
  String get legacyUi4157fc56ab => 'Resim çok geniş. Max 2 MB izlenme';

  @override
  String get legacyUifcf7141427 => 'Resim çok geniş. Max 5 MB.';

  @override
  String get legacyUieeec98db23 => 'İhracat CSV';

  @override
  String get legacyUieebd26ef51 => 'Aktif - 48 saat';

  @override
  String get legacyUi4b631f6984 => 'Info Hakkında';

  @override
  String get legacyUi29981bf033 =>
      'Bu yönetici hesabına atanan başlangıç kredisi salonu.';

  @override
  String get legacyUi58984ab1ac => 'Başlangıç Kredisi';

  @override
  String get legacyUi5721bbef40 => 'instagram için';

  @override
  String get legacyUi9b5ca633e8 => 'Yetersiz kredi hesapları';

  @override
  String get legacyUi2ab95a4afe => 'İptal Edilen Yönetici Kimliği.';

  @override
  String get legacyUicfa3e9c7e1 => 'oluşturulan bir materyal kaynağıdır.';

  @override
  String get legacyUi32091e3797 => 'İnventörün durumu';

  @override
  String get legacyUia430dcf58c => 'Jane Smith Hakkında';

  @override
  String get legacyUi049874e4f7 => 'KML Klip Çekilişi';

  @override
  String get legacyUi62fc561458 => 'İsteğe devam';

  @override
  String get legacyUic67dd20ee8 => 'anahtar';

  @override
  String get legacyUi52c4afe84f => 'Landmark Stüdyoları';

  @override
  String get legacyUid1c69a859a => 'Sonuncu';

  @override
  String get legacyUi43df3046ba => 'Son değişim';

  @override
  String get legacyUi7a78ad49d8 => 'Geçen ayın gelirleri';

  @override
  String get legacyUicec3d948d9 => 'Son Ödeme';

  @override
  String get legacyUiada1b72559 => 'Son kontrol';

  @override
  String get legacyUi43dab84ff6 => 'Son Login';

  @override
  String get legacyUib916a123cc => 'Geçen ayın gelirleri';

  @override
  String get legacyUi76c1ed9309 => 'Geçen hafta';

  @override
  String get legacyUieb3a622ae8 => 'Uzun / uzun';

  @override
  String get legacyUi1e5421b5bc => 'Çevre / LNG';

  @override
  String get legacyUidecd7ca800 => 'Sonraki İçerik';

  @override
  String get legacyUiefaed3a1b0 => 'Şifreyi mevcut tutmak için boş bırakın';

  @override
  String get legacyUib8100f5ba8 => 'Kütüphane';

  @override
  String get legacyUi3229609e15 => 'lisanslı';

  @override
  String get legacyUi99929a05d8 => 'Lisanslar engellenmiş';

  @override
  String get legacyUi7452738cf9 => 'İzin Verilmiş';

  @override
  String get legacyUibbe96bcfaa => 'Kullanılan lisans';

  @override
  String get legacyUib957e7bd7b => 'Bloklı Lisans';

  @override
  String get legacyUiee92c8a4b6 => 'lisans';

  @override
  String get legacyUi6731d7cd1a => 'Işık Logo';

  @override
  String get legacyUi6a1c6c8807 => 'Logo Güncellenmiş';

  @override
  String get legacyUi24d948e4bd => 'limitleri';

  @override
  String get legacyUied1ed2b68d => 'Link kopyaladı';

  @override
  String get legacyUi36d1b59b88 =>
      'Araç, bir ana kullanıcıya, GPS cihazına ve fiyat planına bağlanmaktadır.';

  @override
  String get legacyUi6b6390a441 => 'Linkedin Hakkında';

  @override
  String get legacyUi4ac08d16b8 => 'Önceki HaberlerGüncel Haberler';

  @override
  String get legacyUidfe60ca92e => 'Daha Fazla Yükle';

  @override
  String get legacyUifc53db81a0 => 'Serverden Daha Fazla İndir';

  @override
  String get legacyUi949d7ee41c => 'Yaşlılar Yükle';

  @override
  String get legacyUi6db90a0ab6 => 'yükle';

  @override
  String get legacyUi326ad2f9f8 => 'Gönderilen araçların yüklenmesi';

  @override
  String get legacyUi8936529136 => 'Kullanılabilir araçların yüklenmesi';

  @override
  String get legacyUi9f1e0ce448 => 'Belgeler yükleme';

  @override
  String get legacyUide261e9b89 => 'yükleniyor kayıtlar';

  @override
  String get legacyUi324989adf0 => 'Sensör Yükü';

  @override
  String get legacyUid219c68101 => 'Lokasyon';

  @override
  String get legacyUi2350df02c2 => 'Log detaylar';

  @override
  String get legacyUiaacbd6aa68 => 'Kayıt ID';

  @override
  String get legacyUia3d749050e => 'Kullanıcı olarak login';

  @override
  String get legacyUi31a519ee99 =>
      'Login, Password veya Hesap Durumu Değişiklikleri Burada Gösterilecektir.';

  @override
  String get legacyUi16b583cf21 => 'Logs kullanılamıyor';

  @override
  String get legacyUi4c57f0c88d => 'Londra';

  @override
  String get legacyUi3bf98fa618 => 'Mark Okunma';

  @override
  String get legacyUia95e85aed5 => 'Max için';

  @override
  String get legacyUi35f72dc38d => 'Max Hız';

  @override
  String get legacyUi03a68b7d8b => 'Hafıza Kullanımı';

  @override
  String get legacyUi68f4145fee => 'Mesaj';

  @override
  String get legacyUi54a144c1dd => 'Mesaj Gönderisi';

  @override
  String get legacyUi23b9e4546e =>
      'Burada bir flotta yöneticisi ile iletişime geçin.';

  @override
  String get legacyUi8d546a6dea => 'Meta Hakkında';

  @override
  String get legacyUi251edc0eb5 => 'meta veri';

  @override
  String get legacyUic0b8960edf => 'Metadata Kopyalanması';

  @override
  String get legacyUi7eb0cee888 => 'Min ile';

  @override
  String get legacyUib6bcd4535a => 'En az 3 karakter…';

  @override
  String get legacyUi925c181c00 => 'Minimum 6 karakter';

  @override
  String get legacyUi092f99ea11 => 'dakikalar';

  @override
  String get legacyUib1d7024593 => 'Mobil';

  @override
  String get legacyUia0d9c28a1e => 'Mobil ( Seçmeli )';

  @override
  String get legacyUi5968acfb01 => 'mobil numara';

  @override
  String get legacyUic242b24d94 => 'Mobil Prefix Kullanımı';

  @override
  String get legacyUi802cdad736 => 'Mobil Push İndir';

  @override
  String get legacyUi00618b3856 =>
      'İletişim için kullanılan cep telefonu ve e-posta.';

  @override
  String get legacyUi5d96299833 => 'Mobil Numara (Opsiyonel )';

  @override
  String get legacyUi2ab961738f => 'Mobil Öncesi';

  @override
  String get legacyUi90ee975346 => 'Mobil Prefix (Opsiyonel)';

  @override
  String get legacyUiaa6630b79b => 'Mobil Push kayıtları kaldırıldı.';

  @override
  String get legacyUia1e34f9157 => 'Daha fazla eylem';

  @override
  String get legacyUi86c0a35ec8 => 'Daha fazla seçenek';

  @override
  String get legacyUi69d9f3e5ae => 'müze';

  @override
  String get legacyUi4ff2aa7688 => 'My talepler';

  @override
  String get legacyUi2e65b706ae => 'İsim ve kod gerekli.';

  @override
  String get legacyUi1eee3afea2 => 'Yol tarifi';

  @override
  String get legacyUiccfb5f0286 => 'yeni POI';

  @override
  String get legacyUi4894cb39ee => 'Yeni şifre';

  @override
  String get legacyUidcaa5db473 => 'yeni talep';

  @override
  String get legacyUib85e445f60 => 'Yeni Kullanıcı';

  @override
  String get legacyUia273c96341 => 'Yeni Araç';

  @override
  String get legacyUie0725b6664 => 'Yeni GeoFence';

  @override
  String get legacyUif39fa269a9 => 'Yeni Yol';

  @override
  String get legacyUi395e182389 => 'Yeni kullanıcılar burada ortaya çıkacak.';

  @override
  String get legacyUi2213317245 => 'Yeni araçlar da buraya gelecek.';

  @override
  String get legacyUi4bfc194b68 => 'Sonraki Sayfa';

  @override
  String get legacyUi1097b553dc => 'Geceye';

  @override
  String get legacyUi4276e6ab2a => 'hayır veri';

  @override
  String get legacyUi3de93f521b => 'hayır cihaz';

  @override
  String get legacyUi79858167e6 => 'henüz hiç bir zaman';

  @override
  String get legacyUia434e9985c => 'Tedarikçi yok';

  @override
  String get legacyUi7094ba4f01 =>
      'Aktif bir görev yok. Yeni geziler, dispatch\'in onları atadığı zaman burada görünür.';

  @override
  String get legacyUia9206f399a => 'hayır aktivite kayıtlar';

  @override
  String get legacyUi8bd5b910e5 => 'Aktivite kayıtlar bulunamadı';

  @override
  String get legacyUic38a37a193 => 'Hiçbir aktivite filtresini karşılaştırmaz.';

  @override
  String get legacyUibff9905096 => 'Henüz kayıtlı bir etkinlik yok.';

  @override
  String get legacyUi0f5cca70f8 => 'Yönetici Bulunamadı';

  @override
  String get legacyUi31d3df94ab => 'Yönetici bulamadım';

  @override
  String get legacyUic0d322c2b0 => 'Adopsiyon Bilgileri Yok';

  @override
  String get legacyUie5d64448e5 => 'Uyarı yok';

  @override
  String get legacyUi501176c9f8 => 'Analiz verileri yok';

  @override
  String get legacyUi63f5349bb8 => 'Kullanıcılar için hiçbir ayrım yapılmamış';

  @override
  String get legacyUi852751d61f => 'Tüketilen araçlar yok';

  @override
  String get legacyUi7546829892 => 'Biletleme etkinliği bulunamadı.';

  @override
  String get legacyUi657275c0c1 => 'Bu ülke için mevcut şehirler yok';

  @override
  String get legacyUia130e0f01b => 'Tarih Komutanlığı Yok';

  @override
  String get legacyUi92db635f14 => 'hayır komut yet.';

  @override
  String get legacyUi14a4bfc72c => 'Bu ay hiç bir yolculuk yapılmadı.';

  @override
  String get legacyUiee9c2e1df0 => 'Config yok';

  @override
  String get legacyUic3017a3316 => 'henüz konuşma yok';

  @override
  String get legacyUic140165b8f => 'Henüz kredi tarihi yok.';

  @override
  String get legacyUic8114767e8 => 'Dashboard Configuration Yapılmamış';

  @override
  String get legacyUi7be70212b0 => 'Bu aralığa dair gün ve gece verileri yok.';

  @override
  String get legacyUi2a4eb69350 => 'Detaylar yok';

  @override
  String get legacyUi03ca0261ac => 'hayır cihaz';

  @override
  String get legacyUi893d388d16 =>
      'Bu araç için herhangi bir cihaz belirlenmemiştir.';

  @override
  String get legacyUi8386fe15ef => 'Belgeler yok';

  @override
  String get legacyUi017ce6604c => 'Hiçbir belge yüklü';

  @override
  String get legacyUiec7eb3c93e => 'Henüz hiçbir belge yüklemedi.';

  @override
  String get legacyUi54e1079e44 =>
      'Henüz belgeler yok. Upload butonunu kullanarak ilk belgenizi yükleyin.';

  @override
  String get legacyUia419748e62 => 'Sürücü aktivitesi bulunamadı.';

  @override
  String get legacyUi98e6629503 =>
      'Sürücü belge türleri yapılandırılmamaktadır. Yöneticinizden bir tane ekleyin.';

  @override
  String get legacyUi36f5cbf894 => 'Sürücü belgeleri yok';

  @override
  String get legacyUic5dc9718a6 => 'hayır sürücü';

  @override
  String get legacyUi7a127d70b3 => 'Şoförler mevcut değil';

  @override
  String get legacyUi9c8198d34d => 'Sürücü Bulunamadı';

  @override
  String get legacyUi208ffc64d1 => 'Olay Detayları Bulunamadı';

  @override
  String get legacyUiec11a02374 =>
      'Seçilen tarih aralığı ve filtreler için hiçbir olay yoktur.';

  @override
  String get legacyUia48cbba615 => 'Hiçbir olay bulunamadı';

  @override
  String get legacyUi81ab95b9f0 => 'Henüz hiçbir etkinlik';

  @override
  String get legacyUi774a252215 => 'Dosya mevcut değil.';

  @override
  String get legacyUi35f65e1e57 => 'GeoFence kullanılamaz';

  @override
  String get legacyUi019549899f => 'GeoFence yok henüz';

  @override
  String get legacyUi5358cec56d => 'Tarihsel noktalar yok';

  @override
  String get legacyUia0ed9c8031 => 'Bu alanda tarihsel bir nokta yok.';

  @override
  String get legacyUi8bf09d954a => 'Araçlar mevcut değil';

  @override
  String get legacyUif48787eb30 => 'Bulunamadı Kayıtlı';

  @override
  String get legacyUi6b68d448a0 => 'Bu araç için hiçbir kayıt bulunamadı';

  @override
  String get legacyUic7462a9dac => 'Henüz kayıt yok';

  @override
  String get legacyUi1db215fbaa => 'Aramanız için herhangi bir karşılaşma yok.';

  @override
  String get legacyUia734fde29a => 'Karşılaştırma Zamanı';

  @override
  String get legacyUi2d928306c1 => 'Sürücüler arasında eşleşme yok';

  @override
  String get legacyUid6e8839481 => 'Geofence ile eşleşmiyor';

  @override
  String get legacyUif6830db2e7 => 'Karşılaştırma Logosu';

  @override
  String get legacyUi748bd377da => 'Rekorlar eşleşmiyor';

  @override
  String get legacyUi6590e5eab8 => 'Yolları eşleştirme';

  @override
  String get legacyUid17e9558cf => 'Kullanıcılar için uygun olmayan';

  @override
  String get legacyUif1d8690cd7 =>
      'Karşılaştırılan araçlar bulunamadı. Farklı bir arama veya filtreleme deneyin.';

  @override
  String get legacyUic04921f8d9 => 'henüz mesaj yok';

  @override
  String get legacyUi2449a03436 => 'Modası olmayan veri';

  @override
  String get legacyUi50806db52e =>
      'No notification settings found (Bilgi ayarları bulunamadı)';

  @override
  String get legacyUic1f531f996 => 'Ödeme Bulunamadı';

  @override
  String get legacyUiaf4a7f06d0 => 'Planlar bulunamadı';

  @override
  String get legacyUi4ae157aff3 => 'Son zamanlarda uyarı yok.';

  @override
  String get legacyUi26776d0320 => 'Son Kullanıcılar Yok';

  @override
  String get legacyUi42ec1ecf96 => 'Yeni araçlar yok';

  @override
  String get legacyUi9833364a35 => 'Yollar mevcut değil.';

  @override
  String get legacyUid233dd5d9f => 'henüz yol yok';

  @override
  String get legacyUic9bfb1492b => 'Güvenlik aktivitesi bulunamadı.';

  @override
  String get legacyUid07b6b93d6 => 'Seçilebilir araçlar yok';

  @override
  String get legacyUi5653bf7251 => 'Bu alan için sensör noktası yok.';

  @override
  String get legacyUi1ef59c9c2b => 'Sensör yok';

  @override
  String get legacyUi3c30b80f16 => 'Bu araç için sensörler ayarlanmadı.';

  @override
  String get legacyUicbae766d34 => 'Hiçbir aktivite ayarları bulunamadı.';

  @override
  String get legacyUicd0c79d188 => 'Link paylaşımları';

  @override
  String get legacyUi9eac2f6695 => 'Bu ülke için mevcut olmayan ülkeler';

  @override
  String get legacyUid05ab60501 => 'İstatistiksel veriler yok';

  @override
  String get legacyUi4b78e836ec => 'hayır Sub-kullanıcılar';

  @override
  String get legacyUib30adf9758 => 'Kullanıcılar için kullanılabilir olmayan';

  @override
  String get legacyUi3a1fa8f145 => 'Takım üyesi bulunamadı';

  @override
  String get legacyUi12c6f10a41 => 'Telemetri Detayları Bulunamadı';

  @override
  String get legacyUi429d6e6ece => 'Telemetri kayıtları bulunamadı';

  @override
  String get legacyUiea04e18b66 => 'Bu kategoride en yüksek fiyatlar yok.';

  @override
  String get legacyUi48d2d8da35 => 'Ticari işlemler yok';

  @override
  String get legacyUid60c045dd2 => 'Transaction Bulunamadı';

  @override
  String get legacyUif794b6c6d1 => 'Henüz işlem yok.';

  @override
  String get legacyUi8d92589518 => 'Trend Veri Yok';

  @override
  String get legacyUi7d3e5f72b8 => 'Bu bakış açısıyla hiçbir şey yok.';

  @override
  String get legacyUib4c96ae04e => 'Bağlantısız kullanıcı bulamadım.';

  @override
  String get legacyUi4b3155e704 =>
      'Hiçbir bağlantısız kullanıcı aramanızı eşleştirmez.';

  @override
  String get legacyUid9c71203a5 => 'Seçilen aralığın kullanım verileri yok.';

  @override
  String get legacyUic4b060bd59 => 'hayır kullanıcılar';

  @override
  String get legacyUi5cc2b29f54 => 'Kullanıcılar Gönderilmemiş';

  @override
  String get legacyUi3b614a59c7 => 'Kullanıcılar kullanılabilir değil';

  @override
  String get legacyUi612eb3c64c => 'Kullanıcılar bulunamadı';

  @override
  String get legacyUie611ef5702 => 'Kullanıcılar bulunamadı';

  @override
  String get legacyUif800dfd722 =>
      'GPS yol veya durma işaretçileri geri gönderilmedi.';

  @override
  String get legacyUib96ee669b0 => 'Araç aktivitesi bulunamadı.';

  @override
  String get legacyUi748eafd21d => 'hayır araç';

  @override
  String get legacyUi8fbc8deb7a =>
      'Şu anda haritada araçlar görülebilir değil.';

  @override
  String get legacyUi72ed5bbcdf => 'Henüz araçlar dağıtılmadı.';

  @override
  String get legacyUi7223e6b8cb => 'hayır araç atanmış.';

  @override
  String get legacyUiac0e4dbd5b => 'Araçlar mevcut değil';

  @override
  String get legacyUic578cfdbd5 => 'Araç bulunamadı';

  @override
  String get legacyUie1de5f8ce2 => 'Araçlar aramanızı eşleştirmiyor.';

  @override
  String get legacyUia41b297cf1 => 'Haftalık karşılaştırma verileri yok.';

  @override
  String get legacyUi35163920f3 => 'Widgetler Konfigürasyon Yapılmamış';

  @override
  String get legacyUi45e118d056 => 'Normal olarak';

  @override
  String get legacyUif8e45b2be2 => 'Kuzey';

  @override
  String get legacyUi2c924e3088 => 'Notu';

  @override
  String get legacyUi2fd5716446 => 'Yorumlar (Opsiyonel )';

  @override
  String get legacyUicf62dbc83d => 'Etiket / Açıklama';

  @override
  String get legacyUi3e56dbb775 => 'Bu belge hakkında notlar';

  @override
  String get legacyUi7faf33fcca => 'ihracat yapacak bir şey yok';

  @override
  String get legacyUi76544814eb => 'İletişim Eylemleri';

  @override
  String get legacyUi4eb32de6c9 => 'İletişim ayarları başarıyla kaydedildi.';

  @override
  String get legacyUi8ca2cb9290 => 'Kilometre sayacı';

  @override
  String get legacyUi6c3a72eaf6 => 'Ofisler';

  @override
  String get legacyUi63f34dd211 => 'Yaşlılık';

  @override
  String get legacyUi35c5d4307a => 'Yaşlılar Röportajı';

  @override
  String get legacyUi9f8f7411e8 =>
      'Bir veya daha fazla seçilen araç hatalıdır.';

  @override
  String get legacyUie81cd61ea1 =>
      'Sadece kullanıcılara atanan araçlar paylaşılabilir.';

  @override
  String get legacyUicf9b77061f => 'Açık';

  @override
  String get legacyUi8f5f529938 => 'Açık / Save';

  @override
  String get legacyUi55d00c31ab => 'Açık Araçlar';

  @override
  String get legacyUicc6b7ec50c => 'Açık açılmamış sayfa CSV';

  @override
  String get legacyUi99bd9c01d7 => 'OpenVTS Haberler';

  @override
  String get legacyUic1b94f880c => 'Seçmeli miktar';

  @override
  String get legacyUi7afdcf3257 => 'Seçmeli E-posta';

  @override
  String get legacyUic553137ef5 => 'Mobil Seçenekleri';

  @override
  String get legacyUi410d481882 => 'Opsiyonel notlar';

  @override
  String get legacyUi4f8f9c2bba => 'Opsiyonel Kayıt veya Not';

  @override
  String get legacyUi3494a60f96 => 'Opsiyonel Kullanıcı Adı';

  @override
  String get legacyUia493c04fb5 => 'Seçmeli; En az 3 karakter girin';

  @override
  String get legacyUi6bf5da9c08 => 'seçenekleri';

  @override
  String get legacyUidefe0db589 => 'Sipariş için';

  @override
  String get legacyUi6e6a6f2086 => 'Diğer';

  @override
  String get legacyUi4bed336194 => 'çıkış';

  @override
  String get legacyUi9e339da256 => 'Hızlıca İzin Verilebilir';

  @override
  String get legacyUi0efc2e6be4 => 'Genel Bakış';

  @override
  String get legacyUi3e90e4cbf4 => 'mülkiyet';

  @override
  String get legacyUi07afcc61d8 => 'Paket Tipi';

  @override
  String get legacyUif92c24e8df => 'Parkı';

  @override
  String get legacyUi07ba1bef85 => 'partiler';

  @override
  String get legacyUi8be3c943b1 => 'Parola';

  @override
  String get legacyUi408255ed02 => 'Şifre (Opsiyonel olarak)';

  @override
  String get legacyUi092a16e7af => 'Şifre Değiştirildi';

  @override
  String get legacyUi47fa528931 => 'Şifre değişti';

  @override
  String get legacyUi3efdbb2011 => 'şifre updated!';

  @override
  String get legacyUi8ac0c75d5e =>
      'Tam reset bağlantısı veya token e-postanızdan takın. Reset bağlantıları tek kullanımlıdır ve otomatik olarak sona erer.';

  @override
  String get legacyUi5616b61bb7 => 'Yürüyüş JSON';

  @override
  String get legacyUif8c3596eab => 'Payload JSON objektiyle geçerli olmalıdır.';

  @override
  String get legacyUi23b35c414a => 'Ödeme Modu';

  @override
  String get legacyUi670d2a76c7 => 'Ödeme Modu *';

  @override
  String get legacyUi662210d869 => 'Payment Mode Breakdown Hakkında';

  @override
  String get legacyUia629fd8a2e => 'Ödeme türü';

  @override
  String get legacyUi43f8c9c90f => 'Ödeme işlemleri burada gösterilecektir.';

  @override
  String get legacyUi8fbf2ec0dd => 'Ödeme Modu';

  @override
  String get legacyUi653c04fc42 =>
      'Ödeme modunun dağılımı bu aralığa göre kullanılamaz.';

  @override
  String get legacyUidbc3c0ca72 => 'Ödeme kayıtları';

  @override
  String get legacyUi197b45d161 => 'Ödeme Referansları';

  @override
  String get legacyUi96f608c16c => 'Beklemede';

  @override
  String get legacyUid1240d2832 => 'Başarısız / Failed';

  @override
  String get legacyUi9126c119ae => 'Ödeme bekleme';

  @override
  String get legacyUib4ebfb2f75 => 'Ödeme bekleme';

  @override
  String get legacyUi167a47ff3e => 'Yapılan performans';

  @override
  String get legacyUi1785713451 => 'izin';

  @override
  String get legacyUid06d555709 => 'izinleri';

  @override
  String get legacyUi1e99c04657 => 'Güncellenmiş izinler';

  @override
  String get legacyUi0219adf447 => 'Kişisel Bilgiler ve Adres';

  @override
  String get legacyUib1b9e59387 => 'Kişisel Bilgiler';

  @override
  String get legacyUi77064d5265 => 'Telefonu';

  @override
  String get legacyUi26730cddc4 => 'Kısmetse CSV';

  @override
  String get legacyUif2c5ca7b8c => 'Posta kodu';

  @override
  String get legacyUifd25c49d56 => 'Pincode (İşlemci İle Seçenek)';

  @override
  String get legacyUiae2f98a099 => 'Planı';

  @override
  String get legacyUiec0632cbbf => 'Plan Adı';

  @override
  String get legacyUi2b366a2f95 => 'Plan Fiyatı';

  @override
  String get legacyUi7f97f6a268 => 'Plan oluşturulmuş ve seçilmiş';

  @override
  String get legacyUi2db331cefa => 'Ödeme';

  @override
  String get legacyUi7d86677521 => 'Ödeme Numarası';

  @override
  String get legacyUia6b7aa4d9c => 'Çekiliş Numarası (Opsiyonel)';

  @override
  String get legacyUif2ce282e2d => 'Ödeme Numarası';

  @override
  String get legacyUi09d9c23846 => 'Çıkış Numarası (Opsiyonel)';

  @override
  String get legacyUi123a7f2fcc => 'Platformu';

  @override
  String get legacyUi16596c477e =>
      'Platform davranışı, kayıt, coğrafi kodlama ve tutma.';

  @override
  String get legacyUid095e279b3 =>
      'Devam etmeden önce belirtilen alanları düzeltin.';

  @override
  String get legacyUi51668149ea => 'Lütfen bir yönetici seçin.';

  @override
  String get legacyUife035157cd => 'Portı';

  @override
  String get legacyUi16c2eb4dbb => 'limanları';

  @override
  String get legacyUib629d4165b => 'Posta kodu';

  @override
  String get legacyUib86b6a2b3b => 'Posta kodu (Opsiyonel)';

  @override
  String get legacyUi90eceb016c => 'Prefiksin';

  @override
  String get legacyUif1fbb2b43d => 'Önizleme';

  @override
  String get legacyUiba3e0b4a86 => 'Preview Güncellenmiş';

  @override
  String get legacyUi81f547195b => 'Önceki Sayfa';

  @override
  String get legacyUi3e8248e32e => 'Fiyat';

  @override
  String get legacyUi15ac0c0a27 => 'Fiyat Planı';

  @override
  String get legacyUid3dcce7d10 => 'birincil renk';

  @override
  String get legacyUi170f443f36 => 'Birincil kullanıcı';

  @override
  String get legacyUia1055f11a9 => 'birincil renk';

  @override
  String get legacyUic1ee865b42 => 'Ana Renk (Hex)';

  @override
  String get legacyUi0554f68465 => 'Birincil kullanıcı';

  @override
  String get legacyUi1e5947a051 =>
      'Ana kullanıcı, cihaz, araç türü ve fiyat planı gereklidir.';

  @override
  String get legacyUi886cbff9d9 => 'Öncelik';

  @override
  String get legacyUi7e7302bb73 => 'Profil henüz yüklemedi.';

  @override
  String get legacyUi5049e8f42b => 'Profil Fotoğrafları Güncellenmiş';

  @override
  String get legacyUi49ba5b4d7b => 'Profil ayarları kullanılamıyor';

  @override
  String get legacyUibcf7629607 => 'profil güncellendi';

  @override
  String get legacyUibda244507b =>
      'Profili, şirketi veya yapılandırma değişiklikleri burada görünür.';

  @override
  String get legacyUi204be1a53a => 'Projeye';

  @override
  String get legacyUi5c620cdb78 => 'Testi türü';

  @override
  String get legacyUi1ed77c3f7f => 'Protokolü';

  @override
  String get legacyUi7ceee3f361 => 'sağlayıcı';

  @override
  String get legacyUi767359109d => 'sağlayıcı Ref';

  @override
  String get legacyUi8d80f9c731 => 'Tedarikçi Kapsamı Sona Erdi';

  @override
  String get legacyUi8a87202949 => 'URL kişi tarafından kullanılamıyor.';

  @override
  String get legacyUi411c13db3b => 'Kredi ve hoş geldin kredi.';

  @override
  String get legacyUicf0a64d03d =>
      'Yeniden yüklemeyi ve profilinizi yeniden yükleyin.';

  @override
  String get legacyUic8f58b21ae =>
      'Yenilemek için çekin veya yeni bir sürücü ekleyin.';

  @override
  String get legacyUi011bc421c2 =>
      'Yenilemek için çekin veya yeni bir alt kullanıcı oluşturun.';

  @override
  String get legacyUi6a599877d7 => 'Çekiliş';

  @override
  String get legacyUia16c5bbe4b => 'Range Hakkında';

  @override
  String get legacyUida433cd41e => 'ham';

  @override
  String get legacyUice09c15f57 => 'Raw paketleri';

  @override
  String get legacyUia3ccb33027 => 'Rizeye';

  @override
  String get legacyUi2af51c3e17 => 'Şifreyi yeniden girin';

  @override
  String get legacyUi852b438f91 => 'Okumak';

  @override
  String get legacyUid14d593883 => 'Tüm oku';

  @override
  String get legacyUi00db810078 => 'Adaptasyonun Sebepleri';

  @override
  String get legacyUid4835a2d13 => 'Ödeme Sebebi (5-500 karakter)';

  @override
  String get legacyUi03c3ccd3ff => 'Son Haberler Uyarı';

  @override
  String get legacyUi3abf211c93 => 'Son ödeme';

  @override
  String get legacyUi93c62de33f => 'Son Kullanıcılar';

  @override
  String get legacyUi6b33999078 => 'Son Araçlar';

  @override
  String get legacyUi790a1b9e7b =>
      'Son etkinlik, arka uçun geri döndüğünde burada görünür.';

  @override
  String get legacyUic1541851a1 => 'Son Hizmet Etkinliği';

  @override
  String get legacyUi204110a010 =>
      'Son kullanıcılar, kontrol panosu genel bakışları onları geri verirken burada görünür.';

  @override
  String get legacyUida67fde0f7 => 'Son zamanlarda';

  @override
  String get legacyUi7df7c0bb40 => 'Alıcı E-posta';

  @override
  String get legacyUi8ee92c936a => 'Kullanıcı / User';

  @override
  String get legacyUi6577ced3c0 => 'Ödeme rekoru';

  @override
  String get legacyUib19313692e => 'Kayıtlı tarafından';

  @override
  String get legacyUi471b94d402 => 'Yinele';

  @override
  String get legacyUidb1c784524 => 'Referans';

  @override
  String get legacyUic9dc8442d5 => 'Referans (Opsiyonel olarak)';

  @override
  String get legacyUie3039b8476 => 'Referans ( Seçmeli )';

  @override
  String get legacyUid8b2ee1dcd => 'Max uzunluğu 200';

  @override
  String get legacyUi7a8e2a362c =>
      'Referans 100 karakter veya daha az olmalıdır.';

  @override
  String get legacyUi483e715402 => 'Yenileme Yöneticileri';

  @override
  String get legacyUif2b5787c06 => 'Düzeltme Dashboard';

  @override
  String get legacyUie75f05fced => 'Sürücüler için refresh';

  @override
  String get legacyUiebbc55f9ce => 'Tarihini Yenilemek';

  @override
  String get legacyUid0512701b2 => 'Yenileme inventorları';

  @override
  String get legacyUif6cf59106a => 'Taze mesajlar';

  @override
  String get legacyUid7cb2b4eea => 'Raporlama seçenekleri refresh';

  @override
  String get legacyUi323540a087 => 'Refresh ayarları';

  @override
  String get legacyUiade15a52e2 => 'Yenileme statüsü';

  @override
  String get legacyUie4d3b8b5ff => 'Refresh Ekibi';

  @override
  String get legacyUi12f92ceb6e => 'Biletleri Yenilemek';

  @override
  String get legacyUi3367ca735f => 'Transaction refresh işlemleri';

  @override
  String get legacyUi892f6f322d => 'Kullanıcıları Yenileme';

  @override
  String get legacyUidf50facb6a => 'Araçları Yenileme';

  @override
  String get legacyUid42d9c1932 => 'Widget Yenileme';

  @override
  String get legacyUia844fcf834 => 'kayıtlı';

  @override
  String get legacyUi9aba73febb => 'Son 10 kayıtlı';

  @override
  String get legacyUic498221a5a => 'Kayıt Tarihi';

  @override
  String get legacyUi20e264f6a1 => 'Bağlantı durdurma';

  @override
  String get legacyUi62d14389b3 => 'Reload Doküman Tipleri';

  @override
  String get legacyUia2653dac4a => 'Notlar';

  @override
  String get legacyUie963907dac => 'Kaldır';

  @override
  String get legacyUi0fcc6594fc => 'Bağlantıları kaldırın';

  @override
  String get legacyUi48666118ca => 'Metadata Row kaldırma';

  @override
  String get legacyUif96ba1e583 => 'Bu sürücüden araç ataması kaldırmak mı?';

  @override
  String get legacyUi0165f7088a => 'Yeniden';

  @override
  String get legacyUib219a06163 => 'Yenilenmiş Araç';

  @override
  String get legacyUi4913250b6c => 'Yıllık Kapsamlılık Yenileme';

  @override
  String get legacyUif192fe3e94 => 'Yıllık kapsama alanı mı?';

  @override
  String get legacyUi1cce449350 => 'Aynı anda 100\'e kadar araç yenileme';

  @override
  String get legacyUi714c2b126f => 'Aynı anda 100 araç yenileme.';

  @override
  String get legacyUibb47b991fe => 'Yenileme İsteği';

  @override
  String get legacyUiac2377c0dd => 'Hızlıca tekrar';

  @override
  String get legacyUi5cc45fda55 =>
      'Cevaplar burada konuşma başladığı zaman ortaya çıkacaktır.';

  @override
  String get legacyUid7a41420c8 =>
      'Cevaplar bilet konuşması başladığı zaman burada görünür.';

  @override
  String get legacyUi1f21d9edca => 'Cevap çok uzun.';

  @override
  String get legacyUi4c7c79f6a9 => 'Mesajı cevaplamak gerekmektedir.';

  @override
  String get legacyUic9e8dd4159 => 'Cevap başarılı bir şekilde gönderildi.';

  @override
  String get legacyUi5ce1bacd48 => 'Cevap gönderdi';

  @override
  String get legacyUi49072e5767 => 'Cevapla ( seçmeli )';

  @override
  String get legacyUi6e2c712363 => 'Rapor Sorunu';

  @override
  String get legacyUi0ca4fce136 => 'Rapor Tipi';

  @override
  String get legacyUi4857497af3 => 'Yeni bir link istiyorsanız';

  @override
  String get legacyUida30a140cc => 'Araç yenilemeyi mi istiyorsunuz?';

  @override
  String get legacyUic26bf60fed => 'İsteyen';

  @override
  String get legacyUi1d3cb8a962 => 'Kodu Yeniden Gönder';

  @override
  String get legacyUi56553100b0 => 'Filtre Yeniden Kullanımı';

  @override
  String get legacyUibb02ea158c => 'Link veya token yeniden kurulumu';

  @override
  String get legacyUi3ddc852b26 => 'Kuzey Yeniden';

  @override
  String get legacyUi5c4bc97ee5 => 'Şifreyi sıfırla';

  @override
  String get legacyUi4f21821190 => 'cevaplandı';

  @override
  String get legacyUi966ea65ee9 => 'Cevapla hex';

  @override
  String get legacyUi3585d7553d => 'Restoranı';

  @override
  String get legacyUiab6d02bfbb => 'Yönetici tarafından sınırlandırılmış';

  @override
  String get legacyUic7199d9e95 => 'Tutuklama';

  @override
  String get legacyUi9393bfa8e2 => 'Tutuklama Süresi';

  @override
  String get legacyUibf1c27deea => 'Geri Dönüşümlü Para Yükle';

  @override
  String get legacyUi2e84dd3c7d => 'Register İndir';

  @override
  String get legacyUic507a566fc => 'Geri Dönüş GeoKodlama Hassasiyet';

  @override
  String get legacyUi7148d08646 => 'Ripple Hakkında';

  @override
  String get legacyUic3f104d136 => 'rolü';

  @override
  String get legacyUib1b392607d => 'koşmak';

  @override
  String get legacyUi26c35575bf => 'Sensörlü çalıştırma';

  @override
  String get legacyUiba51f0a9fa => 'Tarih Arama Yapın';

  @override
  String get legacyUia84c30c93c => 'Temizlemeyi sürdürebilirsiniz';

  @override
  String get legacyUibd4e4bc9f2 => 'SIM numarası';

  @override
  String get legacyUi135447fb8f => 'SIM Tekrar';

  @override
  String get legacyUi3454bbef7f => 'SIM sağlayıcı';

  @override
  String get legacyUi0366e95ddf => 'SIM Üye (Özel)';

  @override
  String get legacyUi4636ab9e9a => 'SIM güncelleme yapıldı.';

  @override
  String get legacyUi12897d0b88 => 'SIM Yorumlar';

  @override
  String get legacyUi1f4f5e7e3c => 'SMTP Hesap Hesabı';

  @override
  String get legacyUi7d08205aa6 => 'SMTP kurtarma';

  @override
  String get legacyUia70c3bcf1d => 'San Francisco';

  @override
  String get legacyUi340bbc7875 => 'Uydular';

  @override
  String get legacyUidb95397447 => 'KDV’ye KDV';

  @override
  String get legacyUifa2984b367 => 'Değişiklikleri kaydet';

  @override
  String get legacyUi78fe0922d6 => 'kurtarma şirketi';

  @override
  String get legacyUic6606cd51c => 'Config\'i kurtarın';

  @override
  String get legacyUi909bf3e807 => 'Profile Kurtarma';

  @override
  String get legacyUif2f3d66a79 => 'Okulun';

  @override
  String get legacyUid09c8bca28 => 'SIM Numara Arama Sonuçları…';

  @override
  String get legacyUiabddbf1811 => 'Arama aktiviteleri loglar…';

  @override
  String get legacyUi9a99566535 => 'Arama faaliyetleri…';

  @override
  String get legacyUi1321daf435 => 'Sürücüler için belirlenen görevleri';

  @override
  String get legacyUie6ac2b6800 => 'Tarafından verilen araçlar arama';

  @override
  String get legacyUi3a97577679 => 'Kullanılabilir sürücüler arama';

  @override
  String get legacyUiacd1382ab4 => 'Kullanılabilir araçlar arama';

  @override
  String get legacyUi03ef7546a9 => 'IMEI Arama Sonuçları…';

  @override
  String get legacyUia8854d5f97 => 'Kod arama…';

  @override
  String get legacyUi411482b8e7 => 'Arama tarih, etkinlik, kredi, araç…';

  @override
  String get legacyUi28abc0313d => 'Adı aramak';

  @override
  String get legacyUi28f3d064ea => 'Arama adı veya kategorisi';

  @override
  String get legacyUi4120e178da => 'Adı veya plaka ile arama yapın…';

  @override
  String get legacyUibb6cfd804d => 'Adı, e-posta ile arama yapın…';

  @override
  String get legacyUi1c1d641fe8 => 'Arama adı, plaka, IMEI veya VIN';

  @override
  String get legacyUife32b8f32a => 'Arama adı, plaka, IMEI…';

  @override
  String get legacyUibdc6551409 => 'Arama adı, plaka, VIN, IMEI, SIM…';

  @override
  String get legacyUiba20cfd893 => 'Arama yapın referans veya admin ile…';

  @override
  String get legacyUi45b6baaad3 => 'Günlük kayıtları aramak için…';

  @override
  String get legacyUie43926680a => 'Arama cihazı logosu';

  @override
  String get legacyUi26eb1d222b => 'Arama cihazı türü…';

  @override
  String get legacyUi98110e65a0 => 'Arama Yüklenen Logs';

  @override
  String get legacyUi48225af1f4 => 'Arama Logosu';

  @override
  String get legacyUi20f28ed35b => 'Arama adı, IMEI, SIM, tür';

  @override
  String get legacyUic60723c651 => 'Arama adı, plaka veya IMEI';

  @override
  String get legacyUi3dadc5cddf =>
      'Arama adı, kullanıcı adı, e-posta, cep telefonu, araç, platform…';

  @override
  String get legacyUi0417c5f97b => 'Arama adı, kullanıcı adı, e-posta, mobil…';

  @override
  String get legacyUi5196e5c8da => 'Adres veya adres arama yapın…';

  @override
  String get legacyUic3290fb221 => 'Arama yeri…';

  @override
  String get legacyUi60c8ce351b =>
      'Arama planları, para birimi, süresi, fiyat…';

  @override
  String get legacyUie5483c71e7 => 'Arama sağlayıcısı…';

  @override
  String get legacyUi98e27d7b41 => 'Arama Referans, Tedarikçi, Karşı taraf…';

  @override
  String get legacyUidd77f6ecc1 => 'Arama referans, sağlayıcı, kullanıcı, araç';

  @override
  String get legacyUi0066a752cb => 'Adı ile yol arama';

  @override
  String get legacyUi502e6eaf2c => 'Sensör Arama';

  @override
  String get legacyUi0cfffb61af => 'Sensors ara…';

  @override
  String get legacyUi233ad2b14f => 'Arama konusu, sayısı, durum';

  @override
  String get legacyUid320d41a03 => 'ara talepler';

  @override
  String get legacyUi65da39d5f0 => 'İşlemler için arama…';

  @override
  String get legacyUi25dfae4e3a => 'Trips Arama';

  @override
  String get legacyUida80ead473 => 'Kullanıcılar için bağlantı olmayan…';

  @override
  String get legacyUie5b2404515 => 'Kullanıcılar, araçlar için arama yapın…';

  @override
  String get legacyUi8cdc4c0930 => 'Kullanıcılar ara…';

  @override
  String get legacyUi2e4b72c10c => 'Araç Arama';

  @override
  String get legacyUi1bd54471c2 => 'Araç Arama Olayları…';

  @override
  String get legacyUiba537c59ae =>
      'Araç arama, plaka, VIN, IMEI, SIM, kullanıcı…';

  @override
  String get legacyUi4a54a9e6db => 'Araç arama, plaka, VIN, IMEI, SIM…';

  @override
  String get legacyUi5780b5d6bf => 'ara araç';

  @override
  String get legacyUi50efae1b5f => 'Araç arama adı, plaka, plan…';

  @override
  String get legacyUib09b43245d => 'Araç ara…';

  @override
  String get legacyUif54fbca187 => 'ara…';

  @override
  String get legacyUifaaee5e23e => 'seç SIM';

  @override
  String get legacyUi69cc521201 => 'Bir ülke seçin';

  @override
  String get legacyUi400a58f1cc => 'Tarihini yüklemek için bir aralığı seçin.';

  @override
  String get legacyUie216b735f0 => 'Önce bir kullanıcı seçin.';

  @override
  String get legacyUie965317576 => 'Önce bir araç seçin.';

  @override
  String get legacyUia72bd23c12 =>
      'Bir araç seçin, durma eşiği ve tarih zaman aralığı.';

  @override
  String get legacyUi29c9360313 => 'Seçilen Yönetici';

  @override
  String get legacyUi8a152d2c3f => 'En az bir yenilenebilir araç seçin';

  @override
  String get legacyUi5573da8514 => 'seç en az az one araç';

  @override
  String get legacyUi42303635fc => 'Şehir seçin';

  @override
  String get legacyUi9915f6e5c2 => 'renk seçimi';

  @override
  String get legacyUia96ce92893 => 'Template Command seçeneği';

  @override
  String get legacyUi59ee76bad1 => 'Ülke seçin';

  @override
  String get legacyUi74c388ab91 => 'Seçilen Tarih Zamanı';

  @override
  String get legacyUi46bfa11b12 => 'Seçilen cihaz türü';

  @override
  String get legacyUidba2e6bd04 => 'Seçilen belge türü';

  @override
  String get legacyUi386f8ba9d0 => 'Ana Kullanıcı Seçin';

  @override
  String get legacyUic7a9e8ea6a => 'Seçilen Tedarikçi';

  @override
  String get legacyUib350802ae1 => 'Eyalet seçin';

  @override
  String get legacyUi905d012288 => 'Seçilen tür';

  @override
  String get legacyUib8a1d9de7d => 'Kullanıcı Seçin';

  @override
  String get legacyUie574e3a29d => 'Aynı plan para birimi ile seçilen araçlar';

  @override
  String get legacyUi07f0f61db9 => 'Seçilen dosya boştur.';

  @override
  String get legacyUi9bc2575c39 => 'gönder';

  @override
  String get legacyUi0ad7c21624 => 'gönder komut';

  @override
  String get legacyUi9b48248439 => 'Tarih görmek için bir komut gönderin.';

  @override
  String get legacyUi724aa54b02 => 'Araç için komut göndermek mi?';

  @override
  String get legacyUic70a890d14 => 'Mesaj Gönder';

  @override
  String get legacyUia89d641794 => 'İsteğe Gönder';

  @override
  String get legacyUib8ec554332 => 'gönder sıfırla bağlantı';

  @override
  String get legacyUi1aba33d6c2 => 'Test gönder';

  @override
  String get legacyUifc552c754d => 'Test E-posta Gönder';

  @override
  String get legacyUi17b874d289 => 'Gönderme';

  @override
  String get legacyUi679e8f61b9 => 'Gönderme Adı';

  @override
  String get legacyUi73dcba5635 => 'Sensör Tarihi';

  @override
  String get legacyUia14460cfb3 => 'Sensör Tarihi Aralığı';

  @override
  String get legacyUia9bc44292f => 'Sensör Eylemleri';

  @override
  String get legacyUi18d80b838f => 'Sensörler silinmiş';

  @override
  String get legacyUi711bf35988 => 'Sensörler';

  @override
  String get legacyUi48380dd0e2 => 'Sensörler kullanılamıyor';

  @override
  String get legacyUi35f49dcfbf => 'Gönder';

  @override
  String get legacyUi2d7bb03171 =>
      'Gönderilen komutlar ve cihaz yanıtları burada görünür.';

  @override
  String get legacyUi1d5d1effa9 => 'Servisler URL';

  @override
  String get legacyUif85e6f1bdc => 'Server Zamanı';

  @override
  String get legacyUi10802e852c => 'Server Zamanı';

  @override
  String get legacyUi7ef53dd844 =>
      'Servisin sona ermesi kayıt olmadan takip edilmelidir.';

  @override
  String get legacyUi2ad34ef4cf => 'Hizmet Planı';

  @override
  String get legacyUi2bacd5f581 => 'Servis Başlıyor';

  @override
  String get legacyUiaa02a8d843 => 'Motor saatleri';

  @override
  String get legacyUi837c0d47b5 => 'Odometre ayarları';

  @override
  String get legacyUiaef97bb06a => 'Kurtarma ayarları';

  @override
  String get legacyUi96a0dc481b => 'Alışverişe';

  @override
  String get legacyUi5e65ca08ed => 'Kısa konu başlığı';

  @override
  String get legacyUi4c742d5133 => 'Geofence gösterisi';

  @override
  String get legacyUi5abbf34ba3 => 'Tarih Gösterisi';

  @override
  String get legacyUi8268618610 =>
      'Araçlar etrafında animasyonlu bir pulse gösterin';

  @override
  String get legacyUi25911d48e0 => 'Daha fazla göster';

  @override
  String get legacyUi50b47f1483 => 'İlgi göstericilerinin işaretleri';

  @override
  String get legacyUib7f93469b9 => 'Trafik Yolları Gösterisi';

  @override
  String get legacyUi510904927e => 'Haritada ikonun yanında araç adı göster';

  @override
  String get legacyUi6e61e47d5c =>
      'Karanlık arka planlarda gösteriliyor. PNG, JPG, SVG ve WEBP. Max 5 MB.';

  @override
  String get legacyUi39e4052ecf =>
      'Aydınlatılmış arka planlarda gösteriliyor. PNG, JPG, SVG ve WEBP. Max 5 MB.';

  @override
  String get legacyUi894bc414e6 => 'İmza';

  @override
  String get legacyUi69c2037890 => 'Skip Endüstrisi';

  @override
  String get legacyUia8522e4c9d => 'Skip Başlangıç';

  @override
  String get legacyUi33dcec9ce4 => 'yavaş';

  @override
  String get legacyUicf606d0913 => 'yavaşlatma';

  @override
  String get legacyUi339c1ea94b => 'Sosyal sol';

  @override
  String get legacyUi3db7211438 => 'SIM Kartlar';

  @override
  String get legacyUi66758a74bc => 'Siyah Yöneticiler';

  @override
  String get legacyUi3655295cb4 => 'Siyah cihazlar';

  @override
  String get legacyUi3a21e72182 => 'Siyah Sürücüler';

  @override
  String get legacyUi1e891a0102 => 'Siyah Takım';

  @override
  String get legacyUi6d1ba980e8 => 'Siyah Kullanıcılar';

  @override
  String get legacyUi2512bda9e7 => 'Siyah Araçlar';

  @override
  String get legacyUi6da13addb0 => 'kaynak';

  @override
  String get legacyUi6ace449732 => 'Güney';

  @override
  String get legacyUi2d2cb022bc => 'Hız';

  @override
  String get legacyUi8a14aeec13 => 'Hız Multiplikasyonu';

  @override
  String get legacyUid6a0aaa660 => 'Hız Variantı';

  @override
  String get legacyUi09a7707087 => 'Manuel Başlat';

  @override
  String get legacyUi7e244fee11 =>
      'Başlangıç zamanı son zamanlardan önce olmalıdır.';

  @override
  String get legacyUia725020675 => 'Eyalet';

  @override
  String get legacyUi4e5c9805af => 'eyalet (isteğe bağlı)';

  @override
  String get legacyUic01247416e => 'Eyalet gerekli';

  @override
  String get legacyUiedde30a0b6 => 'Durum ';

  @override
  String get legacyUia0539c7e7a => 'Bu alan için durum dağılımı kullanılamaz.';

  @override
  String get legacyUie4fe064446 => 'Dakikalar durdurun';

  @override
  String get legacyUif32715a2f1 => 'Stop markayı';

  @override
  String get legacyUi5ca845e914 => 'Sokak, bina, alan…';

  @override
  String get legacyUi4d08ec5874 => 'Stripe';

  @override
  String get legacyUi8de713bd12 => 'Sub kullanıcılar';

  @override
  String get legacyUi97a0373212 => 'Kullanıcı tarafından oluşturulan';

  @override
  String get legacyUi5cae4f427b => 'Kullanıcılar tarafından silinmiş.';

  @override
  String get legacyUi2cc74ff5c3 => 'Kullanıcı Adı Altında';

  @override
  String get legacyUie44d50f72d => 'Kullanıcılar güncellenmiş.';

  @override
  String get legacyUibd3159ff21 => 'Konu gerekli olur.';

  @override
  String get legacyUi6844979e4f => 'Konu en az bir harf veya sayı içermelidir.';

  @override
  String get legacyUid6981f7476 => 'İmza';

  @override
  String get legacyUia547aab586 => 'E-posta güncellemeleri için abonelik';

  @override
  String get legacyUid7932a2917 => 'Başarılı';

  @override
  String get legacyUib879505819 => 'Bilet Destek';

  @override
  String get legacyUi848eed0fbd => 'Etiketler';

  @override
  String get legacyUi8c7e01ee22 => 'Tags (komadan ayrılmış)';

  @override
  String get legacyUi1df356a49e =>
      'Haritayı dokunun veya koordinatları girin POI\'ü yerleştirmek için.';

  @override
  String get legacyUi61ad50a9b9 => 'Hedef';

  @override
  String get legacyUi78560d88ef => 'Ekipler aktif hale geldi.';

  @override
  String get legacyUid8f82f6030 => 'Ekip Aktivitesi';

  @override
  String get legacyUi8aef227384 => 'Ekip deaktivasyon yapıldı.';

  @override
  String get legacyUi72df525608 => 'Takım üyesi oluşturulmuştur.';

  @override
  String get legacyUi07fed9d9b3 => 'Ekip üyesi güncellendi.';

  @override
  String get legacyUi0194c31b6d => 'Ekip izni güncellenmiş';

  @override
  String get legacyUi6730423d83 => 'Telemetri Detayları';

  @override
  String get legacyUieef4095d19 => 'telemetri kayıtlar';

  @override
  String get legacyUif8d42e6122 => 'Telemetri Tarihi Çerçevesi';

  @override
  String get legacyUi3ec1ae061c => 'tapınak';

  @override
  String get legacyUi7200f86ae5 => 'Mobil Push Testleri';

  @override
  String get legacyUi8b9bbdf230 => 'Push testleri';

  @override
  String get legacyUi8135cd8fa3 =>
      'Müşteri yeni bir talep oluşturabilir. Araç hizmetleri uzatılmıyor.';

  @override
  String get legacyUidc46c2859b => 'Link otomatik olarak sona erer.';

  @override
  String get legacyUic77eaa41ef =>
      'Bu yönetici tarafından yönetilen kuruluşlar OpenVTS içinde yönetilir.';

  @override
  String get legacyUi461197e42e =>
      'Bu kullanıcı tarafından oluşturulan OpenVTS';

  @override
  String get legacyUia491398fbb =>
      'Genel bakış cevabı henüz grafik noktaları içermiyor.';

  @override
  String get legacyUi214cddfadb =>
      'Genel bakış tepkisi henüz yeni araçlar içermez.';

  @override
  String get legacyUi9e4a7b1c4c =>
      'İzin kataloğu kullanılamıyor. Editörlük yetersizliği var.';

  @override
  String get legacyUiac4a475bbb =>
      'Sunucu, desteklenmeyen bir izin kataloğu iade etti. Editörlük yetersizliği var.';

  @override
  String get legacyUi8895c1d4b6 =>
      'Yükleme tamamlandı, ancak yeni profil fotoğrafı sunucu tarafından iade edilmedi.';

  @override
  String get legacyUidbc2f6bd85 =>
      'Şu anda herhangi bir uyarı mevcut değildir.';

  @override
  String get legacyUi9b519b14b9 => 'Bu günde hiçbir olay yok';

  @override
  String get legacyUi354cfe028c =>
      'Bu değişiklikler global erişim sağlar veya silinir. Bu takımın üyesi olmak için mi yapıyorsunuz?';

  @override
  String get legacyUi0f6cc3a89c => 'Bu ay';

  @override
  String get legacyUi77528c94d9 => 'Bu yıl';

  @override
  String get legacyUi951f495b34 => 'Bu eylem iptal edilemez.';

  @override
  String get legacyUi9b646010b8 => 'Bu dosya türü izin verilmez.';

  @override
  String get legacyUi1b4785331d => 'Bu ayda';

  @override
  String get legacyUi0e606e3993 =>
      'Bu kaydedilen dashboard henüz widget\'lar yok.';

  @override
  String get legacyUi1e191e95f4 => 'Bu bilet kapalı.';

  @override
  String get legacyUi8866cb1e0a =>
      'Bu, araç uygun olduğunda tek bir hesap kredi kullanır.';

  @override
  String get legacyUi7b72883e07 => 'Bu hafta';

  @override
  String get legacyUi261bd2f51b => 'Bilet Konuşması';

  @override
  String get legacyUie1b858991f => 'Bilet oluşturuldu';

  @override
  String get legacyUi61322c9a86 => 'Bilet Detayları';

  @override
  String get legacyUif1e8e34245 => 'Bilet detayları mevcut değil';

  @override
  String get legacyUiaa27494c39 => 'Bilet durumunu güncelledi.';

  @override
  String get legacyUiedcd363083 => 'Zamanı çıkartmak';

  @override
  String get legacyUi768e0c1c69 => 'Başlık';

  @override
  String get legacyUie39bf0152d => 'Bugün mesafe';

  @override
  String get legacyUif43482f042 => 'Bugün Eng. saatler';

  @override
  String get legacyUi7adacb5405 => 'Toggle statüsü';

  @override
  String get legacyUi6d91e0bb03 => 'Tolerans';

  @override
  String get legacyUid1bbcb6c01 => 'Tolerans (metre ile ölçüm)';

  @override
  String get legacyUi63cfb27f40 => 'Top Müşteriler';

  @override
  String get legacyUibc6debbc28 => 'Top performanslı varlıklar';

  @override
  String get legacyUib25928c699 => 'toplam';

  @override
  String get legacyUia672e7faed => 'Tamamen eng için. saatler';

  @override
  String get legacyUie9511a6560 => 'Toplam Alınan';

  @override
  String get legacyUia028fce203 => 'toplam kullanıcılar';

  @override
  String get legacyUi5bcce6c936 => 'toplam araç';

  @override
  String get legacyUi7b777b27e0 => 'Motor saatleri';

  @override
  String get legacyUi8578188376 => 'Toplam logolar';

  @override
  String get legacyUi0538b10824 => 'Link QR Yorumları';

  @override
  String get legacyUi070fb0b6ea => 'Track link kaldırıldı.';

  @override
  String get legacyUief1f899cb2 => 'Transaksiyon Detayları';

  @override
  String get legacyUi06d8ffe653 => 'Transaction ID Hakkında';

  @override
  String get legacyUi105b1510d9 =>
      'Transaksiyon faaliyetleri mevcut olduğunda burada görünür.';

  @override
  String get legacyUid016e453e5 => 'Transaksiyon Detayları';

  @override
  String get legacyUiab39260fea => 'Transitler';

  @override
  String get legacyUic10d76c9a4 => 'Taşımacılık';

  @override
  String get legacyUie82c27ca1d => 'Trip iptal edildi';

  @override
  String get legacyUi4a9e77914e => 'Farklı bir isim veya plakayı deneyin.';

  @override
  String get legacyUi4e653834fa => 'Farklı bir arama veya filtreleme deneyin.';

  @override
  String get legacyUi39d6420eaa => 'Farklı bir arama terimi deneyin';

  @override
  String get legacyUi0ba628a33e => 'Farklı bir arama terimi deneyin.';

  @override
  String get legacyUi10239b38b5 =>
      'Mevcut filtreleri veya arama sorgusunu ayarlamaya çalışın.';

  @override
  String get legacyUi2253479cff => 'Filtrelerinizi ayarlayın.';

  @override
  String get legacyUie3f4c649b5 => 'Başka bir isim veya numara deneyin.';

  @override
  String get legacyUi10f570e880 =>
      'Filtreyi veya arama sorgusunu değiştirmeye çalışın.';

  @override
  String get legacyUif28432df1f => 'Filtreyi değiştirmeye çalışın.';

  @override
  String get legacyUi3c86b09439 =>
      'Arama veya filtreleri değiştirmeye çalışın.';

  @override
  String get legacyUi0ba0bd18bf => 'Arama veya durum filtrelerini temizleyin.';

  @override
  String get legacyUi7a2fe508f6 =>
      'Soğutmaya çalışın. Bu durum devam ederse, hesabınızın henüz bildirim tercihlerine sahip olmayabilir.';

  @override
  String get legacyUia0b470cb00 => 'Twitter / X';

  @override
  String get legacyUi8981df4d6a => 'Twitter/X';

  @override
  String get legacyUi3deb745651 => 'Tür';

  @override
  String get legacyUie298b0ec36 => 'Tür ';

  @override
  String get legacyUi4b3072dd4e => 'Payload Komut Tipi';

  @override
  String get legacyUi5712bb4ea1 => 'Manuel Tipi';

  @override
  String get legacyUi968be8d576 => 'Şifreyi değiştirmek mümkün değil.';

  @override
  String get legacyUi1da33a6b30 => 'Şehirlerimizi yıkamıyoruz.';

  @override
  String get legacyUia4c5468d38 => 'Şirketin detaylarını öğrenemiyorum.';

  @override
  String get legacyUicbae41853b =>
      'Form seçeneklerini yüklemeyi başaramazsınız.';

  @override
  String get legacyUid06763ac1a => 'Devletin yükünü tutamıyorlar.';

  @override
  String get legacyUia471ebf750 => 'Kullanıcıları yükleyemiyorum.';

  @override
  String get legacyUibf0bc28bdb => 'Araçları yükleyemiyorlar.';

  @override
  String get legacyUid73d7a7c96 => 'Dosyayı açamıyorum';

  @override
  String get legacyUi8ace6e9280 => 'Picker\'ı açamıyorum';

  @override
  String get legacyUidcbaa0588e => 'Bu araç için navigasyon açılamaz.';

  @override
  String get legacyUi14fdbab84b => 'Bu bağlantıyı açmak mümkün değil.';

  @override
  String get legacyUia457295e9f => 'Seçilen resimden okunamıyor.';

  @override
  String get legacyUi9e97e5bfed => 'Kullanıcıları yenilemeyi başaramaz.';

  @override
  String get legacyUi800f200671 => 'Durumu güncellemeyi yapamıyorum.';

  @override
  String get legacyUice1c9c972b =>
      'Takım üyesi statüsünü güncellemeyi başaramazsınız.';

  @override
  String get legacyUib5f12c7d4f =>
      'Takım üyelerinin güncellenmesi mümkün değildir.';

  @override
  String get legacyUia046b8ac56 =>
      'URL Server\'ı güncelleştirmek mümkün değil.';

  @override
  String get legacyUi896bfd3a9a => 'İhaleye alınmaz';

  @override
  String get legacyUi7be6acc7f8 => 'Kullanıcı olmayan bir kullanıcı mı?';

  @override
  String get legacyUi05027a8753 => 'Kullanıcı olmayan';

  @override
  String get legacyUi2d5a96092e => 'Tüketilmemiş Araç';

  @override
  String get legacyUi39fc721248 => 'Geri al';

  @override
  String get legacyUice77c2f42c => 'Tek bir kod';

  @override
  String get legacyUif6b935ab33 => 'Birlik';

  @override
  String get legacyUi07b032b56f => 'Okunma';

  @override
  String get legacyUi100cb4d890 => 'Desteklenmeyen dosya türü';

  @override
  String get legacyUicb9925a338 =>
      'Desteklenmeyen formatlar. PNG, JPG, JPEG veya WEBP kullanın.';

  @override
  String get legacyUi99974d3476 => 'Desteklenen Widget';

  @override
  String get legacyUieb27a190c0 => 'Kontrol edilmemiş';

  @override
  String get legacyUi61dcf34e70 => 'Şifreyi güncelle';

  @override
  String get legacyUieae1f5caf5 => 'Güncelleme statüsü';

  @override
  String get legacyUif2f8570ddd => 'güncellendi';

  @override
  String get legacyUi22714274a4 => 'Güncellenmiş at';

  @override
  String get legacyUi8bdf057f91 => 'yükle';

  @override
  String get legacyUi9e2628eec4 => 'yükle belge';

  @override
  String get legacyUidcad7d982a => 'Başlamak için bir belge yükleyin.';

  @override
  String get legacyUi73183a7050 => 'yükle belge';

  @override
  String get legacyUid714896782 => 'Bu araç için belgeler yükleme.';

  @override
  String get legacyUi4b87ccd949 =>
      'Lisans veya kimlik kanıtları gibi sürücü dosyalarını yükleyin.';

  @override
  String get legacyUi6aafa80cab => 'Uptime Hakkında';

  @override
  String get legacyUif1f71137de => 'Güçlü ve benzersiz bir şifre kullanın';

  @override
  String get legacyUid81b6af542 => 'Tüm Kullanım';

  @override
  String get legacyUi5895bc72eb =>
      'Para birimi, zaman dilimi ve yönlendirme gibi bölgesel varsayımlar için kullanılır.';

  @override
  String get legacyUi81c9245d46 => 'Kullanıcı Biletleri';

  @override
  String get legacyUi81939432dd => 'Kullanıcı Eylemleri';

  @override
  String get legacyUi0abfc13cb8 => 'Kullanıcılar tarafından atandı.';

  @override
  String get legacyUi6188702f9e => 'Kullanıcı oluşturulmuş ve seçilmiş';

  @override
  String get legacyUi0ba72d0bce => 'Kullanıcılar silinmiş';

  @override
  String get legacyUi8fd72dd6f9 => 'Kullanıcıya ihtiyaç duyulmaktadır';

  @override
  String get legacyUi5ed13310cc => 'Kullanıcıya ihtiyaç var.';

  @override
  String get legacyUib0b238b57a => 'Kullanıcı izni güncellenmiş';

  @override
  String get legacyUia42cd2f9d5 => 'Kullanıcılar tarafından gönderilmemiş.';

  @override
  String get legacyUi2355aced23 => 'Kullanıcı güncelleştirme';

  @override
  String get legacyUi84c29015de => 'Kullanıcı adı';

  @override
  String get legacyUib1974b83bc => 'Kullanıcı Adı (Opsiyonel)';

  @override
  String get legacyUi2c7ab350b3 => 'E-posta veya kullanıcı adı';

  @override
  String get legacyUi73dbef356e => 'VIN (İşlemci İle İlgili)';

  @override
  String get legacyUi39852971ee => 'VIN numara';

  @override
  String get legacyUia4aefa35c3 => 'geçerli';

  @override
  String get legacyUi8dce170de2 => 'Değer';

  @override
  String get legacyUi7bac966778 => 'Araç / Plan';

  @override
  String get legacyUi43188a5960 => 'Araç Detaylı BİLGİ';

  @override
  String get legacyUi2d80c33ed3 => 'araç olaylar';

  @override
  String get legacyUi4d461104bf => 'Araç Sürücüsü';

  @override
  String get legacyUi9e47ccbff4 =>
      'IMEI araçlar, olayları yüklemek için gerekli.';

  @override
  String get legacyUi2b51e72835 =>
      'IMEI araç sensörleri yüklemek için gereklidir.';

  @override
  String get legacyUief04c2235a =>
      'IMEI araç telemetri günlükleri yüklemek için gereklidir.';

  @override
  String get legacyUi62dc158d0e => 'Araç Etiketi';

  @override
  String get legacyUicb4e4154e4 => 'Araç Hedef';

  @override
  String get legacyUi92dc53a1bc => 'araç ad';

  @override
  String get legacyUi441399c250 => 'Araç Seçimi';

  @override
  String get legacyUi2d6ca00998 => 'Araç türü';

  @override
  String get legacyUi5c931770ef => 'Araç Eylemleri';

  @override
  String get legacyUi6ac26355c9 =>
      'Araç aktivitesi ve sistem günlükleri burada görünür.';

  @override
  String get legacyUi4e4942337f => 'Araç ve Plan';

  @override
  String get legacyUi6ec60a25f7 => 'Araçlar dağıtıldı';

  @override
  String get legacyUia31471cef9 =>
      'Araç atama veya araç güncellemeleri burada görünür.';

  @override
  String get legacyUib7975a2537 => 'araç deleted';

  @override
  String get legacyUiff47117f38 => 'Araç bilgileri';

  @override
  String get legacyUia1fbfba50c => 'Araç detayları mevcut değil.';

  @override
  String get legacyUi79c500fa20 => 'Araç Tarihi Range';

  @override
  String get legacyUie981db4fa0 => 'Araçlar burada ortaya çıkacak.';

  @override
  String get legacyUi7eefc642f4 => 'Araç Grubu';

  @override
  String get legacyUi5cd0230ee5 => 'Araç kimliği eksik.';

  @override
  String get legacyUi39ea43c097 => 'Araç Kimlik Numarası';

  @override
  String get legacyUida83429197 => 'araç ad';

  @override
  String get legacyUi750a5503ac => 'Araç konumları';

  @override
  String get legacyUi40a1e7dd80 => 'Araç kayıtları mevcut değildir.';

  @override
  String get legacyUi686853d97d => 'Araç Yenileme Ödeme Gönderildi';

  @override
  String get legacyUie1071916e2 => 'Araç yenileme kayıtları yapıldı.';

  @override
  String get legacyUibf31403ac2 => 'Araç kapsamı';

  @override
  String get legacyUi3c760a5151 => 'Araç Hizmetleri';

  @override
  String get legacyUi9aafada9ec =>
      'Araç kontrolü yapılamıyor. Editörlükten önce yeniden yükleme.';

  @override
  String get legacyUia0d9ad9324 => 'Araç Servisleri Güncellenmiş';

  @override
  String get legacyUi97d4120359 => 'Araç Hizmetleri';

  @override
  String get legacyUif9709ba7c4 =>
      'Araç telemetri güncellemesi otomatik olarak ilerlemektedir. Manuel completion sadece mevcut durak için kullanılabilir.';

  @override
  String get legacyUi9644381920 => 'Araç türü';

  @override
  String get legacyUi8b26242493 => 'Araç Tipi Filtresi';

  @override
  String get legacyUi2a37343d0a => 'Araçlar yetersiz kalıyor.';

  @override
  String get legacyUif28657d034 => 'Araç kullanılamıyor';

  @override
  String get legacyUi917981e400 => 'Araç güncellenmiş';

  @override
  String get legacyUi02236966b5 => 'Tarafından etkilenen araçlar';

  @override
  String get legacyUi776abb6631 => 'araç atanmış';

  @override
  String get legacyUi433457e28d => 'Araçlar yükleyemiyordu.';

  @override
  String get legacyUi03128bed90 => 'Kontrolü';

  @override
  String get legacyUiaed3b8c6a7 => 'Doğrulandı';

  @override
  String get legacyUidda6ac27b9 => 'kontrol etmek';

  @override
  String get legacyUi69bd4ef9fb => 'Görünüm';

  @override
  String get legacyUi5b9306d29c => 'Ödeme Görüntüleri';

  @override
  String get legacyUie3c9374cd6 => 'Tüm Trips Görüntüleme';

  @override
  String get legacyUib1614cb4e6 => 'Görüntü / Download';

  @override
  String get legacyUi1b6cc58781 => 'Şiddet ihlalleri';

  @override
  String get legacyUi1fe59390ac => 'Görünür';

  @override
  String get legacyUi4fc5a421da => 'Admin için görüntüle';

  @override
  String get legacyUi1448afee1d => 'Sürücüye Görünür';

  @override
  String get legacyUib60862f485 => 'Cüzdan';

  @override
  String get legacyUic4fe2a7498 => 'WEB baskı';

  @override
  String get legacyUi2e8a57cc5c => 'web sitesi';

  @override
  String get legacyUib32233ad82 => 'web sitesi URL';

  @override
  String get legacyUica976c5dc6 => 'Haftalık karşılaştırma';

  @override
  String get legacyUidd322f2dc7 => 'Batı';

  @override
  String get legacyUib336fc5587 => 'WhatsApp';

  @override
  String get legacyUi16ec75e229 => 'Alıcılar kutuda kimler görüyor.';

  @override
  String get legacyUi682d44be54 => 'cihazı ile';

  @override
  String get legacyUi0a58e1d0a2 => 'Cevap Yazın';

  @override
  String get legacyUi126cd2cd36 => 'Cevap Yazın…';

  @override
  String get legacyUib58c0082b4 => 'Hepiniz yakalandınız.';

  @override
  String get legacyUi558865a16f => 'youtube ile';

  @override
  String get legacyUid3639ca4df => 'Hesabınızın bu bölümü görme izni yok.';

  @override
  String get legacyUice100fe123 =>
      'Değişiklikleriniz kaybolacaktır. Bu eylem iptal edilemez.';

  @override
  String get legacyUi9b3cbed5c4 => 'Yakınlaştırma';

  @override
  String get legacyUi4fc05f2763 => 'Zoom İçinde';

  @override
  String get legacyUia4ae4b24a1 => 'Zoom Çıkış';

  @override
  String get legacyUib6958e3c52 => 'apikey veya kullanıcı adı';

  @override
  String get legacyUib5f203a910 => 'Cmdeş';

  @override
  String get legacyUif05135d639 => 'Sigorta, izin';

  @override
  String get legacyUid127ec8ef2 => 'jane@company.com';

  @override
  String get legacyUi216fb6179a => 'km/h, C, V';

  @override
  String get legacyUi7252f9e8d5 => 'Son 7 gün';

  @override
  String get legacyUibbdead93fb => 'Kimlik, kimlik ve izin';

  @override
  String get legacyUid7cb0327fd => 'Lisans, Sigorta';

  @override
  String get legacyUica62660225 => 'noreply@example.com';

  @override
  String get legacyUid043e53c7d => 'Kocaeli';

  @override
  String get legacyUi11c8ce1244 => 'recipient@example.com';

  @override
  String get legacyUi4b329f8934 => 'Hız, Yakıt';

  @override
  String get legacyUi65e012062c => 'support@example.com';

  @override
  String get legacyUi0bd41b4761 => 'Bu ayda';

  @override
  String get legacyUie92d4d638a => 'Çıkış / Mo';

  @override
  String get legacyUia126722ec0 => 'Dikkat gerektiren';

  @override
  String get legacyUi51eab2420d => 'Dispatcher Eylemleri';

  @override
  String get legacyUi8bdea32153 => 'Henüz aktif değil.';

  @override
  String get legacyUi05e3a866c3 =>
      'Program kaydedildi, ancak bazı seyahatler oluşturulamadı.';

  @override
  String get legacyUi2924d70976 => 'Tarih Yalnız';

  @override
  String get legacyUi63f39eeeb7 => 'Düzgün Zaman';

  @override
  String get legacyUi6930391c64 => 'Zaman Kapatma';

  @override
  String get legacyUi601d153162 => 'Çok Gün';

  @override
  String get legacyUif61eadaf15 => 'Gelişme içinde';

  @override
  String get legacyUia1bf92eff4 => 'iptal edildi';

  @override
  String get legacyUic7dfb6f1d9 => 'Pausalı';

  @override
  String get legacyUi90303d8df2 => 'bitti';

  @override
  String get legacyUi59f1111618 => 'TRIP Hakkında';

  @override
  String get legacyUi2b613fb829 => 'Görev yok';

  @override
  String get legacyUib564001a58 => 'eksik';

  @override
  String get legacyUi736d1eee8e => 'Araçların aktif olmayan';

  @override
  String get legacyUif4330844fd => 'Araç lisansı engellenmiş';

  @override
  String get legacyUiabf81c35d4 => 'Sürücü İhtiyaçları';

  @override
  String get legacyUi2c9c1f7914 => 'Kullanılamayan';

  @override
  String get legacyUi8e9f1d6e54 => 'Başlamadı';

  @override
  String get legacyUi4310ed540c => 'Geç kalın';

  @override
  String get legacyUiaccac60339 => 'Sürücü istisnası';

  @override
  String get legacyUi6b535fa681 => 'hayır telemetri';

  @override
  String get legacyUi38a9e21ed9 => 'Yol Devriasyon';

  @override
  String get legacyUi1f5a1abf2f => 'Tamamlı';

  @override
  String get legacyUi5a436b7939 => 'Notlar eklemek';

  @override
  String get legacyUi65c821a596 => 'Canlı';

  @override
  String get legacyUi189cc40c22 => 'Sürekli';

  @override
  String get legacyUi41c8e43d9e => 'Araç GPS';

  @override
  String get legacyUic1220e845b => 'Donanma Yöneticisi';

  @override
  String get legacyUi601f5ff70b => 'Sistem Otomatik';

  @override
  String get legacyUi8b57ec8c92 => 'oluşturulan görev';

  @override
  String get legacyUi368e5b125f => 'Görev Tanıtılacak';

  @override
  String get legacyUid00c8926f5 => 'Trip Auto Başladı';

  @override
  String get legacyUic4b75c3924 => 'Trip Auto tamamlandı';

  @override
  String get legacyUif98c835c4f => 'Trip Driver tamamlandı';

  @override
  String get legacyUi4bb573b356 => 'Araba durdurdu geldi';

  @override
  String get legacyUi52cd528ad4 => 'Araba durdurma tamamlandı';

  @override
  String get legacyUicf338ebe5c => 'Sürücü durdurma tamamlandı';

  @override
  String get legacyUi7ef2940c95 => 'Yol Devirleri Başladı';

  @override
  String get legacyUi55d93aed45 => 'Yol Çevresi Temizlendi';

  @override
  String get legacyUi654c568718 => 'Telemetrik Başlangıç';

  @override
  String get legacyUi66676d64b0 => 'Telemetri Temizleme';

  @override
  String get legacyUi2a398797b5 => 'Hızlı Başladı';

  @override
  String get legacyUif7d315eb62 => 'Hızlı Temizleme';

  @override
  String get legacyUia22d66c857 => 'Geldi';

  @override
  String get legacyUi5a000ad7bd => 'Skiped';

  @override
  String get legacyUi4028c0c8b4 => 'kullanılamıyor';

  @override
  String get legacyUi5f174de1cc => 'kanıt';

  @override
  String get legacyUi4e91ee6122 => 'Hesap Zamanı';

  @override
  String get legacyUi4dda6a4505 => 'Toplam Trips';

  @override
  String get legacyUi523baab918 => 'Gelecek';

  @override
  String get legacyUicc6e7b6a29 => 'geciktirme';

  @override
  String get legacyUie9fab1cf3a => 'Zamanında tamamlanan TRIPS';

  @override
  String get legacyUibbb47a7157 => 'Zamanın yüzde';

  @override
  String get legacyUi944b223791 => 'Mesafe Km';

  @override
  String get legacyUi7c9352eed6 =>
      'Güncel SMTP config kullanarak kısa bir mesaj gönderilecektir.';

  @override
  String get legacyUid173234df0 =>
      'ACC yani wire/ACC anlamına gelir. Motion ise motion fallback anlamına gelir.';

  @override
  String get legacyUi598ed2889b => 'erişim izinleri';

  @override
  String get legacyUi9a6d95b0c5 => 'Aktif Hesap';

  @override
  String get legacyUi8d00c06a55 =>
      'Aktivite, araç olayları ve telemetri günlükleri';

  @override
  String get legacyUi61cc55aa04 => 'ekle';

  @override
  String get legacyUiee01d7c402 => 'Yeni bir yönetici eklemek';

  @override
  String get legacyUib9b1e23f27 => 'Yeni bir kullanıcı ekleme';

  @override
  String get legacyUif2f8674f8a => 'Yeni bir araç eklemek';

  @override
  String get legacyUi23a75918ab => 'Adopsiyon ve Büyüme';

  @override
  String get legacyUi80643ec204 => 'Gelişmiş Temizlik';

  @override
  String get legacyUicf963e5241 => 'Gelişmiş Filtreler';

  @override
  String get legacyUi3aea7b29d9 =>
      'Gelişmiş raporlama özellikleri kamuya açık demo\'da kullanılamaz. OpenVTS hesabı ile oturum açın, sayfa, görüntüleyin ve flota raporlarını ihraç edin.';

  @override
  String get legacyUi056677c12f => 'Sıkıntı uyarısı';

  @override
  String get legacyUif89ae580e8 => 'Tüm Oyuncular';

  @override
  String get legacyUiaeae2d71be => 'Tüm Uyarılar';

  @override
  String get legacyUic0e8e58c1a => 'All kaynak';

  @override
  String get legacyUic1cbbe0c5d => 'İzin verilen ayrımcılık';

  @override
  String get legacyUi826499f6b1 =>
      'Yıllık kapsam ve müşteri hizmetleri ayrıdır.';

  @override
  String get legacyUi40e69b5db3 => 'atanmış araç';

  @override
  String get legacyUi6771ade6e8 => 'ekler';

  @override
  String get legacyUi52b258c824 =>
      'Sorunu kısaca açıklayın ve gerekirse dosyaları ekleyin.';

  @override
  String get legacyUi2f3b5c55bc => 'browse yap';

  @override
  String get legacyUi00189ab9b2 => 'CSV Tapınak';

  @override
  String get legacyUi19db82215d =>
      'Hesabınıza erişimi güvenli hale getirmek için şifrenizi değiştirin.';

  @override
  String get legacyUi3f657f29e6 => 'Yeni bir şifre seçin';

  @override
  String get legacyUicbd1538094 =>
      'Araç uyarıları, aşırı hız olayları ve geofence olayları size nasıl ulaştığını seçin.';

  @override
  String get legacyUic7cd13c042 =>
      'Bu kullanıcı için kullanılabilir sayfaları ve raporları seçin. Değişiklikler ayrıca alt kullanıcılara izin verebilecekleri erişim sınırlamalarını da içerir.';

  @override
  String get legacyUibe10f5c042 =>
      'Bu üyenin ne görebileceğini, düzenleyebileceğini ve silebileceğini seçin. Kendi kayıtlarına uygulanır; Küresel hesabınızda geçerlidir.';

  @override
  String get legacyUi7834f4a6f4 =>
      'Bu bildirim grubunun uyarıları nerede gönderileceği seçin.';

  @override
  String get legacyUic23350ccde => 'Detaylı Komut';

  @override
  String get legacyUib2c253ba1c =>
      'Aşağıdaki bölümleri tamamlayın. Gerekli alanlar bir yıldız ile işaretlenmiştir (*).';

  @override
  String get legacyUia2b4ac96b2 =>
      'Servis tarihine göre tamamlanan seyahatler. Gelecek görevler Trips\'te mevcuttur.';

  @override
  String get legacyUib3feb31fcb => 'Raporunuzu oluşturun';

  @override
  String get legacyUi878b163022 => 'Temizlik Yapılandırma';

  @override
  String get legacyUi9041d3c666 =>
      'Araçlarınızı ayırmak için yöneticinize başvurun.';

  @override
  String get legacyUi8e2fc0ffdc =>
      'Kontrol edilen erişim ile kompakt bir giriş profili oluşturun.';

  @override
  String get legacyUi93c1ed632d =>
      'Geofence, ilgi noktaları ve rotaları oluşturun ve yönetin.';

  @override
  String get legacyUie4781f0bde =>
      'Operasyonel rotalar oluşturmak ve yönetmek.';

  @override
  String get legacyUi6571e94148 =>
      'Canlı araç izleme için güvenli kamu bağlantıları oluşturun.';

  @override
  String get legacyUie09271eeb7 => 'Oluşturuldu ';

  @override
  String get legacyUidb0d2488de => 'Mevcut Görev';

  @override
  String get legacyUif8ece934c7 => 'Günlük Mesafe Toplamı';

  @override
  String get legacyUicb47dca7e3 => 'Günlük toplam seçilen aralığa göre';

  @override
  String get legacyUi71d6e89bcc => 'Gece vs. Gün sürüşü';

  @override
  String get legacyUi2f3c38363d => 'POI Kısmetse Olur mu?';

  @override
  String get legacyUi30c6c6352a => 'Geofence’i kaldırmak mı?';

  @override
  String get legacyUic6f82fca90 => 'Yolun Çıkışı ?';

  @override
  String get legacyUie543c4fd0c => 'Demo Workspace • Read-only';

  @override
  String get legacyUi50dd7fb720 => 'Config Cihazı';

  @override
  String get legacyUi0cf40756a6 => 'Operasyonel sınırları çizip yönetin.';

  @override
  String get legacyUi243f6cfeec => 'Kilometreye doğru';

  @override
  String get legacyUie30d463652 => 'Sürücü detayları açıklanmadı.';

  @override
  String get legacyUi251b80c58c => 'E-posta aboneliği';

  @override
  String get legacyUibe482973b9 => 'SMTP Yapabilirsin';

  @override
  String get legacyUi21685f000f => 'Bu cihazda bu oturumu bitirin.';

  @override
  String get legacyUide4f0c9387 => 'Filtre Olayları';

  @override
  String get legacyUi6e74f5ccbd => 'Tipik olaylar';

  @override
  String get legacyUi74bbe75120 => 'Yakında bitecek';

  @override
  String get legacyUi8d00705083 => 'Tarih Sona Erdi';

  @override
  String get legacyUi0da7bfa1a0 => 'Tarih Sona Erdi (Opsiyonel)';

  @override
  String get legacyUi86baf678e1 => 'Başarısız Routes';

  @override
  String get legacyUi2b1d93a2c6 => 'Filtre Aktivite Günlüğü';

  @override
  String get legacyUi9a4184cef3 => 'Yönetici ve tarih aralığıyla filtreleme.';

  @override
  String get legacyUi96e578211a => 'Filtreye';

  @override
  String get legacyUi5360d40661 => 'Denizcilik biz';

  @override
  String get legacyUi03d25e01e5 => 'Arama ile oluşturulan';

  @override
  String get legacyUi4d8abbdc5d => 'Rapor oluşturma';

  @override
  String get legacyUie16305f8b0 => 'Nesil başarısız';

  @override
  String get legacyUid81feb6ae1 => 'Tarihini alın';

  @override
  String get legacyUi6fa6308619 =>
      'Gönderilen araçlar ayrılınca bildirilmelidir.';

  @override
  String get legacyUi4b6d6a3015 => 'Önemli';

  @override
  String get legacyUic5288872fd =>
      'Etkisiz rotalar arşivlenir, ancak görünür kalır.';

  @override
  String get legacyUi44caf74675 => 'Inbox için';

  @override
  String get legacyUi3f33f2e865 =>
      'Tam yolun içine dahil edin, örneğin http://192.168.1.10:3000/api';

  @override
  String get legacyUi1919090902 => 'Son giriş login: ';

  @override
  String get legacyUi1c747b4f98 => 'Sonraki İçerikServer';

  @override
  String get legacyUi9e1bba7129 => 'Son dönem';

  @override
  String get legacyUi72da77c7b7 =>
      'Bu araç için canlı koordinatlar kullanılamaz.';

  @override
  String get legacyUi3e893cdfd5 => 'Çekim cihazları ve tedarikçiler…';

  @override
  String get legacyUi93fe7c05af => 'Belge türler yükleniyor…';

  @override
  String get legacyUi75e940ee30 => 'Tarih Yükle';

  @override
  String get legacyUi59c3981787 => 'Tarih Yükleyen…';

  @override
  String get legacyUibbe4cbd55c => 'Profil yükleniyor';

  @override
  String get legacyUica88017dfa => 'Abonelik durumunu belirlemek için…';

  @override
  String get legacyUid1ccf4c3e4 => 'yükleniyor araç…';

  @override
  String get legacyUif4e14815b1 => 'admin olarak login';

  @override
  String get legacyUi353bd1ef01 => 'Kategoriler kategoriye göre';

  @override
  String get legacyUib2af2f11de => 'Dergiler seviyesine göre';

  @override
  String get legacyUi8c97e4f07d =>
      'Flotalarınızla bağlantılı sürücüler ve alt kullanıcılar yönetin.';

  @override
  String get legacyUi41948edc3a =>
      'Sürücüler, görevler, belgeler ve aktivite yönetin.';

  @override
  String get legacyUi93b23afae0 =>
      'Önemli yerleri ve operasyonel noktaları yönetin.';

  @override
  String get legacyUi68669149c0 => 'Sub kullanıcıları ve araç erişimi yönetin.';

  @override
  String get legacyUi9fcd87c64d => 'Abonelik fiyat planları yönetin.';

  @override
  String get legacyUi274ef56d8e =>
      'Transaksiyonları yönetin ve araç aboneliklerini yenilemek';

  @override
  String get legacyUiff92dafaaf =>
      'Kullanıcıları, giriş erişimi, kişileri ve atanan araçları yönetin.';

  @override
  String get legacyUib42578bf99 =>
      'Manuel Payments, başarılı bir şekilde gönderildikten sonra işlemleri ve analizleri güncelleştirir.';

  @override
  String get legacyUi421878a774 => 'Harita Bilgileri © Google';

  @override
  String get legacyUi2cf55e0f5b => 'Harita Detayları';

  @override
  String get legacyUi9a3aa11de5 => 'Harita türü';

  @override
  String get legacyUi09d3670056 => 'Max 10 MB. Blok: Exe, js, html ve htm';

  @override
  String get legacyUife0c6bc7dd => 'Mobil Push Diagnostik';

  @override
  String get legacyUif6f444180f =>
      'Çalışma süresi, bağımlılıkları ve güvenli hizmet eylemlerini izlemek';

  @override
  String get legacyUi1a63cbf994 => 'Yeni Link';

  @override
  String get legacyUia40ad15529 => 'Yeni Destek Bileti';

  @override
  String get legacyUi9f2d2d7331 => 'Kullanıcı belge türleri yapılandırılmamış.';

  @override
  String get legacyUi9ec5ec0752 => 'Aktif geofens yok - tüm geofensler dahil.';

  @override
  String get legacyUi0a181de203 =>
      'Yöneticiler mevcut değil. Doldurup tekrar deneyin ve soğutun.';

  @override
  String get legacyUi43f32b9b9d => 'İletişim Bilgileri Yok';

  @override
  String get legacyUie55a0728f0 => 'GeoFence için yorum yok';

  @override
  String get legacyUi115fe0fac7 => 'Gruplar bulunamadı';

  @override
  String get legacyUida501f43fd => 'Henüz büyüme verileri yok.';

  @override
  String get legacyUi454fe267a7 => 'Metastaz yok';

  @override
  String get legacyUi2540cc1f1a => 'Yenileme talepleri beklenmiyor.';

  @override
  String get legacyUi7cd1d44b3c => 'Kayıtlar bulunamadı';

  @override
  String get legacyUi658e79f9dc => 'Sonuçlar bulunamadı';

  @override
  String get legacyUif018f94f6e =>
      'Hiçbir satır seçilen rapor filtreleriyle eşleşmedi.';

  @override
  String get legacyUibddbb17fc4 => 'Seçim yok = Tüm';

  @override
  String get legacyUi9aba7bbe44 =>
      'No Selection = All Geofences (Tüm geofenceler)';

  @override
  String get legacyUifd548f1c32 => 'Bu araç için ayarlanmış sensörler yok';

  @override
  String get legacyUi162d1ddec0 => 'Takım aktivitesi bulunamadı.';

  @override
  String get legacyUi8f91f15684 => 'GPS Yerleşim yeri';

  @override
  String get legacyUi74ac3b3d0d => 'Araçlar dağıtılmadı.';

  @override
  String get legacyUia26d9edac3 => 'Hesabınıza ait araç yok';

  @override
  String get legacyUie4b1dbf423 => 'Araç bulunamadı';

  @override
  String get legacyUi6eef664840 => 'Hiçbir';

  @override
  String get legacyUif8ae6c8bbe => 'Tanımlanmamış';

  @override
  String get legacyUia92e15bc0a => 'İletişim Tercihleri';

  @override
  String get legacyUic71ffe5d22 => 'Cooldown İletişim';

  @override
  String get legacyUicb88cbc310 => 'Araç yolundan ayrıldığında uyarı';

  @override
  String get legacyUi0049196b0b => 'Çıplaklık 10 m';

  @override
  String get legacyUia49d76ddc1 => '1 Araç';

  @override
  String get legacyUi0080aaa977 => 'Open VTS';

  @override
  String get legacyUi032a6dcfd8 =>
      'Tam konuşmayı incelemek için bir destek bileti açın.';

  @override
  String get legacyUi50f8c47b2b => 'Navigasyonda Açık';

  @override
  String get legacyUi89202c7fd8 => 'Diğer belgeler';

  @override
  String get legacyUi27b4bf6d1b =>
      'Bu server aktif olduğunda bu mail kullanılır.';

  @override
  String get legacyUi619d7adc2c => 'Ödeme işlem listesinde hemen görünür.';

  @override
  String get legacyUidc32a816e9 =>
      'Tarihsel satırları, saklama süresinden daha eski olarak kalıcı olarak kaldırın.';

  @override
  String get legacyUic2ff2762ca => 'Lütfen dosya seçin';

  @override
  String get legacyUi3585d74456 => 'Mevcut Expiry\'yi Koruyun';

  @override
  String get legacyUia9a96ec019 => 'birincil';

  @override
  String get legacyUi668c4636aa => 'Teslimat Kanıtı';

  @override
  String get legacyUif702b26481 => 'Transaction Count tarafından sıralanmıştır';

  @override
  String get legacyUid03c65244f => 'Planı yeniden hesaplamak';

  @override
  String get legacyUi72d5617f3f => 'Son faaliyetler';

  @override
  String get legacyUi255e5788a2 => 'Hesabınızı Geri Alın';

  @override
  String get legacyUi505dddc915 => 'Soğutma';

  @override
  String get legacyUi54dd5046d0 =>
      'Yenileme, güncel kaydedilmemiş bildirim düzenlemelerinizi en son sunucu ayarları ile değiştirir.';

  @override
  String get legacyUi199ed09ba9 => 'Raporlama erişim';

  @override
  String get legacyUibd7b4f006d => 'Bir konu hakkında bilgi';

  @override
  String get legacyUi8115c55b47 => 'Raporlar demo modunda sınırlıdır';

  @override
  String get legacyUi6b5890ba0b =>
      'E-posta ve WhatsApp numarasını doğrulamak için OTP\'i isteyin ve onaylayın.';

  @override
  String get legacyUif7194e6a0d => 'İstekleri';

  @override
  String get legacyUif25bbab45d => 'Gelir tahminleri';

  @override
  String get legacyUiec40affa3e => 'Gelir eğilimi';

  @override
  String get legacyUic53c3605a0 =>
      'Müşteri yenileme talebini inceleyin. Sadece uygulamanın dışında gerçekten alınan ödemeleri onaylayın.';

  @override
  String get legacyUiffbfe1e822 => 'Yol durduruldu';

  @override
  String get legacyUi50eec1a359 => 'RUN SONUÇLARI';

  @override
  String get legacyUi339225895f =>
      'Temizleme çalışması, verileri kalıcı olarak siliyor. Her zaman öncelikle göz atın.';

  @override
  String get legacyUifee1dff0c6 => 'Durdurulan vs. durdurulan';

  @override
  String get legacyUi0fb59422f6 => 'örnekler';

  @override
  String get legacyUide6472b8d3 => 'Tarih aralığı seçin';

  @override
  String get legacyUia35cfe395a => 'Seçilen Grup';

  @override
  String get legacyUi2564e1a2c5 => 'Sensör Seçimi';

  @override
  String get legacyUifea7a520f3 => 'Araç seçin';

  @override
  String get legacyUi70037936c0 => 'Talep seçin';

  @override
  String get legacyUieeaf903bb8 => 'Önce bir araç seçin';

  @override
  String get legacyUiad7a8a1750 =>
      'Bir yönetici seçin, sorunu tanımlayın ve gerekirse dosyaları ekleyin.';

  @override
  String get legacyUi9bb7b69035 => 'En az bir ülke seçin';

  @override
  String get legacyUifcfe92e583 => 'Dashboard Seçimi';

  @override
  String get legacyUif9f50c1c30 =>
      'Araçlar, tarih aralığı ve filtreler seçin, ardından sonuçları görüntülemek için oluşturun.';

  @override
  String get legacyUi0e40d8b0bf => 'Seçilen araçlar';

  @override
  String get legacyUi43e146fb62 => 'Server Sağlık Kontrolü';

  @override
  String get legacyUi644899c565 =>
      'Servis Expiry Controls Live Tracking (Hayırlı takip). Yenileme için yöneticinizle iletişime geçin. Bir yenileme talebi, ödeme onaylanana kadar hizmet uzatmaz.';

  @override
  String get legacyUi5cbd584046 => 'Hizmetler';

  @override
  String get legacyUi758d7f7281 => 'Set aktif';

  @override
  String get legacyUi7c9275ee4b => 'Aktif olmayan';

  @override
  String get legacyUiddbe3ed1a3 => 'Sıradan Expiry';

  @override
  String get legacyUi7b53693e94 => 'Share Track Sol tarafta';

  @override
  String get legacyUidc1649a16c => 'Oturumu kapat';

  @override
  String get legacyUi2f32be1dc7 => 'İmza';

  @override
  String get legacyUi51070e69d1 => 'WEB Fotoğraf';

  @override
  String get legacyUi93773568cf => 'Hız Sınırı';

  @override
  String get legacyUicb672694bb => 'Devlet Filtresi';

  @override
  String get legacyUi511404ce3b => 'Status dağıtım';

  @override
  String get legacyUie54e98e0cb => 'durdurma';

  @override
  String get legacyUie48d04b2b6 =>
      'Frontend/Backend/Listener’ı durdurmak, sizi uygulamadan kilitleyebilir. Bu sayfa bu hizmetler için Başlat ve Yeniden Başlat\'ı sağlar, ancak Durdurma devre dışı bırakılmıştır.';

  @override
  String get legacyUi16b45ef102 => 'Başarı, beklenmedik ve başarısız paylaşım';

  @override
  String get legacyUi12b71c3e0f => 'Özetle';

  @override
  String get legacyUied9177cab1 => 'Metrik Sistemleri';

  @override
  String get legacyUie20a879f45 =>
      'Geofence bildirimlerini düzenlemek için dokunun';

  @override
  String get legacyUiac8b906fca => 'Hedef Araç';

  @override
  String get legacyUib644561145 => 'Telemetri Kayıtları';

  @override
  String get legacyUi7840676a23 => 'Telemetri Kayıtları';

  @override
  String get legacyUi4ee3736ca6 =>
      'Bu eylem iptal edilemez. Sürücü ve ilgili görevler kaldırılacaktır.';

  @override
  String get legacyUi3575c0aec8 =>
      'Bu eylem, alt kullanıcıyı kalıcı olarak kaldırır ve araç erişimi iptal eder. Bunlar iptal edilemez.';

  @override
  String get legacyUi7f3d98b829 =>
      'Bu bağlantı, ID\'si eksik olduğu için silinemez.';

  @override
  String get legacyUi4e81e87c37 =>
      'Bu, saklama süresinden daha eski verileri kalıcı olarak siliyor. Ondan vazgeçilmez.';

  @override
  String get legacyUid8b029df5c =>
      'Bu kamu takip bağlantısı hemen çalışmayı bırakacaktır. Bu eylem iptal edilemez.';

  @override
  String get legacyUida735ce16c => 'Bu rapor hesabınız için kullanılamaz.';

  @override
  String get legacyUidf3e8a5fdd =>
      'Bu bilet kapatılmış veya çözülmüştür. Cevaplar engellidir.';

  @override
  String get legacyUif9c732c3c6 =>
      'Bu bilet kapalı. Cevap Backend davranışına göre yeniden açabilir veya In Progress\'e taşınabilir.';

  @override
  String get legacyUif3a8370f38 => 'Toplam Gelir';

  @override
  String get legacyUie273941b29 => 'Toplam para birimi';

  @override
  String get legacyUiaa7d3d7dd9 => 'Transaksiyon Tarihi';

  @override
  String get legacyUib174443b0e => 'Transaksiyonlar ve Gelirler';

  @override
  String get legacyUi9dda9aa776 => 'Trip için';

  @override
  String get legacyUic948ed8076 => 'TRIP TESTİ';

  @override
  String get legacyUid67a44f68d =>
      'Filtrelerinizi veya tarih aralığınızı ayarlayın.';

  @override
  String get legacyUi078f02fe7b => 'belgeleri yüklemeyi beceremiyor';

  @override
  String get legacyUi3b37311cd6 => 'Tarih Yükleme Yapamıyor';

  @override
  String get legacyUicaa5bd27e5 => 'Yüklemeyi engellemek için';

  @override
  String get legacyUi92078d350e => 'Ödeme Yükümlülüğü Yapamıyor';

  @override
  String get legacyUi5db77ece1a => 'Profil Yükleme Yapamıyorum';

  @override
  String get legacyUi081863e321 => 'Biletleri Yüklemeyi İstiyorsun';

  @override
  String get legacyUi11f14b7638 =>
      'Şirket kimliği ve sosyal bağlantıları güncelleştirin.';

  @override
  String get legacyUieb58c61a89 =>
      'Kişisel ve adres bilgilerini güncelleyin. Değişiklikler sadece onayladığınızda kaydedilir.';

  @override
  String get legacyUid19cf73ae1 => 'güncellendi ';

  @override
  String get legacyUi9db8e8ec0b =>
      'Canlı haritayı kullanın ve araba listesini seçin, sonra durma eşiği ve tarih zaman aralığı.';

  @override
  String get legacyUid337d1a0d6 => 'Değişken Preview';

  @override
  String get legacyUi63dfad55e0 => 'Araç Bilgileri';

  @override
  String get legacyUi7f4567c8c2 => 'Araç canlı statüsü';

  @override
  String get legacyUiceedc505bd => 'araç durum';

  @override
  String get legacyUi1f41948d84 => 'Araç olayları';

  @override
  String get legacyUid3aee04e65 => 'Geofence Matrix Araçları';

  @override
  String get legacyUiefd8355920 => 'Tüm Görüntüleri';

  @override
  String get legacyUi50ad3280e1 => 'Araç Görüntüleri';

  @override
  String get legacyUi2c3c7c93f8 =>
      'Ödeme, kredi, borç ve fatura kayıtlarını görüntüleyin.';

  @override
  String get legacyUi7d9ff4f0de => 'Görünürlük';

  @override
  String get legacyUi79c6a6033a =>
      'admin tarafından açılan tüm konuları arattır';

  @override
  String get legacyUied0069155f => 'Kullanıcıya göre görünür';

  @override
  String get legacyUia56d85fb20 =>
      'Web tarayıcıları, sunucuya Cross-Origin Requests (CORS) izin vermesi gerektirir. Bağlantı hatası ile giriş başarısız olursa, sunucu üzerinde CORS\'i etkinleştirin.';

  @override
  String get legacyUi4dd079044f => 'Tüm Trip';

  @override
  String get legacyUi4515b6c7b7 => 'Gününüzü';

  @override
  String get legacyUi50f19ac0b4 =>
      'Belgeleriniz ve belgeleriniz, flota yöneticiniz tarafından paylaşılır.';

  @override
  String get legacyUi4e697d55ce => 'Yazılım sahibiyle yapılan işlemler.';

  @override
  String get legacyUi678830983a => '- Payload için gösterilecek kısaltılmış -';

  @override
  String legacyUi1e22f79cd9(Object value1) {
    return 'Yükle $value1';
  }

  @override
  String legacyUi57fdb35e30(Object value1) {
    return '$value1 İndirimli';
  }

  @override
  String legacyUi1fd3e5084a(Object value1) {
    return '$value1 buldu';
  }

  @override
  String get legacyUie16f97dcfd => 'Açık Tarih';

  @override
  String legacyUiabd4cd39b9(Object value1) {
    return '$value1 puan';
  }

  @override
  String legacyUi90eaac7e8b(Object value1) {
    return '$value1 duraklama';
  }

  @override
  String legacyUi865d65baea(Object value1) {
    return '$value1 Yorumlar';
  }

  @override
  String legacyUi7326be7e87(Object value1, Object value2) {
    return '$value1 $value2 Max Hakkında';
  }

  @override
  String legacyUi5fd7f54937(Object value1, Object value2) {
    return '$value1 $value2 İZMİR';
  }

  @override
  String legacyUi5f2ee53a4c(Object value1) {
    return '$value1 Yürüyüş';
  }

  @override
  String legacyUi5c24a04874(Object value1) {
    return '$value1 Sona Erdi';
  }

  @override
  String legacyUi2b4b82c8bb(Object value1) {
    return 'Süreç : $value1';
  }

  @override
  String legacyUi27a82a7136(Object value1) {
    return '$value1 Sürücü';
  }

  @override
  String legacyUi92edf7854b(Object value1) {
    return '$value1 araç';
  }

  @override
  String get legacyUi5d12bd5355 => 'Oynat';

  @override
  String get legacyUi4e39567064 => 'Not (Özel seçenekler)';

  @override
  String get legacyUi932fc13e7f => 'Başlık ( Seçmeli )';

  @override
  String legacyUi2c904359f5(Object value1) {
    return '${value1}MB sınırı aşan dosya';
  }

  @override
  String legacyUi66db457b99(Object value1) {
    return 'Desteklenmeyen formatlar. İzin Verilmiş : $value1';
  }

  @override
  String get legacyUia7cf7b25a7 => 'değiştirmek';

  @override
  String legacyUidf1d5f2730(Object value1) {
    return '$value1\'e gönderilen e-posta mesajı';
  }

  @override
  String get legacyUi044b852f30 => 'Şifre Göster';

  @override
  String get legacyUie40123b4e7 => 'Şifreyi gizle';

  @override
  String get legacyUi82f47c3d4d => 'E-posta doğrulandı';

  @override
  String get legacyUib1a273086c => 'WhatsApp İnceleme';

  @override
  String legacyUi908e5c8ce5(Object value1) {
    return '$value1\'ten çıkartılmış';
  }

  @override
  String get legacyUi33ce417454 => 'Yükleniyor…';

  @override
  String get legacyUi71ae0ec96e => 'Yüklemeyi başarısız oldu - retry';

  @override
  String get legacyUi67c4d0506a => 'Uygulanamaz';

  @override
  String get legacyUia0b1fb2afb => 'Şifreyi onaylamak için şifre';

  @override
  String get legacyUie2196c3942 => 'Gizle şifreyi onaylayın';

  @override
  String get legacyUi7c073937c6 => 'OTP E-posta gönderdi';

  @override
  String get legacyUi8532209c49 => 'OTP WhatsApp üzerinden gönderildi';

  @override
  String get legacyUi0d455a4e26 => 'E-posta kontrolü';

  @override
  String get legacyUi9cb68a6dd3 => 'WhatsApp’ı kontrol edin';

  @override
  String legacyUi8cf58d99c1(Object value1) {
    return '$value1 tarafından';
  }

  @override
  String legacyUif41a1a65a6(Object value1) {
    return ': $value1';
  }

  @override
  String legacyUia801634da8(Object value1) {
    return '$value1 Çıkartıldı';
  }

  @override
  String legacyUi73f15343e6(Object value1) {
    return '$value1 olarak kabul edilmiştir.';
  }

  @override
  String get legacyUi48138f08cd => 'Yönetici Değiştirme';

  @override
  String get legacyUif9494a277e => 'Aktif Yönetici';

  @override
  String get legacyUi13a84a7390 => 'Yönetici aktifleştirildi';

  @override
  String get legacyUi8181bbb7c7 => 'Yönetici deaktivasyon yapıyor.';

  @override
  String get legacyUid65ded9428 => 'devre dışı bırak';

  @override
  String get legacyUi92ef08325a => 'etkinleştir';

  @override
  String get legacyUiacfd05ab80 => 'E-posta doğrulaması yapılmamış';

  @override
  String get legacyUi23c9dd8809 => 'Araçları yükleyemiyorlar. Geri Dönüşüm';

  @override
  String legacyUib089c07088(Object value1) {
    return 'GMT $value1';
  }

  @override
  String legacyUi73585fdb6f(Object value1) {
    return '$value1 eklendi';
  }

  @override
  String get legacyUi410bebb5ea => 'Belgelerini yükleyemiyorum. Geri Dönüşüm';

  @override
  String get legacyUi7f10270c45 => 'Belge türlerini yüklenemez. Geri Dönüşüm';

  @override
  String get legacyUid4c2792a72 => 'gizli';

  @override
  String get legacyUi1b7cd8a9bf => 'belge güncellendi.';

  @override
  String get legacyUi895a77b095 => 'belge uploaded.';

  @override
  String get legacyUief6604a13d => 'düzenle belge';

  @override
  String get legacyUif6769b696e => 'Kredi eklendi';

  @override
  String get legacyUib16dd3b790 => 'kredi deducted';

  @override
  String get legacyUie890b12b34 => 'Hiçbir işlem filtresini karşılaştırmaz';

  @override
  String get legacyUib71113c83a =>
      'Bu admin için herhangi bir ödeme bulunamadı. Filtreyi temizlemeye çalışın.';

  @override
  String get legacyUi472af48c6d => 'Başlamak için manuel bir ödeme kaydedin.';

  @override
  String legacyUi46f7e02bd0(Object value1) {
    return '$value1 Kayıtlı';
  }

  @override
  String legacyUi70d9eead51(Object value1) {
    return 'Konu $value1 karakter veya daha az olmalıdır.';
  }

  @override
  String legacyUifee6584f1b(Object value1) {
    return 'Açıklama $value1 karakter veya daha az olmalıdır.';
  }

  @override
  String legacyUi830e676993(Object value1) {
    return '$value1 dosya kadar yükleyebilirsiniz.';
  }

  @override
  String legacyUi4e5f407ec5(Object value1) {
    return 'Dosya Kapatma: $value1';
  }

  @override
  String legacyUib5d0b873d0(Object value1) {
    return 'Desteklenmeyen dosyaları kaldırdı: $value1';
  }

  @override
  String legacyUid1740cec1d(Object value1) {
    return 'Dosya boyutu 5 MB\'den fazla: $value1';
  }

  @override
  String legacyUie33e0ec27a(Object value1) {
    return 'Cevap $value1 karakter veya daha az olmalıdır.';
  }

  @override
  String legacyUid9e484645b(Object value1) {
    return 'Bilet sayısı $value1 oldu.';
  }

  @override
  String legacyUiebbf66ef0e(Object value1, Object value2) {
    return 'Başlangıç: $value1$value2';
  }

  @override
  String legacyUi94cf932307(Object value1) {
    return 'Yapılan $value1';
  }

  @override
  String legacyUib5ae5701b9(Object value1) {
    return 'güncellendi $value1';
  }

  @override
  String legacyUi1a150ff203(Object value1) {
    return '$value1 Kapalı';
  }

  @override
  String get legacyUiec6952e09b => 'Güncelleştirme';

  @override
  String legacyUi190040d9d3(Object value1) {
    return 'Bazı dosyalar 5 MB\'den fazla ve kaldırıldı$value1.';
  }

  @override
  String legacyUi2a432bdd06(Object value1) {
    return 'Toplam Üye : $value1';
  }

  @override
  String get legacyUi3adb8e50db => 'Başlamak için bir takım üyesi oluşturun.';

  @override
  String legacyUiabad5c010f(Object value1) {
    return '$value1 İzin Verme';
  }

  @override
  String get legacyUifb91e24fa5 => 'Update için';

  @override
  String get legacyUia9d4f0d3b6 => 'İzinleri güncelleştirmek mümkün değil';

  @override
  String get legacyUi918bffea2f => 'Mevcut şifreyi göster';

  @override
  String get legacyUifa0245c379 => 'Mevcut şifreyi gizle';

  @override
  String get legacyUi9a569782b5 => 'Yeni Şifre Göster';

  @override
  String get legacyUiaa10918381 => 'Yeni Şifreyi Saklayın';

  @override
  String get legacyUi39b0c83afa => 'Yeni Şifreyi Onaylayan Şarkı Sözleri';

  @override
  String get legacyUiea6f8ea221 => 'Yeni Şifreyi Onaylamak için Gizle';

  @override
  String legacyUie30362677c(Object value1) {
    return '$value1 kayıtlı';
  }

  @override
  String legacyUi060250e9ba(Object value1) {
    return '$value1 Yorumlar';
  }

  @override
  String get legacyUi53e337d44c => 'Planı kurtarın';

  @override
  String get legacyUi4fc636d1bb => 'Planı güncellenmiş';

  @override
  String get legacyUidc5a367e83 => 'Plan oluşturulmuştur';

  @override
  String get legacyUi2325fc9152 => 'Araç türleri mevcut değil';

  @override
  String get legacyUi4e4664e8e9 => 'Seçilen araç türü';

  @override
  String get legacyUi37282b63dd => 'Kullanıcılar yükleniyor…';

  @override
  String get legacyUide2b4561e4 => 'Kullanıcılar yüklemeyi başarısız';

  @override
  String get legacyUif1b918acaf => 'İlk Kullanıcı Oluşturma veya Seçme';

  @override
  String get legacyUic96ec8c8a6 => 'Kullanılabilir cihaz yok';

  @override
  String get legacyUieeed87c94b => 'GPS Seçilen Ürünler';

  @override
  String get legacyUie5a3dc6c41 => 'Planlar mevcut değil';

  @override
  String get legacyUi509d83b55f => 'Seçilen Fiyat Planı';

  @override
  String legacyUi91c69c8c0d(Object value1) {
    return '$value1’ün “Kendisi” tarafından üretilmiştir.';
  }

  @override
  String get legacyUi048e2d12ad => 'Araçları deaktiviteye geçirmişlerdir.';

  @override
  String get legacyUib042915cc0 => 'Araç aktif hale getirildi.';

  @override
  String get legacyUi3741f56c60 => 'Sensör Oluşturma';

  @override
  String get legacyUi996e719712 => 'Sensörden kurtulmak';

  @override
  String get legacyUiaa9bf6a127 => 'Hizmet güncellenemez';

  @override
  String legacyUif17fe09e18(Object value1) {
    return '$value1 yıllık yenilenmiş kapsama';
  }

  @override
  String get legacyUid55d13471f => 'Yıllık yenileme başarısız';

  @override
  String get legacyUi2caa5892b7 => 'Seçim statüsü…';

  @override
  String get legacyUid56ae084ba => 'düzenle belge';

  @override
  String get legacyUi47396c4fcf => 'Başlamak için bir sürücü oluşturun.';

  @override
  String get legacyUie4c5584c2a => 'Sürücü aktif hale getirildi.';

  @override
  String get legacyUi255f9b5d50 => 'Sürücü deaktivasyon yapıyor';

  @override
  String legacyUi2c5ad08780(Object value1) {
    return 'İptal : $value1';
  }

  @override
  String get legacyUifc3606d535 => 'Sürücü Değiştirme';

  @override
  String get legacyUic82a768102 => 'Aktif Sürücü';

  @override
  String legacyUi3c2dd46009(Object value1) {
    return '$value1 (Şu anda devam eden)';
  }

  @override
  String get legacyUi9e9d25ea74 => 'Önce ülke seçin';

  @override
  String get legacyUi789073b300 => 'Önce devlet seçin';

  @override
  String get legacyUie0c7a349f8 => 'Tüm Filtre Seçimi';

  @override
  String get legacyUi30a4c62f4d => 'Tüm Filtre Seçin';

  @override
  String get legacyUi303e32bfd9 => 'Ödeme onaylandı ve hizmet yenilenmiştir';

  @override
  String get legacyUiad3c7489f5 => 'İptal Edilen Teklif';

  @override
  String get legacyUi91027c0a9a => 'Başvuru güncellenemez';

  @override
  String get legacyUi3fb82cbe4b => 'Kullanıcı Biletleri Arama';

  @override
  String get legacyUi3263ab8929 => 'Biletlerimi Arıyorum';

  @override
  String get legacyUi24cae41f13 => 'Kullanıcılar aktif hale getirildi.';

  @override
  String get legacyUi48d348ab09 => 'Kullanıcı Değiştirilmiş';

  @override
  String legacyUi515200de54(Object value1) {
    return '$value1 karakterin en az';
  }

  @override
  String get legacyUiea03fca475 => 'Önce bir ülke seçin';

  @override
  String get legacyUi01d9797a19 => 'Ülkeler mevcut değil';

  @override
  String get legacyUic234150a07 => 'Bir devlet seçin';

  @override
  String get legacyUida9ca145a1 => 'Önce bir ülke seçin';

  @override
  String get legacyUi12fb8b7d21 => 'Şehirler kullanılamaz';

  @override
  String get legacyUia8ab373cf7 => 'Bir Şehir Seçin';

  @override
  String legacyUi99c1db6636(Object value1) {
    return 'Kullanıcı \"$value1\" tarafından oluşturulmuştur';
  }

  @override
  String get legacyUi6ea66e7cf8 => 'Sürücüler için hiçbir ücret';

  @override
  String get legacyUi6b4d2e8347 => 'Hiçbir sürücü aramanızı karşılamıyor';

  @override
  String legacyUic7a9755928(Object value1) {
    return 'İzin $value1';
  }

  @override
  String get legacyUi530530a405 => 'Kullanılabilir sürücü yok';

  @override
  String legacyUied9f265a0a(Object value1) {
    return 'Ara $value1…';
  }

  @override
  String get legacyUia269afc99c => 'Talepler bulunamadı';

  @override
  String get legacyUifd0ab9a284 =>
      'Hiçbir bilet arama sonuçlarını karşılaştırmaz';

  @override
  String legacyUic93cd16b9b(Object value1) {
    return 'Sonraki $value1';
  }

  @override
  String legacyUib68af38cf0(Object value1) {
    return '$value1 Biletleri de var.';
  }

  @override
  String get legacyUi9ddc709693 => 'Kullanıcı Deaktivasyonu';

  @override
  String get legacyUiaebaaf50f8 => 'Kullanıcı Aktifleştirme';

  @override
  String get legacyUi8ed321fdf0 => 'izinleri kaydetmek mümkün değil';

  @override
  String get legacyUi51c4b07667 => 'Araçlar aramanızı karşılamıyor';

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
    return 'Çıkış $value1';
  }

  @override
  String get legacyUif0dc6b09f8 => 'Araçlar mevcut değil';

  @override
  String get legacyUi39d436aaba => 'eksik yok';

  @override
  String get legacyUic15c47e4c9 => 'Arama IMEI cihaz türü, SIM numara…';

  @override
  String get legacyUibc139b1c14 => 'Arama SIM IMSI, ICCID, tedarikçi…';

  @override
  String get legacyUiaa729739dd => 'Cihaz Bulunamadı';

  @override
  String get legacyUi679d782d32 => 'SIM kart bulundu';

  @override
  String get legacyUi613b9215a5 => 'Başlamak için inventory eklemek.';

  @override
  String get legacyUi9f91b0dc33 => 'Cihaz türler yükleniyor…';

  @override
  String legacyUi9ba6bfee17(Object value1) {
    return 'Güvenli bir şekilde kullanmak.$value1';
  }

  @override
  String get legacyUi2919b3cdf5 => 'E-posta bekleniyor';

  @override
  String get legacyUidfd4099c87 => 'WhatsApp Çıkış';

  @override
  String legacyUif0dd87cef8(Object value1) {
    return '$value1 tab\'a geçiş';
  }

  @override
  String legacyUi364cdce6f9(Object value1) {
    return '$value1 kredi';
  }

  @override
  String get legacyUi070e328ec8 => 'Upload…';

  @override
  String get legacyUie8d33553f6 => 'Avatar Değiştirme';

  @override
  String legacyUi56b3825e50(Object value1) {
    return 'Önceki İçerikİzmir $value1';
  }

  @override
  String get legacyUi28e40daab7 => 'Göndermek…';

  @override
  String get legacyUib707b694b2 => 'Yürütme OTP';

  @override
  String legacyUia648c7bbe2(Object value1) {
    return '$value1 Piyasalar';
  }

  @override
  String get legacyUidd1242a8fc => 'İmzalı';

  @override
  String get legacyUibbf5d78203 => 'imzalanmamış';

  @override
  String get legacyUi0e42454279 => 'All araç';

  @override
  String get legacyUi12e7d6beac => 'Bilinmeyen Kaynak';

  @override
  String get legacyUifb2269d326 => 'Kullanılabilir araçlar yok.';

  @override
  String get legacyUi9dd705b078 => 'hayır araç available';

  @override
  String legacyUi8879fce2e7(Object value1, Object value2) {
    return '$value1 Bloklı araç$value2 dışlanmıştır';
  }

  @override
  String legacyUif039d146e6(Object value1) {
    return '$value1 atanmış araç';
  }

  @override
  String get legacyUi02b460b2cf => 'Araçlar eşleşmiyor';

  @override
  String get legacyUi537da7f70e =>
      'Tüm araçlar zaten bu alt kullanıcıya atandı.';

  @override
  String get legacyUif614a2e6b5 => 'Farklı bir arama sorgusu deneyin.';

  @override
  String get legacyUi28516f977e => 'Kullanıcı Değiştirilmiş.';

  @override
  String get legacyUi7841e93192 => 'Kullanıcıya aktivasyon yapıldı.';

  @override
  String get legacyUi87e328dc94 => 'Açık Arama';

  @override
  String get legacyUi72556ffa55 => 'Sürücüye Görünür';

  @override
  String get legacyUi355f129929 => 'Sürücüden gizlenmiş';

  @override
  String get legacyUib68e795ff9 => 'Araç Değiştirme';

  @override
  String get legacyUi0cb329674a => 'Kullanıcı belgelerinde görünür';

  @override
  String get legacyUi7ab98ca9b9 => 'Kullanıcı belgelerinden gizlenmiş';

  @override
  String get legacyUi5f22178640 => 'Sürücü bu belgeyi görebilir';

  @override
  String get legacyUiaf7ad5ad5c => 'Sürücü bu belgeyi göremiyor';

  @override
  String get legacyUib544cc3e95 => 'Tüketilmemiş araçlar';

  @override
  String get legacyUidf10a27148 => 'Tüm araçlar zaten dağıtılmıştır.';

  @override
  String get legacyUic3763af773 => 'Güncellenmemiş';

  @override
  String get legacyUia1f5a8dbd3 => 'Sensör Bulunamadı';

  @override
  String get legacyUi6a3625800c => 'Bu araç için sensörler ayarlanmamıştır.';

  @override
  String get legacyUi5fdd1b0855 => 'Sensör ayarları';

  @override
  String get legacyUi2524c34a0d => 'Yeni Sensör';

  @override
  String get legacyUiae7e887517 => 'Kaydediliyor…';

  @override
  String get legacyUi126eda8b21 => 'Çalışıyor…';

  @override
  String get legacyUi7745774c38 => 'Sensörler yaratılmıştır';

  @override
  String get legacyUi2a367dafb5 => 'Sensörler güncellenmiş';

  @override
  String get legacyUi4abc320492 => 'Konfigüre yükle';

  @override
  String get legacyUic0ae8f6ea8 => 'kurtarma';

  @override
  String get legacyUif352418f58 => 'Türler yükleniyor…';

  @override
  String get legacyUi82385d8917 => 'Saat dilimleri yükleniyor…';

  @override
  String get legacyUi22e6340f2c => 'Saat dilimi seçin';

  @override
  String get legacyUicc4889261c => 'Tarihini yeniden yükleme';

  @override
  String get legacyUi9e8a1c5b7b => 'yükleniyor sensors…';

  @override
  String legacyUic0a743750e(Object value1) {
    return '$value1 Rapor Seçimi';
  }

  @override
  String legacyUi26362a69a0(Object value1) {
    return 'Sürüş : $value1';
  }

  @override
  String legacyUicbbef93382(Object value1) {
    return 'Kapatılanlar : $value1';
  }

  @override
  String legacyUic1d252d58b(Object value1) {
    return '$value1 - Yürüyen';
  }

  @override
  String legacyUidf3ab0c2d9(Object value1) {
    return 'Gün : $value1';
  }

  @override
  String legacyUi20076143b6(Object value1) {
    return 'Gece : $value1';
  }

  @override
  String legacyUie296339b1e(Object value1, Object value2) {
    return '$value1 Trafikler$value2';
  }

  @override
  String legacyUib4c5c14ddb(Object value1) {
    return 'Max $value1 km/h Yorumları';
  }

  @override
  String legacyUi491fa657c5(Object value1, Object value2) {
    return '$value1 : $value2 km';
  }

  @override
  String legacyUia6587e8e7b(Object value1) {
    return 'Araçla mesafe (top $value1)';
  }

  @override
  String legacyUi6eca89289b(Object value1) {
    return '$value1 km/h';
  }

  @override
  String legacyUib9a5d6824c(Object value1, Object value2) {
    return 'Geofence $value1 için $value2';
  }

  @override
  String legacyUi4d24bcb058(Object value1, Object value2) {
    return 'Hız Sınırı ($value1) için $value2';
  }

  @override
  String get legacyUi56a2285c5b => 'Kaydediliyor…';

  @override
  String legacyUia1f38b12bb(Object value1) {
    return '$value1 Çıkış';
  }

  @override
  String legacyUic3b516d33c(Object value1) {
    return '$value1 Geoteknik';
  }

  @override
  String get legacyUi010f99630a => 'Edit Track Link Çıkış';

  @override
  String get legacyUibb53b1c483 => 'Yeni Linkler';

  @override
  String legacyUi9287b718c6(Object value1) {
    return '$value1 seçili';
  }

  @override
  String get legacyUib948ff19e4 => 'Çıkış Square';

  @override
  String get legacyUi85a3ef0c3f => 'Kapatma Meydanı';

  @override
  String get legacyUi9dd7a6b201 => 'Geofence oluşturmak';

  @override
  String get legacyUidccb573a71 => 'Yol Çekme';

  @override
  String legacyUi4c91961249(Object value1) {
    return '$value1 Röportajı';
  }

  @override
  String legacyUi0ff9c73519(Object value1) {
    return '$value1 Yorumlar';
  }

  @override
  String legacyUifa7ec0ed62(Object value1) {
    return '$value1 İyileşme';
  }

  @override
  String legacyUi1483db1240(Object value1) {
    return '$value1 Okunma';
  }

  @override
  String legacyUi2c661fac7f(Object value1) {
    return '$value1 başarısız';
  }

  @override
  String get legacyUi7e613c0b85 => 'Yer POI';

  @override
  String get legacyUi4405592a72 => 'Gitme POI';

  @override
  String get legacyUi91fbb41bfb => 'Bu konumunu kullanın';

  @override
  String get legacyUif05f282071 => 'Harita haritası POI';

  @override
  String get legacyUie8f485c68a =>
      'Filtreleri veya tarih aralığını ayarlamaya çalışın.';

  @override
  String get legacyUia0c0bb9e85 => 'Bu dönem için herhangi bir işlem yok.';

  @override
  String legacyUid7d6dade2a(Object value1) {
    return 'başarı: $value1';
  }

  @override
  String legacyUi3a0d457cee(Object value1) {
    return 'beklemede: $value1';
  }

  @override
  String legacyUi07d104432b(Object value1) {
    return 'başarısız: $value1';
  }

  @override
  String get legacyUi3fb75e3bfe => 'Şifreyi sıfırla';

  @override
  String get legacyUif99d98e85f => 'Parolanızı mı unuttunuz';

  @override
  String get legacyUi0d2afda86b => 'Demo Workspace Açıldı';

  @override
  String get legacyUif06ccf010d => 'Login Başarı';

  @override
  String get legacyUifc45091249 => 'Light Mode’a geçiş yapın';

  @override
  String get legacyUic29220f958 => 'Dark Mode’a geçiş yapın';

  @override
  String get legacyUi257616b8e4 => 'Okunmamış Haberler';

  @override
  String get legacyUid2609b6af1 => 'Henüz haber yok';

  @override
  String get legacyUi04d956a670 =>
      'Her şey okunduğu gibi işaretlenmiştir. Yeni uyarılar geldiği zaman buraya gelecektir.';

  @override
  String get legacyUi7fe220bd95 =>
      'Araç uyarıları, sistem olayları ve operasyonel güncellemeler burada görünür.';

  @override
  String get legacyUib2f3a86e84 => 'Tüm Okunma';

  @override
  String get legacyUicbf6939e9e => 'Markalı…';

  @override
  String get legacyUi8958e22c23 => 'Mark Tüm Oku';

  @override
  String legacyUicb9ae54e8a(Object value1, Object value2) {
    return 'Gösterilen $value1 / $value2';
  }

  @override
  String legacyUie5b28b8ae4(Object value1, Object value2) {
    return 'Sayfa $value1 / $value2';
  }

  @override
  String get legacyUic1d317a815 => 'Bilet eşleşmesi yok';

  @override
  String get legacyUiae9e814889 => 'hayır talepler';

  @override
  String get legacyUicc80739f43 =>
      'Farklı bir arama veya durum filtresi deneyin.';

  @override
  String get legacyUib1ac2d29f2 =>
      'Bir bilet oluşturun ve ekip burada takip edecek.';

  @override
  String legacyUia6864fdac8(Object value1) {
    return '$value1 Rüzgar';
  }

  @override
  String get legacyUi8f26c6520d => 'Yükleniyor';

  @override
  String legacyUie7a93c340a(Object value1) {
    return '$value1 Olaylar';
  }

  @override
  String get legacyUia4ab77ad86 => 'OpenVTS Olaylar';

  @override
  String get legacyUif55aae5a86 => 'IMEI İndirimli';

  @override
  String get legacyUib8eb4a7ee3 => 'Yükleyici komutları…';

  @override
  String get legacyUif7933da683 => 'Uyumlu komutlar yok';

  @override
  String get legacyUi4be4430e57 => 'Seçilen komut';

  @override
  String legacyUi70ac5dd63e(Object value1) {
    return 'Çevreye Dönüşüm ($value1)';
  }

  @override
  String legacyUi24d8fbef9d(Object value1, Object value2) {
    return '$value1 ${value2}x Çıkış';
  }

  @override
  String legacyUibde2a7e880(Object value1, Object value2, Object value3) {
    return 'Sayfa $value1 of $value2 · $value3 seyahat';
  }

  @override
  String legacyUi08343b3fe7(Object value1) {
    return '$value1 Kalanlar';
  }

  @override
  String legacyUi843b148bbc(Object value1) {
    return 'Eda $value1';
  }

  @override
  String legacyUi46d11990c5(Object value1) {
    return 'Güncellenmiş $value1';
  }

  @override
  String legacyUiecd87f34a4(Object value1) {
    return '$value1 Kısmetse Olur mu?';
  }

  @override
  String legacyUi666b616488(Object value1) {
    return 'Sonuçlar $value1';
  }

  @override
  String get legacyUic7ac551ef0 => 'Siliniyor…';

  @override
  String legacyUi27015ac78b(Object value1, Object value2) {
    return '$value1 Okunmamış En Son Yazılar $value2 İletişim';
  }

  @override
  String legacyUi46b0a7d4ca(Object value1, Object value2) {
    return '$value1 / $value2 duraklar tamamlandı';
  }

  @override
  String get legacyUidc7f2c3785 => 'Tarih kullanılamıyor';

  @override
  String get legacyUib11b062b52 => 'Upload Trip Proof Hakkında';

  @override
  String get legacyUi8f1a9ca44a => 'PDF, JPG, PNG veya WebP · 5MB\'a kadar';

  @override
  String get legacyUi91df716a6b =>
      'PDF, JPG, PNG, WebP, DOC veya DOCX · 5 MB\'a kadar';

  @override
  String get legacyUid921a79afa => 'Upload…';

  @override
  String legacyUiba9b85b92a(Object value1) {
    return 'Son Güncelleme $value1';
  }

  @override
  String legacyUib9f8dfe265(Object value1) {
    return 'Bugün Uzaklık: $value1';
  }

  @override
  String legacyUif0ea529a1a(Object value1) {
    return '$value1 gün önce';
  }

  @override
  String legacyUi387c4ee271(Object value1, Object value2) {
    return '$value1 · $value2 gün';
  }

  @override
  String get legacyUideba3e1d0f => 'Dry-run Özet';

  @override
  String get legacyUia7d0c36803 => 'Son Temizlik';

  @override
  String legacyUia24243eb0c(Object value1) {
    return 'Çekilişler ($value1)';
  }

  @override
  String get legacyUic74a3012a0 => 'Durum kontrolü…';

  @override
  String get legacyUie991a76914 => 'Bilinmeyen statü';

  @override
  String get legacyUia722bd6476 =>
      'Platform kullanıcıları, araçları ve lisansları kapsayan büyüme.';

  @override
  String legacyUi852c487a99(Object value1) {
    return 'Kocaeli $value1 izlenme';
  }

  @override
  String legacyUic44efcae53(Object value1) {
    return '$value1 platformdan kaldırmak için? Bu eylem iptal edilemez.';
  }

  @override
  String legacyUicac4f1ac56(Object value1) {
    return '$value1 Admin Hakkında';
  }

  @override
  String legacyUi68401f3c9e(Object value1, Object value2) {
    return '$value1$value2 Tarafından Tüketim';
  }

  @override
  String get legacyUi526698fef7 => 'Araçları yenilemeye çalışmıyorlar.';

  @override
  String legacyUie9b7179dd3(Object value1) {
    return 'İsimler ($value1)';
  }

  @override
  String get legacyUiefd8314874 => 'Belgeleri yenilemeyi başaramazsınız.';

  @override
  String get legacyUie214b8a299 => 'Belge';

  @override
  String legacyUidb4675bc22(Object value1) {
    return 'Düzensiz $value1';
  }

  @override
  String legacyUi16be827cb6(Object value1) {
    return 'araç $value1';
  }

  @override
  String get legacyUibd5caf1601 =>
      'İzleme, yazılım lisans limitiyle engellenir.';

  @override
  String get legacyUid8663517be => 'Son kontrolü : -';

  @override
  String get legacyUi1be0035c25 => 'kendi';

  @override
  String get legacyUi5f1184f7df => 'Global olarak';

  @override
  String get legacyUif5f940cfe2 => 'İzinler Kurtarma';

  @override
  String legacyUi8a9135d5ad(Object value1) {
    return '%$value1 Toplanan';
  }

  @override
  String legacyUi3b0c54fa00(Object value1) {
    return 'Planlama $value1';
  }

  @override
  String legacyUi16ff2e7fa9(Object value1) {
    return 'Deli $value1';
  }

  @override
  String legacyUi4956298616(Object value1, Object value2) {
    return '$value1 Trafikte $value2';
  }

  @override
  String legacyUi120d777276(Object value1) {
    return 'Ödeme $value1';
  }

  @override
  String legacyUi617d0ebe3d(Object value1, Object value2) {
    return '$value2 Planlardan $value1';
  }

  @override
  String get legacyUi25422daedb => 'İsimsiz Araç';

  @override
  String legacyUicbbe928bb9(Object value1) {
    return 'Yıllık Kayıt: $value1';
  }

  @override
  String legacyUiec60ebb81f(Object value1) {
    return 'Müşteri Hizmetleri: $value1';
  }

  @override
  String legacyUiced28bc228(Object value1) {
    return 'Hesap Kredi: $value1';
  }

  @override
  String get legacyUic1a90693df => 'canlı takip aktif';

  @override
  String legacyUi4bdc33e519(Object value1, Object value2) {
    return '$value1 · $value2 gün';
  }

  @override
  String get legacyUi889f282a7d => 'Tarih ve Saat Seçin';

  @override
  String get legacyUi83cbbbc297 => 'Hizmet Değişiklikleri Kaydet';

  @override
  String get legacyUi69feaaf8cd => 'Tüm Tarihler';

  @override
  String get legacyUi0c6c4102d4 => 'isteğe bağlı';

  @override
  String legacyUic57882f9c9(Object value1) {
    return 'durum: $value1';
  }

  @override
  String legacyUiae3c1f8817(Object value1) {
    return '$value1\'e bu komutları gönderin.';
  }

  @override
  String legacyUic51f739b4e(Object value1) {
    return 'Kullanıcılar için Kullanıcı Sayısı ($value1)';
  }

  @override
  String get legacyUibc7819b34f => 'Bilinmiyor';

  @override
  String legacyUi46aece3259(Object value1) {
    return '$value1 Bu araçtan çıkarmak için?';
  }

  @override
  String legacyUi3d2bb84b75(Object value1, Object value2) {
    return 'Canlı Değer: $value1 $value2';
  }

  @override
  String legacyUieb3a3daafa(Object value1) {
    return 'Kod : $value1';
  }

  @override
  String legacyUi93aa5178d6(Object value1) {
    return 'Belge türü: $value1';
  }

  @override
  String legacyUi0e12da1c5e(Object value1) {
    return 'Dosya Sayısı: $value1';
  }

  @override
  String legacyUi3ce1585208(Object value1) {
    return 'Sıralamalar : $value1';
  }

  @override
  String legacyUiaeafae8a12(Object value1) {
    return 'Görünürlük : $value1';
  }

  @override
  String legacyUi39d7217391(Object value1) {
    return 'Güncel : $value1';
  }

  @override
  String legacyUi4439ddf5a2(Object value1) {
    return 'Yapılanlar : $value1';
  }

  @override
  String legacyUid5c6adaee3(Object value1) {
    return '$value1 Bu sürücüden kaldırmak için?';
  }

  @override
  String get legacyUieb7eb7a819 => 'Dosya seç';

  @override
  String get legacyUi8f8dd8dbd3 => 'Adnan tarafından gizlenmiştir';

  @override
  String get legacyUi65d06317e9 => 'Admin kullanıcıları bu yazıyı görebilir';

  @override
  String get legacyUic0e9577a75 => 'Sadece sahibinin görebileceği';

  @override
  String legacyUi864cf8bc08(Object value1) {
    return 'Özellikler : $value1';
  }

  @override
  String legacyUi90d40c4249(Object value1) {
    return 'Çiğdem : $value1';
  }

  @override
  String get legacyUia4d06ed284 => 'Araç Olayları';

  @override
  String legacyUifba61e1a50(Object value1, Object value2, Object value3,
      Object value4, Object value5, Object value6) {
    return '$value1 • $value2 • gönderilmiş $value3 • teslim edilmiş $value4 • geri dönüş $value5$value6';
  }

  @override
  String legacyUi9c07a085f8(Object value1, Object value2) {
    return '$value1 / $value2 İşlemler';
  }

  @override
  String legacyUi26b3b5dfb3(Object value1) {
    return '$value1 Geri Dönüş';
  }

  @override
  String legacyUi05563fda41(Object value1, Object value2, Object value3) {
    return 'Sıralama: $value1 • $value2 $value3';
  }

  @override
  String legacyUi26400a7353(Object value1, Object value2) {
    return '$value1 araç$value2 seçilmiş';
  }

  @override
  String legacyUi8f4ab245d3(Object value1, Object value2) {
    return 'Araç Sayısı: $value1 $value2';
  }

  @override
  String get legacyUi493de0b548 => 'Sayılar Geçmiş';

  @override
  String legacyUi78218dbd5f(Object value1, Object value2, Object value3) {
    return '$value1 · $value2 · $value3 gün';
  }

  @override
  String legacyUi13e7357d18(Object value1) {
    return '$value1 Aldığım';
  }

  @override
  String get legacyUi7e72a446c4 => 'Ödeme Filtreleri Gizle';

  @override
  String get legacyUi8f642c1d28 => 'Ödeme Filtreleri Göster';

  @override
  String legacyUi184c3f0cbb(Object value1) {
    return 'İşlemci Kimliği: $value1';
  }

  @override
  String legacyUi281961b9ee(Object value1) {
    return 'Sayısı : $value1';
  }

  @override
  String legacyUib40416c0af(Object value1) {
    return 'Ödeme Türü: $value1';
  }

  @override
  String legacyUia0d65517a6(Object value1) {
    return 'Ödeme Yöntemleri: $value1';
  }

  @override
  String legacyUic2d62e9f71(Object value1) {
    return 'Referans : $value1';
  }

  @override
  String legacyUib0f627962a(Object value1) {
    return 'Kullanıcı : $value1';
  }

  @override
  String legacyUie802a1b0a0(Object value1) {
    return 'REF Kullanıcı: $value1';
  }

  @override
  String legacyUi2751887374(Object value1) {
    return 'İlanları : $value1';
  }

  @override
  String legacyUi250106ee83(Object value1) {
    return 'Bitiş: $value1';
  }

  @override
  String legacyUi5ff8e9357b(Object value1) {
    return 'Kayıtlı Sayısı: $value1';
  }

  @override
  String legacyUi7565bbdff9(Object value1) {
    return 'araç $value1';
  }

  @override
  String legacyUi2b542f8050(Object value1) {
    return 'IMEI: $value1';
  }

  @override
  String legacyUi76e24a00cf(Object value1) {
    return 'Planlama : $value1';
  }

  @override
  String legacyUi972db7d65e(Object value1) {
    return 'Kayıt kodu: $value1';
  }

  @override
  String legacyUif147c11396(Object value1) {
    return 'İletişim Hatası: $value1';
  }

  @override
  String get legacyUic3146cdbec =>
      'Destek konuşması başlatmak için bir bileti oluşturun.';

  @override
  String legacyUi2cbdc50885(Object value1) {
    return '$value1 Bu Yönetici Hesabından Kaldırmak?';
  }

  @override
  String legacyUi073ab8a05c(Object value1, Object value2) {
    return '$value1 yerleştirilmiş - $value2 mevcut';
  }

  @override
  String legacyUidcc59f9fcf(Object value1) {
    return 'Seçim $value1';
  }

  @override
  String get legacyUi7a19b6deae => 'Seçenekler mevcut değil';

  @override
  String get legacyUif28cfb8eb0 => '1 Bilet';

  @override
  String legacyUidf08f563b7(Object value1) {
    return 'Seçmeli dosyalar, $value1\'e kadar';
  }

  @override
  String get legacyUi5f2b4010d1 => '1 Ödeme';

  @override
  String get legacyUi876081608a => 'Yenileme — 1 araç';

  @override
  String legacyUia034f3f5e5(Object value1) {
    return 'Toplam $value1';
  }

  @override
  String legacyUic07d143675(Object value1) {
    return 'Araçlar için yeni bir araç ($value1)';
  }

  @override
  String legacyUiff384c8aa4(Object value1) {
    return '$value1 Bu kullanıcıdan kaldırmak için?';
  }

  @override
  String legacyUicb6d241451(Object value1, Object value2) {
    return '$value1 dosya - $value2 kullanıcı türü';
  }

  @override
  String get legacyUif63f04564a => 'Kullanıcı Tipleri Yükleme';

  @override
  String get legacyUi74b1d89d85 => 'Dosya seçin';

  @override
  String get legacyUi62783d600b => 'Kullanıcı belgelerinde gösterilen';

  @override
  String get legacyUi38fc177e28 => 'Kullanıcıdan gizlenmiş';

  @override
  String legacyUibce346e856(Object value1, Object value2) {
    return '$value1 Kullanıcı$value2';
  }

  @override
  String get legacyUi674b652fca => 'Tarih Değiştirme';

  @override
  String get legacyUi08d0e4f72a => 'Transactions yükleniyor…';

  @override
  String get legacyUib3a56d64d2 =>
      'Bu filtrelere uygun olmayan işlemler mevcuttur.';

  @override
  String get legacyUi049ac820da => 'Çalışmak…';

  @override
  String legacyUie783127bc1(Object value1) {
    return '$value1 katıldı';
  }

  @override
  String legacyUieb587f7802(Object value1) {
    return 'Profil Güncellemesi $value1';
  }

  @override
  String get legacyUi1dfc507715 =>
      'Ülke ve mobil önbellek referansları kullanılamaz. Ayrıca manuel olarak düzenleyebilirsiniz.';

  @override
  String get legacyUia7c1498ab2 =>
      'Profil e-posta bildirimlerine abone oldunuz.';

  @override
  String get legacyUi77653a7db4 =>
      'Profil ve e-posta güncellemelerini almak için abonelik yapın.';

  @override
  String get legacyUid3b8add13e => 'Seçenekler mevcut değil.';

  @override
  String legacyUi08b544b680(Object value1) {
    return 'Sürücü $value1';
  }

  @override
  String legacyUi6c783ae69f(Object value1) {
    return 'Son $value1 uyarıdan 10\'u gösteriliyor';
  }

  @override
  String get legacyUi45ef37a941 => 'Gönderilen mesaj yok.';

  @override
  String get legacyUia2ae39a298 => 'Bilinmeyen Kanal';

  @override
  String get legacyUiceafde86d6 => 'Gönderme';

  @override
  String get legacyUi46cefb25e2 => 'Komut gönder';

  @override
  String legacyUib3d1704245(Object value1) {
    return 'Günlük pencere sayısı: $value1';
  }

  @override
  String legacyUi735f148a9a(Object value1) {
    return 'Tipi : $value1';
  }

  @override
  String legacyUi828a91effc(Object value1, Object value2, Object value3) {
    return '$value1 araçtan $value2 • $value3 seçilmiş';
  }

  @override
  String legacyUia0ebdc2307(Object value1, Object value2, Object value3) {
    return '$value1 görünür • $value2/$value3 yüklü';
  }

  @override
  String legacyUi1d483a1343(Object value1) {
    return '$value1 Bu sub kullanıcıdan kaldırmak için?';
  }

  @override
  String legacyUi02b84d460d(Object value1) {
    return '$value1 Adetli Kullanım';
  }

  @override
  String get legacyUi65ad788d45 => 'Ödeme Kullanılamayan';

  @override
  String get legacyUi7bb4f2808b => 'Kullanıcılar, araçlara erişebilecek';

  @override
  String get legacyUi26b21a0d91 => 'Kullanıcı engelli olan';

  @override
  String legacyUibceb1630f0(Object value1, Object value2) {
    return '$value1 dosya - $value2 belge türü';
  }

  @override
  String get legacyUi107b9056eb => 'Şoför Tipi Kargo';

  @override
  String legacyUifd7e37cf51(Object value1, Object value2) {
    return '$value1 ya da $value2 Sürücüler';
  }

  @override
  String legacyUi14b274c7ae(Object value1, Object value2) {
    return '$value1 araçtan $value2';
  }

  @override
  String legacyUi79a100acf7(Object value1) {
    return '$value1 İndirimli mi?';
  }

  @override
  String legacyUi26875fe2e3(Object value1, Object value2) {
    return '$value1 dosya - $value2 araç türleri';
  }

  @override
  String legacyUi7970bd3e0b(Object value1) {
    return '$value1\'e ulaşamadı';
  }

  @override
  String get legacyUi5eaf2646c3 => 'Araç türler yükleniyor';

  @override
  String get legacyUi6ca60537ae => 'Araç belgelerinde gösterilen';

  @override
  String get legacyUi4e3d045a97 => 'Kullanıcılardan gizlenmiş';

  @override
  String get legacyUid3ce77345e => 'Sensör Tarihi';

  @override
  String legacyUi5aba89cd2f(Object value1) {
    return '$value1 sayılı Kanun';
  }

  @override
  String get legacyUie86a33f16a => 'Tüm GeoFence';

  @override
  String legacyUi5321a316d0(Object value1) {
    return 'kaynak: $value1';
  }

  @override
  String legacyUifabeb88d9c(Object value1) {
    return '$value1 Seçilenler';
  }

  @override
  String legacyUi343ceded71(Object value1) {
    return 'Geofence tarafından yapılan etkinlikler (top $value1)';
  }

  @override
  String legacyUide36170209(Object value1) {
    return 'Sıralama (Top $value1)';
  }

  @override
  String legacyUi019e5212ef(Object value1, Object value2) {
    return '$value1 km/h (Sınırı $value2)';
  }

  @override
  String legacyUicaae0add4a(Object value1, Object value2) {
    return '$value1 günde aktif$value2';
  }

  @override
  String legacyUi7911e1ad0c(Object value1, Object value2) {
    return '$value1 Sonuçlar$value2';
  }

  @override
  String legacyUi15b175bbc9(Object value1) {
    return '$value1 tarafından oluşturulmuştur';
  }

  @override
  String legacyUi92a50db48d(Object value1) {
    return '$value1 Raporlama';
  }

  @override
  String legacyUida6472ea1a(Object value1) {
    return '$value1 araçta da bu durum yaşanıyor.';
  }

  @override
  String get legacyUib0c379b2f8 => 'Bir araç grubu seçin';

  @override
  String get legacyUi23d6943e8b => 'Seçilen araçlar';

  @override
  String legacyUi47b7508acb(Object value1) {
    return 'Çıkarma ($value1)';
  }

  @override
  String legacyUid495bed9d8(Object value1) {
    return 'Tüm Görünürler Seçin ($value1)';
  }

  @override
  String legacyUi096909f019(Object value1, Object value2) {
    return '$value1 araçlar$value2';
  }

  @override
  String legacyUie003b8a491(Object value1) {
    return 'Max $value1 gün bu rapor türü için';
  }

  @override
  String legacyUif386fe6e70(Object value1) {
    return 'Çözümlü ($value1)';
  }

  @override
  String get legacyUi706049c6a9 => 'Sensör Seçin';

  @override
  String legacyUi2841c7f501(Object value1) {
    return '\"$value1\" için hiçbir mesaj bulunamadı';
  }

  @override
  String legacyUi8002c1aa36(Object value1) {
    return '$value1 Kullanım Zamanı';
  }

  @override
  String legacyUieaa190f343(Object value1) {
    return '$value1 Yorum Yapabilirsin';
  }

  @override
  String legacyUidc179fe07f(Object value1) {
    return 'Hız sınırı en az 1.$value1 olmalıdır.';
  }

  @override
  String legacyUi11003e8471(Object value1) {
    return '$value1 Kanalı Gönder';
  }

  @override
  String legacyUidc7454d672(Object value1) {
    return 'Sonraki İçerik$value1';
  }

  @override
  String get legacyUi7968beb979 => 'Kodlama -';

  @override
  String legacyUi0528ad37c9(Object value1, Object value2) {
    return '$value1 - $value2 Yorumlar';
  }

  @override
  String get legacyUiac2a036e38 => 'henüz aktif değil';

  @override
  String legacyUi3a4361ec75(Object value1) {
    return '$value1’ün kalıcı olarak kaldırılması gerekir.';
  }

  @override
  String get legacyUi50a9e13fce => 'Geofence Hakkında Bilinmeyenler';

  @override
  String legacyUi760cb5d683(Object value1, Object value2) {
    return '$value1 Sayılar$value2';
  }

  @override
  String legacyUifa6e784713(Object value1) {
    return 'Çıkartma #$value1';
  }

  @override
  String legacyUi27a25269f5(Object value1) {
    return 'Düzleşme (Fine Adjust) $value1 m';
  }

  @override
  String get legacyUi39706b5a17 => 'Geometrik bir şey yok';

  @override
  String get legacyUi1bf6cb6c45 => 'Geometrik hazırlık';

  @override
  String get legacyUi5d437ca98b => 'Bu olaylar geo-geo için geçerli olacak.';

  @override
  String get legacyUi6d8b4724c6 => 'Geofence durduruldu';

  @override
  String get legacyUi7e9f5c3026 => 'Haritada en az 2 nokta çizin.';

  @override
  String get legacyUi28134edb87 => 'Edit Haritası';

  @override
  String get legacyUi0f873fbc31 => 'Harita üzerinde çizim';

  @override
  String legacyUi48f6c8c8ac(Object value1) {
    return '${value1}m ile';
  }

  @override
  String legacyUicde59da67c(Object value1) {
    return '$value1 dakika';
  }

  @override
  String get legacyUi4bd1e22ea7 => 'Adı Soyulmamış Yol';

  @override
  String legacyUi198f442dfb(Object value1) {
    return 'Vertex $value1 Hakkında';
  }

  @override
  String legacyUibae08b3767(Object value1, Object value2) {
    return 'Sıralaması : $value1 $value2';
  }

  @override
  String get legacyUi93039e609d => 'Set değil';

  @override
  String get legacyUid33a96e366 => 'Haritaya tıklayın';

  @override
  String get legacyUiecd575d434 =>
      'Live haritasında ve yakınlık uyarılarında görünür.';

  @override
  String get legacyUi92a172ce15 => 'Uyarılardan gizlenir; listede kalır.';

  @override
  String get legacyUi8019307fe5 => 'İsimler POI';

  @override
  String get legacyUid14e0c02a9 => 'Live Tracking Kullanılabilir';

  @override
  String legacyUic814ea2b6e(Object value1) {
    return 'Başlangıç Sayısı: $value1';
  }

  @override
  String legacyUic926abedfd(Object value1) {
    return 'Müşteri Hizmetleri Süresi : $value1';
  }

  @override
  String legacyUiae0052da76(Object value1) {
    return 'Sürücüler için: $value1';
  }

  @override
  String legacyUi633ec01c21(Object value1, Object value2) {
    return '$value1 - $value2 gün';
  }

  @override
  String get legacyUicf765512cc => 'Göndermek…';

  @override
  String get legacyUi50756f98a3 => 'Yenileme İsteği';

  @override
  String legacyUid52adacef9(Object value1) {
    return 'İsteğe #$value1';
  }

  @override
  String get legacyUicfeb791a76 => 'İsteğe Geçmiş';

  @override
  String legacyUif0d8958371(Object value1, Object value2, Object value3,
      Object value4, Object value5) {
    return '$value1\n$value2 • $value3 gün\n$value4 $value5\n\nYöneticiniz, hizmet uzatılmadan önce ödemeyi onaylamanız gerekir.';
  }

  @override
  String get legacyUifdb17036d5 => 'OpenVTS Kullanıcı';

  @override
  String legacyUif7e83b3f19(Object value1) {
    return 'Düzeltme için Düzeltme ($value1)';
  }

  @override
  String legacyUi54e519da7f(Object value1) {
    return 'Hatası : $value1';
  }

  @override
  String get legacyUi7eb29d3565 => 'Tarih & Zaman';

  @override
  String get legacyUib1deb07e61 => 'Açık Geofence';

  @override
  String get legacyUi1dce4bf43b => 'Açık POI';

  @override
  String get legacyUi4a0d050737 => 'Açık Yol';

  @override
  String get legacyUib6bd42e4e7 => 'Gelişmelerde';

  @override
  String get legacyUi91edf8aff9 => 'Bir yolculuğa';

  @override
  String get legacyUi20c7c5522f => 'Hazırlık';

  @override
  String get legacyUi0a2b58e839 => 'Görev Yok';

  @override
  String get legacyUi6cf3d41f08 => 'Tüm Trips';

  @override
  String get legacyUif7a616a336 => 'erişim engellenmiş';

  @override
  String get legacyUiac7b5dd3a8 => 'Alıcı kullanılamıyor';

  @override
  String get legacyUi936d2e8552 => 'Araç Sorunu';

  @override
  String get legacyUi51cea59031 => 'Yol Sorunu';

  @override
  String get legacyUia972b55b1a => 'Dispatch için sorunları açıklayın.';

  @override
  String get legacyUie0cdc02f99 => '12 saatlik';

  @override
  String get legacyUif910251f7c => '24 saatlik';

  @override
  String get legacyUi34ce147724 => 'sağdan solya';

  @override
  String get legacyUida502a644e => 'sağ solun';

  @override
  String get legacyUiec45717e13 => 'Detaylar için iletişim adresi.';

  @override
  String get legacyUi8a783eb3d6 => 'Görev kabul edildi.';

  @override
  String get legacyUi00e1e19595 => 'TRIP Başlangıç';

  @override
  String get legacyUi0015b1903d =>
      'Genellikle araç telemetri ile başlar. Bu manuel geri dönüşü sadece seyahatin başlangıcında kullanın.';

  @override
  String get legacyUib20bd98ae2 => 'Yorum Ekle';

  @override
  String get legacyUi42477e82cf => 'Navigasyon açılamıyor.';

  @override
  String get legacyUiea0bd6ff3d => 'Tamamen durdurma';

  @override
  String get legacyUi3d93beaa39 => '5.MB\'e kadar boş olmayan bir dosya seçin.';

  @override
  String get legacyUid2085cce0d => 'Upload için bir dosya seçin.';

  @override
  String get legacyUid0193e6956 => 'Bir belge türünü seçin.';

  @override
  String get legacyUif378218081 => 'En az 2 karakter girin.';

  @override
  String get legacyUi63f72dce85 => 'Seçilen dosya';

  @override
  String get legacyUi1255774559 => 'Bugün görevleri';

  @override
  String get legacyUi3528465759 => 'Trips tamamlandı';

  @override
  String get legacyUi28793a4155 => 'Tamamlanan duraklar';

  @override
  String get legacyUi1683af6ce8 => 'Durdurma bekliyor';

  @override
  String mobilePluralTrips(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yolculuk',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralBlockedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Engellenen $count araç hariç tutuldu.',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralSelectedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count araç seçildi',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralUsers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kullanıcı',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralActiveDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count etkin gün',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralResults(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sonuç',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count araç',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nokta',
    );
    return '$_temp0';
  }

  @override
  String get relativeJustNow => 'Şu an sadece';

  @override
  String relativeMinutesAgo(int count) {
    return '${count}m önce';
  }

  @override
  String relativeHoursAgo(int count) {
    return '$count saat önce';
  }

  @override
  String relativeDaysAgo(int count) {
    return '${count}d Dışarıdan';
  }

  @override
  String get relativeYesterday => 'Dün';

  @override
  String savingChangesForTab(String tab) {
    return '$tab değişiklik yapıldı…';
  }

  @override
  String unsavedChangesForTab(String tab) {
    return '$tab değişiklik yapılmıştır.';
  }

  @override
  String get saving => 'Kaydediliyor…';

  @override
  String validationRequired(String field) {
    return '$field gerekli';
  }

  @override
  String validationAscii(String field) {
    return '$field sadece ASCII karakterleri içermelidir';
  }

  @override
  String validationMinCharacters(String field, int count) {
    return '$field en az $count karakter olmalıdır';
  }

  @override
  String validationMaxCharacters(String field, int count) {
    return '$field $count karakter veya daha az olmalıdır';
  }

  @override
  String validationMinDigits(String field, int count) {
    return '$field en az $count rakamlı olmalıdır';
  }

  @override
  String validationMaxDigits(String field, int count) {
    return '$field $count rakam veya daha az olmalıdır';
  }

  @override
  String validationNumeric(String field) {
    return '$field sayısal olması gerekir';
  }

  @override
  String validationMinimumCharacters(int count) {
    return '$count karakterin en az';
  }

  @override
  String get validationValidEmail => 'Geçerli bir e-posta adresi girin';

  @override
  String get validationValidNumber => 'geçerli bir numarayı girin';

  @override
  String get validationNonnegativeCredits => 'Kredi negatif olamaz';

  @override
  String get validationConfirmPassword => 'Lütfen şifrenizi doğrulayın';

  @override
  String get validationPasswordsMismatch => 'Parolalar eşleşmez';

  @override
  String get validationStandardVin =>
      'VIN\'in 17 alfanumerik karakter olması gerekir (I, O, Q hariç)';

  @override
  String get validationVinAlphanumeric =>
      'VIN sadece harfler ve rakamlar içermelidir.';

  @override
  String get validationThisField => 'Bu alanı';

  @override
  String get validationFieldSimNumber => 'SIM numarası';

  @override
  String get mobileDataBackup => 'Data Backup Hakkında';

  @override
  String get mobileEffectiveRetention => 'Etkili tutuklama';

  @override
  String get mobileAdministratorLimit => 'Yönetici Sınırı';

  @override
  String get mobilePolicySource => 'Politikalar Kaynakları';

  @override
  String mobileUseAdministratorPolicy(String value1) {
    return 'Yönetici politikası kullanma ($value1)';
  }

  @override
  String get mobileRetentionCleanupNotice =>
      'Tarihsel telemetri, saklama süresinden daha eski programlanmış temizlik ile kaldırılır. Daha fazla tutma, silinmiş verileri geri getirmez.';

  @override
  String mobileRetentionLimitError(String value1) {
    return 'Saklama süresi $value1 günden fazla olmamalıdır.';
  }

  @override
  String get mobileRetentionLoadError => 'Data Retention Yükleme Yapamıyorum';

  @override
  String get mobileRetentionSaveError => 'Data Retention\'ı kurtaramıyorum';

  @override
  String get mobileRetentionSaved => 'Data Retention Güncellenmiş';

  @override
  String get mobileRetentionUnsupported =>
      'Sunucu desteklenmeyen bir tutma politikasını geri verdi. Editörlük yetersizliği var.';

  @override
  String get mobileDiscardDetailChanges =>
      'Değişiklikler kaybolacaktır. Devam mı ?';

  @override
  String get mobileLiveTrackingReconnecting => 'Canlı takip yeniden bağlantı…';

  @override
  String get mobileLastConnection => 'Son bağlantı';

  @override
  String get mobileTeamLoadError => 'Takımlar yükleyemiyordu.';

  @override
  String get mobilePermissionsLoadError => 'İzinler yükleme yapılamazdı.';

  @override
  String get mobileActivityLoadError => 'Aktivite yükleyemedi.';

  @override
  String get mobilePermissionsRetryError =>
      'İzinleri yükleme veya kaydetme imkânı yok. Lütfen tekrar deneyin.';

  @override
  String get mobilePermissionMaps => 'Haritalar';

  @override
  String get mobilePermissionLandmarks => 'Landmarks Hakkında';

  @override
  String get mobilePermissionShareTracking => 'Tracking Link ile ilgili';

  @override
  String get mobilePrivacyPolicyLink => 'Gizlilik Politikası';

  @override
  String get mobilePageLinkError =>
      'Bu sayfayı açamıyorum. Lütfen tekrar deneyin.';

  @override
  String get mobileInvalidServerQr =>
      'Bu QR kodu geçerli bir URL sunucusu içermez.';

  @override
  String get mobileServerUrlUpdated => 'URL güncelleme';

  @override
  String get mobileServerUrlSaveFailed =>
      'Bu serveri kurtaramıyorum URL. Tekrar deneyin';

  @override
  String get mobileCameraConfigureManually =>
      'Kameralar kullanılamıyor. URL Server\'ı manuel olarak yapılandırın.';

  @override
  String get mobileScanServerQr => 'Scan Server QR Kodu';

  @override
  String get mobileServerQrInstruction =>
      'Kameranızı tam API URL\'u içeren QR kodu ile yönlendirin.';

  @override
  String get mobileCameraPermissionManual =>
      'Kameralar kullanılamıyor. Kameranın izinlerini kontrol edin veya manuel olarak yapılandırın.';

  @override
  String get mobileCameraUnavailableDevice =>
      'Kamera taraması bu cihazda kullanılamaz.';

  @override
  String get mobileConfigureManually => 'Manuel olarak yapılandırma';

  @override
  String get mobileScanServerQrAction => 'QR Sunucu Kodu';

  @override
  String get mobileTrackingVehicleUnavailable =>
      'Bu araç artık kullanılamaz veya hesabınıza atfedilmemiş.';

  @override
  String get mobileClusterSafetyDescription =>
      'Yakınlarındaki araç grupları. Yoğun görünümler otomatik olarak gruplandırılır, böylece haritayı duyarlı tutar.';

  @override
  String get mobileWaitingForVehicle => 'Araç bekliyor…';

  @override
  String get mobileLicenseTrackingBlocked =>
      'İzleme kullanılamaz: lisans engellenmiş';

  @override
  String get mobileServiceTrackingBlocked =>
      'İzleme kullanılamıyor: Hizmet engellenmiş';

  @override
  String get mobileNoTrackingDevice => 'Takipçi aygıtları yok';

  @override
  String get mobileVehicleTracking => 'Araç İzleme';

  @override
  String get mobileLastGps => 'Sonraki GPS';

  @override
  String get mobileCurrentMonthTransactionsEmpty => 'Bu ay hiçbir işlem yok.';

  @override
  String get mobileViewAllHistory => 'Tüm Tarih Görüntüleri';

  @override
  String get mobileTrackVehicle => 'Araç Trac';

  @override
  String get mobileGpsTimeUnavailable => 'GPS Taksitli Zamanlama';

  @override
  String get mobileWaitingGps => 'GPS yer alan yerler';

  @override
  String get mobileLiveConnectionConnected => 'canlı bağlantı bağlantısı';

  @override
  String get mobilePauseFollowVehicle => 'Araç Arkasında Dinlenme';

  @override
  String get mobileFollowVehicle => 'Aracı takip et';

  @override
  String get mobileVehicleNoLocation =>
      'Bu araç henüz geçerli bir konumda değil.';

  @override
  String get mobileLoadingVehicle => 'Araç yükleme…';

  @override
  String get mobileVehicleLoadRetry => 'Bu aracı yükleyemiyorum. Geri Dönüşüm';

  @override
  String get mobileErrorSessionExpired =>
      'Sizin oturumunuz sona erdi. Lütfen tekrar imza atın.';

  @override
  String get mobileErrorAccessDenied => 'Bu bilgiye erişmenize gerek yok.';

  @override
  String get mobileErrorUnavailable => 'Bu bilgi artık kullanılamaz.';

  @override
  String get mobileErrorTimeout =>
      'İsteğe zaman ayırıldı. Lütfen tekrar deneyin.';

  @override
  String get mobileErrorRateLimit =>
      'Çok fazla talep var. Lütfen bir an bekleyin ve tekrar deneyin.';

  @override
  String get mobileErrorServiceUnavailable =>
      'Bu bilgi geçici olarak kullanılamaz. Lütfen daha sonra tekrar deneyin.';

  @override
  String get mobileErrorConnection =>
      'Bağlanamayan bir bağlantı. İnternet bağlantınızı kontrol edin ve tekrar deneyin.';

  @override
  String get mobileErrorSecureConnection =>
      'Güvenli bir bağlantı kurulamadı. Lütfen daha sonra tekrar deneyin.';

  @override
  String get mobileErrorCancelled =>
      'Talep iptal edildi. Lütfen tekrar deneyin.';

  @override
  String get mobileErrorRequest =>
      'Başvuru tamamlanamıyor. Lütfen tekrar deneyin.';

  @override
  String get mobileErrorTimeZone =>
      'Zaman bölgenizi tespit edemezsiniz. Uygulamayı yeniden başlatın ve tekrar deneyin.';

  @override
  String get adminLogBilling => 'Faturalama';

  @override
  String get adminAddDevice => 'Cihaz ekle';

  @override
  String get mobileBlockedOnPage => 'Blok sayfası';

  @override
  String get mobileExpiringOnPage => 'Sayfa İçinde Kapanış';

  @override
  String get validationAccountNameLetter => 'Adı en az bir harf içermelidir';

  @override
  String get validationAccountNameCharacters => 'Adı Invalid Şekiller içerir';

  @override
  String get validationAccountNameSpaces =>
      'Adı birden fazla arka boşluk içeremez';

  @override
  String get validationAccountUsernameLetter =>
      'Kullanıcı Adı En az bir harf içermelidir';

  @override
  String get validationAccountUsernameCharacters =>
      'Kullanıcı Adı : Invalid Character';

  @override
  String get validationAccountAddressText =>
      'Adresin geçerli olmayan metni içeriyor';

  @override
  String get validationAccountPostal => 'Geçerli bir posta kodu girin';

  @override
  String get mobileCreateDriverError => 'Sürücü yaratmak mümkün değil.';

  @override
  String get mobileCreateSubuserError => 'Sub User oluşturmak mümkün değil.';

  @override
  String get mobileLabelErrorRetry => 'Tekrar dene';

  @override
  String get mobileLabelLoadMore => 'Daha fazla yükle';

  @override
  String get mobileLabelDateEnd => 'Son Tarih';

  @override
  String get mobileLabelValidationScopeRequired =>
      'lütfen seç en az az one araç';

  @override
  String get mobileLabelFilterAlertSeverity => 'Sıkıntı';

  @override
  String get mobileLabelFilterAlertAckAcknowledged => 'Tanıdığım';

  @override
  String get mobileLabelFilterLogsCategory => 'Kategori';

  @override
  String get mobileLabelFilterSensorSensor => 'Sensörün';

  @override
  String get mobileLabelCatalogDetailsTitle => 'Araç bilgileri';

  @override
  String get mobileLabelCatalogOverspeedTitle => 'Hız aşımı';

  @override
  String get mobileLabelCatalogGeofenceTitle => 'Coğrafi çit';

  @override
  String get mobileLabelCatalogSensorTitle => 'Sensörün';

  @override
  String get mobileLabelKpiEngineHours => 'Motor saatleri';

  @override
  String get mobileLabelKpiCritical => 'eleştirel';

  @override
  String get mobileLabelKpiAcknowledged => 'Tanıdığım';

  @override
  String get mobileLabelDetailCopied => 'kopyalanmış';

  @override
  String get mobileLabelDetailCopy => 'kopyala';

  @override
  String get mobileConfigureSensor => 'Sensör Konfigürasyonu';

  @override
  String get mobileCommandType => 'Komut Tipi';

  @override
  String get mobileCommandFields =>
      'Göndermeden önce komut yerleştiricilerini değiştirin';

  @override
  String get backendDiskPool => 'Disk Pool için';

  @override
  String get listenerDiskPool => 'Disk Pool dinleme';

  @override
  String get diskPoolData => 'Disk Pool Bilgileri';

  @override
  String get poolUnavailable => 'Hesaplama kullanılamıyor';

  @override
  String get poolPending => 'İşleme bekleyen tahmin edilen kayıtlar';

  @override
  String get jobVehicleId => 'Araç kimliği';

  @override
  String get jobDistance => 'Mesafe';

  @override
  String get jobMoving => 'Hareket halinde';

  @override
  String get jobTrips => 'Yolculuklar';

  @override
  String get jobStatus => 'Durum';

  @override
  String get jobVehicle => 'Araç';

  @override
  String get jobVelocity => 'Hız';

  @override
  String get jobEngine => 'motorun';

  @override
  String get jobIdle => 'Rölantide';

  @override
  String get jobStopped => 'Durdu';

  @override
  String get jobAlerts => 'Uyarılar';

  @override
  String get jobType => 'Tür';

  @override
  String get jobTop => 'Maksimum Hız';

  @override
  String get jobAverage => 'Ortalama Hız';

  @override
  String get jobStart => 'Başlat';

  @override
  String get jobEnd => 'Sonuç';

  @override
  String get jobLocation => 'Lokasyon';

  @override
  String get jobDriver => 'Sürücü';

  @override
  String get jobTimestamp => 'Tarih ve Zaman';

  @override
  String get jobCreateError => 'Rapor oluşturulamaz hale gelmişti.';

  @override
  String get jobSeeSaved => 'Kurtarılmış Raporları Görüntüle';

  @override
  String get jobSpeedLimit => 'Hız Sınırı';

  @override
  String get jobUnavailable => 'Seçim artık kullanılamaz.';

  @override
  String get mobileAcknowledgement => 'Tanıma';

  @override
  String get fleetAllLabel => 'Tümü';

  @override
  String get fleetTimeline => 'Zamanlama';

  @override
  String get homeVersion => 'Versiyonları';

  @override
  String get jobEmptyPlan => 'Bu dönemde hiçbir görev';

  @override
  String get jobEventTime => 'Olay Zamanı';

  @override
  String get jobLast => 'Son güncellemeler';

  @override
  String get jobGaps => 'Raporlama Çöpleri';

  @override
  String get jobIgnition => 'Kontak';

  @override
  String get jobPacketType => 'Paket Tipi';

  @override
  String get jobNotes => 'Notlar';

  @override
  String get jobLocalTime => 'Yerel cihaz zamanında gösterilen saat';

  @override
  String get jobZone => 'Zaman Bölgesi';

  @override
  String get jobYes => 'Evet';

  @override
  String get jobNo => 'Hayır';

  @override
  String get jobLoadError => 'Rapor yüklemek mümkün değil.';

  @override
  String get mapFloat => 'Açık yüzer haritası';

  @override
  String get mapFloatError =>
      'Haritayı açamıyorum, yüzen haritayı açamam. Android ayarlarında OpenVTS\'ün resim içi izinlerini kontrol edin.';

  @override
  String get cameraLive => 'Canlı video';

  @override
  String get cameraLiveBadge => 'Canlı';

  @override
  String get cameraOffline =>
      'Çevrimiçi Offline. Canlı veya kaydedilen videoyu izlemek için yeniden bağlayın.';

  @override
  String get cameraReplayFailed =>
      'Kayıtları yükleyemiyordum. Bağlantıyı kontrol edin ve tekrar deneyin.';

  @override
  String get cameraMute => 'Sesi kapat';

  @override
  String get cameraUnmute => 'Sesi aç';

  @override
  String get cameraVolume => 'Video ses seviyesi';

  @override
  String get cameraTalk => 'Sürücüyle konuş';

  @override
  String get cameraStopTalk => 'Mikrofonu kapat';

  @override
  String get cameraMicPermission =>
      'Mikrofonun Settings\'te kullanılmasına izin verin, sürücüyle konuşun.';

  @override
  String get cameraTalkFailed => 'Intercom Kullanılamıyor. Mikrofonu kapatın';

  @override
  String get cameraResize => 'Boyutlandırmak için sürükleyin';

  @override
  String get cameraMove => 'Videoyu taşımak için sürükleyin';

  @override
  String get cameraSpeed => 'Oynatma hızı';

  @override
  String get cameraReconnect => 'Yeniden Bağlantı…';

  @override
  String get cameraChannel => 'Kanal';

  @override
  String get cameraAddWindow => 'Kanalı yeni pencerede aç';

  @override
  String get cameraFloat => 'Videoyu resim içinde resim modunda aç';

  @override
  String get cameraFloatError =>
      'Yüzen videoyu açamıyorum. Android ayarlarında OpenVTS\'ün resim içi izinlerini kontrol edin.';

  @override
  String get cameraShowWindow => 'Ön pencereye doğru';

  @override
  String cameraWindowLimit(int count) {
    return 'Aynı anda $count video penceresi açılabilir. Başka bir kanal açmak için pencereyi kapatın.';
  }

  @override
  String get cameraWait => 'Kameraya bağlanmak için…';

  @override
  String get cameraRecordingWait => 'Kayıtlı yük…';

  @override
  String get cameraNoFrames =>
      'Dashcam\'den bir video yok. Bağlantısını kontrol edin ve retry.';

  @override
  String get cameraPaused => 'Video, uygulama arka planda olduğu sürece durdu.';

  @override
  String get cameraFailed =>
      'Canlı video mevcut değil. Kameranızı ve erişiminizi kontrol edin.';

  @override
  String get cameraReplay => 'Video kaydını oynat';

  @override
  String get cameraRange => '24 saat kadar bir geçmiş aralık seçin.';

  @override
  String get cameraNoVideo =>
      'Bu zaman ve kalitede kayıt yok. Başka bir zaman veya kalite deneyin.';

  @override
  String get cameraBusy =>
      'Kameralı veya offline. Diğer canlı veya yeniden oynatma pencerelerini kapatın ve tekrar deneyin.';

  @override
  String get cameraReplayEnd => 'Seçilen Kayıt Sonu';

  @override
  String get cameraPlay => 'Videoyu oynat';

  @override
  String get cameraExpand => 'Tam ekran';

  @override
  String get cameraShrink => 'Tam ekrandan çık';

  @override
  String get cameraQuality => 'Kayıt kalitesi';

  @override
  String get cameraOptimized => 'optimize etmek';

  @override
  String get mapReplayLabel => 'Tekrar oynat';

  @override
  String get mapEventsLabel => 'Olaylar';
}
