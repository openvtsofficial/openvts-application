// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get networkOffline => 'Нет интернет-соединения';

  @override
  String get shareTrackAction => 'Поделиться';

  @override
  String get shareTrackFailure => 'Не могу поделиться этой ссылкой.';

  @override
  String get fleetRunningFor => 'Бегство за';

  @override
  String get fleetStoppedFor => 'остановился для';

  @override
  String get fleetHistoryChooseDay =>
      'Выберите день, чтобы увидеть маршрут, остановки и расписание.';

  @override
  String get fleetHistorySelectDate => 'Выбрать Дата';

  @override
  String get fleetHistoryEmptyDay => 'Никакой истории на сегодняшний день.';

  @override
  String get fleetHistoryRouteSaved => 'Путь спасен';

  @override
  String get fleetHistoryOptions => 'Исторические варианты';

  @override
  String get fleetHistoryFilters => 'Остановить и переускорить';

  @override
  String get fleetHistorySaveRoute => 'Сохранить as Маршрут';

  @override
  String get fleetHistoryExports => 'Полная история экспорта';

  @override
  String get fleetHistoryExportRequestFailed =>
      'Не удалось выполнить экспортный запрос. Попробуйте еще раз';

  @override
  String get fleetHistoryCancelExport => 'Отменить экспорт';

  @override
  String get fleetHistoryDownload => 'Скачать';

  @override
  String get fleetHistoryRows => 'Строки';

  @override
  String get fleetHistorySaveFailed => 'Не смогли спасти дорогу.';

  @override
  String get fleetHistoryExportFailed => 'Невозможно экспортировать историю.';

  @override
  String get fleetHistoryStartPoint => 'Старт точка';

  @override
  String get fleetHistoryEndPoint => 'Конец точки';

  @override
  String get fleetHistoryMinimum => 'Минимальная остановка (мин)';

  @override
  String get fleetHistoryData => 'Дата';

  @override
  String get fleetHistoryProvisional => 'Временный';

  @override
  String get fleetHistoryEstimated => 'Оцениваемый';

  @override
  String get fleetHistoryAverage => 'Avg Скорость';

  @override
  String get fleetHistoryMaximum => 'Max Скорость';

  @override
  String get fleetHistoryDurations => 'Длительность';

  @override
  String get fleetHistoryMinStop => 'Мой остановка';

  @override
  String get fleetVehicleDetails => 'Сведения о машине';

  @override
  String get fleetSpeed => 'Скорость';

  @override
  String get fleetFrom => 'С';

  @override
  String get fleetTo => 'По';

  @override
  String get fleetEventDetails => 'Детали событий';

  @override
  String get jobR01 => 'Автомобильная деятельность и использование';

  @override
  String get jobR02 => 'Отчет Trip';

  @override
  String get jobR03 => 'Отчет Landmark';

  @override
  String get jobR04 => 'Сверхскоростной отчет';

  @override
  String get jobR05 => 'Timeline отчеты';

  @override
  String get jobR06 => 'Отчет сенсоров';

  @override
  String get jobR07 => 'Отчет об предупреждениях';

  @override
  String get jobR08 => 'Лог доклад';

  @override
  String get jobR09 => 'Просмотр и GPS Качество';

  @override
  String get jobR10 => 'Поведение водителя и безопасность';

  @override
  String get jobR11 => 'Отчет о активности пользователя';

  @override
  String get jobR12 => 'Планируемый vs. текущий отчет';

  @override
  String get jobR13 => 'Флот Исполнительный Резюме';

  @override
  String get jobSaved => 'Спасенные отчеты';

  @override
  String get jobAvailable => 'Доступные отчеты';

  @override
  String get jobNoSaved => 'Сохранить доклады пока не удалось';

  @override
  String get jobQueued => 'Чехлы';

  @override
  String get jobRunning => 'генерации';

  @override
  String get jobCancelling => 'Отмена';

  @override
  String get jobCancelled => 'Отменить';

  @override
  String get jobFailed => 'Ошибка';

  @override
  String get jobComplete => 'Завершено';

  @override
  String get jobDaily => 'Ежедневное окно времени';

  @override
  String get jobAdvanced => 'Отчет о настройках';

  @override
  String get jobMine => 'Моя деятельность';

  @override
  String get jobEveryone => 'Все разрешенные пользователи';

  @override
  String get jobPlaces => 'Геофены и места';

  @override
  String get jobRadius => 'POI радиус (м)';

  @override
  String get jobSensor => 'Датчики';

  @override
  String get jobMin => 'Минимальный';

  @override
  String get jobMax => 'Максимально';

  @override
  String get jobGap => 'Отчет о пробелах (мин)';

  @override
  String get jobDelay => 'Задержка (минута в минуту)';

  @override
  String get jobQuiet => 'Нет данных (h)';

  @override
  String get jobJump => 'Положение прыжка (km/h)';

  @override
  String get jobDrift => 'GPS Движение (м)';

  @override
  String get jobReview => 'Проверьте выбор, даты и ограничения.';

  @override
  String get jobNarrow =>
      'Усовершенствуйте свой поиск, чтобы увидеть больше матчей.';

  @override
  String get jobJourney => 'Вид путешествия';

  @override
  String get jobRoute => 'Путешествие';

  @override
  String get jobDelete => 'Удалите этот сохраненный отчет?';

  @override
  String get jobCancel => 'Отменить отчет о поколении?';

  @override
  String get jobCheck =>
      'Проверьте сохранившиеся отчеты, прежде чем создавать их снова.';

  @override
  String get jobFull => 'Полный отчет об экспорте';

  @override
  String get jobResults => 'Результаты';

  @override
  String get jobRecords => 'Рекордсмены';

  @override
  String get jobSpeed => 'Ограничение скорости (km/h)';

  @override
  String get jobDeviceTime => 'Устройство часовой зоны';

  @override
  String get jobPrevious => 'Предыдущая страница';

  @override
  String get jobNext => 'Следующая страница';

  @override
  String get jobActive =>
      'генерировать на фоне. Вы можете вернуться из записанных отчетов.';

  @override
  String get fleetHourUnit => 'h';

  @override
  String get fleetSecondUnit => 's';

  @override
  String get fleetList => 'Список';

  @override
  String get fleetIdle => 'Холостой ход';

  @override
  String get fleetNoData => 'Нет данных';

  @override
  String get fleetSearch => 'Поиск имени или плиты';

  @override
  String get fleetRestricted => 'Ограниченный';

  @override
  String get fleetNotReported => 'Нет обновлений пока';

  @override
  String get fleetSpeedUnit => 'km/h';

  @override
  String get fleetDistanceToday => 'Сегодняшняя дистанция';

  @override
  String get fleetEngineOn => 'Зажигание включено';

  @override
  String get fleetEngineOff => 'Зажигание выключено';

  @override
  String get fleetUpdated => 'Последняя обновленная';

  @override
  String get fleetAllApps => 'Все приложения';

  @override
  String get fleetOpenMap => 'Открытая карта';

  @override
  String get fleetResetFilters => 'Яркие фильтры';

  @override
  String get date => 'Дата';

  @override
  String get time => 'Время';

  @override
  String get direction => 'направление';

  @override
  String get units => 'Единицы измерения';

  @override
  String get appTitle => 'OpenVTS';

  @override
  String get settings => 'Настройки';

  @override
  String get localization => 'Локализация';

  @override
  String get language => 'Язык';

  @override
  String get theme => 'Тема';

  @override
  String get dateFormat => 'Формат даты';

  @override
  String get timeFormat => 'Формат времени';

  @override
  String get timezone => 'Часовой пояс';

  @override
  String get use24Hour => '24 часа';

  @override
  String get save => 'Сохранить';

  @override
  String get cancel => 'Отмена';

  @override
  String get edit => 'Изменить';

  @override
  String get search => 'Поиск';

  @override
  String get delete => 'Удалить';

  @override
  String get reset => 'Сбросить';

  @override
  String get close => 'Закрыть';

  @override
  String get back => 'Назад';

  @override
  String get next => 'Далее';

  @override
  String get prev => 'Предыдущий';

  @override
  String get loading => 'Загрузка…';

  @override
  String get error => 'Ошибка';

  @override
  String get success => 'Успех';

  @override
  String get warning => 'Предупреждение';

  @override
  String get light => 'Светлая';

  @override
  String get dark => 'Тёмная';

  @override
  String get system => 'Системная';

  @override
  String get en => 'Английский';

  @override
  String get hi => 'Индийский';

  @override
  String get ar => 'арабский';

  @override
  String get es => 'испанский';

  @override
  String get fr => 'Французский';

  @override
  String get pt => 'Португальский';

  @override
  String get profile => 'Профиль';

  @override
  String get logout => 'Выйти';

  @override
  String get login => 'Войти';

  @override
  String get register => 'Регистрация';

  @override
  String get administrators => 'Администраторы';

  @override
  String get payments => 'платежи';

  @override
  String get support => 'Поддержка';

  @override
  String get tickets => 'Билеты';

  @override
  String get home => 'Главная';

  @override
  String get dashboard => 'Панель управления';

  @override
  String get keepEditing => 'Продолжайте редактировать';

  @override
  String get discardChanges => 'Отказаться от изменений';

  @override
  String get unsavedChanges => 'Неожиданные изменения';

  @override
  String get refresh => 'Обновить';

  @override
  String get selectLanguage => 'Выберите язык';

  @override
  String get selectTheme => 'Выберите тему';

  @override
  String get selectDateFormat => 'Выберите формат даты';

  @override
  String get selectTimeFormat => 'Выберите формат времени';

  @override
  String get selectTimezone => 'Выберите часовой пояс';

  @override
  String previewDate(String date) {
    return 'Просмотров: $date';
  }

  @override
  String previewTime(String time) {
    return 'Просмотров: $time';
  }

  @override
  String get settingsUpdated => 'Настройки обновлены';

  @override
  String get profileUpdated => 'Профиль обновлено.';

  @override
  String get localizationUpdated => 'Обновление локализационных настроек';

  @override
  String get failedToUpdate =>
      'Не удалось обновить. Пожалуйста, попробуйте еще раз';

  @override
  String get noData => 'Нет доступных данных';

  @override
  String get retry => 'Повторить';

  @override
  String get confirmDiscard => 'Отказаться от неисполненных изменений?';

  @override
  String confirmDiscardMessage(String tab) {
    return '$tab не сохранилось редактирование. Отказ от них потеряет эти изменения.';
  }

  @override
  String get reportsTitle => 'Отчёты';

  @override
  String get reportsSearchHint => 'Поисковые отчеты…';

  @override
  String reportsNoResultsFor(Object query) {
    return 'Нет сообщений для \"$query\"';
  }

  @override
  String get reportsGenerate => 'Генерация отчетов';

  @override
  String get reportsGenerating => 'генерировать…';

  @override
  String get reportsReset => 'Сбросить';

  @override
  String get reportsNoResults => 'Нет результатов для выбранных фильтров.';

  @override
  String get reportsScopeAll => 'Все Транспорт';

  @override
  String get reportsScopeSingle => 'Единородный автомобиль';

  @override
  String get reportsScopeMultiple => 'Многочисленные транспортные средства';

  @override
  String get reportsScopeGroup => 'Группа';

  @override
  String get reportsScopeSelectVehicle => 'Выберите машину';

  @override
  String get reportsScopeSelectVehicles => 'Выбираем транспортные средства';

  @override
  String get reportsScopeSelectGroup => 'Выбор группы';

  @override
  String get reportsScopeSearchHint => 'Поиск по имени, плите или IMEI…';

  @override
  String get reportsScopeDone => 'Готово';

  @override
  String reportsScopeNVehiclesSelected(Object count) {
    return '$count авто выбранные';
  }

  @override
  String get reportsDateFrom => 'Запустить';

  @override
  String get reportsDateTo => 'конец';

  @override
  String get adminRole => 'Админ';

  @override
  String get users => 'Пользователи';

  @override
  String get vehicles => 'Транспорт';

  @override
  String get drivers => 'Водители';

  @override
  String get team => 'Команда';

  @override
  String get inventory => 'Инвентарь';

  @override
  String get map => 'Карта';

  @override
  String get transactions => 'транзакций';

  @override
  String get calendar => 'Календарь';

  @override
  String get logs => 'Журналы';

  @override
  String get plans => 'Планы';

  @override
  String get roles => 'Роли';

  @override
  String get smtp => 'SMTP';

  @override
  String get settingsDescription =>
      'Управление профилем, локализацией и SMTP настройками.';

  @override
  String get localizationDescription =>
      'Язык, дата/время, единицы и фокус карты по умолчанию.';

  @override
  String get whiteLabel => 'Белая маркировка';

  @override
  String get saveChanges => 'Сохранить изменения';

  @override
  String get textDirection => 'Направление текста';

  @override
  String get languageAndDirection => 'Язык и направление';

  @override
  String get languageAndDirectionSubtitle =>
      'Язык интерфейса и направление текста.';

  @override
  String get dateAndTime => 'Дата & Время';

  @override
  String get dateAndTimeSubtitle =>
      'Формат даты, стиль времени и часовой пояс.';

  @override
  String get unitsAndTheme => 'Единица & Тема';

  @override
  String get unitsAndThemeSubtitle =>
      'Удаленные единицы и внешний вид приложения.';

  @override
  String get defaultMapFocus => 'По умолчанию карта фокусировки';

  @override
  String get defaultMapFocusSubtitle => 'Начальный центр карты и уровень зума.';

  @override
  String get couldNotLoadLocalization => 'Не удалось установить локализацию.';

  @override
  String get localizationSaved => 'Локализация спасена';

  @override
  String get quickPresets => 'Быстрые предсказания';

  @override
  String get settingsHeaderSubtitle =>
      'Профиль, бренд, почта, локализация и предпочтения платформы.';

  @override
  String get localizationPreview => 'Локализация Preview';

  @override
  String get latitude => 'Широта';

  @override
  String get longitude => 'Долгота';

  @override
  String get mapZoom => 'Карта Zoom';

  @override
  String get mapCenter => 'Центр карты';

  @override
  String get kilometers => 'километров';

  @override
  String get miles => 'Мили';

  @override
  String get latitudeRequired => 'Необходима широта';

  @override
  String get validLatitude => 'Введите валидную широту.';

  @override
  String get latitudeRange => 'Широта должно быть между -90 и 90.';

  @override
  String get longitudeRequired => 'Необходима длинность';

  @override
  String get validLongitude => 'Введите действительную длину.';

  @override
  String get longitudeRange => 'Долгота должно быть между -180 и 180.';

  @override
  String get mapZoomRequired => 'Для этого нужен мап-зоум.';

  @override
  String get validMapZoom => 'Введите действующий уровень зума.';

  @override
  String get mapZoomRange => 'Мапа должна быть увеличена между 1 и 22.';

  @override
  String get unsupportedLanguageFallback =>
      'Сохраненный язык не доступен в приложении. Выберите поддерживаемый язык; английский используется в настоящее время.';

  @override
  String homeWorkspace(Object role) {
    return '$role рабочих места';
  }

  @override
  String get homeAccessUnavailable =>
      'Доступ к рабочему пространству не мог быть обновлен. Погрузитесь в ретри.';

  @override
  String get homeCopyright => '© 2026 Open VTS Все права защищены.';

  @override
  String get lightMode => 'Светлая мода';

  @override
  String get darkMode => 'Темная мода';

  @override
  String get landmarksStudio => 'Студия Landmarks';

  @override
  String get trackLinks => 'Трасса левая';

  @override
  String get messages => 'Послания';

  @override
  String get accounts => 'счетов';

  @override
  String get notifications => 'Уведомления';

  @override
  String get operations => 'Операции';

  @override
  String get server => 'Сервер';

  @override
  String get trips => 'Поездки';

  @override
  String get documents => 'Документы';

  @override
  String get userRole => 'пользователь';

  @override
  String get subuserRole => 'Подпользователь';

  @override
  String get driverRole => 'Водитель';

  @override
  String get superadminRole => 'Суперадмин';

  @override
  String get demoReadOnly => 'Демо • Read-only';

  @override
  String get security => 'Безопасность';

  @override
  String get routeBuilderCreate => 'Создать Маршрут';

  @override
  String get routeBuilderEdit => 'Изменить Маршрут';

  @override
  String get routeBuilderName => 'Маршрут Имя';

  @override
  String get routeBuilderNameHint => 'Например, утренние доставки';

  @override
  String get routeBuilderNameError =>
      'Введите название маршрута, содержащее не менее двух символов.';

  @override
  String get routeBuilderStops => 'остановки';

  @override
  String get routeBuilderAddStop => 'Добавить Stop';

  @override
  String get routeBuilderEditStop => 'Эдит СТОП';

  @override
  String get routeBuilderStopName => 'Остановить название';

  @override
  String get routeBuilderStopNameError => 'Введите имя от 1 до 160 символов.';

  @override
  String get routeBuilderAddress => 'Адрес (optional)';

  @override
  String get routeBuilderCoordinates => 'Координаты';

  @override
  String get routeBuilderLatitude => 'Широта';

  @override
  String get routeBuilderLongitude => 'Долгота';

  @override
  String get routeBuilderCoordinateError =>
      'Введите действительную широту (−90 до 90) и длину (−180 до 180).';

  @override
  String get routeBuilderMap => 'Выберите карту';

  @override
  String get routeBuilderMapHint =>
      'Нажмите на карту, чтобы выбрать место остановки.';

  @override
  String get routeBuilderUseLocation => 'Используйте местоположение';

  @override
  String get routeBuilderPoi => 'Точка интереса';

  @override
  String get routeBuilderGeofence => 'Геозона';

  @override
  String get routeBuilderLandmarkSearch => 'Поиск сохранившихся знаков';

  @override
  String get routeBuilderNoLandmarks =>
      'Не совпадает с достопримечательностями с действительными координатами.';

  @override
  String get routeBuilderLandmarkError =>
      'Не удалось загрузить сохраненные метки. Пожалуйста, попробуйте еще раз';

  @override
  String get routeBuilderStopLimit =>
      'Один маршрут может содержать до 100 остановок, включая остановку на обратном пути.';

  @override
  String get routeBuilderMinimumStops =>
      'Добавьте как минимум 2 отдельных остановки.';

  @override
  String get routeBuilderRoundTrip => 'Вернуться к началу';

  @override
  String get routeBuilderRoundTripHint =>
      'Добавьте исходную точку в качестве конечной цели.';

  @override
  String get routeBuilderOptimize => 'Оптимизировать порядок';

  @override
  String get routeBuilderOptimizeHint =>
      'Reorders останавливается с использованием географического расстояния, сохраняя ваше начало и место назначения. Расстояние между дорогами рассчитывается отдельно.';

  @override
  String get routeBuilderRoadPath => 'Предыдущая статьяПредпочтение дороге';

  @override
  String get routeBuilderRouting => 'Расчет маршрута движения…';

  @override
  String get routeBuilderRoutingError =>
      'Доступного маршрута нет. Проверьте места остановки или ваше соединение, а затем попробуйте снова.';

  @override
  String get routeBuilderReady => 'Дорога готова к вождению';

  @override
  String get routeBuilderChanged =>
      'Стоп изменился. Предскажите новый маршрут перед экономией.';

  @override
  String get routeBuilderSaveError =>
      'Не смогли спасти дорогу. Пожалуйста, попробуйте еще раз';

  @override
  String get routeBuilderAccessDenied =>
      'У вас нет разрешения на создание или редактирование маршрутов.';

  @override
  String get routeBuilderOrigin => 'Запустить';

  @override
  String get routeBuilderDestination => 'Дестинация';

  @override
  String get routeBuilderWaypoint => 'Остановить';

  @override
  String get routeBuilderShapePoint => 'Форма маршрута';

  @override
  String get routeBuilderMoveUp => 'Переезжайте раньше';

  @override
  String get routeBuilderMoveDown => 'Переместиться позже';

  @override
  String get routeBuilderRemove => 'Снять остановку';

  @override
  String get routeBuilderNoStops =>
      'Добавьте свою точку начала и место назначения, а затем любые остановки по пути.';

  @override
  String get routeBuilderSavedGeometry => 'Спасенный маршрут';

  @override
  String get routeBuilderEditingLoadError =>
      'Не смогли заполнить весь маршрут. Вернитесь и попробуйте еще раз.';

  @override
  String get routeBuilderDiscardTitle => 'Изменить маршрут отмены?';

  @override
  String get routeBuilderDiscardMessage =>
      'Ваши не сохранившиеся изменения маршрута будут потеряны.';

  @override
  String get routeBuilderDiscard => 'Отказаться';

  @override
  String get routeBuilderKeepEditing => 'Продолжайте редактировать';

  @override
  String get routeBuilderClose => 'Закрыть';

  @override
  String get routeBuilderRetry => 'Попробуйте еще раз';

  @override
  String get routeBuilderMapAttribution =>
      '© OpenStreetMap contributors · Рутировка: OSRM';

  @override
  String get routeBuilderRouteDetails => 'Подробности маршрута';

  @override
  String get routeBuilderMinutes => 'Мин';

  @override
  String get routeBuilderDistanceUnit => 'km';

  @override
  String get routeBuilderChooseSource => 'Добавьте остановку от';

  @override
  String get routeBuilderLandmarksPermission =>
      'Для сохранения достопримечательностей требуется разрешение Landmarks.';

  @override
  String get routeBuilderShapeHint =>
      'Форма точек направляет дорогу. Они не являются остановками доставки. Оптимизация удаляет формы точек.';

  @override
  String get routeBuilderGeofenceHint =>
      'Используйте центр геофизики. Убедитесь, что он доступен по дороге.';

  @override
  String selectField(Object field) {
    return 'Выбор $field';
  }

  @override
  String searchField(Object field) {
    return 'Поиск $field';
  }

  @override
  String noMatchingField(Object field) {
    return 'Не подходит $field';
  }

  @override
  String fieldRequired(Object field) {
    return '$field обязательно';
  }

  @override
  String get clearSelection => 'Очистить';

  @override
  String get clearSearch => 'Очистить Поиск';

  @override
  String get noResults => 'Нет результатов';

  @override
  String get select => 'Выбрать';

  @override
  String get unableToLoad => 'Невозможно загрузить';

  @override
  String get mobileApiToken => 'API Токена';

  @override
  String get mobileTokenOnce =>
      'Этот токен показан только один раз. Хранить его безопасно. Любой, кто имеет его, может получить доступ к выбранным API разрешениям.';

  @override
  String get mobileSaveRecovery => 'Сохраните свои коды восстановления';

  @override
  String get mobileRecoveryHelp =>
      'Каждый код работает один раз, если вы потеряете свой аутентификатор. Они заменяют предыдущие коды восстановления. Держите их в безопасном месте.';

  @override
  String get mobileCopiedSecurely => 'Копировать. Храните это безопасно.';

  @override
  String get mobileSavedSecurely => 'Я спас это безопасно';

  @override
  String get mobileDone => 'Готово';

  @override
  String get mobileRevokeTokenQuestion => 'API Токены отменить?';

  @override
  String mobileTokenStops(Object name) {
    return '$name немедленно прекратит работу.';
  }

  @override
  String get mobileRevoke => 'Отзыв';

  @override
  String get mobileMfa => 'Многофакторная аутентификация';

  @override
  String get mobileMfaOn => 'MFA Всё';

  @override
  String get mobileMfaOff => 'MFA Отключен';

  @override
  String get mobileMfaHelp =>
      'Защитите вход с помощью приложения Authenticator.';

  @override
  String get mobileSecuritySessions =>
      'Изменения безопасности выключают другие сессии и аннулируют существующие API токена.';

  @override
  String mobileAddedDate(Object date) {
    return 'Добавить $date';
  }

  @override
  String get mobileRemoveAuthenticator => 'Удаление аутентификатора';

  @override
  String get mobileAddAuthenticator => 'Добавить аутентификатор';

  @override
  String get mobileSetupMfa => 'Построить MFA';

  @override
  String mobileRecoveryRemaining(Object count) {
    return '$count неиспользованных кода восстановления';
  }

  @override
  String get mobileReplaceRecovery => 'Замена кодов восстановления';

  @override
  String get mobileTurnOffMfa => 'Отключить MFA';

  @override
  String get mobileApiAccess => 'API Доступ';

  @override
  String get mobileApiHelp =>
      'Создайте аккредитации для интеграций с разрешениями вашей учетной записи.';

  @override
  String get mobileReadWrite => 'Читать и писать';

  @override
  String get mobileReadOnly => 'Читать только';

  @override
  String get mobileExpires => 'выпадает';

  @override
  String get mobileInactive => 'Неактивно';

  @override
  String get mobileRevokeToken => 'Отменить токен';

  @override
  String get mobileCreateToken => 'Создать API токена';

  @override
  String get mobileDeleteAccount => 'Удалить счет';

  @override
  String get mobileDeleteWorkspaceHelp =>
      'Удалите свою учетную запись и доступ к ее рабочему пространству, включая субпользователей. Все сеансы заканчиваются. Это действие не может быть отключено в приложении.';

  @override
  String get mobileDeleteSelfHelp =>
      'Удалите свою учетную запись и прекратите ее сеансы. Это действие не может быть отключено в приложении.';

  @override
  String get mobileDeleteMyAccount => 'Удалить мой аккаунт';

  @override
  String get mobilePasswordOnly =>
      'Будущим пользователям понадобится только ваш пароль.';

  @override
  String get mobileRecoveryReplaced =>
      'Ваши предыдущие коды восстановления перестанут работать.';

  @override
  String get mobileTokenName => 'Токенное имя';

  @override
  String get mobileAuthenticatorName => 'Имя аутентифицирующего';

  @override
  String get mobileEnterName => 'Введите имя';

  @override
  String get mobileAccess => 'Доступ';

  @override
  String get mobileExpiresAfter => 'Выпадает после';

  @override
  String mobileDays(Object count) {
    return '$count дня';
  }

  @override
  String get mobileCurrentPassword => 'Текущий пароль';

  @override
  String get mobileEnterPassword => 'Введите свой пароль.';

  @override
  String get mobileAuthenticatorOrRecovery =>
      'Аутентификатор или код восстановления';

  @override
  String get mobileEnterVerification => 'Введите свой код проверки.';

  @override
  String get mobileDeleteConfirmation =>
      'Я понимаю, что мой аккаунт и доступ к рабочему пространству будут удалены.';

  @override
  String get mobileContinue => 'Продолжить';

  @override
  String get mobileSixDigits => 'Введите все 6 цифр.';

  @override
  String get mobileConnectAuthenticator => 'Подключите свой аутентификатор';

  @override
  String get mobileScanQrHelp =>
      'Отсканируйте QR-код на другом устройстве или скопируйте ключ настройки в приложение-аутентификатор. На настройку отводится 10 минут.';

  @override
  String get mobileCopySetup => 'Копировать ключ Setup Key';

  @override
  String get mobileNewAuthenticatorCode => 'Новый аутентификационный код';

  @override
  String get mobileVerifying => 'Проверяем…';

  @override
  String get mobileConfirm => 'Подтвердить';

  @override
  String get mobileVerifySignIn => 'Подтвердите вход';

  @override
  String get mobileUnusedRecovery =>
      'Введите один из ваших неиспользованных кодов восстановления.';

  @override
  String get mobileAuthenticatorInstructions =>
      'Введите шестизначный код из вашего приложения аутентификатора.';

  @override
  String get mobileRecoveryCode => 'Код восстановления';

  @override
  String get mobileAuthenticatorCode => 'Код из приложения-аутентификатора';

  @override
  String get mobileCompleteRecovery => 'Введите полный код восстановления.';

  @override
  String get mobileVerifyAndSignIn => 'Подтвердить и войти';

  @override
  String get mobileUseAuthenticator => 'Используйте аутентификационный код';

  @override
  String get mobileUseRecovery => 'Использовать код восстановления';

  @override
  String get mobileBackSignIn => 'Вернуться ко входу';

  @override
  String get mobileName => 'Имя';

  @override
  String get mobileCallingCode => 'Код страны Вызов';

  @override
  String get mobileMobileNumber => 'Мобильный номер';

  @override
  String get mobileAddress => 'Адрес';

  @override
  String get mobileCountry => 'Страна';

  @override
  String get mobileState => 'Государство / Провинция';

  @override
  String get mobileCity => 'Город';

  @override
  String get mobilePostcode => 'Почтовый код';

  @override
  String get mobileChangePassword => 'Изменить пароль';

  @override
  String get mobileRequired => 'Это поле необходимо.';

  @override
  String get mobileValidEmail =>
      'Введите действительный английский адрес электронной почты.';

  @override
  String get mobilePasswordSessions =>
      'Изменение пароля выключит вас из всех сессий.';

  @override
  String get mobileNewPassword => 'Новый пароль';

  @override
  String get mobilePasswordCharacters => 'Используйте 6-72 английских символа.';

  @override
  String get mobileDifferentPassword => 'Выберите другой пароль.';

  @override
  String get mobileConfirmPassword => 'Подтвердить Новый пароль';

  @override
  String get mobilePasswordMismatch => 'Пароли не совпадают.';

  @override
  String get mobileChangesSaved => 'Изменения спасают';

  @override
  String get mobileLanguageCodeHelp => 'Введите код языка, например en или hi.';

  @override
  String get mobileReload => 'перезагрузить';

  @override
  String get mobileEnterYourName => 'Введите свое имя.';

  @override
  String get mobileEnterCallingCode => 'Введите код звонка.';

  @override
  String get mobileValidMobile =>
      'Введите действительный номер мобильного телефона.';

  @override
  String get mobileSaveProfile => 'Сохранить профиль';

  @override
  String get mobileDisplayPreferences => 'Показать предпочтения';

  @override
  String get mobileDateFormat => 'Формат даты';

  @override
  String get mobileTimeFormat => 'Формат времени';

  @override
  String get mobileDistanceUnit => 'Единица расстояния';

  @override
  String get mobileTextDirection => 'Направление текста';

  @override
  String get mobileTimeOffset => 'Оффсет часовой зоны';

  @override
  String get mobileLanguageCode => 'Языковой код';

  @override
  String get mobileSavePreferences => 'Сохраните предпочтения';

  @override
  String get mobileProofAccountChanged =>
      'Доступ к учетной записи изменился. Восстановите этот тест на поездку.';

  @override
  String get mobileActivity => 'Активность';

  @override
  String get mobileAllStatuses => 'Все статусы';

  @override
  String get mobileApproximateRoute =>
      'Приблизительная последовательность остановок • номерированные остановки';

  @override
  String get mobileAttention => 'Внимание';

  @override
  String get mobileChooseRoute => 'Выберите маршрут';

  @override
  String get mobileValidSchedule => 'Выберите подходящий график.';

  @override
  String get mobileValidStartTime => 'Выберите подходящее время начала.';

  @override
  String get mobileChooseVehicle => 'Выберите автомобиль';

  @override
  String get mobileChooseVehicleRoute => 'Выберите автомобиль и маршрут.';

  @override
  String get mobileChooseEligibleVehicle => 'Выберите подходящий автомобиль';

  @override
  String get mobileEndDateAfterStart =>
      'Выберите дату окончания на или после даты начала.';

  @override
  String get mobileChooseWeekday => 'Выберите хотя бы один день недели.';

  @override
  String get mobileChooseDate => 'Выберите дату';

  @override
  String get mobileChooseDateRange => 'Выберите даты диапазона';

  @override
  String get mobileChooseDay => 'Выберите день';

  @override
  String get mobileMultiDayHelp =>
      'Выберите дату начала и окончания и время для многодневной поездки.';

  @override
  String get mobileFutureDate => 'Выберите сегодня или позднее.';

  @override
  String get mobileCompleted => 'Завершено';

  @override
  String get mobileCompletionAfterStart =>
      'Завершение должно быть после начала.';

  @override
  String get mobileCreateRouteFirst =>
      'Создайте маршрут для начала планирования.';

  @override
  String get mobileCreateSchedule => 'Создать график';

  @override
  String get mobileCreateTrip => 'Создать Trip';

  @override
  String get mobileDeleteSchedule => 'Сделать расписание';

  @override
  String get mobileDiscardChanges => 'Отказаться от изменений';

  @override
  String get mobileDiscardTrip => 'Изменения в маршруте?';

  @override
  String get mobileEditRecurring => 'Edit Регулярный график';

  @override
  String get mobileEditSchedule => 'Эдит график';

  @override
  String get mobileEndDate => 'Конец даты';

  @override
  String get mobileEndSchedule => 'Конец расписания';

  @override
  String get mobileEndTime => 'End Время';

  @override
  String get mobileEndTimeAfterStart =>
      'Время окончания должно быть позднее времени начала.';

  @override
  String get mobileEndsOptional => 'Завершится (по выбору)';

  @override
  String get mobileTripTitleLength => 'Введите название от 2 до 120 символов.';

  @override
  String get mobileAtLeastTwo => 'Введите как минимум 2 символа';

  @override
  String get mobileAtLeastThree => 'Введите не менее 3 символов';

  @override
  String get mobileExpandRoute => 'Расширить маршрут карты';

  @override
  String get mobileFitRoute => 'Правильный маршрут';

  @override
  String get mobileNoGpsPlanning =>
      'GPS не связаны. Путешествие может быть запланировано, но прямой отслеживание будет недоступным.';

  @override
  String get mobileKeepEditing => 'Продолжайте редактировать';

  @override
  String get mobileKeepSchedule => 'Сохраняйте график';

  @override
  String get mobileLastKnownPosition =>
      'Последняя известная позиция автомобиля';

  @override
  String get mobileLatestStart => 'Последнее время старта';

  @override
  String get mobileNextMonth => 'Следующий месяц';

  @override
  String get mobileNoEligible =>
      'Нет доступных приемлемых транспортных средств.';

  @override
  String get mobileNoEligibleHelp =>
      'Нет доступных приемлемых транспортных средств. Присвоить активного водителя к активному автомобилю перед планированием.';

  @override
  String get mobileNoRecordsView => 'Нет записей для этого взгляда.';

  @override
  String get mobileNoRouteGps =>
      'Нет маршрута или GPS координат доступны для этой поездки.';

  @override
  String get mobileStopsWithoutGeometry =>
      'Число остановок • геометрия маршрута недоступна';

  @override
  String get mobilePause => 'Пауза';

  @override
  String get mobilePlanTrip => 'План Trip';

  @override
  String get mobilePlannedNumbered => 'План маршрута • Число остановок';

  @override
  String get mobilePreviousMonth => 'Предыдущий месяц';

  @override
  String get mobileReasonRemark => 'Причина / комментарий';

  @override
  String get mobileRecurring => 'Повторный';

  @override
  String get mobileRecurringSchedule => 'Повторяющийся график';

  @override
  String get mobileRecurringActions => 'Повторяющиеся графики действий';

  @override
  String get mobileRefreshPlanning => 'Рефрейд варианты планирования';

  @override
  String get mobileRefreshSchedule =>
      'Обновите этот график перед его редактированием.';

  @override
  String get mobileRemarkOptional => 'Замечание (оборудование для опциона)';

  @override
  String get mobileRemoveEndDate => 'Удалить конечную дату';

  @override
  String get mobileRepeatOn => 'Повторять';

  @override
  String get mobileResume => 'Резюме';

  @override
  String get mobileRoute => 'Маршрут';

  @override
  String get mobileRunning => 'В движении';

  @override
  String get mobileSaveShareProof => 'Save or share доказательство';

  @override
  String get mobileSaveSchedule => 'Спасти график';

  @override
  String get mobileSchedule => 'График';

  @override
  String get mobileScheduleSaved => 'Расписание спасено';

  @override
  String get mobileSearchRoutes => 'Поиск маршрутов';

  @override
  String get mobileSearchVehicleDriver =>
      'Поиск автомобиля, платы или водителя';

  @override
  String get mobileSkipDates => 'Скип даты (опционально)';

  @override
  String get mobileSkipDatesRange =>
      'Скидки дат должны находиться в пределах диапазона расписания.';

  @override
  String get mobileStartTime => 'Запустить Время';

  @override
  String get mobileStarts => 'старта';

  @override
  String get mobileStatus => 'Статус';

  @override
  String get mobileSubmittedProofs => 'Представленные доказательства';

  @override
  String get mobileAnyTimeDay =>
      'Водитель может начать движение в любое время выбранного дня.';

  @override
  String get mobileStartWindowHelp =>
      'Водитель может начать движение в этом окне времени. Конец окна не является временем завершения поездки.';

  @override
  String get mobileRequestFailed =>
      'Заявление не удалось завершить. Пожалуйста, освежитесь и попробуйте еще раз.';

  @override
  String get mobileRouteUnavailable =>
      'Сохраненный маршрут недоступен для планирования. Освежите маршруты и попробуйте еще раз.';

  @override
  String get mobileAccountTimeHelp =>
      'Путешествие начинается в определенное время в часовой зоне счета.';

  @override
  String get mobilePdfPreviewFailed =>
      'PDF не может быть предусмотрено. Используйте Save или Share, чтобы открыть его в другом приложении.';

  @override
  String get mobileImagePreviewFailed =>
      'Это изображение не могло быть заранее просмотрено. Используйте Save или Share, чтобы открыть его в другом приложении.';

  @override
  String get mobileToday => 'Сегодня';

  @override
  String get mobileTripCreated => 'ТРИП создается';

  @override
  String get mobileTripDetails => 'Подробности Trip';

  @override
  String get mobileTripRoute => 'Трип маршрут';

  @override
  String get mobileTripTitle => 'ТРИП НАЗВАНИЕ';

  @override
  String get mobileProofShareFailed =>
      'Не могу поделиться этим доказательством. Пожалуйста, попробуйте еще раз';

  @override
  String get mobileUnavailableVehicles => 'Недоступные транспортные средства';

  @override
  String get mobileMaxSkipDates => 'Используйте до 100 скайп-датов';

  @override
  String get mobileRemarkLength =>
      'Для комментария используйте максимум 600 символов.';

  @override
  String get mobileValidDates =>
      'Используйте действительные даты в формате YYY-MM-DD';

  @override
  String get mobileVehicleGpsPosition => 'Автомобиль GPS место';

  @override
  String get mobileVehicleDriver => 'Автомобиль и водитель';

  @override
  String get mobileVehicleRoute => 'Автомобиль и маршрут';

  @override
  String get mobileViewTrip => 'Посмотреть Trip';

  @override
  String get mobileDatesPerLine => 'YYYY-MM-DD, одна дата на линию';

  @override
  String get mobileDiscardPlanningHelp =>
      'Ваши не сохранившиеся изменения планирования будут потеряны. Спасенные маршруты останутся доступными.';

  @override
  String mobileTimesTimezone(Object timezone) {
    return 'Время использования $timezone.';
  }

  @override
  String mobileStopsCount(Object count) {
    return '$count остановки';
  }

  @override
  String mobileTripsCount(Object count) {
    return '$count Трипс';
  }

  @override
  String mobileLoadMoreCount(Object loaded, Object total) {
    return 'Загрузить больше ($loaded из $total)';
  }

  @override
  String mobileScheduledDate(Object date) {
    return 'Продолжительность: $date';
  }

  @override
  String mobileEndsDate(Object date) {
    return 'Завершилось: $date';
  }

  @override
  String mobileNextDate(Object date) {
    return 'Следующая: $date';
  }

  @override
  String mobileGpsStatus(Object status) {
    return 'Автомобиль GPS: $status';
  }

  @override
  String mobileLastPosition(Object date) {
    return 'Последнее место: $date';
  }

  @override
  String mobileActualDistance(Object distance) {
    return 'Действительное расстояние: $distance км';
  }

  @override
  String mobileTripScore(Object value) {
    return 'Показатель трассы: $value';
  }

  @override
  String mobileStopsProgress(Object completed, Object total) {
    return '$completed/$total остановки';
  }

  @override
  String mobileScheduleAction(Object action) {
    return '$action Продолжительность работы.';
  }

  @override
  String get dateRangeSelect => 'Выбрать Диапазон дат';

  @override
  String get dateRangeChoose => 'Выберите диапазон дат';

  @override
  String get dateTimeRangeChoose => 'Выберите Дата & Время';

  @override
  String get dateRangeFrom => 'С';

  @override
  String get dateRangeTo => 'По';

  @override
  String get dateRangeSelected => 'Выбранный диапазон';

  @override
  String get dateRangeStartTime => 'Запустить Время';

  @override
  String get dateRangeEndTime => 'End Время';

  @override
  String get dateRangeSelectStartTime => 'Выберите время начала';

  @override
  String get dateRangeSelectEndTime => 'Выберите время окончания';

  @override
  String get dateRangeInvalidTime =>
      'Время окончания должно быть после времени начала.';

  @override
  String get dateRangeCustom => 'Коуди';

  @override
  String get dateRangeLastHour => 'Последний час';

  @override
  String get dateRangeLast3Hours => 'Последние 3 часа';

  @override
  String get dateRangeLast6Hours => 'Последние 6 часов';

  @override
  String get dateRangeLast12Hours => 'Последние 12 часов';

  @override
  String get dateRangeLast24Hours => 'Последние 24 часа';

  @override
  String get dateRangeToday => 'Сегодня';

  @override
  String get dateRangeYesterday => 'Вчера';

  @override
  String get dateRangeThisWeek => 'На этой неделе';

  @override
  String get dateRangeLastWeek => 'Прошедшая неделя';

  @override
  String get dateRangeLast7Days => 'Последние 7 дней';

  @override
  String get dateRangeLast30Days => 'Последние 30 дней';

  @override
  String get apply => 'Применить';

  @override
  String get calendarToday => 'Сегодня';

  @override
  String get calendarPreviousMonth => 'Предыдущий месяц';

  @override
  String get calendarNextMonth => 'Следующий месяц';

  @override
  String get calendarExpiry => 'выживает';

  @override
  String get legacyUi869d62ddcd => ' Для того чтобы включить кнопку.';

  @override
  String get legacyUi7f4f41c8c3 => '#RRGGBB';

  @override
  String get legacyUi9515360684 => '+ Добавить новое устройство';

  @override
  String get legacyUi6116c134de => '+ Создание нового плана';

  @override
  String get legacyUic10e9a1c41 => '+ Создать нового пользователя';

  @override
  String get legacyUi5e9a7040e4 => '2 Цифры';

  @override
  String get legacyUia0483eec37 => '3 Цифры';

  @override
  String get legacyUi3994dbd48e => '6–35 персонажей';

  @override
  String get legacyUi250e268e83 => '7 - 15 цифр';

  @override
  String get legacyUie69a9a5ee9 => '7 дней использования';

  @override
  String get legacyUib8cee60c75 =>
      'Подпользователь может использовать только функции и отчеты, доступные для вашей учетной записи. Настройки и безопасность учетной записи остаются доступными.';

  @override
  String get legacyUif0ee13e963 => 'Ограниченный доступ';

  @override
  String get legacyUi6e702cb4e0 => 'Счетный статус';

  @override
  String get legacyUi6d6eba9279 => 'Счет доступа';

  @override
  String get legacyUi82cf8a5fc7 => 'Настройки счета';

  @override
  String get legacyUi9beb96dac8 => 'признания';

  @override
  String get legacyUibf539b1d10 => 'Acme Logistics Pvt. Ltd.';

  @override
  String get legacyUic3cd636a58 => 'Действия';

  @override
  String get legacyUia733b809d2 => 'Активно';

  @override
  String get legacyUi15cf579b89 => 'Активная продолжительность';

  @override
  String get legacyUifaa171bc07 => 'Активно Транспорт';

  @override
  String get legacyUibde34d0278 => 'Активно Статус';

  @override
  String get legacyUi14c5b09cd4 => 'Детали деятельности';

  @override
  String get legacyUifbed23bc25 => 'Журналы активности';

  @override
  String get legacyUie35effbf63 => 'Дата действия Range';

  @override
  String get legacyUicbd19b5c39 => 'актер';

  @override
  String get legacyUi7980ca2475 => 'Актёр пользователь';

  @override
  String get legacyUi4ac5084db4 => 'Добавить устройство или SIM';

  @override
  String get legacyUiaa752d14b8 => 'Добавить Водитель';

  @override
  String get legacyUi224f2486e6 => 'Добавить инвентаризацию';

  @override
  String get legacyUi1836b111cd => 'Добавить Meta Row';

  @override
  String get legacyUi31dd5bb29e => 'Добавьте новую команду';

  @override
  String get legacyUi47b2149c9c => 'Добавьте план';

  @override
  String get legacyUic08d1e9d3f => 'Добавить сенсор';

  @override
  String get legacyUi12071f1c87 => 'Добавьте новый план или измените поиск.';

  @override
  String get legacyUic0c181937e => 'Добавить атрибуты';

  @override
  String get legacyUi5367d642e2 => 'Добавить кредиты';

  @override
  String get legacyUi1fa55e4562 => 'Добавить метаданные ROW';

  @override
  String get legacyUi7be087b7a7 => 'Добавить доказательство';

  @override
  String get legacyUib68734c259 => 'Добавить';

  @override
  String get legacyUi41b5f2e6ae => 'Дополнительные ноты';

  @override
  String get legacyUid5e920a5cb => 'Адресная линия';

  @override
  String get legacyUi7748043229 => 'Адрес и географические детали.';

  @override
  String get legacyUi4faa35048a => 'Запрос на login Admin завершен.';

  @override
  String get legacyUi1eda23758b => 'Администратор';

  @override
  String get legacyUi3df513225f => 'Администратор создал';

  @override
  String get legacyUif981236722 => 'Пострадавшие автомобили';

  @override
  String get legacyUib7fb586ff2 => 'Аэропорт';

  @override
  String get legacyUi25f8c55de8 => 'тревога';

  @override
  String get legacyUib5faca3a78 => 'Тип предупреждения';

  @override
  String get legacyUic03d80790d => 'Все признают';

  @override
  String get legacyUi0b313a76be => 'Все страны';

  @override
  String get legacyUiffeed47b5a => 'Все поставщики';

  @override
  String get legacyUi4745c5dce5 => 'Все время';

  @override
  String get legacyUieb672cb3ba => 'Все типы';

  @override
  String get legacyUib4f25a1426 => 'Все пользователи';

  @override
  String get legacyUidd9eb32418 => 'Все Транспорт';

  @override
  String get legacyUi060be00f4f => 'Все категории';

  @override
  String get legacyUi0aaede0bb1 => 'Все сообщения отмечены как прочитанные.';

  @override
  String get legacyUi30c8a0fc9c => 'Все типы';

  @override
  String get legacyUice832d9b31 => 'Все пользователи';

  @override
  String get legacyUie512a2f10a => 'Разрешить историю';

  @override
  String get legacyUif8f993b052 => 'Доступ к истории маршрутов.';

  @override
  String get legacyUi1ffee134b1 =>
      'Позволяет посетителям войти в демо-рабочее пространство.';

  @override
  String get legacyUie5d30dc481 => 'Допустимый диапазон: 10–300';

  @override
  String get legacyUi22786d42cc => 'Высота';

  @override
  String get legacyUi43dc8532f7 => 'сумма';

  @override
  String get legacyUi76aa32f207 => 'Количество *';

  @override
  String get legacyUia01154a861 => 'Количество перекрытий';

  @override
  String get legacyUi7d66157b06 => 'Сумма должна быть между 0.01 и 9999999.99';

  @override
  String get legacyUib34440b2cd => 'Количество перегрузок';

  @override
  String get legacyUib757c50159 => 'Поддержка до 2 децимиальных мест';

  @override
  String get legacyUic8c3ba95bb =>
      'Аналитика появится, когда платежи будут доступны.';

  @override
  String get legacyUif6c665f4fe =>
      'Аналитика появится, как только транзакции будут доступны.';

  @override
  String get legacyUi6b2a78a8f7 => 'Применить Фильтры';

  @override
  String get legacyUi2444928438 => 'Присвоить';

  @override
  String get legacyUi561f6317fe => 'Присвоить водителя';

  @override
  String get legacyUi3d2183f9ae => 'Выбранный приказ';

  @override
  String get legacyUi5e97289597 => 'Присвоить пользователя';

  @override
  String get legacyUib8db201262 => 'Присвоить транспортное средство';

  @override
  String get legacyUi20b5675c39 => 'Присвоить транспортные средства';

  @override
  String get legacyUic403a13c66 =>
      'Присвоить одно или несколько транспортных средств этому подпользователю.';

  @override
  String get legacyUie12261bf18 => 'Присвоить пользователям этот водитель.';

  @override
  String get legacyUi41c90cdeef => 'Присвоить пользователям этот автомобиль.';

  @override
  String get legacyUi32265d6dad =>
      'Назначать транспортные средства для настройки базовых уведомлений.';

  @override
  String get legacyUi117326ffd2 =>
      'Назначать транспортные средства для настройки уведомлений о продолжительности.';

  @override
  String get legacyUi74dfd6593f =>
      'Назначать транспортные средства для конфигурирования уведомлений Geofence.';

  @override
  String get legacyUi8c6586176a =>
      'Назначать транспортные средства для настройки уведомлений о превышении скорости.';

  @override
  String get legacyUi086854873d =>
      'Назначать транспортные средства для настройки уведомлений о маршруте.';

  @override
  String get legacyUie24e824b68 => 'Присвоенный';

  @override
  String get legacyUie94ba984c3 => 'Присвоенные транспортные средства';

  @override
  String get legacyUie55df441e8 => 'Задание';

  @override
  String get legacyUi0c686b74d7 =>
      'Как минимум 5 персонажей. Изменения подвергаются аудиту.';

  @override
  String get legacyUi1afff0157c => 'АТАК';

  @override
  String get legacyUi0c431f4969 => 'Приложение файла';

  @override
  String get legacyUi137135dbf6 => 'Присоедините файлы';

  @override
  String get legacyUi2286866966 => 'Приложение URL не доступно.';

  @override
  String get legacyUib6b6277691 => 'Дорога присоединения недоступна.';

  @override
  String get legacyUi1b30607d41 => 'Ключи атрибутов должны быть уникальными.';

  @override
  String get legacyUia6652617f2 => 'Атрибуты';

  @override
  String get legacyUi7c62a14244 => 'Доступно';

  @override
  String get legacyUicdc93143c6 => 'Avg';

  @override
  String get legacyUib1ff8731de => 'Avg Скорость';

  @override
  String get legacyUi3e6e9b59e4 => 'Backend Токены';

  @override
  String get legacyUib15950ccc9 => 'Backend Токены';

  @override
  String get legacyUief5c48114b => 'Задний контроль проверен';

  @override
  String get legacyUidd96994d01 => 'Backup';

  @override
  String get legacyUi775fe0e609 => 'Backup / Защита данных';

  @override
  String get legacyUi17ef50d8f8 => 'Банковский перевод';

  @override
  String get legacyUi1007a1a728 => 'Bank ref / UTR / Transaction ID';

  @override
  String get legacyUi5be1ae92e8 =>
      'Банкная переводная запись / UTR / Transaction ref';

  @override
  String get legacyUi6b57349e97 => 'URL Настройки';

  @override
  String get legacyUiaa2c96dacf => 'Базовый';

  @override
  String get legacyUic73c27be48 => 'Основные аккаунты для водителя Login.';

  @override
  String get legacyUi904d23cb6a =>
      'Основные требования к идентификации нового автомобиля.';

  @override
  String get legacyUi99613c74ce => 'Заблокировано';

  @override
  String get legacyUi584522b903 => 'Бренд и контактные данные';

  @override
  String get legacyUibfc8921ede => 'Бренд цвет';

  @override
  String get legacyUi54a2cf5e63 => 'браузер';

  @override
  String get legacyUi73e0b16797 =>
      'Иконка браузера Tab. ICO, PNG или SVG. Макс 2 MB.';

  @override
  String get legacyUicfadbd7a57 => 'По';

  @override
  String get legacyUi42878ce3fa => 'Использование CPU';

  @override
  String get legacyUi37efa8a990 => 'кофе';

  @override
  String get legacyUi26b937c51d => 'Отменить запрос на продление?';

  @override
  String get legacyUi84837a2168 => 'Отменить запрос';

  @override
  String get legacyUi2738a0a1db =>
      'Невозможно загрузить команды без деталей автомобиля.';

  @override
  String get legacyUi4d4ce73b15 => 'Карта';

  @override
  String get legacyUi758ec54e43 => 'Cash';

  @override
  String get legacyUi6ccb60071b => 'Категория';

  @override
  String get legacyUi49289db43e => 'Изменить пароль';

  @override
  String get legacyUi6fc0529f2d => 'Изменить статус';

  @override
  String get legacyUica5df1dad1 => 'Выберите временный диапазон даты';

  @override
  String get legacyUid2174d8075 => 'Выберите репродуктивный диапазон';

  @override
  String get legacyUi66542fe55c =>
      'Выберите план, дату регистрации и причину из 5–500 символов.';

  @override
  String get legacyUi7db804aa37 =>
      'Выберите варианты транспортных средств, истечения срока действия и совместного использования.';

  @override
  String get legacyUi037c5eba86 => 'Город (optional)';

  @override
  String get legacyUief153831d1 => 'Город обязательно';

  @override
  String get legacyUi8da6bb0466 => 'Чистка завершена';

  @override
  String get legacyUi381c4bf1d4 => 'Чистые фильтры';

  @override
  String get legacyUicdb64ef80e => 'Ясный диапазон дат';

  @override
  String get legacyUid3c69afc35 => 'Ясные даты';

  @override
  String get legacyUi1bf7452cd6 => 'Ясный выкидыш';

  @override
  String get legacyUi40b66a41b8 => 'Ясная дата истечения';

  @override
  String get legacyUi92e60a4db3 => 'Очистить Повтор';

  @override
  String get legacyUi53dde4f2c0 =>
      'Доходы клиентов появятся после того, как будут зафиксированы платежи.';

  @override
  String get legacyUide4e7f6fad => 'Закрытый ящик';

  @override
  String get legacyUi3dc631324c => 'Ближайшая карта';

  @override
  String get legacyUid75dc68bbd => 'КЛУСТЕР';

  @override
  String get legacyUiadac69379a => 'Код';

  @override
  String get legacyUiea6ac41a6a => 'Код нужен есть.';

  @override
  String get legacyUi5b0f7590d0 => 'собрано';

  @override
  String get legacyUi8901895fb1 => 'Командующий';

  @override
  String get legacyUif7e08456d0 => 'Детали команд';

  @override
  String get legacyUi6c4cb3de03 => 'Командировка текст';

  @override
  String get legacyUibfed234d46 => 'Команды недоступны';

  @override
  String get legacyUi45e5f3f72e => 'Команды';

  @override
  String get legacyUi7a1994999d => 'Компания';

  @override
  String get legacyUi8599f5cc48 => 'Название компании';

  @override
  String get legacyUi1e5f7dc45c => 'Название компании';

  @override
  String get legacyUib55887f633 => 'Компания обновляет';

  @override
  String get legacyUi657063c67c => 'Компания обновлена';

  @override
  String get legacyUif1ab0a6f4e => 'Полный ручной';

  @override
  String get legacyUif14ebb39ce => 'Config версия';

  @override
  String get legacyUi755bea99c0 => 'Config обновленный';

  @override
  String get legacyUic69463a5a9 => 'Настройка выходящей почты.';

  @override
  String get legacyUic2d404cb7b => 'Подтвердите пароль';

  @override
  String get legacyUiea3723a45c => 'Подтвердить увеличенный доступ';

  @override
  String get legacyUi4a7c565d4c => 'Подтвердите пароль';

  @override
  String get legacyUi5febc18b54 => 'Подтвердить платеж';

  @override
  String get legacyUi05a7fffae1 => 'Подтвердить полученное платеж';

  @override
  String get legacyUi90d96c7cec => 'Фраза подтверждения';

  @override
  String get legacyUic2f9b7b489 => 'Связанные';

  @override
  String get legacyUib37456c453 => 'Контактный';

  @override
  String get legacyUicc11b3a28f => 'Контекст';

  @override
  String get legacyUi3cf29aa7f5 => 'Постоянный идол';

  @override
  String get legacyUic352b92e1f => 'Постоянный бег';

  @override
  String get legacyUi347d3dbf17 => 'Постоянная остановка';

  @override
  String get legacyUi49fdb038f4 =>
      'Контролируйте то, что смогут увидеть зрители.';

  @override
  String get legacyUi02c6c04dec => 'Копии KML';

  @override
  String get legacyUi44fe06869f => 'Копировать Header';

  @override
  String get legacyUi3a9d77c901 => 'Не может открыть URL';

  @override
  String get legacyUi0c09a7eccc => 'Не может открыть привязанность.';

  @override
  String get legacyUif2344997aa => 'Не смогли открыть документ.';

  @override
  String get legacyUi2209ab63ce => 'Не удалось открыть файл.';

  @override
  String get legacyUi5905ce4109 => 'Не удалось открыть файл. Копировать линк';

  @override
  String get legacyUi9b09f53bdd => 'Не смогла открыть ссылку.';

  @override
  String get legacyUi72be0e8616 => 'Не смог взять файл';

  @override
  String get legacyUi76e835f8c3 => 'Не смогла взять файл.';

  @override
  String get legacyUiaef46d6729 => 'Не смог прочесть выбранный файл';

  @override
  String get legacyUi280c98ccef => 'Фильтр страны';

  @override
  String get legacyUi1c9a9315c9 => 'Страна обязательно';

  @override
  String get legacyUid82b56cad9 => 'Курс';

  @override
  String get legacyUi6e157c5da4 => 'Создать';

  @override
  String get legacyUi318d1da4e0 => 'Создать админ';

  @override
  String get legacyUi0a62dd4d37 => 'Создать Водитель';

  @override
  String get legacyUie3429ab78d => 'Создать Geofence';

  @override
  String get legacyUidb7c457634 => 'Создать POI';

  @override
  String get legacyUicdd060d443 => 'Создайте ценовой план';

  @override
  String get legacyUi5d16c5ffd7 => 'Создать под пользователем';

  @override
  String get legacyUiafe9a7ae15 => 'Создать билет';

  @override
  String get legacyUib25c91fe61 => 'Создать пользователя';

  @override
  String get legacyUi705b0946b2 => 'Создать транспортное средство';

  @override
  String get legacyUi22a6b9d964 =>
      'Создайте панель из веб-приложения, чтобы просмотреть ее здесь.';

  @override
  String get legacyUi769479a4d5 =>
      'Создайте публичную ссылку на трасс, чтобы поделиться прямым отслеживанием автомобиля.';

  @override
  String get legacyUi50aab1f7b5 => 'Создайте сенсор для этого автомобиля.';

  @override
  String get legacyUi0d2cd08b59 => 'Создать администратора';

  @override
  String get legacyUi6f876ff9c0 =>
      'Создайте хотя бы один элемент перед экспортом.';

  @override
  String get legacyUic42adee4d7 => 'Создать устройство, не покидая эту форму';

  @override
  String get legacyUiaba922c9b5 => 'Создать Водитель';

  @override
  String get legacyUi6efd8652f4 =>
      'Создайте водителей, управляйте назначенными транспортными средствами, документами и деятельностью водителя.';

  @override
  String get legacyUiba98384ac3 =>
      'Создание геофенцев для конфигурирования уведомлений о геофенцах.';

  @override
  String get legacyUif7b868f7d4 =>
      'Создайте точки интереса с помощью категории, иконы, цвета и радиуса толерантности.';

  @override
  String get legacyUie42ed33e33 =>
      'Создайте план ценообразования, не покидая этой формы';

  @override
  String get legacyUie40f966076 =>
      'Создание маршрутов вручную или из источника и пункта назначения, где это поддерживается.';

  @override
  String get legacyUi567e040ce2 =>
      'Создание маршрутов для настройки уведомлений о отклонениях маршрута.';

  @override
  String get legacyUica09bbf34d =>
      'Создайте подпользователей и контролируйте, к каким транспортным средствам они могут получить доступ.';

  @override
  String get legacyUi3afcbed7e6 => 'Создать билет';

  @override
  String get legacyUibdbcfa0af0 => 'Создать пользователя';

  @override
  String get legacyUie7358de58e =>
      'Создать пользователя, не покидая форму автомобиля';

  @override
  String get legacyUi505a950fbb => 'Создать автомобиль';

  @override
  String get legacyUi1ef0c932b3 =>
      'Создайте свой первый драйвер для начала заданий.';

  @override
  String get legacyUi7d3ca14313 =>
      'Создайте свой первый геофренч, чтобы определить операционные границы.';

  @override
  String get legacyUi60a39e1fde =>
      'Создайте свое первое место для отслеживания операционных точек.';

  @override
  String get legacyUi4fbf4f09cd =>
      'Создайте свой первый подпользователь для обмена выбранным доступом.';

  @override
  String get legacyUiaccf40c89b => 'Создано';

  @override
  String get legacyUia5682ef199 => 'Создано : ';

  @override
  String get legacyUi5db1542e68 => 'Создана в';

  @override
  String get legacyUif1c69716be => 'Создана в';

  @override
  String get legacyUidd097a2297 => 'КРЕДИТАЦИИ';

  @override
  String get legacyUi9f58b9e39b =>
      'Удостоверения, которые администратор будет использовать для регистрации в OpenVTS.';

  @override
  String get legacyUiec535bab6f =>
      'При этом пользователь должен использовать свои аккредитации для регистрации в OpenVTS.';

  @override
  String get legacyUi8a45d339a6 => 'Кредит';

  @override
  String get legacyUic3dc6e3ef9 =>
      'Обновления кредита, платежа или выставления счетов будут появляться здесь.';

  @override
  String get legacyUibfac50d642 => 'Кредиты';

  @override
  String get legacyUie070de2244 => 'валюты';

  @override
  String get legacyUiea4b114ac6 => 'Нынешнее государство';

  @override
  String get legacyUieeed986410 => 'Текущие кредиты';

  @override
  String get legacyUibe1ac4e322 => 'Текущий шаг';

  @override
  String get legacyUi9c378938cd => 'Командование Custom';

  @override
  String get legacyUi28be3fd018 => 'Custom Домен';

  @override
  String get legacyUif130609dfc => 'Свой период';

  @override
  String get legacyUia9d9e61bf2 =>
      'Категория по запросу (например, «продавца»)';

  @override
  String get legacyUi0354c8896b => 'Custom Домен';

  @override
  String get legacyUi3a55eba66f => 'Косвенный домен и цвет бренда.';

  @override
  String get legacyUi9f1d0368da => 'Клиент выходит';

  @override
  String get legacyUi1588fe44aa => 'Клиент дата выхода';

  @override
  String get legacyUib13a49701d => 'Запрос клиента на обновление';

  @override
  String get legacyUi0c919bd08d => 'Служба обслуживания клиентов прекращается';

  @override
  String get legacyUidce04fd315 => 'Коучинг…';

  @override
  String get legacyUi118de3988f => 'Котофф';

  @override
  String get legacyUi5c487cb2d8 =>
      'Ежедневные точки дохода не доступны для этого диапазона.';

  @override
  String get legacyUi99c0019cc6 => 'Темный логотип';

  @override
  String get legacyUia167278399 => 'Обновленный темный логотип';

  @override
  String get legacyUi2b197ef6be =>
      'База данных и записи телеметрии в прямом эфире будут появляться здесь.';

  @override
  String get legacyUi6bb4b674b3 => 'Диапазон дат';

  @override
  String get legacyUie3d06ca6a1 => 'Дата Время Range';

  @override
  String get legacyUic65ea4ae01 => 'Диапазон дат';

  @override
  String get legacyUi853aab7f56 => 'Дата / Время';

  @override
  String get legacyUi842b7b5d71 => 'Даты';

  @override
  String get legacyUi987b9ced08 => 'День';

  @override
  String get legacyUi82c29dd5fa => 'Дневное/ночное сравнение';

  @override
  String get legacyUibfb1ba6e3e => 'Дневной / ночной диапазон';

  @override
  String get legacyUicf558941e0 => 'Дебетовая';

  @override
  String get legacyUibb3cec5175 => 'Дедуктные кредиты';

  @override
  String get legacyUi6bccca646f => 'Дедуцированный';

  @override
  String get legacyUi1dcab135ef => 'Дедушка';

  @override
  String get legacyUi15462a4954 => 'Удаление дублирующих событий';

  @override
  String get legacyUi6184deb041 => 'Недостаточный план';

  @override
  String get legacyUiee1b9a9f23 => 'Удалить счет';

  @override
  String get legacyUie81c14c990 => 'Удалить Водитель';

  @override
  String get legacyUi749f8e14e3 => 'Удалить под пользователем';

  @override
  String get legacyUi0a0a90f6c5 => 'Удалить пользователя';

  @override
  String get legacyUi4bcd1233a1 => 'Удалите admin';

  @override
  String get legacyUi6fd38c1fb9 => 'Удалить администратора';

  @override
  String get legacyUie8df0b7902 => 'Удалить Документ?';

  @override
  String get legacyUi4ecae3e148 => 'Удалить Документ?';

  @override
  String get legacyUid1571af327 => 'Удаление счета водителя';

  @override
  String get legacyUia34ada32da => 'Снимите сенсор';

  @override
  String get legacyUi1ce5593800 => 'Удалить этот документ?';

  @override
  String get legacyUi6a58093cab => 'Скачать Track Link';

  @override
  String get legacyUi9afe6c7b95 => 'Удалить пользователя';

  @override
  String get legacyUif7ff7065a9 => 'Удалить Транспорт';

  @override
  String get legacyUi441bda6cd8 => 'Удаленный';

  @override
  String get legacyUif7c094a571 => 'Удаленные розы';

  @override
  String get legacyUic6bdaac949 => 'Дели';

  @override
  String get legacyUibc4f986ecb => 'Доставка';

  @override
  String get legacyUi921a6f6b55 => 'Доставка лог';

  @override
  String get legacyUib2c4e6cb46 => 'Демо Login';

  @override
  String get legacyUi4675a25777 => 'Демо login';

  @override
  String get legacyUi59013d16af => 'Опишите запрос или проблему';

  @override
  String get legacyUi55f8ebc805 => 'Описание';

  @override
  String get legacyUi388de6fa3a => 'Описание (optional)';

  @override
  String get legacyUi763630a9ce => 'Описание необходимое .';

  @override
  String get legacyUi8a96cce5e5 =>
      'Описание должно содержать как минимум одну букву или число.';

  @override
  String get legacyUidc3decbb93 => 'Сведения';

  @override
  String get legacyUia5a74a6df0 => 'Устройство';

  @override
  String get legacyUid69ba8a9eb => 'Устройство + SIM';

  @override
  String get legacyUic587837fda => 'Устройство IMEI';

  @override
  String get legacyUif59a7a21bb => 'Устройство устанавливает';

  @override
  String get legacyUi219288726d => 'Только на этом устройстве';

  @override
  String get legacyUi554dd558bd => 'Устройство Резюме';

  @override
  String get legacyUi20d5df8b4a => 'Тип устройства';

  @override
  String get legacyUi30de920ef1 => 'Устройство создано и отобрано';

  @override
  String get legacyUi3c47b57c83 => 'Реакция устройства';

  @override
  String get legacyUi6d2870160a => 'Устройство Время';

  @override
  String get legacyUi21fe5a18d0 => 'Устройство обновлено.';

  @override
  String get legacyUidf485c8713 => 'Устройства';

  @override
  String get legacyUibb73469225 => 'Отключить без удаления ссылки.';

  @override
  String get legacyUid3e4b30e10 => 'Отключение & Refresh';

  @override
  String get legacyUi427dc4f0cd => 'Увольнять нового администратора?';

  @override
  String get legacyUid1b8679c63 => 'Отключить нового пользователя?';

  @override
  String get legacyUi6012a2d760 => 'Отказаться от нового автомобиля?';

  @override
  String get legacyUifb0a3e6787 => 'Использование диска';

  @override
  String get legacyUi70afe9eff3 => 'Отказ';

  @override
  String get legacyUi515aa7ad86 => 'Выделенный контекст геофенси.';

  @override
  String get legacyUi37bbdde1a6 => 'Показать границы геофранцессы на карте';

  @override
  String get legacyUi2eebf5225a => 'Показать сохраненные маршруты на карте';

  @override
  String get legacyUifb71a3779e => 'Расстояние мультипликатор';

  @override
  String get legacyUib3262ecb53 => 'Размещение вариаций';

  @override
  String get legacyUiac3f0eb0ea => 'Расстояние / Часы';

  @override
  String get legacyUi2c21f68832 => 'Документ Тип';

  @override
  String get legacyUi7615530d7a => 'Документ URL недоступен.';

  @override
  String get legacyUi6dad05c10e => 'Документальные действия';

  @override
  String get legacyUibd9a0f027e => 'Документ удалено.';

  @override
  String get legacyUi3859bdaa8c => 'Заголовок документа';

  @override
  String get legacyUi300b6ef0cd => 'Документ Тип';

  @override
  String get legacyUi9b10914d8b => 'Доменный';

  @override
  String get legacyUifb349182fc => 'Домен & Цвет';

  @override
  String get legacyUi8b58eea04e => 'Домен и цвет бренда сохранен';

  @override
  String get legacyUi0ec2ae5cda => 'Домен, логотип, фавикон и цвет бренда.';

  @override
  String get legacyUibfa50c7a38 => 'Драйв';

  @override
  String get legacyUi2e617aeb36 =>
      'Нарисуйте круги, полигоны, прямоугольники и границы линий на карте.';

  @override
  String get legacyUid952b9d3da =>
      'Нарисуйте свой первый коридор маршрута, чтобы начать отслеживание.';

  @override
  String get legacyUi0ecf1d5bc0 => 'Двигатель';

  @override
  String get legacyUi845a6bd3ab => 'Профиль водителя';

  @override
  String get legacyUi450d68e4fe => 'Водительские действия';

  @override
  String get legacyUid1ba6aea38 => 'Водитель назначен';

  @override
  String get legacyUifbaa386fbc =>
      'Задание водителя и активность профиля будут появляться здесь.';

  @override
  String get legacyUi017bb97653 => 'Водитель создал';

  @override
  String get legacyUif8acdd5348 =>
      'Создание драйвера или обновления драйверов будут появляться здесь.';

  @override
  String get legacyUib057fefdc2 => 'Водитель удалено.';

  @override
  String get legacyUi63a7342acd => 'Водитель Имя';

  @override
  String get legacyUi8d30cc59a1 => 'Водитель не назначен.';

  @override
  String get legacyUia010b0a25f => 'Водитель обновлен';

  @override
  String get legacyUifdd68e9960 => 'Рабочее пространство водителя';

  @override
  String get legacyUi3d14659ca9 => 'Древесина';

  @override
  String get legacyUi87bd16c150 => 'Сухой руль завершен';

  @override
  String get legacyUi91310be76f => 'Дубай';

  @override
  String get legacyUi1370004da7 => 'Длительность';

  @override
  String get legacyUia051787af6 => 'Каждый файл должен быть 5 Мб или меньше.';

  @override
  String get legacyUi9bb58b2d1b => 'Восточный';

  @override
  String get legacyUi7de491bedc => 'Эдит компании';

  @override
  String get legacyUi5b7faa9d61 => 'Эдит устройства';

  @override
  String get legacyUicf5ddc10b3 => 'Изменить Водитель';

  @override
  String get legacyUi13a7a7c3a7 => 'Эдит План';

  @override
  String get legacyUicd280a41f7 => 'Изменить Профиль';

  @override
  String get legacyUi19d57bd021 => 'Эдита SIM';

  @override
  String get legacyUi4a0fe224b9 => 'Эдит сенсор';

  @override
  String get legacyUic8e262db5b => 'Edit Под пользователем';

  @override
  String get legacyUi38a1cb0f89 => 'Член команды Edit';

  @override
  String get legacyUi0e457253ad => 'Edit пользователь';

  @override
  String get legacyUib213eb6d7b => 'Эдит транспортных средств';

  @override
  String get legacyUid03750ccbf => 'Эдит компании';

  @override
  String get legacyUi15141eab3a => 'Изменить Профиль';

  @override
  String get legacyUi84add5b295 => 'Эл. почта';

  @override
  String get legacyUi5c10b588a9 => 'Эл. почта (optional)';

  @override
  String get legacyUi094f6a5934 => 'Эл. почта или имя пользователя';

  @override
  String get legacyUi79d1feaf62 => 'Электронная почта статус';

  @override
  String get legacyUia674e88b73 => 'Email проверка';

  @override
  String get legacyUic1feb155ec => 'Установите демо-логин';

  @override
  String get legacyUi7cf7a0d02a => 'Позволяет публичную подпись';

  @override
  String get legacyUif6321257f1 => 'Установите эту публичную ссылку.';

  @override
  String get legacyUid093b28018 => 'Очистить / Refresh';

  @override
  String get legacyUi0af149c2ed => 'шифрование';

  @override
  String get legacyUic1f65ddb75 => 'двигатель';

  @override
  String get legacyUi49dda3d71a => 'Двигательные часы';

  @override
  String get legacyUi4c9c7856d1 => 'Введите 6-значный код';

  @override
  String get legacyUibc96ad8350 =>
      'Введите десятую сумму с максимум 2 десятками';

  @override
  String get legacyUib0e59c93d7 => 'Введите действительную сумму.';

  @override
  String get legacyUi6d59e6aee7 =>
      'Введите причину перекрытия из 5–500 символов';

  @override
  String get legacyUi571c7347b7 =>
      'Введите причину перекрытия в диапазоне от 5 до 500 символов.';

  @override
  String get legacyUi18b809c9fb => 'Введите командный текст';

  @override
  String get legacyUid5cd51c7b9 => 'Введите сумму кредита';

  @override
  String get legacyUibe7572b6c5 => 'Вход в страну или территорию';

  @override
  String get legacyUid148321ad7 => 'Введите 6-значный код';

  @override
  String get legacyUi0d639c50f1 =>
      'Введите 6-значный код, который мы вам отправили';

  @override
  String get legacyUi6d1e849865 =>
      'Введите OTP отправляемого в ваш зарегистрированный контакт.';

  @override
  String get legacyUied634c4edc =>
      'Введите адрес электронной почты или имя пользователя, используемое для входа. Если учетная запись существует, мы отправим вам ссылку на временное восстановление.';

  @override
  String get legacyUi1378167d52 => 'Введите свой пароль';

  @override
  String get legacyUib6334ab817 =>
      'Введите свое имя пользователя или электронную почту';

  @override
  String get legacyUic7fb317725 => 'Entity';

  @override
  String get legacyUi04d694e298 => 'Entity ID';

  @override
  String get legacyUi948542c1d6 => 'Ошибка / Критическая';

  @override
  String get legacyUic250d77524 => 'Детали событий';

  @override
  String get legacyUi894b1c749d => 'Событие ID';

  @override
  String get legacyUif8e451a5d0 => 'События недоступны';

  @override
  String get legacyUief09596668 => 'Выход Demo';

  @override
  String get legacyUia689a999a5 => 'вычеркнуть';

  @override
  String get legacyUib98d67213b => 'выпадает';

  @override
  String get legacyUi57fe01159c =>
      'Дата истечения срока действия (опционально)';

  @override
  String get legacyUi1275b51587 => 'Дата истечения срока / Время';

  @override
  String get legacyUi6b440cd506 => 'Дата выхода';

  @override
  String get legacyUic9f6710324 => 'Срок действия должен быть в будущем.';

  @override
  String get legacyUif3e4fadb9e => 'Экспорт';

  @override
  String get legacyUi416a52a386 => 'Экспорт KML';

  @override
  String get legacyUi09b28aeb8d => 'FCM Токен';

  @override
  String get legacyUic2bf1a9df5 => 'FCM Token последний 10';

  @override
  String get legacyUi82da67b211 => 'Фейсбук';

  @override
  String get legacyUi09fef5d8d9 => 'Ошибка';

  @override
  String get legacyUid68666787d => 'Неудачные столы';

  @override
  String get legacyUi706b9a59b6 => 'Не удалось перегрузить города';

  @override
  String get legacyUi6eb9516fdf => 'Не смогли зарядить страны';

  @override
  String get legacyUi4bc4b2e555 => 'Не удалось загрузить детали';

  @override
  String get legacyUia7bc426a05 =>
      'Не удалось заполнить все детали автомобиля.';

  @override
  String get legacyUia17267ffa7 => 'Не удалось зарядить государства';

  @override
  String get legacyUi6bb1f1d9fb => 'Не удалось Обновить Статус';

  @override
  String get legacyUi1656649117 => 'Неудача';

  @override
  String get legacyUib7ef43c84d => 'Код неудачи';

  @override
  String get legacyUi41510b1b21 => 'Неудачное сообщение';

  @override
  String get legacyUi8db6a2f1d3 => 'быстро';

  @override
  String get legacyUiadc7ac2ae5 => 'быстрее';

  @override
  String get legacyUib0f47aaf77 => 'фавикон';

  @override
  String get legacyUi7d9baea15f => 'Favicon обновляется';

  @override
  String get legacyUi2c3cafa4db => 'Файл';

  @override
  String get legacyUi55fee60744 => 'Файл URL не доступен.';

  @override
  String get legacyUif76f22f075 => 'Файл превышает 10 Мб.';

  @override
  String get legacyUi7e184124be => 'Файл нужен есть.';

  @override
  String get legacyUi36f2202687 => 'Файл должен быть 10 Мб или меньше.';

  @override
  String get legacyUi937fd74b36 => 'Фильтр SIM карты';

  @override
  String get legacyUi15db08d15e => 'Фильтр Журналы активности';

  @override
  String get legacyUi582198fab2 => 'Фильтры администраторов';

  @override
  String get legacyUi9911a4c0ed => 'Фильтр устройств';

  @override
  String get legacyUi6a7fe2dc2c => 'Фильтры для водителей';

  @override
  String get legacyUi5439ccf95d => 'Фильтры для геофильтров';

  @override
  String get legacyUif1fe9835a2 => 'Фильтр команды';

  @override
  String get legacyUi8cfc14a859 => 'Фильтры пользователей';

  @override
  String get legacyUia9d1432d0d => 'Фильтры для автомобилей';

  @override
  String get legacyUiaa234fb61d => 'Огневой';

  @override
  String get legacyUib15839eae8 => 'Огненная база инициализирована';

  @override
  String get legacyUi916a78d701 => 'Первым';

  @override
  String get legacyUic617ebad3b =>
      'Решение проблем с валидацией перед тестированием';

  @override
  String get legacyUi4d4e9621c4 => 'Автопарк Статус';

  @override
  String get legacyUi1cc8d18151 => 'Забыли пароль?';

  @override
  String get legacyUibaa0e2872d => 'Бесплатные подпись кредитов';

  @override
  String get legacyUi236ddee138 => 'от admin';

  @override
  String get legacyUi19fe826cc8 => 'Из электронной почты';

  @override
  String get legacyUi64346b483c => 'Полное имя';

  @override
  String get legacyUi9f8ce19bf4 => 'Полный адрес';

  @override
  String get legacyUieeb692087d => 'Полное имя';

  @override
  String get legacyUifcee5b52cc => 'GMT Оффшор';

  @override
  String get legacyUi590df4df1f =>
      'GMT отклонения должны использовать формат +05:30.';

  @override
  String get legacyUi0933ed5657 => 'GPS Модель';

  @override
  String get legacyUicbb0014411 => 'Газовая станция';

  @override
  String get legacyUifc45f9b7a9 => 'генерация';

  @override
  String get legacyUi549f31c53e => 'генерировать маршрут';

  @override
  String get legacyUidfde035f40 => 'Геокодирование';

  @override
  String get legacyUi5cdf1dbd7e => 'Геофессы';

  @override
  String get legacyUic09b487feb => 'Попробуйте реплей';

  @override
  String get legacyUi5442e2b64f => 'GitHub';

  @override
  String get legacyUi1efbf15894 =>
      'Группа транспортных средств вблизи в кластеры при более низком зуме';

  @override
  String get legacyUiac69db7d02 => 'График роста';

  @override
  String get legacyUibc4359231d => 'Гимнастика';

  @override
  String get legacyUifa8a6b01e3 => 'Header Копировать';

  @override
  String get legacyUi071c1366b0 =>
      'Более высокая точность использует больше обозрений.';

  @override
  String get legacyUi90ccd64974 => 'История';

  @override
  String get legacyUic3669ffe53 =>
      'История нуждается в автомобиле с телеметрией IMEI от живого.';

  @override
  String get legacyUi8d4a22ea2b => 'Исторические ценности не являются числом.';

  @override
  String get legacyUidbb927867e => 'больница';

  @override
  String get legacyUi3960ec4ca5 => 'гость';

  @override
  String get legacyUiadd03be31a => 'Хостинг, порт и шифрование.';

  @override
  String get legacyUi9c4ba7d047 => 'Отель';

  @override
  String get legacyUi1e3beed01c =>
      'Как долго исторические данные хранятся до очистки.';

  @override
  String get legacyUi2635a51635 =>
      'Как будет идентифицироваться администратор на платформе.';

  @override
  String get legacyUi0f053057ee =>
      'Как пользователь будет идентифицирован на платформе.';

  @override
  String get legacyUi077f5f9dad => 'У меня уже есть ресепшн-линк';

  @override
  String get legacyUibff7cfa991 => 'ICCID (неофициально)';

  @override
  String get legacyUidc7458a51a =>
      'IMEI требуется для загрузки телеметрических журналов.';

  @override
  String get legacyUif4c88fb92e =>
      'IMEI необходимо для загрузки автомобильных событий.';

  @override
  String get legacyUi7e77081c51 => 'IMEI нужно для отправки команд.';

  @override
  String get legacyUif44426c787 =>
      'IMEI не доступна для этого автомобиля. Показать только резюме живой карты.';

  @override
  String get legacyUi8a4b9cf4a9 => 'IMEI пропавших без вести';

  @override
  String get legacyUi11da2cb7f0 => 'IMSI (оборудование для опциона)';

  @override
  String get legacyUi716f63b96e => 'Икона';

  @override
  String get legacyUi7e5a975b6a => 'Идентичность';

  @override
  String get legacyUi2d40c36445 => 'Зажигание';

  @override
  String get legacyUif2d738d99c => 'Источник зажигания';

  @override
  String get legacyUi4157fc56ab => 'Изображение слишком большое. Макс 2 MB.';

  @override
  String get legacyUifcf7141427 => 'Изображение слишком большое. Макс 5 MB.';

  @override
  String get legacyUieeec98db23 => 'Импорт CSV';

  @override
  String get legacyUieebd26ef51 => 'Неактивный - 48 часов';

  @override
  String get legacyUi4b631f6984 => 'ИНФО';

  @override
  String get legacyUi29981bf033 =>
      'Первоначальный кредитный баланс, присвоенный этому счету администратора.';

  @override
  String get legacyUi58984ab1ac => 'Первоначальные кредиты';

  @override
  String get legacyUi5721bbef40 => 'Instagram →';

  @override
  String get legacyUi9b5ca633e8 => 'Недостаточные счета кредитов';

  @override
  String get legacyUi2ab95a4afe => 'Недействительный администратор ID.';

  @override
  String get legacyUicfa3e9c7e1 => 'Создается инвентаризационный элемент.';

  @override
  String get legacyUi32091e3797 => 'Статус инвентаризации';

  @override
  String get legacyUia430dcf58c => 'Джейн Смит';

  @override
  String get legacyUi049874e4f7 => 'KML Копии к клипбору';

  @override
  String get legacyUi62fc561458 => 'Продолжайте просить';

  @override
  String get legacyUic67dd20ee8 => 'ключ';

  @override
  String get legacyUi52c4afe84f => 'Ландмарк студия';

  @override
  String get legacyUid1c69a859a => 'Последний';

  @override
  String get legacyUi43df3046ba => 'Последние изменения';

  @override
  String get legacyUi7a78ad49d8 => 'Доход за последний месяц';

  @override
  String get legacyUicec3d948d9 => 'Последняя выплата';

  @override
  String get legacyUiada1b72559 => 'Последний проверенный';

  @override
  String get legacyUi43dab84ff6 => 'Последний лог';

  @override
  String get legacyUib916a123cc => 'Доходы за последний месяц';

  @override
  String get legacyUi76c1ed9309 => 'Прошедшая неделя';

  @override
  String get legacyUieb3a622ae8 => 'Летний / Long';

  @override
  String get legacyUi1e5421b5bc => 'ЛАТ / ЛНГ';

  @override
  String get legacyUidecd7ca800 => 'Последний';

  @override
  String get legacyUiefaed3a1b0 =>
      'Оставьте пустой, чтобы сохранить текущий пароль';

  @override
  String get legacyUib8100f5ba8 => 'Библиотека';

  @override
  String get legacyUi3229609e15 => 'Лицензия';

  @override
  String get legacyUi99929a05d8 => 'Лицензия заблокирована';

  @override
  String get legacyUi7452738cf9 => 'Лицензия выдана';

  @override
  String get legacyUibbe96bcfaa => 'Лицензия используется';

  @override
  String get legacyUib957e7bd7b => 'Лицензия заблокирована';

  @override
  String get legacyUiee92c8a4b6 => 'лицензии';

  @override
  String get legacyUi6731d7cd1a => 'Лёгкий логотип';

  @override
  String get legacyUi6a1c6c8807 => 'Обновленный логотип Light';

  @override
  String get legacyUi24d948e4bd => 'Лимиты';

  @override
  String get legacyUied1ed2b68d => 'Копировать линк';

  @override
  String get legacyUi36d1b59b88 =>
      'Подключите автомобиль к первичному пользователю, GPS устройству и ценовому плану.';

  @override
  String get legacyUi6b6390a441 => 'Линкольн';

  @override
  String get legacyUi4ac08d16b8 => 'Загрузить предыдущие сообщения';

  @override
  String get legacyUidfe60ca92e => 'Загрузить больше';

  @override
  String get legacyUifc53db81a0 => 'Загрузить больше с сервера';

  @override
  String get legacyUi949d7ee41c => 'Пожилые грузы';

  @override
  String get legacyUi6db90a0ab6 => 'Загруженный';

  @override
  String get legacyUi326ad2f9f8 => 'Загрузка выделенных транспортных средств';

  @override
  String get legacyUi8936529136 => 'Загрузка доступных автомобилей';

  @override
  String get legacyUi9f1e0ce448 => 'Загрузка документов';

  @override
  String get legacyUide261e9b89 => 'Загрузка лог';

  @override
  String get legacyUi324989adf0 => 'Загрузка Датчики';

  @override
  String get legacyUid219c68101 => 'Местоположение';

  @override
  String get legacyUi2350df02c2 => 'Log Подробности';

  @override
  String get legacyUiaacbd6aa68 => 'Лог ID';

  @override
  String get legacyUia3d749050e => 'Логинг как пользователь';

  @override
  String get legacyUi31a519ee99 =>
      'Изменения входа, пароля или статуса аккаунта будут появляться здесь.';

  @override
  String get legacyUi16b583cf21 => 'Логи недоступны';

  @override
  String get legacyUi4c57f0c88d => 'Лондон';

  @override
  String get legacyUi3bf98fa618 => 'Марк Читать';

  @override
  String get legacyUia95e85aed5 => 'Макс';

  @override
  String get legacyUi35f72dc38d => 'Max Скорость';

  @override
  String get legacyUi03a68b7d8b => 'Использование памяти';

  @override
  String get legacyUi68f4145fee => 'Сообщение';

  @override
  String get legacyUi54a144c1dd => 'Отправление сообщений';

  @override
  String get legacyUi23b9e4546e => 'Сообщите своему менеджеру флота здесь.';

  @override
  String get legacyUi8d546a6dea => 'Цель';

  @override
  String get legacyUi251edc0eb5 => 'Метаданные';

  @override
  String get legacyUic0b8960edf => 'Метаданные копируются';

  @override
  String get legacyUi7eb0cee888 => 'Мин';

  @override
  String get legacyUib6bcd4535a => 'Минимум 3 символа…';

  @override
  String get legacyUi925c181c00 => 'Минимально 6 символов';

  @override
  String get legacyUi092f99ea11 => 'минуты';

  @override
  String get legacyUib1d7024593 => 'Мобильный';

  @override
  String get legacyUia0d9c28a1e => 'Мобильный (оборудование для опциона)';

  @override
  String get legacyUi5968acfb01 => 'Мобильный номер';

  @override
  String get legacyUic242b24d94 => 'Мобильный префикс';

  @override
  String get legacyUi802cdad736 => 'Мобильный push';

  @override
  String get legacyUi00618b3856 =>
      'Мобильный телефон и электронная почта, используемые для общения.';

  @override
  String get legacyUi5d96299833 => 'Мобильный номер (опционально)';

  @override
  String get legacyUi2ab961738f => 'Мобильный префикс';

  @override
  String get legacyUi90ee975346 => 'Мобильный префикс (опционально)';

  @override
  String get legacyUiaa6630b79b => 'Мобильная регистрация push отключена.';

  @override
  String get legacyUia1e34f9157 => 'Больше действий';

  @override
  String get legacyUi86c0a35ec8 => 'Больше вариантов';

  @override
  String get legacyUi69d9f3e5ae => 'Музей';

  @override
  String get legacyUi4ff2aa7688 => 'Мои билеты';

  @override
  String get legacyUi2e65b706ae => 'Требуется имя и код.';

  @override
  String get legacyUi1eee3afea2 => 'Построить маршрут';

  @override
  String get legacyUiccfb5f0286 => 'Новый POI';

  @override
  String get legacyUi4894cb39ee => 'Новый пароль';

  @override
  String get legacyUidcaa5db473 => 'Новый билет';

  @override
  String get legacyUib85e445f60 => 'Новый пользователь';

  @override
  String get legacyUia273c96341 => 'Новый автомобиль';

  @override
  String get legacyUie0725b6664 => 'New Геозона';

  @override
  String get legacyUif39fa269a9 => 'New Маршрут';

  @override
  String get legacyUi395e182389 => 'Новые пользователи появятся здесь.';

  @override
  String get legacyUi2213317245 => 'Новые автомобили появятся здесь.';

  @override
  String get legacyUi4bfc194b68 => 'Следующая страница';

  @override
  String get legacyUi1097b553dc => 'ночью';

  @override
  String get legacyUi4276e6ab2a => 'Нет данных';

  @override
  String get legacyUi3de93f521b => 'Нет Устройство';

  @override
  String get legacyUi79858167e6 => 'Пока не пойдут';

  @override
  String get legacyUia434e9985c => 'Нет провайдера';

  @override
  String get legacyUi7094ba4f01 =>
      'Нет активного назначения. Новые поездки появляются здесь, когда диспетчер назначает их.';

  @override
  String get legacyUia9206f399a => 'Нет Журналы активности';

  @override
  String get legacyUi8bd5b910e5 => 'Журналы активности не найдено';

  @override
  String get legacyUic38a37a193 =>
      'Никакая деятельность не соответствует вашим фильтрам.';

  @override
  String get legacyUibff9905096 =>
      'Никакой активности пока не зарегистрировано.';

  @override
  String get legacyUi0f5cca70f8 => 'Администраторов не найдено';

  @override
  String get legacyUi31d3df94ab => 'Администраторов не нашли.';

  @override
  String get legacyUic0d322c2b0 => 'Нет данных об усыновлении';

  @override
  String get legacyUie5d64448e5 => 'Не предупреждает';

  @override
  String get legacyUi501176c9f8 => 'Нет аналитических данных';

  @override
  String get legacyUi63f5349bb8 => 'Нет назначенных пользователей';

  @override
  String get legacyUi852751d61f => 'Нет выделенных транспортных средств';

  @override
  String get legacyUi7546829892 => 'Не найдена активность по счету.';

  @override
  String get legacyUi657275c0c1 =>
      'Нет городов, доступных для этого государства';

  @override
  String get legacyUia130e0f01b => 'История без команд';

  @override
  String get legacyUi92db635f14 => 'Пока нет команд';

  @override
  String get legacyUi14a4bfc72c => 'В этом месяце не было завершенных поездок.';

  @override
  String get legacyUiee9c2e1df0 => 'Нет конфигурации';

  @override
  String get legacyUic3017a3316 => 'Разговоров пока нет';

  @override
  String get legacyUic140165b8f => 'Кредитной истории пока нет.';

  @override
  String get legacyUic8114767e8 => 'Нет конфигурированной панели';

  @override
  String get legacyUi7be70212b0 => 'Нет данных дня и ночи для этого диапазона.';

  @override
  String get legacyUi2a4eb69350 => 'Нет деталей';

  @override
  String get legacyUi03ca0261ac => 'Нет Устройство';

  @override
  String get legacyUi893d388d16 =>
      'Никакого устройства, присвоенного этому автомобилю.';

  @override
  String get legacyUi8386fe15ef => 'Нет документов';

  @override
  String get legacyUi017ce6604c => 'Нет загруженных документов';

  @override
  String get legacyUiec7eb3c93e => 'Нет Документы загружено yet.';

  @override
  String get legacyUi54e1079e44 =>
      'Документов пока нет. Загрузите свой первый документ с помощью кнопки загрузки.';

  @override
  String get legacyUia419748e62 => 'Не найдено ни одного водителя.';

  @override
  String get legacyUi98e6629503 =>
      'Никаких типов документов водителя не настроят. Попросите администратора добавить один.';

  @override
  String get legacyUi36f5cbf894 => 'Нет водительских документов';

  @override
  String get legacyUic5dc9718a6 => 'Нет Водители';

  @override
  String get legacyUi7a127d70b3 => 'Нет водителей доступных';

  @override
  String get legacyUi9c8198d34d => 'Водителей не нашли';

  @override
  String get legacyUi208ffc64d1 => 'Детали событий не найдены';

  @override
  String get legacyUiec11a02374 =>
      'Нет событий для выбранного диапазона дат и фильтров.';

  @override
  String get legacyUia48cbba615 => 'Не найдено событий';

  @override
  String get legacyUi81ab95b9f0 => 'События пока нет';

  @override
  String get legacyUi774a252215 => 'Нет файлов доступных.';

  @override
  String get legacyUi35f65e1e57 => 'Нет доступных геодезических решений.';

  @override
  String get legacyUi019549899f => 'Геодезических событий пока нет';

  @override
  String get legacyUi5358cec56d => 'Без исторических точек';

  @override
  String get legacyUia0ed9c8031 =>
      'Никаких исторических пунктов для этого диапазона.';

  @override
  String get legacyUi8bf09d954a =>
      'Нет подключенных транспортных средств доступны';

  @override
  String get legacyUif48787eb30 => 'Не найдены лог';

  @override
  String get legacyUi6b68d448a0 => 'Нет найденных записей для этого автомобиля';

  @override
  String get legacyUic7462a9dac => 'Пока не лог';

  @override
  String get legacyUi1db215fbaa => 'Нет матчей для вашего поиска.';

  @override
  String get legacyUia734fde29a => 'Нет сочетания часов';

  @override
  String get legacyUi2d928306c1 => 'Нет сопоставимых водителей';

  @override
  String get legacyUid6e8839481 => 'Не поддается геодезическим';

  @override
  String get legacyUif6830db2e7 => 'Нет сочетания лог';

  @override
  String get legacyUi748bd377da => 'Нет сопоставимых рекордов';

  @override
  String get legacyUi6590e5eab8 => 'Нет сопоставимых маршрутов';

  @override
  String get legacyUid17e9558cf => 'Нет подписчиков под пользователями';

  @override
  String get legacyUif1d8690cd7 =>
      'Не найдено соответствующих автомобилей. Попробуйте поиск или фильтр.';

  @override
  String get legacyUic04921f8d9 => 'Пока нет сообщений';

  @override
  String get legacyUi2449a03436 => 'Нет моды данных';

  @override
  String get legacyUi50806db52e => 'Нет установки уведомления найден';

  @override
  String get legacyUic1f531f996 => 'Не найдено платежей';

  @override
  String get legacyUiaf4a7f06d0 => 'Планов не найдено';

  @override
  String get legacyUi4ae157aff3 => 'Недавних предупреждений нет.';

  @override
  String get legacyUi26776d0320 => 'Недавних пользователей нет';

  @override
  String get legacyUi42ec1ecf96 => 'Нет новых автомобилей';

  @override
  String get legacyUi9833364a35 => 'Доступных маршрутов нет.';

  @override
  String get legacyUid233dd5d9f => 'Дороги пока нет';

  @override
  String get legacyUic9bfb1492b =>
      'Никакой активности безопасности не найдено.';

  @override
  String get legacyUid07b6b93d6 => 'Нет выбранных автомобилей';

  @override
  String get legacyUi5653bf7251 => 'Нет сенсорных точек для этого диапазона.';

  @override
  String get legacyUi1ef59c9c2b => 'Нет Датчики';

  @override
  String get legacyUi3c30b80f16 =>
      'Нет сенсоров, настроенных для этого автомобиля.';

  @override
  String get legacyUicbae766d34 => 'Не найдено ни одного активного настроя.';

  @override
  String get legacyUicd0c79d188 => 'Не делитесь левыми';

  @override
  String get legacyUi9eac2f6695 => 'Нет доступных штатов для этой страны';

  @override
  String get legacyUid05ab60501 => 'Нет данных о статусе';

  @override
  String get legacyUi4b78e836ec => 'Нет подпользователей';

  @override
  String get legacyUib30adf9758 => 'Нет подпользователей доступны';

  @override
  String get legacyUi3a1fa8f145 => 'Никаких членов команды не найдено';

  @override
  String get legacyUi12c6f10a41 => 'Детали телеметрии не найдены';

  @override
  String get legacyUi429d6e6ece => 'Телеметрические записи не найдены';

  @override
  String get legacyUiea04e18b66 => 'Нет основных активов для этого диапазона.';

  @override
  String get legacyUi48d2d8da35 => 'Нет транзакций';

  @override
  String get legacyUid60c045dd2 => 'Нет транзакций найденных';

  @override
  String get legacyUif794b6c6d1 => 'Сделки пока нет.';

  @override
  String get legacyUi8d92589518 => 'Нет данных о тенденциях';

  @override
  String get legacyUi7d3e5f72b8 => 'Никаких треков с этой точки зрения.';

  @override
  String get legacyUib4c96ae04e => 'Не найдены не связанные пользователи.';

  @override
  String get legacyUi4b3155e704 =>
      'Ни один пользователь без ссылок не соответствует вашему поиску.';

  @override
  String get legacyUid9c71203a5 =>
      'Нет данных использования для выбранного диапазона.';

  @override
  String get legacyUic4b060bd59 => 'Нет пользователей';

  @override
  String get legacyUi5cc2b29f54 => 'Нет пользователя, назначенного';

  @override
  String get legacyUi3b614a59c7 => 'Нет пользователей доступны';

  @override
  String get legacyUi612eb3c64c => 'Пользователей не найдено';

  @override
  String get legacyUie611ef5702 => 'Пользователей не найдено.';

  @override
  String get legacyUif800dfd722 =>
      'Не возвращены действительные GPS маршрута или остановки.';

  @override
  String get legacyUib96ee669b0 => 'Не найдена активность автомобиля.';

  @override
  String get legacyUi748eafd21d => 'Нет Транспорт';

  @override
  String get legacyUi8fbc8deb7a =>
      'На данный момент на карте не видно никаких автомобилей.';

  @override
  String get legacyUi72ed5bbcdf => 'Пока не выпущено ни одного автомобиля.';

  @override
  String get legacyUi7223e6b8cb => 'Нет Транспорт assigned.';

  @override
  String get legacyUiac0e4dbd5b => 'Нет автомобилей доступных';

  @override
  String get legacyUic578cfdbd5 => 'Транспорт не найдено';

  @override
  String get legacyUie1de5f8ce2 =>
      'Никакие автомобили не соответствуют вашему поиску.';

  @override
  String get legacyUia41b297cf1 => 'Неделя сравнения данных.';

  @override
  String get legacyUi35163920f3 => 'Нет конфигурированных виджетов';

  @override
  String get legacyUi45e118d056 => 'Нормальный';

  @override
  String get legacyUif8e45b2be2 => 'Северный';

  @override
  String get legacyUi2c924e3088 => 'Нота';

  @override
  String get legacyUi2fd5716446 => 'Ноты (обусловленные опционально)';

  @override
  String get legacyUicf62dbc83d => 'Записи / Описание';

  @override
  String get legacyUi3e56dbb775 => 'Заметки об этом документе';

  @override
  String get legacyUi7faf33fcca => 'Ничего не экспортировать';

  @override
  String get legacyUi76544814eb => 'Notification действия';

  @override
  String get legacyUi4eb32de6c9 => 'Настройки уведомлений успешно сохранены.';

  @override
  String get legacyUi8ca2cb9290 => 'Одометр';

  @override
  String get legacyUi6c3a72eaf6 => 'Офис';

  @override
  String get legacyUi63f34dd211 => 'старше';

  @override
  String get legacyUi35c5d4307a => 'Старейшие руины';

  @override
  String get legacyUi9f8f7411e8 =>
      'Один или несколько выбранных транспортных средств являются недействительными.';

  @override
  String get legacyUie81cd61ea1 =>
      'Обмениваться могут только назначенные пользователям транспортные средства.';

  @override
  String get legacyUicf9b77061f => 'Открыто';

  @override
  String get legacyUi8f5f529938 => 'Открыть / Save';

  @override
  String get legacyUi55d00c31ab => 'Открыто Транспорт';

  @override
  String get legacyUicc6b7ec50c => 'Открытый провальный ряд CSV';

  @override
  String get legacyUi99bd9c01d7 => 'OpenVTS объявления';

  @override
  String get legacyUic1b94f880c => 'Опциональная сумма';

  @override
  String get legacyUi7afdcf3257 => 'Опциональный email';

  @override
  String get legacyUic553137ef5 => 'Мобильный опцион';

  @override
  String get legacyUi410d481882 => 'Варианты нот';

  @override
  String get legacyUi4f8f9c2bba => 'Факультативная квитанция или нота';

  @override
  String get legacyUi3494a60f96 => 'Опциональное пользовательское имя';

  @override
  String get legacyUia493c04fb5 => 'Опционально: введите не менее 3 символов';

  @override
  String get legacyUi6bf5da9c08 => 'опции';

  @override
  String get legacyUidefe0db589 => 'Приказ от';

  @override
  String get legacyUi6e6a6f2086 => 'Другое';

  @override
  String get legacyUi4bed336194 => 'Выход';

  @override
  String get legacyUi9e339da256 => 'Высокая скорость позволяет';

  @override
  String get legacyUi0efc2e6be4 => 'Обзор';

  @override
  String get legacyUi3e90e4cbf4 => 'собственности';

  @override
  String get legacyUi07afcc61d8 => 'Тип пакета';

  @override
  String get legacyUif92c24e8df => 'Парк';

  @override
  String get legacyUi07ba1bef85 => 'Партийные';

  @override
  String get legacyUi8be3c943b1 => 'Пароль';

  @override
  String get legacyUi408255ed02 => 'Пароль (необязательно в наличии)';

  @override
  String get legacyUi092a16e7af => 'Пароль изменился';

  @override
  String get legacyUi47fa528931 => 'Пароль изменился';

  @override
  String get legacyUi3efdbb2011 => 'Пароль обновлено!';

  @override
  String get legacyUi8ac0c75d5e =>
      'Вставьте полную ссылку или токен с вашего электронного письма. Ресетные ссылки являются одноразовыми и истекают автоматически.';

  @override
  String get legacyUi5616b61bb7 => 'Платформа JSON';

  @override
  String get legacyUif8c3596eab =>
      'Payload должен быть действительным JSON объектом.';

  @override
  String get legacyUi23b35c414a => 'Способ оплаты';

  @override
  String get legacyUi670d2a76c7 => 'Способ оплаты *';

  @override
  String get legacyUi662210d869 => 'Разрыв способа оплаты';

  @override
  String get legacyUia629fd8a2e => 'Тип платежа';

  @override
  String get legacyUi43f8c9c90f => 'Оплата будет показана здесь.';

  @override
  String get legacyUi8fbf2ec0dd => 'Способы оплаты';

  @override
  String get legacyUi653c04fc42 =>
      'Разделение способа оплаты не доступно для этого диапазона.';

  @override
  String get legacyUidbc3c0ca72 => 'Зарегистрированные платежи';

  @override
  String get legacyUi197b45d161 => 'Оплата ссылки';

  @override
  String get legacyUi96f608c16c => 'Ожидание';

  @override
  String get legacyUid1240d2832 => 'Провалился / Failed';

  @override
  String get legacyUi9126c119ae => 'В ожидании платежей';

  @override
  String get legacyUib4ebfb2f75 => 'В ожидании платежей';

  @override
  String get legacyUi167a47ff3e => 'Выполненный по';

  @override
  String get legacyUi1785713451 => 'разрешения';

  @override
  String get legacyUid06d555709 => 'разрешения';

  @override
  String get legacyUi1e99c04657 => 'Разрешения обновлены';

  @override
  String get legacyUi0219adf447 => 'Личные данные и адрес';

  @override
  String get legacyUib1b9e59387 => 'Личная информация';

  @override
  String get legacyUi77064d5265 => 'Телефон';

  @override
  String get legacyUi26730cddc4 => 'Пик CSV';

  @override
  String get legacyUif2c5ca7b8c => 'Почтовый индекс';

  @override
  String get legacyUifd25c49d56 => 'Почтовый индекс (optional)';

  @override
  String get legacyUiae2f98a099 => 'План';

  @override
  String get legacyUiec0632cbbf => 'План название';

  @override
  String get legacyUi2b366a2f95 => 'План цена';

  @override
  String get legacyUi7f97f6a268 => 'План создан и выбран';

  @override
  String get legacyUi2db331cefa => 'Платеж';

  @override
  String get legacyUi7d86677521 => 'Платежный номер';

  @override
  String get legacyUia6b7aa4d9c => 'Номер платной (по опции)';

  @override
  String get legacyUif2ce282e2d => 'Платежный номер';

  @override
  String get legacyUi09d9c23846 => 'Номер платной карты (опционально)';

  @override
  String get legacyUi123a7f2fcc => 'Платформа';

  @override
  String get legacyUi16596c477e =>
      'Поведение платформы, подписка, геокодирование и сохранение.';

  @override
  String get legacyUid095e279b3 =>
      'Пожалуйста, заполните выделенные поля перед продолжением.';

  @override
  String get legacyUi51668149ea => 'Пожалуйста, выберите администратора';

  @override
  String get legacyUife035157cd => 'Порт';

  @override
  String get legacyUi16c2eb4dbb => 'Порты';

  @override
  String get legacyUib629d4165b => 'Почтовый код / ZIP';

  @override
  String get legacyUib86b6a2b3b => 'Почтовый код (по опции)';

  @override
  String get legacyUi90eceb016c => 'Префикс';

  @override
  String get legacyUif1fbb2b43d => 'Предпочтение';

  @override
  String get legacyUiba3e0b4a86 => 'Обновленный преглед';

  @override
  String get legacyUi81f547195b => 'Предыдущая страница';

  @override
  String get legacyUi3e8248e32e => 'Цена';

  @override
  String get legacyUi15ac0c0a27 => 'План ценообразования';

  @override
  String get legacyUid3dcce7d10 => 'Основные цвета';

  @override
  String get legacyUi170f443f36 => 'Первичный пользователь';

  @override
  String get legacyUia1055f11a9 => 'Основные цвета';

  @override
  String get legacyUic1ee865b42 => 'Основный цвет (Hex Primary Color)';

  @override
  String get legacyUi0554f68465 => 'Первичный пользователь';

  @override
  String get legacyUi1e5947a051 =>
      'Требуется основной пользователь, устройство, тип транспортного средства и план ценообразования.';

  @override
  String get legacyUi886cbff9d9 => 'Приоритет';

  @override
  String get legacyUi7e7302bb73 => 'Профиль еще не загружен.';

  @override
  String get legacyUi5049e8f42b => 'Обновленная фотография профиля';

  @override
  String get legacyUi49ba5b4d7b => 'Профильные настройки недоступны';

  @override
  String get legacyUibcf7629607 => 'Профиль обновлено.';

  @override
  String get legacyUibda244507b =>
      'Изменения профиля, компании или конфигурации будут отображаться здесь.';

  @override
  String get legacyUi204be1a53a => 'Проектировано';

  @override
  String get legacyUi5c620cdb78 => 'Тип доказательства';

  @override
  String get legacyUi1ed77c3f7f => 'Протокол';

  @override
  String get legacyUi7ceee3f361 => 'Поставщик';

  @override
  String get legacyUi767359109d => 'Поставщик Ref';

  @override
  String get legacyUi8d80f9c731 => 'Покрытие поставщика истекает';

  @override
  String get legacyUi8a87202949 => 'URL не доступна.';

  @override
  String get legacyUi411c13db3b =>
      'Публичная подпись и приветственные кредиты.';

  @override
  String get legacyUicf0a64d03d =>
      'Потяните для обновления и попробуйте загрузить свой профиль снова.';

  @override
  String get legacyUic8f58b21ae =>
      'Вытащите для обновления или добавьте новый драйвер.';

  @override
  String get legacyUi011bc421c2 =>
      'Вытащите для обновления или создайте нового подпользователя.';

  @override
  String get legacyUi6a599877d7 => 'Чехлы';

  @override
  String get legacyUia16c5bbe4b => 'Ранг';

  @override
  String get legacyUida433cd41e => 'Рав';

  @override
  String get legacyUice09c15f57 => 'Raw пакет';

  @override
  String get legacyUia3ccb33027 => 'Разоречи';

  @override
  String get legacyUi2af51c3e17 => 'Введите пароль снова';

  @override
  String get legacyUi852b438f91 => 'Читать';

  @override
  String get legacyUid14d593883 => 'Читать все';

  @override
  String get legacyUi00db810078 => 'Причины для корректировки';

  @override
  String get legacyUid4835a2d13 => 'Причина перегрузки суммы (5-500 символов)';

  @override
  String get legacyUi03c3ccd3ff => 'Последние предупреждения';

  @override
  String get legacyUi3abf211c93 => 'Недавние платежи';

  @override
  String get legacyUi93c62de33f => 'Последние пользователи';

  @override
  String get legacyUi6b33999078 => 'Последние автомобили';

  @override
  String get legacyUi790a1b9e7b =>
      'Недавняя активность появится здесь, как только backend вернет ее.';

  @override
  String get legacyUic1541851a1 => 'Недавняя деятельность сервиса';

  @override
  String get legacyUi204110a010 =>
      'Последние пользователи будут появляться здесь, когда обзор панели приведет их обратно.';

  @override
  String get legacyUida67fde0f7 => 'Недавно';

  @override
  String get legacyUi7df7c0bb40 => 'Получатель электронной почты';

  @override
  String get legacyUi8ee92c936a => 'Пользователь / User';

  @override
  String get legacyUi6577ced3c0 => 'Рекордные платежи';

  @override
  String get legacyUib19313692e => 'Записанный по';

  @override
  String get legacyUi471b94d402 => 'Повторить';

  @override
  String get legacyUidb1c784524 => 'Ссылка';

  @override
  String get legacyUic9dc8442d5 => 'Ссылка (optional)';

  @override
  String get legacyUie3039b8476 => 'Ссылка (optional)';

  @override
  String get legacyUid8b2ee1dcd => 'Максимальная длина отметки 200';

  @override
  String get legacyUi7a8e2a362c =>
      'Рефераты должны быть 100 символов или менее.';

  @override
  String get legacyUi483e715402 => 'Опрощающие администраторы';

  @override
  String get legacyUif2b5787c06 => 'Обновить Панель управления';

  @override
  String get legacyUie75f05fced => 'Водители освежают';

  @override
  String get legacyUiebbc55f9ce => 'Остыть историю';

  @override
  String get legacyUid0512701b2 => 'Опростить инвентаризацию';

  @override
  String get legacyUif6cf59106a => 'Обновление сообщений';

  @override
  String get legacyUid7cb2b4eea => 'Рефрейд варианты отчетности';

  @override
  String get legacyUi323540a087 => 'Рефрейд настройки';

  @override
  String get legacyUiade15a52e2 => 'Остудить статус';

  @override
  String get legacyUie4d3b8b5ff => 'Рефрейдская команда';

  @override
  String get legacyUi12f92ceb6e => 'Очистить билеты';

  @override
  String get legacyUi3367ca735f => 'Освежающие сделки';

  @override
  String get legacyUi892f6f322d => 'Остудить пользователей';

  @override
  String get legacyUidf50facb6a => 'Остудить автомобили';

  @override
  String get legacyUid42d9c1932 => 'Обновление Widget';

  @override
  String get legacyUia844fcf834 => 'зарегистрированный';

  @override
  String get legacyUi9aba73febb => 'Зарегистрированный токен последний 10';

  @override
  String get legacyUic498221a5a => 'Дата регистрации';

  @override
  String get legacyUi20e264f6a1 => 'Свойства остановки';

  @override
  String get legacyUi62d14389b3 => 'Типы перезагрузки документов';

  @override
  String get legacyUia2653dac4a => 'Замечание';

  @override
  String get legacyUie963907dac => 'Удалить';

  @override
  String get legacyUi0fcc6594fc => 'Удалите привязанность';

  @override
  String get legacyUi48666118ca => 'Удаление метаданных ROW';

  @override
  String get legacyUif96ba1e583 =>
      'Удалить от этого водителя присвоение автомобиля?';

  @override
  String get legacyUi0165f7088a => 'обновления';

  @override
  String get legacyUib219a06163 => 'Восстановить автомобиль';

  @override
  String get legacyUi4913250b6c => 'Обновление ежегодного покрытия';

  @override
  String get legacyUif192fe3e94 => 'Обновление ежегодного покрытия?';

  @override
  String get legacyUi1cce449350 => 'Обновление до 100 автомобилей за один раз';

  @override
  String get legacyUi714c2b126f =>
      'За один раз можно обновить до 100 автомобилей.';

  @override
  String get legacyUibb47b991fe => 'Заявки на возобновление';

  @override
  String get legacyUiac2377c0dd => 'Репродукция Speed';

  @override
  String get legacyUi5cc45fda55 =>
      'Ответы будут появляться здесь, как только начнется разговор.';

  @override
  String get legacyUid7a41420c8 =>
      'Ответы будут появляться здесь, как только начнется разговор о билетах.';

  @override
  String get legacyUi1f21d9edca => 'Ответ слишком длинный.';

  @override
  String get legacyUi4c7c79f6a9 => 'Ответить сообщение необходимо.';

  @override
  String get legacyUic9e8dd4159 => 'Ответ был отправлен успешно.';

  @override
  String get legacyUi5ce1bacd48 => 'Ответить на отправку.';

  @override
  String get legacyUi49072e5767 => 'Ответить на вопрос (необусловленно)';

  @override
  String get legacyUi6e2c712363 => 'Отчет о проблеме';

  @override
  String get legacyUi0ca4fce136 => 'Тип отчета';

  @override
  String get legacyUi4857497af3 => 'Запросить новый ресет-линк';

  @override
  String get legacyUida30a140cc => 'Хотите обновить автомобиль?';

  @override
  String get legacyUic26bf60fed => 'Запрошенный';

  @override
  String get legacyUi1d3cb8a962 => 'Передайте код';

  @override
  String get legacyUi56553100b0 => 'Ресетируйте фильтры';

  @override
  String get legacyUibb02ea158c => 'Ресетировать ссылку или токен';

  @override
  String get legacyUi3ddc852b26 => 'Ресетировать Север';

  @override
  String get legacyUi5c4bc97ee5 => 'Сбросить пароль';

  @override
  String get legacyUi4f21821190 => 'Отвечал';

  @override
  String get legacyUi966ea65ee9 => 'Ответ Hex';

  @override
  String get legacyUi3585d7553d => 'Ресторан';

  @override
  String get legacyUiab6d02bfbb => 'Ограниченный вашим администратором';

  @override
  String get legacyUic7199d9e95 => 'Задержание';

  @override
  String get legacyUi9393bfa8e2 => 'Период содержания';

  @override
  String get legacyUibf1c27deea => 'Ретро загружающие валюты';

  @override
  String get legacyUi2e84dd3c7d => 'Ретро регистрация';

  @override
  String get legacyUic507a566fc => 'Точность геокодирования Reverse Geocoding';

  @override
  String get legacyUi7148d08646 => 'Риппл';

  @override
  String get legacyUic3f104d136 => 'Роль';

  @override
  String get legacyUib1b392607d => 'бега';

  @override
  String get legacyUi26c35575bf => 'Двигатель Run';

  @override
  String get legacyUiba51f0a9fa => 'Запустить поиск История';

  @override
  String get legacyUia84c30c93c => 'Бег чистки';

  @override
  String get legacyUibd4e4bc9f2 => 'Номер SIM';

  @override
  String get legacyUi135447fb8f => 'SIM только';

  @override
  String get legacyUi3454bbef7f => 'Поставщик SIM';

  @override
  String get legacyUi0366e95ddf => 'SIM Провайдер (опциональный)';

  @override
  String get legacyUi4636ab9e9a => 'SIM обновленная карта.';

  @override
  String get legacyUi12897d0b88 => 'SIM Статус';

  @override
  String get legacyUi1f4f5e7e3c => 'SMTP Профиль в Логине.';

  @override
  String get legacyUi7d08205aa6 => 'SMTP спасенных места';

  @override
  String get legacyUia70c3bcf1d => 'San Francisco';

  @override
  String get legacyUi340bbc7875 => 'Спутники';

  @override
  String get legacyUidb95397447 => 'Сберечь .km';

  @override
  String get legacyUifa2984b367 => 'Сохранить изменения';

  @override
  String get legacyUi78fe0922d6 => 'Спасти компанию';

  @override
  String get legacyUic6606cd51c => 'Спасти конфигурацию';

  @override
  String get legacyUi909bf3e807 => 'Сохранить профиль';

  @override
  String get legacyUif2f3d66a79 => 'Школа';

  @override
  String get legacyUid09c8bca28 => 'Поиск SIM номера…';

  @override
  String get legacyUiabddbf1811 => 'Поиск активных лог…';

  @override
  String get legacyUi9a99566535 => 'Поисковая деятельность…';

  @override
  String get legacyUi1321daf435 => 'Поиск назначенных водителей';

  @override
  String get legacyUie6ac2b6800 => 'Поиск выделенных транспортных средств';

  @override
  String get legacyUi3a97577679 => 'Поиск доступных водителей';

  @override
  String get legacyUiacd1382ab4 => 'Поиск доступных автомобилей';

  @override
  String get legacyUi03ef7546a9 => 'Поиск by IMEI…';

  @override
  String get legacyUia8854d5f97 => 'Поиск по коду…';

  @override
  String get legacyUi411482b8e7 =>
      'Поиск по дате, активности, кредитам, автомобилю…';

  @override
  String get legacyUi28abc0313d => 'Поиск по имени';

  @override
  String get legacyUi28f3d064ea => 'Поиск по названию или категории';

  @override
  String get legacyUi4120e178da => 'Поиск по названию или плите…';

  @override
  String get legacyUibb6cfd804d => 'Поиск по имени, электронной почте…';

  @override
  String get legacyUi1c1d641fe8 => 'Поиск по имени, плите, IMEI, или VIN';

  @override
  String get legacyUife32b8f32a => 'Поиск по имени, платье, IMEI…';

  @override
  String get legacyUibdc6551409 => 'Поиск по имени, плита, VIN, IMEI, SIM…';

  @override
  String get legacyUiba20cfd893 => 'Поиск по ссылке или admin…';

  @override
  String get legacyUi45b6baaad3 => 'Поиск ежедневных записей…';

  @override
  String get legacyUie43926680a => 'Поиск устройств Logs';

  @override
  String get legacyUi26eb1d222b => 'Поиск типа устройства…';

  @override
  String get legacyUi98110e65a0 => 'Поиск загруженных лог';

  @override
  String get legacyUi48225af1f4 => 'Поиск лог';

  @override
  String get legacyUi20f28ed35b => 'Поиск по имени, IMEI, SIM, тип';

  @override
  String get legacyUic60723c651 => 'Поиск имени, плита или IMEI';

  @override
  String get legacyUi3dadc5cddf =>
      'Поиск имя, имя пользователя, электронная почта, мобильный телефон, транспортное средство, платформу…';

  @override
  String get legacyUi0417c5f97b =>
      'Имя, имя пользователя, электронная почта, мобильный телефон…';

  @override
  String get legacyUi5196e5c8da => 'Поиск места или адреса…';

  @override
  String get legacyUic3290fb221 => 'Поиск места…';

  @override
  String get legacyUi60c8ce351b =>
      'Поиск планов, валюты, продолжительности, цены…';

  @override
  String get legacyUie5483c71e7 => 'Поиск поставщика…';

  @override
  String get legacyUi98e27d7b41 => 'Поиск ссылки, поставщик, контрагент…';

  @override
  String get legacyUidd77f6ecc1 =>
      'Поиск ссылки, поставщик, пользователь, транспортное средство';

  @override
  String get legacyUi0066a752cb => 'Поиск маршрутов по названию';

  @override
  String get legacyUi502e6eaf2c => 'Поиск Датчики';

  @override
  String get legacyUi0cfffb61af => 'Поиск Датчики…';

  @override
  String get legacyUi233ad2b14f => 'Поиск по теме, номеру, статусу';

  @override
  String get legacyUid320d41a03 => 'Поиск билетов';

  @override
  String get legacyUi65da39d5f0 => 'Поиск транзакций…';

  @override
  String get legacyUi25dfae4e3a => 'Поиск трипс';

  @override
  String get legacyUida80ead473 => 'Поиск не связанных пользователей…';

  @override
  String get legacyUie5b2404515 => 'Поиск пользователей, транспортных средств…';

  @override
  String get legacyUi8cdc4c0930 => 'Поиск Users…';

  @override
  String get legacyUi2e4b72c10c => 'Поиск транспортного средства';

  @override
  String get legacyUi1bd54471c2 => 'Поиск автомобилей событий…';

  @override
  String get legacyUiba537c59ae =>
      'Поиск транспортного средства, платы, VIN, IMEI, SIM, пользователь…';

  @override
  String get legacyUi4a54a9e6db =>
      'Поиск транспортного средства, платы, VIN, IMEI, SIM…';

  @override
  String get legacyUi5780b5d6bf => 'Поиск Транспорт';

  @override
  String get legacyUi50efae1b5f =>
      'Поиск автомобилей по названию, плату, плану…';

  @override
  String get legacyUib09b43245d => 'Поиск Транспорт…';

  @override
  String get legacyUif54fbca187 => 'Поиск…';

  @override
  String get legacyUifaaee5e23e => 'Выбрать SIM';

  @override
  String get legacyUi69cc521201 => 'Выберите страну';

  @override
  String get legacyUi400a58f1cc => 'Выберите диапазон для загрузки истории.';

  @override
  String get legacyUie216b735f0 => 'Сначала выберите пользователя.';

  @override
  String get legacyUie965317576 => 'Сначала выберите автомобиль.';

  @override
  String get legacyUia72bd23c12 =>
      'Выберите транспортное средство, порог остановки и временный диапазон даты.';

  @override
  String get legacyUi29c9360313 => 'Выберите администратора';

  @override
  String get legacyUi8a152d2c3f =>
      'Выберите хотя бы один возобновляемый автомобиль';

  @override
  String get legacyUi5573da8514 => 'Выбрать минимум one Транспорт';

  @override
  String get legacyUi42303635fc => 'Выбрать Город';

  @override
  String get legacyUi9915f6e5c2 => 'Выбираем цвет';

  @override
  String get legacyUia96ce92893 => 'Выберите командный храм';

  @override
  String get legacyUi59ee76bad1 => 'Выбрать Страна';

  @override
  String get legacyUi74c388ab91 => 'Выберите временной диапазон даты';

  @override
  String get legacyUi46bfa11b12 => 'Выбрать Тип устройства';

  @override
  String get legacyUidba2e6bd04 => 'Выберите тип документа';

  @override
  String get legacyUi386f8ba9d0 => 'Выберите первичный пользователь';

  @override
  String get legacyUic7a9e8ea6a => 'Выбор поставщика';

  @override
  String get legacyUib350802ae1 => 'Выбрать Регион';

  @override
  String get legacyUi905d012288 => 'Выбрать Тип';

  @override
  String get legacyUib8a1d9de7d => 'Выберите пользователя';

  @override
  String get legacyUie574e3a29d =>
      'Выбираем автомобили с одной и той же валютой';

  @override
  String get legacyUi07f0f61db9 => 'Выбранный файл пуст.';

  @override
  String get legacyUi9bc2575c39 => 'Отправить';

  @override
  String get legacyUi0ad7c21624 => 'Отправить команду';

  @override
  String get legacyUi9b48248439 => 'Отправить команду, чтобы увидеть историю.';

  @override
  String get legacyUi724aa54b02 => 'Отправить команду на автомобиль?';

  @override
  String get legacyUic70a890d14 => 'Отправить сообщение';

  @override
  String get legacyUia89d641794 => 'Отправить запрос';

  @override
  String get legacyUib8ec554332 => 'Отправить ресет-линк';

  @override
  String get legacyUi1aba33d6c2 => 'Отправить тест';

  @override
  String get legacyUifc552c754d => 'Отправить тест электронной почты';

  @override
  String get legacyUi17b874d289 => 'Передача';

  @override
  String get legacyUi679e8f61b9 => 'Название отправителя';

  @override
  String get legacyUi73dcba5635 => 'История сенсорной';

  @override
  String get legacyUia14460cfb3 => 'Датчик истории диапазона';

  @override
  String get legacyUia9bc44292f => 'Датчик действий';

  @override
  String get legacyUi18d80b838f => 'Сенсор был удален.';

  @override
  String get legacyUi711bf35988 => 'Датчики';

  @override
  String get legacyUi48380dd0e2 => 'Сенсоры недоступны';

  @override
  String get legacyUi35f49dcfbf => 'СЕНТ';

  @override
  String get legacyUi2d7bb03171 =>
      'Отправляемые команды и ответы устройств появляются здесь.';

  @override
  String get legacyUi1d5d1effa9 => 'Сервер URL';

  @override
  String get legacyUif85e6f1bdc => 'Сервер Uptime';

  @override
  String get legacyUi10802e852c => 'Сервер Время';

  @override
  String get legacyUi7ef53dd844 =>
      'Срок службы должен последовать за регистрацией.';

  @override
  String get legacyUi2ad34ef4cf => 'План обслуживания';

  @override
  String get legacyUi2bacd5f581 => 'Сервис начинается';

  @override
  String get legacyUiaa02a8d843 => 'Установка двигателя часов';

  @override
  String get legacyUi837c0d47b5 => 'Настройка одометра';

  @override
  String get legacyUiaef97bb06a => 'Настройки спасаются';

  @override
  String get legacyUi96a0dc481b => 'Шопинг';

  @override
  String get legacyUi5e65ca08ed => 'Короткое название';

  @override
  String get legacyUi4c742d5133 => 'Показать Geofence';

  @override
  String get legacyUi5abbf34ba3 => 'Показать историю';

  @override
  String get legacyUi8268618610 =>
      'Показать анимированный пульс вокруг бегущих автомобилей';

  @override
  String get legacyUi25911d48e0 => 'Покажите больше';

  @override
  String get legacyUi50b47f1483 => 'Показать точки маркеров интересов';

  @override
  String get legacyUib7f93469b9 => 'Просмотр маршрута Trail';

  @override
  String get legacyUi510904927e =>
      'Показать имя автомобиля рядом с иконой на карте';

  @override
  String get legacyUi6e61e47d5c =>
      'Показано на темном фоне. PNG, JPG, SVG и WEBP. Макс 5 MB.';

  @override
  String get legacyUi39e4052ecf =>
      'Показаны на светлых фонах. PNG, JPG, SVG и WEBP. Макс 5 MB.';

  @override
  String get legacyUi894bc414e6 => 'Подписи';

  @override
  String get legacyUi69c2037890 => 'Корабль конец';

  @override
  String get legacyUia8522e4c9d => 'Скип старт';

  @override
  String get legacyUi33dcec9ce4 => 'медленно';

  @override
  String get legacyUicf606d0913 => 'медленнее';

  @override
  String get legacyUi339c1ea94b => 'Социальные левые';

  @override
  String get legacyUi3db7211438 => 'SIM карточки';

  @override
  String get legacyUi66758a74bc => 'Черные администраторы';

  @override
  String get legacyUi3655295cb4 => 'Черные устройства';

  @override
  String get legacyUi3a21e72182 => 'Черные водители';

  @override
  String get legacyUi1e891a0102 => 'Черная команда';

  @override
  String get legacyUi6d1ba980e8 => 'Черные пользователи';

  @override
  String get legacyUi2512bda9e7 => 'Черные автомобили';

  @override
  String get legacyUi6da13addb0 => 'Источник';

  @override
  String get legacyUi6ace449732 => 'Южный';

  @override
  String get legacyUi2d2cb022bc => 'Скорость';

  @override
  String get legacyUi8a14aeec13 => 'Скорость мультипликатора';

  @override
  String get legacyUid6a0aaa660 => 'Скорость вариации';

  @override
  String get legacyUi09a7707087 => 'Начать вручную';

  @override
  String get legacyUi7e244fee11 =>
      'Время начала должно быть до времени окончания.';

  @override
  String get legacyUia725020675 => 'Регион';

  @override
  String get legacyUi4e5c9805af => 'Регион (optional)';

  @override
  String get legacyUic01247416e => 'Регион обязательно';

  @override
  String get legacyUiedde30a0b6 => 'Статус ';

  @override
  String get legacyUia0539c7e7a =>
      'Распределение состояния не доступно для этого диапазона.';

  @override
  String get legacyUie4fe064446 => 'Остановить минуты';

  @override
  String get legacyUif32715a2f1 => 'Маркер остановки';

  @override
  String get legacyUi5ca845e914 => 'Улица, здание, территория…';

  @override
  String get legacyUi4d08ec5874 => 'Стрип';

  @override
  String get legacyUi8de713bd12 => 'Под пользователями';

  @override
  String get legacyUi97a0373212 => 'Под пользователем создается.';

  @override
  String get legacyUi5cae4f427b => 'Под пользователем удалено.';

  @override
  String get legacyUi2cc74ff5c3 => 'Под пользовательским именем';

  @override
  String get legacyUie44d50f72d => 'Под пользователем обновлено.';

  @override
  String get legacyUibd3159ff21 => 'Предмет необходим для этого.';

  @override
  String get legacyUi6844979e4f =>
      'Предмет должен содержать как минимум одну букву или число.';

  @override
  String get legacyUid6981f7476 => 'Подписывайте';

  @override
  String get legacyUia547aab586 =>
      'Подписывайтесь на обновления электронной почты';

  @override
  String get legacyUid7932a2917 => 'Успешно';

  @override
  String get legacyUib879505819 => 'Билет поддержки';

  @override
  String get legacyUi848eed0fbd => 'Tags';

  @override
  String get legacyUi8c7e01ee22 => 'Tags (кома разделена на две части)';

  @override
  String get legacyUi1df356a49e =>
      'Нажмите на карту или введите координаты, чтобы разместить POI.';

  @override
  String get legacyUi61ad50a9b9 => 'Цель';

  @override
  String get legacyUi78560d88ef => 'Команда активировалась';

  @override
  String get legacyUid8f82f6030 => 'Команда Действия';

  @override
  String get legacyUi8aef227384 => 'Команда была деактивирована.';

  @override
  String get legacyUi72df525608 => 'Создана команда членов.';

  @override
  String get legacyUi07fed9d9b3 => 'Обновленная команда.';

  @override
  String get legacyUi0194c31b6d => 'Групповые разрешения обновлены';

  @override
  String get legacyUi6730423d83 => 'Телеметрические детали';

  @override
  String get legacyUieef4095d19 => 'Телеметрические журналы';

  @override
  String get legacyUif8d42e6122 => 'Телеметрический диапазон дат';

  @override
  String get legacyUi3ec1ae061c => 'Храмовый';

  @override
  String get legacyUi7200f86ae5 => 'Тест мобильного push';

  @override
  String get legacyUi8b9bbdf230 => 'Тест push';

  @override
  String get legacyUi8135cd8fa3 =>
      'Клиент может создать новый запрос. Услуги по обслуживанию транспортных средств не продлеваются.';

  @override
  String get legacyUidc46c2859b => 'Ссылка автоматически истекает.';

  @override
  String get legacyUic77eaa41ef =>
      'Организация, которой управляет этот администратор, находится в пределах OpenVTS.';

  @override
  String get legacyUi461197e42e =>
      'Организация, к которой принадлежит этот пользователь, находится в пределах OpenVTS.';

  @override
  String get legacyUia491398fbb =>
      'Ответ обзора пока не включает точки диаграммы.';

  @override
  String get legacyUi214cddfadb =>
      'Ответ на обзор пока не включает в себя новые автомобили.';

  @override
  String get legacyUi9e4a7b1c4c =>
      'Каталог разрешений недоступен. Редактирование является инвалидом.';

  @override
  String get legacyUiac4a475bbb =>
      'Сервер вернул каталог разрешений, который не поддерживается. Редактирование является инвалидом.';

  @override
  String get legacyUi8895c1d4b6 =>
      'Загрузка закончилась, но новое фото профиля не было возвращено сервером.';

  @override
  String get legacyUidbc2f6bd85 =>
      'На данный момент нет доступных предупреждений.';

  @override
  String get legacyUi9b519b14b9 => 'В этот день нет событий';

  @override
  String get legacyUi354cfe028c =>
      'Эти изменения предоставляют глобальный доступ или удаляют его. Применить их к этому члену команды?';

  @override
  String get legacyUi0f6cc3a89c => 'В этом месяце';

  @override
  String get legacyUi77528c94d9 => 'В этом году';

  @override
  String get legacyUi951f495b34 => 'Такие действия нельзя отменить.';

  @override
  String get legacyUi9b646010b8 => 'Этот тип файла не разрешен.';

  @override
  String get legacyUi1b4785331d => 'В этом месяце';

  @override
  String get legacyUi0e606e3993 =>
      'У этой сбереженной панели пока нет виджетов.';

  @override
  String get legacyUi1e191e95f4 => 'Этот билет закрыт.';

  @override
  String get legacyUi8866cb1e0a =>
      'Это использует один кредитный счет, когда автомобиль имеет право.';

  @override
  String get legacyUi7b72883e07 => 'На этой неделе';

  @override
  String get legacyUi261bd2f51b => 'Билет на беседу';

  @override
  String get legacyUie1b858991f => 'Билет был создан.';

  @override
  String get legacyUi61322c9a86 => 'Билет Подробности';

  @override
  String get legacyUif1e8e34245 => 'Подробности билетов не доступны';

  @override
  String get legacyUiaa27494c39 => 'Обновленный статус билета.';

  @override
  String get legacyUiedcd363083 => 'Время вышло';

  @override
  String get legacyUi768e0c1c69 => 'Заголовок';

  @override
  String get legacyUie39bf0152d => 'Сегодня расстояние';

  @override
  String get legacyUif43482f042 => 'Сегодня в Англии. Часы';

  @override
  String get legacyUi7adacb5405 => 'Создать статус';

  @override
  String get legacyUi6d91e0bb03 => 'толерантности';

  @override
  String get legacyUid1bbcb6c01 => 'Толерантность к нему (метров)';

  @override
  String get legacyUi63cfb27f40 => 'топ клиенты';

  @override
  String get legacyUibc6debbc28 => 'Топ-исполняющие активы';

  @override
  String get legacyUib25928c699 => 'Всего';

  @override
  String get legacyUia672e7faed => 'Полный ангел . Часы';

  @override
  String get legacyUie9511a6560 => 'Полностью полученный';

  @override
  String get legacyUia028fce203 => 'Всего пользователей';

  @override
  String get legacyUi5bcce6c936 => 'Все Транспорт';

  @override
  String get legacyUi7b777b27e0 => 'Общий объем двигателя часов';

  @override
  String get legacyUi8578188376 => 'Полный лог';

  @override
  String get legacyUi0538b10824 => 'Трактор QR';

  @override
  String get legacyUi070fb0b6ea => 'Track link удален.';

  @override
  String get legacyUief1f899cb2 => 'Детали сделки';

  @override
  String get legacyUi06d8ffe653 => 'Идентификатор транзакции';

  @override
  String get legacyUi105b1510d9 =>
      'Транзакционная активность будет появляться здесь, когда она будет доступна.';

  @override
  String get legacyUid016e453e5 => 'Детали сделки';

  @override
  String get legacyUiab39260fea => 'переходные';

  @override
  String get legacyUic10d76c9a4 => 'Транспорт';

  @override
  String get legacyUie82c27ca1d => 'Trip отменена';

  @override
  String get legacyUi4a9e77914e => 'Попробуйте другое название или тарелку.';

  @override
  String get legacyUi4e653834fa => 'Попробуйте поиск или фильтр.';

  @override
  String get legacyUi39d6420eaa => 'Попробуйте другой поисковый термин';

  @override
  String get legacyUi0ba628a33e => 'Попробуйте другой поисковый термин.';

  @override
  String get legacyUi10239b38b5 =>
      'Попробуйте скорректировать текущие фильтры или поисковый запрос.';

  @override
  String get legacyUi2253479cff => 'Попробуйте скорректировать свои фильтры.';

  @override
  String get legacyUie3f4c649b5 => 'Попробуйте другое имя или номер плиты.';

  @override
  String get legacyUi10f570e880 =>
      'Попробуйте изменить фильтры или поисковый запрос.';

  @override
  String get legacyUif28432df1f => 'Попробуйте поменять фильтры.';

  @override
  String get legacyUi3c86b09439 => 'Попробуйте изменить поиск или фильтры.';

  @override
  String get legacyUi0ba0bd18bf =>
      'Попробуйте очистить фильтры поиска или статуса.';

  @override
  String get legacyUi7a2fe508f6 =>
      'Попробуйте его освежить. Если это сохраняется, у вашей учетной записи могут еще не быть предпочтения уведомлений.';

  @override
  String get legacyUia0b470cb00 => 'Twitter / X';

  @override
  String get legacyUi8981df4d6a => 'Twitter/X';

  @override
  String get legacyUi3deb745651 => 'Тип';

  @override
  String get legacyUie298b0ec36 => 'Тип ';

  @override
  String get legacyUi4b3072dd4e => 'Тип команд Payload';

  @override
  String get legacyUi5712bb4ea1 => 'Тип ручной';

  @override
  String get legacyUi968be8d576 => 'Невозможно изменить пароль.';

  @override
  String get legacyUi1da33a6b30 => 'Невозможно переместить города.';

  @override
  String get legacyUia4c5468d38 => 'Невозможно заполнить детали компании.';

  @override
  String get legacyUicbae41853b => 'Невозможно загрузить варианты формы.';

  @override
  String get legacyUid06763ac1a => 'Невозможно перегрузить государства.';

  @override
  String get legacyUia471ebf750 => 'Невозможно загрузить пользователей.';

  @override
  String get legacyUibf0bc28bdb =>
      'Невозможно перегрузить транспортные средства.';

  @override
  String get legacyUid73d7a7c96 => 'Невозможно Открыто Файл.';

  @override
  String get legacyUi8ace6e9280 => 'Невозможно открыть пикер изображения.';

  @override
  String get legacyUidcbaa0588e =>
      'Невозможно открыть навигацию для этого транспортного средства.';

  @override
  String get legacyUi14fdbab84b => 'Невозможно открыть это прикрепление.';

  @override
  String get legacyUia457295e9f => 'Невозможно прочесть выбранное изображение.';

  @override
  String get legacyUi9e97e5bfed => 'Невозможно освежить пользователей.';

  @override
  String get legacyUi800f200671 => 'Невозможно обновить статус.';

  @override
  String get legacyUice1c9c972b => 'Невозможно обновить статус члена команды.';

  @override
  String get legacyUib5f12c7d4f => 'Невозможно обновить члена команды.';

  @override
  String get legacyUia046b8ac56 => 'Не удалось обновить сервер URL.';

  @override
  String get legacyUi896bfd3a9a => 'Непризнанный';

  @override
  String get legacyUi7be6acc7f8 => 'Неутомимый пользователь ?';

  @override
  String get legacyUi05027a8753 => 'Непризнанный пользователь';

  @override
  String get legacyUi2d5a96092e => 'Непризнанный автомобиль';

  @override
  String get legacyUi39fc721248 => 'Отменить';

  @override
  String get legacyUice77c2f42c => 'уникальный код';

  @override
  String get legacyUif6b935ab33 => 'единица';

  @override
  String get legacyUi07b032b56f => 'Не читать';

  @override
  String get legacyUi100cb4d890 => 'Не поддерживаемый тип файла.';

  @override
  String get legacyUicb9925a338 =>
      'Не поддерживаемый формат. Используйте PNG, JPG, JPEG или WEBP.';

  @override
  String get legacyUi99974d3476 => 'Не поддерживаемые виды';

  @override
  String get legacyUieb27a190c0 => 'Непроверенный';

  @override
  String get legacyUi61dcf34e70 => 'Обновить Пароль';

  @override
  String get legacyUieae1f5caf5 => 'Обновление статуса';

  @override
  String get legacyUif2f8570ddd => 'обновлено';

  @override
  String get legacyUi22714274a4 => 'Обновленный в';

  @override
  String get legacyUi8bdf057f91 => 'Загрузить';

  @override
  String get legacyUi9e2628eec4 => 'Загрузить Документ';

  @override
  String get legacyUidcad7d982a => 'Загрузите документ для начала.';

  @override
  String get legacyUi73183a7050 => 'Загрузить Документ';

  @override
  String get legacyUid714896782 => 'Загрузить документы для этого автомобиля.';

  @override
  String get legacyUi4b87ccd949 =>
      'Загрузить файлы водителя, такие как лицензии или доказательства личности.';

  @override
  String get legacyUi6aafa80cab => 'Успех';

  @override
  String get legacyUif1f71137de => 'Используйте сильный, уникальный пароль';

  @override
  String get legacyUid81b6af542 => 'Используйте все';

  @override
  String get legacyUi5895bc72eb =>
      'Используется для региональных дефолтов, таких как валюта, часовой пояс и маршрутизация.';

  @override
  String get legacyUi81c9245d46 => 'Билеты пользователя';

  @override
  String get legacyUi81939432dd => 'Пользовательские действия';

  @override
  String get legacyUi0abfc13cb8 => 'Пользователь присвоенный .';

  @override
  String get legacyUi6188702f9e => 'Пользователь создал и выбирал';

  @override
  String get legacyUi0ba72d0bce => 'Пользователь удален';

  @override
  String get legacyUi8fd72dd6f9 => 'Потребитель требует';

  @override
  String get legacyUi5ed13310cc => 'Потребитель должен быть.';

  @override
  String get legacyUib0b238b57a => 'Пользовательские права обновлены';

  @override
  String get legacyUia42cd2f9d5 => 'Пользователь не выдан.';

  @override
  String get legacyUi2355aced23 => 'Пользователь обновляет';

  @override
  String get legacyUi84c29015de => 'Имя пользователя';

  @override
  String get legacyUib1974b83bc => 'Имя пользователя (опциональное)';

  @override
  String get legacyUi2c7ab350b3 => 'Эл. почта или имя пользователя';

  @override
  String get legacyUi73dbef356e => 'VIN (неофициально)';

  @override
  String get legacyUi39852971ee => 'VIN номер';

  @override
  String get legacyUia4aefa35c3 => 'действительный';

  @override
  String get legacyUi8dce170de2 => 'Значение';

  @override
  String get legacyUi7bac966778 => 'Автомобиль / План';

  @override
  String get legacyUi43188a5960 => 'Детали автомобильного события';

  @override
  String get legacyUi2d80c33ed3 => 'Автомобильные события';

  @override
  String get legacyUi4d461104bf => 'Автомобиль истекает';

  @override
  String get legacyUi9e47ccbff4 =>
      'Для загрузки событий требуется транспортное средство IMEI.';

  @override
  String get legacyUi2b51e72835 =>
      'Для зарядки датчиков требуется транспортное средство IMEI.';

  @override
  String get legacyUief04c2235a =>
      'Для загрузки телеметрических дневников требуется транспортное средство IMEI.';

  @override
  String get legacyUi62dc158d0e => 'Автомобильная маркировка';

  @override
  String get legacyUicb4e4154e4 => 'Автомобиль Цель';

  @override
  String get legacyUi92dc53a1bc => 'Транспорт Имя';

  @override
  String get legacyUi441399c250 => 'Выбор транспортного средства';

  @override
  String get legacyUi2d6ca00998 => 'Тип транспорта';

  @override
  String get legacyUi5c931770ef => 'Транспортные средства действия';

  @override
  String get legacyUi6ac26355c9 =>
      'Активность автомобиля и системные журналы будут отображаться здесь.';

  @override
  String get legacyUi4e4942337f => 'Автомобиль и план';

  @override
  String get legacyUi6ec60a25f7 => 'Автомобиль был выдан.';

  @override
  String get legacyUia31471cef9 =>
      'Обновление или обновление автомобиля будут представлены здесь.';

  @override
  String get legacyUib7975a2537 => 'Транспорт удалено.';

  @override
  String get legacyUiff47117f38 => 'Сведения о машине';

  @override
  String get legacyUia1fbfba50c => 'Детали транспортных средств недоступны.';

  @override
  String get legacyUi79c500fa20 => 'Автомобиль событий дата range';

  @override
  String get legacyUie981db4fa0 => 'События автомобилей будут показаны здесь.';

  @override
  String get legacyUi7eefc642f4 => 'Группа транспортных средств';

  @override
  String get legacyUi5cd0230ee5 => 'Не хватает идентификатора автомобиля.';

  @override
  String get legacyUi39ea43c097 =>
      'Идентификационный номер транспортного средства';

  @override
  String get legacyUida83429197 => 'Транспорт Имя';

  @override
  String get legacyUi750a5503ac => 'Позиция автомобиля';

  @override
  String get legacyUi40a1e7dd80 => 'Регистрация автомобиля недоступна.';

  @override
  String get legacyUi686853d97d => 'Автомобиль подносят оплату подали';

  @override
  String get legacyUie1071916e2 => 'Автомобиль обновлен по регистрации.';

  @override
  String get legacyUibf31403ac2 => 'Автомобиль Область';

  @override
  String get legacyUi3c760a5151 => 'Автомобильный сервис';

  @override
  String get legacyUi9aafada9ec =>
      'Ревизионная служба автомобиля недоступна. Перезагрузить перед редактированием.';

  @override
  String get legacyUia0d9ad9324 => 'Автомобильный сервис обновлен';

  @override
  String get legacyUi97d4120359 => 'Автомобильные услуги';

  @override
  String get legacyUif9709ba7c4 =>
      'Автоматически обновляется телеметрия автомобилей. Ручное завершение доступно только для текущей остановки.';

  @override
  String get legacyUi9644381920 => 'Тип транспорта';

  @override
  String get legacyUi8b26242493 => 'Тип фильтра автомобиля';

  @override
  String get legacyUi2a37343d0a => 'Автомобиль не поддан.';

  @override
  String get legacyUif28657d034 => 'Автомобиль недоступен';

  @override
  String get legacyUi917981e400 => 'Автомобиль обновлен';

  @override
  String get legacyUi02236966b5 => 'Затронутые транспортные средства';

  @override
  String get legacyUi776abb6631 => 'Транспорт assigned';

  @override
  String get legacyUi433457e28d => 'Автомобили не могут быть загружены.';

  @override
  String get legacyUi03128bed90 => 'Проверка';

  @override
  String get legacyUiaed3b8c6a7 => 'проверенный';

  @override
  String get legacyUidda6ac27b9 => 'Проверяем';

  @override
  String get legacyUi69bd4ef9fb => 'Просмотр';

  @override
  String get legacyUi5b9306d29c => 'Вид платежей';

  @override
  String get legacyUie3c9374cd6 => 'Посмотреть все трипсы';

  @override
  String get legacyUib1614cb4e6 => 'Смотреть / скачать';

  @override
  String get legacyUi1b6cc58781 => 'Нарушения по тяжести';

  @override
  String get legacyUi1fe59390ac => 'Видимый';

  @override
  String get legacyUi4fc5a421da => 'Видимо для Admin';

  @override
  String get legacyUi1448afee1d => 'Видимый для водителя';

  @override
  String get legacyUib60862f485 => 'кошелек';

  @override
  String get legacyUic4fe2a7498 => 'WEB Пуш';

  @override
  String get legacyUi2e8a57cc5c => 'Веб-сайт';

  @override
  String get legacyUib32233ad82 => 'Веб-сайт URL';

  @override
  String get legacyUica976c5dc6 => 'Недельное сравнение';

  @override
  String get legacyUidd322f2dc7 => 'Западный';

  @override
  String get legacyUib336fc5587 => 'WhatsApp';

  @override
  String get legacyUi16ec75e229 => 'Кого получатели видят в почтовом ящике.';

  @override
  String get legacyUi682d44be54 => 'С устройством';

  @override
  String get legacyUi0a58e1d0a2 => 'Напишите ответ';

  @override
  String get legacyUi126cd2cd36 => 'Напишите ответ…';

  @override
  String get legacyUib58c0082b4 => 'Все вы пойманы.';

  @override
  String get legacyUi558865a16f => 'YouTube';

  @override
  String get legacyUid3639ca4df =>
      'У вашей учетной записи нет разрешения на просмотр этого раздела.';

  @override
  String get legacyUice100fe123 =>
      'Ваши изменения будут потеряны. Такие действия нельзя отменить.';

  @override
  String get legacyUi9b3cbed5c4 => 'Масштаб';

  @override
  String get legacyUi4fc05f2763 => 'Zoom в';

  @override
  String get legacyUia4ae4b24a1 => 'Zoom Out';

  @override
  String get legacyUib6958e3c52 => 'apikey или пользовательское имя';

  @override
  String get legacyUib5f203a910 => 'СМД';

  @override
  String get legacyUif05135d639 => 'Страхование, разрешение';

  @override
  String get legacyUid127ec8ef2 => 'jane@company.com';

  @override
  String get legacyUi216fb6179a => 'km/h, C, V';

  @override
  String get legacyUi7252f9e8d5 => 'Последние 7 дней';

  @override
  String get legacyUibbdead93fb =>
      'Лицензия, удостоверение личности, разрешение';

  @override
  String get legacyUid7cb0327fd => 'Лицензия, страхование';

  @override
  String get legacyUica62660225 => 'noreply@example.com';

  @override
  String get legacyUid043e53c7d => 'Ковчег';

  @override
  String get legacyUi11c8ce1244 => 'recipient@example.com';

  @override
  String get legacyUi4b329f8934 => 'Скорость, топливо';

  @override
  String get legacyUi65e012062c => 'support@example.com';

  @override
  String get legacyUi0bd41b4761 => 'В этом месяце';

  @override
  String get legacyUie92d4d638a => 'ВК / МО';

  @override
  String get legacyUia126722ec0 => 'Нужно внимание';

  @override
  String get legacyUi51eab2420d => 'Диспетчерские действия';

  @override
  String get legacyUi8bdea32153 => 'Пока нет активности.';

  @override
  String get legacyUi05e3a866c3 =>
      'Расписание было сохранено, но некоторые поездки не могли быть созданы.';

  @override
  String get legacyUi2924d70976 => 'Дата только';

  @override
  String get legacyUi63f39eeeb7 => 'фиксированное время';

  @override
  String get legacyUi6930391c64 => 'Время замка';

  @override
  String get legacyUi601d153162 => 'Многодневный';

  @override
  String get legacyUif61eadaf15 => 'В процессе';

  @override
  String get legacyUia1bf92eff4 => 'Отменить';

  @override
  String get legacyUic7dfb6f1d9 => 'Пауза';

  @override
  String get legacyUi90303d8df2 => 'закончилась';

  @override
  String get legacyUi59f1111618 => 'На трип';

  @override
  String get legacyUi2b613fb829 => 'Нет назначения';

  @override
  String get legacyUib564001a58 => 'Пропущенный';

  @override
  String get legacyUi736d1eee8e => 'Неактивное транспортное средство';

  @override
  String get legacyUif4330844fd => 'Автомобиль заблокирован';

  @override
  String get legacyUiabf81c35d4 => 'Водитель нужен';

  @override
  String get legacyUi2c9c1f7914 => 'недоступна';

  @override
  String get legacyUi8e9f1d6e54 => 'Не начали';

  @override
  String get legacyUi4310ed540c => 'поздним';

  @override
  String get legacyUiaccac60339 => 'Водитель исключения';

  @override
  String get legacyUi6b535fa681 => 'Нет Телеметрия';

  @override
  String get legacyUi38a9e21ed9 => 'маршрут отклонения';

  @override
  String get legacyUi1f5a1abf2f => 'полной';

  @override
  String get legacyUi5a436b7939 => 'Добавить замечание';

  @override
  String get legacyUi65c821a596 => 'В эфире';

  @override
  String get legacyUi189cc40c22 => 'Постоянно';

  @override
  String get legacyUi41c8e43d9e => 'Автомобиль GPS';

  @override
  String get legacyUic1220e845b => 'Флот менеджер';

  @override
  String get legacyUi601f5ff70b => 'Система автоматизации';

  @override
  String get legacyUi8b57ec8c92 => 'Задание создано';

  @override
  String get legacyUi368e5b125f => 'Признанная миссия';

  @override
  String get legacyUid00c8926f5 => 'Автомобиль Trip стартовал';

  @override
  String get legacyUic4b75c3924 => 'Автомобиль Trip завершен';

  @override
  String get legacyUif98c835c4f => 'Водитель Trip завершил';

  @override
  String get legacyUi4bb573b356 => 'Автомобиль приехал';

  @override
  String get legacyUi52cd528ad4 => 'Автомобиль остановить закончен';

  @override
  String get legacyUicf338ebe5c => 'Завершить вождение автозапчастей';

  @override
  String get legacyUi7ef2940c95 => 'Начинается отклонение маршрута';

  @override
  String get legacyUi55d93aed45 => 'Отклонение от маршрута очищено';

  @override
  String get legacyUi654c568718 => 'Телеметрия не начинается';

  @override
  String get legacyUi66676d64b0 => 'Телеметрия не очищается';

  @override
  String get legacyUi2a398797b5 => 'Обыск начался';

  @override
  String get legacyUif7d315eb62 => 'Высокая скорость очистки';

  @override
  String get legacyUia22d66c857 => 'Прибыли';

  @override
  String get legacyUi5a000ad7bd => 'Скачать';

  @override
  String get legacyUi4028c0c8b4 => 'Не доступно';

  @override
  String get legacyUi5f174de1cc => 'Доказательство';

  @override
  String get legacyUi4e91ee6122 => 'Счетная карта Тимофея';

  @override
  String get legacyUi4dda6a4505 => 'Все трипсы';

  @override
  String get legacyUi523baab918 => 'предстоящий';

  @override
  String get legacyUicc6e7b6a29 => 'Задержка';

  @override
  String get legacyUie9fab1cf3a => 'В срок завершенные трипсы';

  @override
  String get legacyUibbb47a7157 => 'В процентах времени';

  @override
  String get legacyUi944b223791 => 'Расстояние км';

  @override
  String get legacyUi7c9352eed6 =>
      'Короткое сообщение будет отправлено с помощью текущего SMTP config.';

  @override
  String get legacyUid173234df0 =>
      'ACC означает Wire/ACC. Motion означает «Motion Fallback».';

  @override
  String get legacyUi598ed2889b => 'Разрешения на доступ';

  @override
  String get legacyUi9a6d95b0c5 => 'Активный аккаунт';

  @override
  String get legacyUi8d00c06a55 =>
      'Активность, событие автомобиля и журналы телеметрии';

  @override
  String get legacyUi61cc55aa04 => 'Добавить';

  @override
  String get legacyUiee01d7c402 => 'Добавить нового администратора';

  @override
  String get legacyUib9b1e23f27 => 'Добавить нового пользователя';

  @override
  String get legacyUif2f8674f8a => 'Добавьте новый автомобиль';

  @override
  String get legacyUi23a75918ab => 'Усыновление и рост';

  @override
  String get legacyUi80643ec204 => 'Развитая чистка';

  @override
  String get legacyUicf963e5241 => 'Развитые фильтры';

  @override
  String get legacyUi3aea7b29d9 =>
      'Расширенные функции отчетности не доступны в публичном демо. Войдите с учетной записью OpenVTS для запуска, страницы, визуализации и экспорта отчетов о флоте.';

  @override
  String get legacyUi056677c12f => 'Предупреждение о тяжести';

  @override
  String get legacyUif89ae580e8 => 'Все актеры';

  @override
  String get legacyUiaeae2d71be => 'Все предупреждения';

  @override
  String get legacyUic0e8e58c1a => 'Все источники';

  @override
  String get legacyUic1cbbe0c5d => 'Разрешенное отклонение';

  @override
  String get legacyUi826499f6b1 =>
      'Ежегодный охват и обслуживание клиентов отделены.';

  @override
  String get legacyUi40e69b5db3 => 'Присвоенное транспортное средство';

  @override
  String get legacyUi6771ade6e8 => 'Вложения';

  @override
  String get legacyUi52b258c824 =>
      'Коротко опишите проблему и приложите файлы, если это необходимо.';

  @override
  String get legacyUi2f3b5c55bc => 'Браузер';

  @override
  String get legacyUi00189ab9b2 => 'CSV храма';

  @override
  String get legacyUi19db82215d =>
      'Измените пароль, чтобы обеспечить доступ к учетной записи.';

  @override
  String get legacyUi3f657f29e6 => 'Выберите новый пароль';

  @override
  String get legacyUicbd1538094 =>
      'Выберите, как сигнализируют о автомобилях, происшествиях с превышенной скоростью и геофенси-событиях.';

  @override
  String get legacyUic7cd13c042 =>
      'Выберите страницы и отчеты, доступные этому пользователю. Изменения также ограничивают доступ, который они могут предоставить субпользователям.';

  @override
  String get legacyUibe10f5c042 =>
      'Выберите, что этот член может просматривать, редактировать и удалять. Собственный применяется к их записям; Global применяется по всей вашей учетной записи.';

  @override
  String get legacyUi7834f4a6f4 =>
      'Выберите место, где будут отправлены оповещения для этой группы уведомлений.';

  @override
  String get legacyUic23350ccde => 'Детали команд';

  @override
  String get legacyUib2c253ba1c =>
      'Заполните разделы ниже. Обязательные поля обозначены звездочкой (*).';

  @override
  String get legacyUia2b4ac96b2 =>
      'Завершенные поездки по дате службы. Следующие задания доступны в Trips.';

  @override
  String get legacyUib3feb31fcb => 'Конфигурируйте свой отчет';

  @override
  String get legacyUi878b163022 => 'Подтвердить чистку';

  @override
  String get legacyUi9041d3c666 =>
      'Свяжитесь с администратором, чтобы назначить транспортные средства.';

  @override
  String get legacyUi8e2fc0ffdc =>
      'Создайте компактный профиль входа с контролируемым доступом.';

  @override
  String get legacyUi93c1ed632d =>
      'Создание и управление геофренцами, точками интереса и маршрутами.';

  @override
  String get legacyUie4781f0bde =>
      'Создание и управление операционными коридорами маршрутов.';

  @override
  String get legacyUi6571e94148 =>
      'Создайте безопасные общественные ссылки для прямого отслеживания транспортных средств.';

  @override
  String get legacyUie09271eeb7 => 'Создано : ';

  @override
  String get legacyUidb0d2488de => 'Текущая задача';

  @override
  String get legacyUif8ece934c7 => 'Ежедневные расстояния в целом';

  @override
  String get legacyUicb47dca7e3 => 'Суточные суммы для выбранного диапазона';

  @override
  String get legacyUi71d6e89bcc => 'Дневное vs ночное вождение';

  @override
  String get legacyUi2f3c38363d => 'Удалить POI';

  @override
  String get legacyUi30c6c6352a => 'Удалить Геозона';

  @override
  String get legacyUic6f82fca90 => 'Удалить Маршрут';

  @override
  String get legacyUie543c4fd0c => 'Демо рабочего пространства • Read-only';

  @override
  String get legacyUi50dd7fb720 => 'Устройство Config';

  @override
  String get legacyUi0cf40756a6 =>
      'Определите и управляйте оперативными границами.';

  @override
  String get legacyUi243f6cfeec => 'Движение на километре';

  @override
  String get legacyUie30d463652 => 'Подробности водителя не раскрываются.';

  @override
  String get legacyUi251b80c58c => 'Подписка электронной почты';

  @override
  String get legacyUibe482973b9 => 'Позволяет SMTP';

  @override
  String get legacyUi21685f000f => 'Завершите эту сессию на этом устройстве.';

  @override
  String get legacyUide4f0c9387 => 'Фильтры событий';

  @override
  String get legacyUi6e74f5ccbd => 'События по типу';

  @override
  String get legacyUi74bbe75120 => 'Скоро истекает';

  @override
  String get legacyUi8d00705083 => 'Дата выхода';

  @override
  String get legacyUi0da7bfa1a0 =>
      'Дата истечения срока действия (опционально)';

  @override
  String get legacyUi86baf678e1 => 'Неудачные розы';

  @override
  String get legacyUi2b1d93a2c6 => 'Фильтр Журналы активности';

  @override
  String get legacyUi9a4184cef3 => 'Фильтр по администратору и дате.';

  @override
  String get legacyUi96e578211a => 'Фильтры';

  @override
  String get legacyUi5360d40661 => 'Автопарк OS';

  @override
  String get legacyUi03d25e01e5 => 'Создать из поиска';

  @override
  String get legacyUi4d8abbdc5d => 'Создать отчет';

  @override
  String get legacyUie16305f8b0 => 'Неудачное поколение';

  @override
  String get legacyUid81feb6ae1 => 'Получите историю';

  @override
  String get legacyUi6fa6308619 =>
      'Получите уведомление, когда отклоняются назначенные транспортные средства.';

  @override
  String get legacyUi4b6d6a3015 => 'Важным';

  @override
  String get legacyUic5288872fd =>
      'Неактивные маршруты остаются архивными, но видны.';

  @override
  String get legacyUi44caf74675 => 'Инбокс';

  @override
  String get legacyUi3f33f2e865 =>
      'Включите полный путь, например http://192.168.1.10:3000/api';

  @override
  String get legacyUi1919090902 => 'Последний лог: ';

  @override
  String get legacyUi1c747b4f98 => 'Последние действия сервера';

  @override
  String get legacyUi9e1bba7129 => 'Последний период';

  @override
  String get legacyUi72da77c7b7 =>
      'Живые координаты недоступны для этого автомобиля.';

  @override
  String get legacyUi3e893cdfd5 => 'Типы устройств и поставщиков…';

  @override
  String get legacyUi93fe7c05af => 'Загрузка Документ types…';

  @override
  String get legacyUi75e940ee30 => 'История загрузки';

  @override
  String get legacyUi59c3981787 => 'Загрузка истории…';

  @override
  String get legacyUibbe4cbd55c => 'Загрузка Профиль';

  @override
  String get legacyUica88017dfa => 'Статус загрузки подписки…';

  @override
  String get legacyUid1ccf4c3e4 => 'Загрузка Транспорт…';

  @override
  String get legacyUif4e14815b1 => 'Логинг как admin';

  @override
  String get legacyUi353bd1ef01 => 'Логи по категориям';

  @override
  String get legacyUib2af2f11de => 'Записи по уровню';

  @override
  String get legacyUi8c97e4f07d =>
      'Управляйте драйверами и подпользователями, связанными с вашим флотом.';

  @override
  String get legacyUi41948edc3a =>
      'Управляйте драйверами, заданиями, документами и деятельностью.';

  @override
  String get legacyUi93b23afae0 =>
      'Управление важными местами и оперативными точками.';

  @override
  String get legacyUi68669149c0 =>
      'Управление подпользователями и доступом к транспортным средствам.';

  @override
  String get legacyUi9fcd87c64d =>
      'Управление планами ценообразования подписки.';

  @override
  String get legacyUi274ef56d8e =>
      'Управление транзакциями и продление подписки на транспортные средства';

  @override
  String get legacyUiff92dafaaf =>
      'Управление пользователями, доступ к логину, контакты и назначенные транспортные средства.';

  @override
  String get legacyUib42578bf99 =>
      'Ручные платежи обновляют транзакции и аналитику после успешного представления.';

  @override
  String get legacyUi421878a774 => 'Карта данных © Google';

  @override
  String get legacyUi2cf55e0f5b => 'Карта Подробности';

  @override
  String get legacyUi9a3aa11de5 => 'Карта типа';

  @override
  String get legacyUi09d3670056 =>
      'Макс 10 Мб. Блокированные: exe, js, html, htm';

  @override
  String get legacyUife0c6bc7dd => 'Мобильная диагностика push';

  @override
  String get legacyUif6f444180f =>
      'Мониторинг рабочего времени, зависимостей и безопасных действий по обслуживанию';

  @override
  String get legacyUi1a63cbf994 => 'Новый Линк';

  @override
  String get legacyUia40ad15529 => 'Новый билет поддержки';

  @override
  String get legacyUi9f2d2d7331 =>
      'Нет конфигурированных типов документов пользователя.';

  @override
  String get legacyUi9ec5ec0752 =>
      'Нет активных геофенцев — все геофенцы включены.';

  @override
  String get legacyUi0a181de203 =>
      'Нет администраторов в наличии. Вытяните для освежения и попробуйте еще раз.';

  @override
  String get legacyUi43f32b9b9d => 'Нет контактной информации';

  @override
  String get legacyUie55a0728f0 => 'Нет геофинансирования для просмотра';

  @override
  String get legacyUi115fe0fac7 => 'Группы не найдены';

  @override
  String get legacyUida501f43fd => 'Данных о росте пока нет.';

  @override
  String get legacyUi454fe267a7 => 'Нет метаданных';

  @override
  String get legacyUi2540cc1f1a => 'Не ожидается повторных заявок.';

  @override
  String get legacyUi7cd1d44b3c => 'Записи не найдены.';

  @override
  String get legacyUi658e79f9dc => 'Нет найденных результатов';

  @override
  String get legacyUif018f94f6e =>
      'Никаких строк не соответствовало выбранным фильтрам отчетов.';

  @override
  String get legacyUibddbb17fc4 => 'Нет выбора = все';

  @override
  String get legacyUi9aba7bbe44 => 'Нет выбора = все геофенсы.';

  @override
  String get legacyUifd548f1c32 =>
      'Нет сенсоров, настроенных для этого автомобиля';

  @override
  String get legacyUi162d1ddec0 => 'Не найдено командной активности.';

  @override
  String get legacyUi8f91f15684 => 'GPS место не имеет';

  @override
  String get legacyUi74ac3b3d0d => 'Нет автозаказа на выставку.';

  @override
  String get legacyUia26d9edac3 =>
      'Никаких автомобилей, выделенных на ваш счет';

  @override
  String get legacyUie4b1dbf423 => 'Транспорт не найдено';

  @override
  String get legacyUi6eef664840 => 'Никто';

  @override
  String get legacyUif8ae6c8bbe => 'Не признанный';

  @override
  String get legacyUia92e15bc0a => 'Преференции уведомления';

  @override
  String get legacyUic71ffe5d22 => 'Уведомление Cooldown';

  @override
  String get legacyUicb88cbc310 =>
      'Уведомление, когда автомобиль покидает маршрут';

  @override
  String get legacyUi0049196b0b => 'Голый 10 м';

  @override
  String get legacyUia49d76ddc1 => 'Один автомобиль';

  @override
  String get legacyUi0080aaa977 => 'Open VTS';

  @override
  String get legacyUi032a6dcfd8 =>
      'Откройте билет поддержки, чтобы просмотреть полный разговор.';

  @override
  String get legacyUi50f8c47b2b => 'Открытое в навигации';

  @override
  String get legacyUi89202c7fd8 => 'Другой документ';

  @override
  String get legacyUi27b4bf6d1b =>
      'Выходящая почта использует этот сервер, когда он активен.';

  @override
  String get legacyUi619d7adc2c =>
      'Оплата сразу же появится в списке транзакций.';

  @override
  String get legacyUidc32a816e9 =>
      'Постоянно удаляют исторические строки, которые старше периода хранения.';

  @override
  String get legacyUic2ff2762ca => 'Выберите a Файл';

  @override
  String get legacyUi3585d74456 => 'Сохранить текущий срок действия';

  @override
  String get legacyUia9a96ec019 => 'Первичный';

  @override
  String get legacyUi668c4636aa => 'Доказательство доставки';

  @override
  String get legacyUif702b26481 => 'Рейтинг по транзакционному счету';

  @override
  String get legacyUid03c65244f => 'Пересчет из плана';

  @override
  String get legacyUi72d5617f3f => 'Недавняя деятельность';

  @override
  String get legacyUi255e5788a2 => 'Восстановите свой аккаунт';

  @override
  String get legacyUi505dddc915 => 'Остывание';

  @override
  String get legacyUi54dd5046d0 =>
      'Оживление заменит текущие незасвоенные редактирования уведомлений с помощью последних настроек сервера.';

  @override
  String get legacyUi199ed09ba9 => 'Доклад о доступе';

  @override
  String get legacyUibd7b4f006d => 'Отчет о проблеме';

  @override
  String get legacyUi8115c55b47 => 'Отчеты ограничены в демо-режиме';

  @override
  String get legacyUi6b5890ba0b =>
      'Запросите и подтвердите OTP для проверки электронной почты и номера WhatsApp.';

  @override
  String get legacyUif7194e6a0d => 'Запросы';

  @override
  String get legacyUif25bbab45d => 'Прогноз доходов';

  @override
  String get legacyUiec40affa3e => 'Тенденция доходов';

  @override
  String get legacyUic53c3605a0 =>
      'Проверка запросов клиента на обновление. Подтвердить только фактически полученные платежи вне приложения.';

  @override
  String get legacyUiffbfe1e822 => 'Маршрут останавливается';

  @override
  String get legacyUi50eec1a359 => 'Результат Run';

  @override
  String get legacyUi339225895f =>
      'Запуск очистки удаляет данные навсегда. Всегда предварительно просматривайте.';

  @override
  String get legacyUifee1dff0c6 => 'Бег против остановки';

  @override
  String get legacyUi0fb59422f6 => 'Образцы';

  @override
  String get legacyUide6472b8d3 => 'Выбрать Диапазон дат';

  @override
  String get legacyUia35cfe395a => 'Выбираем группу';

  @override
  String get legacyUi2564e1a2c5 => 'Выберите сенсор';

  @override
  String get legacyUifea7a520f3 => 'Выберите машину';

  @override
  String get legacyUi70037936c0 => 'Выберите билет';

  @override
  String get legacyUieeaf903bb8 => 'Выберите автомобиль сначала';

  @override
  String get legacyUiad7a8a1750 =>
      'Выберите администратора, опишите проблему и приложите файлы, если это необходимо.';

  @override
  String get legacyUi9bb7b69035 => 'Выберите хотя бы одно государство';

  @override
  String get legacyUifcfe92e583 => 'Выберите Dashboard';

  @override
  String get legacyUif9f50c1c30 =>
      'Выберите транспортные средства, диапазон дат и фильтры, а затем создайте для просмотра результатов.';

  @override
  String get legacyUi0e40d8b0bf => 'Выбранные транспортные средства';

  @override
  String get legacyUi43e146fb62 => 'Серверный мониторинг здоровья';

  @override
  String get legacyUi644899c565 =>
      'Контроль за истечением службы Live Tracking. Свяжитесь с администратором для обновления. Запрос на продление не продлевает сервис до подтверждения оплаты.';

  @override
  String get legacyUi5cbd584046 => 'Услуги';

  @override
  String get legacyUi758d7f7281 => 'Set Активно';

  @override
  String get legacyUi7c9275ee4b => 'Set Неактивно';

  @override
  String get legacyUiddbe3ed1a3 => 'Оригинальный custom expiry';

  @override
  String get legacyUi7b53693e94 => 'Поделиться треком левые';

  @override
  String get legacyUidc1649a16c => 'Выйти';

  @override
  String get legacyUi2f32be1dc7 => 'Подписи';

  @override
  String get legacyUi51070e69d1 => 'WEB фото';

  @override
  String get legacyUi93773568cf => 'Ограничение скорости';

  @override
  String get legacyUicb672694bb => 'Государственный фильтр';

  @override
  String get legacyUi511404ce3b => 'Статус распределения';

  @override
  String get legacyUie54e98e0cb => 'остановки';

  @override
  String get legacyUie48d04b2b6 =>
      'Остановка Frontend/Backend/Listener может заблокировать вас из приложения. Эта страница позволяет начать и перезапустить эти услуги, но остановка отключена.';

  @override
  String get legacyUi16b45ef102 => 'Успех, ожидание и неудача - Share';

  @override
  String get legacyUi12b71c3e0f => 'Резюме';

  @override
  String get legacyUied9177cab1 => 'Система метрики';

  @override
  String get legacyUie20a879f45 =>
      'Нажмите, чтобы редактировать уведомления Geofence';

  @override
  String get legacyUiac8b906fca => 'Целевой автомобиль';

  @override
  String get legacyUib644561145 => 'Телеметрический журнал';

  @override
  String get legacyUi7840676a23 => 'Телеметрический журнал';

  @override
  String get legacyUi4ee3736ca6 =>
      'Такие действия нельзя отменить. Водитель и связанные с ним задания будут удалены.';

  @override
  String get legacyUi3575c0aec8 =>
      'Это действие постоянно удаляет подпользователя и отменяет доступ к транспортному средству. Это нельзя отменить.';

  @override
  String get legacyUi7f3d98b829 =>
      'Данная ссылка не может быть удалена, потому что ее идентификатор отсутствует.';

  @override
  String get legacyUi4e81e87c37 =>
      'Это навсегда удаляет данные, которые старше срока хранения. Она не может быть отменена.';

  @override
  String get legacyUid8b029df5c =>
      'Эта общедоступная ссылка на отслеживание немедленно перестанет работать. Такие действия нельзя отменить.';

  @override
  String get legacyUida735ce16c =>
      'Данный отчет недоступен для вашего аккаунта.';

  @override
  String get legacyUidf3e8a5fdd =>
      'Этот билет закрыт или разрешен. Ответы на них являются инвалидами.';

  @override
  String get legacyUif9c732c3c6 =>
      'Этот билет закрыт. Ответ может снова открыть или переместить его в In Progress на основе поведения бак-энда.';

  @override
  String get legacyUif3a8370f38 => 'Общий доход';

  @override
  String get legacyUie273941b29 => 'Общее количество по валюте';

  @override
  String get legacyUiaa7d3d7dd9 => 'История транзакций';

  @override
  String get legacyUib174443b0e => 'Транзакции и доходы';

  @override
  String get legacyUi9dda9aa776 => 'Трип';

  @override
  String get legacyUic948ed8076 => 'Трип Проверки';

  @override
  String get legacyUid67a44f68d =>
      'Попробуйте настроить фильтры или диапазон дат.';

  @override
  String get legacyUi078f02fe7b => 'Невозможно загрузить документы';

  @override
  String get legacyUi3b37311cd6 => 'Невозможно перезагрузить историю';

  @override
  String get legacyUicaa5bd27e5 => 'Невозможно загрузить лог';

  @override
  String get legacyUi92078d350e => 'Невозможно перевести платежи';

  @override
  String get legacyUi5db77ece1a => 'Невозможно загрузить профиль';

  @override
  String get legacyUi081863e321 => 'Невозможно зарядить билеты';

  @override
  String get legacyUi11f14b7638 =>
      'Обновление личности компании и социальных ссылок.';

  @override
  String get legacyUieb58c61a89 =>
      'Обновление личных и адресных данных. Изменения сохраняются только при подтверждении.';

  @override
  String get legacyUid19cf73ae1 => 'обновлено ';

  @override
  String get legacyUi9db8e8ec0b =>
      'Используйте список автомобилей на живой карте, а затем выберите порог остановки и временной диапазон даты.';

  @override
  String get legacyUid337d1a0d6 => 'Варианты Preview';

  @override
  String get legacyUi63dfad55e0 => 'Информация о автомобиле';

  @override
  String get legacyUi7f4567c8c2 => 'Автомобиль Live Status';

  @override
  String get legacyUiceedc505bd => 'Транспорт Статус';

  @override
  String get legacyUi1f41948d84 => 'Автомобильное событие';

  @override
  String get legacyUid3aee04e65 => 'Автомобиль Geofence Matrix';

  @override
  String get legacyUiefd8355920 => 'Просмотр Все';

  @override
  String get legacyUi50ad3280e1 => 'Вид автомобиля';

  @override
  String get legacyUi2c3c7c93f8 =>
      'Просмотр платежей, кредитов, дебетов и учетных записей.';

  @override
  String get legacyUi7d9ff4f0de => 'Видимость';

  @override
  String get legacyUi79c6a6033a => 'Видимо для admin';

  @override
  String get legacyUied0069155f => 'Видимый для пользователя';

  @override
  String get legacyUia56d85fb20 =>
      'Веб-браузеры требуют, чтобы сервер разрешал перекрестные запросы (CORS). Если вход не удается с ошибкой подключения, включите CORS на своем сервере.';

  @override
  String get legacyUi4dd079044f => 'Все путешествия';

  @override
  String get legacyUi4515b6c7b7 => 'Твой день';

  @override
  String get legacyUi50f19ac0b4 =>
      'Ваши документы и документы, которые вы поделились с вашим менеджером флота.';

  @override
  String get legacyUi4e697d55ce =>
      'Ваши транзакции с владельцем программного обеспечения.';

  @override
  String get legacyUi678830983a => '— payload сокращенный для дисплея —';

  @override
  String legacyUi1e22f79cd9(Object value1) {
    return 'Загрузка $value1';
  }

  @override
  String legacyUi57fdb35e30(Object value1) {
    return '$value1 Недоступно';
  }

  @override
  String legacyUi1fd3e5084a(Object value1) {
    return 'Найдено $value1';
  }

  @override
  String get legacyUie16f97dcfd => 'Ясная история';

  @override
  String legacyUiabd4cd39b9(Object value1) {
    return '$value1 очка';
  }

  @override
  String legacyUi90eaac7e8b(Object value1) {
    return '$value1 остановки';
  }

  @override
  String legacyUi865d65baea(Object value1) {
    return '$value1 Высокоскоростная';
  }

  @override
  String legacyUi7326be7e87(Object value1, Object value2) {
    return '$value1 $value2 Макс';
  }

  @override
  String legacyUi5fd7f54937(Object value1, Object value2) {
    return '$value1 $value2 АВГ';
  }

  @override
  String legacyUi5f2ee53a4c(Object value1) {
    return '$value1 Бег';
  }

  @override
  String legacyUi5c24a04874(Object value1) {
    return '$value1 остановки';
  }

  @override
  String legacyUi2b4b82c8bb(Object value1) {
    return 'Длительность: $value1';
  }

  @override
  String legacyUi27a82a7136(Object value1) {
    return '$value1 Вождение';
  }

  @override
  String legacyUi92edf7854b(Object value1) {
    return '$value1Транспорт';
  }

  @override
  String get legacyUi5d12bd5355 => 'Воспроизвести';

  @override
  String get legacyUi4e39567064 => 'Запись (необоснованная )';

  @override
  String get legacyUi932fc13e7f => 'Название (обусловлено опциональным';

  @override
  String legacyUi2c904359f5(Object value1) {
    return 'Файл превышает предел $value1 MB';
  }

  @override
  String legacyUi66db457b99(Object value1) {
    return 'Не поддерживаемый формат. Разрешено: $value1';
  }

  @override
  String get legacyUia7cf7b25a7 => 'Замените';

  @override
  String legacyUidf1d5f2730(Object value1) {
    return 'Отправка электронной почты на $value1';
  }

  @override
  String get legacyUi044b852f30 => 'Показать пароль';

  @override
  String get legacyUie40123b4e7 => 'Скрыть пароль';

  @override
  String get legacyUi82f47c3d4d => 'Email проверенный';

  @override
  String get legacyUib1a273086c => 'WhatsApp проверить';

  @override
  String legacyUi908e5c8ce5(Object value1) {
    return 'Вышел из $value1';
  }

  @override
  String get legacyUi33ce417454 => 'Загрузка…';

  @override
  String get legacyUi71ae0ec96e => 'Не удалось загрузить — retry';

  @override
  String get legacyUi67c4d0506a => 'Не применимо';

  @override
  String get legacyUia0b1fb2afb => 'Показать подтверждение пароля';

  @override
  String get legacyUie2196c3942 => 'Скрыть подтверждение пароля';

  @override
  String get legacyUi7c073937c6 => 'OTP Отправить на ваш e-mail';

  @override
  String get legacyUi8532209c49 => 'OTP отправлено через WhatsApp';

  @override
  String get legacyUi0d455a4e26 => 'Проверьте электронную почту';

  @override
  String get legacyUi9cb68a6dd3 => 'Проверьте WhatsApp';

  @override
  String legacyUi8cf58d99c1(Object value1) {
    return 'от $value1';
  }

  @override
  String legacyUif41a1a65a6(Object value1) {
    return 'В $value1';
  }

  @override
  String legacyUia801634da8(Object value1) {
    return '$value1 удалено.';
  }

  @override
  String legacyUi73f15343e6(Object value1) {
    return 'Подписано в $value1.';
  }

  @override
  String get legacyUi48138f08cd => 'Деактивировать администратора';

  @override
  String get legacyUif9494a277e => 'Активировать администратора';

  @override
  String get legacyUi13a84a7390 => 'Администратор активирован';

  @override
  String get legacyUi8181bbb7c7 => 'Администратор отключен';

  @override
  String get legacyUid65ded9428 => 'Деактивировать';

  @override
  String get legacyUi92ef08325a => 'Активировать';

  @override
  String get legacyUiacfd05ab80 => 'Непроверенный email';

  @override
  String get legacyUi23c9dd8809 =>
      'Невозможно перегрузить транспортные средства. Ретри';

  @override
  String legacyUib089c07088(Object value1) {
    return 'GMT $value1';
  }

  @override
  String legacyUi73585fdb6f(Object value1) {
    return 'Добавить $value1';
  }

  @override
  String get legacyUi410bebb5ea => 'Невозможность загружать документы. Ретри';

  @override
  String get legacyUi7f10270c45 =>
      'Невозможно загрузить типы документов. Ретри';

  @override
  String get legacyUid4c2792a72 => 'скрыть';

  @override
  String get legacyUi1b7cd8a9bf => 'Документ обновлено.';

  @override
  String get legacyUi895a77b095 => 'Документ загружено.';

  @override
  String get legacyUief6604a13d => 'Изменить Документ';

  @override
  String get legacyUif6769b696e => 'Кредиты добавляются';

  @override
  String get legacyUib16dd3b790 => 'Кредиты вычитаются';

  @override
  String get legacyUie890b12b34 =>
      'Нет транзакций, которые соответствуют вашим фильтрам';

  @override
  String get legacyUib71113c83a =>
      'Нет найденных платежей для этого админа. Попробуйте очистить фильтры.';

  @override
  String get legacyUi472af48c6d => 'Запишите ручной платеж для начала.';

  @override
  String legacyUi46f7e02bd0(Object value1) {
    return '$value1 Копии';
  }

  @override
  String legacyUi70d9eead51(Object value1) {
    return 'Тема должна быть $value1 символа или меньше.';
  }

  @override
  String legacyUifee6584f1b(Object value1) {
    return 'Описание должно быть $value1 символа или меньше.';
  }

  @override
  String legacyUi830e676993(Object value1) {
    return 'Вы можете загрузить до $value1 файлов.';
  }

  @override
  String legacyUi4e5f407ec5(Object value1) {
    return 'Заблокированные файлы удалены: $value1';
  }

  @override
  String legacyUib5d0b873d0(Object value1) {
    return 'Удалены не поддерживаемые файлы: $value1';
  }

  @override
  String legacyUid1740cec1d(Object value1) {
    return 'Файлы, превышающие 5 Мб: $value1';
  }

  @override
  String legacyUie33e0ec27a(Object value1) {
    return 'Ответ должен быть $value1 символа или меньше.';
  }

  @override
  String legacyUid9e484645b(Object value1) {
    return 'Сейчас их число составляет $value1.';
  }

  @override
  String legacyUiebbf66ef0e(Object value1, Object value2) {
    return 'С: $value1$value2';
  }

  @override
  String legacyUi94cf932307(Object value1) {
    return 'Создано $value1';
  }

  @override
  String legacyUib5ae5701b9(Object value1) {
    return 'обновлено$value1';
  }

  @override
  String legacyUi1a150ff203(Object value1) {
    return 'Закрыто $value1';
  }

  @override
  String get legacyUiec6952e09b => 'обновления';

  @override
  String legacyUi190040d9d3(Object value1) {
    return 'Некоторые файлы имеют размер более 5 Мб и были удалены$value1.';
  }

  @override
  String legacyUi2a432bdd06(Object value1) {
    return 'Местные жители: $value1';
  }

  @override
  String get legacyUi3adb8e50db => 'Создайте члена команды для начала.';

  @override
  String legacyUiabad5c010f(Object value1) {
    return '$value1 разрешения';
  }

  @override
  String get legacyUifb91e24fa5 => 'Обновить';

  @override
  String get legacyUia9d4f0d3b6 => 'Невозможно обновить разрешения';

  @override
  String get legacyUi918bffea2f => 'Показать текущий пароль';

  @override
  String get legacyUifa0245c379 => 'Скрыть текущий пароль';

  @override
  String get legacyUi9a569782b5 => 'Показать новый пароль';

  @override
  String get legacyUiaa10918381 => 'Скрыть новый пароль';

  @override
  String get legacyUi39b0c83afa => 'Show подтверждает новый пароль';

  @override
  String get legacyUiea6f8ea221 => 'Скрыть подтверждение нового пароля';

  @override
  String legacyUie30362677c(Object value1) {
    return '$value1 Зарегистрировано';
  }

  @override
  String legacyUi060250e9ba(Object value1) {
    return '$value1 Записи';
  }

  @override
  String get legacyUi53e337d44c => 'Спасти план';

  @override
  String get legacyUi4fc636d1bb => 'План обновленный';

  @override
  String get legacyUidc5a367e83 => 'План был создан.';

  @override
  String get legacyUi2325fc9152 => 'Нет типов автомобилей доступны';

  @override
  String get legacyUi4e4664e8e9 => 'Выбрать Тип транспорта';

  @override
  String get legacyUi37282b63dd => 'Загрузка Users…';

  @override
  String get legacyUide2b4561e4 => 'Не удалось загрузить пользователей';

  @override
  String get legacyUif1b918acaf => 'Создание или выбор основного пользователя';

  @override
  String get legacyUic96ec8c8a6 => 'Нет устройств доступных';

  @override
  String get legacyUieeed87c94b => 'Выберите GPS устройства';

  @override
  String get legacyUie5a3dc6c41 => 'Нет планов доступных';

  @override
  String get legacyUi509d83b55f => 'Выберите план ценообразования';

  @override
  String legacyUi91c69c8c0d(Object value1) {
    return 'Автомобиль «$value1» создано.';
  }

  @override
  String get legacyUi048e2d12ad => 'Автомобиль был деактивирован.';

  @override
  String get legacyUib042915cc0 => 'Автомобиль был активирован.';

  @override
  String get legacyUi3741f56c60 => 'Создать сенсор';

  @override
  String get legacyUi996e719712 => 'Спасти сенсор';

  @override
  String get legacyUiaa9bf6a127 => 'Сервис не может быть обновлен';

  @override
  String legacyUif17fe09e18(Object value1) {
    return '$value1 годового покрытия обновлено';
  }

  @override
  String get legacyUid55d13471f => 'Ежегодное обновление не удавалось';

  @override
  String get legacyUi2caa5892b7 => 'Статус голосования…';

  @override
  String get legacyUid56ae084ba => 'Изменить Документ';

  @override
  String get legacyUi47396c4fcf => 'Создайте драйвера для начала.';

  @override
  String get legacyUie4c5584c2a => 'Водитель активирован';

  @override
  String get legacyUi255f9b5d50 => 'Водитель деактивирован';

  @override
  String legacyUi2c5ad08780(Object value1) {
    return 'Экспо: $value1';
  }

  @override
  String get legacyUifc3606d535 => 'Деактивировать водителя';

  @override
  String get legacyUic82a768102 => 'Активировать водителя';

  @override
  String legacyUi3c2dd46009(Object value1) {
    return '$value1 (постоянно действующий)';
  }

  @override
  String get legacyUi9e9d25ea74 => 'Выберите страну сначала';

  @override
  String get legacyUi789073b300 => 'Выберите государство сначала';

  @override
  String get legacyUie0c7a349f8 => 'Отключить все фильтры';

  @override
  String get legacyUi30a4c62f4d => 'Выберите все фильтры';

  @override
  String get legacyUi303e32bfd9 => 'Оплата подтверждена и сервис возобновлен';

  @override
  String get legacyUiad3c7489f5 => 'Заявление на продление отменено';

  @override
  String get legacyUi91027c0a9a => 'Заявление не может быть обновлено';

  @override
  String get legacyUi3fb82cbe4b => 'Поиск билетов пользователя';

  @override
  String get legacyUi3263ab8929 => 'Поиск моих билетов';

  @override
  String get legacyUi24cae41f13 => 'Пользователь активирован';

  @override
  String get legacyUi48d348ab09 => 'Пользователь деактивирован';

  @override
  String legacyUi515200de54(Object value1) {
    return 'Минимальный размер $value1 символа';
  }

  @override
  String get legacyUiea03fca475 => 'Выберите страну сначала';

  @override
  String get legacyUi01d9797a19 => 'Нет государств доступны';

  @override
  String get legacyUic234150a07 => 'Выберите государство';

  @override
  String get legacyUida9ca145a1 => 'Выберите государство сначала';

  @override
  String get legacyUi12fb8b7d21 => 'Города не доступны';

  @override
  String get legacyUia8ab373cf7 => 'Выберите город';

  @override
  String legacyUi99c1db6636(Object value1) {
    return 'Пользователь «$value1» создал.';
  }

  @override
  String get legacyUi6ea66e7cf8 => 'Нет назначенных водителей';

  @override
  String get legacyUi6b4d2e8347 =>
      'Никакие водители не соответствуют вашему поиску';

  @override
  String legacyUic7a9755928(Object value1) {
    return 'Лицензия $value1';
  }

  @override
  String get legacyUi530530a405 => 'Нет доступных водителей';

  @override
  String legacyUied9f265a0a(Object value1) {
    return 'Поиск $value1…';
  }

  @override
  String get legacyUia269afc99c => 'Билетов не найдено';

  @override
  String get legacyUifd0ab9a284 =>
      'Нет билетов, которые соответствуют вашему поиску';

  @override
  String legacyUic93cd16b9b(Object value1) {
    return 'Последний $value1';
  }

  @override
  String legacyUib68af38cf0(Object value1) {
    return 'Билетов уже $value1.';
  }

  @override
  String get legacyUi9ddc709693 => 'Деактивировать пользователя';

  @override
  String get legacyUiaebaaf50f8 => 'Активировать пользователя';

  @override
  String get legacyUi8ed321fdf0 => 'Невозможно сохранить разрешения';

  @override
  String get legacyUi51c4b07667 =>
      'Никакие автомобили не соответствуют вашему поиску';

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
    return 'Выход $value1';
  }

  @override
  String get legacyUif0dc6b09f8 => 'Нет доступных автомобилей';

  @override
  String get legacyUi39d436aaba => 'Не выходит';

  @override
  String get legacyUic15c47e4c9 => 'Поиск IMEI, тип устройства, SIM номер…';

  @override
  String get legacyUibc139b1c14 => 'Поиск SIM, IMSI, ICCID, поставщик…';

  @override
  String get legacyUiaa729739dd => 'Не найдено устройств';

  @override
  String get legacyUi679d782d32 => 'Найдено SIM карты';

  @override
  String get legacyUi613b9215a5 => 'Добавьте инвентаризацию для начала.';

  @override
  String get legacyUi9f91b0dc33 => 'Загрузка Устройство types…';

  @override
  String legacyUi9ba6bfee17(Object value1) {
    return 'Использование безопасных дефолтов. $value1';
  }

  @override
  String get legacyUi2919b3cdf5 => 'Email в ожидании';

  @override
  String get legacyUidfd4099c87 => 'WhatsApp отключился';

  @override
  String legacyUif0dd87cef8(Object value1) {
    return 'Перейти на $value1 таб';
  }

  @override
  String legacyUi364cdce6f9(Object value1) {
    return '$value1 кредита';
  }

  @override
  String get legacyUi070e328ec8 => 'Загрузить…';

  @override
  String get legacyUie8d33553f6 => 'Изменить аватара';

  @override
  String legacyUi56b3825e50(Object value1) {
    return 'Предупреждение $value1';
  }

  @override
  String get legacyUi28e40daab7 => 'Отправлять…';

  @override
  String get legacyUib707b694b2 => 'Показать OTP';

  @override
  String legacyUia648c7bbe2(Object value1) {
    return '$value1 Пикник';
  }

  @override
  String get legacyUidd1242a8fc => 'Подписаться';

  @override
  String get legacyUibbf5d78203 => 'Не подписан';

  @override
  String get legacyUi0e42454279 => 'Все Транспорт';

  @override
  String get legacyUi12e7d6beac => 'Источник неизвестен';

  @override
  String get legacyUifb2269d326 => 'Нет доступных операционных автомобилей.';

  @override
  String get legacyUi9dd705b078 => 'Нет Транспорт available';

  @override
  String legacyUi8879fce2e7(Object value1, Object value2) {
    return '$value1 заблокированных транспортных средств$value2 исключено.';
  }

  @override
  String legacyUif039d146e6(Object value1) {
    return '$value1 автозапчастей';
  }

  @override
  String get legacyUi02b460b2cf => 'Нет сопоставимых автомобилей';

  @override
  String get legacyUi537da7f70e =>
      'Все транспортные средства уже присвоены этому подпользователю.';

  @override
  String get legacyUif614a2e6b5 => 'Попробуйте другой поисковый запрос.';

  @override
  String get legacyUi28516f977e => 'Под пользователем деактивирован.';

  @override
  String get legacyUi7841e93192 => 'Под пользователем активирован.';

  @override
  String get legacyUi87e328dc94 => 'Очистить Поиск';

  @override
  String get legacyUi72556ffa55 => 'Видимый для водителя';

  @override
  String get legacyUi355f129929 => 'Скрытое от водителя';

  @override
  String get legacyUib68e795ff9 => 'Изменить автомобиль';

  @override
  String get legacyUi0cb329674a => 'Видимость в документах пользователя';

  @override
  String get legacyUi7ab98ca9b9 => 'Скрыто из документов пользователей';

  @override
  String get legacyUi5f22178640 => 'Водитель может увидеть этот документ';

  @override
  String get legacyUiaf7ad5ad5c => 'Водитель не может увидеть этот документ';

  @override
  String get legacyUib544cc3e95 => 'Нет невыполненных транспортных средств';

  @override
  String get legacyUidf10a27148 => 'Все транспортные средства уже выделены.';

  @override
  String get legacyUic3763af773 => 'Не обновляется';

  @override
  String get legacyUia1f5a8dbd3 => 'Не найдены сенсоры';

  @override
  String get legacyUi6a3625800c =>
      'Для этого автомобиля не установлены сенсоры.';

  @override
  String get legacyUi5fdd1b0855 => 'Настройки сенсора';

  @override
  String get legacyUi2524c34a0d => 'Новый сенсор';

  @override
  String get legacyUiae7e887517 => 'Сохранение…';

  @override
  String get legacyUi126eda8b21 => 'В движении…';

  @override
  String get legacyUi7745774c38 => 'Создается сенсорный';

  @override
  String get legacyUi2a367dafb5 => 'Сенсор обновлен';

  @override
  String get legacyUi4abc320492 => 'Загрузка Config';

  @override
  String get legacyUic0ae8f6ea8 => 'Спасаем';

  @override
  String get legacyUif352418f58 => 'Загрузка types…';

  @override
  String get legacyUi82385d8917 => 'Загрузка часовых поясов…';

  @override
  String get legacyUi22e6340f2c => 'Выберите часовой пояс';

  @override
  String get legacyUicc4889261c => 'Перезагрузить историю';

  @override
  String get legacyUi9e8a1c5b7b => 'Загрузка Датчики…';

  @override
  String legacyUic0a743750e(Object value1) {
    return 'Выберите $value1 отчетности диапазона';
  }

  @override
  String legacyUi26362a69a0(Object value1) {
    return 'Пробег: $value1';
  }

  @override
  String legacyUicbbef93382(Object value1) {
    return 'Закрытое: $value1';
  }

  @override
  String legacyUic1d252d58b(Object value1) {
    return '$value1 — Обыск';
  }

  @override
  String legacyUidf3ab0c2d9(Object value1) {
    return 'День: $value1';
  }

  @override
  String legacyUi20076143b6(Object value1) {
    return 'Ночь: $value1';
  }

  @override
  String legacyUie296339b1e(Object value1, Object value2) {
    return '$value1 траппинг$value2';
  }

  @override
  String legacyUib4c5c14ddb(Object value1) {
    return 'Макс $value1 km/h';
  }

  @override
  String legacyUi491fa657c5(Object value1, Object value2) {
    return '$value1: $value2 км';
  }

  @override
  String legacyUia6587e8e7b(Object value1) {
    return 'Расстояние по автомобилю (топовая $value1)';
  }

  @override
  String legacyUi6eca89289b(Object value1) {
    return '$value1 km/h';
  }

  @override
  String legacyUib9a5d6824c(Object value1, Object value2) {
    return 'Geofence $value1 для $value2';
  }

  @override
  String legacyUi4d24bcb058(Object value1, Object value2) {
    return 'Предельный предел скорости ($value1) для $value2';
  }

  @override
  String get legacyUi56a2285c5b => 'Сохранение…';

  @override
  String legacyUia1f38b12bb(Object value1) {
    return '$value1 Тоголь';
  }

  @override
  String legacyUic3b516d33c(Object value1) {
    return '$value1 Геодезические';
  }

  @override
  String get legacyUi010f99630a => 'Edit Track Link →';

  @override
  String get legacyUibb53b1c483 => 'Новый трек Link';

  @override
  String legacyUi9287b718c6(Object value1) {
    return '$value1 Выбранные';
  }

  @override
  String get legacyUib948ff19e4 => 'Площадь Unlock';

  @override
  String get legacyUi85a3ef0c3f => 'Площадь замка';

  @override
  String get legacyUi9dd7a6b201 => 'Создание геодезического';

  @override
  String get legacyUidccb573a71 => 'ПУТЬ ДРАЙ';

  @override
  String legacyUi4c91961249(Object value1) {
    return '$value1 Рубрики Рубрики';
  }

  @override
  String legacyUi0ff9c73519(Object value1) {
    return '$value1 Валидность';
  }

  @override
  String legacyUifa7ec0ed62(Object value1) {
    return '$value1 инвалида';
  }

  @override
  String legacyUi1483db1240(Object value1) {
    return '$value1 ОК';
  }

  @override
  String legacyUi2c661fac7f(Object value1) {
    return '$value1Ошибка';
  }

  @override
  String get legacyUi7e613c0b85 => 'Место POI';

  @override
  String get legacyUi4405592a72 => 'Движение POI';

  @override
  String get legacyUi91fbb41bfb => 'Используйте это местоположение';

  @override
  String get legacyUif05f282071 => 'Нажмите на карту до места POI';

  @override
  String get legacyUie8f485c68a =>
      'Попробуйте настроить фильтры или диапазон дат.';

  @override
  String get legacyUia0c0bb9e85 => 'Нет транзакций, доступных на этот период.';

  @override
  String legacyUid7d6dade2a(Object value1) {
    return 'Успех: $value1';
  }

  @override
  String legacyUi3a0d457cee(Object value1) {
    return 'Ожидание: $value1';
  }

  @override
  String legacyUi07d104432b(Object value1) {
    return 'Ошибка: $value1';
  }

  @override
  String get legacyUi3fb75e3bfe => 'Сбросить пароль';

  @override
  String get legacyUif99d98e85f => 'Забыли пароль';

  @override
  String get legacyUi0d2afda86b => 'Открыт рабочий зал Demo';

  @override
  String get legacyUif06ccf010d => 'Успешный login';

  @override
  String get legacyUifc45091249 => 'Перейти в светлый режим';

  @override
  String get legacyUic29220f958 => 'Перейти в темный режим';

  @override
  String get legacyUi257616b8e4 => 'Нет нечитаемых уведомлений';

  @override
  String get legacyUid2609b6af1 => 'Пока нет Уведомления.';

  @override
  String get legacyUi04d956a670 =>
      'Всё обозначено как прочитанное. Новые предупреждения появятся здесь, как они прибывают.';

  @override
  String get legacyUi7fe220bd95 =>
      'Предупреждения о автомобиле, системные события и операционные обновления будут появляться здесь.';

  @override
  String get legacyUib2f3a86e84 => 'Все читать';

  @override
  String get legacyUicbf6939e9e => 'Маркировка…';

  @override
  String get legacyUi8958e22c23 => 'Марк Все читать';

  @override
  String legacyUicb9ae54e8a(Object value1, Object value2) {
    return 'Показано $value1 из $value2';
  }

  @override
  String legacyUie5b28b8ae4(Object value1, Object value2) {
    return 'Страница $value1 из $value2';
  }

  @override
  String get legacyUic1d317a815 => 'Нет сопоставимых билетов';

  @override
  String get legacyUiae9e814889 => 'Билетов нет';

  @override
  String get legacyUicc80739f43 =>
      'Попробуйте другой поиск или статус фильтра.';

  @override
  String get legacyUib1ac2d29f2 =>
      'Создайте билет, и команда будет следить за этим.';

  @override
  String legacyUia6864fdac8(Object value1) {
    return '$value1 РОЗ';
  }

  @override
  String get legacyUi8f26c6520d => 'Загрузка';

  @override
  String legacyUie7a93c340a(Object value1) {
    return '$value1 события';
  }

  @override
  String get legacyUia4ab77ad86 => 'OpenVTS события';

  @override
  String get legacyUif55aae5a86 => 'IMEI Недоступно';

  @override
  String get legacyUib8eb4a7ee3 => 'Загрузка команд…';

  @override
  String get legacyUif7933da683 => 'Нет совместимых команд';

  @override
  String get legacyUi4be4430e57 => 'Выберите команду';

  @override
  String legacyUi70ac5dd63e(Object value1) {
    return 'Время в пути ($value1)';
  }

  @override
  String legacyUi24d8fbef9d(Object value1, Object value2) {
    return '$value1 ${value2}x';
  }

  @override
  String legacyUibde2a7e880(Object value1, Object value2, Object value3) {
    return 'Страница $value1 из $value2 · $value3 путешествий';
  }

  @override
  String legacyUi08343b3fe7(Object value1) {
    return '$value1 Остальные';
  }

  @override
  String legacyUi843b148bbc(Object value1) {
    return 'ЭТА $value1';
  }

  @override
  String legacyUi46d11990c5(Object value1) {
    return 'Обновленная позиция $value1';
  }

  @override
  String legacyUiecd87f34a4(Object value1) {
    return 'Выбросить $value1 ?';
  }

  @override
  String legacyUi666b616488(Object value1) {
    return 'Выход $value1';
  }

  @override
  String get legacyUic7ac551ef0 => 'Удаление…';

  @override
  String legacyUi27015ac78b(Object value1, Object value2) {
    return '$value1 прочитанных · Последние $value2 уведомлений';
  }

  @override
  String legacyUi46b0a7d4ca(Object value1, Object value2) {
    return '$value1 / $value2 остановки завершены';
  }

  @override
  String get legacyUidc7f2c3785 => 'Дата недоступна';

  @override
  String get legacyUib11b062b52 => 'Скачать Trip Proof';

  @override
  String get legacyUi8f1a9ca44a => 'PDF, JPG, PNG или WebP · До 5 MB';

  @override
  String get legacyUi91df716a6b =>
      'PDF, JPG, PNG, WebP, DOC или DOCX · До 5 MB';

  @override
  String get legacyUid921a79afa => 'Загрузить…';

  @override
  String legacyUiba9b85b92a(Object value1) {
    return 'Последняя обновленная $value1';
  }

  @override
  String legacyUib9f8dfe265(Object value1) {
    return 'Расстояние сегодня: $value1';
  }

  @override
  String legacyUif0ea529a1a(Object value1) {
    return '$value1 дня';
  }

  @override
  String legacyUi387c4ee271(Object value1, Object value2) {
    return '$value1 · $value2 дней';
  }

  @override
  String get legacyUideba3e1d0f => 'Сухой рейтинг';

  @override
  String get legacyUia7d0c36803 => 'Последняя уборка';

  @override
  String legacyUia24243eb0c(Object value1) {
    return 'Полоса ($value1)';
  }

  @override
  String get legacyUic74a3012a0 => 'Проверка статуса…';

  @override
  String get legacyUie991a76914 => 'Статус неизвестный';

  @override
  String get legacyUia722bd6476 =>
      'Рост платформы среди пользователей, транспортных средств и лицензий.';

  @override
  String legacyUi852c487a99(Object value1) {
    return 'Лицензия Peak $value1';
  }

  @override
  String legacyUic44efcae53(Object value1) {
    return '$value1 удалить с платформы? Такие действия нельзя отменить.';
  }

  @override
  String legacyUicac4f1ac56(Object value1) {
    return '$value1 Админ';
  }

  @override
  String legacyUi68401f3c9e(Object value1, Object value2) {
    return 'Avg $value1 $value2 по сделке';
  }

  @override
  String get legacyUi526698fef7 => 'Невозможно охладить транспортные средства.';

  @override
  String legacyUie9b7179dd3(Object value1) {
    return 'Документы ($value1)';
  }

  @override
  String get legacyUiefd8314874 => 'Невозможно обновить документы.';

  @override
  String get legacyUie214b8a299 => 'Документ';

  @override
  String legacyUidb4675bc22(Object value1) {
    return 'Баланс $value1';
  }

  @override
  String legacyUi16be827cb6(Object value1) {
    return 'Транспорт$value1';
  }

  @override
  String get legacyUibd5caf1601 =>
      'Отслеживание блокируется ограничением лицензии на программное обеспечение.';

  @override
  String get legacyUid8663517be => 'Последний проверяющий: —';

  @override
  String get legacyUi1be0035c25 => 'собственной';

  @override
  String get legacyUi5f1184f7df => 'Глобальный';

  @override
  String get legacyUif5f940cfe2 => 'Спасти разрешения';

  @override
  String legacyUi8a9135d5ad(Object value1) {
    return '$value1% собрано';
  }

  @override
  String legacyUi3b0c54fa00(Object value1) {
    return 'Проектирование $value1';
  }

  @override
  String legacyUi16ff2e7fa9(Object value1) {
    return 'Дельта $value1';
  }

  @override
  String legacyUi4956298616(Object value1, Object value2) {
    return '$value1 ВВП $value2';
  }

  @override
  String legacyUi120d777276(Object value1) {
    return 'Платить $value1';
  }

  @override
  String legacyUi617d0ebe3d(Object value1, Object value2) {
    return '$value1 из $value2 проектов';
  }

  @override
  String get legacyUi25422daedb => 'Неофициальный автомобиль';

  @override
  String legacyUicbbe928bb9(Object value1) {
    return 'Годовой объем: $value1';
  }

  @override
  String legacyUiec60ebb81f(Object value1) {
    return 'Обслуживание клиентов: $value1';
  }

  @override
  String legacyUiced28bc228(Object value1) {
    return 'Счетные кредиты: $value1';
  }

  @override
  String get legacyUic1a90693df => 'Live Tracking активный';

  @override
  String legacyUi4bdc33e519(Object value1, Object value2) {
    return '$value1 · $value2 дней';
  }

  @override
  String get legacyUi889f282a7d => 'Выберите дату и время';

  @override
  String get legacyUi83cbbbc297 => 'Save Изменения в сервисе';

  @override
  String get legacyUi69feaaf8cd => 'Все даты';

  @override
  String get legacyUi0c6c4102d4 => 'опционально';

  @override
  String legacyUic57882f9c9(Object value1) {
    return 'Статус: $value1';
  }

  @override
  String legacyUiae3c1f8817(Object value1) {
    return 'Отправить эту команду на $value1?';
  }

  @override
  String legacyUic51f739b4e(Object value1) {
    return 'Показать пользователя ($value1)';
  }

  @override
  String get legacyUibc7819b34f => 'Неизвестно';

  @override
  String legacyUi46aece3259(Object value1) {
    return '$value1 Удалите из этого автомобиля?';
  }

  @override
  String legacyUi3d2bb84b75(Object value1, Object value2) {
    return 'Живая стоимость: $value1 $value2';
  }

  @override
  String legacyUieb3a3daafa(Object value1) {
    return 'Код : $value1';
  }

  @override
  String legacyUi93aa5178d6(Object value1) {
    return 'Тип документа: $value1';
  }

  @override
  String legacyUi0e12da1c5e(Object value1) {
    return 'Файл: $value1';
  }

  @override
  String legacyUi3ce1585208(Object value1) {
    return 'Выход: $value1';
  }

  @override
  String legacyUiaeafae8a12(Object value1) {
    return 'Видимость: $value1';
  }

  @override
  String legacyUi39d7217391(Object value1) {
    return 'Дни: $value1';
  }

  @override
  String legacyUi4439ddf5a2(Object value1) {
    return 'Создано: $value1';
  }

  @override
  String legacyUid5c6adaee3(Object value1) {
    return '$value1 Удалите из этого драйвера?';
  }

  @override
  String get legacyUieb7eb7a819 => 'Выберите Файл';

  @override
  String get legacyUi8f8dd8dbd3 => 'Скрыто от admin';

  @override
  String get legacyUi65d06317e9 =>
      'Пользователи Admin могут просмотреть этот документ';

  @override
  String get legacyUic0e9577a75 => 'Только собственник может видеть';

  @override
  String legacyUi864cf8bc08(Object value1) {
    return 'Атрибуты: $value1';
  }

  @override
  String legacyUi90d40c4249(Object value1) {
    return 'Равный: $value1';
  }

  @override
  String get legacyUia4d06ed284 => 'Автомобильное событие';

  @override
  String legacyUifba61e1a50(Object value1, Object value2, Object value3,
      Object value4, Object value5, Object value6) {
    return '$value1 • $value2 • отправлен $value3 • доставлен $value4 • ретри $value5$value6';
  }

  @override
  String legacyUi9c07a085f8(Object value1, Object value2) {
    return '$value1 из $value2 сделок';
  }

  @override
  String legacyUi26b3b5dfb3(Object value1) {
    return '$value1 Рейтер';
  }

  @override
  String legacyUi05563fda41(Object value1, Object value2, Object value3) {
    return 'План: $value1 • $value2 $value3';
  }

  @override
  String legacyUi26400a7353(Object value1, Object value2) {
    return '$value1 автомобиля$value2 выбранных';
  }

  @override
  String legacyUi8f4ab245d3(Object value1, Object value2) {
    return 'Автомобиль: $value1 $value2';
  }

  @override
  String get legacyUi493de0b548 => 'Цитаты истекшие';

  @override
  String legacyUi78218dbd5f(Object value1, Object value2, Object value3) {
    return '$value1 · $value2 · $value3 дней';
  }

  @override
  String legacyUi13e7357d18(Object value1) {
    return 'Полученные $value1';
  }

  @override
  String get legacyUi7e72a446c4 => 'Фильтры для оплаты скрыть';

  @override
  String get legacyUi8f642c1d28 => 'Фильтры для оплаты показывать';

  @override
  String legacyUi184c3f0cbb(Object value1) {
    return 'Идентификатор транзакции: $value1';
  }

  @override
  String legacyUi281961b9ee(Object value1) {
    return 'Количество : $value1';
  }

  @override
  String legacyUib40416c0af(Object value1) {
    return 'Тип платежа: $value1';
  }

  @override
  String legacyUia0d65517a6(Object value1) {
    return 'Способы оплаты: $value1';
  }

  @override
  String legacyUic2d62e9f71(Object value1) {
    return 'Реферат: $value1';
  }

  @override
  String legacyUib0f627962a(Object value1) {
    return 'Поставщик: $value1';
  }

  @override
  String legacyUie802a1b0a0(Object value1) {
    return 'Провайдер Ref: $value1';
  }

  @override
  String legacyUi2751887374(Object value1) {
    return 'От: $value1';
  }

  @override
  String legacyUi250106ee83(Object value1) {
    return 'По: $value1';
  }

  @override
  String legacyUi5ff8e9357b(Object value1) {
    return 'Зарегистрировано: $value1';
  }

  @override
  String legacyUi7565bbdff9(Object value1) {
    return 'Транспорт$value1';
  }

  @override
  String legacyUi2b542f8050(Object value1) {
    return 'IMEI: $value1';
  }

  @override
  String legacyUi76e24a00cf(Object value1) {
    return 'План: $value1';
  }

  @override
  String legacyUi972db7d65e(Object value1) {
    return 'Код ошибки: $value1';
  }

  @override
  String legacyUif147c11396(Object value1) {
    return 'Неудачные сообщения: $value1';
  }

  @override
  String get legacyUic3146cdbec =>
      'Создайте билет для начала беседы по поддержке.';

  @override
  String legacyUi2cbdc50885(Object value1) {
    return 'Удалить $value1 с этого аккаунта администратора?';
  }

  @override
  String legacyUi073ab8a05c(Object value1, Object value2) {
    return '$value1 назначенных - $value2 доступных';
  }

  @override
  String legacyUidcc59f9fcf(Object value1) {
    return 'Выбор $value1';
  }

  @override
  String get legacyUi7a19b6deae => 'Нет вариантов доступных';

  @override
  String get legacyUif28cfb8eb0 => '1 билет';

  @override
  String legacyUidf08f563b7(Object value1) {
    return 'Файлы опциональные, до $value1';
  }

  @override
  String get legacyUi5f2b4010d1 => '1 Оплата';

  @override
  String get legacyUi876081608a => 'Ремонт - 1 автомобиль';

  @override
  String legacyUia034f3f5e5(Object value1) {
    return 'Общее количество $value1';
  }

  @override
  String legacyUic07d143675(Object value1) {
    return 'Автомобили для реставрации ($value1)';
  }

  @override
  String legacyUiff384c8aa4(Object value1) {
    return 'Удалить $value1 от этого пользователя?';
  }

  @override
  String legacyUicb6d241451(Object value1, Object value2) {
    return '$value1 файла - $value2 типов пользователей';
  }

  @override
  String get legacyUif63f04564a => 'Типы загружаемых пользователей';

  @override
  String get legacyUi74b1d89d85 => 'Выберите файл';

  @override
  String get legacyUi62783d600b => 'Показано в документах пользователя';

  @override
  String get legacyUi38fc177e28 => 'Скрыто от пользователя';

  @override
  String legacyUibce346e856(Object value1, Object value2) {
    return '$value1 пользователя$value2';
  }

  @override
  String get legacyUi674b652fca => 'Изменить даты';

  @override
  String get legacyUi08d0e4f72a => 'Загрузка transactions…';

  @override
  String get legacyUib3a56d64d2 =>
      'Никакие транзакции не соответствуют этим фильтрам.';

  @override
  String get legacyUi049ac820da => 'Работать…';

  @override
  String legacyUie783127bc1(Object value1) {
    return 'Присоединились $value1';
  }

  @override
  String legacyUieb587f7802(Object value1) {
    return 'Профиль обновлен $value1';
  }

  @override
  String get legacyUi1dfc507715 =>
      'Ссылки на страны и мобильные префиксы недоступны. Вы можете редактировать вручную.';

  @override
  String get legacyUia7c1498ab2 =>
      'Вы подписаны на профильные уведомления по электронной почте.';

  @override
  String get legacyUi77653a7db4 =>
      'Подпишитесь на получение обновлений профиля и учетной записи электронной почты.';

  @override
  String get legacyUid3b8add13e => 'Варианты недоступны';

  @override
  String legacyUi08b544b680(Object value1) {
    return 'Двигатель $value1';
  }

  @override
  String legacyUi6c783ae69f(Object value1) {
    return 'Показано 10 из $value1 последних сообщений';
  }

  @override
  String get legacyUi45ef37a941 => 'Никакого сообщения не было предоставлено.';

  @override
  String get legacyUia2ae39a298 => 'Канал неизвестный';

  @override
  String get legacyUiceafde86d6 => 'Отправлять';

  @override
  String get legacyUi46cefb25e2 => 'Отправить команду';

  @override
  String legacyUib3d1704245(Object value1) {
    return 'Дневной прозор: $value1';
  }

  @override
  String legacyUi735f148a9a(Object value1) {
    return 'Тип: $value1';
  }

  @override
  String legacyUi828a91effc(Object value1, Object value2, Object value3) {
    return '$value1 из $value2 автомобилей • $value3 выбранных';
  }

  @override
  String legacyUia0ebdc2307(Object value1, Object value2, Object value3) {
    return '$value1 видимых • $value2/$value3 загружен';
  }

  @override
  String legacyUi1d483a1343(Object value1) {
    return 'Удалить $value1 из этого подпользователя?';
  }

  @override
  String legacyUi02b84d460d(Object value1) {
    return '$value1 доступно для размещения';
  }

  @override
  String get legacyUi65ad788d45 => 'Платеж недоступен';

  @override
  String get legacyUi7bb4f2808b =>
      'Подпользователь может получить доступ к назначенным транспортным средствам';

  @override
  String get legacyUi26b21a0d91 => 'Подпользователь является инвалидом';

  @override
  String legacyUibceb1630f0(Object value1, Object value2) {
    return '$value1 файла - $value2 типов документов';
  }

  @override
  String get legacyUi107b9056eb => 'Типы водителей грузоперевозок';

  @override
  String legacyUifd7e37cf51(Object value1, Object value2) {
    return '$value1 из $value2 водителей';
  }

  @override
  String legacyUi14b274c7ae(Object value1, Object value2) {
    return '$value1 из $value2 автомобилей';
  }

  @override
  String legacyUi79a100acf7(Object value1) {
    return 'Выбросить $value1 ?';
  }

  @override
  String legacyUi26875fe2e3(Object value1, Object value2) {
    return '$value1 файла - $value2 типов транспортных средств';
  }

  @override
  String legacyUi7970bd3e0b(Object value1) {
    return '$value1 не могут быть заполнены.';
  }

  @override
  String get legacyUi5eaf2646c3 => 'Типы грузовых автомобилей';

  @override
  String get legacyUi6ca60537ae =>
      'Показано в документах транспортного средства';

  @override
  String get legacyUi4e3d045a97 => 'Скрыто от пользователей';

  @override
  String get legacyUid3ce77345e => 'История сенсорного';

  @override
  String legacyUi5aba89cd2f(Object value1) {
    return '$value1 цифровых пункта';
  }

  @override
  String get legacyUie86a33f16a => 'Все геодезические';

  @override
  String legacyUi5321a316d0(Object value1) {
    return 'Источник: $value1';
  }

  @override
  String legacyUifabeb88d9c(Object value1) {
    return '$value1 Выбранное';
  }

  @override
  String legacyUi343ceded71(Object value1) {
    return 'События по Geofence (топ $value1)';
  }

  @override
  String legacyUide36170209(Object value1) {
    return 'Типы предупреждений (топ $value1)';
  }

  @override
  String legacyUi019e5212ef(Object value1, Object value2) {
    return '$value1 km/h (ограничение $value2)';
  }

  @override
  String legacyUicaae0add4a(Object value1, Object value2) {
    return '$value1 активных дня$value2';
  }

  @override
  String legacyUi7911e1ad0c(Object value1, Object value2) {
    return '$value1 результатов $value2';
  }

  @override
  String legacyUi15b175bbc9(Object value1) {
    return 'Создано в $value1';
  }

  @override
  String legacyUi92a50db48d(Object value1) {
    return '$value1 Доклад экспорта';
  }

  @override
  String legacyUida6472ea1a(Object value1) {
    return 'Все $value1 автомобиля будут включены';
  }

  @override
  String get legacyUib0c379b2f8 => 'Выберите группу транспортных средств';

  @override
  String get legacyUi23d6943e8b => 'Выбор транспортных средств';

  @override
  String legacyUi47b7508acb(Object value1) {
    return 'Имя ($value1)';
  }

  @override
  String legacyUid495bed9d8(Object value1) {
    return 'Выберите все видимые ($value1)';
  }

  @override
  String legacyUi096909f019(Object value1, Object value2) {
    return '$value1 Автомобиль$value2';
  }

  @override
  String legacyUie003b8a491(Object value1) {
    return 'Максимум $value1 дня для этого типа отчета';
  }

  @override
  String legacyUif386fe6e70(Object value1) {
    return 'Яркий ($value1)';
  }

  @override
  String get legacyUi706049c6a9 => 'Выберите сенсор';

  @override
  String legacyUi2841c7f501(Object value1) {
    return 'Нет сообщений для \"$value1\"';
  }

  @override
  String legacyUi8002c1aa36(Object value1) {
    return 'Время использования $value1.';
  }

  @override
  String legacyUieaa190f343(Object value1) {
    return '$value1 Возможность';
  }

  @override
  String legacyUidc179fe07f(Object value1) {
    return 'Ограничение скорости должно быть не менее 1 $value1.';
  }

  @override
  String legacyUi11003e8471(Object value1) {
    return '$value1 канала доставки';
  }

  @override
  String legacyUidc7454d672(Object value1) {
    return 'Последний спас $value1';
  }

  @override
  String get legacyUi7968beb979 => 'Код -';

  @override
  String legacyUi0528ad37c9(Object value1, Object value2) {
    return '$value1 из $value2 ссылок';
  }

  @override
  String get legacyUiac2a036e38 => 'Нет активности пока';

  @override
  String legacyUi3a4361ec75(Object value1) {
    return '«$value1» будет удалено навсегда.';
  }

  @override
  String get legacyUi50a9e13fce => 'Неофициальная геодезия';

  @override
  String legacyUi760cb5d683(Object value1, Object value2) {
    return '$value1 точка$value2';
  }

  @override
  String legacyUifa6e784713(Object value1) {
    return 'Удаление #$value1';
  }

  @override
  String legacyUi27a25269f5(Object value1) {
    return 'Удобная настройка ($value1 м)';
  }

  @override
  String get legacyUi39706b5a17 => 'Геометрия пока нет';

  @override
  String get legacyUi1bf6cb6c45 => 'Геометрия готова';

  @override
  String get legacyUi5d437ca98b => 'События будут запускать для этого геофен.';

  @override
  String get legacyUi6d8b4724c6 => 'Геодезия была перекрыта.';

  @override
  String get legacyUi7e9f5c3026 =>
      'На карте нужно набрать не менее двух точек.';

  @override
  String get legacyUi28134edb87 => 'Edit на карте';

  @override
  String get legacyUi0f873fbc31 => 'Написать на карту';

  @override
  String legacyUi48f6c8c8ac(Object value1) {
    return '$value1м';
  }

  @override
  String legacyUicde59da67c(Object value1) {
    return '$value1 минуты';
  }

  @override
  String get legacyUi4bd1e22ea7 => 'Необычный маршрут';

  @override
  String legacyUi198f442dfb(Object value1) {
    return 'Верхний $value1';
  }

  @override
  String legacyUibae08b3767(Object value1, Object value2) {
    return 'Рубрика $value1: $value2';
  }

  @override
  String get legacyUi93039e609d => 'Не устанавливается';

  @override
  String get legacyUid33a96e366 => 'Пик на карте';

  @override
  String get legacyUiecd575d434 =>
      'Видимый на живой карте и в оповещениях о близости.';

  @override
  String get legacyUi92a172ce15 =>
      'Скрыто от предупреждений; остаётся в списке.';

  @override
  String get legacyUi8019307fe5 => 'Необычные POI';

  @override
  String get legacyUid14e0c02a9 => 'Live Tracking доступен';

  @override
  String legacyUic814ea2b6e(Object value1) {
    return 'Старт работы: $value1';
  }

  @override
  String legacyUic926abedfd(Object value1) {
    return 'Обслуживание клиентов заканчивается: $value1';
  }

  @override
  String legacyUiae0052da76(Object value1) {
    return 'Покрытие поставщика истекает: $value1';
  }

  @override
  String legacyUi633ec01c21(Object value1, Object value2) {
    return '$value1 • $value2 дней';
  }

  @override
  String get legacyUicf765512cc => 'Отправлять…';

  @override
  String get legacyUi50756f98a3 => 'Запрос на обновление';

  @override
  String legacyUid52adacef9(Object value1) {
    return 'Запрос #$value1';
  }

  @override
  String get legacyUicfeb791a76 => 'Срок действия запроса';

  @override
  String legacyUif0d8958371(Object value1, Object value2, Object value3,
      Object value4, Object value5) {
    return '$value1\n$value2 • $value3 дней\n$value4 $value5\n\nВаш администратор должен подтвердить оплату, прежде чем сервис будет продлен.';
  }

  @override
  String get legacyUifdb17036d5 => 'OpenVTS пользователя';

  @override
  String legacyUif7e83b3f19(Object value1) {
    return 'Установить в дефолт ($value1)';
  }

  @override
  String legacyUi54e519da7f(Object value1) {
    return 'Ошибка: $value1';
  }

  @override
  String get legacyUi7eb29d3565 => 'Дата & Время';

  @override
  String get legacyUib1deb07e61 => 'Открытая геодезия';

  @override
  String get legacyUi1dce4bf43b => 'Открытое POI';

  @override
  String get legacyUi4a0d050737 => 'Открытый путь';

  @override
  String get legacyUib6bd42e4e7 => 'В процессе';

  @override
  String get legacyUi91edf8aff9 => 'На одном путешествии';

  @override
  String get legacyUi20c7c5522f => 'Готовы';

  @override
  String get legacyUi0a2b58e839 => 'Нет назначения';

  @override
  String get legacyUi6cf3d41f08 => 'Все трипсы';

  @override
  String get legacyUif7a616a336 => 'Доступ блокируется';

  @override
  String get legacyUiac7b5dd3a8 => 'Реципиент недоступен';

  @override
  String get legacyUi936d2e8552 => 'Вопрос транспортного средства';

  @override
  String get legacyUi51cea59031 => 'Проблема маршрута';

  @override
  String get legacyUia972b55b1a => 'Опишите вопрос для отправки.';

  @override
  String get legacyUie0cdc02f99 => '12 часов';

  @override
  String get legacyUif910251f7c => '24 часа';

  @override
  String get legacyUi34ce147724 => 'Левый в правую';

  @override
  String get legacyUida502a644e => 'Право на левый';

  @override
  String get legacyUiec45717e13 => 'Контактная служба для деталей.';

  @override
  String get legacyUi8a783eb3d6 => 'Заказ признанный .';

  @override
  String get legacyUi00e1e19595 => 'Начало путешествия';

  @override
  String get legacyUi0015b1903d =>
      'Экскурсии обычно начинаются с телеметрии транспортных средств. Используйте этот ручной парад только при начале поездки.';

  @override
  String get legacyUib20bd98ae2 => 'Добавить комментарий';

  @override
  String get legacyUi42477e82cf => 'Невозможно открыть навигацию.';

  @override
  String get legacyUiea0bd6ff3d => 'Полная остановка';

  @override
  String get legacyUi3d93beaa39 => 'Выберите непустой файл до 5 MB.';

  @override
  String get legacyUid2085cce0d => 'Выберите файл для загрузки.';

  @override
  String get legacyUid0193e6956 => 'Выберите тип документа.';

  @override
  String get legacyUif378218081 => 'Введите как минимум 2 символа.';

  @override
  String get legacyUi63f72dce85 => 'Выберите файл';

  @override
  String get legacyUi1255774559 => 'Задания сегодня';

  @override
  String get legacyUi3528465759 => 'Завершенные трипс';

  @override
  String get legacyUi28793a4155 => 'Завершенные остановки';

  @override
  String get legacyUi1683af6ce8 => 'Ожидание остановки';

  @override
  String mobilePluralTrips(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count поездок',
      few: '$count поездки',
      one: '$count поездка',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralBlockedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Исключено заблокированных машин: $count.',
      few: 'Исключено заблокированных машин: $count.',
      one: 'Исключено заблокированных машин: $count.',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralSelectedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано машин: $count',
      few: 'Выбрано машин: $count',
      one: 'Выбрано машин: $count',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralUsers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пользователей',
      few: '$count пользователя',
      one: '$count пользователь',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralActiveDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активных дней',
      few: '$count активных дня',
      one: '$count активный день',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralResults(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count результатов',
      few: '$count результата',
      one: '$count результат',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count машин',
      few: '$count машины',
      one: '$count машина',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count точек',
      few: '$count точки',
      one: '$count точка',
    );
    return '$_temp0';
  }

  @override
  String get relativeJustNow => 'Только сейчас';

  @override
  String relativeMinutesAgo(int count) {
    return '$countм назад';
  }

  @override
  String relativeHoursAgo(int count) {
    return '$count часа назад';
  }

  @override
  String relativeDaysAgo(int count) {
    return '$countд назад';
  }

  @override
  String get relativeYesterday => 'Вчера';

  @override
  String savingChangesForTab(String tab) {
    return '$tab изменения в…';
  }

  @override
  String unsavedChangesForTab(String tab) {
    return 'Вы не сохранили $tab изменения.';
  }

  @override
  String get saving => 'Сохранение…';

  @override
  String validationRequired(String field) {
    return '$field обязательно';
  }

  @override
  String validationAscii(String field) {
    return '$field должен содержать только символы ASCII';
  }

  @override
  String validationMinCharacters(String field, int count) {
    return '$field должен быть не менее $count символов';
  }

  @override
  String validationMaxCharacters(String field, int count) {
    return '$field должен быть $count символов или менее';
  }

  @override
  String validationMinDigits(String field, int count) {
    return '$field должна быть не менее $count цифр';
  }

  @override
  String validationMaxDigits(String field, int count) {
    return '$field должна быть $count цифр или меньше';
  }

  @override
  String validationNumeric(String field) {
    return '$field должна быть численной';
  }

  @override
  String validationMinimumCharacters(int count) {
    return 'Минимальный размер $count символа';
  }

  @override
  String get validationValidEmail =>
      'Введите действительный адрес электронной почты';

  @override
  String get validationValidNumber => 'Введите действительный номер';

  @override
  String get validationNonnegativeCredits =>
      'Кредит не может быть отрицательным';

  @override
  String get validationConfirmPassword => 'Пожалуйста, подтвердите пароль';

  @override
  String get validationPasswordsMismatch => 'Пароли не совпадают';

  @override
  String get validationStandardVin =>
      'VIN должен быть 17 альфа-цифровых символов (за исключением I, O, Q)';

  @override
  String get validationVinAlphanumeric =>
      'VIN должен содержать только буквы и цифры.';

  @override
  String get validationThisField => 'Это поле';

  @override
  String get validationFieldSimNumber => 'Номер SIM';

  @override
  String get mobileDataBackup => 'Backup данных';

  @override
  String get mobileEffectiveRetention => 'Эффективное удержание';

  @override
  String get mobileAdministratorLimit => 'Администратор Лимита';

  @override
  String get mobilePolicySource => 'Источник политики';

  @override
  String mobileUseAdministratorPolicy(String value1) {
    return 'Использование политики администратора ($value1)';
  }

  @override
  String get mobileRetentionCleanupNotice =>
      'Историческая телеметрия старше периода хранения удаляется путем плановой очистки. Увеличение сохранения не восстанавливает удаленные данные.';

  @override
  String mobileRetentionLimitError(String value1) {
    return 'Срок хранения не может превышать $value1 дня.';
  }

  @override
  String get mobileRetentionLoadError =>
      'Невозможно загрузить сохранение данных';

  @override
  String get mobileRetentionSaveError =>
      'Невозможно сохранить сохранность данных';

  @override
  String get mobileRetentionSaved => 'Обновление данных сохранения';

  @override
  String get mobileRetentionUnsupported =>
      'Сервер вернул неподдержанную политику сохранения. Редактирование является инвалидом.';

  @override
  String get mobileDiscardDetailChanges =>
      'Изменения будут потеряны. Продолжать ли?';

  @override
  String get mobileLiveTrackingReconnecting =>
      'Проследить за восстановлением соединения…';

  @override
  String get mobileLastConnection => 'Последняя связь';

  @override
  String get mobileTeamLoadError => 'Команда не могла быть загружена.';

  @override
  String get mobilePermissionsLoadError =>
      'Разрешения не могут быть загружены.';

  @override
  String get mobileActivityLoadError => 'Невозможно загрузить активность.';

  @override
  String get mobilePermissionsRetryError =>
      'Невозможно загрузить или сохранить разрешения. Пожалуйста, попробуйте еще раз';

  @override
  String get mobilePermissionMaps => 'Карты';

  @override
  String get mobilePermissionLandmarks => 'Ландшафты';

  @override
  String get mobilePermissionShareTracking => 'Поделиться следить за ссылкой';

  @override
  String get mobilePrivacyPolicyLink => 'Политика конфиденциальности';

  @override
  String get mobilePageLinkError =>
      'Невозможно открыть эту страницу. Пожалуйста, попробуйте еще раз';

  @override
  String get mobileInvalidServerQr =>
      'Этот код QR не содержит действительного сервера URL.';

  @override
  String get mobileServerUrlUpdated => 'URL обновленная версия';

  @override
  String get mobileServerUrlSaveFailed =>
      'Невозможно сохранить этот сервер URL. Попробуйте еще раз';

  @override
  String get mobileCameraConfigureManually =>
      'Камера недоступна. Настройка сервера URL вручную.';

  @override
  String get mobileScanServerQr => 'Сканирование сервера QR код';

  @override
  String get mobileServerQrInstruction =>
      'Наведите свою камеру на код QR с полным API URL.';

  @override
  String get mobileCameraPermissionManual =>
      'Камера недоступна. Проверьте разрешения камеры или настройте ее вручную.';

  @override
  String get mobileCameraUnavailableDevice =>
      'Сканирование камеры недоступно на этом устройстве.';

  @override
  String get mobileConfigureManually => 'Ручная конфигурация';

  @override
  String get mobileScanServerQrAction => 'Сканирование сервера QR код';

  @override
  String get mobileTrackingVehicleUnavailable =>
      'Это транспортное средство недоступно или больше не присваивается вашему аккаунту.';

  @override
  String get mobileClusterSafetyDescription =>
      'Группа близлежащих транспортных средств. Плотные изображения автоматически группируются, чтобы сохранить карту в отклике.';

  @override
  String get mobileWaitingForVehicle => 'В ожидании автомобиля…';

  @override
  String get mobileLicenseTrackingBlocked =>
      'Отслеживание недоступно: лицензия заблокирована';

  @override
  String get mobileServiceTrackingBlocked =>
      'Отслеживание недоступно: сервис заблокирован';

  @override
  String get mobileNoTrackingDevice =>
      'Нет присвоенного устройства отслеживания';

  @override
  String get mobileVehicleTracking => 'Прослеживание транспортных средств';

  @override
  String get mobileLastGps => 'Последний GPS';

  @override
  String get mobileCurrentMonthTransactionsEmpty =>
      'В этом месяце никаких сделок.';

  @override
  String get mobileViewAllHistory => 'Смотреть всю историю';

  @override
  String get mobileTrackVehicle => 'Тракторное транспортное средство';

  @override
  String get mobileGpsTimeUnavailable => 'GPS Недоступный';

  @override
  String get mobileWaitingGps => 'GPS место нахождения';

  @override
  String get mobileLiveConnectionConnected => 'Живое соединение подключено';

  @override
  String get mobilePauseFollowVehicle => 'Перерыв после автомобиля';

  @override
  String get mobileFollowVehicle => 'Следить за машиной';

  @override
  String get mobileVehicleNoLocation =>
      'Данный автомобиль пока не имеет действительного местоположения.';

  @override
  String get mobileLoadingVehicle => 'Загрузка транспортного средства…';

  @override
  String get mobileVehicleLoadRetry =>
      'Невозможно зарядить этот автомобиль. Ретри';

  @override
  String get mobileErrorSessionExpired =>
      'Ваша сессия закончилась. Пожалуйста, подпишитесь еще раз.';

  @override
  String get mobileErrorAccessDenied => 'У вас нет доступа к этой информации.';

  @override
  String get mobileErrorUnavailable => 'Эта информация больше не доступна.';

  @override
  String get mobileErrorTimeout =>
      'Заявление было выпущено в срок. Пожалуйста, попробуйте еще раз';

  @override
  String get mobileErrorRateLimit =>
      'Слишком много запросов. Пожалуйста, подождите мгновение и попробуйте еще раз.';

  @override
  String get mobileErrorServiceUnavailable =>
      'Эта информация временно недоступна. Пожалуйста, попробуйте снова позже.';

  @override
  String get mobileErrorConnection =>
      'Невозможность соединить. Проверьте подключение к интернету и попробуйте снова.';

  @override
  String get mobileErrorSecureConnection =>
      'Безопасное соединение установить не удалось. Пожалуйста, попробуйте снова позже.';

  @override
  String get mobileErrorCancelled =>
      'Запрос был отменен. Пожалуйста, попробуйте еще раз';

  @override
  String get mobileErrorRequest =>
      'Невозможность выполнить запрос. Пожалуйста, попробуйте еще раз';

  @override
  String get mobileErrorTimeZone =>
      'Невозможно обнаружить свою часовую зону. Перезагрузите приложение и попробуйте снова.';

  @override
  String get adminLogBilling => 'Оплата';

  @override
  String get adminAddDevice => 'Добавить Устройство';

  @override
  String get mobileBlockedOnPage => 'Блокированная на странице';

  @override
  String get mobileExpiringOnPage => 'Выпадает на страницу';

  @override
  String get validationAccountNameLetter =>
      'Название должно содержать не менее одной буквы';

  @override
  String get validationAccountNameCharacters =>
      'Имя содержит недействительные символы';

  @override
  String get validationAccountNameSpaces =>
      'Имя не может содержать последовательных пробелов';

  @override
  String get validationAccountUsernameLetter =>
      'Имя пользователя должно содержать как минимум одну букву';

  @override
  String get validationAccountUsernameCharacters =>
      'Имя пользователя содержит недействительные символы';

  @override
  String get validationAccountAddressText =>
      'Адрес содержит недействительный текст';

  @override
  String get validationAccountPostal => 'Введите действительный почтовый код';

  @override
  String get mobileCreateDriverError => 'Невозможно создать водитель.';

  @override
  String get mobileCreateSubuserError => 'Невозможно создать подпользователя.';

  @override
  String get mobileLabelErrorRetry => 'Повторить';

  @override
  String get mobileLabelLoadMore => 'Загрузить больше';

  @override
  String get mobileLabelDateEnd => 'Конец даты';

  @override
  String get mobileLabelValidationScopeRequired =>
      'Выберите минимум one Транспорт';

  @override
  String get mobileLabelFilterAlertSeverity => 'Серебрян';

  @override
  String get mobileLabelFilterAlertAckAcknowledged => 'признанный';

  @override
  String get mobileLabelFilterLogsCategory => 'Категория';

  @override
  String get mobileLabelFilterSensorSensor => 'сенсор';

  @override
  String get mobileLabelCatalogDetailsTitle => 'Сведения о машине';

  @override
  String get mobileLabelCatalogOverspeedTitle => 'Превышение скорости';

  @override
  String get mobileLabelCatalogGeofenceTitle => 'Геозона';

  @override
  String get mobileLabelCatalogSensorTitle => 'сенсор';

  @override
  String get mobileLabelKpiEngineHours => 'Двигатель часов';

  @override
  String get mobileLabelKpiCritical => 'Критический';

  @override
  String get mobileLabelKpiAcknowledged => 'признанный';

  @override
  String get mobileLabelDetailCopied => 'Копировать';

  @override
  String get mobileLabelDetailCopy => 'Копировать';

  @override
  String get mobileConfigureSensor => 'Конфигурировать сенсор';

  @override
  String get mobileCommandType => 'Тип командования';

  @override
  String get mobileCommandFields =>
      'Замена командных местодержателей перед отправкой';

  @override
  String get backendDiskPool => 'Задний диск Pool';

  @override
  String get listenerDiskPool => 'Слушать диск pool';

  @override
  String get diskPoolData => 'Диск Pool Data';

  @override
  String get poolUnavailable => 'Конверт недоступный';

  @override
  String get poolPending => 'Оцениваемые записи, ожидающие обработки';

  @override
  String get jobVehicleId => 'Автомобиль ID';

  @override
  String get jobDistance => 'Расстояние';

  @override
  String get jobMoving => 'В движении';

  @override
  String get jobTrips => 'Поездки';

  @override
  String get jobStatus => 'Статус';

  @override
  String get jobVehicle => 'Машина';

  @override
  String get jobVelocity => 'Скорость';

  @override
  String get jobEngine => 'двигатель';

  @override
  String get jobIdle => 'Холостой ход';

  @override
  String get jobStopped => 'Остановлено';

  @override
  String get jobAlerts => 'Оповещения';

  @override
  String get jobType => 'Тип';

  @override
  String get jobTop => 'Максимальная скорость';

  @override
  String get jobAverage => 'Средняя скорость';

  @override
  String get jobStart => 'Запустить';

  @override
  String get jobEnd => 'конец';

  @override
  String get jobLocation => 'Местоположение';

  @override
  String get jobDriver => 'Водитель';

  @override
  String get jobTimestamp => 'Дата и время';

  @override
  String get jobCreateError => 'Отчет не мог быть создан.';

  @override
  String get jobSeeSaved => 'Посмотреть сохранившиеся отчеты';

  @override
  String get jobSpeedLimit => 'Ограничение скорости';

  @override
  String get jobUnavailable => 'Выбор больше не доступен.';

  @override
  String get mobileAcknowledgement => 'признание';

  @override
  String get fleetAllLabel => 'Все';

  @override
  String get fleetTimeline => 'Тимлин';

  @override
  String get homeVersion => 'Версия';

  @override
  String get jobEmptyPlan => 'Нет поручений в этот период';

  @override
  String get jobEventTime => 'Время событий';

  @override
  String get jobLast => 'Последняя обновленная';

  @override
  String get jobGaps => 'Отчет о пробелах';

  @override
  String get jobIgnition => 'Зажигание';

  @override
  String get jobPacketType => 'Тип пакета';

  @override
  String get jobNotes => 'ноты';

  @override
  String get jobLocalTime => 'Время, отображаемое в местном устройстве';

  @override
  String get jobZone => 'Временная зона';

  @override
  String get jobYes => 'Да';

  @override
  String get jobNo => 'Нет';

  @override
  String get jobLoadError => 'Отчет не мог быть загружен.';

  @override
  String get mapFloat => 'Открытая плавающая карта';

  @override
  String get mapFloatError =>
      'Невозможно открыть плавучую карту. Проверьте разрешение на изображение в картинке для OpenVTS в настройках Android.';

  @override
  String get cameraLive => 'Прямой эфир';

  @override
  String get cameraLiveBadge => 'В ЭФИРЕ';

  @override
  String get cameraOffline =>
      'Дашкам оффлайн. Восстановите его, чтобы просматривать видео в прямом эфире или записанное.';

  @override
  String get cameraReplayFailed =>
      'Не смогла загрузить запись. Проверьте соединение и попробуйте снова.';

  @override
  String get cameraMute => 'Выключить звук';

  @override
  String get cameraUnmute => 'Включить звук';

  @override
  String get cameraVolume => 'Громкость видео';

  @override
  String get cameraTalk => 'Связаться с водителем';

  @override
  String get cameraStopTalk => 'Выключить микрофон';

  @override
  String get cameraMicPermission =>
      'Допустить доступ микрофона в Настройках, чтобы поговорить с водителем.';

  @override
  String get cameraTalkFailed => 'Интерком недоступен. Выключить микрофон';

  @override
  String get cameraResize => 'Потяните, чтобы изменить размер';

  @override
  String get cameraMove => 'Перетащите видео';

  @override
  String get cameraSpeed => 'Скорость воспроизведения';

  @override
  String get cameraReconnect => 'Восстановить связь…';

  @override
  String get cameraChannel => 'Канал';

  @override
  String get cameraAddWindow => 'Открыть канал в новом окне';

  @override
  String get cameraFloat => 'Открыть видео в режиме «Картинка в картинке»';

  @override
  String get cameraFloatError =>
      'Невозможно открыть плавающее видео. Проверьте разрешение на изображение в картинке для OpenVTS в настройках Android.';

  @override
  String get cameraShowWindow => 'Откройте окно на фронт';

  @override
  String cameraWindowLimit(int count) {
    return 'Одновременно можно открыть до $count видео окна. Закройте окно, чтобы открыть другой канал.';
  }

  @override
  String get cameraWait => 'Подключение к камере…';

  @override
  String get cameraRecordingWait => 'Загрузка записей…';

  @override
  String get cameraNoFrames =>
      'Нет видео с Dashcam. Проверьте его соединение и ретри.';

  @override
  String get cameraPaused =>
      'Видео остановилось, пока приложение находилось на фоне.';

  @override
  String get cameraFailed =>
      'Live Video недоступно. Проверьте камеру и ваш доступ.';

  @override
  String get cameraReplay => 'Просмотр записи';

  @override
  String get cameraRange => 'Выберите промежуток времени до 24 часов.';

  @override
  String get cameraNoVideo =>
      'Никаких записей на это время и качество. Попробуйте другое время или качество.';

  @override
  String get cameraBusy =>
      'Камера занята или недоступна. Закройте другие окна прямой трансляции или воспроизведения и повторите попытку.';

  @override
  String get cameraReplayEnd => 'Конец выбранной записи';

  @override
  String get cameraPlay => 'Воспроизвести видео';

  @override
  String get cameraExpand => 'Во весь экран';

  @override
  String get cameraShrink => 'Выйти из полноэкранного режима';

  @override
  String get cameraQuality => 'Качество записи';

  @override
  String get cameraOptimized => 'Оптимизировано';

  @override
  String get mapReplayLabel => 'Повтор';

  @override
  String get mapEventsLabel => 'События';
}
