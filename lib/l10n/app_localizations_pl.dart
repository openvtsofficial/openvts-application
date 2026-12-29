// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get networkOffline => 'Bez połączenia internetowego';

  @override
  String get shareTrackAction => 'Udostępnij';

  @override
  String get shareTrackFailure => 'Nie mogę podzielić się tym linkiem.';

  @override
  String get fleetRunningFor => 'Bieganie dla';

  @override
  String get fleetStoppedFor => 'zatrzymany dla';

  @override
  String get fleetHistoryChooseDay =>
      'Wybierz dzień, aby zobaczyć trasę, przystanki i harmonogram.';

  @override
  String get fleetHistorySelectDate => 'Wybierz Data';

  @override
  String get fleetHistoryEmptyDay => 'Żadnej historii na ten dzień.';

  @override
  String get fleetHistoryRouteSaved => 'Droga uratowana';

  @override
  String get fleetHistoryOptions => 'Opcje historyczne';

  @override
  String get fleetHistoryFilters => 'Stopy i nadmierne przyspieszenie';

  @override
  String get fleetHistorySaveRoute => 'Zapisz as Trasa';

  @override
  String get fleetHistoryExports => 'Pełna historia eksportu';

  @override
  String get fleetHistoryExportRequestFailed =>
      'Nie można wypełnić żądania eksportu. Spróbuj jeszcze raz.';

  @override
  String get fleetHistoryCancelExport => 'Anulowanie eksportu';

  @override
  String get fleetHistoryDownload => 'Pobierz';

  @override
  String get fleetHistoryRows => 'Wiersze';

  @override
  String get fleetHistorySaveFailed => 'Nie udało się uratować drogi.';

  @override
  String get fleetHistoryExportFailed => 'Nie można eksportować historii.';

  @override
  String get fleetHistoryStartPoint => 'Start punkt';

  @override
  String get fleetHistoryEndPoint => 'Koniec punktu';

  @override
  String get fleetHistoryMinimum => 'Minimalny stop (min)';

  @override
  String get fleetHistoryData => 'Dane';

  @override
  String get fleetHistoryProvisional => 'tymczasowego';

  @override
  String get fleetHistoryEstimated => 'Szacunkowe';

  @override
  String get fleetHistoryAverage => 'Avg Prędkość';

  @override
  String get fleetHistoryMaximum => 'Max Prędkość';

  @override
  String get fleetHistoryDurations => 'Długość';

  @override
  String get fleetHistoryMinStop => 'Mój stop';

  @override
  String get fleetVehicleDetails => 'Szczegóły pojazdu';

  @override
  String get fleetSpeed => 'Prędkość';

  @override
  String get fleetFrom => 'Od';

  @override
  String get fleetTo => 'Do';

  @override
  String get fleetEventDetails => 'Szczegóły wydarzenia';

  @override
  String get jobR01 => 'Działalność pojazdu i jego wykorzystanie';

  @override
  String get jobR02 => 'Raport Trip';

  @override
  String get jobR03 => 'Raport Landmark';

  @override
  String get jobR04 => 'Raport nadmierny';

  @override
  String get jobR05 => 'Raport Timeline';

  @override
  String get jobR06 => 'Raporty czujników';

  @override
  String get jobR07 => 'Raport ostrzegawczy';

  @override
  String get jobR08 => 'Raporty logowe';

  @override
  String get jobR09 => 'Śledzenie i GPS Jakość';

  @override
  String get jobR10 => 'Zachowanie kierowcy i bezpieczeństwo';

  @override
  String get jobR11 => 'Raport o aktywności użytkownika';

  @override
  String get jobR12 => 'Planowane vs Aktualny raport';

  @override
  String get jobR13 => 'Podsumowanie floty wykonawczej';

  @override
  String get jobSaved => 'Ratownicy raportów';

  @override
  String get jobAvailable => 'Dostępne raporty';

  @override
  String get jobNoSaved => 'Nie ma jeszcze zapisanych raportów';

  @override
  String get jobQueued => 'Kiełbasy';

  @override
  String get jobRunning => 'generując';

  @override
  String get jobCancelling => 'anulowanie';

  @override
  String get jobCancelled => 'Anulowane';

  @override
  String get jobFailed => 'Niepowodzenie';

  @override
  String get jobComplete => 'Zakończono';

  @override
  String get jobDaily => 'Okno czasu dziennego';

  @override
  String get jobAdvanced => 'Raporty ustawień';

  @override
  String get jobMine => 'Moja działalność';

  @override
  String get jobEveryone => 'Wszyscy użytkownicy dozwoleni';

  @override
  String get jobPlaces => 'Geofencje i miejsca';

  @override
  String get jobRadius => 'POI promień (m)';

  @override
  String get jobSensor => 'Czujniki';

  @override
  String get jobMin => 'Minimalne';

  @override
  String get jobMax => 'Maksymalna';

  @override
  String get jobGap => 'Dane o braku zgłoszeń (min)';

  @override
  String get jobDelay => 'Opóźnienie (min)';

  @override
  String get jobQuiet => 'Brak danych (h)';

  @override
  String get jobJump => 'Pozycja skoku (km/h)';

  @override
  String get jobDrift => 'GPS Drift (m)';

  @override
  String get jobReview => 'Sprawdź wybór, daty i limity.';

  @override
  String get jobNarrow => 'Wyszukaj, aby zobaczyć więcej meczów.';

  @override
  String get jobJourney => 'Zobacz podróż';

  @override
  String get jobRoute => 'Podróżowanie';

  @override
  String get jobDelete => 'Czy usunąć ten zapisany raport?';

  @override
  String get jobCancel => 'Anulowanie raportu generacji?';

  @override
  String get jobCheck =>
      'Sprawdź zapisane raporty przed ponownym generowaniem.';

  @override
  String get jobFull => 'Pełny raport eksportowy';

  @override
  String get jobResults => 'Wyniki';

  @override
  String get jobRecords => 'Rekordy';

  @override
  String get jobSpeed => 'Ograniczenie prędkości (km/h)';

  @override
  String get jobDeviceTime => 'Zespół Time Zone';

  @override
  String get jobPrevious => 'Poprzednia strona';

  @override
  String get jobNext => 'Następna strona';

  @override
  String get jobActive =>
      'Generowanie w tle. Możesz wrócić z zapisanych raportów.';

  @override
  String get fleetHourUnit => 'h';

  @override
  String get fleetSecondUnit => 's';

  @override
  String get fleetList => 'Lista';

  @override
  String get fleetIdle => 'Bieg jałowy';

  @override
  String get fleetNoData => 'Nie dane';

  @override
  String get fleetSearch => 'Wyszukiwanie nazwy lub płyty';

  @override
  String get fleetRestricted => 'Ograniczone';

  @override
  String get fleetNotReported => 'Aktualności jeszcze nie';

  @override
  String get fleetSpeedUnit => 'km/h';

  @override
  String get fleetDistanceToday => 'Dzisiejsza odległość';

  @override
  String get fleetEngineOn => 'Zapłon włączony';

  @override
  String get fleetEngineOff => 'Zapłon wyłączony';

  @override
  String get fleetUpdated => 'Ostatnia aktualizacja';

  @override
  String get fleetAllApps => 'Wszystkie aplikacje';

  @override
  String get fleetOpenMap => 'Otwarta mapa';

  @override
  String get fleetResetFilters => 'Jasne filtry';

  @override
  String get date => 'Data';

  @override
  String get time => 'Czas';

  @override
  String get direction => 'kierunek';

  @override
  String get units => 'Jednostki';

  @override
  String get appTitle => 'OpenVTS';

  @override
  String get settings => 'Ustawienia';

  @override
  String get localization => 'Lokalizacja';

  @override
  String get language => 'Język';

  @override
  String get theme => 'Motyw';

  @override
  String get dateFormat => 'Data formatu';

  @override
  String get timeFormat => 'Czas formatu';

  @override
  String get timezone => 'Strefa czasowa';

  @override
  String get use24Hour => '24 godziny czasu';

  @override
  String get save => 'Zapisz';

  @override
  String get cancel => 'Anuluj';

  @override
  String get edit => 'Edytuj';

  @override
  String get search => 'Szukaj';

  @override
  String get delete => 'Usuń';

  @override
  String get reset => 'Resetuj';

  @override
  String get close => 'Zamknij';

  @override
  String get back => 'Wstecz';

  @override
  String get next => 'Dalej';

  @override
  String get prev => 'Poprzedni';

  @override
  String get loading => 'Wczytywanie…';

  @override
  String get error => 'Błąd';

  @override
  String get success => 'Sukces';

  @override
  String get warning => 'Ostrzeżenie';

  @override
  String get light => 'Jasny';

  @override
  String get dark => 'Ciemny';

  @override
  String get system => 'Systemowy';

  @override
  String get en => 'angielski';

  @override
  String get hi => 'Hinduizm';

  @override
  String get ar => 'arabski';

  @override
  String get es => 'Hiszpański';

  @override
  String get fr => 'Francuski';

  @override
  String get pt => 'portugalski';

  @override
  String get profile => 'Profil';

  @override
  String get logout => 'Wyloguj się';

  @override
  String get login => 'Zaloguj się';

  @override
  String get register => 'Zarejestruj się';

  @override
  String get administrators => 'Administratorzy';

  @override
  String get payments => 'Płatności';

  @override
  String get support => 'Wsparcie';

  @override
  String get tickets => 'Bilety';

  @override
  String get home => 'Strona główna';

  @override
  String get dashboard => 'Pulpit';

  @override
  String get keepEditing => 'Kontynuuj edycję';

  @override
  String get discardChanges => 'Zmiany odrzucone';

  @override
  String get unsavedChanges => 'Niezabudowane zmiany';

  @override
  String get refresh => 'Odśwież';

  @override
  String get selectLanguage => 'Wybierz język';

  @override
  String get selectTheme => 'Wybierz temat';

  @override
  String get selectDateFormat => 'Wybierz format daty';

  @override
  String get selectTimeFormat => 'Wybierz format czasu';

  @override
  String get selectTimezone => 'Wybierz strefę czasową';

  @override
  String previewDate(String date) {
    return 'Wstęp: $date';
  }

  @override
  String previewTime(String time) {
    return 'Wstęp: $time';
  }

  @override
  String get settingsUpdated => 'Ustawienia aktualizowane';

  @override
  String get profileUpdated => 'Profil zaktualizowano.';

  @override
  String get localizationUpdated => 'Ustawienia lokalizacji zaktualizowane';

  @override
  String get failedToUpdate =>
      'Nie udało się zaktualizować. Proszę spróbować jeszcze raz.';

  @override
  String get noData => 'Brak dostępnych danych';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get confirmDiscard => 'Odstąpienie od niezaspokojonych zmian?';

  @override
  String confirmDiscardMessage(String tab) {
    return '$tab nie ma wyświetlania. Odrzucenie straci te zmiany.';
  }

  @override
  String get reportsTitle => 'Raporty';

  @override
  String get reportsSearchHint => 'Raporty poszukiwawcze…';

  @override
  String reportsNoResultsFor(Object query) {
    return 'Nie znaleziono żadnych informacji o \"$query\"';
  }

  @override
  String get reportsGenerate => 'Generowanie raportów';

  @override
  String get reportsGenerating => 'Generując…';

  @override
  String get reportsReset => 'Resetuj';

  @override
  String get reportsNoResults =>
      'Nie znaleziono wyników dla wybranych filtrów.';

  @override
  String get reportsScopeAll => 'Wszystkie Pojazdy';

  @override
  String get reportsScopeSingle => 'Jedno pojazd';

  @override
  String get reportsScopeMultiple => 'Wiele pojazdów';

  @override
  String get reportsScopeGroup => 'Grupa';

  @override
  String get reportsScopeSelectVehicle => 'Wybierz pojazd';

  @override
  String get reportsScopeSelectVehicles => 'Wybór pojazdów';

  @override
  String get reportsScopeSelectGroup => 'Wybierz grupę';

  @override
  String get reportsScopeSearchHint =>
      'Wyszukiwanie według nazwy, pliku lub IMEI…';

  @override
  String get reportsScopeDone => 'Gotowe';

  @override
  String reportsScopeNVehiclesSelected(Object count) {
    return '$count wybrane pojazdy';
  }

  @override
  String get reportsDateFrom => 'Start →';

  @override
  String get reportsDateTo => 'Koniec';

  @override
  String get adminRole => 'admin';

  @override
  String get users => 'Użytkownicy';

  @override
  String get vehicles => 'Pojazdy';

  @override
  String get drivers => 'Kierowcy';

  @override
  String get team => 'Zespół';

  @override
  String get inventory => 'Magazyn';

  @override
  String get map => 'Mapa';

  @override
  String get transactions => 'Transakcje';

  @override
  String get calendar => 'Kalendarz';

  @override
  String get logs => 'Dzienniki';

  @override
  String get plans => 'Plany';

  @override
  String get roles => 'Role';

  @override
  String get smtp => 'SMTP';

  @override
  String get settingsDescription =>
      'Zarządzaj profilem, lokalizacją i SMTP ustawieniami.';

  @override
  String get localizationDescription =>
      'Język, data/czas, jednostki i domyślne skupienie map.';

  @override
  String get whiteLabel => 'Biała etykieta';

  @override
  String get saveChanges => 'Zapisz zmiany';

  @override
  String get textDirection => 'Kierunek tekstu';

  @override
  String get languageAndDirection => 'Język & kierunek';

  @override
  String get languageAndDirectionSubtitle =>
      'Język interfejsu i kierunek tekstu.';

  @override
  String get dateAndTime => 'Data & Czas';

  @override
  String get dateAndTimeSubtitle => 'Format daty, styl czasu i strefa czasowa.';

  @override
  String get unitsAndTheme => 'Jednostki & Temat';

  @override
  String get unitsAndThemeSubtitle =>
      'Jednostki odległości i wygląd aplikacji.';

  @override
  String get defaultMapFocus => 'Mapy domyślne Focus';

  @override
  String get defaultMapFocusSubtitle =>
      'Początkowe mapy centrum i poziom zoomu.';

  @override
  String get couldNotLoadLocalization => 'Nie można wykonać lokalizacji.';

  @override
  String get localizationSaved => 'Lokalizacja uratowana';

  @override
  String get quickPresets => 'Szybkie precyzje';

  @override
  String get settingsHeaderSubtitle =>
      'Profil, branding, poczta, lokalizacja i preferencje platformy.';

  @override
  String get localizationPreview => 'Lokalizacja Preview';

  @override
  String get latitude => 'Szerokość geograficzna';

  @override
  String get longitude => 'Długość geograficzna';

  @override
  String get mapZoom => 'Mapa Zoom';

  @override
  String get mapCenter => 'Środek mapy';

  @override
  String get kilometers => 'Kilometry';

  @override
  String get miles => 'Mile';

  @override
  String get latitudeRequired => 'Latitude jest potrzebne.';

  @override
  String get validLatitude => 'Wprowadź ważną szerokość.';

  @override
  String get latitudeRange =>
      'Szerokość geograficzna musi być między -90 i 90.';

  @override
  String get longitudeRequired => 'Wymagane jest długie';

  @override
  String get validLongitude => 'Wprowadź ważną długość.';

  @override
  String get longitudeRange =>
      'Długość geograficzna musi być między -180 i 180.';

  @override
  String get mapZoomRequired => 'Wymagany jest zoom mapy.';

  @override
  String get validMapZoom => 'Wprowadź ważny poziom zoomu.';

  @override
  String get mapZoomRange =>
      'Zwiększenie mapy musi znajdować się w zakresie od 1 do 22.';

  @override
  String get unsupportedLanguageFallback =>
      'Zapisany język nie jest dostępny w aplikacji. Wybierz obsługiwany język; angielski jest obecnie używany.';

  @override
  String homeWorkspace(Object role) {
    return '$role stanowiska pracy';
  }

  @override
  String get homeAccessUnavailable =>
      'Dostęp do przestrzeni roboczej nie można odświeżyć. Przejdź do retry.';

  @override
  String get homeCopyright => '© 2026 Open VTS Wszelkie prawa zastrzeżone.';

  @override
  String get lightMode => 'Światło mody';

  @override
  String get darkMode => 'Ciemna moda';

  @override
  String get landmarksStudio => 'Studio Landmarks';

  @override
  String get trackLinks => 'ścieżka lewa';

  @override
  String get messages => 'Wiadomości';

  @override
  String get accounts => 'rachunki';

  @override
  String get notifications => 'Powiadomienia';

  @override
  String get operations => 'Operacje';

  @override
  String get server => 'Serwer';

  @override
  String get trips => 'Przejazdy';

  @override
  String get documents => 'Dokumenty';

  @override
  String get userRole => 'Użytkownik';

  @override
  String get subuserRole => 'Podwykonawca';

  @override
  String get driverRole => 'Kierowca';

  @override
  String get superadminRole => 'Superadmin';

  @override
  String get demoReadOnly => 'Demo • Czytanie tylko';

  @override
  String get security => 'Bezpieczeństwo';

  @override
  String get routeBuilderCreate => 'Utwórz Trasa';

  @override
  String get routeBuilderEdit => 'Edytuj Trasa';

  @override
  String get routeBuilderName => 'Trasa Nazwa';

  @override
  String get routeBuilderNameHint => 'Na przykład poranne dostawy';

  @override
  String get routeBuilderNameError =>
      'Wpisz nazwę trasy z co najmniej 2 znakami.';

  @override
  String get routeBuilderStops => 'Stopy';

  @override
  String get routeBuilderAddStop => 'Dodaj stop';

  @override
  String get routeBuilderEditStop => 'EDIT STOP';

  @override
  String get routeBuilderStopName => 'Stop nazwie';

  @override
  String get routeBuilderStopNameError => 'Wpisz nazwę od 1 do 160 znaków.';

  @override
  String get routeBuilderAddress => 'Adres (optional)';

  @override
  String get routeBuilderCoordinates => 'Koordynatorzy';

  @override
  String get routeBuilderLatitude => 'Szerokość geograficzna';

  @override
  String get routeBuilderLongitude => 'Długość geograficzna';

  @override
  String get routeBuilderCoordinateError =>
      'Wpisz ważną szerokość (−90 do 90) i długość (−180 do 180).';

  @override
  String get routeBuilderMap => 'Wybierz na mapie';

  @override
  String get routeBuilderMapHint =>
      'Naciśnij mapę, aby wybrać miejsce zatrzymania.';

  @override
  String get routeBuilderUseLocation => 'Użyj lokalizacji';

  @override
  String get routeBuilderPoi => 'Punkt zainteresowania';

  @override
  String get routeBuilderGeofence => 'Geostrefa';

  @override
  String get routeBuilderLandmarkSearch => 'Wyszukiwanie zapisanych znaczników';

  @override
  String get routeBuilderNoLandmarks =>
      'Nie ma zgodnych punktów z ważnymi współrzędnymi.';

  @override
  String get routeBuilderLandmarkError =>
      'Nie można było załadować zapisanych znaczników. Proszę spróbować jeszcze raz.';

  @override
  String get routeBuilderStopLimit =>
      'Jedna trasa może zawierać do 100 przystanków, w tym przystanek powrotny.';

  @override
  String get routeBuilderMinimumStops => 'Dodaj przynajmniej 2 odrębne stopy.';

  @override
  String get routeBuilderRoundTrip => 'Powrót do Start';

  @override
  String get routeBuilderRoundTripHint =>
      'Dodaj punkt wyjścia jako ostateczny cel.';

  @override
  String get routeBuilderOptimize => 'Optymalizacja zamówienia';

  @override
  String get routeBuilderOptimizeHint =>
      'Reorders zatrzymuje się przy użyciu odległości geograficznej, zachowując swój początek i cel. Odległość dojazdu jest obliczana osobno.';

  @override
  String get routeBuilderRoadPath => 'Preview Droga Drogowa';

  @override
  String get routeBuilderRouting => 'Obliczanie trasy jazdy…';

  @override
  String get routeBuilderRoutingError =>
      'Nie ma dostępnej trasy jazdy. Sprawdź lokalizacje zatrzymania lub połączenie, a następnie spróbuj ponownie.';

  @override
  String get routeBuilderReady => 'Droga do jazdy gotowe';

  @override
  String get routeBuilderChanged =>
      'Stopy się zmieniły. Zaplanuj nową trasę jazdy przed oszczędzaniem.';

  @override
  String get routeBuilderSaveError =>
      'Nie udało się uratować drogi. Proszę spróbować jeszcze raz.';

  @override
  String get routeBuilderAccessDenied =>
      'Nie masz uprawnień do tworzenia lub edytowania tras.';

  @override
  String get routeBuilderOrigin => 'Start →';

  @override
  String get routeBuilderDestination => 'Destinacja';

  @override
  String get routeBuilderWaypoint => 'Zatrzymaj';

  @override
  String get routeBuilderShapePoint => 'Droga kształtująca';

  @override
  String get routeBuilderMoveUp => 'Poruszaj się wcześniej';

  @override
  String get routeBuilderMoveDown => 'Później ruszamy';

  @override
  String get routeBuilderRemove => 'Usuń stop';

  @override
  String get routeBuilderNoStops =>
      'Dodaj punkt wyjścia i cel, a następnie wszelkie przystanki wzdłuż drogi.';

  @override
  String get routeBuilderSavedGeometry => 'Ratownicy drogi';

  @override
  String get routeBuilderEditingLoadError =>
      'Nie można było przejechać całej trasy. Wróć i spróbuj ponownie.';

  @override
  String get routeBuilderDiscardTitle => 'Zmiany w trasie wycieczkowej?';

  @override
  String get routeBuilderDiscardMessage =>
      'Twoje nieprzyjmowane zmiany trasy zostaną utracone.';

  @override
  String get routeBuilderDiscard => 'Odrzucenie';

  @override
  String get routeBuilderKeepEditing => 'Kontynuuj edycję';

  @override
  String get routeBuilderClose => 'Zamknij';

  @override
  String get routeBuilderRetry => 'Spróbuj ponownie';

  @override
  String get routeBuilderMapAttribution =>
      '© OpenStreetMap współpracownicy · Routing: OSRM';

  @override
  String get routeBuilderRouteDetails => 'Szczegóły trasy';

  @override
  String get routeBuilderMinutes => 'Minę';

  @override
  String get routeBuilderDistanceUnit => 'km';

  @override
  String get routeBuilderChooseSource => 'Dodaj stop od';

  @override
  String get routeBuilderLandmarksPermission =>
      'Zapisane znaki wymagają pozwolenia Landmarks.';

  @override
  String get routeBuilderShapeHint =>
      'Punkty kształtują ścieżkę drogową. Nie są to przestoje dostaw. Optymalizacja usuwa punkty kształtu.';

  @override
  String get routeBuilderGeofenceHint =>
      'Wykorzystuje centrum geofence. Potwierdź, że jest ona dostępna drogą.';

  @override
  String selectField(Object field) {
    return 'Wybór $field';
  }

  @override
  String searchField(Object field) {
    return 'Wyszukiwanie $field';
  }

  @override
  String noMatchingField(Object field) {
    return 'Nie zgadzam się $field';
  }

  @override
  String fieldRequired(Object field) {
    return '$field jest wymagane';
  }

  @override
  String get clearSelection => 'Wyczyść';

  @override
  String get clearSearch => 'Wyczyść Szukaj';

  @override
  String get noResults => 'Brak wyników';

  @override
  String get select => 'Wybierz';

  @override
  String get unableToLoad => 'Nie można ładować';

  @override
  String get mobileApiToken => 'API Tagi';

  @override
  String get mobileTokenOnce =>
      'Ten token jest wyświetlany tylko raz. Przechowuj je bezpiecznie. Każdy, kto ma dostęp do wybranych API uprawnień.';

  @override
  String get mobileSaveRecovery => 'Zapisz swoje kody odzyskiwania';

  @override
  String get mobileRecoveryHelp =>
      'Każdy kod działa raz, jeśli stracisz uwierzytelniacz. Zastępują one poprzednie kody odzyskiwania. Trzymaj je w bezpiecznym miejscu.';

  @override
  String get mobileCopiedSecurely => 'Kopię się. Przechowuj to bezpiecznie.';

  @override
  String get mobileSavedSecurely => 'Uratowaliśmy to bezpiecznie';

  @override
  String get mobileDone => 'Gotowe';

  @override
  String get mobileRevokeTokenQuestion => 'Czyli API odwołanie tokenów?';

  @override
  String mobileTokenStops(Object name) {
    return '$name nie będzie działać natychmiast.';
  }

  @override
  String get mobileRevoke => 'Odwołanie';

  @override
  String get mobileMfa => 'Wieloczynnikowe uwierzytelnianie';

  @override
  String get mobileMfaOn => 'MFA jest';

  @override
  String get mobileMfaOff => 'MFA Zakończył się';

  @override
  String get mobileMfaHelp =>
      'Zabezpiecz logowanie za pomocą aplikacji Authenticator.';

  @override
  String get mobileSecuritySessions =>
      'Zmiany zabezpieczeń wyłączają inne sesje i unieważniają istniejące API tokeny.';

  @override
  String mobileAddedDate(Object date) {
    return 'Dodaj $date';
  }

  @override
  String get mobileRemoveAuthenticator => 'Usuń autentykator';

  @override
  String get mobileAddAuthenticator => 'Dodaj autentykator';

  @override
  String get mobileSetupMfa => 'Zestaw MFA';

  @override
  String mobileRecoveryRemaining(Object count) {
    return '$count nieużywane kody odzyskiwania';
  }

  @override
  String get mobileReplaceRecovery => 'Zastąp kody odzyskiwania';

  @override
  String get mobileTurnOffMfa => 'Wyłącz MFA';

  @override
  String get mobileApiAccess => 'API Dostęp';

  @override
  String get mobileApiHelp =>
      'Tworzenie zaświadczeń dla integracji z uprawnieniami konta.';

  @override
  String get mobileReadWrite => 'Czytaj i pisz';

  @override
  String get mobileReadOnly => 'Czytaj tylko';

  @override
  String get mobileExpires => 'wygasają';

  @override
  String get mobileInactive => 'Nieaktywny';

  @override
  String get mobileRevokeToken => 'Odwołanie tokenów';

  @override
  String get mobileCreateToken => 'Tworzenie API tokenów';

  @override
  String get mobileDeleteAccount => 'Wyłącz konto';

  @override
  String get mobileDeleteWorkspaceHelp =>
      'Usuń swoje konto i dostęp do jego obszaru roboczego, w tym podużytkowników. Wszystkie sesje się kończą. Tej czynności nie można odwołać w aplikacji.';

  @override
  String get mobileDeleteSelfHelp =>
      'Usunąć swoje konto i zakończyć sesje. Tej czynności nie można odwołać w aplikacji.';

  @override
  String get mobileDeleteMyAccount => 'Usuń moje konto';

  @override
  String get mobilePasswordOnly =>
      'Przyszłe rejestracje będą wymagać tylko Twojego hasła.';

  @override
  String get mobileRecoveryReplaced =>
      'Poprzedni kod odzyskiwania przestanie działać.';

  @override
  String get mobileTokenName => 'Nazwa Token';

  @override
  String get mobileAuthenticatorName => 'Nazwa autentykatora';

  @override
  String get mobileEnterName => 'Wprowadź nazwę';

  @override
  String get mobileAccess => 'Dostęp';

  @override
  String get mobileExpiresAfter => 'Wygaśnie po';

  @override
  String mobileDays(Object count) {
    return '$count dni';
  }

  @override
  String get mobileCurrentPassword => 'Aktualne hasło';

  @override
  String get mobileEnterPassword => 'Wprowadź swoje hasło.';

  @override
  String get mobileAuthenticatorOrRecovery =>
      'Autentyfikator lub kod odzyskiwania';

  @override
  String get mobileEnterVerification => 'Wprowadź swój kod weryfikacyjny.';

  @override
  String get mobileDeleteConfirmation =>
      'Rozumiem, że moje konto i dostęp do przestrzeni roboczej zostaną usunięte.';

  @override
  String get mobileContinue => 'Kontynuuj';

  @override
  String get mobileSixDigits => 'Wpisz wszystkie 6 cyfr.';

  @override
  String get mobileConnectAuthenticator => 'Podłącz swój autoryzator';

  @override
  String get mobileScanQrHelp =>
      'Zeskanuj kod QR innym urządzeniem lub skopiuj klucz konfiguracji do aplikacji uwierzytelniającej. Konfiguracja wygaśnie za 10 minut.';

  @override
  String get mobileCopySetup => 'Kopiuj klucz Setup Key';

  @override
  String get mobileNewAuthenticatorCode => 'Nowy kod autentykatora';

  @override
  String get mobileVerifying => 'Sprawdzanie…';

  @override
  String get mobileConfirm => 'Potwierdź';

  @override
  String get mobileVerifySignIn => 'Potwierdź logowanie';

  @override
  String get mobileUnusedRecovery =>
      'Wpisz jeden z nieużywanych kodów odzyskiwania.';

  @override
  String get mobileAuthenticatorInstructions =>
      'Wprowadź sześciocyfrowy kod z aplikacji autentykatora.';

  @override
  String get mobileRecoveryCode => 'Kod odzyskiwania';

  @override
  String get mobileAuthenticatorCode => 'Kod z aplikacji uwierzytelniającej';

  @override
  String get mobileCompleteRecovery => 'Wpisz pełny kod odzyskiwania.';

  @override
  String get mobileVerifyAndSignIn => 'Potwierdź i zaloguj się';

  @override
  String get mobileUseAuthenticator => 'Użyj kodu autentycznego';

  @override
  String get mobileUseRecovery => 'Użyj kodu odzyskiwania';

  @override
  String get mobileBackSignIn => 'Wróć do logowania';

  @override
  String get mobileName => 'Nazwa';

  @override
  String get mobileCallingCode => 'Krajowy kod połączenia';

  @override
  String get mobileMobileNumber => 'Numer telefonu';

  @override
  String get mobileAddress => 'Adres';

  @override
  String get mobileCountry => 'Kraj';

  @override
  String get mobileState => 'Kraj / Prowincja';

  @override
  String get mobileCity => 'Miasto';

  @override
  String get mobilePostcode => 'Kod pocztowy';

  @override
  String get mobileChangePassword => 'Zmień hasło';

  @override
  String get mobileRequired => 'To pole jest potrzebne.';

  @override
  String get mobileValidEmail =>
      'Wpisz ważny adres e-mail w języku angielskim.';

  @override
  String get mobilePasswordSessions =>
      'Zmiana hasła oznacza, że wyłączysz się ze wszystkich sesji.';

  @override
  String get mobileNewPassword => 'Nowe hasło';

  @override
  String get mobilePasswordCharacters => 'Użyj 6-72 znaków angielskich.';

  @override
  String get mobileDifferentPassword => 'Wybierz inne hasło.';

  @override
  String get mobileConfirmPassword => 'Potwierdź Nowe hasło';

  @override
  String get mobilePasswordMismatch => 'Hasła nie pasują.';

  @override
  String get mobileChangesSaved => 'Zmiany uratowane';

  @override
  String get mobileLanguageCodeHelp =>
      'Wpisz kod językowy, taki jak en lub hi.';

  @override
  String get mobileReload => 'Reload';

  @override
  String get mobileEnterYourName => 'Wprowadź swoje imię.';

  @override
  String get mobileEnterCallingCode => 'Wpisz kod połączenia.';

  @override
  String get mobileValidMobile => 'Wpisz ważny numer telefonu komórkowego.';

  @override
  String get mobileSaveProfile => 'Zapisz profil';

  @override
  String get mobileDisplayPreferences => 'Preferencje wyświetlania';

  @override
  String get mobileDateFormat => 'Data formatu';

  @override
  String get mobileTimeFormat => 'Czas formatu';

  @override
  String get mobileDistanceUnit => 'Jednostka odległości';

  @override
  String get mobileTextDirection => 'Kierunek tekstu';

  @override
  String get mobileTimeOffset => 'Strefa czasowa offset';

  @override
  String get mobileLanguageCode => 'Kod językowy';

  @override
  String get mobileSavePreferences => 'Zapisz preferencje';

  @override
  String get mobileProofAccountChanged =>
      'Zmiana dostępu do konta. Znowu otwórz ten dowód podróży.';

  @override
  String get mobileActivity => 'aktywności';

  @override
  String get mobileAllStatuses => 'Wszystkie statystyki';

  @override
  String get mobileApproximateRoute => 'Stop Sequence - stopy numerowane';

  @override
  String get mobileAttention => 'Uwaga';

  @override
  String get mobileChooseRoute => 'Wybierz trasę';

  @override
  String get mobileValidSchedule => 'Wybierz ważny harmonogram.';

  @override
  String get mobileValidStartTime => 'Wybierz ważny czas rozpoczęcia.';

  @override
  String get mobileChooseVehicle => 'Wybierz pojazd';

  @override
  String get mobileChooseVehicleRoute => 'Wybierz pojazd i trasę.';

  @override
  String get mobileChooseEligibleVehicle => 'Wybierz odpowiedni pojazd';

  @override
  String get mobileEndDateAfterStart =>
      'Wybierz datę zakończenia na lub po dacie rozpoczęcia.';

  @override
  String get mobileChooseWeekday =>
      'Wybierz przynajmniej jeden dzień w tygodniu.';

  @override
  String get mobileChooseDate => 'Wybierz datę';

  @override
  String get mobileChooseDateRange => 'Wybierz zakres daty';

  @override
  String get mobileChooseDay => 'Wybierz dzień';

  @override
  String get mobileMultiDayHelp =>
      'Wybierz datę rozpoczęcia i zakończenia oraz czas podróży wielodniowej.';

  @override
  String get mobileFutureDate => 'Wybierz dzień lub później.';

  @override
  String get mobileCompleted => 'Zakończono';

  @override
  String get mobileCompletionAfterStart =>
      'Zakończenie musi nastąpić po rozpoczęciu.';

  @override
  String get mobileCreateRouteFirst =>
      'Stwórz trasę, aby rozpocząć planowanie.';

  @override
  String get mobileCreateSchedule => 'Tworzenie harmonogramu';

  @override
  String get mobileCreateTrip => 'Tworzenie trip';

  @override
  String get mobileDeleteSchedule => 'Wyłącz harmonogram';

  @override
  String get mobileDiscardChanges => 'Zmiany odrzucone';

  @override
  String get mobileDiscardTrip => 'Zmiany w trasie wycieczkowej?';

  @override
  String get mobileEditRecurring => 'Edit Powtarzający się harmonogram';

  @override
  String get mobileEditSchedule => 'Edit harmonogram';

  @override
  String get mobileEndDate => 'Koniec daty';

  @override
  String get mobileEndSchedule => 'Koniec harmonogramu';

  @override
  String get mobileEndTime => 'End Czas';

  @override
  String get mobileEndTimeAfterStart =>
      'Czas zakończenia musi być późniejszy niż czas rozpoczęcia.';

  @override
  String get mobileEndsOptional => 'Zakończenie (opcjonalne';

  @override
  String get mobileTripTitleLength => 'Wpisz tytuł od 2 do 120 znaków.';

  @override
  String get mobileAtLeastTwo => 'Wpisz co najmniej 2 znaki';

  @override
  String get mobileAtLeastThree => 'Wpisz co najmniej 3 znaki';

  @override
  String get mobileExpandRoute => 'Rozszerzenie mapy trasy';

  @override
  String get mobileFitRoute => 'Dobra droga';

  @override
  String get mobileNoGpsPlanning =>
      'GPS nie ma żadnych powiązań. Wycieczkę można zaplanować, ale śledzenie na żywo nie będzie dostępne.';

  @override
  String get mobileKeepEditing => 'Kontynuuj edycję';

  @override
  String get mobileKeepSchedule => 'Trzymaj harmonogram';

  @override
  String get mobileLastKnownPosition => 'Ostatnia znana pozycja pojazdu';

  @override
  String get mobileLatestStart => 'Ostatni czas rozpoczęcia';

  @override
  String get mobileNextMonth => 'Następny miesiąc';

  @override
  String get mobileNoEligible =>
      'Nie ma dostępnego pojazdu kwalifikującego się.';

  @override
  String get mobileNoEligibleHelp =>
      'Nie ma dostępnego pojazdu kwalifikującego się. Przypisywanie aktywnego kierowcy do aktywnego pojazdu przed planowaniem.';

  @override
  String get mobileNoRecordsView => 'Brak zapisów na ten pogląd.';

  @override
  String get mobileNoRouteGps =>
      'Brak trasy lub GPS współrzędnych jest dostępny dla tej podróży.';

  @override
  String get mobileStopsWithoutGeometry =>
      'Numerowane przystanki • geometria trasy niedostępna';

  @override
  String get mobilePause => 'Wstrzymaj';

  @override
  String get mobilePlanTrip => 'Plan podróży';

  @override
  String get mobilePlannedNumbered => 'Planowana trasa • numerowane przystanki';

  @override
  String get mobilePreviousMonth => 'Poprzedni miesiąc';

  @override
  String get mobileReasonRemark => 'Powód / uwaga';

  @override
  String get mobileRecurring => 'powtarzające się';

  @override
  String get mobileRecurringSchedule => 'Powtarzający się harmonogram';

  @override
  String get mobileRecurringActions =>
      'Powtarzające się działania w harmonogramie';

  @override
  String get mobileRefreshPlanning => 'Opcje planowania odświeżania';

  @override
  String get mobileRefreshSchedule =>
      'Odśwież ten harmonogram przed jego edytowaniem.';

  @override
  String get mobileRemarkOptional => 'Opis (opcjonalnie )';

  @override
  String get mobileRemoveEndDate => 'Usuń datę zakończenia';

  @override
  String get mobileRepeatOn => 'Powtarza się';

  @override
  String get mobileResume => 'Podsumowanie';

  @override
  String get mobileRoute => 'Trasa';

  @override
  String get mobileRunning => 'W ruchu';

  @override
  String get mobileSaveShareProof => 'Zapisz lub udostępnij dowód';

  @override
  String get mobileSaveSchedule => 'Zapisz harmonogram';

  @override
  String get mobileSchedule => 'harmonogram';

  @override
  String get mobileScheduleSaved => 'Harmonogram uratowany';

  @override
  String get mobileSearchRoutes => 'Szukaj tras';

  @override
  String get mobileSearchVehicleDriver =>
      'Wyszukiwanie pojazdu, płyty lub kierowcy';

  @override
  String get mobileSkipDates => 'Data przejazdu (opcjonalnie)';

  @override
  String get mobileSkipDatesRange =>
      'Data przejazdu musi znajdować się w obrębie zakresu dat harmonogramu.';

  @override
  String get mobileStartTime => 'Czas rozpoczęcia';

  @override
  String get mobileStarts => 'Starty';

  @override
  String get mobileStatus => 'Statusem';

  @override
  String get mobileSubmittedProofs => 'Przedstawione dowody';

  @override
  String get mobileAnyTimeDay =>
      'Kierowca może rozpocząć pracę w dowolnym momencie wybranego dnia.';

  @override
  String get mobileStartWindowHelp =>
      'Kierowca może uruchomić się w tym oknie czasowym. Koniec okna nie jest czasem zakończenia podróży.';

  @override
  String get mobileRequestFailed =>
      'Wniosku nie udało się zakończyć. Proszę o odświeżenie i spróbuj ponownie.';

  @override
  String get mobileRouteUnavailable =>
      'Zapisana trasa nie jest dostępna do planowania. Odśwież trasy i spróbuj ponownie.';

  @override
  String get mobileAccountTimeHelp =>
      'Podróż rozpoczyna się w określonym czasie w strefie czasowej konta.';

  @override
  String get mobilePdfPreviewFailed =>
      'PDF nie mogło być przewidziane. Użyj funkcji Zapisz lub udostępnij, aby otworzyć ją w innej aplikacji.';

  @override
  String get mobileImagePreviewFailed =>
      'Tego obrazu nie można było przewidzieć. Użyj funkcji Zapisz lub udostępnij, aby otworzyć ją w innej aplikacji.';

  @override
  String get mobileToday => 'Dzisiaj';

  @override
  String get mobileTripCreated => 'Trip stworzony';

  @override
  String get mobileTripDetails => 'Szczegóły Trip';

  @override
  String get mobileTripRoute => 'Trójkątny szlak';

  @override
  String get mobileTripTitle => 'Tytuł Trip';

  @override
  String get mobileProofShareFailed =>
      'Nie mogę się podzielić tym dowodem. Proszę spróbować jeszcze raz.';

  @override
  String get mobileUnavailableVehicles => 'Niewystarczające pojazdy';

  @override
  String get mobileMaxSkipDates => 'Użyj przy maksymalnie 100 datach skip';

  @override
  String get mobileRemarkLength => 'Użyj maksymalnie 600 znaków do komentarza.';

  @override
  String get mobileValidDates => 'Użyj ważnych dat w formacie YYY-MM-DD';

  @override
  String get mobileVehicleGpsPosition => 'GPS pozycja samochodu';

  @override
  String get mobileVehicleDriver => 'pojazd i kierowca';

  @override
  String get mobileVehicleRoute => 'Pojazd i trasa';

  @override
  String get mobileViewTrip => 'Zobacz trip';

  @override
  String get mobileDatesPerLine => 'YYYY-MM-DD, jedna data na linię';

  @override
  String get mobileDiscardPlanningHelp =>
      'Twoje niezapisane zmiany w planie zostaną utracone. Uratowane drogi pozostaną dostępne.';

  @override
  String mobileTimesTimezone(Object timezone) {
    return 'Czas użycia $timezone.';
  }

  @override
  String mobileStopsCount(Object count) {
    return '$count zatrzymania';
  }

  @override
  String mobileTripsCount(Object count) {
    return '$count trójka';
  }

  @override
  String mobileLoadMoreCount(Object loaded, Object total) {
    return 'Ładuj więcej ($loaded z $total)';
  }

  @override
  String mobileScheduledDate(Object date) {
    return 'Wpisy: $date';
  }

  @override
  String mobileEndsDate(Object date) {
    return 'Zakończenie: $date';
  }

  @override
  String mobileNextDate(Object date) {
    return 'Następny: $date';
  }

  @override
  String mobileGpsStatus(Object status) {
    return 'Samochód GPS: $status';
  }

  @override
  String mobileLastPosition(Object date) {
    return 'Ostatnia pozycja: $date';
  }

  @override
  String mobileActualDistance(Object distance) {
    return 'Aktualna odległość: $distance km';
  }

  @override
  String mobileTripScore(Object value) {
    return 'Wynik trasy: $value';
  }

  @override
  String mobileStopsProgress(Object completed, Object total) {
    return '$completed/$total zatrzymania';
  }

  @override
  String mobileScheduleAction(Object action) {
    return '$action Czyli w kolejnym rozdziale?';
  }

  @override
  String get dateRangeSelect => 'Wybierz Zakres dat';

  @override
  String get dateRangeChoose => 'Wybierz zakres daty';

  @override
  String get dateTimeRangeChoose => 'Wybierz datę i czas';

  @override
  String get dateRangeFrom => 'Od';

  @override
  String get dateRangeTo => 'Do';

  @override
  String get dateRangeSelected => 'Wybrany zakres';

  @override
  String get dateRangeStartTime => 'Start Czas';

  @override
  String get dateRangeEndTime => 'End Czas';

  @override
  String get dateRangeSelectStartTime => 'Wybierz czas rozpoczęcia';

  @override
  String get dateRangeSelectEndTime => 'Wybierz czas zakończenia';

  @override
  String get dateRangeInvalidTime =>
      'Czas zakończenia musi być po czasie rozpoczęcia.';

  @override
  String get dateRangeCustom => 'KODY';

  @override
  String get dateRangeLastHour => 'Ostatnia godzina';

  @override
  String get dateRangeLast3Hours => 'Ostatnie 3 godziny';

  @override
  String get dateRangeLast6Hours => 'Ostatnie 6 godzin';

  @override
  String get dateRangeLast12Hours => 'Ostatnie 12 godzin';

  @override
  String get dateRangeLast24Hours => 'Ostatnie 24 godziny';

  @override
  String get dateRangeToday => 'Dzisiaj';

  @override
  String get dateRangeYesterday => 'Wczoraj';

  @override
  String get dateRangeThisWeek => 'W tym tygodniu';

  @override
  String get dateRangeLastWeek => 'W zeszłym tygodniu';

  @override
  String get dateRangeLast7Days => 'Ostatnie 7 dni';

  @override
  String get dateRangeLast30Days => 'Ostatnie 30 dni';

  @override
  String get apply => 'Zastosuj';

  @override
  String get calendarToday => 'Dzisiaj';

  @override
  String get calendarPreviousMonth => 'Poprzedni miesiąc';

  @override
  String get calendarNextMonth => 'Następny miesiąc';

  @override
  String get calendarExpiry => 'wyczerpują';

  @override
  String get legacyUi869d62ddcd => ' Aby włączyć przycisk.';

  @override
  String get legacyUi7f4f41c8c3 => '#RRGGBB';

  @override
  String get legacyUi9515360684 => '+ Dodaj nowe urządzenie';

  @override
  String get legacyUi6116c134de => '+ Tworzenie nowego planu';

  @override
  String get legacyUic10e9a1c41 => '+ Tworzenie nowego użytkownika';

  @override
  String get legacyUi5e9a7040e4 => '2 cyfry';

  @override
  String get legacyUia0483eec37 => '3 cyfry';

  @override
  String get legacyUi3994dbd48e => '6 - 35 znaków';

  @override
  String get legacyUi250e268e83 => '7 do 15 cyfr';

  @override
  String get legacyUie69a9a5ee9 => '7 dni użytkowania';

  @override
  String get legacyUib8cee60c75 =>
      'Podużytkownik może korzystać tylko z funkcji i raportów dostępnych dla Twojego konta. Ustawienia i bezpieczeństwo konta pozostają dostępne.';

  @override
  String get legacyUif0ee13e963 => 'Ograniczony dostęp';

  @override
  String get legacyUi6e702cb4e0 => 'Status konta';

  @override
  String get legacyUi6d6eba9279 => 'Konto Dostęp';

  @override
  String get legacyUi82cf8a5fc7 => 'Konto ustawień';

  @override
  String get legacyUi9beb96dac8 => 'Uznanie';

  @override
  String get legacyUibf539b1d10 => 'Acme Logistics Pvt. Ltd.';

  @override
  String get legacyUic3cd636a58 => 'Działania';

  @override
  String get legacyUia733b809d2 => 'Aktywny';

  @override
  String get legacyUi15cf579b89 => 'Aktywny czas trwania';

  @override
  String get legacyUifaa171bc07 => 'Aktywny Pojazd';

  @override
  String get legacyUibde34d0278 => 'Aktywny status';

  @override
  String get legacyUi14c5b09cd4 => 'Szczegóły działalności';

  @override
  String get legacyUifbed23bc25 => 'Dzienniki aktywności';

  @override
  String get legacyUie35effbf63 => 'Data aktywności Range';

  @override
  String get legacyUicbd19b5c39 => 'Aktorka';

  @override
  String get legacyUi7980ca2475 => 'Użytkownik Aktor';

  @override
  String get legacyUi4ac5084db4 => 'Dodaj urządzenie lub SIM';

  @override
  String get legacyUiaa752d14b8 => 'Dodaj Kierowca';

  @override
  String get legacyUi224f2486e6 => 'Dodaj inventory';

  @override
  String get legacyUi1836b111cd => 'Dodaj meta row';

  @override
  String get legacyUi31dd5bb29e => 'Dodaj nowy zespół';

  @override
  String get legacyUi47b2149c9c => 'Dodaj plan';

  @override
  String get legacyUic08d1e9d3f => 'Dodaj czujnik';

  @override
  String get legacyUi12071f1c87 => 'Dodaj nowy plan lub zmień wyszukiwanie.';

  @override
  String get legacyUic0c181937e => 'Dodaj atrybuty';

  @override
  String get legacyUi5367d642e2 => 'Dodaj kredyty';

  @override
  String get legacyUi1fa55e4562 => 'Dodaj metadane row';

  @override
  String get legacyUi7be087b7a7 => 'Dodaj dowód';

  @override
  String get legacyUib68734c259 => 'Dodano';

  @override
  String get legacyUi41b5f2e6ae => 'Dodatkowe notatki';

  @override
  String get legacyUid5e920a5cb => 'Adres Linia';

  @override
  String get legacyUi7748043229 => 'Szczegóły adresowe i geograficzne.';

  @override
  String get legacyUi4faa35048a => 'Admin login wniosek zakończony.';

  @override
  String get legacyUi1eda23758b => 'Administratorzy';

  @override
  String get legacyUi3df513225f => 'Administrator stworzył';

  @override
  String get legacyUif981236722 => 'Dotknięte pojazdy';

  @override
  String get legacyUib7fb586ff2 => 'lotnisko';

  @override
  String get legacyUi25f8c55de8 => 'Alarm';

  @override
  String get legacyUib5faca3a78 => 'Typ ostrzeżenia';

  @override
  String get legacyUic03d80790d => 'Wszystkie admins';

  @override
  String get legacyUi0b313a76be => 'Wszystkie kraje';

  @override
  String get legacyUiffeed47b5a => 'Wszyscy dostawcy';

  @override
  String get legacyUi4745c5dce5 => 'Cały czas';

  @override
  String get legacyUieb672cb3ba => 'Wszystkie typy';

  @override
  String get legacyUib4f25a1426 => 'Wszyscy użytkownicy';

  @override
  String get legacyUidd9eb32418 => 'Wszystkie Pojazdy';

  @override
  String get legacyUi060be00f4f => 'Wszystkie kategorie';

  @override
  String get legacyUi0aaede0bb1 =>
      'Wszystkie powiadomienia oznaczone jako przeczytane.';

  @override
  String get legacyUi30c8a0fc9c => 'Wszystkie typy';

  @override
  String get legacyUice832d9b31 => 'Wszyscy użytkownicy';

  @override
  String get legacyUie512a2f10a => 'Pozwól historii';

  @override
  String get legacyUif8f993b052 => 'Pozwala na dostęp do historii trasy.';

  @override
  String get legacyUi1ffee134b1 =>
      'Pozwala użytkownikom na zalogowanie się do demo.';

  @override
  String get legacyUie5d30dc481 => 'Zakres dopuszczalny: 10–300';

  @override
  String get legacyUi22786d42cc => 'Wysokość';

  @override
  String get legacyUi43dc8532f7 => 'kwoty';

  @override
  String get legacyUi76aa32f207 => 'Ilość *';

  @override
  String get legacyUia01154a861 => 'Ilość Override';

  @override
  String get legacyUi7d66157b06 => 'Wartość musi wynosić od 0,01 do 9999999.99';

  @override
  String get legacyUib34440b2cd => 'Ilość nadwyżek';

  @override
  String get legacyUib757c50159 =>
      'Wsparcie dla maksymalnie 2 miejsc dziesiętnych';

  @override
  String get legacyUic8c3ba95bb =>
      'Analityka pojawi się, gdy płatności będą dostępne.';

  @override
  String get legacyUif6c665f4fe =>
      'Analityka pojawi się, gdy transakcje będą dostępne.';

  @override
  String get legacyUi6b2a78a8f7 => 'Zastosuj Filtry';

  @override
  String get legacyUi2444928438 => 'przydzielone';

  @override
  String get legacyUi561f6317fe => 'Przydziel kierowcę';

  @override
  String get legacyUi3d2183f9ae => 'Zlecenie wybrane';

  @override
  String get legacyUi5e97289597 => 'Przypisanie użytkownika';

  @override
  String get legacyUib8db201262 => 'przydzielony pojazd';

  @override
  String get legacyUi20b5675c39 => 'Przydzielanie pojazdów';

  @override
  String get legacyUic403a13c66 =>
      'Przypisz jeden lub więcej pojazdów do tego podużytkownika.';

  @override
  String get legacyUie12261bf18 =>
      'Przypisywanie użytkowników do tego kierowcy.';

  @override
  String get legacyUi41c90cdeef =>
      'Przypisywanie użytkowników do tego pojazdu.';

  @override
  String get legacyUi32265d6dad =>
      'Przypisywanie pojazdów do konfigurowania podstawowych powiadomień.';

  @override
  String get legacyUi117326ffd2 =>
      'Przypisywanie pojazdów do konfigurowania powiadomień o czasie trwania.';

  @override
  String get legacyUi74dfd6593f =>
      'Przypisywanie pojazdów do konfigurowania powiadomień geofence.';

  @override
  String get legacyUi8c6586176a =>
      'Przypisywanie pojazdów do konfigurowania powiadomień o nadmiernej prędkości.';

  @override
  String get legacyUi086854873d =>
      'Przypisywanie pojazdów do konfigurowania powiadomień o trasie.';

  @override
  String get legacyUie24e824b68 => 'przydzielony';

  @override
  String get legacyUie94ba984c3 => 'przydzielone pojazdy';

  @override
  String get legacyUie55df441e8 => 'przydzielone';

  @override
  String get legacyUi0c686b74d7 =>
      'Przynajmniej 5 znaków. Zmiany są audytowane.';

  @override
  String get legacyUi1afff0157c => 'Atakuj';

  @override
  String get legacyUi0c431f4969 => 'Załącznik do pliku';

  @override
  String get legacyUi137135dbf6 => 'Załączniki plików';

  @override
  String get legacyUi2286866966 => 'URL nie jest dostępna.';

  @override
  String get legacyUib6b6277691 => 'Droga do załączania nie jest dostępna.';

  @override
  String get legacyUi1b30607d41 => 'Klucze atrybutów muszą być unikalne.';

  @override
  String get legacyUia6652617f2 => 'atrybuty';

  @override
  String get legacyUi7c62a14244 => 'Dostępne';

  @override
  String get legacyUicdc93143c6 => 'Avg';

  @override
  String get legacyUib1ff8731de => 'Avg Prędkość';

  @override
  String get legacyUi3e6e9b59e4 => 'Backend Tokeny';

  @override
  String get legacyUib15950ccc9 => 'Backend Tokeny';

  @override
  String get legacyUief5c48114b => 'Sprawdzone backendy';

  @override
  String get legacyUidd96994d01 => 'Backup';

  @override
  String get legacyUi775fe0e609 => 'Backup / retencja danych';

  @override
  String get legacyUi17ef50d8f8 => 'Transfer bankowy';

  @override
  String get legacyUi1007a1a728 => 'Bank ref / UTR / Identyfikator transakcji';

  @override
  String get legacyUi5be1ae92e8 => 'Bank transferowy / UTR / transakcja ref';

  @override
  String get legacyUi6b57349e97 => 'URL pozycje w zakładce';

  @override
  String get legacyUiaa2c96dacf => 'Podstawowe';

  @override
  String get legacyUic73c27be48 => 'Podstawowe dane konta dla loginu kierowcy.';

  @override
  String get legacyUi904d23cb6a => 'Podstawowa identyfikacja nowego pojazdu.';

  @override
  String get legacyUi99613c74ce => 'Zablokowane';

  @override
  String get legacyUi584522b903 => 'Marka i szczegóły kontaktowe';

  @override
  String get legacyUibfc8921ede => 'Kolorowy Brand';

  @override
  String get legacyUi54a2cf5e63 => 'Browserów';

  @override
  String get legacyUi73e0b16797 =>
      'Ikony przeglądarki Tab. ICO, PNG lub SVG. Max 2 MB.';

  @override
  String get legacyUicfadbd7a57 => 'przez';

  @override
  String get legacyUi42878ce3fa => 'Użycie CPU';

  @override
  String get legacyUi37efa8a990 => 'Kawiarnia';

  @override
  String get legacyUi26b937c51d => 'Anulowanie wniosku o odnowienie?';

  @override
  String get legacyUi84837a2168 => 'Anuluj prośbę';

  @override
  String get legacyUi2738a0a1db =>
      'Nie można ładować poleceń bez szczegółów pojazdu.';

  @override
  String get legacyUi4d4ce73b15 => 'Karty';

  @override
  String get legacyUi758ec54e43 => 'gotówką';

  @override
  String get legacyUi6ccb60071b => 'Kategorie';

  @override
  String get legacyUi49289db43e => 'Zmień hasło';

  @override
  String get legacyUi6fc0529f2d => 'Zmiana statusu';

  @override
  String get legacyUica5df1dad1 => 'Wybierz zakres czasu daty';

  @override
  String get legacyUid2174d8075 => 'Wybierz replay range';

  @override
  String get legacyUi66542fe55c =>
      'Wybierz plan, datę rejestracji i powód 5–500 znaków.';

  @override
  String get legacyUi7db804aa37 =>
      'Wybierz pojazdy, opcje wygaśnięcia i udostępniania.';

  @override
  String get legacyUi037c5eba86 => 'Miasto (optional)';

  @override
  String get legacyUief153831d1 => 'Miasto jest wymagane';

  @override
  String get legacyUi8da6bb0466 => 'Sprzątanie zakończone';

  @override
  String get legacyUi381c4bf1d4 => 'Jasne filtry';

  @override
  String get legacyUicdb64ef80e => 'Jasny zakres dat';

  @override
  String get legacyUid3c69afc35 => 'Jasne daty';

  @override
  String get legacyUi1bf7452cd6 => 'Jasne wygaśnięcie';

  @override
  String get legacyUi40b66a41b8 => 'Jasna data wygaśnięcia';

  @override
  String get legacyUi92e60a4db3 => 'Wyczyść Odtwarzanie';

  @override
  String get legacyUi53dde4f2c0 =>
      'Dochody klientów pojawią się po zarejestrowaniu płatności.';

  @override
  String get legacyUide4e7f6fad => 'Zamknięty szuflady';

  @override
  String get legacyUi3dc631324c => 'Bliska mapa';

  @override
  String get legacyUid75dc68bbd => 'Klastry';

  @override
  String get legacyUiadac69379a => 'Kodeks';

  @override
  String get legacyUiea6ac41a6a => 'Kod jest wymagany.';

  @override
  String get legacyUi5b0f7590d0 => 'Zebrane';

  @override
  String get legacyUi8901895fb1 => 'Komendy';

  @override
  String get legacyUif7e08456d0 => 'Szczegóły polecenia';

  @override
  String get legacyUi6c4cb3de03 => 'Tekst polecenia';

  @override
  String get legacyUibfed234d46 => 'Komendy niedostępne';

  @override
  String get legacyUi45e5f3f72e => 'polecenia';

  @override
  String get legacyUi7a1994999d => 'Spółka';

  @override
  String get legacyUi8599f5cc48 => 'Nazwa firmy';

  @override
  String get legacyUi1e5f7dc45c => 'Nazwa firmy';

  @override
  String get legacyUib55887f633 => 'Firma aktualizowana';

  @override
  String get legacyUi657063c67c => 'Firma zaktualizowała';

  @override
  String get legacyUif1ab0a6f4e => 'Pełna ręczna';

  @override
  String get legacyUif14ebb39ce => 'Konfiguracja wersji';

  @override
  String get legacyUi755bea99c0 => 'Konfiguracja jest aktualizowana.';

  @override
  String get legacyUic69463a5a9 => 'Konfiguracja wysyłki poczty wychodzącej.';

  @override
  String get legacyUic2d404cb7b => 'Potwierdź hasło';

  @override
  String get legacyUiea3723a45c => 'Potwierdzenie zwiększonego dostępu';

  @override
  String get legacyUi4a7c565d4c => 'Potwierdź hasło';

  @override
  String get legacyUi5febc18b54 => 'Potwierdź płatność';

  @override
  String get legacyUi05a7fffae1 => 'Potwierdzenie otrzymanego płatności';

  @override
  String get legacyUi90d96c7cec => 'Słowo potwierdzenie';

  @override
  String get legacyUic2f9b7b489 => 'Połączony';

  @override
  String get legacyUib37456c453 => 'Kontakty';

  @override
  String get legacyUicc11b3a28f => 'kontekstowym';

  @override
  String get legacyUi3cf29aa7f5 => 'Ciągłe idole';

  @override
  String get legacyUic352b92e1f => 'ciągłe bieganie';

  @override
  String get legacyUi347d3dbf17 => 'ciągłe zatrzymanie';

  @override
  String get legacyUi49fdb038f4 => 'Kontroluj to, co widzowie mogą zobaczyć.';

  @override
  String get legacyUi02c6c04dec => 'Kopia KML';

  @override
  String get legacyUi44fe06869f => 'Kopiuj header';

  @override
  String get legacyUi3a9d77c901 => 'Nie można otworzyć URL';

  @override
  String get legacyUi0c09a7eccc => 'Nie można otworzyć przyłącza.';

  @override
  String get legacyUif2344997aa => 'Nie można otworzyć dokumentu.';

  @override
  String get legacyUi2209ab63ce => 'Nie można otworzyć pliku.';

  @override
  String get legacyUi5905ce4109 => 'Nie można otworzyć pliku. Link do kopii.';

  @override
  String get legacyUi9b09f53bdd => 'Nie mogłem otworzyć linku.';

  @override
  String get legacyUi72be0e8616 => 'Nie można pobrać plików';

  @override
  String get legacyUi76e835f8c3 => 'Nie mogłem wypożyczyć pliku.';

  @override
  String get legacyUiaef46d6729 => 'Nie można odczytać wybranego pliku';

  @override
  String get legacyUi280c98ccef => 'Filtr krajowy';

  @override
  String get legacyUi1c9a9315c9 => 'Kraj jest wymagane';

  @override
  String get legacyUid82b56cad9 => 'Kurs';

  @override
  String get legacyUi6e157c5da4 => 'Utwórz';

  @override
  String get legacyUi318d1da4e0 => 'Tworzenie admin';

  @override
  String get legacyUi0a62dd4d37 => 'Utwórz Kierowca';

  @override
  String get legacyUie3429ab78d => 'Tworzenie geofence';

  @override
  String get legacyUidb7c457634 => 'Tworzenie POI';

  @override
  String get legacyUicdd060d443 => 'Stwórz plan cenowy';

  @override
  String get legacyUi5d16c5ffd7 => 'Utwórz pod użytkownik';

  @override
  String get legacyUiafe9a7ae15 => 'Tworzenie biletu';

  @override
  String get legacyUib25c91fe61 => 'Stwórz użytkownika';

  @override
  String get legacyUi705b0946b2 => 'Tworzenie pojazdu';

  @override
  String get legacyUi22a6b9d964 =>
      'Utwórz tablicę kontrolną z aplikacji internetowej, aby ją zobaczyć tutaj.';

  @override
  String get legacyUi769479a4d5 =>
      'Utwórz publiczny link śledzący, aby udostępnić śledzenie pojazdów na żywo.';

  @override
  String get legacyUi50aab1f7b5 => 'Stwórz sensor dla tego pojazdu.';

  @override
  String get legacyUi0d2cd08b59 => 'Tworzenie administratora';

  @override
  String get legacyUi6f876ff9c0 =>
      'Przed eksportowaniem należy utworzyć co najmniej jeden element.';

  @override
  String get legacyUic42adee4d7 =>
      'Tworzenie urządzenia bez wychodzenia z tego formularza';

  @override
  String get legacyUiaba922c9b5 => 'Utwórz Kierowca';

  @override
  String get legacyUi6efd8652f4 =>
      'Tworzenie kierowców, zarządzanie przydzielonymi pojazdami, dokumentami i aktywnością kierowcy.';

  @override
  String get legacyUiba98384ac3 =>
      'Tworzenie geofenców do konfigurowania powiadomień geofencji.';

  @override
  String get legacyUif7b868f7d4 =>
      'Tworzenie punktów zainteresowania z kategorii, ikony, koloru i promienia tolerancji.';

  @override
  String get legacyUie42ed33e33 =>
      'Tworzenie planu cenowego bez opuszczenia tego formularza';

  @override
  String get legacyUie40f966076 =>
      'Tworzenie linii tras ręcznie lub z źródła i przeznaczenia, jeśli jest obsługiwane.';

  @override
  String get legacyUi567e040ce2 =>
      'Tworzenie tras do konfigurowania powiadomień o odchyleniach trasy.';

  @override
  String get legacyUica09bbf34d =>
      'Tworzenie sub użytkowników i kontrolowanie, które pojazdy mogą uzyskać dostęp.';

  @override
  String get legacyUi3afcbed7e6 => 'Tworzenie biletu';

  @override
  String get legacyUibdbcfa0af0 => 'Stwórz użytkownika';

  @override
  String get legacyUie7358de58e =>
      'Utwórz użytkownika bez opuszczenia tego formularza pojazdu';

  @override
  String get legacyUi505a950fbb => 'Tworzenie pojazdu';

  @override
  String get legacyUi1ef0c932b3 =>
      'Stwórz swój pierwszy sterownik, aby rozpocząć zadania.';

  @override
  String get legacyUi7d3ca14313 =>
      'Stwórz swój pierwszy geofence, aby zdefiniować granice operacyjne.';

  @override
  String get legacyUi60a39e1fde =>
      'Stwórz swoje pierwsze miejsce do śledzenia punktów operacyjnych.';

  @override
  String get legacyUi4fbf4f09cd =>
      'Utwórz pierwszego sub użytkownika, aby udostępnić wybrany dostęp.';

  @override
  String get legacyUiaccf40c89b => 'Stworzone';

  @override
  String get legacyUia5682ef199 => 'Stworzone przez : ';

  @override
  String get legacyUi5db1542e68 => 'Stworzony w';

  @override
  String get legacyUif1c69716be => 'Tworzone w';

  @override
  String get legacyUidd097a2297 => 'Credentials';

  @override
  String get legacyUi9f58b9e39b =>
      'Użytkownik może skorzystać z dowodu rejestracyjnego, który ma zostać użyty przez administratora OpenVTS.';

  @override
  String get legacyUiec535bab6f =>
      'Użytkownik może skorzystać z danych do rejestracji OpenVTS.';

  @override
  String get legacyUi8a45d339a6 => 'kredytów';

  @override
  String get legacyUic3dc6e3ef9 =>
      'Aktualizacje kredytu, płatności lub rozliczeń będą się pojawiać tutaj.';

  @override
  String get legacyUibfac50d642 => 'kredytów';

  @override
  String get legacyUie070de2244 => 'Waluta';

  @override
  String get legacyUiea4b114ac6 => 'Obecny stan';

  @override
  String get legacyUieeed986410 => 'Aktualne kredyty';

  @override
  String get legacyUibe1ac4e322 => 'Aktualny krok';

  @override
  String get legacyUi9c378938cd => 'Custom Komendy';

  @override
  String get legacyUi28be3fd018 => 'domeny custom';

  @override
  String get legacyUif130609dfc => 'Custom zakres';

  @override
  String get legacyUia9d9e61bf2 =>
      'Kategoria niestandardowa (np. „sprzedawca”)';

  @override
  String get legacyUi0354c8896b => 'domeny Custom';

  @override
  String get legacyUi3a55eba66f => 'Domena i kolor marki.';

  @override
  String get legacyUi9f1d0368da => 'Klient wygasł';

  @override
  String get legacyUi1588fe44aa => 'Klienci Data wygaśnięcia';

  @override
  String get legacyUib13a49701d => 'Wnioski o odnowienie klienta';

  @override
  String get legacyUi0c919bd08d => 'Usługa obsługi klienta wygasa';

  @override
  String get legacyUidce04fd315 => 'Custom…';

  @override
  String get legacyUi118de3988f => 'Cutoff';

  @override
  String get legacyUi5c487cb2d8 =>
      'Punkty dziennego dochodu nie są dostępne w tym zakresie.';

  @override
  String get legacyUi99c0019cc6 => 'Ciemne logo';

  @override
  String get legacyUia167278399 => 'Czarne logo aktualizowane';

  @override
  String get legacyUi2b197ef6be =>
      'Baza danych i dzienniki telemetrii na żywo będą pojawiać się tutaj.';

  @override
  String get legacyUi6bb4b674b3 => 'Zakres dat';

  @override
  String get legacyUie3d06ca6a1 => 'Data czasowy Range';

  @override
  String get legacyUic65ea4ae01 => 'Zakres dat';

  @override
  String get legacyUi853aab7f56 => 'Data / Czas';

  @override
  String get legacyUi842b7b5d71 => 'daty';

  @override
  String get legacyUi987b9ced08 => 'Dzień';

  @override
  String get legacyUi82c29dd5fa => 'Porównanie dnia / nocy';

  @override
  String get legacyUibfb1ba6e3e => 'Dzień / Nocny zakres';

  @override
  String get legacyUicf558941e0 => 'Długówka';

  @override
  String get legacyUibb3cec5175 => 'kredyty dedukcyjne';

  @override
  String get legacyUi6bccca646f => 'dedukcja';

  @override
  String get legacyUi1dcab135ef => 'Debiut';

  @override
  String get legacyUi15462a4954 => 'Dodawanie duplikatów zdarzeń';

  @override
  String get legacyUi6184deb041 => 'Default plan';

  @override
  String get legacyUiee1b9a9f23 => 'Wyłącz konto';

  @override
  String get legacyUie81c14c990 => 'Usuń Kierowca';

  @override
  String get legacyUi749f8e14e3 => 'Usuń pod użytkownik';

  @override
  String get legacyUi0a0a90f6c5 => 'Usuń użytkownika';

  @override
  String get legacyUi4bcd1233a1 => 'Wyłącz admin';

  @override
  String get legacyUi6fd38c1fb9 => 'Usuń administratora';

  @override
  String get legacyUie8df0b7902 => 'Usuń Dokument?';

  @override
  String get legacyUi4ecae3e148 => 'Usuń Dokument?';

  @override
  String get legacyUid1571af327 => 'Wyłączenie konta kierowcy';

  @override
  String get legacyUia34ada32da => 'Wyłącz czujnik';

  @override
  String get legacyUi1ce5593800 => 'Czy usunąć ten dokument?';

  @override
  String get legacyUi6a58093cab => 'Wyłącz link track';

  @override
  String get legacyUi9afe6c7b95 => 'Usuń użytkownika';

  @override
  String get legacyUif7ff7065a9 => 'Usuń Pojazd';

  @override
  String get legacyUi441bda6cd8 => 'usunięty';

  @override
  String get legacyUif7c094a571 => 'Wyłączone rury';

  @override
  String get legacyUic6bdaac949 => 'Delhi';

  @override
  String get legacyUibc4f986ecb => 'Dostawy';

  @override
  String get legacyUi921a6f6b55 => 'Dostawa logów';

  @override
  String get legacyUib2c4e6cb46 => 'Demo Login';

  @override
  String get legacyUi4675a25777 => 'Demo login';

  @override
  String get legacyUi59013d16af => 'Opisanie żądania lub problemu';

  @override
  String get legacyUi55f8ebc805 => 'Opis';

  @override
  String get legacyUi388de6fa3a => 'Opis (optional)';

  @override
  String get legacyUi763630a9ce => 'Opis jest wymagany.';

  @override
  String get legacyUi8a96cce5e5 =>
      'Opis musi zawierać co najmniej jedną literę lub liczbę.';

  @override
  String get legacyUidc3decbb93 => 'Szczegóły';

  @override
  String get legacyUia5a74a6df0 => 'Urządzenie';

  @override
  String get legacyUid69ba8a9eb => 'Urządzenie + SIM';

  @override
  String get legacyUic587837fda => 'Urządzenie IMEI';

  @override
  String get legacyUif59a7a21bb => 'Urządzenie instaluje';

  @override
  String get legacyUi219288726d => 'Tylko na tym urządzeniu';

  @override
  String get legacyUi554dd558bd => 'Urządzenie Podsumowanie';

  @override
  String get legacyUi20d5df8b4a => 'Typ urządzenia';

  @override
  String get legacyUi30de920ef1 => 'Urządzenie stworzone i wybrane';

  @override
  String get legacyUi3c47b57c83 => 'Urządzenie Odpowiedz';

  @override
  String get legacyUi6d2870160a => 'Urządzenie Czas';

  @override
  String get legacyUi21fe5a18d0 => 'Urządzenie zaktualizowano.';

  @override
  String get legacyUidf485c8713 => 'Urządzenia';

  @override
  String get legacyUibb73469225 => 'Wyłączyć bez usuwania linku.';

  @override
  String get legacyUid3e4b30e10 => 'Odświeżanie & Refresh';

  @override
  String get legacyUi427dc4f0cd => 'Zrezygnować z nowego administratora?';

  @override
  String get legacyUid1b8679c63 => 'Odstawianie nowych użytkowników?';

  @override
  String get legacyUi6012a2d760 => 'Wycofanie nowego pojazdu?';

  @override
  String get legacyUifb0a3e6787 => 'Użycie dysku';

  @override
  String get legacyUi70afe9eff3 => 'Odmówienie';

  @override
  String get legacyUi515aa7ad86 =>
      'Wyświetlanie przydzielonego kontekstu geofence.';

  @override
  String get legacyUi37bbdde1a6 => 'Wyświetlanie granic geofence na mapie';

  @override
  String get legacyUi2eebf5225a => 'Wyświetlanie zapisanych tras na mapie';

  @override
  String get legacyUifb71a3779e => 'Multiplikator odległości';

  @override
  String get legacyUib3262ecb53 => 'Odległość Variacja';

  @override
  String get legacyUiac3f0eb0ea => 'Odległość / godziny';

  @override
  String get legacyUi2c21f68832 => 'Dokument Typ';

  @override
  String get legacyUi7615530d7a => 'URL nie jest dostępna.';

  @override
  String get legacyUi6dad05c10e => 'Dokumenty akcji';

  @override
  String get legacyUibd9a0f027e => 'Dokument usunięto.';

  @override
  String get legacyUi3859bdaa8c => 'Tytuł dokumentu';

  @override
  String get legacyUi300b6ef0cd => 'Dokument Typ';

  @override
  String get legacyUi9b10914d8b => 'Domena';

  @override
  String get legacyUifb349182fc => 'Domena & Kolor';

  @override
  String get legacyUi8b58eea04e => 'Domena i kolor marki zapisane';

  @override
  String get legacyUi0ec2ae5cda => 'Domena, logo, favicon i kolor marki.';

  @override
  String get legacyUibfa50c7a38 => 'Draw';

  @override
  String get legacyUi2e617aeb36 =>
      'Narysuj kręgi, poligony, prostokąty i granice linii na mapie.';

  @override
  String get legacyUid952b9d3da =>
      'Narysuj swój pierwszy korytarz trasy, aby rozpocząć śledzenie.';

  @override
  String get legacyUi0ecf1d5bc0 => 'Driving';

  @override
  String get legacyUi845a6bd3ab => 'Profil kierowcy';

  @override
  String get legacyUi450d68e4fe => 'Kierowcy akcji';

  @override
  String get legacyUid1ba6aea38 => 'Kierowca jest przydzielony.';

  @override
  String get legacyUifbaa386fbc =>
      'Działalność kierowcy i profil pojawią się tutaj.';

  @override
  String get legacyUi017bb97653 => 'Kierowca został stworzony.';

  @override
  String get legacyUif8acdd5348 =>
      'Tworzenie sterownika lub aktualizacje sterowników będą się pojawiać tutaj.';

  @override
  String get legacyUib057fefdc2 => 'Kierowca usunięto.';

  @override
  String get legacyUi63a7342acd => 'Kierowca Nazwa';

  @override
  String get legacyUi8d30cc59a1 => 'Kierowca nieprzydzielony';

  @override
  String get legacyUia010b0a25f => 'Kierowca jest aktualizowany.';

  @override
  String get legacyUifdd68e9960 => 'Kierowca przestrzeni roboczej';

  @override
  String get legacyUi3d14659ca9 => 'Dry-run';

  @override
  String get legacyUi87bd16c150 => 'Dry-run zakończony';

  @override
  String get legacyUi91310be76f => 'Dubaj';

  @override
  String get legacyUi1370004da7 => 'Długość';

  @override
  String get legacyUia051787af6 => 'Każdy dokument musi mieć 5 MB lub mniej.';

  @override
  String get legacyUi9bb58b2d1b => 'Wschód';

  @override
  String get legacyUi7de491bedc => 'Firma Edit';

  @override
  String get legacyUi5b7faa9d61 => 'EDIT urządzenie';

  @override
  String get legacyUicf5ddc10b3 => 'Edytuj Kierowca';

  @override
  String get legacyUi13a7a7c3a7 => 'EDIT plan';

  @override
  String get legacyUicd280a41f7 => 'Edytuj Profil';

  @override
  String get legacyUi19d57bd021 => 'Edytuj SIM';

  @override
  String get legacyUi4a0fe224b9 => 'EDIT czujnik';

  @override
  String get legacyUic8e262db5b => 'Edit Pod Użytkownik';

  @override
  String get legacyUi38a1cb0f89 => 'EDIT członek zespołu';

  @override
  String get legacyUi0e457253ad => 'Edit Użytkownik';

  @override
  String get legacyUib213eb6d7b => 'Edit pojazdów';

  @override
  String get legacyUid03750ccbf => 'Spółka Edit';

  @override
  String get legacyUi15141eab3a => 'Edytuj Profil';

  @override
  String get legacyUi84add5b295 => 'E-mail';

  @override
  String get legacyUi5c10b588a9 => 'E-mail (optional)';

  @override
  String get legacyUi094f6a5934 => 'E-mail lub nazwa użytkownika';

  @override
  String get legacyUi79d1feaf62 => 'Status poczty';

  @override
  String get legacyUia674e88b73 => 'e-mail weryfikacja';

  @override
  String get legacyUic1feb155ec => 'Umożliwienie demo login';

  @override
  String get legacyUi7cf7a0d02a => 'Umożliwia publiczne podpisywanie';

  @override
  String get legacyUif6321257f1 => 'Umożliwienie tego publicznego linku.';

  @override
  String get legacyUid093b28018 => 'Umożliwienie / Odświeżenie';

  @override
  String get legacyUi0af149c2ed => 'szyfrowanie';

  @override
  String get legacyUic1f65ddb75 => 'silnik';

  @override
  String get legacyUi49dda3d71a => 'Godziny silnika';

  @override
  String get legacyUi4c9c7856d1 => 'Wpisz 6-cyfrowy kod';

  @override
  String get legacyUibc96ad8350 =>
      'Wpisz wartość dziesiętną z maksymalnie 2 miejscami dziesiętnymi';

  @override
  String get legacyUib0e59c93d7 => 'Wprowadź ważną kwotę.';

  @override
  String get legacyUi6d59e6aee7 =>
      'Wpisz przyczynę przesunięcia o 5–500 znaków';

  @override
  String get legacyUi571c7347b7 => 'Wpisz przyczynę z 5–500 znaków.';

  @override
  String get legacyUi18b809c9fb => 'Wpisz tekst polecenia';

  @override
  String get legacyUid5cd51c7b9 => 'Wprowadź kwotę kredytu';

  @override
  String get legacyUibe7572b6c5 => 'Wejście do kraju lub terytorium';

  @override
  String get legacyUid148321ad7 => 'Wprowadź sześciocyfrowy kod';

  @override
  String get legacyUi0d639c50f1 => 'Wpisz 6-cyfrowy kod, który Ci wysłałem';

  @override
  String get legacyUi6d1e849865 =>
      'Wpisz OTP wysłane do zarejestrowanego kontaktu.';

  @override
  String get legacyUied634c4edc =>
      'Wpisz adres e-mail lub nazwę użytkownika używaną do zalogowania się. Jeśli konto istnieje, wyślemy link do resetowania z ograniczonym czasem.';

  @override
  String get legacyUi1378167d52 => 'Wprowadź swoje hasło';

  @override
  String get legacyUib6334ab817 =>
      'Wprowadź swoją nazwę użytkownika lub e-mail';

  @override
  String get legacyUic7fb317725 => 'Jednostka';

  @override
  String get legacyUi04d694e298 => 'Identyfikator jednostki';

  @override
  String get legacyUi948542c1d6 => 'Błąd / krytyczny';

  @override
  String get legacyUic250d77524 => 'Szczegóły wydarzenia';

  @override
  String get legacyUi894b1c749d => 'Wydarzenie ID';

  @override
  String get legacyUif8e451a5d0 => 'Wydarzenia niedostępne';

  @override
  String get legacyUief09596668 => 'Wyjście demo';

  @override
  String get legacyUia689a999a5 => 'wygasła';

  @override
  String get legacyUib98d67213b => 'wygasanie';

  @override
  String get legacyUi57fe01159c => 'Data wygaśnięcia (opcjonalnie)';

  @override
  String get legacyUi1275b51587 => 'Data wygaśnięcia / Czas';

  @override
  String get legacyUi6b440cd506 => 'Data wygaśnięcia';

  @override
  String get legacyUic9f6710324 => 'Wypoczynek musi być w przyszłości.';

  @override
  String get legacyUif3e4fadb9e => 'Eksportuj';

  @override
  String get legacyUi416a52a386 => 'Eksportuj KML';

  @override
  String get legacyUi09b28aeb8d => 'FCM Token';

  @override
  String get legacyUic2bf1a9df5 => 'FCM Token ostatni 10';

  @override
  String get legacyUi82da67b211 => 'Facebookowi';

  @override
  String get legacyUi09fef5d8d9 => 'Niepowodzenie';

  @override
  String get legacyUid68666787d => 'Nieudane stoły';

  @override
  String get legacyUi706b9a59b6 => 'Nie udało się zniszczyć miast';

  @override
  String get legacyUi6eb9516fdf => 'Nie udało się załadować krajów';

  @override
  String get legacyUi4bc4b2e555 => 'Nie udało się złożyć szczegółów';

  @override
  String get legacyUia7bc426a05 =>
      'Nie udało się zarejestrować wszystkich szczegółów pojazdu.';

  @override
  String get legacyUia17267ffa7 => 'Nie udało się załadować państw';

  @override
  String get legacyUi6bb1f1d9fb => 'Nie udało się Aktualizuj Status';

  @override
  String get legacyUi1656649117 => 'porażki';

  @override
  String get legacyUib7ef43c84d => 'Kod błędu';

  @override
  String get legacyUi41510b1b21 => 'Nieudane przesłanie';

  @override
  String get legacyUi8db6a2f1d3 => 'Szybkie';

  @override
  String get legacyUiadc7ac2ae5 => 'szybciej';

  @override
  String get legacyUib0f47aaf77 => 'Favicon';

  @override
  String get legacyUi7d9baea15f => 'Favicon aktualizowany';

  @override
  String get legacyUi2c3cafa4db => 'Plik';

  @override
  String get legacyUi55fee60744 => 'Plik URL nie jest dostępny.';

  @override
  String get legacyUif76f22f075 => 'Plik przekracza limit 10 MB.';

  @override
  String get legacyUi7e184124be => 'Plik jest wymagany.';

  @override
  String get legacyUi36f2202687 => 'Plik musi mieć 10 MB lub mniej.';

  @override
  String get legacyUi937fd74b36 => 'Filtr SIM kart';

  @override
  String get legacyUi15db08d15e => 'Filtr Dzienniki aktywności';

  @override
  String get legacyUi582198fab2 => 'Administratorzy filtracji';

  @override
  String get legacyUi9911a4c0ed => 'Filtry urządzeń';

  @override
  String get legacyUi6a7fe2dc2c => 'Filtry kierowców';

  @override
  String get legacyUi5439ccf95d => 'Filtr geofenzyjny';

  @override
  String get legacyUif1fe9835a2 => 'Filtr zespołu';

  @override
  String get legacyUi8cfc14a859 => 'Filtr użytkowników';

  @override
  String get legacyUia9d1432d0d => 'Filtry pojazdów';

  @override
  String get legacyUiaa234fb61d => 'Ogień';

  @override
  String get legacyUib15839eae8 => 'Firebase inicjalizowane';

  @override
  String get legacyUi916a78d701 => 'Pierwszy';

  @override
  String get legacyUic617ebad3b =>
      'Napraw problemy z walidacją przed testowaniem';

  @override
  String get legacyUi4d4e9621c4 => 'Statut floty';

  @override
  String get legacyUi1cc8d18151 => 'Nie pamiętasz hasła?';

  @override
  String get legacyUibaa0e2872d => 'Darmowe podpisy kredytowe';

  @override
  String get legacyUi236ddee138 => 'z admin';

  @override
  String get legacyUi19fe826cc8 => 'z poczty';

  @override
  String get legacyUi64346b483c => 'Imię i nazwisko';

  @override
  String get legacyUi9f8ce19bf4 => 'pełny adres';

  @override
  String get legacyUieeb692087d => 'Imię i nazwisko';

  @override
  String get legacyUifcee5b52cc => 'GMT Odchudzanie';

  @override
  String get legacyUi590df4df1f => 'GMT offset musi używać formatu +05:30.';

  @override
  String get legacyUi0933ed5657 => 'GPS Wzory';

  @override
  String get legacyUicbb0014411 => 'Stacja gazowa';

  @override
  String get legacyUifc45f9b7a9 => 'Generuje';

  @override
  String get legacyUi549f31c53e => 'Generuje drogę';

  @override
  String get legacyUidfde035f40 => 'Geokodowanie';

  @override
  String get legacyUi5cdf1dbd7e => 'Geofencje';

  @override
  String get legacyUic09b487feb => 'Zrób replay';

  @override
  String get legacyUi5442e2b64f => 'GitHub';

  @override
  String get legacyUi1efbf15894 =>
      'Zgrupowanie pojazdów w grupach przy niższym zoomie';

  @override
  String get legacyUiac69db7d02 => 'Chart wzrostu';

  @override
  String get legacyUibc4359231d => 'Gimnastyka';

  @override
  String get legacyUifa8a6b01e3 => 'Kopiowanie header';

  @override
  String get legacyUi071c1366b0 =>
      'Wyższa precyzja wykorzystuje więcej wyświetleń.';

  @override
  String get legacyUi90ccd64974 => 'Historia';

  @override
  String get legacyUic3669ffe53 =>
      'Historia potrzebuje pojazdu z telemetrią IMEI na żywo.';

  @override
  String get legacyUi8d4a22ea2b => 'Wartości historyczne nie są liczbowe.';

  @override
  String get legacyUidbb927867e => 'Szpital';

  @override
  String get legacyUi3960ec4ca5 => 'Gościem';

  @override
  String get legacyUiadd03be31a => 'Host, port i szyfrowanie.';

  @override
  String get legacyUi9c4ba7d047 => 'Hotelowy';

  @override
  String get legacyUi1e3beed01c =>
      'Jak długo dane historyczne są przechowywane przed czyszczeniem.';

  @override
  String get legacyUi2635a51635 =>
      'Jak administrator zostanie zidentyfikowany na platformie.';

  @override
  String get legacyUi0f053057ee =>
      'Jak użytkownik zostanie zidentyfikowany na platformie.';

  @override
  String get legacyUi077f5f9dad => 'Mam już link do resetowania';

  @override
  String get legacyUibff7cfa991 => 'ICCID (opcjonalnie)';

  @override
  String get legacyUidc7458a51a =>
      'IMEI jest wymagane do ładowania dzienników telemetrii.';

  @override
  String get legacyUif4c88fb92e =>
      'IMEI jest wymagane do ładowania zdarzeń pojazdów.';

  @override
  String get legacyUi7e77081c51 => 'IMEI jest wymagane do wysłania poleceń.';

  @override
  String get legacyUif44426c787 =>
      'IMEI jest niedostępny dla tego pojazdu. Wyświetlanie tylko podsumowania mapy na żywo.';

  @override
  String get legacyUi8a4b9cf4a9 => 'IMEI zaginione';

  @override
  String get legacyUi11da2cb7f0 => 'IMSI (opcjonalnie)';

  @override
  String get legacyUi716f63b96e => 'Ikony';

  @override
  String get legacyUi7e5a975b6a => 'tożsamości';

  @override
  String get legacyUi2d40c36445 => 'Zapłon';

  @override
  String get legacyUif2d738d99c => 'Źródło zapłonu';

  @override
  String get legacyUi4157fc56ab => 'Obraz zbyt duży. Max 2 MB.';

  @override
  String get legacyUifcf7141427 => 'Obraz zbyt duży. Max 5 MB.';

  @override
  String get legacyUieeec98db23 => 'Importowanie CSV';

  @override
  String get legacyUieebd26ef51 => 'Nieaktywny - 48h';

  @override
  String get legacyUi4b631f6984 => 'Info';

  @override
  String get legacyUi29981bf033 =>
      'Pierwotny saldo kredytowe przypisane do tego konta administratora.';

  @override
  String get legacyUi58984ab1ac => 'Początkowe kredyty';

  @override
  String get legacyUi5721bbef40 => 'Instagramem';

  @override
  String get legacyUi9b5ca633e8 => 'Niewystarczające kredyty na rachunku';

  @override
  String get legacyUi2ab95a4afe => 'Nieprawidłowy administrator ID.';

  @override
  String get legacyUicfa3e9c7e1 => 'Elementy inwentaryjne stworzone.';

  @override
  String get legacyUi32091e3797 => 'Status inventora';

  @override
  String get legacyUia430dcf58c => 'Jane Smith';

  @override
  String get legacyUi049874e4f7 => 'KML kopia do klipu';

  @override
  String get legacyUi62fc561458 => 'Zostań żądany';

  @override
  String get legacyUic67dd20ee8 => 'klucz';

  @override
  String get legacyUi52c4afe84f => 'Landmark Studio w Polsce';

  @override
  String get legacyUid1c69a859a => 'Ostatni';

  @override
  String get legacyUi43df3046ba => 'Ostatnia zmiana';

  @override
  String get legacyUi7a78ad49d8 => 'W ostatnim miesiącu dochody';

  @override
  String get legacyUicec3d948d9 => 'Ostatnia płatność';

  @override
  String get legacyUiada1b72559 => 'Ostatnie sprawdzone';

  @override
  String get legacyUi43dab84ff6 => 'Ostatni login';

  @override
  String get legacyUib916a123cc => 'W zeszłym miesiącu dochody';

  @override
  String get legacyUi76c1ed9309 => 'W zeszłym tygodniu';

  @override
  String get legacyUieb3a622ae8 => 'Lata / Długość';

  @override
  String get legacyUi1e5421b5bc => 'Łotwa / LNG';

  @override
  String get legacyUidecd7ca800 => 'Ostatnie';

  @override
  String get legacyUiefaed3a1b0 =>
      'Pozostaw pusty, aby zachować aktualne hasło';

  @override
  String get legacyUib8100f5ba8 => 'Biblioteka';

  @override
  String get legacyUi3229609e15 => 'Licencję';

  @override
  String get legacyUi99929a05d8 => 'Licencja zablokowana';

  @override
  String get legacyUi7452738cf9 => 'Licencja wydana';

  @override
  String get legacyUibbe96bcfaa => 'Licencja używana';

  @override
  String get legacyUib957e7bd7b => 'Licencja zablokowana';

  @override
  String get legacyUiee92c8a4b6 => 'Licencje';

  @override
  String get legacyUi6731d7cd1a => 'Światło logo';

  @override
  String get legacyUi6a1c6c8807 => 'Logo Light zaktualizowane';

  @override
  String get legacyUi24d948e4bd => 'Limitem';

  @override
  String get legacyUied1ed2b68d => 'Link do kopii.';

  @override
  String get legacyUi36d1b59b88 =>
      'Połączenie pojazdu z użytkownikiem podstawowym, GPS urządzeniem i planem cenowym.';

  @override
  String get legacyUi6b6390a441 => 'Linkedin łączność';

  @override
  String get legacyUi4ac08d16b8 => 'Ładowanie poprzednich wiadomości';

  @override
  String get legacyUidfe60ca92e => 'Ładuj więcej';

  @override
  String get legacyUifc53db81a0 => 'Więcej z serwera';

  @override
  String get legacyUi949d7ee41c => 'Ładunek starszy';

  @override
  String get legacyUi6db90a0ab6 => 'Ładowanie';

  @override
  String get legacyUi326ad2f9f8 => 'Ładowanie przydzielonych pojazdów';

  @override
  String get legacyUi8936529136 => 'Ładowanie dostępnych pojazdów';

  @override
  String get legacyUi9f1e0ce448 => 'Ładowanie dokumentów';

  @override
  String get legacyUide261e9b89 => 'Ładowanie logów';

  @override
  String get legacyUi324989adf0 => 'Ładowanie Czujniki';

  @override
  String get legacyUid219c68101 => 'Lokalizacja';

  @override
  String get legacyUi2350df02c2 => 'Log Szczegóły';

  @override
  String get legacyUiaacbd6aa68 => 'Rejestracja ID';

  @override
  String get legacyUia3d749050e => 'Login jako użytkownik';

  @override
  String get legacyUi31a519ee99 =>
      'Zmiany loginu, hasła lub statusu konta będą pojawiać się tutaj.';

  @override
  String get legacyUi16b583cf21 => 'Loki niedostępne';

  @override
  String get legacyUi4c57f0c88d => 'Londyn';

  @override
  String get legacyUi3bf98fa618 => 'Mark czyta';

  @override
  String get legacyUia95e85aed5 => 'Max się';

  @override
  String get legacyUi35f72dc38d => 'Max Prędkość';

  @override
  String get legacyUi03a68b7d8b => 'Pamięć użytkowa';

  @override
  String get legacyUi68f4145fee => 'Wiadomość';

  @override
  String get legacyUi54a144c1dd => 'Przesłanie Dyspace';

  @override
  String get legacyUi23b9e4546e => 'Zapisz się do swojego menedżera floty.';

  @override
  String get legacyUi8d546a6dea => 'Meta';

  @override
  String get legacyUi251edc0eb5 => 'Metadane';

  @override
  String get legacyUic0b8960edf => 'Metadane kopiowane';

  @override
  String get legacyUi7eb0cee888 => 'Min';

  @override
  String get legacyUib6bcd4535a => 'Co najmniej 3 znaki…';

  @override
  String get legacyUi925c181c00 => 'Minimalnie 6 znaków';

  @override
  String get legacyUi092f99ea11 => 'minuty';

  @override
  String get legacyUib1d7024593 => 'Mobilny';

  @override
  String get legacyUia0d9c28a1e => 'Mobilne (opcjonalnie )';

  @override
  String get legacyUi5968acfb01 => 'Numer telefonu';

  @override
  String get legacyUic242b24d94 => 'Prefiks mobilny';

  @override
  String get legacyUi802cdad736 => 'Mobilny push';

  @override
  String get legacyUi00618b3856 =>
      'Telefon komórkowy i e-mail używane do komunikacji.';

  @override
  String get legacyUi5d96299833 => 'Numer telefonu komórkowego (opcjonalnie)';

  @override
  String get legacyUi2ab961738f => 'Prefiks mobilny';

  @override
  String get legacyUi90ee975346 => 'Prefix mobilny (opcjonalny)';

  @override
  String get legacyUiaa6630b79b => 'Rejestracja mobilna Push została wycofana.';

  @override
  String get legacyUia1e34f9157 => 'Więcej akcji';

  @override
  String get legacyUi86c0a35ec8 => 'Więcej opcji';

  @override
  String get legacyUi69d9f3e5ae => 'Muzeum';

  @override
  String get legacyUi4ff2aa7688 => 'Moje bilety';

  @override
  String get legacyUi2e65b706ae => 'Wymagane są nazwy i kody.';

  @override
  String get legacyUi1eee3afea2 => 'Nawiguj';

  @override
  String get legacyUiccfb5f0286 => 'Nowe POI';

  @override
  String get legacyUi4894cb39ee => 'Nowe hasło';

  @override
  String get legacyUidcaa5db473 => 'Nowy bilet';

  @override
  String get legacyUib85e445f60 => 'Nowy użytkownik';

  @override
  String get legacyUia273c96341 => 'Nowe pojazdy';

  @override
  String get legacyUie0725b6664 => 'New Geostrefa';

  @override
  String get legacyUif39fa269a9 => 'New Trasa';

  @override
  String get legacyUi395e182389 => 'Nowi użytkownicy pojawią się tutaj.';

  @override
  String get legacyUi2213317245 => 'Nowe pojazdy będą tu dostępne.';

  @override
  String get legacyUi4bfc194b68 => 'Następna strona';

  @override
  String get legacyUi1097b553dc => 'Nocą';

  @override
  String get legacyUi4276e6ab2a => 'Nie dane';

  @override
  String get legacyUi3de93f521b => 'Brak Urządzenie';

  @override
  String get legacyUi79858167e6 => 'Nie ma jeszcze';

  @override
  String get legacyUia434e9985c => 'Nie dostawca';

  @override
  String get legacyUi7094ba4f01 =>
      'Brak aktywnych zadań. Nowe wycieczki pojawiają się tutaj, gdy dyspatch je przydziela.';

  @override
  String get legacyUia9206f399a => 'Brak Dzienniki aktywności';

  @override
  String get legacyUi8bd5b910e5 => 'Nie znaleziono Dzienniki aktywności';

  @override
  String get legacyUic38a37a193 =>
      'Żadna aktywność nie pasuje do Twoich filtrów.';

  @override
  String get legacyUibff9905096 => 'Brak aktywności zarejestrowanych jeszcze.';

  @override
  String get legacyUi0f5cca70f8 => 'Nie znaleziono administratorów';

  @override
  String get legacyUi31d3df94ab => 'Nie znaleziono administratorów.';

  @override
  String get legacyUic0d322c2b0 => 'Brak danych o adopcji';

  @override
  String get legacyUie5d64448e5 => 'Bez ostrzeżeń';

  @override
  String get legacyUi501176c9f8 => 'Bez danych analitycznych';

  @override
  String get legacyUi63f5349bb8 => 'Brak przydzielonych użytkowników';

  @override
  String get legacyUi852751d61f => 'Nie przydzielono pojazdów';

  @override
  String get legacyUi7546829892 => 'Brak aktywności billingowej znaleziony.';

  @override
  String get legacyUi657275c0c1 => 'Brak dostępnych miejsc w tym kraju';

  @override
  String get legacyUia130e0f01b => 'Bez historii dowodu';

  @override
  String get legacyUi92db635f14 => 'Nie ma jeszcze poleceń';

  @override
  String get legacyUi14a4bfc72c =>
      'W tym miesiącu nie ma zakończonych wycieczek.';

  @override
  String get legacyUiee9c2e1df0 => 'Nie konfigurować';

  @override
  String get legacyUic3017a3316 => 'Jeszcze nie rozmowa';

  @override
  String get legacyUic140165b8f => 'Nie ma jeszcze historii kredytowej.';

  @override
  String get legacyUic8114767e8 => 'Bez konfiguracji Dashboard';

  @override
  String get legacyUi7be70212b0 => 'Brak danych dnia i nocy dla tego zakresu.';

  @override
  String get legacyUi2a4eb69350 => 'Nie szczegóły';

  @override
  String get legacyUi03ca0261ac => 'Brak Urządzenie';

  @override
  String get legacyUi893d388d16 =>
      'Nie ma żadnych urządzeń przydzielonych do tego pojazdu.';

  @override
  String get legacyUi8386fe15ef => 'Brak dokumentów';

  @override
  String get legacyUi017ce6604c => 'Brak dokumentów przesłanych';

  @override
  String get legacyUiec7eb3c93e => 'Brak Dokumenty przesłano yet.';

  @override
  String get legacyUi54e1079e44 =>
      'Dokumentów jeszcze nie ma. Załóż swój pierwszy dokument za pomocą przycisku Upload.';

  @override
  String get legacyUia419748e62 => 'Nie znaleziono żadnej aktywności kierowcy.';

  @override
  String get legacyUi98e6629503 =>
      'Nie są konfigurowane typy dokumentów kierowcy. Poproś administratora o dodanie jednego.';

  @override
  String get legacyUi36f5cbf894 => 'Brak dokumentów kierowcy';

  @override
  String get legacyUic5dc9718a6 => 'Brak Kierowcy';

  @override
  String get legacyUi7a127d70b3 => 'Nie ma dostępnych kierowców';

  @override
  String get legacyUi9c8198d34d => 'Kierowcy nie znaleźli';

  @override
  String get legacyUi208ffc64d1 => 'Brak szczegółów wydarzenia znaleziono';

  @override
  String get legacyUiec11a02374 =>
      'Nie ma zdarzeń dla wybranego zakresu dat i filtrów.';

  @override
  String get legacyUia48cbba615 => 'Nie znaleziono wydarzeń';

  @override
  String get legacyUi81ab95b9f0 => 'Nie wydarzenia jeszcze';

  @override
  String get legacyUi774a252215 => 'Brak dostępnych plików.';

  @override
  String get legacyUi35f65e1e57 => 'Nie ma dostępnych geofenc.';

  @override
  String get legacyUi019549899f => 'Nie ma geofencji';

  @override
  String get legacyUi5358cec56d => 'Brak punktów historycznych';

  @override
  String get legacyUia0ed9c8031 =>
      'Nie ma żadnych punktów historycznych dla tego zakresu.';

  @override
  String get legacyUi8bf09d954a => 'Brak dostępnych pojazdów połączonych';

  @override
  String get legacyUif48787eb30 => 'Nie znaleziono logów';

  @override
  String get legacyUi6b68d448a0 =>
      'Brak znalezionych lokalizacji dla tego pojazdu';

  @override
  String get legacyUic7462a9dac => 'Nie loguje się jeszcze';

  @override
  String get legacyUi1db215fbaa => 'Brak wyników dla Twoich wyszukiwań.';

  @override
  String get legacyUia734fde29a => 'Nie pasuje do czasu';

  @override
  String get legacyUi2d928306c1 => 'Nie ma dopasowanych kierowców';

  @override
  String get legacyUid6e8839481 => 'Nie ma geofencji';

  @override
  String get legacyUif6830db2e7 => 'Nie pasuje do logów';

  @override
  String get legacyUi748bd377da => 'Nie ma rekordów';

  @override
  String get legacyUi6590e5eab8 => 'Nie ma połączeń trasowych';

  @override
  String get legacyUid17e9558cf => 'Nie pasuje do sub użytkowników';

  @override
  String get legacyUif1d8690cd7 =>
      'Nie znaleziono dopasowanych pojazdów. Spróbuj innego wyszukiwania lub filtra.';

  @override
  String get legacyUic04921f8d9 => 'Brak wiadomości jeszcze';

  @override
  String get legacyUi2449a03436 => 'Nie modyfikuj danych';

  @override
  String get legacyUi50806db52e => 'Brak ustawień powiadomień znalezionych';

  @override
  String get legacyUic1f531f996 => 'Nie znaleziono płatności';

  @override
  String get legacyUiaf4a7f06d0 => 'Nie znaleziono planów';

  @override
  String get legacyUi4ae157aff3 => 'Brak ostatnich alarmów.';

  @override
  String get legacyUi26776d0320 => 'Brak ostatnich użytkowników';

  @override
  String get legacyUi42ec1ecf96 => 'Nie ma ostatnich pojazdów';

  @override
  String get legacyUi9833364a35 => 'Brak dostępnych tras.';

  @override
  String get legacyUid233dd5d9f => 'Nie ma jeszcze szlaków';

  @override
  String get legacyUic9bfb1492b => 'Brak aktywności bezpieczeństwa znaleziono.';

  @override
  String get legacyUid07b6b93d6 => 'Nie wybieramy pojazdów';

  @override
  String get legacyUi5653bf7251 =>
      'Nie ma sensorycznych punktów dla tego zakresu.';

  @override
  String get legacyUi1ef59c9c2b => 'Brak Czujniki';

  @override
  String get legacyUi3c30b80f16 =>
      'Nie ma żadnych czujników skonfigurowanych dla tego pojazdu.';

  @override
  String get legacyUicbae766d34 => 'Nie znaleziono żadnej aktywności ustawień.';

  @override
  String get legacyUicd0c79d188 => 'Nie dzielić linków';

  @override
  String get legacyUi9eac2f6695 => 'Brak dostępnych miejsc w tym kraju';

  @override
  String get legacyUid05ab60501 => 'Brak danych statusu';

  @override
  String get legacyUi4b78e836ec => 'Nie ma pod użytkownikami';

  @override
  String get legacyUib30adf9758 => 'Brak użytkowników dostępnych';

  @override
  String get legacyUi3a1fa8f145 => 'Nie znaleziono członków zespołu';

  @override
  String get legacyUi12c6f10a41 => 'Nie znaleziono szczegółów telemetrii';

  @override
  String get legacyUi429d6e6ece => 'Nie znaleziono telemetrii';

  @override
  String get legacyUiea04e18b66 => 'Brak aktywów na ten zakres.';

  @override
  String get legacyUi48d2d8da35 => 'Bez transakcji';

  @override
  String get legacyUid60c045dd2 => 'Nie znaleziono transakcji';

  @override
  String get legacyUif794b6c6d1 => 'Nie ma jeszcze transakcji.';

  @override
  String get legacyUi8d92589518 => 'Brak danych trendowych';

  @override
  String get legacyUi7d3e5f72b8 => 'Nie ma żadnych trybów w tym widoku.';

  @override
  String get legacyUib4c96ae04e =>
      'Nie znaleziono niepowiązanych użytkowników.';

  @override
  String get legacyUi4b3155e704 =>
      'Żaden użytkownik nie odpowiada Twoim wyszukiwaniom.';

  @override
  String get legacyUid9c71203a5 =>
      'Brak danych użytkowania dla wybranego zakresu.';

  @override
  String get legacyUic4b060bd59 => 'Nie użytkownicy';

  @override
  String get legacyUi5cc2b29f54 => 'Brak użytkowników przydzielonych';

  @override
  String get legacyUi3b614a59c7 => 'Brak użytkowników dostępnych';

  @override
  String get legacyUi612eb3c64c => 'Nie znaleziono użytkowników';

  @override
  String get legacyUie611ef5702 => 'Użytkowników nie znaleziono.';

  @override
  String get legacyUif800dfd722 =>
      'Nie zwrócono ważnych GPS ścieżki ani znaków zatrzymania.';

  @override
  String get legacyUib96ee669b0 => 'Nie znaleziono żadnej aktywności pojazdu.';

  @override
  String get legacyUi748eafd21d => 'Brak Pojazdy';

  @override
  String get legacyUi8fbc8deb7a =>
      'Na mapie nie widać obecnie żadnych pojazdów.';

  @override
  String get legacyUi72ed5bbcdf => 'Nie ma jeszcze przydzielonych pojazdów.';

  @override
  String get legacyUi7223e6b8cb => 'Brak Pojazdy assigned.';

  @override
  String get legacyUiac0e4dbd5b => 'Brak pojazdów dostępnych';

  @override
  String get legacyUic578cfdbd5 => 'Nie znaleziono Pojazdy';

  @override
  String get legacyUie1de5f8ce2 =>
      'Żadne pojazdy nie pasują do Twoich wyszukiwań.';

  @override
  String get legacyUia41b297cf1 => 'Brak tygodniowych danych.';

  @override
  String get legacyUi35163920f3 => 'Bez widgetów konfigurowanych';

  @override
  String get legacyUi45e118d056 => 'normalny';

  @override
  String get legacyUif8e45b2be2 => 'Północny';

  @override
  String get legacyUi2c924e3088 => 'Notatka';

  @override
  String get legacyUi2fd5716446 => 'Opcje (opcjonalnie )';

  @override
  String get legacyUicf62dbc83d => 'Opis / Opis';

  @override
  String get legacyUi3e56dbb775 => 'Uwagi na temat tego dokumentu';

  @override
  String get legacyUi7faf33fcca => 'Nie ma co eksportować';

  @override
  String get legacyUi76544814eb => 'Działania powiadamiania';

  @override
  String get legacyUi4eb32de6c9 =>
      'Ustawienia powiadomień zostały pomyślnie zapisane.';

  @override
  String get legacyUi8ca2cb9290 => 'Licznik kilometrów';

  @override
  String get legacyUi6c3a72eaf6 => 'Biuro';

  @override
  String get legacyUi63f34dd211 => 'starsze';

  @override
  String get legacyUi35c5d4307a => 'Starsze rownie';

  @override
  String get legacyUi9f8f7411e8 =>
      'Jeden lub więcej wybranych pojazdów jest nieważnych.';

  @override
  String get legacyUie81cd61ea1 =>
      'Tylko przydzielone pojazdy użytkowników mogą być udostępniane.';

  @override
  String get legacyUicf9b77061f => 'Otwarte';

  @override
  String get legacyUi8f5f529938 => 'Ustawienia / Save';

  @override
  String get legacyUi55d00c31ab => 'Otwarte Pojazdy';

  @override
  String get legacyUicc6b7ec50c => 'Nieudane otwarcie CSV';

  @override
  String get legacyUi99bd9c01d7 => 'OpenVTS ogłoszenia';

  @override
  String get legacyUic1b94f880c => 'Opcjonalna kwota';

  @override
  String get legacyUi7afdcf3257 => 'Opcjonalny email';

  @override
  String get legacyUic553137ef5 => 'Opcjonalne mobilne';

  @override
  String get legacyUi410d481882 => 'Opcjonalne notatki';

  @override
  String get legacyUi4f8f9c2bba => 'Opcjonalny paragon lub notatka';

  @override
  String get legacyUi3494a60f96 => 'Opcjonalne nazwy użytkowników';

  @override
  String get legacyUia493c04fb5 => 'Opcjonalne: wprowadź co najmniej 3 znaki';

  @override
  String get legacyUi6bf5da9c08 => 'Opcje';

  @override
  String get legacyUidefe0db589 => 'Rozkaz przez';

  @override
  String get legacyUi6e6a6f2086 => 'Inne';

  @override
  String get legacyUi4bed336194 => 'Wyjście';

  @override
  String get legacyUi9e339da256 => 'Prędkość umożliwiająca';

  @override
  String get legacyUi0efc2e6be4 => 'Przegląd';

  @override
  String get legacyUi3e90e4cbf4 => 'Własność';

  @override
  String get legacyUi07afcc61d8 => 'Pakiet typu';

  @override
  String get legacyUif92c24e8df => 'Park';

  @override
  String get legacyUi07ba1bef85 => 'partii';

  @override
  String get legacyUi8be3c943b1 => 'Hasło';

  @override
  String get legacyUi408255ed02 => 'Hasło (opcjonalne w trybie opcjonalnym)';

  @override
  String get legacyUi092a16e7af => 'Hasło zmieniło się';

  @override
  String get legacyUi47fa528931 => 'Hasło się zmieniło.';

  @override
  String get legacyUi3efdbb2011 => 'Hasło zaktualizowano!';

  @override
  String get legacyUi8ac0c75d5e =>
      'Włóż pełny link reset lub token z e-maila. Linki resetowe są jednorazowe i wygasają automatycznie.';

  @override
  String get legacyUi5616b61bb7 => 'Płacze JSON';

  @override
  String get legacyUif8c3596eab => 'Payload musi być ważny JSON obiekt.';

  @override
  String get legacyUi23b35c414a => 'Tryb płatności';

  @override
  String get legacyUi670d2a76c7 => 'Sposób płatności *';

  @override
  String get legacyUi662210d869 => 'Rozpad sposobu płatności';

  @override
  String get legacyUia629fd8a2e => 'Rodzaj płatności';

  @override
  String get legacyUi43f8c9c90f => 'Aktywność płatnicza pojawi się tutaj.';

  @override
  String get legacyUi8fbf2ec0dd => 'Tryb płatności';

  @override
  String get legacyUi653c04fc42 =>
      'Rozkład trybu płatności nie jest dostępny w tym zakresie.';

  @override
  String get legacyUidbc3c0ca72 => 'Płatność zarejestrowana';

  @override
  String get legacyUi197b45d161 => 'Płatność referencyjna';

  @override
  String get legacyUi96f608c16c => 'Oczekujące';

  @override
  String get legacyUid1240d2832 => 'Nieudane / Failed';

  @override
  String get legacyUi9126c119ae => 'W oczekiwaniu na płatności';

  @override
  String get legacyUib4ebfb2f75 => 'W oczekiwaniu na płatności';

  @override
  String get legacyUi167a47ff3e => 'Wykonane przez';

  @override
  String get legacyUi1785713451 => 'Pozwolenie';

  @override
  String get legacyUid06d555709 => 'Pozwolenia';

  @override
  String get legacyUi1e99c04657 => 'Upgrade uprawnień';

  @override
  String get legacyUi0219adf447 => 'Dane osobowe i adres';

  @override
  String get legacyUib1b9e59387 => 'Informacje osobiste';

  @override
  String get legacyUi77064d5265 => 'Telefonu';

  @override
  String get legacyUi26730cddc4 => 'Pick CSV';

  @override
  String get legacyUif2c5ca7b8c => 'Kod pocztowy';

  @override
  String get legacyUifd25c49d56 => 'Kod pocztowy (optional)';

  @override
  String get legacyUiae2f98a099 => 'Planem';

  @override
  String get legacyUiec0632cbbf => 'Plan Nazwa';

  @override
  String get legacyUi2b366a2f95 => 'Plan Cena';

  @override
  String get legacyUi7f97f6a268 => 'Projekt stworzony i wybrany';

  @override
  String get legacyUi2db331cefa => 'płacą';

  @override
  String get legacyUi7d86677521 => 'Płacisz numer';

  @override
  String get legacyUia6b7aa4d9c => 'Numer karty (opcjonalnie)';

  @override
  String get legacyUif2ce282e2d => 'Płacisz numer';

  @override
  String get legacyUi09d9c23846 => 'Numer karty (opcjonalnie)';

  @override
  String get legacyUi123a7f2fcc => 'Platformy';

  @override
  String get legacyUi16596c477e =>
      'Zachowanie platformy, rejestracja, geokodowanie i retencja.';

  @override
  String get legacyUid095e279b3 =>
      'Prosimy o poprawienie zaznaczonych pól przed kontynuacją.';

  @override
  String get legacyUi51668149ea => 'Proszę wybrać administratora.';

  @override
  String get legacyUife035157cd => 'Porty';

  @override
  String get legacyUi16c2eb4dbb => 'Porty';

  @override
  String get legacyUib629d4165b => 'Kod pocztowy / ZIP';

  @override
  String get legacyUib86b6a2b3b => 'Kod pocztowy (opcjonalnie)';

  @override
  String get legacyUi90eceb016c => 'Prefiks';

  @override
  String get legacyUif1fbb2b43d => 'Preview';

  @override
  String get legacyUiba3e0b4a86 => 'Preview aktualizacja';

  @override
  String get legacyUi81f547195b => 'Poprzednia strona';

  @override
  String get legacyUi3e8248e32e => 'Cena';

  @override
  String get legacyUi15ac0c0a27 => 'Plan cenowy';

  @override
  String get legacyUid3dcce7d10 => 'Kolor podstawowy';

  @override
  String get legacyUi170f443f36 => 'Użytkownik główny';

  @override
  String get legacyUia1055f11a9 => 'Kolor podstawowy';

  @override
  String get legacyUic1ee865b42 => 'Kolor podstawowy (hex)';

  @override
  String get legacyUi0554f68465 => 'Użytkownik główny';

  @override
  String get legacyUi1e5947a051 =>
      'Wymagany jest użytkownik podstawowy, urządzenie, typ pojazdu i plan cenowy.';

  @override
  String get legacyUi886cbff9d9 => 'Priorytet';

  @override
  String get legacyUi7e7302bb73 => 'Profil nie został jeszcze załadowany.';

  @override
  String get legacyUi5049e8f42b => 'Profil zdjęć zaktualizowany';

  @override
  String get legacyUi49ba5b4d7b => 'Profil ustawień niedostępny';

  @override
  String get legacyUibcf7629607 => 'Profil zaktualizowano.';

  @override
  String get legacyUibda244507b =>
      'Zmiany profilu, firmy lub konfiguracji będą tutaj wyświetlane.';

  @override
  String get legacyUi204be1a53a => 'Projektowane';

  @override
  String get legacyUi5c620cdb78 => 'Typ dowodu';

  @override
  String get legacyUi1ed77c3f7f => 'Protokół';

  @override
  String get legacyUi7ceee3f361 => 'dostawcy';

  @override
  String get legacyUi767359109d => 'Dostawca REF';

  @override
  String get legacyUi8d80f9c731 => 'Okres pokrycia dostawcy wygasa';

  @override
  String get legacyUi8a87202949 => 'URL nie jest dostępny.';

  @override
  String get legacyUi411c13db3b => 'Podpisywanie i przyjmowanie kredytów.';

  @override
  String get legacyUicf0a64d03d =>
      'Wciągnij, aby odświeżyć i spróbuj ponownie załadować swój profil.';

  @override
  String get legacyUic8f58b21ae =>
      'Wciśnij, aby odświeżyć lub dodać nowy sterownik.';

  @override
  String get legacyUi011bc421c2 =>
      'Przeciągnij, aby odświeżyć lub utworzyć nowego sub użytkownika.';

  @override
  String get legacyUi6a599877d7 => 'Kiełbasy';

  @override
  String get legacyUia16c5bbe4b => 'zakresu';

  @override
  String get legacyUida433cd41e => 'Raw';

  @override
  String get legacyUice09c15f57 => 'Pakiet Raw';

  @override
  String get legacyUia3ccb33027 => 'Rozpoczęcie';

  @override
  String get legacyUi2af51c3e17 => 'Wprowadź ponownie hasło';

  @override
  String get legacyUi852b438f91 => 'czytaj';

  @override
  String get legacyUid14d593883 => 'Czytaj wszystkie';

  @override
  String get legacyUi00db810078 => 'Powody dostosowania';

  @override
  String get legacyUid4835a2d13 => 'Powód przesunięcia kwoty (5-500 znaków)';

  @override
  String get legacyUi03c3ccd3ff => 'Ostatnie ostrzeżenia';

  @override
  String get legacyUi3abf211c93 => 'Ostatnie płatności';

  @override
  String get legacyUi93c62de33f => 'Ostatni użytkownicy';

  @override
  String get legacyUi6b33999078 => 'Ostatnie pojazdy';

  @override
  String get legacyUi790a1b9e7b =>
      'Ostatnia aktywność pojawi się tutaj, gdy backend ją zwróci.';

  @override
  String get legacyUic1541851a1 => 'Ostatnia działalność służb';

  @override
  String get legacyUi204110a010 =>
      'Ostatnie użytkownicy pojawią się tutaj, gdy widok tablicy kontrolnej zwróci je.';

  @override
  String get legacyUida67fde0f7 => 'Ostatnio';

  @override
  String get legacyUi7df7c0bb40 => 'Odbiorca e-maila';

  @override
  String get legacyUi8ee92c936a => 'Użytkownik / User';

  @override
  String get legacyUi6577ced3c0 => 'Rekordowe płatności';

  @override
  String get legacyUib19313692e => 'Nagrywane przez';

  @override
  String get legacyUi471b94d402 => 'Ponów';

  @override
  String get legacyUidb1c784524 => 'Referencja';

  @override
  String get legacyUic9dc8442d5 => 'Referencja (optional)';

  @override
  String get legacyUie3039b8476 => 'Referencja (optional)';

  @override
  String get legacyUid8b2ee1dcd => 'Długość referencyjna max 200';

  @override
  String get legacyUi7a8e2a362c => 'Referencja musi mieć 100 znaków lub mniej.';

  @override
  String get legacyUi483e715402 => 'Administratorzy odświeżają';

  @override
  String get legacyUif2b5787c06 => 'Odśwież Panel';

  @override
  String get legacyUie75f05fced => 'Odświeżanie kierowców';

  @override
  String get legacyUiebbc55f9ce => 'Odświeżanie historii';

  @override
  String get legacyUid0512701b2 => 'Odświeżenie inventory';

  @override
  String get legacyUif6cf59106a => 'Odświeżenie wiadomości';

  @override
  String get legacyUid7cb2b4eea => 'Opcje odświeżania raportów';

  @override
  String get legacyUi323540a087 => 'Odświeżanie ustawień';

  @override
  String get legacyUiade15a52e2 => 'Status odświeżenia';

  @override
  String get legacyUie4d3b8b5ff => 'Zespół Refresh';

  @override
  String get legacyUi12f92ceb6e => 'Odświeżone bilety';

  @override
  String get legacyUi3367ca735f => 'Transakcje odświeżające';

  @override
  String get legacyUi892f6f322d => 'Odświeżanie użytkowników';

  @override
  String get legacyUidf50facb6a => 'Odświeżanie pojazdów';

  @override
  String get legacyUid42d9c1932 => 'Odświeżanie widgetów';

  @override
  String get legacyUia844fcf834 => 'Zarejestrowany';

  @override
  String get legacyUi9aba73febb => 'Zarejestrowany token ostatni 10';

  @override
  String get legacyUic498221a5a => 'Data rejestracji';

  @override
  String get legacyUi20e264f6a1 => 'Związane z zatrzymaniem';

  @override
  String get legacyUi62d14389b3 => 'Reload typy dokumentów';

  @override
  String get legacyUia2653dac4a => 'Uwagi';

  @override
  String get legacyUie963907dac => 'Usuń';

  @override
  String get legacyUi0fcc6594fc => 'Usuń przywiązanie';

  @override
  String get legacyUi48666118ca => 'Usuwanie metadanych ROW';

  @override
  String get legacyUif96ba1e583 =>
      'Czy usunąć przydzielone pojazdy z tego kierowcy?';

  @override
  String get legacyUi0165f7088a => 'renowacja';

  @override
  String get legacyUib219a06163 => 'Odnowione pojazdy';

  @override
  String get legacyUi4913250b6c => 'Odnowione roczne pokrycie';

  @override
  String get legacyUif192fe3e94 => 'Odnowienie rocznej pokrycia?';

  @override
  String get legacyUi1cce449350 => 'Odnawianie do 100 pojazdów na raz';

  @override
  String get legacyUi714c2b126f => 'Odnawianie do 100 pojazdów na raz.';

  @override
  String get legacyUibb47b991fe => 'Wnioski o odnowienie';

  @override
  String get legacyUiac2377c0dd => 'Replay Szybkość';

  @override
  String get legacyUi5cc45fda55 =>
      'Odpowiedzi pojawią się tutaj, gdy rozmowa się rozpocznie.';

  @override
  String get legacyUid7a41420c8 =>
      'Odpowiedzi pojawią się tutaj, gdy rozpocznie się rozmowa biletowa.';

  @override
  String get legacyUi1f21d9edca => 'Odpowiedź jest zbyt długa.';

  @override
  String get legacyUi4c7c79f6a9 => 'Wymagane jest przesłanie odpowiedzi.';

  @override
  String get legacyUic9e8dd4159 => 'Odpowiedź wysłana z powodzeniem.';

  @override
  String get legacyUi5ce1bacd48 => 'Odpowiedź wysłana .';

  @override
  String get legacyUi49072e5767 => 'Odpowiedz na pytanie (opcjonalnie)';

  @override
  String get legacyUi6e2c712363 => 'Sprawozdanie temat';

  @override
  String get legacyUi0ca4fce136 => 'Raport typu';

  @override
  String get legacyUi4857497af3 => 'Wniosek o nowy link reset';

  @override
  String get legacyUida30a140cc => 'Chcesz odnowić pojazd?';

  @override
  String get legacyUic26bf60fed => 'Wnioskowano';

  @override
  String get legacyUi1d3cb8a962 => 'Odśwież kod';

  @override
  String get legacyUi56553100b0 => 'Resetuj filtry';

  @override
  String get legacyUibb02ea158c => 'Resetowanie linku lub token';

  @override
  String get legacyUi3ddc852b26 => 'Odśwież północ';

  @override
  String get legacyUi5c4bc97ee5 => 'Resetuj hasło';

  @override
  String get legacyUi4f21821190 => 'Odpowiedz';

  @override
  String get legacyUi966ea65ee9 => 'Odpowiedź hex';

  @override
  String get legacyUi3585d7553d => 'Restauracja';

  @override
  String get legacyUiab6d02bfbb => 'Ograniczone przez administratora';

  @override
  String get legacyUic7199d9e95 => 'zatrzymanie';

  @override
  String get legacyUi9393bfa8e2 => 'Okres zatrzymania';

  @override
  String get legacyUibf1c27deea => 'Wymienione waluty załadunkowe';

  @override
  String get legacyUi2e84dd3c7d => 'Rejestracja Retry';

  @override
  String get legacyUic507a566fc => 'Odwrotna precyzja geokodowania';

  @override
  String get legacyUi7148d08646 => 'Ripple się';

  @override
  String get legacyUic3f104d136 => 'Rola';

  @override
  String get legacyUib1b392607d => 'biegać';

  @override
  String get legacyUi26c35575bf => 'Sensor biegu';

  @override
  String get legacyUiba51f0a9fa => 'Pobierz wyszukiwarkę Historia';

  @override
  String get legacyUia84c30c93c => 'Biegnij czystą';

  @override
  String get legacyUibd4e4bc9f2 => 'Numer SIM';

  @override
  String get legacyUi135447fb8f => 'SIM Tylko';

  @override
  String get legacyUi3454bbef7f => 'Dostawca SIM';

  @override
  String get legacyUi0366e95ddf => 'SIM dostawca (opcjonalny)';

  @override
  String get legacyUi4636ab9e9a => 'SIM kartki aktualizowane.';

  @override
  String get legacyUi12897d0b88 => 'SIM Status';

  @override
  String get legacyUi1f4f5e7e3c => 'SMTP Konto login.';

  @override
  String get legacyUi7d08205aa6 => 'SMTP Ustawienia uratowane';

  @override
  String get legacyUia70c3bcf1d => 'San Francisco';

  @override
  String get legacyUi340bbc7875 => 'Satelity';

  @override
  String get legacyUidb95397447 => 'Złóż .kml';

  @override
  String get legacyUifa2984b367 => 'Zapisz zmiany';

  @override
  String get legacyUi78fe0922d6 => 'Ratuj firmę';

  @override
  String get legacyUic6606cd51c => 'Zapisz Config';

  @override
  String get legacyUi909bf3e807 => 'Zapisz profil';

  @override
  String get legacyUif2f3d66a79 => 'Szkoła';

  @override
  String get legacyUid09c8bca28 => 'Wyszukiwanie SIM numer…';

  @override
  String get legacyUiabddbf1811 => 'Wyszukiwanie aktywności logów…';

  @override
  String get legacyUi9a99566535 => 'Aktywność wyszukiwania…';

  @override
  String get legacyUi1321daf435 => 'Wyszukiwanie przydzielonych kierowców';

  @override
  String get legacyUie6ac2b6800 => 'Wyszukiwanie przydzielonych pojazdów';

  @override
  String get legacyUi3a97577679 => 'Wyszukiwanie dostępnych kierowców';

  @override
  String get legacyUiacd1382ab4 => 'Wyszukiwanie dostępnych pojazdów';

  @override
  String get legacyUi03ef7546a9 => 'Szukaj by IMEI…';

  @override
  String get legacyUia8854d5f97 => 'Wyszukiwanie według kodu…';

  @override
  String get legacyUi411482b8e7 =>
      'Wyszukiwanie według daty, aktywności, kredytów, pojazdu…';

  @override
  String get legacyUi28abc0313d => 'Wyszukiwanie po nazwie';

  @override
  String get legacyUi28f3d064ea => 'Wyszukiwanie według nazwy lub kategorii';

  @override
  String get legacyUi4120e178da => 'Wyszukiwanie według nazwy lub płyty…';

  @override
  String get legacyUibb6cfd804d => 'Wyszukiwanie po nazwie, e-mail…';

  @override
  String get legacyUi1c1d641fe8 =>
      'Wyszukiwanie według nazwy, płyty, IMEI lub VIN';

  @override
  String get legacyUife32b8f32a => 'Wyszukiwanie według nazwy, plakat, IMEI…';

  @override
  String get legacyUibdc6551409 =>
      'Wyszukiwanie według nazwy, płyty, VIN, IMEI, SIM…';

  @override
  String get legacyUiba20cfd893 => 'Wyszukiwanie przez referencje lub admin…';

  @override
  String get legacyUi45b6baaad3 => 'Wyszukiwanie dziennych rekordów…';

  @override
  String get legacyUie43926680a => 'wyszukiwarka urządzeń logowania';

  @override
  String get legacyUi26eb1d222b => 'Wyszukiwanie typu urządzenie…';

  @override
  String get legacyUi98110e65a0 => 'Wyszukiwanie załadowanych logów';

  @override
  String get legacyUi48225af1f4 => 'Wyszukiwanie logów';

  @override
  String get legacyUi20f28ed35b => 'Wyszukiwanie nazwy, IMEI, SIM, typ';

  @override
  String get legacyUic60723c651 => 'Wyszukiwanie nazwy, płyty lub IMEI';

  @override
  String get legacyUi3dadc5cddf =>
      'Szukaj nazwy, nazwy użytkownika, e-mail, telefonu komórkowego, pojazdu, platformy…';

  @override
  String get legacyUi0417c5f97b =>
      'Wyszukiwanie nazwy użytkownika, nazwy e-mail, telefonu komórkowego…';

  @override
  String get legacyUi5196e5c8da => 'Wyszukiwanie miejsca lub adresu…';

  @override
  String get legacyUic3290fb221 => 'Poszukiwanie miejsca…';

  @override
  String get legacyUi60c8ce351b =>
      'Wyszukiwanie planów, waluty, czasu trwania, ceny…';

  @override
  String get legacyUie5483c71e7 => 'Poszukiwania dostawcy…';

  @override
  String get legacyUi98e27d7b41 =>
      'Wyszukiwanie referencyjne, dostawca, kontrahent…';

  @override
  String get legacyUidd77f6ecc1 =>
      'Wyszukiwanie referencyjne, dostawca, użytkownik, pojazd';

  @override
  String get legacyUi0066a752cb => 'Szukaj tras według nazw';

  @override
  String get legacyUi502e6eaf2c => 'Szukaj Czujniki';

  @override
  String get legacyUi0cfffb61af => 'Szukaj Czujniki…';

  @override
  String get legacyUi233ad2b14f => 'Wyszukiwanie tematu, numeru, statusu';

  @override
  String get legacyUid320d41a03 => 'Szukaj biletów';

  @override
  String get legacyUi65da39d5f0 => 'Wyszukiwanie transakcji…';

  @override
  String get legacyUi25dfae4e3a => 'Wyszukiwanie trips';

  @override
  String get legacyUida80ead473 => 'Wyszukiwanie użytkowników niepowiązanych…';

  @override
  String get legacyUie5b2404515 => 'Wyszukiwanie użytkowników, pojazdów…';

  @override
  String get legacyUi8cdc4c0930 => 'Szukaj Users…';

  @override
  String get legacyUi2e4b72c10c => 'Wyszukiwanie pojazdu';

  @override
  String get legacyUi1bd54471c2 => 'Wyszukiwanie zdarzeń pojazdów…';

  @override
  String get legacyUiba537c59ae =>
      'Wyszukiwanie pojazd, płytka, VIN, IMEI, SIM, użytkownik…';

  @override
  String get legacyUi4a54a9e6db =>
      'Wyszukiwanie pojazdów, płytki, VIN, IMEI, SIM…';

  @override
  String get legacyUi5780b5d6bf => 'Szukaj Pojazdy';

  @override
  String get legacyUi50efae1b5f =>
      'Wyszukaj pojazdy według nazwy, pliku, planu…';

  @override
  String get legacyUib09b43245d => 'Szukaj Pojazdy…';

  @override
  String get legacyUif54fbca187 => 'Szukaj…';

  @override
  String get legacyUifaaee5e23e => 'Wybierz SIM';

  @override
  String get legacyUi69cc521201 => 'Wybierz kraj';

  @override
  String get legacyUi400a58f1cc => 'Wybierz zakres, aby załadować historię.';

  @override
  String get legacyUie216b735f0 => 'Najpierw wybierz użytkownika.';

  @override
  String get legacyUie965317576 => 'Najpierw wybierz samochód.';

  @override
  String get legacyUia72bd23c12 =>
      'Wybierz pojazd, próg zatrzymania i zakres czasu daty.';

  @override
  String get legacyUi29c9360313 => 'Wybierz administratora';

  @override
  String get legacyUi8a152d2c3f =>
      'Wybierz co najmniej jeden pojazd odnawialny';

  @override
  String get legacyUi5573da8514 => 'Wybierz co najmniej one Pojazd';

  @override
  String get legacyUi42303635fc => 'Wybierz Miasto';

  @override
  String get legacyUi9915f6e5c2 => 'Wybierz kolor';

  @override
  String get legacyUia96ce92893 => 'Wybierz polecenie Template';

  @override
  String get legacyUi59ee76bad1 => 'Wybierz Kraj';

  @override
  String get legacyUi74c388ab91 => 'Wybierz zakres czasu daty';

  @override
  String get legacyUi46bfa11b12 => 'Wybierz Typ urządzenia';

  @override
  String get legacyUidba2e6bd04 => 'Wybierz typ dokumentu';

  @override
  String get legacyUi386f8ba9d0 => 'Wybierz użytkownika głównego';

  @override
  String get legacyUic7a9e8ea6a => 'Wybór dostawcy';

  @override
  String get legacyUib350802ae1 => 'Wybierz Stan';

  @override
  String get legacyUi905d012288 => 'Wybierz Typ';

  @override
  String get legacyUib8a1d9de7d => 'Wybierz użytkownika';

  @override
  String get legacyUie574e3a29d => 'Wybierz pojazdy z tą samą walutą planu';

  @override
  String get legacyUi07f0f61db9 => 'Wybrany plik jest pusty.';

  @override
  String get legacyUi9bc2575c39 => 'Wyślij';

  @override
  String get legacyUi0ad7c21624 => 'Wyślij polecenie';

  @override
  String get legacyUi9b48248439 => 'Wyślij polecenie, aby zobaczyć historię.';

  @override
  String get legacyUi724aa54b02 => 'Czy wysyłać polecenia do pojazdu?';

  @override
  String get legacyUic70a890d14 => 'Wyślij wiadomość';

  @override
  String get legacyUia89d641794 => 'Wyślij prośbę';

  @override
  String get legacyUib8ec554332 => 'Wyślij link reset';

  @override
  String get legacyUi1aba33d6c2 => 'Wyślij test';

  @override
  String get legacyUifc552c754d => 'Wyślij test e-mail';

  @override
  String get legacyUi17b874d289 => 'nadawca';

  @override
  String get legacyUi679e8f61b9 => 'Nazwa nadawcy';

  @override
  String get legacyUi73dcba5635 => 'Historia czujników';

  @override
  String get legacyUia14460cfb3 => 'Sensor historyczny';

  @override
  String get legacyUia9bc44292f => 'Czujniki działania';

  @override
  String get legacyUi18d80b838f => 'Sensor jest wyłączony.';

  @override
  String get legacyUi711bf35988 => 'Czujniki';

  @override
  String get legacyUi48380dd0e2 => 'Sensory niedostępne';

  @override
  String get legacyUi35f49dcfbf => 'Słuchaj';

  @override
  String get legacyUi2d7bb03171 =>
      'Odesłane polecenia i odpowiedzi urządzenia są wyświetlane tutaj.';

  @override
  String get legacyUi1d5d1effa9 => 'Serwer URL';

  @override
  String get legacyUif85e6f1bdc => 'Serwery uptime';

  @override
  String get legacyUi10802e852c => 'Serwer Czas';

  @override
  String get legacyUi7ef53dd844 =>
      'Termin wygaśnięcia usługi musi towarzyszyć rejestracji.';

  @override
  String get legacyUi2ad34ef4cf => 'Plan usługowy';

  @override
  String get legacyUi2bacd5f581 => 'Serwis rozpoczyna';

  @override
  String get legacyUiaa02a8d843 => '- godziny silnika';

  @override
  String get legacyUi837c0d47b5 => 'Zestaw odometrów';

  @override
  String get legacyUiaef97bb06a => 'Ustawienia uratowane';

  @override
  String get legacyUi96a0dc481b => 'Zakupy';

  @override
  String get legacyUi5e65ca08ed => 'Krótki tytuł tematu';

  @override
  String get legacyUi4c742d5133 => 'Wyświetlacz Geofence';

  @override
  String get legacyUi5abbf34ba3 => 'Pokaż historię';

  @override
  String get legacyUi8268618610 =>
      'Pokaz animowanych pulsów wokół biegających pojazdów';

  @override
  String get legacyUi25911d48e0 => 'Pokaż więcej';

  @override
  String get legacyUi50b47f1483 =>
      'Wyświetlanie punktów markerów zainteresowania';

  @override
  String get legacyUib7f93469b9 => 'Wyświetl trasę';

  @override
  String get legacyUi510904927e => 'Pokaż nazwę pojazdu obok ikony na mapie';

  @override
  String get legacyUi6e61e47d5c =>
      'Wyświetlane na ciemnych tle. PNG, JPG, SVG i WEBP. Max 5 MB.';

  @override
  String get legacyUi39e4052ecf =>
      'Wyświetlane na jasnym tle. PNG, JPG, SVG i WEBP. Max 5 MB.';

  @override
  String get legacyUi894bc414e6 => 'podpisy';

  @override
  String get legacyUi69c2037890 => 'Skip kończy';

  @override
  String get legacyUia8522e4c9d => 'Start Skip';

  @override
  String get legacyUi33dcec9ce4 => 'powolny';

  @override
  String get legacyUicf606d0913 => 'wolniej';

  @override
  String get legacyUi339c1ea94b => 'Lewica społeczna';

  @override
  String get legacyUi3db7211438 => 'SIM kartki';

  @override
  String get legacyUi66758a74bc => 'Zarządcy czarnych';

  @override
  String get legacyUi3655295cb4 => 'Czarna urządzenia';

  @override
  String get legacyUi3a21e72182 => 'Czarni kierowcy';

  @override
  String get legacyUi1e891a0102 => 'Czarny zespół';

  @override
  String get legacyUi6d1ba980e8 => 'czarny użytkownik';

  @override
  String get legacyUi2512bda9e7 => 'Czarne pojazdy';

  @override
  String get legacyUi6da13addb0 => 'Źródło';

  @override
  String get legacyUi6ace449732 => 'Południowy';

  @override
  String get legacyUi2d2cb022bc => 'Prędkość';

  @override
  String get legacyUi8a14aeec13 => 'Multiplikator prędkości';

  @override
  String get legacyUid6a0aaa660 => 'Prędkość Variacja';

  @override
  String get legacyUi09a7707087 => 'Rozpocznij ręcznie';

  @override
  String get legacyUi7e244fee11 =>
      'Czas rozpoczęcia musi być przed czasem zakończenia.';

  @override
  String get legacyUia725020675 => 'Stan';

  @override
  String get legacyUi4e5c9805af => 'Stan (optional)';

  @override
  String get legacyUic01247416e => 'Stan jest wymagane';

  @override
  String get legacyUiedde30a0b6 => 'Status wciąż : ';

  @override
  String get legacyUia0539c7e7a =>
      'Rozkład stanu nie jest dostępny dla tego zakresu.';

  @override
  String get legacyUie4fe064446 => 'Zatrzymaj minuty';

  @override
  String get legacyUif32715a2f1 => 'Stop Marker';

  @override
  String get legacyUi5ca845e914 => 'Ulica, budynek, obszar…';

  @override
  String get legacyUi4d08ec5874 => 'Stripe';

  @override
  String get legacyUi8de713bd12 => 'Pod użytkownikami';

  @override
  String get legacyUi97a0373212 => 'Użytkownik utworzony pod.';

  @override
  String get legacyUi5cae4f427b => 'Użytkownik został usunięty.';

  @override
  String get legacyUi2cc74ff5c3 => 'Pod nazwą użytkownika';

  @override
  String get legacyUie44d50f72d => 'Użytkownik aktualizowany.';

  @override
  String get legacyUibd3159ff21 => 'Temat jest wymagany.';

  @override
  String get legacyUi6844979e4f =>
      'Przedmiot musi zawierać co najmniej jedną literę lub liczbę.';

  @override
  String get legacyUid6981f7476 => 'Podpisywanie';

  @override
  String get legacyUia547aab586 => 'Subskrybuj aktualizacje e-mail';

  @override
  String get legacyUid7932a2917 => 'Pomyślnie';

  @override
  String get legacyUib879505819 => 'Bilety wsparcia';

  @override
  String get legacyUi848eed0fbd => 'Tagi';

  @override
  String get legacyUi8c7e01ee22 => 'Tagi (komi oddzielone)';

  @override
  String get legacyUi1df356a49e =>
      'Dotknij mapy lub wprowadź współrzędne, aby umieścić POI.';

  @override
  String get legacyUi61ad50a9b9 => 'celem';

  @override
  String get legacyUi78560d88ef => 'Zespół aktywny';

  @override
  String get legacyUid8f82f6030 => 'Działalność zespołu';

  @override
  String get legacyUi8aef227384 => 'Zespół został zdezaktywowany.';

  @override
  String get legacyUi72df525608 => 'Członek zespołu stworzony.';

  @override
  String get legacyUi07fed9d9b3 => 'Członek zespołu zaktualizowany.';

  @override
  String get legacyUi0194c31b6d => 'Upgrade uprawnień zespołu';

  @override
  String get legacyUi6730423d83 => 'Telemetria szczegółów';

  @override
  String get legacyUieef4095d19 => 'Telemetria dziennika';

  @override
  String get legacyUif8d42e6122 => 'Telemetria daty zakres';

  @override
  String get legacyUi3ec1ae061c => 'Świątynia';

  @override
  String get legacyUi7200f86ae5 => 'Test mobilnego push';

  @override
  String get legacyUi8b9bbdf230 => 'Test Push';

  @override
  String get legacyUi8135cd8fa3 =>
      'Klient może utworzyć nowe żądanie. Usługa pojazdów nie jest przedłużana.';

  @override
  String get legacyUidc46c2859b => 'Link automatycznie wygasa.';

  @override
  String get legacyUic77eaa41ef =>
      'Organizacja, którą ten administrator zarządza w ramach OpenVTS.';

  @override
  String get legacyUi461197e42e =>
      'Organizacja, do której ten użytkownik należy, znajduje się w OpenVTS.';

  @override
  String get legacyUia491398fbb =>
      'Odpowiedź na pytanie nie zawiera jeszcze punktów wykresu.';

  @override
  String get legacyUi214cddfadb =>
      'Odpowiedź ogólna nie obejmuje jeszcze ostatnich pojazdów.';

  @override
  String get legacyUi9e4a7b1c4c =>
      'Katalog pozwoleń jest niedostępny. Redakcja jest niepełnosprawna.';

  @override
  String get legacyUiac4a475bbb =>
      'Serwer zwrócił nieobsługiwany katalog uprawnień. Redakcja jest niepełnosprawna.';

  @override
  String get legacyUi8895c1d4b6 =>
      'Upload zakończony, ale nowe zdjęcie profilowe nie zostało zwrócone przez serwer.';

  @override
  String get legacyUidbc2f6bd85 => 'Aktualnie nie ma dostępnych ostrzeżeń.';

  @override
  String get legacyUi9b519b14b9 => 'Nie ma wydarzeń w tym dniu';

  @override
  String get legacyUi354cfe028c =>
      'Zmiany te umożliwiają globalny dostęp lub usuwają go. Czy można je zastosować do tego członka zespołu?';

  @override
  String get legacyUi0f6cc3a89c => 'W tym miesiącu';

  @override
  String get legacyUi77528c94d9 => 'W tym roku';

  @override
  String get legacyUi951f495b34 => 'Tej akcji nie można odrzucić.';

  @override
  String get legacyUi9b646010b8 => 'Ten typ pliku nie jest dozwolony.';

  @override
  String get legacyUi1b4785331d => 'W tym miesiącu';

  @override
  String get legacyUi0e606e3993 =>
      'Ten zapisany panel nie ma jeszcze widżetów.';

  @override
  String get legacyUi1e191e95f4 => 'Bilet ten jest zamknięty.';

  @override
  String get legacyUi8866cb1e0a =>
      'Używa się tego jednego kredytu na konto, gdy pojazd jest kwalifikowalny.';

  @override
  String get legacyUi7b72883e07 => 'W tym tygodniu';

  @override
  String get legacyUi261bd2f51b => 'Bilet na rozmowę';

  @override
  String get legacyUie1b858991f => 'Bilety powstały';

  @override
  String get legacyUi61322c9a86 => 'Bilety szczegóły';

  @override
  String get legacyUif1e8e34245 => 'Szczegóły biletu nie są dostępne';

  @override
  String get legacyUiaa27494c39 => 'Bilet jest aktualizowany.';

  @override
  String get legacyUiedcd363083 => 'Wyjście na czas';

  @override
  String get legacyUi768e0c1c69 => 'Tytuł';

  @override
  String get legacyUie39bf0152d => 'Dziś odległość';

  @override
  String get legacyUif43482f042 => 'Dziś w Anglii. Godziny';

  @override
  String get legacyUi7adacb5405 => 'Toggle Status';

  @override
  String get legacyUi6d91e0bb03 => 'tolerancji';

  @override
  String get legacyUid1bbcb6c01 => 'Tolerancja ( w metrze )';

  @override
  String get legacyUi63cfb27f40 => 'Top Klienci';

  @override
  String get legacyUibc6debbc28 => 'Najwyższe osiągi aktywów';

  @override
  String get legacyUib25928c699 => 'Całkowita';

  @override
  String get legacyUia672e7faed => 'Całkowita ang. Godziny';

  @override
  String get legacyUie9511a6560 => 'Całkowicie przyjęte';

  @override
  String get legacyUia028fce203 => 'Całkowity użytkownik';

  @override
  String get legacyUi5bcce6c936 => 'Wszystkie Pojazdy';

  @override
  String get legacyUi7b777b27e0 => 'Całkowite godziny silnika';

  @override
  String get legacyUi8578188376 => 'Łączne logy';

  @override
  String get legacyUi0538b10824 => 'Linki do ruchu QR';

  @override
  String get legacyUi070fb0b6ea => 'Link do tracków usunięty.';

  @override
  String get legacyUief1f899cb2 => 'Szczegóły transakcji';

  @override
  String get legacyUi06d8ffe653 => 'Transakcja ID';

  @override
  String get legacyUi105b1510d9 =>
      'Aktywność transakcji pojawi się tutaj, gdy będzie dostępna.';

  @override
  String get legacyUid016e453e5 => 'Szczegóły transakcji';

  @override
  String get legacyUiab39260fea => 'przejściowe';

  @override
  String get legacyUic10d76c9a4 => 'Transportem';

  @override
  String get legacyUie82c27ca1d => 'Trip odwołany';

  @override
  String get legacyUi4a9e77914e => 'Spróbuj innego nazwiska lub płyty.';

  @override
  String get legacyUi4e653834fa => 'Spróbuj innego wyszukiwania lub filtra.';

  @override
  String get legacyUi39d6420eaa => 'Spróbuj innego słowa wyszukiwania';

  @override
  String get legacyUi0ba628a33e => 'Spróbuj innego słowa wyszukiwania.';

  @override
  String get legacyUi10239b38b5 =>
      'Spróbuj dostosować bieżące filtry lub zapytanie wyszukiwania.';

  @override
  String get legacyUi2253479cff => 'Spróbuj dostosować swoje filtry.';

  @override
  String get legacyUie3f4c649b5 => 'Spróbuj innego nazwy lub numeru płyty.';

  @override
  String get legacyUi10f570e880 =>
      'Spróbuj zmienić filtry lub zapytanie wyszukiwania.';

  @override
  String get legacyUif28432df1f => 'Spróbuj zmienić filtr.';

  @override
  String get legacyUi3c86b09439 => 'Spróbuj zmienić wyszukiwanie lub filtry.';

  @override
  String get legacyUi0ba0bd18bf =>
      'Spróbuj wyczyścić filtry wyszukiwania lub stanu.';

  @override
  String get legacyUi7a2fe508f6 =>
      'Spróbuj odświeżyć. Jeśli tak się stanie, Twoje konto może nie mieć jeszcze preferencji powiadomień.';

  @override
  String get legacyUia0b470cb00 => 'Twitter / X';

  @override
  String get legacyUi8981df4d6a => 'Twitter/X';

  @override
  String get legacyUi3deb745651 => 'Typ';

  @override
  String get legacyUie298b0ec36 => 'Typ ';

  @override
  String get legacyUi4b3072dd4e => 'Typ polecenia Payload';

  @override
  String get legacyUi5712bb4ea1 => 'Rodzaj ręczny';

  @override
  String get legacyUi968be8d576 => 'Nie można zmienić hasła.';

  @override
  String get legacyUi1da33a6b30 => 'Nie potrafią rozbić miast.';

  @override
  String get legacyUia4c5468d38 => 'Nie można podać szczegółów firmy.';

  @override
  String get legacyUicbae41853b => 'Nie można ustawić opcji formatu.';

  @override
  String get legacyUid06763ac1a => 'Nie potrafią zniszczyć państw.';

  @override
  String get legacyUia471ebf750 => 'Nie można ładować użytkowników.';

  @override
  String get legacyUibf0bc28bdb => 'Nie można ładować pojazdów.';

  @override
  String get legacyUid73d7a7c96 => 'Nie można Otwarte Plik.';

  @override
  String get legacyUi8ace6e9280 => 'Nie można otworzyć piksela obrazu.';

  @override
  String get legacyUidcbaa0588e =>
      'Nie można otworzyć nawigacji dla tego pojazdu.';

  @override
  String get legacyUi14fdbab84b => 'Nie można otworzyć tego załącznika.';

  @override
  String get legacyUia457295e9f => 'Nie można odczytać wybranego obrazu.';

  @override
  String get legacyUi9e97e5bfed => 'Nie można odświeżyć użytkowników.';

  @override
  String get legacyUi800f200671 => 'Nie można zaktualizować statusu.';

  @override
  String get legacyUice1c9c972b =>
      'Nie można zaktualizować statusu członka zespołu.';

  @override
  String get legacyUib5f12c7d4f => 'Nie można zaktualizować członków zespołu.';

  @override
  String get legacyUia046b8ac56 => 'Nie można zaktualizować serwera URL.';

  @override
  String get legacyUi896bfd3a9a => 'Nieprzydzielony';

  @override
  String get legacyUi7be6acc7f8 => 'Nieprzydzielony użytkownik ?';

  @override
  String get legacyUi05027a8753 => 'Nieprzypisany użytkownik';

  @override
  String get legacyUi2d5a96092e => 'Niewyznaczony pojazd';

  @override
  String get legacyUi39fc721248 => 'Cofnij';

  @override
  String get legacyUice77c2f42c => 'Unikalny kod';

  @override
  String get legacyUif6b935ab33 => 'Jednostka';

  @override
  String get legacyUi07b032b56f => 'nieczytanie';

  @override
  String get legacyUi100cb4d890 => 'Nieobsługiwany typ pliku.';

  @override
  String get legacyUicb9925a338 =>
      'Format nieobsługiwany. Użyj PNG, JPG, JPEG lub WEBP.';

  @override
  String get legacyUi99974d3476 => 'Nieobsługiwane widżety';

  @override
  String get legacyUieb27a190c0 => 'Niezweryfikowany';

  @override
  String get legacyUi61dcf34e70 => 'Aktualizuj Hasło';

  @override
  String get legacyUieae1f5caf5 => 'Aktualizacja statusu';

  @override
  String get legacyUif2f8570ddd => 'zaktualizowano';

  @override
  String get legacyUi22714274a4 => 'Aktualizacja w';

  @override
  String get legacyUi8bdf057f91 => 'Prześlij';

  @override
  String get legacyUi9e2628eec4 => 'Prześlij Dokument';

  @override
  String get legacyUidcad7d982a => 'Załóż dokument, aby zacząć.';

  @override
  String get legacyUi73183a7050 => 'Prześlij Dokument';

  @override
  String get legacyUid714896782 => 'Pobierz dokumenty do tego pojazdu.';

  @override
  String get legacyUi4b87ccd949 =>
      'Pobierz pliki sterowników, takie jak dowody licencji lub tożsamości.';

  @override
  String get legacyUi6aafa80cab => 'Uptime';

  @override
  String get legacyUif1f71137de => 'Użyj silnego, unikalnego hasła';

  @override
  String get legacyUid81b6af542 => 'Użyj wszystkich';

  @override
  String get legacyUi5895bc72eb =>
      'Używany do regionalnych standardów, takich jak waluta, strefa czasowa i routing.';

  @override
  String get legacyUi81c9245d46 => 'Bilety użytkowników';

  @override
  String get legacyUi81939432dd => 'Użytkownik Akcje';

  @override
  String get legacyUi0abfc13cb8 => 'Użytkownik przydzielony .';

  @override
  String get legacyUi6188702f9e => 'Użytkownik utworzony i wybrany';

  @override
  String get legacyUi0ba72d0bce => 'Użytkownik został usunięty.';

  @override
  String get legacyUi8fd72dd6f9 => 'Użytkownik jest wymagany';

  @override
  String get legacyUi5ed13310cc => 'Użytkownik jest wymagany.';

  @override
  String get legacyUib0b238b57a => 'Upowszechniane uprawnienia użytkownika';

  @override
  String get legacyUia42cd2f9d5 => 'Użytkownik nieprzydzielony';

  @override
  String get legacyUi2355aced23 => 'Użytkownik aktualizowany';

  @override
  String get legacyUi84c29015de => 'Nazwa użytkownika';

  @override
  String get legacyUib1974b83bc => 'Nazwa użytkownika (opcjonalnie)';

  @override
  String get legacyUi2c7ab350b3 => 'E-mail lub nazwa użytkownika';

  @override
  String get legacyUi73dbef356e => 'VIN (opcjonalnie)';

  @override
  String get legacyUi39852971ee => 'VIN liczba';

  @override
  String get legacyUia4aefa35c3 => 'prawidłowy';

  @override
  String get legacyUi8dce170de2 => 'Wartość';

  @override
  String get legacyUi7bac966778 => 'Pojazd / Plan';

  @override
  String get legacyUi43188a5960 => 'Szczegóły zdarzenia pojazdów';

  @override
  String get legacyUi2d80c33ed3 => 'Wydarzenia pojazdów';

  @override
  String get legacyUi4d461104bf => 'pojazd wygasł';

  @override
  String get legacyUi9e47ccbff4 =>
      'Pojazd IMEI jest wymagany do załadowania zdarzeń.';

  @override
  String get legacyUi2b51e72835 =>
      'Pojazd IMEI jest wymagany do ładowania czujników.';

  @override
  String get legacyUief04c2235a =>
      'Pojazd IMEI jest wymagany do ładowania dzienników telemetrii.';

  @override
  String get legacyUi62dc158d0e => 'Oznaczenie pojazdu';

  @override
  String get legacyUicb4e4154e4 => 'Samochód docelowy';

  @override
  String get legacyUi92dc53a1bc => 'Pojazd Nazwa';

  @override
  String get legacyUi441399c250 => 'Wybór pojazdu';

  @override
  String get legacyUi2d6ca00998 => 'Typ pojazdu';

  @override
  String get legacyUi5c931770ef => 'Działania pojazdów';

  @override
  String get legacyUi6ac26355c9 =>
      'Dane o ruchu pojazdu i systemowych dziennikach pojawią się tutaj.';

  @override
  String get legacyUi4e4942337f => 'Pojazd i plan';

  @override
  String get legacyUi6ec60a25f7 => 'Pojazd jest przydzielony.';

  @override
  String get legacyUia31471cef9 =>
      'Dodatek pojazdu lub aktualizacje pojazdu będą wyświetlane tutaj.';

  @override
  String get legacyUib7975a2537 => 'Pojazd usunięto.';

  @override
  String get legacyUiff47117f38 => 'Szczegóły pojazdu';

  @override
  String get legacyUia1fbfba50c => 'Szczegóły pojazdu nie są dostępne.';

  @override
  String get legacyUi79c500fa20 => 'Range Event Daty zdarzenia pojazdów';

  @override
  String get legacyUie981db4fa0 => 'Tutaj pojawią się wydarzenia samochodowe.';

  @override
  String get legacyUi7eefc642f4 => 'Grupa pojazdów';

  @override
  String get legacyUi5cd0230ee5 => 'Brakuje identyfikatorów pojazdu.';

  @override
  String get legacyUi39ea43c097 => 'Numer identyfikacyjny pojazdu';

  @override
  String get legacyUida83429197 => 'Pojazd Nazwa';

  @override
  String get legacyUi750a5503ac => 'Pozycja pojazdu';

  @override
  String get legacyUi40a1e7dd80 => 'Rejestr pojazdu nie jest dostępny.';

  @override
  String get legacyUi686853d97d =>
      'Wniosek o odnowienie płatności pojazdu złożony';

  @override
  String get legacyUie1071916e2 => 'Odnowienie pojazdu zarejestrowane.';

  @override
  String get legacyUibf31403ac2 => 'Obszar pojazdu';

  @override
  String get legacyUi3c760a5151 => 'Usługa pojazdów';

  @override
  String get legacyUi9aafada9ec =>
      'Usługa kontroli pojazdów nie jest dostępna. Reload przed edycją.';

  @override
  String get legacyUia0d9ad9324 => 'Aktualizacja pojazdów';

  @override
  String get legacyUi97d4120359 => 'Usługi pojazdów';

  @override
  String get legacyUif9709ba7c4 =>
      'Telemetria pojazdu aktualizuje postęp automatycznie. Ręczne zakończenie jest dostępne tylko dla bieżącego przystanku.';

  @override
  String get legacyUi9644381920 => 'Typ pojazdu';

  @override
  String get legacyUi8b26242493 => 'Filtry typu pojazdów';

  @override
  String get legacyUi2a37343d0a => 'pojazdów nieprzydzielonych do użytku.';

  @override
  String get legacyUif28657d034 => 'pojazd niedostępny';

  @override
  String get legacyUi917981e400 => 'Pojazd został zaktualizowany.';

  @override
  String get legacyUi02236966b5 => 'Pojazdy dotknięte';

  @override
  String get legacyUi776abb6631 => 'Pojazdy assigned';

  @override
  String get legacyUi433457e28d => 'Pojazdy nie mogły być ładowane.';

  @override
  String get legacyUi03128bed90 => 'weryfikacja';

  @override
  String get legacyUiaed3b8c6a7 => 'Sprawdzony';

  @override
  String get legacyUidda6ac27b9 => 'Sprawdzaj';

  @override
  String get legacyUi69bd4ef9fb => 'Wyświetl';

  @override
  String get legacyUi5b9306d29c => 'Zobacz płatności';

  @override
  String get legacyUie3c9374cd6 => 'Zobacz wszystkie trips';

  @override
  String get legacyUib1614cb4e6 => 'Zobacz / Download';

  @override
  String get legacyUi1b6cc58781 => 'Naruszenia w zakresie ciężkości';

  @override
  String get legacyUi1fe59390ac => 'widoczna';

  @override
  String get legacyUi4fc5a421da => 'Widoczne dla admin';

  @override
  String get legacyUi1448afee1d => 'Widoczne dla kierowcy';

  @override
  String get legacyUib60862f485 => 'portfel';

  @override
  String get legacyUic4fe2a7498 => 'WEB Push';

  @override
  String get legacyUi2e8a57cc5c => 'Strona internetowa';

  @override
  String get legacyUib32233ad82 => 'Strona internetowa URL';

  @override
  String get legacyUica976c5dc6 => 'Porównanie tygodniowe';

  @override
  String get legacyUidd322f2dc7 => 'Zachód';

  @override
  String get legacyUib336fc5587 => 'WhatsApp';

  @override
  String get legacyUi16ec75e229 => 'Kogo odbiorcy widzą w skrzynce odbiorczej.';

  @override
  String get legacyUi682d44be54 => 'Z urządzeniem';

  @override
  String get legacyUi0a58e1d0a2 => 'Napisz odpowiedź';

  @override
  String get legacyUi126cd2cd36 => 'Napisz odpowiedź…';

  @override
  String get legacyUib58c0082b4 => 'Wszyscy jesteście złapani.';

  @override
  String get legacyUi558865a16f => 'YouTube łączność';

  @override
  String get legacyUid3639ca4df =>
      'Twoje konto nie ma uprawnień do przeglądania tej sekcji.';

  @override
  String get legacyUice100fe123 =>
      'Twoje zmiany zostaną utracone. Tej akcji nie można odrzucić.';

  @override
  String get legacyUi9b3cbed5c4 => 'Powiększenie';

  @override
  String get legacyUi4fc05f2763 => 'Zoom w';

  @override
  String get legacyUia4ae4b24a1 => 'Zoom na zewnątrz';

  @override
  String get legacyUib6958e3c52 => 'apikey lub nazwa użytkownika';

  @override
  String get legacyUib5f203a910 => 'Cmigdy';

  @override
  String get legacyUif05135d639 => 'Ubezpieczenie, pozwolenie';

  @override
  String get legacyUid127ec8ef2 => 'jane@company.com';

  @override
  String get legacyUi216fb6179a => 'km/h, C, V';

  @override
  String get legacyUi7252f9e8d5 => 'Ostatnie 7 dni';

  @override
  String get legacyUibbdead93fb => 'Licencja, tożsamość, zezwolenie';

  @override
  String get legacyUid7cb0327fd => 'Licencja, ubezpieczenie';

  @override
  String get legacyUica62660225 => 'noreply@example.com';

  @override
  String get legacyUid043e53c7d => 'Kwiatowiec';

  @override
  String get legacyUi11c8ce1244 => 'recipient@example.com';

  @override
  String get legacyUi4b329f8934 => 'Prędkość, paliwo';

  @override
  String get legacyUi65e012062c => 'support@example.com';

  @override
  String get legacyUi0bd41b4761 => 'W tym miesiącu';

  @override
  String get legacyUie92d4d638a => 'WK / MO';

  @override
  String get legacyUia126722ec0 => 'Potrzebuje uwagi';

  @override
  String get legacyUi51eab2420d => 'Działania Dispatcher';

  @override
  String get legacyUi8bdea32153 => 'Jeszcze nie aktywna.';

  @override
  String get legacyUi05e3a866c3 =>
      'Harmonogram został zapisany, ale niektóre wycieczki nie mogły zostać wygenerowane.';

  @override
  String get legacyUi2924d70976 => 'Data tylko';

  @override
  String get legacyUi63f39eeeb7 => 'Okres ustalony';

  @override
  String get legacyUi6930391c64 => 'Czas zamknięcia';

  @override
  String get legacyUi601d153162 => 'Wiele dni';

  @override
  String get legacyUif61eadaf15 => 'W toku';

  @override
  String get legacyUia1bf92eff4 => 'Anulowane';

  @override
  String get legacyUic7dfb6f1d9 => 'Pauzę';

  @override
  String get legacyUi90303d8df2 => 'zakończone';

  @override
  String get legacyUi59f1111618 => 'Na trybie';

  @override
  String get legacyUi2b613fb829 => 'Bez przydziału';

  @override
  String get legacyUib564001a58 => 'Zagubiony';

  @override
  String get legacyUi736d1eee8e => 'pojazd nieaktywny';

  @override
  String get legacyUif4330844fd => 'Zablokowane prawo jazdy';

  @override
  String get legacyUiabf81c35d4 => 'Kierowca wymagany';

  @override
  String get legacyUi2c9c1f7914 => 'niedostępny';

  @override
  String get legacyUi8e9f1d6e54 => 'Nie rozpoczęła';

  @override
  String get legacyUi4310ed540c => 'Spóźniony';

  @override
  String get legacyUiaccac60339 => 'Kierowca wyjątkiem';

  @override
  String get legacyUi6b535fa681 => 'Brak Telemetria';

  @override
  String get legacyUi38a9e21ed9 => 'Odchylenie drogi';

  @override
  String get legacyUi1f5a1abf2f => 'kompletny';

  @override
  String get legacyUi5a436b7939 => 'Dodaj komentarz';

  @override
  String get legacyUi65c821a596 => 'Na żywo';

  @override
  String get legacyUi189cc40c22 => 'Stale';

  @override
  String get legacyUi41c8e43d9e => 'Samochody GPS';

  @override
  String get legacyUic1220e845b => 'Kierownik Floty';

  @override
  String get legacyUi601f5ff70b => 'Automatyzacja systemu';

  @override
  String get legacyUi8b57ec8c92 => 'Zadanie utworzone';

  @override
  String get legacyUi368e5b125f => 'Zlecenie uznane';

  @override
  String get legacyUid00c8926f5 => 'Start Auto Trasa';

  @override
  String get legacyUic4b75c3924 => 'Auto Trip ukończone';

  @override
  String get legacyUif98c835c4f => 'Trip Driver zakończony';

  @override
  String get legacyUi4bb573b356 => 'Auto przyjechało';

  @override
  String get legacyUi52cd528ad4 => 'Auto zakończone';

  @override
  String get legacyUicf338ebe5c => 'Zakończony kierowca';

  @override
  String get legacyUi7ef2940c95 => 'Rozpoczęła się trasa odwrotna';

  @override
  String get legacyUi55d93aed45 => 'Wyjaśnienie trasy wyłączonej';

  @override
  String get legacyUi654c568718 => 'Nie rozpoczął się telemetria';

  @override
  String get legacyUi66676d64b0 => 'Nie ma telemetrii';

  @override
  String get legacyUi2a398797b5 => 'Przyspieszony start';

  @override
  String get legacyUif7d315eb62 => 'Prędkość oczyszczania';

  @override
  String get legacyUia22d66c857 => 'Przybył';

  @override
  String get legacyUi5a000ad7bd => 'Skipped';

  @override
  String get legacyUi4028c0c8b4 => 'Nie dostępna';

  @override
  String get legacyUi5f174de1cc => 'Dowód';

  @override
  String get legacyUi4e91ee6122 => 'Konto czasowe';

  @override
  String get legacyUi4dda6a4505 => 'Całkowity trips';

  @override
  String get legacyUi523baab918 => 'nadchodzącym';

  @override
  String get legacyUicc6e7b6a29 => 'Opóźnione';

  @override
  String get legacyUie9fab1cf3a => 'W czasie zakończonych wycieczek';

  @override
  String get legacyUibbb47a7157 => 'W procentach czasu';

  @override
  String get legacyUi944b223791 => 'Odległość km';

  @override
  String get legacyUi7c9352eed6 =>
      'W tym celu zostanie wysłana krótka wiadomość za pomocą bieżącego SMTP config.';

  @override
  String get legacyUid173234df0 =>
      'ACC to skrót od Wire/ACC. Motion oznacza motion fallback.';

  @override
  String get legacyUi598ed2889b => 'Pozwolenia na dostęp';

  @override
  String get legacyUi9a6d95b0c5 => 'Aktywne konto';

  @override
  String get legacyUi8d00c06a55 =>
      'Działalność, zdarzenie pojazdu i dzienniki telemetrii';

  @override
  String get legacyUi61cc55aa04 => 'Dodaj';

  @override
  String get legacyUiee01d7c402 => 'Dodaj nowego administratora';

  @override
  String get legacyUib9b1e23f27 => 'Dodaj nowego użytkownika';

  @override
  String get legacyUif2f8674f8a => 'Dodaj nowy pojazd';

  @override
  String get legacyUi23a75918ab => 'Adopcja i wzrost';

  @override
  String get legacyUi80643ec204 => 'Zaawansowane czyszczenie';

  @override
  String get legacyUicf963e5241 => 'Zaawansowane filtry';

  @override
  String get legacyUi3aea7b29d9 =>
      'Zaawansowane funkcje raportowania nie są dostępne w publicznej demo. Zaloguj się za pomocą konta OpenVTS do uruchamiania, wyświetlania i eksportowania raportów floty.';

  @override
  String get legacyUi056677c12f => 'Ostrzeżenia o ciężkości';

  @override
  String get legacyUif89ae580e8 => 'Wszyscy aktorzy';

  @override
  String get legacyUiaeae2d71be => 'Wszystkie alerty';

  @override
  String get legacyUic0e8e58c1a => 'Wszystkie źródła';

  @override
  String get legacyUic1cbbe0c5d => 'Dozwolone odchylenia';

  @override
  String get legacyUi826499f6b1 =>
      'Roczny serwis i obsługa klienta są oddzielone.';

  @override
  String get legacyUi40e69b5db3 => 'przydzielony pojazd';

  @override
  String get legacyUi6771ade6e8 => 'Załączniki';

  @override
  String get legacyUi52b258c824 =>
      'Krótko opisz problem i załącz pliki, jeśli to konieczne.';

  @override
  String get legacyUi2f3b5c55bc => 'Browse';

  @override
  String get legacyUi00189ab9b2 => 'CSV świątynia';

  @override
  String get legacyUi19db82215d =>
      'Zmień hasło, aby zabezpieczyć dostęp do konta.';

  @override
  String get legacyUi3f657f29e6 => 'Wybierz nowe hasło';

  @override
  String get legacyUicbd1538094 =>
      'Wybierz, w jaki sposób alarmy pojazdów, zdarzenia z nadprędkością i wydarzenia geofence docierają do Ciebie.';

  @override
  String get legacyUic7cd13c042 =>
      'Wybierz strony i raporty dostępne dla tego użytkownika. Zmiany ograniczają również dostęp, który mogą przyznać podużytkownikom.';

  @override
  String get legacyUibe10f5c042 =>
      'Wybierz, co ten członek może wyświetlać, edytować i usuwać. Własne dotyczy ich rekordów; Globalne dotyczy całego konta.';

  @override
  String get legacyUi7834f4a6f4 =>
      'Wybierz miejsce, w którym są wysyłane alerty dla tej grupy powiadomień.';

  @override
  String get legacyUic23350ccde => 'Szczegóły polecenia';

  @override
  String get legacyUib2c253ba1c =>
      'Wypełnij poniższe sekcje. Wymagane pola są oznaczone gwiazdką (*).';

  @override
  String get legacyUia2b4ac96b2 =>
      'Zakończone wycieczki według daty służby. Kolejne zlecenia dostępne są w trybie trips.';

  @override
  String get legacyUib3feb31fcb => 'Konfiguruj swój raport';

  @override
  String get legacyUi878b163022 => 'Potwierdź czyszczenie';

  @override
  String get legacyUi9041d3c666 =>
      'Skontaktuj się z administratorem, aby przypisać pojazdy.';

  @override
  String get legacyUi8e2fc0ffdc =>
      'Tworzenie profilu logowania z kontrolowanym dostępem.';

  @override
  String get legacyUi93c1ed632d =>
      'Tworzenie i zarządzanie geofencjami, punktami zainteresowania i trasami.';

  @override
  String get legacyUie4781f0bde =>
      'Tworzenie i zarządzanie korytarzami operacyjnymi.';

  @override
  String get legacyUi6571e94148 =>
      'Tworzenie bezpiecznych publicznych linków do śledzenia pojazdów na żywo.';

  @override
  String get legacyUie09271eeb7 => 'Stworzyli się : ';

  @override
  String get legacyUidb0d2488de => 'Aktualne przydziały';

  @override
  String get legacyUif8ece934c7 => 'Całkowita codzienna odległość';

  @override
  String get legacyUicb47dca7e3 => 'Dzienne sumy dla wybranego zakresu';

  @override
  String get legacyUi71d6e89bcc => 'Dzienna jazda vs. nocna';

  @override
  String get legacyUi2f3c38363d => 'Usuń POI';

  @override
  String get legacyUi30c6c6352a => 'Usuń Geostrefa';

  @override
  String get legacyUic6f82fca90 => 'Usuń Trasa';

  @override
  String get legacyUie543c4fd0c =>
      'Środowisko demonstracyjne • Tylko do odczytu';

  @override
  String get legacyUi50dd7fb720 => 'Urządzenie Config';

  @override
  String get legacyUi0cf40756a6 =>
      'Ustalenie i zarządzanie granicami operacyjnymi.';

  @override
  String get legacyUi243f6cfeec => 'Kilometrowy przejazd';

  @override
  String get legacyUie30d463652 => 'Szczegóły kierowcy nie są dostępne.';

  @override
  String get legacyUi251b80c58c => 'e-mail subskrypcja';

  @override
  String get legacyUibe482973b9 => 'Możliwość SMTP';

  @override
  String get legacyUi21685f000f => 'Zakończ tę sesję na tym urządzeniu.';

  @override
  String get legacyUide4f0c9387 => 'Filtry wydarzeń';

  @override
  String get legacyUi6e74f5ccbd => 'Wydarzenia według typu';

  @override
  String get legacyUi74bbe75120 => 'Wkrótce wygasają';

  @override
  String get legacyUi8d00705083 => 'Data wygaśnięcia';

  @override
  String get legacyUi0da7bfa1a0 => 'Data wygaśnięcia (opcjonalnie)';

  @override
  String get legacyUi86baf678e1 => 'Nieudane rysy';

  @override
  String get legacyUi2b1d93a2c6 => 'Filtr Dzienniki aktywności';

  @override
  String get legacyUi9a4184cef3 =>
      'Filtruj według administratora i zakresu dat.';

  @override
  String get legacyUi96e578211a => 'Filtry';

  @override
  String get legacyUi5360d40661 => 'Flota OS';

  @override
  String get legacyUi03d25e01e5 => 'Generowanie z wyszukiwania';

  @override
  String get legacyUi4d8abbdc5d => 'Generowanie raportów';

  @override
  String get legacyUie16305f8b0 => 'Pokolenie nieudane';

  @override
  String get legacyUid81feb6ae1 => 'Zdobądź historię';

  @override
  String get legacyUi6fa6308619 =>
      'Otrzymuj powiadomienie, gdy przydzielone pojazdy odbiegają.';

  @override
  String get legacyUi4b6d6a3015 => 'Ważne';

  @override
  String get legacyUic5288872fd =>
      'Nieaktywne trasy pozostają archiwizowane, ale widoczne.';

  @override
  String get legacyUi44caf74675 => 'Inboxy';

  @override
  String get legacyUi3f33f2e865 =>
      'Włącz pełną ścieżkę, np. http://192.168.1.10:3000/api';

  @override
  String get legacyUi1919090902 => 'Ostatni login : ';

  @override
  String get legacyUi1c747b4f98 => 'Najnowsze serwery akcji';

  @override
  String get legacyUi9e1bba7129 => 'Ostatni okres';

  @override
  String get legacyUi72da77c7b7 =>
      'Koordynaty na żywo nie są dostępne dla tego pojazdu.';

  @override
  String get legacyUi3e893cdfd5 => 'Rodzaje urządzeń ładujących i dostawców…';

  @override
  String get legacyUi93fe7c05af => 'Ładowanie Dokument types…';

  @override
  String get legacyUi75e940ee30 => 'Historia ładowania';

  @override
  String get legacyUi59c3981787 => 'Ładowanie historii…';

  @override
  String get legacyUibbe4cbd55c => 'Ładowanie Profil';

  @override
  String get legacyUica88017dfa => 'Status subskrypcji…';

  @override
  String get legacyUid1ccf4c3e4 => 'Ładowanie Pojazdy…';

  @override
  String get legacyUif4e14815b1 => 'Login jako admin';

  @override
  String get legacyUi353bd1ef01 => 'Logowanie według kategorii';

  @override
  String get legacyUib2af2f11de => 'Logowanie według poziomu';

  @override
  String get legacyUi8c97e4f07d =>
      'Zarządzaj sterownikami i podużytkownikami powiązanymi z Twoją flotą.';

  @override
  String get legacyUi41948edc3a =>
      'Zarządzaj kierowcami, zadaniami, dokumentami i aktywnością.';

  @override
  String get legacyUi93b23afae0 =>
      'Zarządzaj ważnymi miejscami i punktami operacyjnymi.';

  @override
  String get legacyUi68669149c0 =>
      'Zarządzanie podużytkownikami i dostępem do pojazdów.';

  @override
  String get legacyUi9fcd87c64d => 'Zarządzaj planami cenowymi subskrypcji.';

  @override
  String get legacyUi274ef56d8e =>
      'Zarządzanie transakcjami i odnawianie subskrypcji pojazdów';

  @override
  String get legacyUiff92dafaaf =>
      'Zarządzaj użytkownikami, dostępem do logowania, kontaktami i przydzielonymi pojazdami.';

  @override
  String get legacyUib42578bf99 =>
      'Ręczne płatności aktualizują transakcje i analizy po pomyślnym przesłaniu.';

  @override
  String get legacyUi421878a774 => 'Mapa danych © Google';

  @override
  String get legacyUi2cf55e0f5b => 'Mapa Szczegóły';

  @override
  String get legacyUi9a3aa11de5 => 'Mapa typu';

  @override
  String get legacyUi09d3670056 =>
      'Maksymalnie 10 MB. Blokowane: Exe, js, html, htm';

  @override
  String get legacyUife0c6bc7dd => 'Mobilna diagnostyka push';

  @override
  String get legacyUif6f444180f =>
      'Monitorowanie czasu pracy, zależności i bezpiecznych działań serwisowych';

  @override
  String get legacyUi1a63cbf994 => 'Nowy link';

  @override
  String get legacyUia40ad15529 => 'Nowy bilet wsparcia';

  @override
  String get legacyUi9f2d2d7331 =>
      'Brak typów dokumentów użytkownika skonfigurowanych.';

  @override
  String get legacyUi9ec5ec0752 =>
      'Brak aktywnych geofenc – wszystkie geofencje wliczone.';

  @override
  String get legacyUi0a181de203 =>
      'Nie ma dostępnych administratorów. Odświeżyć i spróbować ponownie.';

  @override
  String get legacyUi43f32b9b9d => 'Brak informacji kontaktowych';

  @override
  String get legacyUie55a0728f0 => 'Nie ma geofencji do przewidzenia';

  @override
  String get legacyUi115fe0fac7 => 'Nie znaleziono grup';

  @override
  String get legacyUida501f43fd => 'Brak danych o wzroście jeszcze.';

  @override
  String get legacyUi454fe267a7 => 'Bez metadanych';

  @override
  String get legacyUi2540cc1f1a => 'Nie ma żądań odnowienia.';

  @override
  String get legacyUi7cd1d44b3c => 'Nie znaleziono rekordów.';

  @override
  String get legacyUi658e79f9dc => 'Brak znalezionych wyników';

  @override
  String get legacyUif018f94f6e =>
      'Żadne wiersze nie pasowały do wybranych filtrów raportów.';

  @override
  String get legacyUibddbb17fc4 => 'Nie wybieram = wszystkie';

  @override
  String get legacyUi9aba7bbe44 => 'Nie ma wyboru = wszystkie geofencje.';

  @override
  String get legacyUifd548f1c32 =>
      'Brak czujników skonfigurowanych dla tego pojazdu';

  @override
  String get legacyUi162d1ddec0 => 'Nie znaleziono żadnej aktywności zespołu.';

  @override
  String get legacyUi8f91f15684 => 'GPS nieważne miejsce';

  @override
  String get legacyUi74ac3b3d0d => 'Nie ma samochodu przydzielonego.';

  @override
  String get legacyUia26d9edac3 =>
      'Brak pojazdów przypisanych do Twojego konta';

  @override
  String get legacyUie4b1dbf423 => 'Nie znaleziono Pojazdy';

  @override
  String get legacyUi6eef664840 => 'Nikt';

  @override
  String get legacyUif8ae6c8bbe => 'Nie uznaje się';

  @override
  String get legacyUia92e15bc0a => 'Preferencje powiadamiania';

  @override
  String get legacyUic71ffe5d22 => 'Informacje o Cooldown';

  @override
  String get legacyUicb88cbc310 => 'Powiadomienie o wyjeździe z drogi pojazdu';

  @override
  String get legacyUi0049196b0b => 'Nudze 10 m';

  @override
  String get legacyUia49d76ddc1 => 'Jedno pojazd';

  @override
  String get legacyUi0080aaa977 => 'Open VTS';

  @override
  String get legacyUi032a6dcfd8 =>
      'Otwórz bilet wsparcia, aby przejrzeć pełną konwersację.';

  @override
  String get legacyUi50f8c47b2b => 'Otwarte na nawigację';

  @override
  String get legacyUi89202c7fd8 => 'Inny dokument';

  @override
  String get legacyUi27b4bf6d1b =>
      'Wyjściowa poczta używa tego serwera, gdy jest aktywna.';

  @override
  String get legacyUi619d7adc2c =>
      'Płatność pojawi się natychmiast na liście transakcji.';

  @override
  String get legacyUidc32a816e9 =>
      'Trwale usuwaj wiersze historyczne starsze niż okres przechowywania.';

  @override
  String get legacyUic2ff2762ca => 'Wybierz a Plik';

  @override
  String get legacyUi3585d74456 => 'Zachowaj bieżącą wygaśnięcie';

  @override
  String get legacyUia9a96ec019 => 'Pierwotny';

  @override
  String get legacyUi668c4636aa => 'Dowód dostawy';

  @override
  String get legacyUif702b26481 => 'Ranking według transakcji Count';

  @override
  String get legacyUid03c65244f => 'Przekształcenie z planu';

  @override
  String get legacyUi72d5617f3f => 'Ostatnio aktywna';

  @override
  String get legacyUi255e5788a2 => 'Odzyskaj swoje konto';

  @override
  String get legacyUi505dddc915 => 'Odświeżanie';

  @override
  String get legacyUi54dd5046d0 =>
      'Odświeżanie zastąpi bieżące nieprzechowywane edycje powiadomień za pomocą najnowszych ustawień serwera.';

  @override
  String get legacyUi199ed09ba9 => 'Raport dostępowy';

  @override
  String get legacyUibd7b4f006d => 'Raportować o problemie';

  @override
  String get legacyUi8115c55b47 => 'Raporty są ograniczone w trybie demo';

  @override
  String get legacyUi6b5890ba0b =>
      'Poproś o potwierdzenie OTP aby zweryfikować e-mail i numer WhatsApp.';

  @override
  String get legacyUif7194e6a0d => 'Wnioski';

  @override
  String get legacyUif25bbab45d => 'Prognozy dochodów';

  @override
  String get legacyUiec40affa3e => 'Trendy dochodowe';

  @override
  String get legacyUic53c3605a0 =>
      'Przegląd wniosków o odnowienie klienta. Potwierdź tylko płatności faktycznie otrzymane poza aplikacją.';

  @override
  String get legacyUiffbfe1e822 => 'Droga zatrzymuje';

  @override
  String get legacyUi50eec1a359 => 'Wynik biegu';

  @override
  String get legacyUi339225895f =>
      'Uruchamianie czyszczenia usuwa dane na stałe. Zawsze najpierw przewiduj.';

  @override
  String get legacyUifee1dff0c6 => 'Bieganie vs zatrzymany';

  @override
  String get legacyUi0fb59422f6 => 'próbki';

  @override
  String get legacyUide6472b8d3 => 'Wybierz Zakres dat';

  @override
  String get legacyUia35cfe395a => 'Wybierz grupę';

  @override
  String get legacyUi2564e1a2c5 => 'Wybierz sensor';

  @override
  String get legacyUifea7a520f3 => 'Wybierz pojazd';

  @override
  String get legacyUi70037936c0 => 'Wybierz bilet';

  @override
  String get legacyUieeaf903bb8 => 'Wybierz samochód najpierw';

  @override
  String get legacyUiad7a8a1750 =>
      'Wybierz administratora, opisz problem i w razie potrzeby dołącz pliki.';

  @override
  String get legacyUi9bb7b69035 => 'Wybierz co najmniej jeden kraj';

  @override
  String get legacyUifcfe92e583 => 'Wybierz dashboard';

  @override
  String get legacyUif9f50c1c30 =>
      'Wybierz pojazdy, zakres dat i filtry, a następnie wygeneruj, aby wyświetlić wyniki.';

  @override
  String get legacyUi0e40d8b0bf => 'Wybrane pojazdy';

  @override
  String get legacyUi43e146fb62 => 'Monitoring zdrowia serwera';

  @override
  String get legacyUi644899c565 =>
      'Kontrola wygaśnięcia usługi Live Tracking. Skontaktuj się z administratorem w celu odnowienia. Wniosek o odnowienie nie przedłuża usługi, dopóki płatność nie zostanie potwierdzona.';

  @override
  String get legacyUi5cbd584046 => 'Usługi';

  @override
  String get legacyUi758d7f7281 => 'Set Aktywny';

  @override
  String get legacyUi7c9275ee4b => 'Set Nieaktywny';

  @override
  String get legacyUiddbe3ed1a3 => 'Zestaw custom expiry';

  @override
  String get legacyUi7b53693e94 => 'Podziel się ścieżką Lewica';

  @override
  String get legacyUidc1649a16c => 'Wyloguj się';

  @override
  String get legacyUi2f32be1dc7 => 'Podpisywanie';

  @override
  String get legacyUi51070e69d1 => 'WEB Zdjęcie';

  @override
  String get legacyUi93773568cf => 'Limit prędkości';

  @override
  String get legacyUicb672694bb => 'Filtr państwowy';

  @override
  String get legacyUi511404ce3b => 'Status dystrybucji';

  @override
  String get legacyUie54e98e0cb => 'Stopniowo';

  @override
  String get legacyUie48d04b2b6 =>
      'Zatrzymanie Frontend / Backend / Listener może zablokować Cię z aplikacji. Ta strona umożliwia uruchomienie i ponowne uruchomienie tych usług, ale zatrzymanie jest wyłączone.';

  @override
  String get legacyUi16b45ef102 => 'Sukces, porażka i niepowodzenie podzielone';

  @override
  String get legacyUi12b71c3e0f => 'Podsumowanie';

  @override
  String get legacyUied9177cab1 => 'Metryka systemu';

  @override
  String get legacyUie20a879f45 =>
      'Kliknij, aby edytować powiadomienia geofence';

  @override
  String get legacyUiac8b906fca => 'pojazd docelowy';

  @override
  String get legacyUib644561145 => 'Telemetria logowania';

  @override
  String get legacyUi7840676a23 => 'Telemetria logowania';

  @override
  String get legacyUi4ee3736ca6 =>
      'Tej akcji nie można odrzucić. Kierowca i powiązane zadania zostaną usunięte.';

  @override
  String get legacyUi3575c0aec8 =>
      'Ta akcja trwale usuwa podużytkownika i odwołuje dostęp pojazdu. Tego nie można odrzucić.';

  @override
  String get legacyUi7f3d98b829 =>
      'Nie można usunąć tego linku, ponieważ brakuje jego identyfikator.';

  @override
  String get legacyUi4e81e87c37 =>
      'Pozwala to na trwałe usunięcie danych starszych niż okres przechowywania. Nie można go odrzucić.';

  @override
  String get legacyUid8b029df5c =>
      'Ten publiczny link śledzący przestanie działać natychmiast. Tej akcji nie można odrzucić.';

  @override
  String get legacyUida735ce16c =>
      'Ten raport nie jest dostępny dla Twojego konta.';

  @override
  String get legacyUidf3e8a5fdd =>
      'Bilet ten jest zamknięty lub rozwiązany. Odpowiedzi są niepełnosprawne.';

  @override
  String get legacyUif9c732c3c6 =>
      'Bilet ten jest zamknięty. Odpowiedź może ponownie otworzyć lub przenieść go do programu In Progress w oparciu o zachowanie backend.';

  @override
  String get legacyUif3a8370f38 => 'Całkowity dochód';

  @override
  String get legacyUie273941b29 => 'Łącznie według waluty';

  @override
  String get legacyUiaa7d3d7dd9 => 'Historia transakcji';

  @override
  String get legacyUib174443b0e => 'Transakcje i przychody';

  @override
  String get legacyUi9dda9aa776 => 'TRIP';

  @override
  String get legacyUic948ed8076 => 'Triple Proofs';

  @override
  String get legacyUid67a44f68d => 'Spróbuj dostosować filtry lub zakres dat.';

  @override
  String get legacyUi078f02fe7b => 'Nie można załadować dokumentów';

  @override
  String get legacyUi3b37311cd6 => 'Nie potrafię przełamać historii';

  @override
  String get legacyUicaa5bd27e5 => 'Nie można ładować logów';

  @override
  String get legacyUi92078d350e => 'Nie można załadować płatności';

  @override
  String get legacyUi5db77ece1a => 'Nie można pobrać profilu';

  @override
  String get legacyUi081863e321 => 'Nie można wypożyczyć biletów';

  @override
  String get legacyUi11f14b7638 =>
      'Aktualizacja tożsamości firmy i linków społecznościowych.';

  @override
  String get legacyUieb58c61a89 =>
      'Aktualizacja danych osobowych i adresowych. Zmiany są zapisywane tylko po potwierdzeniu.';

  @override
  String get legacyUid19cf73ae1 => 'zaktualizowano ';

  @override
  String get legacyUi9db8e8ec0b =>
      'Użyj listy pojazdów na żywo, a następnie wybierz próg zatrzymania i zakres czasu daty.';

  @override
  String get legacyUid337d1a0d6 => 'Zmienna prognoza';

  @override
  String get legacyUi63dfad55e0 => 'Informacje o pojazdach';

  @override
  String get legacyUi7f4567c8c2 => 'Pojazd na żywo status';

  @override
  String get legacyUiceedc505bd => 'Status pojazdu';

  @override
  String get legacyUi1f41948d84 => 'Wydarzenie pojazdowe';

  @override
  String get legacyUid3aee04e65 => 'Pojazdy Geofence Matrix';

  @override
  String get legacyUiefd8355920 => 'Wyświetl Wszystkie';

  @override
  String get legacyUi50ad3280e1 => 'Zobacz pojazd';

  @override
  String get legacyUi2c3c7c93f8 =>
      'Wyświetlanie płatności, kredytów, debetów i rekordów rozliczeń.';

  @override
  String get legacyUi7d9ff4f0de => 'widoczność';

  @override
  String get legacyUi79c6a6033a => 'Widoczne dla admin';

  @override
  String get legacyUied0069155f => 'Widoczne dla użytkownika';

  @override
  String get legacyUia56d85fb20 =>
      'Przeglądarki internetowe wymagają, aby serwer zezwalał na żądania pochodzenia krzyżowego (CORS). Jeśli logowanie nie powiodło się z błędem połączenia, włącz CORS na swoim serwerze.';

  @override
  String get legacyUi4dd079044f => 'Cały trip';

  @override
  String get legacyUi4515b6c7b7 => 'Twój dzień';

  @override
  String get legacyUi50f19ac0b4 =>
      'Twoje dokumenty i dokumenty udostępniane przez menedżera floty.';

  @override
  String get legacyUi4e697d55ce =>
      'Twoje transakcje z właścicielem oprogramowania.';

  @override
  String get legacyUi678830983a => '- payload truncated do wyświetlania -';

  @override
  String legacyUi1e22f79cd9(Object value1) {
    return 'Ładunek $value1';
  }

  @override
  String legacyUi57fdb35e30(Object value1) {
    return '$value1 Niewystarczająca';
  }

  @override
  String legacyUi1fd3e5084a(Object value1) {
    return '$value1 znalezionych';
  }

  @override
  String get legacyUie16f97dcfd => 'Jasna historia';

  @override
  String legacyUiabd4cd39b9(Object value1) {
    return '$value1 punktów';
  }

  @override
  String legacyUi90eaac7e8b(Object value1) {
    return '$value1 zatrzymania';
  }

  @override
  String legacyUi865d65baea(Object value1) {
    return '$value1 Prędkość';
  }

  @override
  String legacyUi7326be7e87(Object value1, Object value2) {
    return '$value1 $value2 max';
  }

  @override
  String legacyUi5fd7f54937(Object value1, Object value2) {
    return '$value1 $value2 zł';
  }

  @override
  String legacyUi5f2ee53a4c(Object value1) {
    return '$value1 Bieganie';
  }

  @override
  String legacyUi5c24a04874(Object value1) {
    return '$value1 zatrzymane';
  }

  @override
  String legacyUi2b4b82c8bb(Object value1) {
    return 'Czas trwania: $value1';
  }

  @override
  String legacyUi27a82a7136(Object value1) {
    return '$value1 Kierowca';
  }

  @override
  String legacyUi92edf7854b(Object value1) {
    return '${value1}Pojazdy';
  }

  @override
  String get legacyUi5d12bd5355 => 'Odtwórz';

  @override
  String get legacyUi4e39567064 => 'Opcja (opcjonalnie )';

  @override
  String get legacyUi932fc13e7f => 'Tytuł (opcjonalnie )';

  @override
  String legacyUi2c904359f5(Object value1) {
    return 'Plik przekracza limit $value1 MB';
  }

  @override
  String legacyUi66db457b99(Object value1) {
    return 'Format nieobsługiwany. Dozwolone: $value1';
  }

  @override
  String get legacyUia7cf7b25a7 => 'zastępuje';

  @override
  String legacyUidf1d5f2730(Object value1) {
    return 'Wyślij e-mail do $value1';
  }

  @override
  String get legacyUi044b852f30 => 'Pokaż hasło';

  @override
  String get legacyUie40123b4e7 => 'Ukryj hasło';

  @override
  String get legacyUi82f47c3d4d => 'e-mail zweryfikowany';

  @override
  String get legacyUib1a273086c => 'WhatsApp zweryfikowany';

  @override
  String legacyUi908e5c8ce5(Object value1) {
    return 'Zarejestrowany od $value1';
  }

  @override
  String get legacyUi33ce417454 => 'Ładowanie…';

  @override
  String get legacyUi71ae0ec96e => 'Nie udało się załadować - retry';

  @override
  String get legacyUi67c4d0506a => 'Nie stosuje się';

  @override
  String get legacyUia0b1fb2afb => 'Show potwierdzenie hasła';

  @override
  String get legacyUie2196c3942 => 'Ukryj potwierdzone hasło';

  @override
  String get legacyUi7c073937c6 => 'OTP wysłane na Twój e-mail';

  @override
  String get legacyUi8532209c49 => 'OTP wysłane przez WhatsApp';

  @override
  String get legacyUi0d455a4e26 => 'Sprawdź e-mail';

  @override
  String get legacyUi9cb68a6dd3 => 'Sprawdź WhatsApp';

  @override
  String legacyUi8cf58d99c1(Object value1) {
    return 'Od $value1';
  }

  @override
  String legacyUif41a1a65a6(Object value1) {
    return 'W $value1';
  }

  @override
  String legacyUia801634da8(Object value1) {
    return '$value1 usunięto.';
  }

  @override
  String legacyUi73f15343e6(Object value1) {
    return 'Podpisano w $value1.';
  }

  @override
  String get legacyUi48138f08cd => 'Deakceptuj administratora';

  @override
  String get legacyUif9494a277e => 'Aktywny administrator';

  @override
  String get legacyUi13a84a7390 => 'Administrator jest aktywny.';

  @override
  String get legacyUi8181bbb7c7 => 'Administrator jest wyłączony.';

  @override
  String get legacyUid65ded9428 => 'Dezaktywuj';

  @override
  String get legacyUi92ef08325a => 'Aktywuj';

  @override
  String get legacyUiacfd05ab80 => 'e-mail nieweryfikowany';

  @override
  String get legacyUi23c9dd8809 => 'Nie można ładować pojazdów. Wróć do Retry.';

  @override
  String legacyUib089c07088(Object value1) {
    return 'GMT $value1';
  }

  @override
  String legacyUi73585fdb6f(Object value1) {
    return 'Dodaj $value1';
  }

  @override
  String get legacyUi410bebb5ea =>
      'Nie potrafią przechowywać dokumentów. Wróć do Retry.';

  @override
  String get legacyUi7f10270c45 =>
      'Nie można ładować typów dokumentów. Wróć do Retry.';

  @override
  String get legacyUid4c2792a72 => 'ukryty';

  @override
  String get legacyUi1b7cd8a9bf => 'Dokument zaktualizowano.';

  @override
  String get legacyUi895a77b095 => 'Dokument przesłano.';

  @override
  String get legacyUief6604a13d => 'Edytuj Dokument';

  @override
  String get legacyUif6769b696e => 'Dodane kredyty';

  @override
  String get legacyUib16dd3b790 => 'Kredyty odliczane .';

  @override
  String get legacyUie890b12b34 =>
      'Żadne transakcje nie pasują do Twoich filtrów';

  @override
  String get legacyUib71113c83a =>
      'Nie znaleziono żadnych opłat za ten admin. Spróbuj wyczyścić filtry.';

  @override
  String get legacyUi472af48c6d => 'Zapisz płatność manualną, aby rozpocząć.';

  @override
  String legacyUi46f7e02bd0(Object value1) {
    return '$value1 kopie';
  }

  @override
  String legacyUi70d9eead51(Object value1) {
    return 'Temat musi mieć $value1 znaków lub mniej.';
  }

  @override
  String legacyUifee6584f1b(Object value1) {
    return 'Opis musi mieć $value1 znaki lub mniej.';
  }

  @override
  String legacyUi830e676993(Object value1) {
    return 'Możesz przesłać do $value1 plików.';
  }

  @override
  String legacyUi4e5f407ec5(Object value1) {
    return 'Usunięte pliki blokowane: $value1';
  }

  @override
  String legacyUib5d0b873d0(Object value1) {
    return 'Usunięte nieobsługiwane pliki: $value1';
  }

  @override
  String legacyUid1740cec1d(Object value1) {
    return 'Pliki powyżej 5 MB: $value1';
  }

  @override
  String legacyUie33e0ec27a(Object value1) {
    return 'Odpowiedź musi mieć $value1 znaki lub mniej.';
  }

  @override
  String legacyUid9e484645b(Object value1) {
    return 'Bilety na ten dzień już $value1.';
  }

  @override
  String legacyUiebbf66ef0e(Object value1, Object value2) {
    return 'Od: $value1$value2';
  }

  @override
  String legacyUi94cf932307(Object value1) {
    return 'Tworzone $value1';
  }

  @override
  String legacyUib5ae5701b9(Object value1) {
    return 'zaktualizowano$value1';
  }

  @override
  String legacyUi1a150ff203(Object value1) {
    return 'Zamknięte $value1';
  }

  @override
  String get legacyUiec6952e09b => 'Aktualizacja';

  @override
  String legacyUi190040d9d3(Object value1) {
    return 'Niektóre pliki mają więcej niż 5 MB i zostały usunięte$value1.';
  }

  @override
  String legacyUi2a432bdd06(Object value1) {
    return 'Lokalne: $value1';
  }

  @override
  String get legacyUi3adb8e50db => 'Utwórz członka zespołu, aby rozpocząć.';

  @override
  String legacyUiabad5c010f(Object value1) {
    return '$value1 - zezwolenia';
  }

  @override
  String get legacyUifb91e24fa5 => 'Aktualizuj';

  @override
  String get legacyUia9d4f0d3b6 => 'Nie można zaktualizować uprawnień';

  @override
  String get legacyUi918bffea2f => 'Pokaż aktualne hasło';

  @override
  String get legacyUifa0245c379 => 'Ukryj bieżące hasło';

  @override
  String get legacyUi9a569782b5 => 'Pokaż nowe hasło';

  @override
  String get legacyUiaa10918381 => 'Ukryj nowe hasło';

  @override
  String get legacyUi39b0c83afa => 'Show potwierdza nowe hasło';

  @override
  String get legacyUiea6f8ea221 => 'Skryj potwierdzenie nowego hasła';

  @override
  String legacyUie30362677c(Object value1) {
    return '$value1 wpisy';
  }

  @override
  String legacyUi060250e9ba(Object value1) {
    return '$value1 wpisy';
  }

  @override
  String get legacyUi53e337d44c => 'Zapisz plan';

  @override
  String get legacyUi4fc636d1bb => 'Plan został zaktualizowany.';

  @override
  String get legacyUidc5a367e83 => 'Plan stworzony';

  @override
  String get legacyUi2325fc9152 => 'Brak dostępnych typów pojazdów';

  @override
  String get legacyUi4e4664e8e9 => 'Wybierz Typ pojazdu';

  @override
  String get legacyUi37282b63dd => 'Ładowanie Users…';

  @override
  String get legacyUide2b4561e4 => 'Nie udało się załadować użytkowników';

  @override
  String get legacyUif1b918acaf => 'Tworzenie lub wybór użytkownika głównego';

  @override
  String get legacyUic96ec8c8a6 => 'Brak dostępnych urządzeń';

  @override
  String get legacyUieeed87c94b => 'Wybierz GPS urządzenia';

  @override
  String get legacyUie5a3dc6c41 => 'Brak dostępnych planów';

  @override
  String get legacyUi509d83b55f => 'Wybierz plan cenowy';

  @override
  String legacyUi91c69c8c0d(Object value1) {
    return 'Samochód „$value1” został stworzony.';
  }

  @override
  String get legacyUi048e2d12ad => 'Pojazd został zdezaktywowany.';

  @override
  String get legacyUib042915cc0 => 'Pojazd jest aktywowany.';

  @override
  String get legacyUi3741f56c60 => 'Tworzenie sensora';

  @override
  String get legacyUi996e719712 => 'Uszczelnij czujnik';

  @override
  String get legacyUiaa9bf6a127 => 'Usługa nie może być aktualizowana';

  @override
  String legacyUif17fe09e18(Object value1) {
    return '$value1 roczna objętość odnowiona';
  }

  @override
  String get legacyUid55d13471f => 'Roczne odnowienie nie powiodło się';

  @override
  String get legacyUi2caa5892b7 => 'Status wyborczy…';

  @override
  String get legacyUid56ae084ba => 'Edytuj Dokument';

  @override
  String get legacyUi47396c4fcf => 'Stwórz kierowcę, aby zacząć.';

  @override
  String get legacyUie4c5584c2a => 'Kierowca jest aktywowany.';

  @override
  String get legacyUi255f9b5d50 => 'Kierowca został wyłączony.';

  @override
  String legacyUi2c5ad08780(Object value1) {
    return 'Eksperyment: $value1';
  }

  @override
  String get legacyUifc3606d535 => 'Wyłącz kierowcę';

  @override
  String get legacyUic82a768102 => 'Aktywny kierowca';

  @override
  String legacyUi3c2dd46009(Object value1) {
    return '$value1 (obecnie w Polsce)';
  }

  @override
  String get legacyUi9e9d25ea74 => 'Wybierz kraj najpierw';

  @override
  String get legacyUi789073b300 => 'Wybierz najpierw państwo';

  @override
  String get legacyUie0c7a349f8 => 'Odśwież wszystkie filtry';

  @override
  String get legacyUi30a4c62f4d => 'Wybierz wszystkie filtry';

  @override
  String get legacyUi303e32bfd9 => 'Płatność potwierdzona, serwis odnowiony';

  @override
  String get legacyUiad3c7489f5 => 'Wniosek o odnowienie odwołany';

  @override
  String get legacyUi91027c0a9a => 'Wniosek nie mógł zostać zaktualizowany';

  @override
  String get legacyUi3fb82cbe4b => 'Wyszukiwanie biletów użytkowników';

  @override
  String get legacyUi3263ab8929 => 'Szukaj moich biletów';

  @override
  String get legacyUi24cae41f13 => 'Użytkownik jest aktywny.';

  @override
  String get legacyUi48d348ab09 => 'Użytkownik jest dezaktywowany.';

  @override
  String legacyUi515200de54(Object value1) {
    return 'Minimalna liczba $value1 znaków';
  }

  @override
  String get legacyUiea03fca475 => 'Wybierz najpierw kraj';

  @override
  String get legacyUi01d9797a19 => 'Brak dostępnych państw';

  @override
  String get legacyUic234150a07 => 'Wybierz Państwo';

  @override
  String get legacyUida9ca145a1 => 'Wybierz najpierw państwo';

  @override
  String get legacyUi12fb8b7d21 => 'Brak dostępnych miast';

  @override
  String get legacyUia8ab373cf7 => 'Wybierz miasto';

  @override
  String legacyUi99c1db6636(Object value1) {
    return 'Użytkownik „$value1” stworzył.';
  }

  @override
  String get legacyUi6ea66e7cf8 => 'Nie przydzielono kierowców';

  @override
  String get legacyUi6b4d2e8347 =>
      'Żaden z kierowców nie pasuje do Twoich wyszukiwań';

  @override
  String legacyUic7a9755928(Object value1) {
    return 'Licencja $value1';
  }

  @override
  String get legacyUi530530a405 => 'Brak dostępnych kierowców';

  @override
  String legacyUied9f265a0a(Object value1) {
    return 'Szukaj $value1…';
  }

  @override
  String get legacyUia269afc99c => 'Bilety nie znaleziono';

  @override
  String get legacyUifd0ab9a284 => 'Brak biletów odpowiada Twoim poszukiwaniom';

  @override
  String legacyUic93cd16b9b(Object value1) {
    return 'Ostatnie $value1';
  }

  @override
  String legacyUib68af38cf0(Object value1) {
    return 'Bilety już $value1.';
  }

  @override
  String get legacyUi9ddc709693 => 'Deaktywuj użytkownika';

  @override
  String get legacyUiaebaaf50f8 => 'Aktywny użytkownik';

  @override
  String get legacyUi8ed321fdf0 => 'Nie można zapisać pozwoleń';

  @override
  String get legacyUi51c4b07667 =>
      'Żadne pojazdy nie pasują do Twoich wyszukiwań';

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
    return 'Wypoczynek $value1';
  }

  @override
  String get legacyUif0dc6b09f8 => 'Brak dostępnych pojazdów';

  @override
  String get legacyUi39d436aaba => 'Nie wygasają';

  @override
  String get legacyUic15c47e4c9 =>
      'Wyszukiwanie IMEI, typ urządzenia, SIM numer…';

  @override
  String get legacyUibc139b1c14 => 'Wyszukiwanie SIM, IMSI, ICCID, dostawca…';

  @override
  String get legacyUiaa729739dd => 'Nie znaleziono urządzeń';

  @override
  String get legacyUi679d782d32 => 'SIM kart znalezionych';

  @override
  String get legacyUi613b9215a5 => 'Dodaj inventory, aby zacząć';

  @override
  String get legacyUi9f91b0dc33 => 'Ładowanie Urządzenie types…';

  @override
  String legacyUi9ba6bfee17(Object value1) {
    return 'Bezpieczne korzystanie z bezpiecznych ustawień. $value1';
  }

  @override
  String get legacyUi2919b3cdf5 => 'Email wciąż trwa';

  @override
  String get legacyUidfd4099c87 => 'WhatsApp wciąż trwa';

  @override
  String legacyUif0dd87cef8(Object value1) {
    return 'Przełącz do $value1 tab';
  }

  @override
  String legacyUi364cdce6f9(Object value1) {
    return '$value1 kredyty';
  }

  @override
  String get legacyUi070e328ec8 => 'Ładowanie…';

  @override
  String get legacyUie8d33553f6 => 'Zmiana Avatara';

  @override
  String legacyUi56b3825e50(Object value1) {
    return 'Zastosowanie wstępnego $value1';
  }

  @override
  String get legacyUi28e40daab7 => 'Odsyłanie…';

  @override
  String get legacyUib707b694b2 => 'Odwiedź OTP';

  @override
  String legacyUia648c7bbe2(Object value1) {
    return '$value1 Pickerska';
  }

  @override
  String get legacyUidd1242a8fc => 'Podpisany';

  @override
  String get legacyUibbf5d78203 => 'Nie podpisywany';

  @override
  String get legacyUi0e42454279 => 'Wszystkie Pojazdy';

  @override
  String get legacyUi12e7d6beac => 'Źródło nieznane';

  @override
  String get legacyUifb2269d326 => 'Brak dostępnych pojazdów operacyjnych.';

  @override
  String get legacyUi9dd705b078 => 'Brak Pojazdy available';

  @override
  String legacyUi8879fce2e7(Object value1, Object value2) {
    return '$value1 zablokowane pojazdy$value2 wykluczone.';
  }

  @override
  String legacyUif039d146e6(Object value1) {
    return '$value1 pojazdy zarejestrowane';
  }

  @override
  String get legacyUi02b460b2cf => 'Nie pasuje do pojazdów';

  @override
  String get legacyUi537da7f70e =>
      'Wszystkie pojazdy są już przypisane do tego podużytkownika.';

  @override
  String get legacyUif614a2e6b5 => 'Spróbuj innego zapytania wyszukiwania.';

  @override
  String get legacyUi28516f977e => 'Użytkownik jest deaktywowany.';

  @override
  String get legacyUi7841e93192 => 'Użytkownik jest aktywowany.';

  @override
  String get legacyUi87e328dc94 => 'Wyczyść Szukaj';

  @override
  String get legacyUi72556ffa55 => 'Widoczne dla kierowcy';

  @override
  String get legacyUi355f129929 => 'Ukryte przed kierowcą';

  @override
  String get legacyUib68e795ff9 => 'Zmiana pojazdu';

  @override
  String get legacyUi0cb329674a => 'Widoczne w dokumentach użytkownika';

  @override
  String get legacyUi7ab98ca9b9 => 'Ukryte z dokumentów użytkownika';

  @override
  String get legacyUi5f22178640 => 'Kierowca może zobaczyć ten dokument';

  @override
  String get legacyUiaf7ad5ad5c => 'Kierowca nie widzi tego dokumentu';

  @override
  String get legacyUib544cc3e95 => 'Bez pojazdów nieprzydzielonych';

  @override
  String get legacyUidf10a27148 => 'Wszystkie pojazdy już są przydzielone.';

  @override
  String get legacyUic3763af773 => 'Nie aktualizowane';

  @override
  String get legacyUia1f5a8dbd3 => 'Nie znaleziono czujników';

  @override
  String get legacyUi6a3625800c =>
      'Nie ma żadnych czujników skonfigurowanych dla tego pojazdu.';

  @override
  String get legacyUi5fdd1b0855 => 'Senzory ustawień';

  @override
  String get legacyUi2524c34a0d => 'Nowy sensor';

  @override
  String get legacyUiae7e887517 => 'Zapisywanie…';

  @override
  String get legacyUi126eda8b21 => 'W ruchu…';

  @override
  String get legacyUi7745774c38 => 'Sensor został stworzony.';

  @override
  String get legacyUi2a367dafb5 => 'Sensor jest aktualizowany.';

  @override
  String get legacyUi4abc320492 => 'Ładowanie Config';

  @override
  String get legacyUic0ae8f6ea8 => 'uratowany';

  @override
  String get legacyUif352418f58 => 'Ładowanie types…';

  @override
  String get legacyUi82385d8917 => 'Wczytywanie stref czasowych…';

  @override
  String get legacyUi22e6340f2c => 'Wybierz strefę czasową';

  @override
  String get legacyUicc4889261c => 'Reload Historia';

  @override
  String get legacyUi9e8a1c5b7b => 'Ładowanie Czujniki…';

  @override
  String legacyUic0a743750e(Object value1) {
    return 'Wybierz $value1 raporty';
  }

  @override
  String legacyUi26362a69a0(Object value1) {
    return 'Bieganie: $value1';
  }

  @override
  String legacyUicbbef93382(Object value1) {
    return 'Zatrzymany: $value1';
  }

  @override
  String legacyUic1d252d58b(Object value1) {
    return '$value1 - Prędkość';
  }

  @override
  String legacyUidf3ab0c2d9(Object value1) {
    return 'Dzień: $value1';
  }

  @override
  String legacyUi20076143b6(Object value1) {
    return 'Nocne: $value1';
  }

  @override
  String legacyUie296339b1e(Object value1, Object value2) {
    return '$value1 wycieczki$value2';
  }

  @override
  String legacyUib4c5c14ddb(Object value1) {
    return 'Max $value1 km/h zł';
  }

  @override
  String legacyUi491fa657c5(Object value1, Object value2) {
    return '$value1: $value2 km';
  }

  @override
  String legacyUia6587e8e7b(Object value1) {
    return 'Odległość po pojazdzie (top $value1)';
  }

  @override
  String legacyUi6eca89289b(Object value1) {
    return '$value1 km/h';
  }

  @override
  String legacyUib9a5d6824c(Object value1, Object value2) {
    return 'Geofence $value1 dla $value2';
  }

  @override
  String legacyUi4d24bcb058(Object value1, Object value2) {
    return 'Limit prędkości ($value1) dla $value2';
  }

  @override
  String get legacyUi56a2285c5b => 'Zapisywanie…';

  @override
  String legacyUia1f38b12bb(Object value1) {
    return '$value1 Podróże';
  }

  @override
  String legacyUic3b516d33c(Object value1) {
    return '$value1 geofizy';
  }

  @override
  String get legacyUi010f99630a => 'Edit Track Link dołączony';

  @override
  String get legacyUibb53b1c483 => 'Nowy link do ścieżki';

  @override
  String legacyUi9287b718c6(Object value1) {
    return '$value1 wybranych';
  }

  @override
  String get legacyUib948ff19e4 => 'Odblokuj Plac';

  @override
  String get legacyUi85a3ef0c3f => 'Zamknij Plac';

  @override
  String get legacyUi9dd7a6b201 => 'Tworzenie geofence';

  @override
  String get legacyUidccb573a71 => 'Draw Route';

  @override
  String legacyUi4c91961249(Object value1) {
    return 'Wyświetl $value1 rysy';
  }

  @override
  String legacyUi0ff9c73519(Object value1) {
    return '$value1 Właściwe';
  }

  @override
  String legacyUifa7ec0ed62(Object value1) {
    return '$value1 Niepełnosprawny';
  }

  @override
  String legacyUi1483db1240(Object value1) {
    return '$value1 ok';
  }

  @override
  String legacyUi2c661fac7f(Object value1) {
    return '${value1}Niepowodzenie';
  }

  @override
  String get legacyUi7e613c0b85 => 'Miejsce POI';

  @override
  String get legacyUi4405592a72 => 'Ruch POI';

  @override
  String get legacyUi91fbb41bfb => 'Użyj tej lokalizacji';

  @override
  String get legacyUif05f282071 => 'Mapa zlokalizowana na POI miejscu';

  @override
  String get legacyUie8f485c68a => 'Spróbuj dostosować filtry lub zakres dat.';

  @override
  String get legacyUia0c0bb9e85 => 'Brak transakcji dostępnych w tym okresie.';

  @override
  String legacyUid7d6dade2a(Object value1) {
    return 'Sukces: $value1';
  }

  @override
  String legacyUi3a0d457cee(Object value1) {
    return 'Oczekujące: $value1';
  }

  @override
  String legacyUi07d104432b(Object value1) {
    return 'Niepowodzenie: $value1';
  }

  @override
  String get legacyUi3fb75e3bfe => 'Resetuj hasło';

  @override
  String get legacyUif99d98e85f => 'Nie pamiętasz hasła';

  @override
  String get legacyUi0d2afda86b => 'Demo Workspace otwarte';

  @override
  String get legacyUif06ccf010d => 'Login udany';

  @override
  String get legacyUifc45091249 => 'Przełącz do trybu light';

  @override
  String get legacyUic29220f958 => 'Przełącz do ciemnego trybu';

  @override
  String get legacyUi257616b8e4 => 'Nieprzeczytane powiadomienia';

  @override
  String get legacyUid2609b6af1 => 'Brak jeszcze Powiadomienia.';

  @override
  String get legacyUi04d956a670 =>
      'Wszystko jest oznaczone jako przeczytane. Nowe alerty pojawią się tutaj, gdy przybędą.';

  @override
  String get legacyUi7fe220bd95 =>
      'Ostrzeżenia pojazdów, zdarzenia systemowe i aktualizacje operacyjne będą tutaj wyświetlane.';

  @override
  String get legacyUib2f3a86e84 => 'Wszystkie czytania';

  @override
  String get legacyUicbf6939e9e => 'Marki…';

  @override
  String get legacyUi8958e22c23 => 'Mark czyta wszystko';

  @override
  String legacyUicb9ae54e8a(Object value1, Object value2) {
    return 'Pokazuje $value1 z $value2';
  }

  @override
  String legacyUie5b28b8ae4(Object value1, Object value2) {
    return 'Strona $value1 z $value2';
  }

  @override
  String get legacyUic1d317a815 => 'Nie ma biletu na pojedyncze';

  @override
  String get legacyUiae9e814889 => 'Bez biletów';

  @override
  String get legacyUicc80739f43 =>
      'Spróbuj innego wyszukiwania lub filtra stanu.';

  @override
  String get legacyUib1ac2d29f2 => 'Zrób bilet i zespół będzie śledzić tutaj.';

  @override
  String legacyUia6864fdac8(Object value1) {
    return '$value1 Ręce';
  }

  @override
  String get legacyUi8f26c6520d => 'Wczytywanie';

  @override
  String legacyUie7a93c340a(Object value1) {
    return '$value1 wydarzenia';
  }

  @override
  String get legacyUia4ab77ad86 => 'OpenVTS wydarzenia';

  @override
  String get legacyUif55aae5a86 => 'IMEI Niewystarczająca';

  @override
  String get legacyUib8eb4a7ee3 => 'Ładowanie poleceń…';

  @override
  String get legacyUif7933da683 => 'Brak zgodnych poleceń';

  @override
  String get legacyUi4be4430e57 => 'Wybierz polecenie';

  @override
  String legacyUi70ac5dd63e(Object value1) {
    return 'Czas trwania ($value1)';
  }

  @override
  String legacyUi24d8fbef9d(Object value1, Object value2) {
    return '$value1 ${value2}x';
  }

  @override
  String legacyUibde2a7e880(Object value1, Object value2, Object value3) {
    return 'Strona $value1 z $value2 · $value3 wycieczek';
  }

  @override
  String legacyUi08343b3fe7(Object value1) {
    return '$value1 pozostałe';
  }

  @override
  String legacyUi843b148bbc(Object value1) {
    return 'Wiek $value1';
  }

  @override
  String legacyUi46d11990c5(Object value1) {
    return 'Aktualizacja $value1';
  }

  @override
  String legacyUiecd87f34a4(Object value1) {
    return 'Czyżby $value1?';
  }

  @override
  String legacyUi666b616488(Object value1) {
    return 'Wypoczynek $value1';
  }

  @override
  String get legacyUic7ac551ef0 => 'Usuwanie…';

  @override
  String legacyUi27015ac78b(Object value1, Object value2) {
    return '$value1 nieprzeczytanych · Ostatnie $value2 powiadomień';
  }

  @override
  String legacyUi46b0a7d4ca(Object value1, Object value2) {
    return '$value1 / $value2 zatrzymania zakończone';
  }

  @override
  String get legacyUidc7f2c3785 => 'Data niedostępna';

  @override
  String get legacyUib11b062b52 => 'Upload trip proof - dowód na podróż';

  @override
  String get legacyUi8f1a9ca44a => 'PDF, JPG, PNG lub WebP · Do 5 MB';

  @override
  String get legacyUi91df716a6b =>
      'PDF, JPG, PNG, WebP, DOC lub DOCX · Do 5 MB';

  @override
  String get legacyUid921a79afa => 'Ładowanie…';

  @override
  String legacyUiba9b85b92a(Object value1) {
    return 'Ostatnia aktualizacja $value1';
  }

  @override
  String legacyUib9f8dfe265(Object value1) {
    return 'Odległość dzisiaj: $value1';
  }

  @override
  String legacyUif0ea529a1a(Object value1) {
    return '$value1 dni';
  }

  @override
  String legacyUi387c4ee271(Object value1, Object value2) {
    return '$value1 · $value2 dni';
  }

  @override
  String get legacyUideba3e1d0f => 'Dry-run podsumowanie';

  @override
  String get legacyUia7d0c36803 => 'Ostatnie sprzątanie';

  @override
  String legacyUia24243eb0c(Object value1) {
    return 'Płytki ($value1)';
  }

  @override
  String get legacyUic74a3012a0 => 'Sprawdzanie statusu…';

  @override
  String get legacyUie991a76914 => 'Status nieznany';

  @override
  String get legacyUia722bd6476 =>
      'Rozwój platformy w użytkownikach, pojazdach i licencjach.';

  @override
  String legacyUi852c487a99(Object value1) {
    return 'Licencja Peak $value1';
  }

  @override
  String legacyUic44efcae53(Object value1) {
    return 'Czy usunąć $value1 z platformy? Tej akcji nie można odrzucić.';
  }

  @override
  String legacyUicac4f1ac56(Object value1) {
    return '$value1 admin';
  }

  @override
  String legacyUi68401f3c9e(Object value1, Object value2) {
    return 'Avg $value1 $value2 na transakcję';
  }

  @override
  String get legacyUi526698fef7 => 'Nie można odświeżyć pojazdów.';

  @override
  String legacyUie9b7179dd3(Object value1) {
    return 'Wpisy ($value1)';
  }

  @override
  String get legacyUiefd8314874 => 'Nie można odświeżyć dokumentów.';

  @override
  String get legacyUie214b8a299 => 'Dokument';

  @override
  String legacyUidb4675bc22(Object value1) {
    return 'Równowaga $value1';
  }

  @override
  String legacyUi16be827cb6(Object value1) {
    return 'Pojazd$value1';
  }

  @override
  String get legacyUibd5caf1601 =>
      'Śledzenie jest blokowane przez limit licencji oprogramowania.';

  @override
  String get legacyUid8663517be => 'Ostatnia kontrola –';

  @override
  String get legacyUi1be0035c25 => 'własnego';

  @override
  String get legacyUi5f1184f7df => 'globalnego';

  @override
  String get legacyUif5f940cfe2 => 'Uszczędź pozwolenia';

  @override
  String legacyUi8a9135d5ad(Object value1) {
    return '$value1% zebranych';
  }

  @override
  String legacyUi3b0c54fa00(Object value1) {
    return 'Projekty $value1';
  }

  @override
  String legacyUi16ff2e7fa9(Object value1) {
    return 'Działka $value1';
  }

  @override
  String legacyUi4956298616(Object value1, Object value2) {
    return '$value1 Wózki $value2';
  }

  @override
  String legacyUi120d777276(Object value1) {
    return 'Płatność $value1';
  }

  @override
  String legacyUi617d0ebe3d(Object value1, Object value2) {
    return '$value1 z $value2 projektów';
  }

  @override
  String get legacyUi25422daedb => 'Nieznany pojazd';

  @override
  String legacyUicbbe928bb9(Object value1) {
    return 'Roczne odbiory: $value1';
  }

  @override
  String legacyUiec60ebb81f(Object value1) {
    return 'Obsługa klienta: $value1';
  }

  @override
  String legacyUiced28bc228(Object value1) {
    return 'Kredyty rachunkowe: $value1';
  }

  @override
  String get legacyUic1a90693df => 'Śledzenie aktywne';

  @override
  String legacyUi4bdc33e519(Object value1, Object value2) {
    return '$value1 · $value2 dni';
  }

  @override
  String get legacyUi889f282a7d => 'Wybierz datę i godzinę';

  @override
  String get legacyUi83cbbbc297 => 'Zapisz zmiany w serwisie';

  @override
  String get legacyUi69feaaf8cd => 'Wszystkie daty';

  @override
  String get legacyUi0c6c4102d4 => 'Opcjonalnie';

  @override
  String legacyUic57882f9c9(Object value1) {
    return 'Stan: $value1';
  }

  @override
  String legacyUiae3c1f8817(Object value1) {
    return 'Czy można wysłać tę polecenie do $value1?';
  }

  @override
  String legacyUic51f739b4e(Object value1) {
    return 'Użytkownicy przydzieleni ($value1)';
  }

  @override
  String get legacyUibc7819b34f => 'Nieznany';

  @override
  String legacyUi46aece3259(Object value1) {
    return '$value1 Wyjmij z tego pojazdu?';
  }

  @override
  String legacyUi3d2bb84b75(Object value1, Object value2) {
    return 'Wartość na żywo: $value1 $value2';
  }

  @override
  String legacyUieb3a3daafa(Object value1) {
    return 'Kod: $value1';
  }

  @override
  String legacyUi93aa5178d6(Object value1) {
    return 'Typ dokumentu: $value1';
  }

  @override
  String legacyUi0e12da1c5e(Object value1) {
    return 'Archiwum: $value1';
  }

  @override
  String legacyUi3ce1585208(Object value1) {
    return 'Wypoczynek: $value1';
  }

  @override
  String legacyUiaeafae8a12(Object value1) {
    return 'Widoczność: $value1';
  }

  @override
  String legacyUi39d7217391(Object value1) {
    return 'Tagi: $value1';
  }

  @override
  String legacyUi4439ddf5a2(Object value1) {
    return 'Utworzone: $value1';
  }

  @override
  String legacyUid5c6adaee3(Object value1) {
    return '$value1 Czy można usunąć ten sterownik?';
  }

  @override
  String get legacyUieb7eb7a819 => 'Wybierz Plik';

  @override
  String get legacyUi8f8dd8dbd3 => 'Ukryte przez admin';

  @override
  String get legacyUi65d06317e9 => 'Użytkownicy mogą zobaczyć ten dokument';

  @override
  String get legacyUic0e9577a75 => 'Tylko właściciel może zobaczyć';

  @override
  String legacyUi864cf8bc08(Object value1) {
    return 'Właściwości: $value1';
  }

  @override
  String legacyUi90d40c4249(Object value1) {
    return 'Różańca: $value1';
  }

  @override
  String get legacyUia4d06ed284 => 'Wydarzenie pojazdowe';

  @override
  String legacyUifba61e1a50(Object value1, Object value2, Object value3,
      Object value4, Object value5, Object value6) {
    return '$value1 • $value2 • wysłano $value3 • dostarczono $value4 • retry $value5$value6';
  }

  @override
  String legacyUi9c07a085f8(Object value1, Object value2) {
    return '$value1 z $value2 transakcji';
  }

  @override
  String legacyUi26b3b5dfb3(Object value1) {
    return '$value1 Odzyskanie';
  }

  @override
  String legacyUi05563fda41(Object value1, Object value2, Object value3) {
    return 'Plan: $value1 • $value2 $value3';
  }

  @override
  String legacyUi26400a7353(Object value1, Object value2) {
    return '$value1 pojazdy$value2 wybranych';
  }

  @override
  String legacyUi8f4ab245d3(Object value1, Object value2) {
    return 'Samochód: $value1 $value2';
  }

  @override
  String get legacyUi493de0b548 => 'Cytat wygasł';

  @override
  String legacyUi78218dbd5f(Object value1, Object value2, Object value3) {
    return '$value1 · $value2 · $value3 dni';
  }

  @override
  String legacyUi13e7357d18(Object value1) {
    return 'Znaleziono $value1';
  }

  @override
  String get legacyUi7e72a446c4 => 'Ukryj filtry płatności';

  @override
  String get legacyUi8f642c1d28 => 'Pokaż filtry płatności';

  @override
  String legacyUi184c3f0cbb(Object value1) {
    return 'Identyfikator transakcji: $value1';
  }

  @override
  String legacyUi281961b9ee(Object value1) {
    return 'Ilość: $value1';
  }

  @override
  String legacyUib40416c0af(Object value1) {
    return 'Rodzaj płatności: $value1';
  }

  @override
  String legacyUia0d65517a6(Object value1) {
    return 'Sposób płatności: $value1';
  }

  @override
  String legacyUic2d62e9f71(Object value1) {
    return 'Referencje: $value1';
  }

  @override
  String legacyUib0f627962a(Object value1) {
    return 'Dostawca: $value1';
  }

  @override
  String legacyUie802a1b0a0(Object value1) {
    return 'Dostawca Ref: $value1';
  }

  @override
  String legacyUi2751887374(Object value1) {
    return 'Od: $value1';
  }

  @override
  String legacyUi250106ee83(Object value1) {
    return 'Do: $value1';
  }

  @override
  String legacyUi5ff8e9357b(Object value1) {
    return 'Zarejestrowane przez: $value1';
  }

  @override
  String legacyUi7565bbdff9(Object value1) {
    return 'Pojazd$value1';
  }

  @override
  String legacyUi2b542f8050(Object value1) {
    return 'IMEI: $value1';
  }

  @override
  String legacyUi76e24a00cf(Object value1) {
    return 'Planowanie: $value1';
  }

  @override
  String legacyUi972db7d65e(Object value1) {
    return 'Kod błędu: $value1';
  }

  @override
  String legacyUif147c11396(Object value1) {
    return 'Nieudane wiadomości: $value1';
  }

  @override
  String get legacyUic3146cdbec =>
      'Utwórz bilet, aby rozpocząć rozmowę wsparcia.';

  @override
  String legacyUi2cbdc50885(Object value1) {
    return 'Usunąć $value1 z tego konta administratora?';
  }

  @override
  String legacyUi073ab8a05c(Object value1, Object value2) {
    return '$value1 przydzielone - $value2 dostępnych';
  }

  @override
  String legacyUidcc59f9fcf(Object value1) {
    return 'Wybór $value1';
  }

  @override
  String get legacyUi7a19b6deae => 'Brak opcji dostępnych';

  @override
  String get legacyUif28cfb8eb0 => '1 bilety';

  @override
  String legacyUidf08f563b7(Object value1) {
    return 'Opcjonalne pliki, do $value1';
  }

  @override
  String get legacyUi5f2b4010d1 => '1 Płatność';

  @override
  String get legacyUi876081608a => 'Odnowienie – 1 pojazd';

  @override
  String legacyUia034f3f5e5(Object value1) {
    return 'Szacunkowe $value1';
  }

  @override
  String legacyUic07d143675(Object value1) {
    return 'Samochody odnawialne ($value1)';
  }

  @override
  String legacyUiff384c8aa4(Object value1) {
    return 'Usuń $value1 z tego użytkownika?';
  }

  @override
  String legacyUicb6d241451(Object value1, Object value2) {
    return '$value1 pliki - $value2 typów użytkowników';
  }

  @override
  String get legacyUif63f04564a => 'Ładowanie typów użytkowników';

  @override
  String get legacyUi74b1d89d85 => 'Wybierz plik';

  @override
  String get legacyUi62783d600b => 'Wyświetlane w dokumentach użytkownika';

  @override
  String get legacyUi38fc177e28 => 'Ukryte od użytkownika';

  @override
  String legacyUibce346e856(Object value1, Object value2) {
    return '$value1 użytkowników$value2';
  }

  @override
  String get legacyUi674b652fca => 'Zmiana daty';

  @override
  String get legacyUi08d0e4f72a => 'Ładowanie transactions…';

  @override
  String get legacyUib3a56d64d2 =>
      'Żadne transakcje nie pasują do tych filtrów.';

  @override
  String get legacyUi049ac820da => 'Pracując…';

  @override
  String legacyUie783127bc1(Object value1) {
    return 'Włączenie $value1';
  }

  @override
  String legacyUieb587f7802(Object value1) {
    return 'Profil zaktualizowany $value1';
  }

  @override
  String get legacyUi1dfc507715 =>
      'Referencje krajowe i prefiksu mobilnego nie są dostępne. Możesz edytować ręcznie.';

  @override
  String get legacyUia7c1498ab2 =>
      'Jesteś subskrybowany do powiadomień e-mail profilu.';

  @override
  String get legacyUi77653a7db4 =>
      'Zarejestruj się, aby otrzymywać aktualizacje profilu i konta e-mail.';

  @override
  String get legacyUid3b8add13e => 'Opcje niedostępne';

  @override
  String legacyUi08b544b680(Object value1) {
    return 'Kierowca $value1';
  }

  @override
  String legacyUi6c783ae69f(Object value1) {
    return 'Wyświetlanie 10 z $value1 najnowszych alertów';
  }

  @override
  String get legacyUi45ef37a941 => 'Nie przekazano żadnych wiadomości.';

  @override
  String get legacyUia2ae39a298 => 'Kanał nieznany';

  @override
  String get legacyUiceafde86d6 => 'Wysyłanie';

  @override
  String get legacyUi46cefb25e2 => 'Wyślij polecenie';

  @override
  String legacyUib3d1704245(Object value1) {
    return 'Okno dzienne: $value1';
  }

  @override
  String legacyUi735f148a9a(Object value1) {
    return 'Rodzaj: $value1';
  }

  @override
  String legacyUi828a91effc(Object value1, Object value2, Object value3) {
    return '$value1 z $value2 pojazdów • $value3 wybranych';
  }

  @override
  String legacyUia0ebdc2307(Object value1, Object value2, Object value3) {
    return '$value1 widoczne • $value2/$value3 załadowany';
  }

  @override
  String legacyUi1d483a1343(Object value1) {
    return 'Usuń $value1 z tego sub użytkownika?';
  }

  @override
  String legacyUi02b84d460d(Object value1) {
    return '$value1 dostępnych do pobrania';
  }

  @override
  String get legacyUi65ad788d45 => 'Płatność niedostępna';

  @override
  String get legacyUi7bb4f2808b =>
      'Użytkownik może uzyskać dostęp do przydzielonych pojazdów';

  @override
  String get legacyUi26b21a0d91 => 'Użytkownik jest niepełnosprawny';

  @override
  String legacyUibceb1630f0(Object value1, Object value2) {
    return '$value1 pliki - $value2 typów dokumentów';
  }

  @override
  String get legacyUi107b9056eb => 'Typowe typy kierowców';

  @override
  String legacyUifd7e37cf51(Object value1, Object value2) {
    return '$value1 z $value2 kierowców';
  }

  @override
  String legacyUi14b274c7ae(Object value1, Object value2) {
    return '$value1 z $value2 pojazdów';
  }

  @override
  String legacyUi79a100acf7(Object value1) {
    return 'Wycofać $value1 ?';
  }

  @override
  String legacyUi26875fe2e3(Object value1, Object value2) {
    return '$value1 pliki - $value2 typów pojazdów';
  }

  @override
  String legacyUi7970bd3e0b(Object value1) {
    return '$value1 nie można było wypełnić.';
  }

  @override
  String get legacyUi5eaf2646c3 => 'Typ pojazdu ładowania';

  @override
  String get legacyUi6ca60537ae => 'Wyświetlane w dokumentach pojazdu';

  @override
  String get legacyUi4e3d045a97 => 'Ukryte przed użytkownikami';

  @override
  String get legacyUid3ce77345e => 'Historia czujników';

  @override
  String legacyUi5aba89cd2f(Object value1) {
    return '$value1 punkty numeryczne';
  }

  @override
  String get legacyUie86a33f16a => 'Wszystkie geofizy';

  @override
  String legacyUi5321a316d0(Object value1) {
    return 'Źródło: $value1';
  }

  @override
  String legacyUifabeb88d9c(Object value1) {
    return '$value1 Wybrane';
  }

  @override
  String legacyUi343ceded71(Object value1) {
    return 'Wydarzenia przez Geofence (top $value1)';
  }

  @override
  String legacyUide36170209(Object value1) {
    return 'Rodzaje ostrzeżeń (top $value1)';
  }

  @override
  String legacyUi019e5212ef(Object value1, Object value2) {
    return '$value1 km/h (granica $value2)';
  }

  @override
  String legacyUicaae0add4a(Object value1, Object value2) {
    return '$value1 aktywne dni$value2';
  }

  @override
  String legacyUi7911e1ad0c(Object value1, Object value2) {
    return '$value1 Wyniki $value2';
  }

  @override
  String legacyUi15b175bbc9(Object value1) {
    return 'Wprowadzone w $value1';
  }

  @override
  String legacyUi92a50db48d(Object value1) {
    return '$value1 Raporty eksportowe';
  }

  @override
  String legacyUida6472ea1a(Object value1) {
    return 'W sumie $value1 pojazdy będą włączone.';
  }

  @override
  String get legacyUib0c379b2f8 => 'Wybierz grupę pojazdów';

  @override
  String get legacyUi23d6943e8b => 'Wybór pojazdów';

  @override
  String legacyUi47b7508acb(Object value1) {
    return 'Własne ($value1)';
  }

  @override
  String legacyUid495bed9d8(Object value1) {
    return 'Wybierz wszystkie widoczne ($value1)';
  }

  @override
  String legacyUi096909f019(Object value1, Object value2) {
    return '$value1 samochody$value2';
  }

  @override
  String legacyUie003b8a491(Object value1) {
    return 'Max $value1 dni dla tego typu raportu';
  }

  @override
  String legacyUif386fe6e70(Object value1) {
    return 'Wyjaśnienie ($value1)';
  }

  @override
  String get legacyUi706049c6a9 => 'Wybierz sensor';

  @override
  String legacyUi2841c7f501(Object value1) {
    return 'Nie znaleziono żadnych informacji o \"$value1\"';
  }

  @override
  String legacyUi8002c1aa36(Object value1) {
    return 'Czas użycia $value1.';
  }

  @override
  String legacyUieaa190f343(Object value1) {
    return '$value1 Umożliwienie';
  }

  @override
  String legacyUidc179fe07f(Object value1) {
    return 'Prędkość musi wynosić co najmniej 1 $value1';
  }

  @override
  String legacyUi11003e8471(Object value1) {
    return '$value1 kanały dostaw';
  }

  @override
  String legacyUidc7454d672(Object value1) {
    return 'Ostatnie ocalenie $value1';
  }

  @override
  String get legacyUi7968beb979 => 'Kodeks -';

  @override
  String legacyUi0528ad37c9(Object value1, Object value2) {
    return '$value1 z $value2 linków';
  }

  @override
  String get legacyUiac2a036e38 => 'Jeszcze bez aktywności';

  @override
  String legacyUi3a4361ec75(Object value1) {
    return '„$value1” zostanie trwale usunięty.';
  }

  @override
  String get legacyUi50a9e13fce => 'Nieznana geofenzja';

  @override
  String legacyUi760cb5d683(Object value1, Object value2) {
    return '$value1 punktów$value2';
  }

  @override
  String legacyUifa6e784713(Object value1) {
    return 'Usuń #$value1';
  }

  @override
  String legacyUi27a25269f5(Object value1) {
    return 'Długość podłoża ($value1 m)';
  }

  @override
  String get legacyUi39706b5a17 => 'Geometria jeszcze nie';

  @override
  String get legacyUi1bf6cb6c45 => 'Geometria gotowa';

  @override
  String get legacyUi5d437ca98b => 'Wydarzenia wywołają tę geofencję.';

  @override
  String get legacyUi6d8b4724c6 => 'Geofence jest wstrzymane.';

  @override
  String get legacyUi7e9f5c3026 => 'Zaznacz na mapie co najmniej 2 punkty.';

  @override
  String get legacyUi28134edb87 => 'Edit na mapie';

  @override
  String get legacyUi0f873fbc31 => 'Zrób to na mapie';

  @override
  String legacyUi48f6c8c8ac(Object value1) {
    return '${value1}m wiek';
  }

  @override
  String legacyUicde59da67c(Object value1) {
    return '${value1}minutowy';
  }

  @override
  String get legacyUi4bd1e22ea7 => 'Nieznana trasa';

  @override
  String legacyUi198f442dfb(Object value1) {
    return 'Wersja $value1';
  }

  @override
  String legacyUibae08b3767(Object value1, Object value2) {
    return 'Rada $value1: $value2';
  }

  @override
  String get legacyUi93039e609d => 'Nie ustaw';

  @override
  String get legacyUid33a96e366 => 'Pick na mapie';

  @override
  String get legacyUiecd575d434 =>
      'Widoczne na mapie żywej i alerty o pobliżu.';

  @override
  String get legacyUi92a172ce15 =>
      'Ukryte przed ostrzeżeniami; pozostaje na liście.';

  @override
  String get legacyUi8019307fe5 => 'Nieznane POI';

  @override
  String get legacyUid14e0c02a9 => 'Dostępne śledzenie na żywo';

  @override
  String legacyUic814ea2b6e(Object value1) {
    return 'Start Usługi: $value1';
  }

  @override
  String legacyUic926abedfd(Object value1) {
    return 'Usługi dla klientów wygasły: $value1';
  }

  @override
  String legacyUiae0052da76(Object value1) {
    return 'Usługi dostawcze wygasły: $value1';
  }

  @override
  String legacyUi633ec01c21(Object value1, Object value2) {
    return '$value1 • $value2 dni';
  }

  @override
  String get legacyUicf765512cc => 'Wysyłanie…';

  @override
  String get legacyUi50756f98a3 => 'Wniosek o odnowienie';

  @override
  String legacyUid52adacef9(Object value1) {
    return 'Zapytanie #$value1';
  }

  @override
  String get legacyUicfeb791a76 => 'Wygaśnięte żądanie';

  @override
  String legacyUif0d8958371(Object value1, Object value2, Object value3,
      Object value4, Object value5) {
    return '$value1\n$value2 • $value3 dni\n$value4 $value5\n\nAdministrator musi potwierdzić płatność przed wydłużeniem usługi.';
  }

  @override
  String get legacyUifdb17036d5 => 'OpenVTS użytkowników';

  @override
  String legacyUif7e83b3f19(Object value1) {
    return 'Przywróć do domyślnego ($value1)';
  }

  @override
  String legacyUi54e519da7f(Object value1) {
    return 'Błąd: $value1';
  }

  @override
  String get legacyUi7eb29d3565 => 'Data & Czas';

  @override
  String get legacyUib1deb07e61 => 'Otwarta geofensywa';

  @override
  String get legacyUi1dce4bf43b => 'Otwarcie POI';

  @override
  String get legacyUi4a0d050737 => 'Otwarta droga';

  @override
  String get legacyUib6bd42e4e7 => 'W toku';

  @override
  String get legacyUi91edf8aff9 => 'W trakcie podróży';

  @override
  String get legacyUi20c7c5522f => 'Gotowy';

  @override
  String get legacyUi0a2b58e839 => 'Bez przydziału';

  @override
  String get legacyUi6cf3d41f08 => 'Wszystkie trips';

  @override
  String get legacyUif7a616a336 => 'Blokowany dostęp';

  @override
  String get legacyUiac7b5dd3a8 => 'Odbiorca niedostępny';

  @override
  String get legacyUi936d2e8552 => 'pojazd problem';

  @override
  String get legacyUi51cea59031 => 'Problem drogi';

  @override
  String get legacyUia972b55b1a => 'Opisz problem do wysyłki.';

  @override
  String get legacyUie0cdc02f99 => '12 godzin';

  @override
  String get legacyUif910251f7c => '24 godziny';

  @override
  String get legacyUi34ce147724 => 'Lewica w prawo';

  @override
  String get legacyUida502a644e => 'Prawo do Lewica';

  @override
  String get legacyUiec45717e13 => 'Kontakt z dyrektorem na szczegóły.';

  @override
  String get legacyUi8a783eb3d6 => 'Zlecenie zostało uznane.';

  @override
  String get legacyUi00e1e19595 => 'Rozpoczęcie trasy';

  @override
  String get legacyUi0015b1903d =>
      'Podróże zazwyczaj rozpoczynają się od telemetrii pojazdu. Używaj tego podręcznego zwrotu tylko na początku podróży.';

  @override
  String get legacyUib20bd98ae2 => 'Dodaj komentarz';

  @override
  String get legacyUi42477e82cf => 'Nie można otworzyć nawigacji.';

  @override
  String get legacyUiea0bd6ff3d => 'Pełny stop';

  @override
  String get legacyUi3d93beaa39 => 'Wybierz niepusty plik do 5 MB.';

  @override
  String get legacyUid2085cce0d => 'Wybierz plik do przesłania.';

  @override
  String get legacyUid0193e6956 => 'Wybierz typ dokumentu.';

  @override
  String get legacyUif378218081 => 'Wpisz co najmniej 2 znaki.';

  @override
  String get legacyUi63f72dce85 => 'Wybierz plik';

  @override
  String get legacyUi1255774559 => 'Dziś zadania';

  @override
  String get legacyUi3528465759 => 'Zakończone trips';

  @override
  String get legacyUi28793a4155 => 'Zakończone zatrzymania';

  @override
  String get legacyUi1683af6ce8 => 'W oczekiwaniu na zatrzymanie';

  @override
  String mobilePluralTrips(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count przejazdów',
      few: '$count przejazdy',
      one: '$count przejazd',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralBlockedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pominięto $count zablokowanych pojazdów.',
      few: 'Pominięto $count zablokowane pojazdy.',
      one: 'Pominięto $count zablokowany pojazd.',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralSelectedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wybrano $count pojazdów',
      few: 'Wybrano $count pojazdy',
      one: 'Wybrano $count pojazd',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralUsers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count użytkowników',
      few: '$count użytkowników',
      one: '$count użytkownik',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralActiveDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktywnych dni',
      few: '$count aktywne dni',
      one: '$count aktywny dzień',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralResults(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wyników',
      few: '$count wyniki',
      one: '$count wynik',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pojazdów',
      few: '$count pojazdy',
      one: '$count pojazd',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punktów',
      few: '$count punkty',
      one: '$count punkt',
    );
    return '$_temp0';
  }

  @override
  String get relativeJustNow => 'Tylko teraz';

  @override
  String relativeMinutesAgo(int count) {
    return '${count}m temu';
  }

  @override
  String relativeHoursAgo(int count) {
    return '$count godzin temu';
  }

  @override
  String relativeDaysAgo(int count) {
    return '${count}d  poprzednie';
  }

  @override
  String get relativeYesterday => 'Wczoraj';

  @override
  String savingChangesForTab(String tab) {
    return '$tab Zmiany w systemie…';
  }

  @override
  String unsavedChangesForTab(String tab) {
    return 'Nie zapisałeś $tab zmian.';
  }

  @override
  String get saving => 'Zapisywanie…';

  @override
  String validationRequired(String field) {
    return '$field jest wymagane';
  }

  @override
  String validationAscii(String field) {
    return '$field musi zawierać tylko znaki ASCII';
  }

  @override
  String validationMinCharacters(String field, int count) {
    return '$field musi zawierać co najmniej $count znaków';
  }

  @override
  String validationMaxCharacters(String field, int count) {
    return '$field musi mieć $count znaków lub mniej';
  }

  @override
  String validationMinDigits(String field, int count) {
    return '$field musi mieć co najmniej $count cyfr';
  }

  @override
  String validationMaxDigits(String field, int count) {
    return '$field musi być $count cyfr lub mniej';
  }

  @override
  String validationNumeric(String field) {
    return '$field musi być liczbą';
  }

  @override
  String validationMinimumCharacters(int count) {
    return 'Minimalna liczba $count znaków';
  }

  @override
  String get validationValidEmail => 'Wprowadź ważny adres e-mail';

  @override
  String get validationValidNumber => 'Wprowadź ważny numer';

  @override
  String get validationNonnegativeCredits => 'Kredyt nie może być negatywny';

  @override
  String get validationConfirmPassword => 'Proszę potwierdzić hasło';

  @override
  String get validationPasswordsMismatch => 'Hasła nie pasują';

  @override
  String get validationStandardVin =>
      'VIN musi zawierać 17 znaków alfanumerycznych (z wyłączeniem I, O, Q)';

  @override
  String get validationVinAlphanumeric =>
      'VIN musi zawierać tylko litery i liczby';

  @override
  String get validationThisField => 'To pole';

  @override
  String get validationFieldSimNumber => 'Numer SIM';

  @override
  String get mobileDataBackup => 'Dane Backup';

  @override
  String get mobileEffectiveRetention => 'Efektywne zatrzymanie';

  @override
  String get mobileAdministratorLimit => 'Administratorzy limit';

  @override
  String get mobilePolicySource => 'Źródło polityki';

  @override
  String mobileUseAdministratorPolicy(String value1) {
    return 'Użyj polityki administratora ($value1)';
  }

  @override
  String get mobileRetentionCleanupNotice =>
      'Historyczna telemetria starsza niż okres przechowywania zostaje usunięta przez zaplanowane czyszczenie. Zwiększenie przechowywania nie przywraca usuniętych danych.';

  @override
  String mobileRetentionLimitError(String value1) {
    return 'Okres przechowywania nie może przekroczyć $value1 dni.';
  }

  @override
  String get mobileRetentionLoadError =>
      'Nie można załadować przechowywania danych';

  @override
  String get mobileRetentionSaveError =>
      'Nie można zapisać przechowywania danych';

  @override
  String get mobileRetentionSaved => 'Aktualizacja danych retencyjnych';

  @override
  String get mobileRetentionUnsupported =>
      'Serwer zwrócił nieobsługiwaną politykę retencji. Redakcja jest niepełnosprawna.';

  @override
  String get mobileDiscardDetailChanges =>
      'Zmiany zostaną utracone. Czy kontynuować?';

  @override
  String get mobileLiveTrackingReconnecting =>
      'Śledzenie na żywo w celu ponownego połączenia…';

  @override
  String get mobileLastConnection => 'Ostatnie połączenie';

  @override
  String get mobileTeamLoadError => 'Zespół nie mógł być załadowany.';

  @override
  String get mobilePermissionsLoadError =>
      'Pozwolenia nie można było załadować.';

  @override
  String get mobileActivityLoadError => 'Działania nie można ładować.';

  @override
  String get mobilePermissionsRetryError =>
      'Nie można załadować lub zapisać uprawnień. Proszę spróbować jeszcze raz.';

  @override
  String get mobilePermissionMaps => 'Mapy';

  @override
  String get mobilePermissionLandmarks => 'Landmarks Źródła';

  @override
  String get mobilePermissionShareTracking => 'Podziel się linkami śledzącymi';

  @override
  String get mobilePrivacyPolicyLink => 'Polityka prywatności';

  @override
  String get mobilePageLinkError =>
      'Nie mogę otworzyć tej strony. Proszę spróbować jeszcze raz.';

  @override
  String get mobileInvalidServerQr =>
      'Ten kod QR nie zawiera ważnego serwera URL.';

  @override
  String get mobileServerUrlUpdated => 'Serwer URL zaktualizowany';

  @override
  String get mobileServerUrlSaveFailed =>
      'Nie można zapisać tego serwera URL. Spróbuj jeszcze raz.';

  @override
  String get mobileCameraConfigureManually =>
      'Kamera niedostępna. Konfiguruj serwer URL ręcznie.';

  @override
  String get mobileScanServerQr => 'Skanowanie kodu serwera QR';

  @override
  String get mobileServerQrInstruction =>
      'Wskaż aparat na kod QR zawierający pełny API URL.';

  @override
  String get mobileCameraPermissionManual =>
      'Kamera niedostępna. Sprawdź uprawnienia kamery lub skonfiguruj ręcznie.';

  @override
  String get mobileCameraUnavailableDevice =>
      'Skanowanie kamer nie jest dostępne w tym urządzeniu.';

  @override
  String get mobileConfigureManually => 'Konfiguracja ręczna';

  @override
  String get mobileScanServerQrAction => 'Skanowanie kodu serwera QR';

  @override
  String get mobileTrackingVehicleUnavailable =>
      'Ten pojazd jest niedostępny lub nie jest już przypisany do Twojego konta.';

  @override
  String get mobileClusterSafetyDescription =>
      'Grupy pojazdów w pobliżu. Gęste widoki są automatycznie grupowane, aby utrzymać mapę responsywną.';

  @override
  String get mobileWaitingForVehicle => 'Czekając na pojazd…';

  @override
  String get mobileLicenseTrackingBlocked =>
      'Śledzenie niedostępne: licencja zablokowana';

  @override
  String get mobileServiceTrackingBlocked =>
      'Śledzenie niedostępne: usługa zablokowana';

  @override
  String get mobileNoTrackingDevice =>
      'Brak przydzielonych urządzeń śledzących';

  @override
  String get mobileVehicleTracking => 'Śledzenie pojazdów';

  @override
  String get mobileLastGps => 'Ostatnie GPS';

  @override
  String get mobileCurrentMonthTransactionsEmpty =>
      'W tym miesiącu nie ma transakcji.';

  @override
  String get mobileViewAllHistory => 'Zobacz całą historię';

  @override
  String get mobileTrackVehicle => 'Track pojazd';

  @override
  String get mobileGpsTimeUnavailable => 'GPS nieobecność';

  @override
  String get mobileWaitingGps => 'GPS lokalizacje';

  @override
  String get mobileLiveConnectionConnected => 'Połączenie na żywo połączone';

  @override
  String get mobilePauseFollowVehicle => 'Przerwa po pojazdzie';

  @override
  String get mobileFollowVehicle => 'Śledź pojazd';

  @override
  String get mobileVehicleNoLocation =>
      'Ten pojazd nie ma jeszcze ważnej lokalizacji.';

  @override
  String get mobileLoadingVehicle => 'Ładowanie pojazdu…';

  @override
  String get mobileVehicleLoadRetry =>
      'Nie da się tego pojazdu załadować. Wróć do Retry.';

  @override
  String get mobileErrorSessionExpired =>
      'Twoja sesja się zakończyła. Proszę jeszcze raz się podpisać.';

  @override
  String get mobileErrorAccessDenied => 'Nie masz dostępu do tych informacji.';

  @override
  String get mobileErrorUnavailable => 'Informacja ta nie jest już dostępna.';

  @override
  String get mobileErrorTimeout =>
      'Wniosek został opóźniony. Proszę spróbować jeszcze raz.';

  @override
  String get mobileErrorRateLimit =>
      'Za dużo żądań. Poczekaj chwilę i spróbuj ponownie.';

  @override
  String get mobileErrorServiceUnavailable =>
      'Informacje te są tymczasowo niedostępne. Proszę spróbować ponownie później.';

  @override
  String get mobileErrorConnection =>
      'Nie da się połączyć. Sprawdź połączenie internetowe i spróbuj ponownie.';

  @override
  String get mobileErrorSecureConnection =>
      'Bezpiecznego połączenia nie udało się ustalić. Proszę spróbować ponownie później.';

  @override
  String get mobileErrorCancelled =>
      'Wniosek został anulowany. Proszę spróbować jeszcze raz.';

  @override
  String get mobileErrorRequest =>
      'Nie udało się wypełnić żądania. Proszę spróbować jeszcze raz.';

  @override
  String get mobileErrorTimeZone =>
      'Nie możesz wykryć swojej strefy czasowej. Uruchom aplikację i spróbuj ponownie.';

  @override
  String get adminLogBilling => 'Rozliczenia';

  @override
  String get adminAddDevice => 'Dodaj Urządzenie';

  @override
  String get mobileBlockedOnPage => 'Blokada na stronie';

  @override
  String get mobileExpiringOnPage => 'Wypływanie na stronie';

  @override
  String get validationAccountNameLetter =>
      'Nazwisko musi zawierać co najmniej jedną literę';

  @override
  String get validationAccountNameCharacters => 'Nazwa zawiera nieważne znaki';

  @override
  String get validationAccountNameSpaces =>
      'Nazwa nie może zawierać kolejnych przestrzeń';

  @override
  String get validationAccountUsernameLetter =>
      'Nazwa użytkownika musi zawierać co najmniej jedną literę';

  @override
  String get validationAccountUsernameCharacters =>
      'Nazwa użytkownika zawiera nieważne znaki';

  @override
  String get validationAccountAddressText =>
      'Adres zawiera nieprawidłowy tekst';

  @override
  String get validationAccountPostal => 'Wpisz ważny kod pocztowy';

  @override
  String get mobileCreateDriverError => 'Nie potrafią stworzyć kierowcy.';

  @override
  String get mobileCreateSubuserError => 'Nie można utworzyć sub użytkownika.';

  @override
  String get mobileLabelErrorRetry => 'Spróbuj ponownie';

  @override
  String get mobileLabelLoadMore => 'Ładuj więcej';

  @override
  String get mobileLabelDateEnd => 'Koniec daty';

  @override
  String get mobileLabelValidationScopeRequired =>
      'Wybierz co najmniej one Pojazd';

  @override
  String get mobileLabelFilterAlertSeverity => 'Znaczność';

  @override
  String get mobileLabelFilterAlertAckAcknowledged => 'Uznany';

  @override
  String get mobileLabelFilterLogsCategory => 'Kategoria';

  @override
  String get mobileLabelFilterSensorSensor => 'Sensorów';

  @override
  String get mobileLabelCatalogDetailsTitle => 'Szczegóły pojazdu';

  @override
  String get mobileLabelCatalogOverspeedTitle => 'Przekroczenie prędkości';

  @override
  String get mobileLabelCatalogGeofenceTitle => 'Geostrefa';

  @override
  String get mobileLabelCatalogSensorTitle => 'Sensorów';

  @override
  String get mobileLabelKpiEngineHours => 'Godziny silnika';

  @override
  String get mobileLabelKpiCritical => 'krytycznego';

  @override
  String get mobileLabelKpiAcknowledged => 'Uznany';

  @override
  String get mobileLabelDetailCopied => 'Kopiowane';

  @override
  String get mobileLabelDetailCopy => 'Kopiuj';

  @override
  String get mobileConfigureSensor => 'Konfiguracja czujnika';

  @override
  String get mobileCommandType => 'Typ polecenia';

  @override
  String get mobileCommandFields =>
      'Zastąp pozycjonowanie poleceń przed wysyłaniem';

  @override
  String get backendDiskPool => 'Backend Disk Pool - odwrotny';

  @override
  String get listenerDiskPool => 'Słuchacz Disc Pool';

  @override
  String get diskPoolData => 'Pole danych Disk Pool';

  @override
  String get poolUnavailable => 'Kontrahent niedostępny';

  @override
  String get poolPending => 'Szacowane rekordy czekające na przetwarzanie';

  @override
  String get jobVehicleId => 'pojazdów ID';

  @override
  String get jobDistance => 'Odległość';

  @override
  String get jobMoving => 'W ruchu';

  @override
  String get jobTrips => 'Przejazdy';

  @override
  String get jobStatus => 'Statusem';

  @override
  String get jobVehicle => 'Pojazd';

  @override
  String get jobVelocity => 'Prędkość';

  @override
  String get jobEngine => 'silnik';

  @override
  String get jobIdle => 'Bieg jałowy';

  @override
  String get jobStopped => 'Postój';

  @override
  String get jobAlerts => 'Alerty';

  @override
  String get jobType => 'Typ';

  @override
  String get jobTop => 'Maksymalna prędkość';

  @override
  String get jobAverage => 'Średnia prędkość';

  @override
  String get jobStart => 'Start →';

  @override
  String get jobEnd => 'Koniec';

  @override
  String get jobLocation => 'Lokalizacja';

  @override
  String get jobDriver => 'Kierowca';

  @override
  String get jobTimestamp => 'Data i godzina';

  @override
  String get jobCreateError => 'Nie można było generować raportu.';

  @override
  String get jobSeeSaved => 'Zobacz zapisane raporty';

  @override
  String get jobSpeedLimit => 'Limit prędkości';

  @override
  String get jobUnavailable => 'Wybór nie jest już dostępny.';

  @override
  String get mobileAcknowledgement => 'Uznanie';

  @override
  String get fleetAllLabel => 'Wszystkie';

  @override
  String get fleetTimeline => 'Timeline';

  @override
  String get homeVersion => 'Wersja';

  @override
  String get jobEmptyPlan => 'Brak zamówień w tym okresie';

  @override
  String get jobEventTime => 'Czas wydarzenia';

  @override
  String get jobLast => 'Ostatnia aktualizacja';

  @override
  String get jobGaps => 'Raporty o lukach';

  @override
  String get jobIgnition => 'Zapłon';

  @override
  String get jobPacketType => 'Pakiet typu';

  @override
  String get jobNotes => 'Notatki';

  @override
  String get jobLocalTime => 'Czas wyświetlany w czasie lokalnym urządzenia';

  @override
  String get jobZone => 'strefa czasowa';

  @override
  String get jobYes => 'Tak';

  @override
  String get jobNo => 'Nie';

  @override
  String get jobLoadError => 'Raport nie mógł być załadowany.';

  @override
  String get mapFloat => 'Otwarta mapa pływalna';

  @override
  String get mapFloatError =>
      'Nie można otworzyć mapy pływającej. Sprawdź pozwolenie na obraz w obrazie dla OpenVTS w ustawieniach Androida.';

  @override
  String get cameraLive => 'Wideo na żywo';

  @override
  String get cameraLiveBadge => 'NA ŻYWO';

  @override
  String get cameraOffline =>
      'Występowanie w trybie offline. Połącz go ponownie, aby wyświetlić wideo na żywo lub nagrane.';

  @override
  String get cameraReplayFailed =>
      'Nie mogłem załadować nagrania. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get cameraMute => 'Wycisz';

  @override
  String get cameraUnmute => 'Włącz dźwięk';

  @override
  String get cameraVolume => 'Głośność filmu';

  @override
  String get cameraTalk => 'Porozmawiaj z kierowcą';

  @override
  String get cameraStopTalk => 'Wyłącz mikrofon';

  @override
  String get cameraMicPermission =>
      'W ustawieniach umożliwia dostęp do mikrofonu, aby móc rozmawiać z kierowcą.';

  @override
  String get cameraTalkFailed => 'Intercom niedostępny. Wyłącz mikrofon';

  @override
  String get cameraResize => 'Przeciągnij, aby zmienić rozmiar';

  @override
  String get cameraMove => 'Przeciągnij, aby przesunąć film';

  @override
  String get cameraSpeed => 'Szybkość odtwarzania';

  @override
  String get cameraReconnect => 'Odtworzenie…';

  @override
  String get cameraChannel => 'Kanał';

  @override
  String get cameraAddWindow => 'Otwórz kanał w nowym oknie';

  @override
  String get cameraFloat => 'Otwórz wideo w trybie obrazu w obrazie';

  @override
  String get cameraFloatError =>
      'Nie można otworzyć płynącego wideo. Sprawdź pozwolenie na obraz w obrazie dla OpenVTS w ustawieniach Androida.';

  @override
  String get cameraShowWindow => 'Okno na froncie';

  @override
  String cameraWindowLimit(int count) {
    return 'Można jednocześnie otworzyć do $count okien wideo. Zamknij okno, aby otworzyć inny kanał.';
  }

  @override
  String get cameraWait => 'Połączenie z kamerą…';

  @override
  String get cameraRecordingWait => 'Ładowanie nagrań…';

  @override
  String get cameraNoFrames =>
      'Nie ma wideo z Dashcam. Sprawdź jego połączenie i retry.';

  @override
  String get cameraPaused =>
      'Wideo przerwało się, gdy aplikacja znajdowała się w tle.';

  @override
  String get cameraFailed =>
      'Wideo na żywo jest niedostępne. Sprawdź kamerę i swój dostęp.';

  @override
  String get cameraReplay => 'Odtwórz nagranie';

  @override
  String get cameraRange => 'Wybierz ostatni okres do 24 godzin.';

  @override
  String get cameraNoVideo =>
      'Brak zapisów na ten czas i jakość. Spróbuj innego czasu lub jakości.';

  @override
  String get cameraBusy =>
      'Kamera zajęta lub offline. Zamknij inne okna na żywo lub odtwarzaj i spróbuj ponownie.';

  @override
  String get cameraReplayEnd => 'Koniec wybranego nagrania';

  @override
  String get cameraPlay => 'Odtwórz film';

  @override
  String get cameraExpand => 'Pełny ekran';

  @override
  String get cameraShrink => 'Wyjdź z pełnego ekranu';

  @override
  String get cameraQuality => 'Jakość nagrania';

  @override
  String get cameraOptimized => 'Optymalizacja';

  @override
  String get mapReplayLabel => 'Odtwarzanie';

  @override
  String get mapEventsLabel => 'Zdarzenia';
}
