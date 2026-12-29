// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get networkOffline => 'インターネット接続なし';

  @override
  String get shareTrackAction => '共有';

  @override
  String get shareTrackFailure => 'このリンクを共有できない';

  @override
  String get fleetRunningFor => '走る為';

  @override
  String get fleetStoppedFor => '止まって';

  @override
  String get fleetHistoryChooseDay => 'ルート、停留所、タイムラインを見るために1日を選択します。';

  @override
  String get fleetHistorySelectDate => '日付を選択';

  @override
  String get fleetHistoryEmptyDay => '今日の歴史はない。';

  @override
  String get fleetHistoryRouteSaved => '救われた道';

  @override
  String get fleetHistoryOptions => '歴史選択';

  @override
  String get fleetHistoryFilters => '停止と過速';

  @override
  String get fleetHistorySaveRoute => '保存 as ルート';

  @override
  String get fleetHistoryExports => '輸出の歴史';

  @override
  String get fleetHistoryExportRequestFailed => '輸出申請を完了できません。再度試してみる';

  @override
  String get fleetHistoryCancelExport => '輸出をキャンセル';

  @override
  String get fleetHistoryDownload => 'ダウンロード';

  @override
  String get fleetHistoryRows => '行';

  @override
  String get fleetHistorySaveFailed => '道を救うことはできない。';

  @override
  String get fleetHistoryExportFailed => '歴史を輸出することはできません。';

  @override
  String get fleetHistoryStartPoint => 'スタートポイント';

  @override
  String get fleetHistoryEndPoint => '終点ポイント';

  @override
  String get fleetHistoryMinimum => '最小停止(min)';

  @override
  String get fleetHistoryData => 'データ';

  @override
  String get fleetHistoryProvisional => '暫定';

  @override
  String get fleetHistoryEstimated => '評価';

  @override
  String get fleetHistoryAverage => 'Avg 速度';

  @override
  String get fleetHistoryMaximum => 'Max 速度';

  @override
  String get fleetHistoryDurations => '長期化';

  @override
  String get fleetHistoryMinStop => 'ミン・ストップ';

  @override
  String get fleetVehicleDetails => '車両の詳細';

  @override
  String get fleetSpeed => '速度';

  @override
  String get fleetFrom => '開始';

  @override
  String get fleetTo => '終了';

  @override
  String get fleetEventDetails => 'イベント詳細';

  @override
  String get jobR01 => '車両の活動と利用';

  @override
  String get jobR02 => 'TRIPレポート';

  @override
  String get jobR03 => 'ランドマークレポート';

  @override
  String get jobR04 => '過速レポート';

  @override
  String get jobR05 => 'タイムラインレポート';

  @override
  String get jobR06 => 'センサーレポート';

  @override
  String get jobR07 => '警報レポート';

  @override
  String get jobR08 => 'レポートログ';

  @override
  String get jobR09 => 'トレーニング&GPS品質';

  @override
  String get jobR10 => '運転手の行動と安全性';

  @override
  String get jobR11 => 'ユーザー活動レポート';

  @override
  String get jobR12 => '現状報告 vs 計画報告';

  @override
  String get jobR13 => '艦隊実行概要';

  @override
  String get jobSaved => '救われた報告';

  @override
  String get jobAvailable => '利用可能なレポート';

  @override
  String get jobNoSaved => 'まだ保存されていないレポート';

  @override
  String get jobQueued => 'ケータイ';

  @override
  String get jobRunning => '生成';

  @override
  String get jobCancelling => 'キャンセル';

  @override
  String get jobCancelled => 'キャンセル';

  @override
  String get jobFailed => '失敗';

  @override
  String get jobComplete => '完了';

  @override
  String get jobDaily => '毎日窓口';

  @override
  String get jobAdvanced => 'レポート設定';

  @override
  String get jobMine => 'わたしの活動';

  @override
  String get jobEveryone => 'すべての許可ユーザー';

  @override
  String get jobPlaces => 'ジオフェンスと場所';

  @override
  String get jobRadius => 'ラジオPOI(m)';

  @override
  String get jobSensor => 'センサー';

  @override
  String get jobMin => '最低限度';

  @override
  String get jobMax => '最大値';

  @override
  String get jobGap => 'レポートの差(min)';

  @override
  String get jobDelay => '遅延(min)';

  @override
  String get jobQuiet => 'データなし(H)';

  @override
  String get jobJump => 'ジャンプ(km/h)';

  @override
  String get jobDrift => 'GPS ドライブ(m)';

  @override
  String get jobReview => '選択、日付、制限をチェックします。';

  @override
  String get jobNarrow => '検索を改善して、もっと試合を見る';

  @override
  String get jobJourney => '旅の見方';

  @override
  String get jobRoute => '旅';

  @override
  String get jobDelete => 'この保存されたレポートを削除する';

  @override
  String get jobCancel => '世代報告のキャンセル';

  @override
  String get jobCheck => '再生する前に保存されたレポートをチェックします。';

  @override
  String get jobFull => '輸出の全面報告';

  @override
  String get jobResults => '結果';

  @override
  String get jobRecords => 'レコード';

  @override
  String get jobSpeed => 'スピード制限(km/h)';

  @override
  String get jobDeviceTime => 'デバイスタイムゾーン';

  @override
  String get jobPrevious => '前のページ';

  @override
  String get jobNext => '次ページ';

  @override
  String get jobActive => '背景で生み出す。保存されたレポートから戻ることができます。';

  @override
  String get fleetHourUnit => 'h';

  @override
  String get fleetSecondUnit => 's';

  @override
  String get fleetList => 'リスト';

  @override
  String get fleetIdle => 'アイドリング';

  @override
  String get fleetNoData => 'データなし';

  @override
  String get fleetSearch => '検索名またはプラットフォーム';

  @override
  String get fleetRestricted => '制限';

  @override
  String get fleetNotReported => 'まだ更新なし';

  @override
  String get fleetSpeedUnit => 'km/h';

  @override
  String get fleetDistanceToday => '今日の距離';

  @override
  String get fleetEngineOn => 'イグニッションオン';

  @override
  String get fleetEngineOff => 'イグニッションオフ';

  @override
  String get fleetUpdated => '最新更新';

  @override
  String get fleetAllApps => 'すべてのApps';

  @override
  String get fleetOpenMap => 'オープンマップ';

  @override
  String get fleetResetFilters => '明確なフィルター';

  @override
  String get date => '日付';

  @override
  String get time => '時刻';

  @override
  String get direction => '方向性';

  @override
  String get units => '単位';

  @override
  String get appTitle => 'OpenVTS';

  @override
  String get settings => '設定';

  @override
  String get localization => 'ローカライズ';

  @override
  String get language => '言語';

  @override
  String get theme => 'テーマ';

  @override
  String get dateFormat => '日付形式';

  @override
  String get timeFormat => '時刻形式';

  @override
  String get timezone => 'タイムゾーン';

  @override
  String get use24Hour => '24時間 時間';

  @override
  String get save => '保存';

  @override
  String get cancel => 'キャンセル';

  @override
  String get edit => '編集';

  @override
  String get search => '検索';

  @override
  String get delete => '削除';

  @override
  String get reset => 'リセット';

  @override
  String get close => '閉じる';

  @override
  String get back => '戻る';

  @override
  String get next => '次へ';

  @override
  String get prev => '前へ';

  @override
  String get loading => '読み込み中…';

  @override
  String get error => 'エラー';

  @override
  String get success => '成功';

  @override
  String get warning => '警告';

  @override
  String get light => 'ライト';

  @override
  String get dark => 'ダーク';

  @override
  String get system => 'システムに合わせる';

  @override
  String get en => '英語';

  @override
  String get hi => 'ヒンディー';

  @override
  String get ar => 'アラビア語';

  @override
  String get es => 'スペイン語';

  @override
  String get fr => 'フランス語';

  @override
  String get pt => 'ポルトガル語';

  @override
  String get profile => 'プロフィール';

  @override
  String get logout => 'ログアウト';

  @override
  String get login => 'ログイン';

  @override
  String get register => '登録';

  @override
  String get administrators => '管理者';

  @override
  String get payments => '支払い';

  @override
  String get support => 'サポート';

  @override
  String get tickets => 'チケット';

  @override
  String get home => 'ホーム';

  @override
  String get dashboard => 'ダッシュボード';

  @override
  String get keepEditing => '編集を続ける';

  @override
  String get discardChanges => '変更の削除';

  @override
  String get unsavedChanges => '未定の変化';

  @override
  String get refresh => '更新';

  @override
  String get selectLanguage => '言語を選択';

  @override
  String get selectTheme => 'テーマ選び';

  @override
  String get selectDateFormat => '日付形式を選択';

  @override
  String get selectTimeFormat => '時間形式を選択';

  @override
  String get selectTimezone => 'タイムゾーンを選択';

  @override
  String previewDate(String date) {
    return '予告編: $date';
  }

  @override
  String previewTime(String time) {
    return '予告編: $time';
  }

  @override
  String get settingsUpdated => '設定更新';

  @override
  String get profileUpdated => 'プロフィール 更新されました。';

  @override
  String get localizationUpdated => '現地設定更新';

  @override
  String get failedToUpdate => '更新できなかった。再度お試しください。';

  @override
  String get noData => '利用可能なデータがありません';

  @override
  String get retry => '再試行';

  @override
  String get confirmDiscard => '未解決の変更を解除する';

  @override
  String confirmDiscardMessage(String tab) {
    return '$tab 未完成のエディション。廃棄は、これらの変化を失うでしょう。';
  }

  @override
  String get reportsTitle => 'レポート';

  @override
  String get reportsSearchHint => '検索レポート…';

  @override
  String reportsNoResultsFor(Object query) {
    return '「$query」の検索結果はありません';
  }

  @override
  String get reportsGenerate => '生成レポート';

  @override
  String get reportsGenerating => '生成…';

  @override
  String get reportsReset => 'リセット';

  @override
  String get reportsNoResults => '選択したフィルターの検索結果はありません。';

  @override
  String get reportsScopeAll => 'すべて 車両';

  @override
  String get reportsScopeSingle => '単車';

  @override
  String get reportsScopeMultiple => '複数の車両';

  @override
  String get reportsScopeGroup => 'グループ';

  @override
  String get reportsScopeSelectVehicle => '車両を選択';

  @override
  String get reportsScopeSelectVehicles => '車両選択';

  @override
  String get reportsScopeSelectGroup => '選択グループ';

  @override
  String get reportsScopeSearchHint => '検索結果は、名前の通り、IMEI…';

  @override
  String get reportsScopeDone => '完了';

  @override
  String reportsScopeNVehiclesSelected(Object count) {
    return '$count 車種選び';
  }

  @override
  String get reportsDateFrom => '開始';

  @override
  String get reportsDateTo => '終点';

  @override
  String get adminRole => 'アドミン';

  @override
  String get users => 'ユーザー';

  @override
  String get vehicles => '車両';

  @override
  String get drivers => 'ドライバー';

  @override
  String get team => 'チーム';

  @override
  String get inventory => '在庫';

  @override
  String get map => '地図';

  @override
  String get transactions => '取引';

  @override
  String get calendar => 'カレンダー';

  @override
  String get logs => 'ログ';

  @override
  String get plans => 'プラン';

  @override
  String get roles => '役割';

  @override
  String get smtp => 'SMTP';

  @override
  String get settingsDescription => 'プロフィール、ロケーション、および SMTP の設定を管理します。';

  @override
  String get localizationDescription => '言語、日付/時間、単位、デフォルトマップの焦点。';

  @override
  String get whiteLabel => 'ホワイトラベル';

  @override
  String get saveChanges => '変更を保存';

  @override
  String get textDirection => '文字の方向';

  @override
  String get languageAndDirection => '言語&方向';

  @override
  String get languageAndDirectionSubtitle => 'インターフェイス言語とテキスト方向';

  @override
  String get dateAndTime => '日付 & 時刻';

  @override
  String get dateAndTimeSubtitle => 'タイムゾーン、タイムスタイル、タイムゾーン';

  @override
  String get unitsAndTheme => 'ユニット&テーマ';

  @override
  String get unitsAndThemeSubtitle => '遠隔ユニットとアプリの表示';

  @override
  String get defaultMapFocus => 'フォーカスマップ フォーカス';

  @override
  String get defaultMapFocusSubtitle => '初期マップセンターとゾームレベル';

  @override
  String get couldNotLoadLocalization => '地理化ができない。';

  @override
  String get localizationSaved => '地元保存';

  @override
  String get quickPresets => '早速プレス';

  @override
  String get settingsHeaderSubtitle => 'プロフィール、ブランド、メール、ローカライゼーション、プラットフォームの好み';

  @override
  String get localizationPreview => '地元の予測';

  @override
  String get latitude => '緯度';

  @override
  String get longitude => '経度';

  @override
  String get mapZoom => 'マップZoom';

  @override
  String get mapCenter => '地図の中心';

  @override
  String get kilometers => 'キロメートル';

  @override
  String get miles => 'マイル';

  @override
  String get latitudeRequired => 'ラテンシードが必要です。';

  @override
  String get validLatitude => '適切な幅を指定します。';

  @override
  String get latitudeRange => '緯度は間 -90 と 90.である必要があります';

  @override
  String get longitudeRequired => '長さが必要です。';

  @override
  String get validLongitude => '適切な長さを入力します。';

  @override
  String get longitudeRange => '経度は間 -180 と 180.である必要があります';

  @override
  String get mapZoomRequired => 'マップズームが必要です。';

  @override
  String get validMapZoom => '適切なZoomレベルを入力します。';

  @override
  String get mapZoomRange => 'マップズームは1～22の間でなければなりません。';

  @override
  String get unsupportedLanguageFallback =>
      '保存された言語は、アプリで利用できません。サポートされている言語を選択し、英語は現在使用されています。';

  @override
  String homeWorkspace(Object role) {
    return '$role 仕事場';
  }

  @override
  String get homeAccessUnavailable =>
      'ワークスペースのアクセスをリフレッシュすることはできませんでした。リリースにダウンロード。';

  @override
  String get homeCopyright => '© 2026 Open VTS すべての権利を有する。';

  @override
  String get lightMode => 'ライトモード';

  @override
  String get darkMode => 'ダークモード';

  @override
  String get landmarksStudio => 'ランドマークスタジオ';

  @override
  String get trackLinks => '左のトラック';

  @override
  String get messages => 'メッセージ';

  @override
  String get accounts => '会計';

  @override
  String get notifications => '通知';

  @override
  String get operations => '手術';

  @override
  String get server => 'サーバー';

  @override
  String get trips => '走行履歴';

  @override
  String get documents => 'ドキュメント';

  @override
  String get userRole => 'ユーザー';

  @override
  String get subuserRole => 'サブユーザー';

  @override
  String get driverRole => 'ドライバー';

  @override
  String get superadminRole => 'スーパーマネージャー';

  @override
  String get demoReadOnly => 'デモ: Read-only';

  @override
  String get security => 'セキュリティ';

  @override
  String get routeBuilderCreate => 'ルートを作成';

  @override
  String get routeBuilderEdit => 'ルートを編集';

  @override
  String get routeBuilderName => 'ルート 名前';

  @override
  String get routeBuilderNameHint => '例えば、朝の配達';

  @override
  String get routeBuilderNameError => '少なくとも2文字のルート名を入力します。';

  @override
  String get routeBuilderStops => '止まる';

  @override
  String get routeBuilderAddStop => '止める 止める';

  @override
  String get routeBuilderEditStop => 'EDIT 止まる';

  @override
  String get routeBuilderStopName => '名前の停止';

  @override
  String get routeBuilderStopNameError => '1～160文字の名前を入力します。';

  @override
  String get routeBuilderAddress => '住所 (optional)';

  @override
  String get routeBuilderCoordinates => '座標';

  @override
  String get routeBuilderLatitude => '緯度';

  @override
  String get routeBuilderLongitude => '経度';

  @override
  String get routeBuilderCoordinateError => '正しい緯度(−90〜90)と長さ(−180〜180)を入力します。';

  @override
  String get routeBuilderMap => '地図で選ぶ';

  @override
  String get routeBuilderMapHint => '地図をタップして、停留場所を選択します。';

  @override
  String get routeBuilderUseLocation => '利用場所';

  @override
  String get routeBuilderPoi => '関心ポイント';

  @override
  String get routeBuilderGeofence => 'ジオフェンス';

  @override
  String get routeBuilderLandmarkSearch => '保存した地図検索';

  @override
  String get routeBuilderNoLandmarks => '正規の座標と一致するマークはありません。';

  @override
  String get routeBuilderLandmarkError => '保存されたマークをロードできませんでした。再度お試しください。';

  @override
  String get routeBuilderStopLimit => 'ルートは、帰り止めを含む100の停留所まで含めることができます。';

  @override
  String get routeBuilderMinimumStops => '少なくとも2つの別々のステップを追加します。';

  @override
  String get routeBuilderRoundTrip => 'スタートに戻る';

  @override
  String get routeBuilderRoundTripHint => '最終目的地として出発点を追加します。';

  @override
  String get routeBuilderOptimize => 'オーダーの最適化';

  @override
  String get routeBuilderOptimizeHint =>
      'Reorders は、地理的な距離を使用して停止し、出発点と目的地を保持します。道路距離は別々に計算します。';

  @override
  String get routeBuilderRoadPath => '道路道の予測';

  @override
  String get routeBuilderRouting => '運転経路の計算は、…';

  @override
  String get routeBuilderRoutingError =>
      '運転ルートは利用できません。停止場所または接続を確認し、再度試してみてください。';

  @override
  String get routeBuilderReady => '道路の準備';

  @override
  String get routeBuilderChanged => '停止変更。節約する前に新しい運転ルートを予測してください。';

  @override
  String get routeBuilderSaveError => '道を救うことはできませんでした。再度お試しください。';

  @override
  String get routeBuilderAccessDenied => 'ルートを作成または編集する権限はありません。';

  @override
  String get routeBuilderOrigin => '開始';

  @override
  String get routeBuilderDestination => '目的地';

  @override
  String get routeBuilderWaypoint => '停止';

  @override
  String get routeBuilderShapePoint => 'ルート形';

  @override
  String get routeBuilderMoveUp => '早速移動';

  @override
  String get routeBuilderMoveDown => '後で移動';

  @override
  String get routeBuilderRemove => '停止を解除';

  @override
  String get routeBuilderNoStops => '出発点と目的地を追加し、途中で停止します。';

  @override
  String get routeBuilderSavedGeometry => '救われた道のり';

  @override
  String get routeBuilderEditingLoadError =>
      '完全なルートを満たすことはできませんでした。戻って、またやってみてください。';

  @override
  String get routeBuilderDiscardTitle => '路線変更の見直しは?';

  @override
  String get routeBuilderDiscardMessage => '保存されていないルート変更は失われるでしょう。';

  @override
  String get routeBuilderDiscard => '解雇';

  @override
  String get routeBuilderKeepEditing => '編集を続ける';

  @override
  String get routeBuilderClose => '閉じる';

  @override
  String get routeBuilderRetry => '再試し';

  @override
  String get routeBuilderMapAttribution =>
      '© OpenStreetMap contributors · ルーティング: OSRM';

  @override
  String get routeBuilderRouteDetails => 'ルート詳細';

  @override
  String get routeBuilderMinutes => 'ミン';

  @override
  String get routeBuilderDistanceUnit => 'km';

  @override
  String get routeBuilderChooseSource => '止まってから追加';

  @override
  String get routeBuilderLandmarksPermission => '保存した地図には、地図の許可が必要です。';

  @override
  String get routeBuilderShapeHint =>
      '形状のポイントが道路を導く。配達停止ではありません。最適化は形状ポイントを削除します。';

  @override
  String get routeBuilderGeofenceHint =>
      'Geofenceセンターを利用します。道路でアクセスできることを確認してください。';

  @override
  String selectField(Object field) {
    return '選択 $field';
  }

  @override
  String searchField(Object field) {
    return '検索結果 $field';
  }

  @override
  String noMatchingField(Object field) {
    return '合計 $field';
  }

  @override
  String fieldRequired(Object field) {
    return '$fieldは必須です';
  }

  @override
  String get clearSelection => 'クリア';

  @override
  String get clearSearch => 'クリア 検索';

  @override
  String get noResults => '結果がありません';

  @override
  String get select => '選択';

  @override
  String get unableToLoad => 'ロードできない';

  @override
  String get mobileApiToken => 'API トークン';

  @override
  String get mobileTokenOnce =>
      'このトークンは一度だけ表示されます。安全に保管する。持っている人は、選択したAPIの許可にアクセスできます。';

  @override
  String get mobileSaveRecovery => 'あなたの回復コードを保存する';

  @override
  String get mobileRecoveryHelp =>
      '各コードは、認証を失った場合に1回機能します。これらは、以前の回復コードを置き換える。安全な場所に保管してください。';

  @override
  String get mobileCopiedSecurely => 'コピーする。これを安全に保管。';

  @override
  String get mobileSavedSecurely => '安全に保存しました';

  @override
  String get mobileDone => '完了';

  @override
  String get mobileRevokeTokenQuestion => 'API トークンは取り消す?';

  @override
  String mobileTokenStops(Object name) {
    return '$nameは、すぐに動きを止める。';
  }

  @override
  String get mobileRevoke => 'リコール';

  @override
  String get mobileMfa => '多要素認証';

  @override
  String get mobileMfaOn => 'MFA は、';

  @override
  String get mobileMfaOff => 'MFA オフ';

  @override
  String get mobileMfaHelp => 'ログインをあなたの認証アプリで保護します。';

  @override
  String get mobileSecuritySessions =>
      'セキュリティの変更は、他のセッションをサインし、既存のAPIトークンを無効にする。';

  @override
  String mobileAddedDate(Object date) {
    return '追加 $date';
  }

  @override
  String get mobileRemoveAuthenticator => '認証者を削除';

  @override
  String get mobileAddAuthenticator => '認証者追加';

  @override
  String get mobileSetupMfa => '定員 MFA名';

  @override
  String mobileRecoveryRemaining(Object count) {
    return '$count 未使用のリカバリーコード';
  }

  @override
  String get mobileReplaceRecovery => '復元コードの交換';

  @override
  String get mobileTurnOffMfa => 'オフダウン MFA';

  @override
  String get mobileApiAccess => 'API アクセス';

  @override
  String get mobileApiHelp => 'アカウントの許可で統合するための認証を作成します。';

  @override
  String get mobileReadWrite => '読書と書き方';

  @override
  String get mobileReadOnly => '読書のみ';

  @override
  String get mobileExpires => '終了';

  @override
  String get mobileInactive => '非アクティブ';

  @override
  String get mobileRevokeToken => 'トークンリリース';

  @override
  String get mobileCreateToken => 'API トークン作成';

  @override
  String get mobileDeleteAccount => '口座の削除';

  @override
  String get mobileDeleteWorkspaceHelp =>
      'サブユーザーを含むアカウントとそのワークスペースへのアクセスを削除します。すべてのセッションが終了します。このアクションは、App で無効にすることができません。';

  @override
  String get mobileDeleteSelfHelp =>
      'アカウントを削除し、セッションを終了します。このアクションは、App で無効にすることができません。';

  @override
  String get mobileDeleteMyAccount => '俺のアカウント削除';

  @override
  String get mobilePasswordOnly => '将来の登録には、あなたのパスワードが必要になります。';

  @override
  String get mobileRecoveryReplaced => '以前の復元コードは動作を停止します。';

  @override
  String get mobileTokenName => 'トークン名';

  @override
  String get mobileAuthenticatorName => '認証者名';

  @override
  String get mobileEnterName => '名前を入力する';

  @override
  String get mobileAccess => 'アクセス';

  @override
  String get mobileExpiresAfter => '終了後';

  @override
  String mobileDays(Object count) {
    return '$count日間';
  }

  @override
  String get mobileCurrentPassword => '現在のパスワード';

  @override
  String get mobileEnterPassword => 'パスワードを入力する';

  @override
  String get mobileAuthenticatorOrRecovery => '認証コードまたは回復コード';

  @override
  String get mobileEnterVerification => 'チェックコードを入力します。';

  @override
  String get mobileDeleteConfirmation =>
      '自分のアカウントとワークスペースのアクセスが削除されることを理解しています。';

  @override
  String get mobileContinue => '続ける';

  @override
  String get mobileSixDigits => '6 桁すべてを入力してください。';

  @override
  String get mobileConnectAuthenticator => 'あなたの認証者を接続する';

  @override
  String get mobileScanQrHelp =>
      '別の端末で QR コードを読み取るか、設定キーを認証アプリにコピーしてください。設定の有効期限は 10 分です。';

  @override
  String get mobileCopySetup => 'コピーキーの設定';

  @override
  String get mobileNewAuthenticatorCode => '新しい認証コード';

  @override
  String get mobileVerifying => 'チェック…';

  @override
  String get mobileConfirm => '確認';

  @override
  String get mobileVerifySignIn => 'ログインを確認';

  @override
  String get mobileUnusedRecovery => '未使用の復元コードを1つ入力します。';

  @override
  String get mobileAuthenticatorInstructions => '認証アプリから6桁のコードを入力します。';

  @override
  String get mobileRecoveryCode => '復旧コード';

  @override
  String get mobileAuthenticatorCode => '認証アプリのコード';

  @override
  String get mobileCompleteRecovery => '完全な復元コードを入力します。';

  @override
  String get mobileVerifyAndSignIn => '確認してログイン';

  @override
  String get mobileUseAuthenticator => '認証コードの使用';

  @override
  String get mobileUseRecovery => '復旧コードを使用';

  @override
  String get mobileBackSignIn => 'ログインに戻る';

  @override
  String get mobileName => '名前';

  @override
  String get mobileCallingCode => '国コードの呼び出し';

  @override
  String get mobileMobileNumber => '携帯番号';

  @override
  String get mobileAddress => '住所';

  @override
  String get mobileCountry => '国';

  @override
  String get mobileState => '国 / 省';

  @override
  String get mobileCity => '市区町村';

  @override
  String get mobilePostcode => '郵便コード';

  @override
  String get mobileChangePassword => 'パスワード変更';

  @override
  String get mobileRequired => 'このフィールドは必要です。';

  @override
  String get mobileValidEmail => '正しい英語メールアドレスを入力します。';

  @override
  String get mobilePasswordSessions => 'パスワードを変更すると、すべてのセッションからサインアップされます。';

  @override
  String get mobileNewPassword => '新しいパスワード';

  @override
  String get mobilePasswordCharacters => '英語の文字数は6～72文字。';

  @override
  String get mobileDifferentPassword => '別のパスワードを選択します。';

  @override
  String get mobileConfirmPassword => '確認 新しいパスワード';

  @override
  String get mobilePasswordMismatch => 'パスワードは一致しない。';

  @override
  String get mobileChangesSaved => '変化 救済';

  @override
  String get mobileLanguageCodeHelp => '言語コードを en または hi などの言語コードを入力します。';

  @override
  String get mobileReload => 'リロード';

  @override
  String get mobileEnterYourName => '名前を入力する';

  @override
  String get mobileEnterCallingCode => 'コードを呼び出す。';

  @override
  String get mobileValidMobile => '正規の携帯電話番号を入力します。';

  @override
  String get mobileSaveProfile => 'プロフィール保存';

  @override
  String get mobileDisplayPreferences => '表示の好み';

  @override
  String get mobileDateFormat => '日付形式';

  @override
  String get mobileTimeFormat => '時刻形式';

  @override
  String get mobileDistanceUnit => '距離ユニット';

  @override
  String get mobileTextDirection => '文字の方向';

  @override
  String get mobileTimeOffset => 'タイムゾーンオフセット';

  @override
  String get mobileLanguageCode => '言語コード';

  @override
  String get mobileSavePreferences => '保存 偏好';

  @override
  String get mobileProofAccountChanged => 'アカウントアクセスが変更になりました。この旅行証明書を再開します。';

  @override
  String get mobileActivity => '活動';

  @override
  String get mobileAllStatuses => 'すべてのステータス';

  @override
  String get mobileApproximateRoute => 'おおよその停車順 • 番号付き停車地点';

  @override
  String get mobileAttention => '注意点';

  @override
  String get mobileChooseRoute => 'コースを選択';

  @override
  String get mobileValidSchedule => '適切なスケジュールを選択します。';

  @override
  String get mobileValidStartTime => '適切なスタート時間を選択します。';

  @override
  String get mobileChooseVehicle => '車両を選択';

  @override
  String get mobileChooseVehicleRoute => '車両とルートを選択します。';

  @override
  String get mobileChooseEligibleVehicle => '適切な車両を選択';

  @override
  String get mobileEndDateAfterStart => '開始日または開始日以降の終了日を選択します。';

  @override
  String get mobileChooseWeekday => '曜日を 1 つ以上選んでください。';

  @override
  String get mobileChooseDate => '選択日付';

  @override
  String get mobileChooseDateRange => '選択日時範囲';

  @override
  String get mobileChooseDay => '選択日';

  @override
  String get mobileMultiDayHelp => '複数の日程の旅行の開始と終了日および時間を選択します。';

  @override
  String get mobileFutureDate => '今日か後日を選択します。';

  @override
  String get mobileCompleted => '完了';

  @override
  String get mobileCompletionAfterStart => '完成は開始後でなければなりません。';

  @override
  String get mobileCreateRouteFirst => '計画を始めるためのルートを作成します。';

  @override
  String get mobileCreateSchedule => 'スケジュール作成';

  @override
  String get mobileCreateTrip => 'トリップ作成';

  @override
  String get mobileDeleteSchedule => 'スケジュール削除';

  @override
  String get mobileDiscardChanges => '変更解除';

  @override
  String get mobileDiscardTrip => 'トライアル変更は?';

  @override
  String get mobileEditRecurring => 'Edit 繰り返しスケジュール';

  @override
  String get mobileEditSchedule => 'Edit スケジュール';

  @override
  String get mobileEndDate => '終日 デート';

  @override
  String get mobileEndSchedule => '終盤スケジュール';

  @override
  String get mobileEndTime => 'End 時刻';

  @override
  String get mobileEndTimeAfterStart => '終了時間は開始時より遅くなければなりません。';

  @override
  String get mobileEndsOptional => '終了(オプション)';

  @override
  String get mobileTripTitleLength => '2〜120文字のタイトルを入力します。';

  @override
  String get mobileAtLeastTwo => '最低2文字を入力する';

  @override
  String get mobileAtLeastThree => '最低3文字入力';

  @override
  String get mobileExpandRoute => '拡張マップ';

  @override
  String get mobileFitRoute => '適当な道';

  @override
  String get mobileNoGpsPlanning =>
      'GPS つながっていない。旅行は計画できますが、ライブ・トラッキングはご利用いただけません。';

  @override
  String get mobileKeepEditing => '編集を続ける';

  @override
  String get mobileKeepSchedule => 'スケジュールを維持';

  @override
  String get mobileLastKnownPosition => '最新の車両位置';

  @override
  String get mobileLatestStart => '最新スタート時間';

  @override
  String get mobileNextMonth => '来月';

  @override
  String get mobileNoEligible => '資格のある車両は利用できません。';

  @override
  String get mobileNoEligibleHelp =>
      '資格のある車両は利用できません。計画する前に、アクティブなドライバーをアクティブな車両に割り当てること。';

  @override
  String get mobileNoRecordsView => 'この視点の記録はありません。';

  @override
  String get mobileNoRouteGps => 'この旅行のためのルートまたは GPS 座標はありません。';

  @override
  String get mobileStopsWithoutGeometry =>
      'ナンバーバード・ステップ • Route geometry unavailable';

  @override
  String get mobilePause => '一時停止';

  @override
  String get mobilePlanTrip => 'プラントリップ';

  @override
  String get mobilePlannedNumbered => '予定ルート • 数えられた停留所';

  @override
  String get mobilePreviousMonth => '前月';

  @override
  String get mobileReasonRemark => '理由 / コメント';

  @override
  String get mobileRecurring => '繰り返し';

  @override
  String get mobileRecurringSchedule => '繰り返しスケジュール';

  @override
  String get mobileRecurringActions => '繰り返し行われるスケジュール';

  @override
  String get mobileRefreshPlanning => 'Refresh Planning オプション';

  @override
  String get mobileRefreshSchedule => '編集する前にこのスケジュールを更新してください。';

  @override
  String get mobileRemarkOptional => 'コメント(オプション)';

  @override
  String get mobileRemoveEndDate => '終了日を削除';

  @override
  String get mobileRepeatOn => '繰り返し';

  @override
  String get mobileResume => '概要';

  @override
  String get mobileRoute => 'ルート';

  @override
  String get mobileRunning => '走行中';

  @override
  String get mobileSaveShareProof => 'Save or share 証拠';

  @override
  String get mobileSaveSchedule => 'スケジュール保存';

  @override
  String get mobileSchedule => 'スケジュール';

  @override
  String get mobileScheduleSaved => 'スケジュール保存';

  @override
  String get mobileSearchRoutes => '検索ルート';

  @override
  String get mobileSearchVehicleDriver => '検索車両、プレートまたはドライバー';

  @override
  String get mobileSkipDates => 'Skip デート(オプション)';

  @override
  String get mobileSkipDatesRange => 'Skip デートは、スケジュールの日付範囲内でなければなりません。';

  @override
  String get mobileStartTime => '開始 時刻';

  @override
  String get mobileStarts => 'スタート';

  @override
  String get mobileStatus => 'ステータス';

  @override
  String get mobileSubmittedProofs => '提出された証拠';

  @override
  String get mobileAnyTimeDay => 'ドライバーは、選択した日付でいつでも出発できます。';

  @override
  String get mobileStartWindowHelp =>
      'ドライバーはこの時間ウィンドウでスタートすることができます。窓の終わりは、旅行終了時間ではありません。';

  @override
  String get mobileRequestFailed => '申請は完了できませんでした。リフレッシュして、もう一度試してみてください。';

  @override
  String get mobileRouteUnavailable =>
      '保存されたルートは、プランニングでは利用できません。ルートをリフレッシュし、再度試してみてください。';

  @override
  String get mobileAccountTimeHelp => '旅行は、アカウントタイムゾーン内の特定の時間に始まります。';

  @override
  String get mobilePdfPreviewFailed =>
      'PDFは予想がつかない。Save または Share を使用して、別のアプリで開きます。';

  @override
  String get mobileImagePreviewFailed =>
      'この画像は予想できませんでした。Save または Share を使用して、別のアプリで開きます。';

  @override
  String get mobileToday => '今日';

  @override
  String get mobileTripCreated => 'TRIP 作成';

  @override
  String get mobileTripDetails => 'トリップ詳細';

  @override
  String get mobileTripRoute => 'TRIP ルート';

  @override
  String get mobileTripTitle => 'TRIPタイトル';

  @override
  String get mobileProofShareFailed => 'この証拠を共有することはできません。再度お試しください。';

  @override
  String get mobileUnavailableVehicles => '未使用車両';

  @override
  String get mobileMaxSkipDates => '利用日数 100 Skip Dates';

  @override
  String get mobileRemarkLength => 'コメントに最大600文字を使用する。';

  @override
  String get mobileValidDates => '正しい日付を YYYY-MM-DD 形式で使用する';

  @override
  String get mobileVehicleGpsPosition => '車両GPS';

  @override
  String get mobileVehicleDriver => '車とドライバー';

  @override
  String get mobileVehicleRoute => '車両と路線';

  @override
  String get mobileViewTrip => 'トリップ見る';

  @override
  String get mobileDatesPerLine => 'YYYY-MM-DD, one date per line ページあたり1日';

  @override
  String get mobileDiscardPlanningHelp =>
      '保存されていないプランの変更は失われるでしょう。保存されたルートは引き続き利用可能になります。';

  @override
  String mobileTimesTimezone(Object timezone) {
    return '使用時間 $timezone';
  }

  @override
  String mobileStopsCount(Object count) {
    return '$count ストップ';
  }

  @override
  String mobileTripsCount(Object count) {
    return '$count トリプル';
  }

  @override
  String mobileLoadMoreCount(Object loaded, Object total) {
    return 'もっと見る($total件中$loaded件)';
  }

  @override
  String mobileScheduledDate(Object date) {
    return '出演者:$date';
  }

  @override
  String mobileEndsDate(Object date) {
    return '終了:$date';
  }

  @override
  String mobileNextDate(Object date) {
    return '次へ: $date';
  }

  @override
  String mobileGpsStatus(Object status) {
    return '車両 GPS: $status';
  }

  @override
  String mobileLastPosition(Object date) {
    return '最終回: $date';
  }

  @override
  String mobileActualDistance(Object distance) {
    return '現行距離: $distance km';
  }

  @override
  String mobileTripScore(Object value) {
    return 'トリップスコア:$value';
  }

  @override
  String mobileStopsProgress(Object completed, Object total) {
    return '$completed/$total ストップ';
  }

  @override
  String mobileScheduleAction(Object action) {
    return '$action 再生の日程';
  }

  @override
  String get dateRangeSelect => '日付範囲を選択';

  @override
  String get dateRangeChoose => '選択日 範囲';

  @override
  String get dateTimeRangeChoose => 'Date & Time Range を選択';

  @override
  String get dateRangeFrom => '開始';

  @override
  String get dateRangeTo => '終了';

  @override
  String get dateRangeSelected => '選択範囲';

  @override
  String get dateRangeStartTime => '開始 時刻';

  @override
  String get dateRangeEndTime => 'End 時刻';

  @override
  String get dateRangeSelectStartTime => 'スタート時間を選択';

  @override
  String get dateRangeSelectEndTime => '選択終了時間';

  @override
  String get dateRangeInvalidTime => '終了時間は開始時刻の後でなければなりません。';

  @override
  String get dateRangeCustom => 'コスモ';

  @override
  String get dateRangeLastHour => '最後の時間';

  @override
  String get dateRangeLast3Hours => '過去3時間';

  @override
  String get dateRangeLast6Hours => '過去6時間';

  @override
  String get dateRangeLast12Hours => '過去12時間';

  @override
  String get dateRangeLast24Hours => '過去24時間';

  @override
  String get dateRangeToday => '今日';

  @override
  String get dateRangeYesterday => '昨日';

  @override
  String get dateRangeThisWeek => '今週は';

  @override
  String get dateRangeLastWeek => '先週';

  @override
  String get dateRangeLast7Days => '最後の7日間';

  @override
  String get dateRangeLast30Days => '最後の30日間';

  @override
  String get apply => '適用';

  @override
  String get calendarToday => '今日';

  @override
  String get calendarPreviousMonth => '前月';

  @override
  String get calendarNextMonth => '来月';

  @override
  String get calendarExpiry => 'エクスピリット';

  @override
  String get legacyUi869d62ddcd => ' ボタンを起動させるために';

  @override
  String get legacyUi7f4f41c8c3 => '#RRGGBB';

  @override
  String get legacyUi9515360684 => '+ 新しいデバイスを追加';

  @override
  String get legacyUi6116c134de => '+ 新しいプランを作成';

  @override
  String get legacyUic10e9a1c41 => '+ 新規ユーザー作成';

  @override
  String get legacyUi5e9a7040e4 => '2 デジタル';

  @override
  String get legacyUia0483eec37 => '3 デジタル';

  @override
  String get legacyUi3994dbd48e => '6～35 キャラクター';

  @override
  String get legacyUi250e268e83 => '7～15 デジタル';

  @override
  String get legacyUie69a9a5ee9 => '7日間の使用';

  @override
  String get legacyUib8cee60c75 =>
      'サブユーザーは、アカウントに利用可能な機能とレポートのみを使用できます。設定とアカウントセキュリティは引き続き利用可能です。';

  @override
  String get legacyUif0ee13e963 => 'アクセス制限';

  @override
  String get legacyUi6e702cb4e0 => '会計の状態';

  @override
  String get legacyUi6d6eba9279 => 'アカウントアクセス';

  @override
  String get legacyUi82cf8a5fc7 => 'アカウント設定';

  @override
  String get legacyUi9beb96dac8 => '認知';

  @override
  String get legacyUibf539b1d10 => 'Acme Logistics Pvt. Ltd.';

  @override
  String get legacyUic3cd636a58 => 'アクション';

  @override
  String get legacyUia733b809d2 => 'アクティブ';

  @override
  String get legacyUi15cf579b89 => 'アクティブ期間';

  @override
  String get legacyUifaa171bc07 => 'アクティブ 車両';

  @override
  String get legacyUibde34d0278 => 'アクティブ ステータス';

  @override
  String get legacyUi14c5b09cd4 => '活動詳細';

  @override
  String get legacyUifbed23bc25 => 'アクティビティログ';

  @override
  String get legacyUie35effbf63 => '活動日程 範囲';

  @override
  String get legacyUicbd19b5c39 => '俳優';

  @override
  String get legacyUi7980ca2475 => '役者ユーザー';

  @override
  String get legacyUi4ac5084db4 => 'デバイスまたは SIM';

  @override
  String get legacyUiaa752d14b8 => 'ドライバーを追加';

  @override
  String get legacyUi224f2486e6 => '発明品追加';

  @override
  String get legacyUi1836b111cd => 'Meta Row を追加する';

  @override
  String get legacyUi31dd5bb29e => '新チーム追加';

  @override
  String get legacyUi47b2149c9c => 'プラン追加';

  @override
  String get legacyUic08d1e9d3f => 'センサー追加';

  @override
  String get legacyUi12071f1c87 => '新しいプランを追加したり、検索を変更したりします。';

  @override
  String get legacyUic0c181937e => '特性追加';

  @override
  String get legacyUi5367d642e2 => 'クレジット追加';

  @override
  String get legacyUi1fa55e4562 => 'Metadata ROW を追加する';

  @override
  String get legacyUi7be087b7a7 => '追加証明';

  @override
  String get legacyUib68734c259 => '追加';

  @override
  String get legacyUi41b5f2e6ae => '追加ノート';

  @override
  String get legacyUid5e920a5cb => 'アドレスライン';

  @override
  String get legacyUi7748043229 => '住所と地理の詳細';

  @override
  String get legacyUi4faa35048a => 'Admin Login リクエスト完了';

  @override
  String get legacyUi1eda23758b => '管理人';

  @override
  String get legacyUi3df513225f => '管理者が作った';

  @override
  String get legacyUif981236722 => '影響を受けた車両';

  @override
  String get legacyUib7fb586ff2 => '空港';

  @override
  String get legacyUi25f8c55de8 => 'アラーム';

  @override
  String get legacyUib5faca3a78 => '警報タイプ';

  @override
  String get legacyUic03d80790d => 'すべての認知';

  @override
  String get legacyUi0b313a76be => 'すべての国';

  @override
  String get legacyUiffeed47b5a => 'すべての提供者';

  @override
  String get legacyUi4745c5dce5 => '全時間';

  @override
  String get legacyUieb672cb3ba => 'すべてのタイプ';

  @override
  String get legacyUib4f25a1426 => 'すべてのユーザー';

  @override
  String get legacyUidd9eb32418 => 'すべて 車両';

  @override
  String get legacyUi060be00f4f => 'すべてのカテゴリ';

  @override
  String get legacyUi0aaede0bb1 => 'すべての通知は読み取りとしてマークされています。';

  @override
  String get legacyUi30c8a0fc9c => 'すべてのタイプ';

  @override
  String get legacyUice832d9b31 => 'すべてのユーザー';

  @override
  String get legacyUie512a2f10a => '歴史を許す';

  @override
  String get legacyUif8f993b052 => 'ルートの歴史へのアクセスを許可する。';

  @override
  String get legacyUi1ffee134b1 => '訪問者がデモワークスペースにログインできるようにします。';

  @override
  String get legacyUie5d30dc481 => '許容範囲:10～300';

  @override
  String get legacyUi22786d42cc => '高度';

  @override
  String get legacyUi43dc8532f7 => '金額';

  @override
  String get legacyUi76aa32f207 => '金額 *';

  @override
  String get legacyUia01154a861 => '金額超過';

  @override
  String get legacyUi7d66157b06 => '金額は 0.01 から 9999999.99 までの範囲でなければなりません';

  @override
  String get legacyUib34440b2cd => '金額 過剰';

  @override
  String get legacyUib757c50159 => '数値は最大2個のデシマル位置までサポートします';

  @override
  String get legacyUic8c3ba95bb => '支払いが可能になったときに分析が表示されます。';

  @override
  String get legacyUif6c665f4fe => '取引が利用可能になったときに分析が表示されます。';

  @override
  String get legacyUi6b2a78a8f7 => '適用 フィルター';

  @override
  String get legacyUi2444928438 => '割り当て';

  @override
  String get legacyUi561f6317fe => '運転手の指定';

  @override
  String get legacyUi3d2183f9ae => '選択された任務';

  @override
  String get legacyUi5e97289597 => 'ユーザー割り当て';

  @override
  String get legacyUib8db201262 => '車両配達';

  @override
  String get legacyUi20b5675c39 => '車両配達';

  @override
  String get legacyUic403a13c66 => 'このサブユーザーに1つまたは複数の車両を割り当てます。';

  @override
  String get legacyUie12261bf18 => 'ユーザーをこのドライバーに割り当てます。';

  @override
  String get legacyUi41c90cdeef => 'この車両にユーザーを割り当てます。';

  @override
  String get legacyUi32265d6dad => '基本的な通知を設定するための車両の割り当て。';

  @override
  String get legacyUi117326ffd2 => '車両を割り当て、期間通知を設定する。';

  @override
  String get legacyUi74dfd6593f => '車両を指定して、Geofence通知を設定します。';

  @override
  String get legacyUi8c6586176a => '超速通知を設定するための車両の割り当て。';

  @override
  String get legacyUi086854873d => 'ルート通知を設定するための車両の割り当て。';

  @override
  String get legacyUie24e824b68 => '割り当て';

  @override
  String get legacyUie94ba984c3 => '割り当てられた車両';

  @override
  String get legacyUie55df441e8 => '割り当て';

  @override
  String get legacyUi0c686b74d7 => '少なくとも5つのキャラクター。変更は監査中です。';

  @override
  String get legacyUi1afff0157c => 'アタック';

  @override
  String get legacyUi0c431f4969 => 'ファイル添付';

  @override
  String get legacyUi137135dbf6 => 'ファイルアタック';

  @override
  String get legacyUi2286866966 => 'URL は、まだ利用できません。';

  @override
  String get legacyUib6b6277691 => '付属パスは利用できません。';

  @override
  String get legacyUi1b30607d41 => '属性キーはユニークでなければなりません。';

  @override
  String get legacyUia6652617f2 => '属性';

  @override
  String get legacyUi7c62a14244 => '利用可能';

  @override
  String get legacyUicdc93143c6 => 'AVG';

  @override
  String get legacyUib1ff8731de => 'Avg 速度';

  @override
  String get legacyUi3e6e9b59e4 => 'トークンバック';

  @override
  String get legacyUib15950ccc9 => 'トークンバック';

  @override
  String get legacyUief5c48114b => 'バックアップチェック';

  @override
  String get legacyUidd96994d01 => 'バックアップ';

  @override
  String get legacyUi775fe0e609 => 'バックアップ/データ保存';

  @override
  String get legacyUi17ef50d8f8 => '銀行転送';

  @override
  String get legacyUi1007a1a728 => '銀行 ref / UTR / 取引 ID';

  @override
  String get legacyUi5be1ae92e8 => '銀行振込口座 / UTR / transaction ref';

  @override
  String get legacyUi6b57349e97 => 'URL ベースの設定';

  @override
  String get legacyUiaa2c96dacf => '基本';

  @override
  String get legacyUic73c27be48 => 'ドライバーログインの基本的なアカウント認証';

  @override
  String get legacyUi904d23cb6a => '新車の基本的な識別情報';

  @override
  String get legacyUi99613c74ce => 'ブロック済み';

  @override
  String get legacyUi584522b903 => 'ブランド&連絡先詳細';

  @override
  String get legacyUibfc8921ede => 'ブランド色';

  @override
  String get legacyUi54a2cf5e63 => 'ブラウザ';

  @override
  String get legacyUi73e0b16797 => 'ブラウザタブアイコン。ICO、PNG、またはSVG。マックス 2 MB';

  @override
  String get legacyUicfadbd7a57 => 'ゆうた';

  @override
  String get legacyUi42878ce3fa => 'CPUの使用';

  @override
  String get legacyUi37efa8a990 => 'カフェ';

  @override
  String get legacyUi26b937c51d => '更新申請のキャンセルは?';

  @override
  String get legacyUi84837a2168 => 'キャンセル要望';

  @override
  String get legacyUi2738a0a1db => '車両の詳細なしでコマンドをロードできません。';

  @override
  String get legacyUi4d4ce73b15 => 'カード';

  @override
  String get legacyUi758ec54e43 => 'キャッシュ';

  @override
  String get legacyUi6ccb60071b => 'カテゴリ';

  @override
  String get legacyUi49289db43e => 'パスワード変更';

  @override
  String get legacyUi6fc0529f2d => '変形状態';

  @override
  String get legacyUica5df1dad1 => '選択日時 時間帯';

  @override
  String get legacyUid2174d8075 => 'Replay Range を選択する';

  @override
  String get legacyUi66542fe55c => 'プラン、登録日付、および5～500文字の理由を選択します。';

  @override
  String get legacyUi7db804aa37 => '車両、期限終了、共有オプションを選択します。';

  @override
  String get legacyUi037c5eba86 => '市区町村 (optional)';

  @override
  String get legacyUief153831d1 => '市区町村は必須です';

  @override
  String get legacyUi8da6bb0466 => '清掃完了';

  @override
  String get legacyUi381c4bf1d4 => 'クリアフィルター';

  @override
  String get legacyUicdb64ef80e => '明確な日付範囲';

  @override
  String get legacyUid3c69afc35 => '明確な日付';

  @override
  String get legacyUi1bf7452cd6 => '明確な expiry';

  @override
  String get legacyUi40b66a41b8 => '明確な expiry date';

  @override
  String get legacyUi92e60a4db3 => 'クリア リプレイ';

  @override
  String get legacyUi53dde4f2c0 => '顧客収入は、支払いが記録された後で表示されます。';

  @override
  String get legacyUide4e7f6fad => '閉鎖ドア';

  @override
  String get legacyUi3dc631324c => '地図近辺';

  @override
  String get legacyUid75dc68bbd => 'クラスター';

  @override
  String get legacyUiadac69379a => 'コード';

  @override
  String get legacyUiea6ac41a6a => 'コードは必要です。';

  @override
  String get legacyUi5b0f7590d0 => '集合';

  @override
  String get legacyUi8901895fb1 => 'コマンド';

  @override
  String get legacyUif7e08456d0 => 'コマンド詳細';

  @override
  String get legacyUi6c4cb3de03 => 'コマンドテキスト';

  @override
  String get legacyUibfed234d46 => 'コマンド 未使用';

  @override
  String get legacyUi45e5f3f72e => 'コマンド';

  @override
  String get legacyUi7a1994999d => '会社';

  @override
  String get legacyUi8599f5cc48 => '会社名';

  @override
  String get legacyUi1e5f7dc45c => '会社名';

  @override
  String get legacyUib55887f633 => '会社更新';

  @override
  String get legacyUi657063c67c => '会社更新';

  @override
  String get legacyUif1ab0a6f4e => '手動で完成';

  @override
  String get legacyUif14ebb39ce => 'Config バージョン';

  @override
  String get legacyUi755bea99c0 => 'Config 更新しました。';

  @override
  String get legacyUic69463a5a9 => '出発メール配信の設定';

  @override
  String get legacyUic2d404cb7b => 'パスワード確認';

  @override
  String get legacyUiea3723a45c => '増加するアクセス確認';

  @override
  String get legacyUi4a7c565d4c => 'パスワード確認';

  @override
  String get legacyUi5febc18b54 => '支払い確認';

  @override
  String get legacyUi05a7fffae1 => '支払いを受けた確認';

  @override
  String get legacyUi90d96c7cec => '確認用語';

  @override
  String get legacyUic2f9b7b489 => 'つながり';

  @override
  String get legacyUib37456c453 => 'コンタクト';

  @override
  String get legacyUicc11b3a28f => '文脈';

  @override
  String get legacyUi3cf29aa7f5 => '継続アイドル';

  @override
  String get legacyUic352b92e1f => '継続走行';

  @override
  String get legacyUi347d3dbf17 => '絶え間ない停滞';

  @override
  String get legacyUi49fdb038f4 => '視聴者が何を見るかをコントロールする。';

  @override
  String get legacyUi02c6c04dec => 'コピー KML';

  @override
  String get legacyUi44fe06869f => 'コピーヘッダー';

  @override
  String get legacyUi3a9d77c901 => '開けない URL';

  @override
  String get legacyUi0c09a7eccc => '接続を開くことができません。';

  @override
  String get legacyUif2344997aa => '文書を開くことができません。';

  @override
  String get legacyUi2209ab63ce => 'ファイルを開くことができません。';

  @override
  String get legacyUi5905ce4109 => 'ファイルを開くことができません。コピーリンク';

  @override
  String get legacyUi9b09f53bdd => 'リンクを開くことができません。';

  @override
  String get legacyUi72be0e8616 => 'ファイルを拾うことができません';

  @override
  String get legacyUi76e835f8c3 => 'ファイルを拾うことができません。';

  @override
  String get legacyUiaef46d6729 => '選択したファイルを読み取れない';

  @override
  String get legacyUi280c98ccef => 'フィルター国';

  @override
  String get legacyUi1c9a9315c9 => '国は必須です';

  @override
  String get legacyUid82b56cad9 => '進行方向';

  @override
  String get legacyUi6e157c5da4 => '作成';

  @override
  String get legacyUi318d1da4e0 => '作成Admin';

  @override
  String get legacyUi0a62dd4d37 => 'ドライバーを作成';

  @override
  String get legacyUie3429ab78d => '創造地質';

  @override
  String get legacyUidb7c457634 => '創作 POI';

  @override
  String get legacyUicdd060d443 => '価格計画作成';

  @override
  String get legacyUi5d16c5ffd7 => 'ユーザーの下に作成';

  @override
  String get legacyUiafe9a7ae15 => 'チケット作成';

  @override
  String get legacyUib25c91fe61 => 'ユーザー作成';

  @override
  String get legacyUi705b0946b2 => '車両作成';

  @override
  String get legacyUi22a6b9d964 => 'ウェブアプリケーションからダッシュボードを作成して、ここでそれを表示します。';

  @override
  String get legacyUi769479a4d5 => 'ライブ車両追跡を共有するための公開のトラックリンクを作成します。';

  @override
  String get legacyUi50aab1f7b5 => 'この車両のためのセンサーを作成します。';

  @override
  String get legacyUi0d2cd08b59 => '管理者作成';

  @override
  String get legacyUi6f876ff9c0 => '輸出する前に少なくとも1つのアイテムを作成します。';

  @override
  String get legacyUic42adee4d7 => 'デバイスを作成する このフォームを離れることなく';

  @override
  String get legacyUiaba922c9b5 => 'ドライバーを作成';

  @override
  String get legacyUi6efd8652f4 => 'ドライバーを作成し、割り当てられた車両、文書、ドライバーの活動を管理します。';

  @override
  String get legacyUiba98384ac3 => 'Geofence 通知を設定するために geofence を作成します。';

  @override
  String get legacyUif7b868f7d4 => 'カテゴリ、アイコン、色、および寛容の半径で興味のあるポイントを作成します。';

  @override
  String get legacyUie42ed33e33 => '価格設定の作成は、このフォームを離れることなく';

  @override
  String get legacyUie40f966076 => 'ルートラインを手動で作成するか、サポートされている場合のソースと目的地から。';

  @override
  String get legacyUi567e040ce2 => 'ルートの偏差通知を設定するためのルートを作成します。';

  @override
  String get legacyUica09bbf34d => 'サブユーザーを作成し、どの車両にアクセスできるかを制御します。';

  @override
  String get legacyUi3afcbed7e6 => 'チケット作成';

  @override
  String get legacyUibdbcfa0af0 => 'ユーザー作成';

  @override
  String get legacyUie7358de58e => '車両フォームを離れることなくユーザーを作成する';

  @override
  String get legacyUi505a950fbb => '車両作成';

  @override
  String get legacyUi1ef0c932b3 => '最初のドライバーを作成して、任務を開始します。';

  @override
  String get legacyUi7d3ca14313 => '最初の geofence を作成して、操作の境界を定義します。';

  @override
  String get legacyUi60a39e1fde => '最初の場所を作成して、操作ポイントを追跡します。';

  @override
  String get legacyUi4fbf4f09cd => '選択したアクセスを共有する最初のサブユーザーを作成します。';

  @override
  String get legacyUiaccf40c89b => '創造';

  @override
  String get legacyUia5682ef199 => '創造された: ';

  @override
  String get legacyUi5db1542e68 => '創設されたA';

  @override
  String get legacyUif1c69716be => '創設 at';

  @override
  String get legacyUidd097a2297 => '信頼性';

  @override
  String get legacyUi9f58b9e39b => '管理者が使用する認証番号は、OpenVTSにサインインします。';

  @override
  String get legacyUiec535bab6f => 'ユーザーが使用する認証番号は、OpenVTSにサインインします。';

  @override
  String get legacyUi8a45d339a6 => 'クレジット';

  @override
  String get legacyUic3dc6e3ef9 => 'クレジット、支払い、または請求の更新はここに表示されます。';

  @override
  String get legacyUibfac50d642 => 'クレジット';

  @override
  String get legacyUie070de2244 => '通貨';

  @override
  String get legacyUiea4b114ac6 => '現在の国';

  @override
  String get legacyUieeed986410 => '現行クレジット';

  @override
  String get legacyUibe1ac4e322 => '現在のステップ';

  @override
  String get legacyUi9c378938cd => 'コマンド Custom';

  @override
  String get legacyUi28be3fd018 => 'コードドメイン';

  @override
  String get legacyUif130609dfc => 'クイズ・レンジ';

  @override
  String get legacyUia9d9e61bf2 => '商品名(例えば「販売者」)';

  @override
  String get legacyUi0354c8896b => 'コードドメイン';

  @override
  String get legacyUi3a55eba66f => 'トップ > ドメインとブランドの色';

  @override
  String get legacyUi9f1d0368da => '顧客 expiry';

  @override
  String get legacyUi1588fe44aa => '顧客の期限';

  @override
  String get legacyUib13a49701d => '顧客更新要望';

  @override
  String get legacyUi0c919bd08d => '顧客サービス終了';

  @override
  String get legacyUidce04fd315 => 'クーデター…';

  @override
  String get legacyUi118de3988f => 'クーポン';

  @override
  String get legacyUi5c487cb2d8 => 'この範囲では、日々の収入ポイントは利用できません。';

  @override
  String get legacyUi99c0019cc6 => 'ダークロゴ';

  @override
  String get legacyUia167278399 => 'ダークロゴ更新';

  @override
  String get legacyUi2b197ef6be => 'データベースとライブテレメトリログはここに表示されます。';

  @override
  String get legacyUi6bb4b674b3 => '日付範囲';

  @override
  String get legacyUie3d06ca6a1 => 'タイム・レンジの日付';

  @override
  String get legacyUic65ea4ae01 => '日付範囲';

  @override
  String get legacyUi853aab7f56 => 'タイム / 時間';

  @override
  String get legacyUi842b7b5d71 => 'デート';

  @override
  String get legacyUi987b9ced08 => 'デイ';

  @override
  String get legacyUi82c29dd5fa => '昼/夜の比較';

  @override
  String get legacyUibfb1ba6e3e => 'デイ / ナイト ランジェ';

  @override
  String get legacyUicf558941e0 => '借金';

  @override
  String get legacyUibb3cec5175 => 'クレジットデュート';

  @override
  String get legacyUi6bccca646f => 'デュアル';

  @override
  String get legacyUi1dcab135ef => 'デュップ';

  @override
  String get legacyUi15462a4954 => 'ダブルイベントのデュアル';

  @override
  String get legacyUi6184deb041 => 'デフォルトプラン';

  @override
  String get legacyUiee1b9a9f23 => '口座の削除';

  @override
  String get legacyUie81c14c990 => 'ドライバーを削除';

  @override
  String get legacyUi749f8e14e3 => 'ユーザの下で削除';

  @override
  String get legacyUi0a0a90f6c5 => 'ユーザー削除';

  @override
  String get legacyUi4bcd1233a1 => 'アドミン エイド';

  @override
  String get legacyUi6fd38c1fb9 => '管理者 削除';

  @override
  String get legacyUie8df0b7902 => 'ドキュメントを削除?';

  @override
  String get legacyUi4ecae3e148 => 'ドキュメントを削除?';

  @override
  String get legacyUid1571af327 => '運転手の口座を削除';

  @override
  String get legacyUia34ada32da => 'センサーの削除';

  @override
  String get legacyUi1ce5593800 => 'この文書を削除する?';

  @override
  String get legacyUi6a58093cab => 'トレードリンクを削除';

  @override
  String get legacyUi9afe6c7b95 => 'ユーザー削除';

  @override
  String get legacyUif7ff7065a9 => '車両を削除';

  @override
  String get legacyUi441bda6cd8 => '削除';

  @override
  String get legacyUif7c094a571 => 'リリースされたROWS';

  @override
  String get legacyUic6bdaac949 => 'デリー';

  @override
  String get legacyUibc4f986ecb => '配達';

  @override
  String get legacyUi921a6f6b55 => '配達ログ';

  @override
  String get legacyUib2c4e6cb46 => 'デモログイン';

  @override
  String get legacyUi4675a25777 => 'デモログイン';

  @override
  String get legacyUi59013d16af => '要求または問題を説明する';

  @override
  String get legacyUi55f8ebc805 => '説明';

  @override
  String get legacyUi388de6fa3a => '説明 (optional)';

  @override
  String get legacyUi763630a9ce => '説明が必要です。';

  @override
  String get legacyUi8a96cce5e5 => '記述には少なくとも1文字または数字が含まれる必要があります。';

  @override
  String get legacyUidc3decbb93 => '詳細';

  @override
  String get legacyUia5a74a6df0 => 'デバイス';

  @override
  String get legacyUid69ba8a9eb => 'デバイス+SIM';

  @override
  String get legacyUic587837fda => 'デバイスIMEI';

  @override
  String get legacyUif59a7a21bb => 'デバイスインストール';

  @override
  String get legacyUi219288726d => 'この端末のみ';

  @override
  String get legacyUi554dd558bd => 'デバイス概要';

  @override
  String get legacyUi20d5df8b4a => 'デバイスタイプ';

  @override
  String get legacyUi30de920ef1 => '作成・選択されたデバイス';

  @override
  String get legacyUi3c47b57c83 => 'デバイス対応';

  @override
  String get legacyUi6d2870160a => 'デバイス 時刻';

  @override
  String get legacyUi21fe5a18d0 => 'デバイス 更新されました。';

  @override
  String get legacyUidf485c8713 => 'デバイス';

  @override
  String get legacyUibb73469225 => 'リンクを削除せずに無効にする。';

  @override
  String get legacyUid3e4b30e10 => 'リフレッシュ&Discard';

  @override
  String get legacyUi427dc4f0cd => '新しい管理者を解雇する';

  @override
  String get legacyUid1b8679c63 => '新規ユーザーを削除する';

  @override
  String get legacyUi6012a2d760 => '新車の廃棄?';

  @override
  String get legacyUifb0a3e6787 => 'ディスク使用';

  @override
  String get legacyUi70afe9eff3 => '解任';

  @override
  String get legacyUi515aa7ad86 => '指定された geofence コンテキストを表示します。';

  @override
  String get legacyUi37bbdde1a6 => '地図上に表示する Geofence boundaries';

  @override
  String get legacyUi2eebf5225a => '地図上に保存されたルートを表示';

  @override
  String get legacyUifb71a3779e => '距離の多様化';

  @override
  String get legacyUib3262ecb53 => '距離変動';

  @override
  String get legacyUiac3f0eb0ea => '距離 / 時間';

  @override
  String get legacyUi2c21f68832 => 'ドキュメント タイプ';

  @override
  String get legacyUi7615530d7a => 'URL は、まだ使えません。';

  @override
  String get legacyUi6dad05c10e => 'ドキュメント行動';

  @override
  String get legacyUibd9a0f027e => 'ドキュメント 削除されました。';

  @override
  String get legacyUi3859bdaa8c => '書類タイトル';

  @override
  String get legacyUi300b6ef0cd => 'ドキュメント タイプ';

  @override
  String get legacyUi9b10914d8b => 'ドメイン';

  @override
  String get legacyUifb349182fc => 'ドメイン&カラー';

  @override
  String get legacyUi8b58eea04e => 'ドメインとブランドの色が保存';

  @override
  String get legacyUi0ec2ae5cda => 'ドメイン、ロゴ、ファビコン、ブランドカラー';

  @override
  String get legacyUibfa50c7a38 => 'ドラッグ';

  @override
  String get legacyUi2e617aeb36 => 'サークル、多角形、直角、および線の境界を地図に描く。';

  @override
  String get legacyUid952b9d3da => '最初のルートコリージョンを描き、追跡を開始します。';

  @override
  String get legacyUi0ecf1d5bc0 => 'ドライブ';

  @override
  String get legacyUi845a6bd3ab => 'ドライバープロフィール';

  @override
  String get legacyUi450d68e4fe => 'ドライバーアクション';

  @override
  String get legacyUid1ba6aea38 => '運転手が割り当てた';

  @override
  String get legacyUifbaa386fbc => 'ドライバーの任務とプロフィール活動はこちらに表示されます。';

  @override
  String get legacyUi017bb97653 => 'ドライバーが作った';

  @override
  String get legacyUif8acdd5348 => 'ドライバーの作成またはドライバーの更新はここに表示されます。';

  @override
  String get legacyUib057fefdc2 => 'ドライバー 削除されました。';

  @override
  String get legacyUi63a7342acd => 'ドライバー 名前';

  @override
  String get legacyUi8d30cc59a1 => '運転手無しの不倫';

  @override
  String get legacyUia010b0a25f => 'ドライバー更新';

  @override
  String get legacyUifdd68e9960 => 'ドライバーワークスペース';

  @override
  String get legacyUi3d14659ca9 => 'ドリル';

  @override
  String get legacyUi87bd16c150 => 'ドライ・ラン完成';

  @override
  String get legacyUi91310be76f => 'ドバイ';

  @override
  String get legacyUi1370004da7 => '長さ';

  @override
  String get legacyUia051787af6 => '各ファイルは5MBまたはそれより小さい必要があります。';

  @override
  String get legacyUi9bb58b2d1b => '東方';

  @override
  String get legacyUi7de491bedc => 'Edit 会社';

  @override
  String get legacyUi5b7faa9d61 => 'EDIT デバイス';

  @override
  String get legacyUicf5ddc10b3 => 'ドライバーを編集';

  @override
  String get legacyUi13a7a7c3a7 => 'EDITプラン';

  @override
  String get legacyUicd280a41f7 => 'プロフィールを編集';

  @override
  String get legacyUi19d57bd021 => 'エディト SIM';

  @override
  String get legacyUi4a0fe224b9 => 'EDIT センサー';

  @override
  String get legacyUic8e262db5b => 'Edit ユーザ';

  @override
  String get legacyUi38a1cb0f89 => 'Edit チームメンバー';

  @override
  String get legacyUi0e457253ad => 'Edit ユーザー';

  @override
  String get legacyUib213eb6d7b => 'Edit 車両';

  @override
  String get legacyUid03750ccbf => 'Edit 会社';

  @override
  String get legacyUi15141eab3a => 'プロフィールを編集';

  @override
  String get legacyUi84add5b295 => 'メール';

  @override
  String get legacyUi5c10b588a9 => 'メール (optional)';

  @override
  String get legacyUi094f6a5934 => 'メールアドレスまたはユーザー名';

  @override
  String get legacyUi79d1feaf62 => 'メールの状態';

  @override
  String get legacyUia674e88b73 => '電子メール検証';

  @override
  String get legacyUic1feb155ec => 'デモログインの設定';

  @override
  String get legacyUi7cf7a0d02a => '公開署名の許可';

  @override
  String get legacyUif6321257f1 => 'この公開リンクをクリックしてください。';

  @override
  String get legacyUid093b28018 => 'リフレッシュ/Refresh';

  @override
  String get legacyUi0af149c2ed => '暗号化';

  @override
  String get legacyUic1f65ddb75 => 'エンジン';

  @override
  String get legacyUi49dda3d71a => 'エンジン時間';

  @override
  String get legacyUi4c9c7856d1 => '6 桁のコードを入力';

  @override
  String get legacyUibc96ad8350 => '最大2個の数値を含む数十桁を入力する';

  @override
  String get legacyUib0e59c93d7 => '適正な金額を入力します。';

  @override
  String get legacyUi6d59e6aee7 => '表記の理由を5～500文字入力';

  @override
  String get legacyUi571c7347b7 => '理由は5～500文字の表記です。';

  @override
  String get legacyUi18b809c9fb => 'コマンドテキストを入力';

  @override
  String get legacyUid5cd51c7b9 => 'クレジット金額入力';

  @override
  String get legacyUibe7572b6c5 => '入国または領土';

  @override
  String get legacyUid148321ad7 => '6桁のコードを入力する';

  @override
  String get legacyUi0d639c50f1 => 'あなたに送った6桁のコードを入力します';

  @override
  String get legacyUi6d1e849865 => 'OTP 登録された連絡先に送信した番号を入力します。';

  @override
  String get legacyUied634c4edc =>
      'ログインするために使用した電子メールアドレスまたはユーザー名を入力します。アカウントが存在する場合は、時間限定のリセットリンクを送信します。';

  @override
  String get legacyUi1378167d52 => 'パスワードを入力する';

  @override
  String get legacyUib6334ab817 => 'あなたのユーザ名またはメールを入力する';

  @override
  String get legacyUic7fb317725 => 'Entity について';

  @override
  String get legacyUi04d694e298 => 'エンティティ ID';

  @override
  String get legacyUi948542c1d6 => 'エラー / Critical';

  @override
  String get legacyUic250d77524 => 'イベント詳細';

  @override
  String get legacyUi894b1c749d => 'イベントID';

  @override
  String get legacyUif8e451a5d0 => 'イベント未公開';

  @override
  String get legacyUief09596668 => 'デモ出場';

  @override
  String get legacyUia689a999a5 => '終了';

  @override
  String get legacyUib98d67213b => 'エクスピア';

  @override
  String get legacyUi57fe01159c => '期限終了日(オプション)';

  @override
  String get legacyUi1275b51587 => '期限日/時間';

  @override
  String get legacyUi6b440cd506 => '期限 期限';

  @override
  String get legacyUic9f6710324 => '将来の期限は必ず存在する。';

  @override
  String get legacyUif3e4fadb9e => 'エクスポート';

  @override
  String get legacyUi416a52a386 => 'エクスポート KML';

  @override
  String get legacyUi09b28aeb8d => 'FCMトークン';

  @override
  String get legacyUic2bf1a9df5 => 'FCMトークン 最後の10';

  @override
  String get legacyUi82da67b211 => 'フェイスブック';

  @override
  String get legacyUi09fef5d8d9 => '失敗';

  @override
  String get legacyUid68666787d => '失敗テーブル';

  @override
  String get legacyUi706b9a59b6 => '都市を積み上げる失敗';

  @override
  String get legacyUi6eb9516fdf => '国を積み上げる失敗';

  @override
  String get legacyUi4bc4b2e555 => '詳細を載せないこと';

  @override
  String get legacyUia7bc426a05 => '車両の詳細を完全に記録できなかった。';

  @override
  String get legacyUia17267ffa7 => '国を積み上げる失敗';

  @override
  String get legacyUi6bb1f1d9fb => 'ステータスを更新に失敗しました';

  @override
  String get legacyUi1656649117 => '失敗';

  @override
  String get legacyUib7ef43c84d => '失敗コード';

  @override
  String get legacyUi41510b1b21 => '失敗メッセージ';

  @override
  String get legacyUi8db6a2f1d3 => '早い';

  @override
  String get legacyUiadc7ac2ae5 => '早い';

  @override
  String get legacyUib0f47aaf77 => 'ファビコン';

  @override
  String get legacyUi7d9baea15f => 'Favicon 更新';

  @override
  String get legacyUi2c3cafa4db => 'ファイル';

  @override
  String get legacyUi55fee60744 => 'URL ファイルは利用できません。';

  @override
  String get legacyUif76f22f075 => 'ファイルの最大限度は10MB。';

  @override
  String get legacyUi7e184124be => 'ファイルは必要です。';

  @override
  String get legacyUi36f2202687 => 'ファイルは10MBまたはそれより小さい必要があります。';

  @override
  String get legacyUi937fd74b36 => 'フィルター SIMカード';

  @override
  String get legacyUi15db08d15e => 'フィルター アクティビティログ';

  @override
  String get legacyUi582198fab2 => 'フィルター管理者';

  @override
  String get legacyUi9911a4c0ed => 'フィルター装置';

  @override
  String get legacyUi6a7fe2dc2c => 'ドライバーフィルター';

  @override
  String get legacyUi5439ccf95d => 'フィルター 地質';

  @override
  String get legacyUif1fe9835a2 => 'フィルターチーム';

  @override
  String get legacyUi8cfc14a859 => 'ユーザーフィルター';

  @override
  String get legacyUia9d1432d0d => '車両フィルター';

  @override
  String get legacyUiaa234fb61d => '火の基';

  @override
  String get legacyUib15839eae8 => 'ファイアベース初期化';

  @override
  String get legacyUi916a78d701 => 'まずは';

  @override
  String get legacyUic617ebad3b => 'テスト前に検証問題を修正する';

  @override
  String get legacyUi4d4e9621c4 => 'フリート ステータス';

  @override
  String get legacyUi1cc8d18151 => 'パスワードをお忘れですか？';

  @override
  String get legacyUibaa0e2872d => '無料サインアップクレジット';

  @override
  String get legacyUi236ddee138 => 'から Admin';

  @override
  String get legacyUi19fe826cc8 => 'メールから';

  @override
  String get legacyUi64346b483c => '氏名';

  @override
  String get legacyUi9f8ce19bf4 => '完全なアドレス';

  @override
  String get legacyUieeb692087d => '氏名';

  @override
  String get legacyUifcee5b52cc => 'GMT オフセット';

  @override
  String get legacyUi590df4df1f => 'GMT オフセットは +05:30 形式を使用する必要があります。';

  @override
  String get legacyUi0933ed5657 => 'GPS モデル';

  @override
  String get legacyUicbb0014411 => 'ガス駅';

  @override
  String get legacyUifc45f9b7a9 => '生成';

  @override
  String get legacyUi549f31c53e => '生成路線';

  @override
  String get legacyUidfde035f40 => '地理コード';

  @override
  String get legacyUi5cdf1dbd7e => '地質';

  @override
  String get legacyUic09b487feb => 'リプレイする';

  @override
  String get legacyUi5442e2b64f => 'GitHub について';

  @override
  String get legacyUi1efbf15894 => '低ジョームで近隣の車両をクラスターに集める';

  @override
  String get legacyUiac69db7d02 => '成長チャート';

  @override
  String get legacyUibc4359231d => 'ジム';

  @override
  String get legacyUifa8a6b01e3 => 'ヘッダーコピー';

  @override
  String get legacyUi071c1366b0 => 'より高い精度は、より多くのロックアップを使用します。';

  @override
  String get legacyUi90ccd64974 => '履歴';

  @override
  String get legacyUic3669ffe53 => '歴史には、生きた遠隔測定からIMEIを搭載した車両が必要です。';

  @override
  String get legacyUi8d4a22ea2b => '歴史的価値は数字ではない。';

  @override
  String get legacyUidbb927867e => '病院';

  @override
  String get legacyUi3960ec4ca5 => 'ゲスト';

  @override
  String get legacyUiadd03be31a => 'ホスト、ポート、暗号化';

  @override
  String get legacyUi9c4ba7d047 => 'ホテル';

  @override
  String get legacyUi1e3beed01c => '清掃前に歴史データが保存される期間はどのくらいですか。';

  @override
  String get legacyUi2635a51635 => '管理者はどのようにプラットフォーム上で識別されるか。';

  @override
  String get legacyUi0f053057ee => 'ユーザーはプラットフォーム上でどのように識別されるか。';

  @override
  String get legacyUi077f5f9dad => 'すでにリセットリンクがあります';

  @override
  String get legacyUibff7cfa991 => 'ICCID(オプション)';

  @override
  String get legacyUidc7458a51a => 'IMEI テレメトリログをロードするために必要なもの。';

  @override
  String get legacyUif4c88fb92e => 'IMEI 車両のイベントをロードするために必要なもの。';

  @override
  String get legacyUi7e77081c51 => 'IMEI コマンドを送るには必要なもの';

  @override
  String get legacyUif44426c787 => 'IMEI はこの車両では利用できません。ライブマップの概要のみを表示します。';

  @override
  String get legacyUi8a4b9cf4a9 => 'IMEI 行方不明';

  @override
  String get legacyUi11da2cb7f0 => 'IMSI (オプション)';

  @override
  String get legacyUi716f63b96e => 'アイコン';

  @override
  String get legacyUi7e5a975b6a => 'アイデンティティ';

  @override
  String get legacyUi2d40c36445 => 'イグニッション';

  @override
  String get legacyUif2d738d99c => '炎の源泉';

  @override
  String get legacyUi4157fc56ab => '画像が広すぎる。マックス 2 MB';

  @override
  String get legacyUifcf7141427 => '画像が広すぎる。マックス 5 MB';

  @override
  String get legacyUieeec98db23 => '輸入 CSV';

  @override
  String get legacyUieebd26ef51 => '無効期限 - 48時間';

  @override
  String get legacyUi4b631f6984 => 'インフォ';

  @override
  String get legacyUi29981bf033 => 'この管理者アカウントに割り当てられた初期のクレジット残高。';

  @override
  String get legacyUi58984ab1ac => '初期クレジット';

  @override
  String get legacyUi5721bbef40 => 'インスタグラム';

  @override
  String get legacyUi9b5ca633e8 => '非正規口座の信用';

  @override
  String get legacyUi2ab95a4afe => '無効な管理者ID';

  @override
  String get legacyUicfa3e9c7e1 => '創作した物件の記録';

  @override
  String get legacyUi32091e3797 => '発明の状態';

  @override
  String get legacyUia430dcf58c => 'ジェーン・スミス';

  @override
  String get legacyUi049874e4f7 => 'KML コピー へ Clipboard';

  @override
  String get legacyUi62fc561458 => '要求を続ける';

  @override
  String get legacyUic67dd20ee8 => 'キー';

  @override
  String get legacyUi52c4afe84f => 'ランドマークスタジオ';

  @override
  String get legacyUid1c69a859a => '最後の';

  @override
  String get legacyUi43df3046ba => '最後の変更';

  @override
  String get legacyUi7a78ad49d8 => '過去1ヶ月の収入';

  @override
  String get legacyUicec3d948d9 => '最後の支払い';

  @override
  String get legacyUiada1b72559 => '最後のチェック';

  @override
  String get legacyUi43dab84ff6 => '最後のログイン';

  @override
  String get legacyUib916a123cc => '先月の収入';

  @override
  String get legacyUi76c1ed9309 => '先週の';

  @override
  String get legacyUieb3a622ae8 => 'ラット / Long';

  @override
  String get legacyUi1e5421b5bc => 'ラット / LNG';

  @override
  String get legacyUidecd7ca800 => '最新';

  @override
  String get legacyUiefaed3a1b0 => '空のままにしておき、現在のパスワードを保持する';

  @override
  String get legacyUib8100f5ba8 => '図書館';

  @override
  String get legacyUi3229609e15 => 'ライセンス';

  @override
  String get legacyUi99929a05d8 => 'ライセンスブロック';

  @override
  String get legacyUi7452738cf9 => 'ライセンス発行';

  @override
  String get legacyUibbe96bcfaa => '使用許可';

  @override
  String get legacyUib957e7bd7b => '許可ブロック';

  @override
  String get legacyUiee92c8a4b6 => 'ライセンス';

  @override
  String get legacyUi6731d7cd1a => 'ライトロゴ';

  @override
  String get legacyUi6a1c6c8807 => 'ライトロゴ更新';

  @override
  String get legacyUi24d948e4bd => '制限';

  @override
  String get legacyUied1ed2b68d => 'コピーリンク';

  @override
  String get legacyUi36d1b59b88 => '車両を主なユーザー、GPSデバイス、および価格プランにリンクします。';

  @override
  String get legacyUi6b6390a441 => 'リンク';

  @override
  String get legacyUi4ac08d16b8 => '前のメッセージをロード';

  @override
  String get legacyUidfe60ca92e => 'ロード More';

  @override
  String get legacyUifc53db81a0 => 'サーバーからもっとアップロード';

  @override
  String get legacyUi949d7ee41c => '老後の荷物';

  @override
  String get legacyUi6db90a0ab6 => 'ロード';

  @override
  String get legacyUi326ad2f9f8 => '配送車両の充電';

  @override
  String get legacyUi8936529136 => '利用可能な車両の充電';

  @override
  String get legacyUi9f1e0ce448 => '文書のロード';

  @override
  String get legacyUide261e9b89 => 'ロードロゴ';

  @override
  String get legacyUi324989adf0 => 'センサーを読み込み中';

  @override
  String get legacyUid219c68101 => '場所';

  @override
  String get legacyUi2350df02c2 => 'Log 詳細';

  @override
  String get legacyUiaacbd6aa68 => 'ログ ID';

  @override
  String get legacyUia3d749050e => 'ユーザーとしてログイン';

  @override
  String get legacyUi31a519ee99 => 'ログイン、パスワード、またはアカウントの状態変更はここに表示されます。';

  @override
  String get legacyUi16b583cf21 => 'ログ 未利用';

  @override
  String get legacyUi4c57f0c88d => 'ロンドン';

  @override
  String get legacyUi3bf98fa618 => 'マーク・リース';

  @override
  String get legacyUia95e85aed5 => 'マックス';

  @override
  String get legacyUi35f72dc38d => 'Max 速度';

  @override
  String get legacyUi03a68b7d8b => 'メモリ使用';

  @override
  String get legacyUi68f4145fee => 'メッセージ';

  @override
  String get legacyUi54a144c1dd => 'メッセージディスパイ';

  @override
  String get legacyUi23b9e4546e => 'こちらから、フロートマネージャーにメッセージを送信します。';

  @override
  String get legacyUi8d546a6dea => 'ターゲット';

  @override
  String get legacyUi251edc0eb5 => 'メタデータ';

  @override
  String get legacyUic0b8960edf => 'コピーメタデータ';

  @override
  String get legacyUi7eb0cee888 => 'ミン';

  @override
  String get legacyUib6bcd4535a => '3 文字以上…';

  @override
  String get legacyUi925c181c00 => '最低6文字';

  @override
  String get legacyUi092f99ea11 => 'ミニ';

  @override
  String get legacyUib1d7024593 => 'モバイル';

  @override
  String get legacyUia0d9c28a1e => 'モバイル(オプション)';

  @override
  String get legacyUi5968acfb01 => '携帯番号';

  @override
  String get legacyUic242b24d94 => 'モバイルプレフィックス';

  @override
  String get legacyUi802cdad736 => 'モバイルPush';

  @override
  String get legacyUi00618b3856 => '通信に使われている電子メールと携帯電話。';

  @override
  String get legacyUi5d96299833 => '携帯電話番号(オプション)';

  @override
  String get legacyUi2ab961738f => 'モバイルプレフィックス';

  @override
  String get legacyUi90ee975346 => 'モバイルプレフィックス(オプション)';

  @override
  String get legacyUiaa6630b79b => 'モバイルPush登録が終了しました。';

  @override
  String get legacyUia1e34f9157 => 'もっとアクション';

  @override
  String get legacyUi86c0a35ec8 => '選択肢 もっと';

  @override
  String get legacyUi69d9f3e5ae => '美術館';

  @override
  String get legacyUi4ff2aa7688 => '僕のチケット';

  @override
  String get legacyUi2e65b706ae => '名前とコードが必要です。';

  @override
  String get legacyUi1eee3afea2 => 'ナビ開始';

  @override
  String get legacyUiccfb5f0286 => '新しいPOI';

  @override
  String get legacyUi4894cb39ee => '新しいパスワード';

  @override
  String get legacyUidcaa5db473 => '新しいチケット';

  @override
  String get legacyUib85e445f60 => '新ユーザー';

  @override
  String get legacyUia273c96341 => '新車';

  @override
  String get legacyUie0725b6664 => 'New ジオフェンス';

  @override
  String get legacyUif39fa269a9 => 'New ルート';

  @override
  String get legacyUi395e182389 => '新規ユーザーが登場する';

  @override
  String get legacyUi2213317245 => '新車が登場する予定です。';

  @override
  String get legacyUi4bfc194b68 => '次ページ';

  @override
  String get legacyUi1097b553dc => '夜の';

  @override
  String get legacyUi4276e6ab2a => 'データなし';

  @override
  String get legacyUi3de93f521b => 'デバイスなし';

  @override
  String get legacyUi79858167e6 => 'まだない時点で';

  @override
  String get legacyUia434e9985c => '提供者なし';

  @override
  String get legacyUi7094ba4f01 =>
      'アクティブな配属なし。新しいツアーは、ディスパッチがそれらを割り当てたときにここに表示されます。';

  @override
  String get legacyUia9206f399a => 'アクティビティログなし';

  @override
  String get legacyUi8bd5b910e5 => 'アクティビティログが見つかりません';

  @override
  String get legacyUic38a37a193 => 'あなたのフィルターに合致するアクティビティはありません。';

  @override
  String get legacyUibff9905096 => 'まだ活動記録されていません。';

  @override
  String get legacyUi0f5cca70f8 => '管理者が見つかりませんでした';

  @override
  String get legacyUi31d3df94ab => '管理人が見つかりませんでした。';

  @override
  String get legacyUic0d322c2b0 => '採用データなし';

  @override
  String get legacyUie5d64448e5 => '警報なし';

  @override
  String get legacyUi501176c9f8 => 'データ分析なし';

  @override
  String get legacyUi63f5349bb8 => '指定ユーザーなし';

  @override
  String get legacyUi852751d61f => '指定車両なし';

  @override
  String get legacyUi7546829892 => '請求活動が見つかりませんでした。';

  @override
  String get legacyUi657275c0c1 => 'この州には選択できる市区町村がありません';

  @override
  String get legacyUia130e0f01b => '歴史コマンドなし';

  @override
  String get legacyUi92db635f14 => 'まだコマンドなし';

  @override
  String get legacyUi14a4bfc72c => '今月は、ツアーが終わらない。';

  @override
  String get legacyUiee9c2e1df0 => 'コンフィギュアなし';

  @override
  String get legacyUic3017a3316 => 'まだ会話なし';

  @override
  String get legacyUic140165b8f => 'クレジット・ストーリーはまだありません。';

  @override
  String get legacyUic8114767e8 => 'デッキボード構成なし';

  @override
  String get legacyUi7be70212b0 => 'この範囲のための昼夜データはありません。';

  @override
  String get legacyUi2a4eb69350 => '詳細なし';

  @override
  String get legacyUi03ca0261ac => 'デバイスなし';

  @override
  String get legacyUi893d388d16 => 'この車両に指定された装置はありません。';

  @override
  String get legacyUi8386fe15ef => '文書なし';

  @override
  String get legacyUi017ce6604c => '文書アップロードなし';

  @override
  String get legacyUiec7eb3c93e => 'ドキュメント アップロードされました yet.なし';

  @override
  String get legacyUi54e1079e44 => 'まだ書類なし。最初のドキュメントをアップロードボタンを使用してアップロードします。';

  @override
  String get legacyUia419748e62 => '運転手の活動が見つかりませんでした。';

  @override
  String get legacyUi98e6629503 => 'ドライバーのドキュメントタイプは設定されていません。管理者に1つ追加してください。';

  @override
  String get legacyUi36f5cbf894 => 'ドライバーの書類なし';

  @override
  String get legacyUic5dc9718a6 => 'ドライバーなし';

  @override
  String get legacyUi7a127d70b3 => '運転手無し 可用';

  @override
  String get legacyUi9c8198d34d => '運転手が見つかりませんでした';

  @override
  String get legacyUi208ffc64d1 => 'イベント詳細が見つかりませんでした';

  @override
  String get legacyUiec11a02374 => '選択した日付範囲とフィルターのためのイベントは存在しません。';

  @override
  String get legacyUia48cbba615 => 'イベントが見つかりませんでした';

  @override
  String get legacyUi81ab95b9f0 => 'イベント未定';

  @override
  String get legacyUi774a252215 => 'ファイルが利用できません。';

  @override
  String get legacyUi35f65e1e57 => '地理的存在がありません。';

  @override
  String get legacyUi019549899f => 'まだ、地質はなし';

  @override
  String get legacyUi5358cec56d => '歴史のポイントなし';

  @override
  String get legacyUia0ed9c8031 => 'この範囲の歴史的なポイントはありません。';

  @override
  String get legacyUi8bf09d954a => '関連車両なし 可用';

  @override
  String get legacyUif48787eb30 => 'ロゴが見つかりませんでした';

  @override
  String get legacyUi6b68d448a0 => 'この車両のログはありません';

  @override
  String get legacyUic7462a9dac => 'まだログなし';

  @override
  String get legacyUi1db215fbaa => 'あなたの検索結果に合わない';

  @override
  String get legacyUia734fde29a => '合奏の時点でない';

  @override
  String get legacyUi2d928306c1 => '運転手の合併なし';

  @override
  String get legacyUid6e8839481 => '無地質の相性';

  @override
  String get legacyUif6830db2e7 => '合併ログなし';

  @override
  String get legacyUi748bd377da => 'レコードの合致なし';

  @override
  String get legacyUi6590e5eab8 => '合併ルートなし';

  @override
  String get legacyUid17e9558cf => '未使用者 Sub User';

  @override
  String get legacyUif1d8690cd7 => '合った車両が見つかりませんでした。別の検索やフィルターを試してみてください。';

  @override
  String get legacyUic04921f8d9 => 'まだメッセージなし';

  @override
  String get legacyUi2449a03436 => 'データモードなし';

  @override
  String get legacyUi50806db52e => '通知設定が見つかりません';

  @override
  String get legacyUic1f531f996 => '支払いが見つかりませんでした';

  @override
  String get legacyUiaf4a7f06d0 => '計画が見つかりませんでした';

  @override
  String get legacyUi4ae157aff3 => '最近の警報なし';

  @override
  String get legacyUi26776d0320 => '最近のユーザーなし';

  @override
  String get legacyUi42ec1ecf96 => '最新車両なし';

  @override
  String get legacyUi9833364a35 => '利用可能なルートはありません。';

  @override
  String get legacyUid233dd5d9f => 'まだ路線なし';

  @override
  String get legacyUic9bfb1492b => 'セキュリティ活動が見つかりませんでした。';

  @override
  String get legacyUid07b6b93d6 => '選択可能な車両なし';

  @override
  String get legacyUi5653bf7251 => 'この範囲のセンサーポイントはありません。';

  @override
  String get legacyUi1ef59c9c2b => 'センサーなし';

  @override
  String get legacyUi3c30b80f16 => 'この車両に設定されたセンサーはありません。';

  @override
  String get legacyUicbae766d34 => '設定活動が見つかりませんでした。';

  @override
  String get legacyUicd0c79d188 => '左の共有なし';

  @override
  String get legacyUi9eac2f6695 => 'この国には選択できる州がありません';

  @override
  String get legacyUid05ab60501 => 'データの状態なし';

  @override
  String get legacyUi4b78e836ec => '未使用ユーザー';

  @override
  String get legacyUib30adf9758 => '利用可能な Sub Users';

  @override
  String get legacyUi3a1fa8f145 => 'チームメンバーが見つかりませんでした';

  @override
  String get legacyUi12c6f10a41 => 'テレメトリック詳細が見つかりませんでした';

  @override
  String get legacyUi429d6e6ece => 'テレメトリックログが見つかりませんでした';

  @override
  String get legacyUiea04e18b66 => 'この範囲に上位資産はありません。';

  @override
  String get legacyUi48d2d8da35 => '取引なし';

  @override
  String get legacyUid60c045dd2 => '取引が見つかりませんでした';

  @override
  String get legacyUif794b6c6d1 => 'まだ取引はなし。';

  @override
  String get legacyUi8d92589518 => 'トレンドデータなし';

  @override
  String get legacyUi7d3e5f72b8 => 'この視点でトリップはしない。';

  @override
  String get legacyUib4c96ae04e => '未リンクユーザーが見つかりませんでした。';

  @override
  String get legacyUi4b3155e704 => 'リンクのないユーザーがあなたの検索に匹敵しない';

  @override
  String get legacyUid9c71203a5 => '選択した範囲の使用データはありません。';

  @override
  String get legacyUic4b060bd59 => 'ユーザーなし';

  @override
  String get legacyUi5cc2b29f54 => 'ユーザー指定なし';

  @override
  String get legacyUi3b614a59c7 => '利用可能なユーザーなし';

  @override
  String get legacyUi612eb3c64c => 'ユーザーが見つかりませんでした';

  @override
  String get legacyUie611ef5702 => 'ユーザーが見つかりませんでした。';

  @override
  String get legacyUif800dfd722 => '正しい GPS パスまたは停止マークは返されませんでした。';

  @override
  String get legacyUib96ee669b0 => '車の活動が見つかりませんでした。';

  @override
  String get legacyUi748eafd21d => '車両なし';

  @override
  String get legacyUi8fbc8deb7a => '現時点で地図上には車両が見えません。';

  @override
  String get legacyUi72ed5bbcdf => 'まだ配送された車両はありません。';

  @override
  String get legacyUi7223e6b8cb => '車両 assigned.なし';

  @override
  String get legacyUiac0e4dbd5b => '車両なし 可用';

  @override
  String get legacyUic578cfdbd5 => '車両が見つかりません';

  @override
  String get legacyUie1de5f8ce2 => '検索結果に合致する車両はありません。';

  @override
  String get legacyUia41b297cf1 => '週刊比較のデータはなし。';

  @override
  String get legacyUi35163920f3 => '構成された Widgets なし';

  @override
  String get legacyUi45e118d056 => '普通';

  @override
  String get legacyUif8e45b2be2 => '北方';

  @override
  String get legacyUi2c924e3088 => 'ノート';

  @override
  String get legacyUi2fd5716446 => 'メモ(オプション)';

  @override
  String get legacyUicf62dbc83d => 'メモ / Description';

  @override
  String get legacyUi3e56dbb775 => '注記 この文書について';

  @override
  String get legacyUi7faf33fcca => '輸出するものがない';

  @override
  String get legacyUi76544814eb => '通知活動';

  @override
  String get legacyUi4eb32de6c9 => '通知設定は、成功して保存されました。';

  @override
  String get legacyUi8ca2cb9290 => 'オドメーター';

  @override
  String get legacyUi6c3a72eaf6 => 'オフィス';

  @override
  String get legacyUi63f34dd211 => '老後';

  @override
  String get legacyUi35c5d4307a => '古いルーツ';

  @override
  String get legacyUi9f8f7411e8 => '選択された車両のうち1台または複数が無効である。';

  @override
  String get legacyUie81cd61ea1 => '割り当てられたユーザー車両のみが共有できます。';

  @override
  String get legacyUicf9b77061f => 'オープン';

  @override
  String get legacyUi8f5f529938 => 'オープン / Save';

  @override
  String get legacyUi55d00c31ab => 'オープン 車両';

  @override
  String get legacyUicc6b7ec50c => '失敗したライン CSV';

  @override
  String get legacyUi99bd9c01d7 => 'OpenVTS ニュース';

  @override
  String get legacyUic1b94f880c => 'オプション金額';

  @override
  String get legacyUi7afdcf3257 => 'オプションメール';

  @override
  String get legacyUic553137ef5 => 'オプションモバイル';

  @override
  String get legacyUi410d481882 => 'オプションノート';

  @override
  String get legacyUi4f8f9c2bba => '選択可能な受信またはノート';

  @override
  String get legacyUi3494a60f96 => 'オプションユーザ名';

  @override
  String get legacyUia493c04fb5 => '選択肢: 少なくとも3文字を入力';

  @override
  String get legacyUi6bf5da9c08 => '選択肢';

  @override
  String get legacyUidefe0db589 => '命令 by';

  @override
  String get legacyUi6e6a6f2086 => 'その他';

  @override
  String get legacyUi4bed336194 => '出力';

  @override
  String get legacyUi9e339da256 => '超速可能';

  @override
  String get legacyUi0efc2e6be4 => '概要';

  @override
  String get legacyUi3e90e4cbf4 => '所有権';

  @override
  String get legacyUi07afcc61d8 => 'パッケージタイプ';

  @override
  String get legacyUif92c24e8df => '公園';

  @override
  String get legacyUi07ba1bef85 => '党';

  @override
  String get legacyUi8be3c943b1 => 'パスワード';

  @override
  String get legacyUi408255ed02 => 'パスワード(オプション)';

  @override
  String get legacyUi092a16e7af => 'パスワード変更';

  @override
  String get legacyUi47fa528931 => 'パスワード変更';

  @override
  String get legacyUi3efdbb2011 => 'パスワード 更新されました!';

  @override
  String get legacyUi8ac0c75d5e =>
      'メールから完全なリセットリンクまたはトークンを貼り付けます。リセットリンクは、一度使用し、自動的に終了します。';

  @override
  String get legacyUi5616b61bb7 => 'パラシュタイン JSON';

  @override
  String get legacyUif8c3596eab => 'Payload は JSON オブジェクトでなければなりません。';

  @override
  String get legacyUi23b35c414a => '支払い方法';

  @override
  String get legacyUi670d2a76c7 => '支払い方法 *';

  @override
  String get legacyUi662210d869 => '支払い方法 破損';

  @override
  String get legacyUia629fd8a2e => '支払いタイプ';

  @override
  String get legacyUi43f8c9c90f => '支払い活動はこちらで表示されます。';

  @override
  String get legacyUi8fbf2ec0dd => '支払い方法';

  @override
  String get legacyUi653c04fc42 => '支払い方法の分割は、この範囲では利用できません。';

  @override
  String get legacyUidbc3c0ca72 => '記録済み支払い';

  @override
  String get legacyUi197b45d161 => '支払い参考';

  @override
  String get legacyUi96f608c16c => '保留中';

  @override
  String get legacyUid1240d2832 => '失敗 / Failed';

  @override
  String get legacyUi9126c119ae => '待機支払い';

  @override
  String get legacyUib4ebfb2f75 => '待機支払い';

  @override
  String get legacyUi167a47ff3e => '実施 由';

  @override
  String get legacyUi1785713451 => '許可';

  @override
  String get legacyUid06d555709 => '許可';

  @override
  String get legacyUi1e99c04657 => '許可更新';

  @override
  String get legacyUi0219adf447 => '個人データと住所';

  @override
  String get legacyUib1b9e59387 => '個人情報';

  @override
  String get legacyUi77064d5265 => '電話';

  @override
  String get legacyUi26730cddc4 => 'ピーク CSV';

  @override
  String get legacyUif2c5ca7b8c => '郵便番号';

  @override
  String get legacyUifd25c49d56 => '郵便番号 (optional)';

  @override
  String get legacyUiae2f98a099 => 'プラン';

  @override
  String get legacyUiec0632cbbf => 'プラン名';

  @override
  String get legacyUi2b366a2f95 => 'プラン価格';

  @override
  String get legacyUi7f97f6a268 => '作成・選択されたプラン';

  @override
  String get legacyUi2db331cefa => 'プラス';

  @override
  String get legacyUi7d86677521 => 'プラス番号';

  @override
  String get legacyUia6b7aa4d9c => 'カード番号(オプション)';

  @override
  String get legacyUif2ce282e2d => 'プラス番号';

  @override
  String get legacyUi09d9c23846 => 'カード番号(オプション)';

  @override
  String get legacyUi123a7f2fcc => 'プラットフォーム';

  @override
  String get legacyUi16596c477e => 'プラットフォームの行動、サインアップ、地理コード、および保存。';

  @override
  String get legacyUid095e279b3 => '続ける前に、強調された項目を修正してください。';

  @override
  String get legacyUi51668149ea => '管理者を選択してください。';

  @override
  String get legacyUife035157cd => '港';

  @override
  String get legacyUi16c2eb4dbb => '港';

  @override
  String get legacyUib629d4165b => 'ポストコード / ZIP';

  @override
  String get legacyUib86b6a2b3b => '郵便番号(オプション)';

  @override
  String get legacyUi90eceb016c => 'プレフィックス';

  @override
  String get legacyUif1fbb2b43d => '予想';

  @override
  String get legacyUiba3e0b4a86 => '予告編更新';

  @override
  String get legacyUi81f547195b => '前のページ';

  @override
  String get legacyUi3e8248e32e => '価格';

  @override
  String get legacyUi15ac0c0a27 => '価格プラン';

  @override
  String get legacyUid3dcce7d10 => '主な色';

  @override
  String get legacyUi170f443f36 => '主なユーザー';

  @override
  String get legacyUia1055f11a9 => '主な色';

  @override
  String get legacyUic1ee865b42 => '主色(ヘックス)';

  @override
  String get legacyUi0554f68465 => '主なユーザー';

  @override
  String get legacyUi1e5947a051 => '主なユーザー、デバイス、車両タイプ、価格プランが必要です。';

  @override
  String get legacyUi886cbff9d9 => '優先度';

  @override
  String get legacyUi7e7302bb73 => 'プロフィールはまだアップされていません。';

  @override
  String get legacyUi5049e8f42b => 'プロフィール写真更新';

  @override
  String get legacyUi49ba5b4d7b => 'プロフィール設定不可能です';

  @override
  String get legacyUibcf7629607 => 'プロフィール 更新されました。';

  @override
  String get legacyUibda244507b => 'プロフィール、会社、または設定の変更はここに表示されます。';

  @override
  String get legacyUi204be1a53a => '企画';

  @override
  String get legacyUi5c620cdb78 => '証明タイプ';

  @override
  String get legacyUi1ed77c3f7f => 'プロトコル';

  @override
  String get legacyUi7ceee3f361 => 'プロバイダー';

  @override
  String get legacyUi767359109d => 'プロバイダー Ref';

  @override
  String get legacyUi8d80f9c731 => 'プロバイダーカバー終了';

  @override
  String get legacyUi8a87202949 => 'URL 公用語は使えません。';

  @override
  String get legacyUi411c13db3b => '公募と歓迎クレジット';

  @override
  String get legacyUicf0a64d03d => 'リフレッシュして、プロフィールを再度ロードしてみてください。';

  @override
  String get legacyUic8f58b21ae => 'リフレッシュするか、新しいドライバーを追加するために押す。';

  @override
  String get legacyUi011bc421c2 => 'リフレッシュするか、新しいサブユーザーを作成するために押す。';

  @override
  String get legacyUi6a599877d7 => 'ケータイ';

  @override
  String get legacyUia16c5bbe4b => '範囲';

  @override
  String get legacyUida433cd41e => 'RAW';

  @override
  String get legacyUice09c15f57 => 'ラウパック';

  @override
  String get legacyUia3ccb33027 => 'ラジオ';

  @override
  String get legacyUi2af51c3e17 => 'パスワードを再入力する';

  @override
  String get legacyUi852b438f91 => '読む';

  @override
  String get legacyUid14d593883 => '読書全';

  @override
  String get legacyUi00db810078 => '調整の理由';

  @override
  String get legacyUid4835a2d13 => '金額の過剰な理由(5～500文字)';

  @override
  String get legacyUi03c3ccd3ff => '最近の警報';

  @override
  String get legacyUi3abf211c93 => '最近の支払い';

  @override
  String get legacyUi93c62de33f => '最近のユーザー';

  @override
  String get legacyUi6b33999078 => '最近の車両';

  @override
  String get legacyUi790a1b9e7b => '最近のアクティビティは、バックエンドが返すときにここに表示されます。';

  @override
  String get legacyUic1541851a1 => '最近のサービス活動';

  @override
  String get legacyUi204110a010 => '最近のユーザーは、ダッシュボードの概要がそれらを返すときにここに表示されます。';

  @override
  String get legacyUida67fde0f7 => '最近の';

  @override
  String get legacyUi7df7c0bb40 => '受信メール';

  @override
  String get legacyUi8ee92c936a => '利用者/ユーザー';

  @override
  String get legacyUi6577ced3c0 => '記録支払い';

  @override
  String get legacyUib19313692e => '録音 by';

  @override
  String get legacyUi471b94d402 => 'やり直す';

  @override
  String get legacyUidb1c784524 => '参照';

  @override
  String get legacyUic9dc8442d5 => '参照 (optional)';

  @override
  String get legacyUie3039b8476 => '参照 (optional)';

  @override
  String get legacyUid8b2ee1dcd => 'マックス・ディレクションは200';

  @override
  String get legacyUi7a8e2a362c => '引用は100文字またはそれ以下でなければなりません。';

  @override
  String get legacyUi483e715402 => 'リフレッシュ管理者';

  @override
  String get legacyUif2b5787c06 => '更新 ダッシュボード';

  @override
  String get legacyUie75f05fced => 'ドライバーのリフレッシュ';

  @override
  String get legacyUiebbc55f9ce => '歴史のリフレッシュ';

  @override
  String get legacyUid0512701b2 => 'リフレッシュ・インベントリ';

  @override
  String get legacyUif6cf59106a => '更新メッセージ';

  @override
  String get legacyUid7cb2b4eea => 'Refresh Report オプション';

  @override
  String get legacyUi323540a087 => 'Refresh Settings を設定';

  @override
  String get legacyUiade15a52e2 => 'リフレッシュステータス';

  @override
  String get legacyUie4d3b8b5ff => 'リフレッシュチーム';

  @override
  String get legacyUi12f92ceb6e => 'チケットリフレッシュ';

  @override
  String get legacyUi3367ca735f => 'Refresh 取引';

  @override
  String get legacyUi892f6f322d => 'ユーザーのリフレッシュ';

  @override
  String get legacyUidf50facb6a => '車両のリフレッシュ';

  @override
  String get legacyUid42d9c1932 => 'リフレッシュ Widget';

  @override
  String get legacyUia844fcf834 => '登録';

  @override
  String get legacyUi9aba73febb => '登録したトークン 最終回 10';

  @override
  String get legacyUic498221a5a => '登録日時';

  @override
  String get legacyUi20e264f6a1 => '関連する停止';

  @override
  String get legacyUi62d14389b3 => 'ドキュメントタイプのリロード';

  @override
  String get legacyUia2653dac4a => '注目';

  @override
  String get legacyUie963907dac => '削除';

  @override
  String get legacyUi0fcc6594fc => '引っ張り除去';

  @override
  String get legacyUi48666118ca => 'メタデータのリリース';

  @override
  String get legacyUif96ba1e583 => '運転手の車両をこの車両から取り除くこと。';

  @override
  String get legacyUi0165f7088a => 'リニューアル';

  @override
  String get legacyUib219a06163 => '車両再生';

  @override
  String get legacyUi4913250b6c => '年度再開カバー';

  @override
  String get legacyUif192fe3e94 => '年間カバーの更新は?';

  @override
  String get legacyUi1cce449350 => '自動車を100台まで同時更新';

  @override
  String get legacyUi714c2b126f => '同時に100台まで車を再生する。';

  @override
  String get legacyUibb47b991fe => '更新要請';

  @override
  String get legacyUiac2377c0dd => 'スピード再生';

  @override
  String get legacyUi5cc45fda55 => '答えは会話が始まるときにここに表示されます。';

  @override
  String get legacyUid7a41420c8 => '回答は、チケット会話が始まるときにここに表示されます。';

  @override
  String get legacyUi1f21d9edca => '答えは長すぎる。';

  @override
  String get legacyUi4c7c79f6a9 => '返信メッセージが必要です。';

  @override
  String get legacyUic9e8dd4159 => '返信は成功して送りました。';

  @override
  String get legacyUi5ce1bacd48 => '返信送信';

  @override
  String get legacyUi49072e5767 => '答え(オプション)';

  @override
  String get legacyUi6e2c712363 => '報告の問題';

  @override
  String get legacyUi0ca4fce136 => 'レポートタイプ';

  @override
  String get legacyUi4857497af3 => 'リセットリンクを新規リセットする';

  @override
  String get legacyUida30a140cc => '車両の更新を求めているのか?';

  @override
  String get legacyUic26bf60fed => '要求';

  @override
  String get legacyUi1d3cb8a962 => 'コードの再生';

  @override
  String get legacyUi56553100b0 => 'フィルターのリセット';

  @override
  String get legacyUibb02ea158c => 'リンクまたはトークンをリセットする';

  @override
  String get legacyUi3ddc852b26 => '北の復活';

  @override
  String get legacyUi5c4bc97ee5 => 'パスワードをリセット';

  @override
  String get legacyUi4f21821190 => '答え';

  @override
  String get legacyUi966ea65ee9 => '回答 hex';

  @override
  String get legacyUi3585d7553d => 'レストラン';

  @override
  String get legacyUiab6d02bfbb => '管理者によって制限される';

  @override
  String get legacyUic7199d9e95 => '拘留';

  @override
  String get legacyUi9393bfa8e2 => '保留期間';

  @override
  String get legacyUibf1c27deea => '貨幣の再充電';

  @override
  String get legacyUi2e84dd3c7d => 'レトリ登録';

  @override
  String get legacyUic507a566fc => '反転地理コード精度';

  @override
  String get legacyUi7148d08646 => 'Ripple について';

  @override
  String get legacyUic3f104d136 => '役割';

  @override
  String get legacyUib1b392607d => '走る';

  @override
  String get legacyUi26c35575bf => 'ランニングセンサー';

  @override
  String get legacyUiba51f0a9fa => '歴史検索を実行';

  @override
  String get legacyUia84c30c93c => 'ランニングクリーン';

  @override
  String get legacyUibd4e4bc9f2 => 'SIM 番号';

  @override
  String get legacyUi135447fb8f => 'SIM たったひとり';

  @override
  String get legacyUi3454bbef7f => 'SIM プロバイダー';

  @override
  String get legacyUi0366e95ddf => 'SIM プロバイダー(オプション)';

  @override
  String get legacyUi4636ab9e9a => 'SIM 更新しました。';

  @override
  String get legacyUi12897d0b88 => 'SIM ステータス';

  @override
  String get legacyUi1f4f5e7e3c => 'SMTP ログインの口座';

  @override
  String get legacyUi7d08205aa6 => 'SMTP セーフセット';

  @override
  String get legacyUia70c3bcf1d => 'San Francisco';

  @override
  String get legacyUi340bbc7875 => '衛星';

  @override
  String get legacyUidb95397447 => '保存 .kml';

  @override
  String get legacyUifa2984b367 => '変更を保存';

  @override
  String get legacyUi78fe0922d6 => '会社を救う';

  @override
  String get legacyUic6606cd51c => 'セーフ Config';

  @override
  String get legacyUi909bf3e807 => 'プロフィール保存';

  @override
  String get legacyUif2f3d66a79 => '学校';

  @override
  String get legacyUid09c8bca28 => '検索結果 SIM件…';

  @override
  String get legacyUiabddbf1811 => '検索活動ログ…';

  @override
  String get legacyUi9a99566535 => '検索活動…';

  @override
  String get legacyUi1321daf435 => '指定ドライバーの検索結果';

  @override
  String get legacyUie6ac2b6800 => '指定された車両の検索';

  @override
  String get legacyUi3a97577679 => '利用可能なドライバーの検索';

  @override
  String get legacyUiacd1382ab4 => '利用可能な車両検索';

  @override
  String get legacyUi03ef7546a9 => '検索結果 IMEI…';

  @override
  String get legacyUia8854d5f97 => 'コード検索…';

  @override
  String get legacyUi411482b8e7 => '検索日時、活動、クレジット、車両…';

  @override
  String get legacyUi28abc0313d => '検索名';

  @override
  String get legacyUi28f3d064ea => '検索名またはカテゴリ';

  @override
  String get legacyUi4120e178da => '名前やプレートで検索…';

  @override
  String get legacyUibb6cfd804d => '名前、メールで検索…';

  @override
  String get legacyUi1c1d641fe8 => '検索名、プレート、IMEIまたはVIN';

  @override
  String get legacyUife32b8f32a => '検索結果、タイトル、IMEI…';

  @override
  String get legacyUibdc6551409 => '検索結果: 名前の通り、プレートVIN,IMEI,SIM…';

  @override
  String get legacyUiba20cfd893 => '検索・アドミンまたはアドミン…';

  @override
  String get legacyUi45b6baaad3 => '毎日記録を検索する…';

  @override
  String get legacyUie43926680a => '検索デバイスログ';

  @override
  String get legacyUi26eb1d222b => '検索デバイスタイプ…';

  @override
  String get legacyUi98110e65a0 => '検索ロードロゴ';

  @override
  String get legacyUi48225af1f4 => '検索ログ';

  @override
  String get legacyUi20f28ed35b => '検索名 IMEI, SIM, type';

  @override
  String get legacyUic60723c651 => '検索名、プレートまたはIMEI';

  @override
  String get legacyUi3dadc5cddf => '検索名、ユーザー名、メール、携帯電話、車両、プラットフォーム…';

  @override
  String get legacyUi0417c5f97b => '検索名、ユーザー名、メール、携帯電話…';

  @override
  String get legacyUi5196e5c8da => '住所や場所を探す…';

  @override
  String get legacyUic3290fb221 => '検索場所…';

  @override
  String get legacyUi60c8ce351b => '検索プラン、通貨、期間、価格…';

  @override
  String get legacyUie5483c71e7 => '検索プロバイダー…';

  @override
  String get legacyUi98e27d7b41 => '検索・参考、プロバイダー、対処相手…';

  @override
  String get legacyUidd77f6ecc1 => '検索参考、プロバイダー、ユーザー、車両';

  @override
  String get legacyUi0066a752cb => '名前の通り検索';

  @override
  String get legacyUi502e6eaf2c => 'センサーを検索';

  @override
  String get legacyUi0cfffb61af => 'センサーを検索…';

  @override
  String get legacyUi233ad2b14f => '検索対象、番号、状態';

  @override
  String get legacyUid320d41a03 => 'チケット検索';

  @override
  String get legacyUi65da39d5f0 => '取引の検索…';

  @override
  String get legacyUi25dfae4e3a => '検索トリプス';

  @override
  String get legacyUida80ead473 => '未使用ユーザーを検索する…';

  @override
  String get legacyUie5b2404515 => 'ユーザー、車両を検索…';

  @override
  String get legacyUi8cdc4c0930 => 'Usersを検索…';

  @override
  String get legacyUi2e4b72c10c => '検索車両';

  @override
  String get legacyUi1bd54471c2 => '車の検索イベント…';

  @override
  String get legacyUiba537c59ae => '検索車両、プラットフォーム、VIN, IMEI, SIM,ユーザー…';

  @override
  String get legacyUi4a54a9e6db => '検索車両、プレート、VIN, IMEI, SIM…';

  @override
  String get legacyUi5780b5d6bf => '車両を検索';

  @override
  String get legacyUi50efae1b5f => '車両検索名、プラン、プラン…';

  @override
  String get legacyUib09b43245d => '車両を検索…';

  @override
  String get legacyUif54fbca187 => '検索…';

  @override
  String get legacyUifaaee5e23e => '選択 SIM';

  @override
  String get legacyUi69cc521201 => '国を選択';

  @override
  String get legacyUi400a58f1cc => '歴史をロードする範囲を選択します。';

  @override
  String get legacyUie216b735f0 => 'まずはユーザーを選択します。';

  @override
  String get legacyUie965317576 => 'まずは車を選ぶ。';

  @override
  String get legacyUia72bd23c12 => '車両を選択し、止まる値段と日付時間帯を指定します。';

  @override
  String get legacyUi29c9360313 => '管理者選び';

  @override
  String get legacyUi8a152d2c3f => '少なくとも1台の再生可能な車両を選択する';

  @override
  String get legacyUi5573da8514 => '少なくとも one 車両を選択';

  @override
  String get legacyUi42303635fc => '市区町村を選択';

  @override
  String get legacyUi9915f6e5c2 => '色選び';

  @override
  String get legacyUia96ce92893 => 'コマンド Template';

  @override
  String get legacyUi59ee76bad1 => '国を選択';

  @override
  String get legacyUi74c388ab91 => '選択日時範囲';

  @override
  String get legacyUi46bfa11b12 => 'デバイスタイプを選択';

  @override
  String get legacyUidba2e6bd04 => 'ドキュメントタイプを選択';

  @override
  String get legacyUi386f8ba9d0 => '主なユーザーを選択';

  @override
  String get legacyUic7a9e8ea6a => '選定業者';

  @override
  String get legacyUib350802ae1 => '州を選択';

  @override
  String get legacyUi905d012288 => 'タイプを選択';

  @override
  String get legacyUib8a1d9de7d => 'ユーザー選び';

  @override
  String get legacyUie574e3a29d => '同じプラン通貨を持つ車両を選択';

  @override
  String get legacyUi07f0f61db9 => '選択したファイルは空です。';

  @override
  String get legacyUi9bc2575c39 => '送信';

  @override
  String get legacyUi0ad7c21624 => 'コマンド送信';

  @override
  String get legacyUi9b48248439 => '歴史を見るためのコマンドを送信する';

  @override
  String get legacyUi724aa54b02 => '車両に指示を送る。';

  @override
  String get legacyUic70a890d14 => 'メッセージ送信';

  @override
  String get legacyUia89d641794 => '要求を送る';

  @override
  String get legacyUib8ec554332 => 'リセットリンクを送信';

  @override
  String get legacyUi1aba33d6c2 => 'テスト送信';

  @override
  String get legacyUifc552c754d => 'テストメールを送信';

  @override
  String get legacyUi17b874d289 => '送信';

  @override
  String get legacyUi679e8f61b9 => '送信名';

  @override
  String get legacyUi73dcba5635 => 'センサーの歴史';

  @override
  String get legacyUia14460cfb3 => 'センサー歴史範囲';

  @override
  String get legacyUia9bc44292f => 'センサーアクション';

  @override
  String get legacyUi18d80b838f => 'センサーが消えた。';

  @override
  String get legacyUi711bf35988 => 'センサー';

  @override
  String get legacyUi48380dd0e2 => 'センサー不使用';

  @override
  String get legacyUi35f49dcfbf => 'セント';

  @override
  String get legacyUi2d7bb03171 => '送信コマンドとデバイス応答はこちらに表示されます。';

  @override
  String get legacyUi1d5d1effa9 => 'サーバーURL';

  @override
  String get legacyUif85e6f1bdc => 'サーバーのアップタイム';

  @override
  String get legacyUi10802e852c => 'サーバー 時刻';

  @override
  String get legacyUi7ef53dd844 => 'サービス終了は登録に従う必要があります。';

  @override
  String get legacyUi2ad34ef4cf => 'サービスプラン';

  @override
  String get legacyUi2bacd5f581 => 'サービス開始';

  @override
  String get legacyUiaa02a8d843 => 'エンジンタイムの設定';

  @override
  String get legacyUi837c0d47b5 => 'オドメーターセット';

  @override
  String get legacyUiaef97bb06a => '設定保存';

  @override
  String get legacyUi96a0dc481b => 'ショッピング';

  @override
  String get legacyUi5e65ca08ed => '短編タイトル';

  @override
  String get legacyUi4c742d5133 => '展示地形';

  @override
  String get legacyUi5abbf34ba3 => '歴史展示';

  @override
  String get legacyUi8268618610 => '走る車両の周りに動かされる脈拍を表示する';

  @override
  String get legacyUi25911d48e0 => 'もっと見せて';

  @override
  String get legacyUi50b47f1483 => 'ポイントの表示 関心マーク';

  @override
  String get legacyUib7f93469b9 => 'トレイル・ショー';

  @override
  String get legacyUi510904927e => '車両名を地図上のアイコンの隣に表示する';

  @override
  String get legacyUi6e61e47d5c => '暗い背景に表示します。PNG、JPG、SVG、WEBP に対応。上限 5 MB。';

  @override
  String get legacyUi39e4052ecf => '明るい背景に表示します。PNG、JPG、SVG、WEBP に対応。上限 5 MB。';

  @override
  String get legacyUi894bc414e6 => 'サインアップ';

  @override
  String get legacyUi69c2037890 => 'スキー・エンド';

  @override
  String get legacyUia8522e4c9d => '船出発';

  @override
  String get legacyUi33dcec9ce4 => 'ゆっくり';

  @override
  String get legacyUicf606d0913 => 'ゆっくり';

  @override
  String get legacyUi339c1ea94b => 'ソーシャル左翼';

  @override
  String get legacyUi3db7211438 => 'SIM カード';

  @override
  String get legacyUi66758a74bc => '黒い管理者';

  @override
  String get legacyUi3655295cb4 => '黒装置';

  @override
  String get legacyUi3a21e72182 => '黒いドライバー';

  @override
  String get legacyUi1e891a0102 => '黒チーム';

  @override
  String get legacyUi6d1ba980e8 => '黒ユーザー';

  @override
  String get legacyUi2512bda9e7 => '黒車両';

  @override
  String get legacyUi6da13addb0 => '源泉';

  @override
  String get legacyUi6ace449732 => '南部';

  @override
  String get legacyUi2d2cb022bc => '速度';

  @override
  String get legacyUi8a14aeec13 => 'スピードマルチレイヤー';

  @override
  String get legacyUid6a0aaa660 => 'スピード変動';

  @override
  String get legacyUi09a7707087 => '手動でスタート';

  @override
  String get legacyUi7e244fee11 => '開始時間は終了時刻より先になければなりません。';

  @override
  String get legacyUia725020675 => '州';

  @override
  String get legacyUi4e5c9805af => '州 (optional)';

  @override
  String get legacyUic01247416e => '州は必須です';

  @override
  String get legacyUiedde30a0b6 => 'ステータス ';

  @override
  String get legacyUia0539c7e7a => '状態配布はこの範囲では利用できません。';

  @override
  String get legacyUie4fe064446 => '停車時間（分）';

  @override
  String get legacyUif32715a2f1 => '停止マーク';

  @override
  String get legacyUi5ca845e914 => '街、建物、地域…';

  @override
  String get legacyUi4d08ec5874 => 'ストリップ';

  @override
  String get legacyUi8de713bd12 => 'ユーザーの下';

  @override
  String get legacyUi97a0373212 => 'ユーザー作成の下で';

  @override
  String get legacyUi5cae4f427b => 'ユーザーが削除した';

  @override
  String get legacyUi2cc74ff5c3 => 'ユーザー名の下';

  @override
  String get legacyUie44d50f72d => 'ユーザー更新の様子';

  @override
  String get legacyUibd3159ff21 => '主題は必要です。';

  @override
  String get legacyUi6844979e4f => 'テーマは少なくとも1文字または数字を含む必要があります。';

  @override
  String get legacyUid6981f7476 => 'サイン';

  @override
  String get legacyUia547aab586 => 'メール更新にサブスクリプト';

  @override
  String get legacyUid7932a2917 => '成功';

  @override
  String get legacyUib879505819 => 'チケットサポート';

  @override
  String get legacyUi848eed0fbd => 'タグ';

  @override
  String get legacyUi8c7e01ee22 => 'タグ(comma separated)';

  @override
  String get legacyUi1df356a49e => '地図をタップしたり、座標を入力してPOIを配置します。';

  @override
  String get legacyUi61ad50a9b9 => 'ターゲット';

  @override
  String get legacyUi78560d88ef => 'チームが活発に';

  @override
  String get legacyUid8f82f6030 => 'チーム活動';

  @override
  String get legacyUi8aef227384 => 'チームが無効に';

  @override
  String get legacyUi72df525608 => 'チームメンバーが創設。';

  @override
  String get legacyUi07fed9d9b3 => 'チームメンバー更新しました。';

  @override
  String get legacyUi0194c31b6d => 'Team Permissions Update';

  @override
  String get legacyUi6730423d83 => 'テレメトリック詳細';

  @override
  String get legacyUieef4095d19 => 'テレメトリックログ';

  @override
  String get legacyUif8d42e6122 => 'テレメトリック・デート・ランジェリー';

  @override
  String get legacyUi3ec1ae061c => '寺院';

  @override
  String get legacyUi7200f86ae5 => 'モバイルPushテスト';

  @override
  String get legacyUi8b9bbdf230 => '試験PUSH';

  @override
  String get legacyUi8135cd8fa3 => 'お客様は新規リクエストを作成できます。車両サービスは延長されていません。';

  @override
  String get legacyUidc46c2859b => 'リンクは自動的に終了します。';

  @override
  String get legacyUic77eaa41ef => 'この管理者が管理する組織は、OpenVTS で管理されます。';

  @override
  String get legacyUi461197e42e => 'このユーザーが所属する組織は、OpenVTS です。';

  @override
  String get legacyUia491398fbb => '概要の回答には、グラフポイントはまだ含まれていません。';

  @override
  String get legacyUi214cddfadb => '概要応答には、最近の車両はまだ含まれていません。';

  @override
  String get legacyUi9e4a7b1c4c => '許可カタログは利用できません。編集は障害者です。';

  @override
  String get legacyUiac4a475bbb => 'サーバーがサポートされていないライセンスカタログを返しました。編集は障害者です。';

  @override
  String get legacyUi8895c1d4b6 =>
      'アップロードは終了しましたが、新しいプロフィール写真はサーバーによって返されませんでした。';

  @override
  String get legacyUidbc2f6bd85 => '現在、警報は利用できません。';

  @override
  String get legacyUi9b519b14b9 => 'この日イベントはありません';

  @override
  String get legacyUi354cfe028c =>
      'これらの変更は、グローバルなアクセスを許可または削除します。このチームのメンバーに適用する?';

  @override
  String get legacyUi0f6cc3a89c => '今月';

  @override
  String get legacyUi77528c94d9 => '今年は';

  @override
  String get legacyUi951f495b34 => 'この行動は取り消すことができない。';

  @override
  String get legacyUi9b646010b8 => 'このファイルタイプは許可されていません。';

  @override
  String get legacyUi1b4785331d => '今月は';

  @override
  String get legacyUi0e606e3993 => 'この保存されたダッシュボードにはまだウィジェットがありません。';

  @override
  String get legacyUi1e191e95f4 => 'このチケットは閉鎖です。';

  @override
  String get legacyUi8866cb1e0a => 'これは、車両が適用される場合に1つの口座クレジットを使用します。';

  @override
  String get legacyUi7b72883e07 => '今週は';

  @override
  String get legacyUi261bd2f51b => 'チケット会話';

  @override
  String get legacyUie1b858991f => 'チケット作成';

  @override
  String get legacyUi61322c9a86 => 'チケット詳細';

  @override
  String get legacyUif1e8e34245 => 'チケット詳細は未提供';

  @override
  String get legacyUiaa27494c39 => 'チケットの更新状況';

  @override
  String get legacyUiedcd363083 => 'タイムアウト';

  @override
  String get legacyUi768e0c1c69 => 'タイトル';

  @override
  String get legacyUie39bf0152d => '今日の距離';

  @override
  String get legacyUif43482f042 => '今日は、エンゲー。時刻';

  @override
  String get legacyUi7adacb5405 => 'Toggle Status について';

  @override
  String get legacyUi6d91e0bb03 => '寛容さ';

  @override
  String get legacyUid1bbcb6c01 => '耐久性(メートル)';

  @override
  String get legacyUi63cfb27f40 => 'TOP 顧客';

  @override
  String get legacyUibc6debbc28 => 'TOP 実績資産';

  @override
  String get legacyUib25928c699 => '総合';

  @override
  String get legacyUia672e7faed => '完全エンジン。時刻';

  @override
  String get legacyUie9511a6560 => '総受付';

  @override
  String get legacyUia028fce203 => 'ユーザー全般';

  @override
  String get legacyUi5bcce6c936 => 'すべて 車両';

  @override
  String get legacyUi7b777b27e0 => 'エンジン時間総合';

  @override
  String get legacyUi8578188376 => '全ログ';

  @override
  String get legacyUi0538b10824 => 'トレイクリンク QR';

  @override
  String get legacyUi070fb0b6ea => 'トレイクリンク削除';

  @override
  String get legacyUief1f899cb2 => '取引詳細';

  @override
  String get legacyUi06d8ffe653 => '取引ID';

  @override
  String get legacyUi105b1510d9 => '取引活動は、利用可能な場合にここに表示されます。';

  @override
  String get legacyUid016e453e5 => '取引詳細';

  @override
  String get legacyUiab39260fea => '移行';

  @override
  String get legacyUic10d76c9a4 => '交通';

  @override
  String get legacyUie82c27ca1d => 'TRIP キャンセル';

  @override
  String get legacyUi4a9e77914e => '別の名前やレシピを試してみてください。';

  @override
  String get legacyUi4e653834fa => '別の検索やフィルターを試してみてください。';

  @override
  String get legacyUi39d6420eaa => '別の検索用語を試してみてください';

  @override
  String get legacyUi0ba628a33e => '別の検索用語を試してみてください。';

  @override
  String get legacyUi10239b38b5 => '現在のフィルターや検索クエリを調整してみてください。';

  @override
  String get legacyUi2253479cff => 'フィルターを調整してみてください。';

  @override
  String get legacyUie3f4c649b5 => '別の名前や番号を試してみてください。';

  @override
  String get legacyUi10f570e880 => 'フィルターや検索クエリを変更してみてください。';

  @override
  String get legacyUif28432df1f => 'フィルターを変えてみてください。';

  @override
  String get legacyUi3c86b09439 => '検索やフィルターを変更してみてください。';

  @override
  String get legacyUi0ba0bd18bf => '検索またはステータスフィルターをクリアする。';

  @override
  String get legacyUi7a2fe508f6 =>
      'リフレッシュしてみてください。この状況が続く場合、アカウントに通知の設定はまだありません。';

  @override
  String get legacyUia0b470cb00 => 'Twitter / X';

  @override
  String get legacyUi8981df4d6a => 'Twitter/X';

  @override
  String get legacyUi3deb745651 => 'タイプ';

  @override
  String get legacyUie298b0ec36 => 'タイプ ';

  @override
  String get legacyUi4b3072dd4e => 'コマンド Payload';

  @override
  String get legacyUi5712bb4ea1 => 'タイプ 手動';

  @override
  String get legacyUi968be8d576 => 'パスワードを変更できない';

  @override
  String get legacyUi1da33a6b30 => '都市を積み重ねることはできない。';

  @override
  String get legacyUia4c5468d38 => '会社の詳細を書くことができません。';

  @override
  String get legacyUicbae41853b => '選択肢の形式を表示できない';

  @override
  String get legacyUid06763ac1a => '国を積み上げることはできない。';

  @override
  String get legacyUia471ebf750 => 'ユーザーをリリースできない';

  @override
  String get legacyUibf0bc28bdb => '車両を積み上げることはできない。';

  @override
  String get legacyUid73d7a7c96 => 'オープン ファイル。できません';

  @override
  String get legacyUi8ace6e9280 => '画像ピクカーを開くことができません。';

  @override
  String get legacyUidcbaa0588e => 'この車両の航行をオープンできない。';

  @override
  String get legacyUi14fdbab84b => 'この接続を開くことができません。';

  @override
  String get legacyUia457295e9f => '選択した画像を読み取ることができません。';

  @override
  String get legacyUi9e97e5bfed => 'ユーザーをリフレッシュできない';

  @override
  String get legacyUi800f200671 => '状態を更新できない';

  @override
  String get legacyUice1c9c972b => 'チームメンバーの状態を更新できません。';

  @override
  String get legacyUib5f12c7d4f => 'チームメンバーの更新ができません。';

  @override
  String get legacyUia046b8ac56 => 'サーバーURLを更新できません。';

  @override
  String get legacyUi896bfd3a9a => '無所属';

  @override
  String get legacyUi7be6acc7f8 => '未使用ユーザー?';

  @override
  String get legacyUi05027a8753 => '未登録ユーザー';

  @override
  String get legacyUi2d5a96092e => '未指定車両';

  @override
  String get legacyUi39fc721248 => '元に戻す';

  @override
  String get legacyUice77c2f42c => 'ユニークなコード';

  @override
  String get legacyUif6b935ab33 => 'ユニット';

  @override
  String get legacyUi07b032b56f => '読まない';

  @override
  String get legacyUi100cb4d890 => 'サポートされていないファイルタイプ';

  @override
  String get legacyUicb9925a338 => 'サポートされていない形式。PNG、JPG、JPEGまたはWEBPを使用します。';

  @override
  String get legacyUi99974d3476 => 'サポートされていないウィジェット';

  @override
  String get legacyUieb27a190c0 => '未確認';

  @override
  String get legacyUi61dcf34e70 => '更新 パスワード';

  @override
  String get legacyUieae1f5caf5 => '更新状況';

  @override
  String get legacyUif2f8570ddd => '更新されました';

  @override
  String get legacyUi22714274a4 => '更新at';

  @override
  String get legacyUi8bdf057f91 => 'アップロード';

  @override
  String get legacyUi9e2628eec4 => 'ドキュメントをアップロード';

  @override
  String get legacyUidcad7d982a => '始めるためにドキュメントをアップロードします。';

  @override
  String get legacyUi73183a7050 => 'ドキュメントをアップロード';

  @override
  String get legacyUid714896782 => 'この車両のための書類をアップロードする。';

  @override
  String get legacyUi4b87ccd949 => 'ライセンスやアイデンティティの証明書のようなドライバーファイルをアップロードします。';

  @override
  String get legacyUi6aafa80cab => 'タイムアップ';

  @override
  String get legacyUif1f71137de => '強力でユニークなパスワードを使用する';

  @override
  String get legacyUid81b6af542 => '使用全';

  @override
  String get legacyUi5895bc72eb => '通貨、タイムゾーン、およびルーティングなどの地域のデフォルトに使用されます。';

  @override
  String get legacyUi81c9245d46 => 'ユーザーチケット';

  @override
  String get legacyUi81939432dd => 'ユーザーアクション';

  @override
  String get legacyUi0abfc13cb8 => 'ユーザー指定';

  @override
  String get legacyUi6188702f9e => 'User Created and Selected ユーザー作成と選択';

  @override
  String get legacyUi0ba72d0bce => 'ユーザー削除';

  @override
  String get legacyUi8fd72dd6f9 => 'ユーザーが必要';

  @override
  String get legacyUi5ed13310cc => 'ユーザーが必要です。';

  @override
  String get legacyUib0b238b57a => 'ユーザーの権限更新';

  @override
  String get legacyUia42cd2f9d5 => '未登録ユーザー';

  @override
  String get legacyUi2355aced23 => 'ユーザー更新';

  @override
  String get legacyUi84c29015de => 'ユーザー名';

  @override
  String get legacyUib1974b83bc => 'ユーザー名(オプション)';

  @override
  String get legacyUi2c7ab350b3 => 'メールアドレスまたはユーザー名';

  @override
  String get legacyUi73dbef356e => 'VIN(オプション)';

  @override
  String get legacyUi39852971ee => 'VIN 番号';

  @override
  String get legacyUia4aefa35c3 => '有効な';

  @override
  String get legacyUi8dce170de2 => '値';

  @override
  String get legacyUi7bac966778 => '車 / プラン';

  @override
  String get legacyUi43188a5960 => '車両イベント詳細';

  @override
  String get legacyUi2d80c33ed3 => '車両イベント';

  @override
  String get legacyUi4d461104bf => '車両 終了';

  @override
  String get legacyUi9e47ccbff4 => 'イベントをロードするには車両IMEIが必要です。';

  @override
  String get legacyUi2b51e72835 => '車両IMEIは、センサーを充電するために必要です。';

  @override
  String get legacyUief04c2235a => '車両IMEIは、電気測定ログをロードするために必要です。';

  @override
  String get legacyUi62dc158d0e => '車両ラベル';

  @override
  String get legacyUicb4e4154e4 => '車のターゲット';

  @override
  String get legacyUi92dc53a1bc => '車両 名前';

  @override
  String get legacyUi441399c250 => '車両選択';

  @override
  String get legacyUi2d6ca00998 => '車両タイプ';

  @override
  String get legacyUi5c931770ef => '車両行動';

  @override
  String get legacyUi6ac26355c9 => '車両の活動とシステムログはこちらに表示されます。';

  @override
  String get legacyUi4e4942337f => '車両と計画';

  @override
  String get legacyUi6ec60a25f7 => '車両指定';

  @override
  String get legacyUia31471cef9 => '車両の割り当てや車両更新はこちらに表示されます。';

  @override
  String get legacyUib7975a2537 => '車両 削除されました。';

  @override
  String get legacyUiff47117f38 => '車両の詳細';

  @override
  String get legacyUia1fbfba50c => '車両の詳細は未定です。';

  @override
  String get legacyUi79c500fa20 => '車両イベント日付 ランキング';

  @override
  String get legacyUie981db4fa0 => '車両イベントはこちらで開催します。';

  @override
  String get legacyUi7eefc642f4 => '車両グループ';

  @override
  String get legacyUi5cd0230ee5 => '車のIDがなくなった。';

  @override
  String get legacyUi39ea43c097 => '車両識別番号';

  @override
  String get legacyUida83429197 => '車両 名前';

  @override
  String get legacyUi750a5503ac => '車両位置';

  @override
  String get legacyUi40a1e7dd80 => '車両登録は利用できません。';

  @override
  String get legacyUi686853d97d => '車両再生支払い提出';

  @override
  String get legacyUie1071916e2 => '車両更新登録';

  @override
  String get legacyUibf31403ac2 => '車両範囲';

  @override
  String get legacyUi3c760a5151 => '車両サービス';

  @override
  String get legacyUi9aafada9ec => '車両の修理は不可能です。編集前にリロード。';

  @override
  String get legacyUia0d9ad9324 => '自動車サービス更新';

  @override
  String get legacyUi97d4120359 => '車両サービス';

  @override
  String get legacyUif9709ba7c4 =>
      '自動車のテレメトリックアップデートが進行中。手動完成は、現在の停留所のみで利用できます。';

  @override
  String get legacyUi9644381920 => '車両タイプ';

  @override
  String get legacyUi8b26242493 => '車両フィルター';

  @override
  String get legacyUi2a37343d0a => '未分類の車両';

  @override
  String get legacyUif28657d034 => '車両不利用';

  @override
  String get legacyUi917981e400 => '車両更新';

  @override
  String get legacyUi02236966b5 => '影響を受けた車両';

  @override
  String get legacyUi776abb6631 => '車両 assigned';

  @override
  String get legacyUi433457e28d => '車両は積載できませんでした。';

  @override
  String get legacyUi03128bed90 => '検証';

  @override
  String get legacyUiaed3b8c6a7 => 'チェック';

  @override
  String get legacyUidda6ac27b9 => 'チェック';

  @override
  String get legacyUi69bd4ef9fb => '表示';

  @override
  String get legacyUi5b9306d29c => '支払いを見る';

  @override
  String get legacyUie3c9374cd6 => 'すべてのトリプルを見る';

  @override
  String get legacyUib1614cb4e6 => '見る/ダウンロード';

  @override
  String get legacyUi1b6cc58781 => '重度による違反';

  @override
  String get legacyUi1fe59390ac => '視覚化';

  @override
  String get legacyUi4fc5a421da => '視聴者 admin';

  @override
  String get legacyUi1448afee1d => '運転手の目に見える';

  @override
  String get legacyUib60862f485 => '財布';

  @override
  String get legacyUic4fe2a7498 => 'ポッシュ WEB';

  @override
  String get legacyUi2e8a57cc5c => 'ウェブサイト';

  @override
  String get legacyUib32233ad82 => 'ウェブサイト URL';

  @override
  String get legacyUica976c5dc6 => '週刊比較';

  @override
  String get legacyUidd322f2dc7 => '西部';

  @override
  String get legacyUib336fc5587 => 'WhatsApp';

  @override
  String get legacyUi16ec75e229 => '受信者の方々が、入力箱で見るもの。';

  @override
  String get legacyUi682d44be54 => 'デバイスと';

  @override
  String get legacyUi0a58e1d0a2 => '返信書 書き込み';

  @override
  String get legacyUi126cd2cd36 => '返事書く…';

  @override
  String get legacyUib58c0082b4 => 'みなさん、捕まっている。';

  @override
  String get legacyUi558865a16f => 'YouTube について';

  @override
  String get legacyUid3639ca4df => 'あなたのアカウントには、このセクションを見る権限はありません。';

  @override
  String get legacyUice100fe123 => 'あなたの変化は失われるでしょう。この行動は取り消すことができない。';

  @override
  String get legacyUi9b3cbed5c4 => 'ズーム';

  @override
  String get legacyUi4fc05f2763 => 'Zoom in に';

  @override
  String get legacyUia4ae4b24a1 => 'Zoom Out';

  @override
  String get legacyUib6958e3c52 => 'apikey or username ユーザ名';

  @override
  String get legacyUib5f203a910 => 'シンデレ';

  @override
  String get legacyUif05135d639 => '保険、許可';

  @override
  String get legacyUid127ec8ef2 => 'jane@company.com';

  @override
  String get legacyUi216fb6179a => 'km/h, C, V';

  @override
  String get legacyUi7252f9e8d5 => '過去7日間';

  @override
  String get legacyUibbdead93fb => 'ライセンス、アイデンティティ、許可';

  @override
  String get legacyUid7cb0327fd => 'ライセンス、保険';

  @override
  String get legacyUica62660225 => 'noreply@example.com';

  @override
  String get legacyUid043e53c7d => 'ケイジ';

  @override
  String get legacyUi11c8ce1244 => 'recipient@example.com';

  @override
  String get legacyUi4b329f8934 => 'スピード、燃料';

  @override
  String get legacyUi65e012062c => 'support@example.com';

  @override
  String get legacyUi0bd41b4761 => '今月は';

  @override
  String get legacyUie92d4d638a => 'ワイ / MO';

  @override
  String get legacyUia126722ec0 => '注意が必要';

  @override
  String get legacyUi51eab2420d => 'ディスペッチャーアクション';

  @override
  String get legacyUi8bdea32153 => 'まだ活動なし。';

  @override
  String get legacyUi05e3a866c3 => 'スケジュールは保存されたが、一部の旅行は生成されなかった。';

  @override
  String get legacyUi2924d70976 => 'デートのみ';

  @override
  String get legacyUi63f39eeeb7 => '固定時間';

  @override
  String get legacyUi6930391c64 => 'タイムスロット';

  @override
  String get legacyUi601d153162 => '数日';

  @override
  String get legacyUif61eadaf15 => '進行中';

  @override
  String get legacyUia1bf92eff4 => 'キャンセル';

  @override
  String get legacyUic7dfb6f1d9 => '休憩';

  @override
  String get legacyUi90303d8df2 => '終わり';

  @override
  String get legacyUi59f1111618 => 'トリップ';

  @override
  String get legacyUi2b613fb829 => '任命なし';

  @override
  String get legacyUib564001a58 => '迷子';

  @override
  String get legacyUi736d1eee8e => '無活性車両';

  @override
  String get legacyUif4330844fd => '自動車免許証の取得をブロック';

  @override
  String get legacyUiabf81c35d4 => '運転手要請';

  @override
  String get legacyUi2c9c1f7914 => '未利用';

  @override
  String get legacyUi8e9f1d6e54 => '始まらない';

  @override
  String get legacyUi4310ed540c => '遅く';

  @override
  String get legacyUiaccac60339 => '運転手例外';

  @override
  String get legacyUi6b535fa681 => 'テレメトリなし';

  @override
  String get legacyUi38a9e21ed9 => '路線偏差';

  @override
  String get legacyUi1f5a1abf2f => '完全な';

  @override
  String get legacyUi5a436b7939 => '注記追加';

  @override
  String get legacyUi65c821a596 => 'ライブ';

  @override
  String get legacyUi189cc40c22 => '常に';

  @override
  String get legacyUi41c8e43d9e => '車両GPS';

  @override
  String get legacyUic1220e845b => '艦隊マネージャー';

  @override
  String get legacyUi601f5ff70b => 'システム自動化';

  @override
  String get legacyUi8b57ec8c92 => '創設された任務';

  @override
  String get legacyUi368e5b125f => '認定の任務';

  @override
  String get legacyUid00c8926f5 => 'トリップ・カースタート';

  @override
  String get legacyUic4b75c3924 => 'トリップ・カー完成';

  @override
  String get legacyUif98c835c4f => 'ドライバーのトリップ終了';

  @override
  String get legacyUi4bb573b356 => '車が来た止め方';

  @override
  String get legacyUi52cd528ad4 => '車の完成';

  @override
  String get legacyUicf338ebe5c => 'ドライバー終了';

  @override
  String get legacyUi7ef2940c95 => '路線移転開始';

  @override
  String get legacyUi55d93aed45 => '道路の脱線がクリア';

  @override
  String get legacyUi654c568718 => 'テレメトリックが始まらない';

  @override
  String get legacyUi66676d64b0 => 'テレメトリッククリーニングなし';

  @override
  String get legacyUi2a398797b5 => 'スピードアップ開始';

  @override
  String get legacyUif7d315eb62 => 'スピードクリーニング';

  @override
  String get legacyUia22d66c857 => '到着';

  @override
  String get legacyUi5a000ad7bd => 'スキー';

  @override
  String get legacyUi4028c0c8b4 => '未利用';

  @override
  String get legacyUi5f174de1cc => '証明';

  @override
  String get legacyUi4e91ee6122 => 'タイムゾーンアカウント';

  @override
  String get legacyUi4dda6a4505 => 'トリプス全般';

  @override
  String get legacyUi523baab918 => '来る';

  @override
  String get legacyUicc6e7b6a29 => '遅れ';

  @override
  String get legacyUie9fab1cf3a => 'タイムで完成したトリップ';

  @override
  String get legacyUibbb47a7157 => '時間の割合';

  @override
  String get legacyUi944b223791 => '距離 km';

  @override
  String get legacyUi7c9352eed6 => '短いメッセージは、現在のSMTP configを使用して送信されます。';

  @override
  String get legacyUid173234df0 =>
      'ACCとはWire/ACCの略。モーションとは、Motion Fallbackのことです。';

  @override
  String get legacyUi598ed2889b => 'アクセス許可';

  @override
  String get legacyUi9a6d95b0c5 => 'アクティブアカウント';

  @override
  String get legacyUi8d00c06a55 => '活動、車両イベント、およびテレメトリーログ';

  @override
  String get legacyUi61cc55aa04 => '追加';

  @override
  String get legacyUiee01d7c402 => '新しい管理者を追加';

  @override
  String get legacyUib9b1e23f27 => '新しいユーザーを追加';

  @override
  String get legacyUif2f8674f8a => '新車を追加';

  @override
  String get legacyUi23a75918ab => '養子縁組&成長';

  @override
  String get legacyUi80643ec204 => '進化清掃';

  @override
  String get legacyUicf963e5241 => '高度なフィルター';

  @override
  String get legacyUi3aea7b29d9 =>
      '高度なレポート機能は、公開デモでは利用できません。OpenVTS アカウントでログインして、フロートのレポートを実行し、ページを表示し、輸出します。';

  @override
  String get legacyUi056677c12f => 'セレブティーの警告';

  @override
  String get legacyUif89ae580e8 => 'すべての俳優';

  @override
  String get legacyUiaeae2d71be => 'すべての警報';

  @override
  String get legacyUic0e8e58c1a => 'すべての源';

  @override
  String get legacyUic1cbbe0c5d => '許容の偏差';

  @override
  String get legacyUi826499f6b1 => '年間カバーと顧客サービスは別途行います。';

  @override
  String get legacyUi40e69b5db3 => '指定車両';

  @override
  String get legacyUi6771ade6e8 => '添付ファイル';

  @override
  String get legacyUi52b258c824 => '問題を簡潔に説明し、必要に応じてファイルを添付します。';

  @override
  String get legacyUi2f3b5c55bc => 'ブラウザ';

  @override
  String get legacyUi00189ab9b2 => 'CSV 神殿';

  @override
  String get legacyUi19db82215d => 'パスワードを変更してアカウントのアクセスを確保します。';

  @override
  String get legacyUi3f657f29e6 => '新しいパスワードを選択する';

  @override
  String get legacyUicbd1538094 =>
      '車両の警告、超速イベント、および地形事故のイベントがどのようにあなたに届くかを選択します。';

  @override
  String get legacyUic7cd13c042 =>
      'このユーザーに利用可能なページやレポートを選択します。変更はまた、サブユーザーに提供できるアクセスを制限する。';

  @override
  String get legacyUibe10f5c042 =>
      'このメンバーが表示、編集、削除できるものを選択します。Ownは彼らのレコードに適用されます; Globalはあなたのアカウント全体に適用されます。';

  @override
  String get legacyUi7834f4a6f4 => 'この通知グループのアラートが送信される場所を選択します。';

  @override
  String get legacyUic23350ccde => 'コマンド詳細';

  @override
  String get legacyUib2c253ba1c => '下のセクションを完了します。必須の項目は星座 (*)で表示されます。';

  @override
  String get legacyUia2b4ac96b2 => 'サービス日付で完成したツアー。今後の課題はTripsで利用できます。';

  @override
  String get legacyUib3feb31fcb => 'あなたのレポートを設定';

  @override
  String get legacyUi878b163022 => 'クリーニング確認';

  @override
  String get legacyUi9041d3c666 => '管理者に連絡して車両を割り当てる。';

  @override
  String get legacyUi8e2fc0ffdc => 'コントロールされたアクセスでコンパクトなログインプロフィールを作成します。';

  @override
  String get legacyUi93c1ed632d => '地理的壁、興味のあるポイント、およびルートを作成し管理します。';

  @override
  String get legacyUie4781f0bde => '運用ルートのコロディーを作成し管理する。';

  @override
  String get legacyUi6571e94148 => '車両のリアルトラッキングのために安全な公開リンクを作成します。';

  @override
  String get legacyUie09271eeb7 => '創造された: ';

  @override
  String get legacyUidb0d2488de => '現在の任務';

  @override
  String get legacyUif8ece934c7 => '全日程の距離';

  @override
  String get legacyUicb47dca7e3 => '選択された範囲の日々の総数';

  @override
  String get legacyUi71d6e89bcc => '夜間運転の日';

  @override
  String get legacyUi2f3c38363d => 'POI リリース?';

  @override
  String get legacyUi30c6c6352a => 'ジオフェンスを削除';

  @override
  String get legacyUic6f82fca90 => 'ルートを削除';

  @override
  String get legacyUie543c4fd0c => 'デモワークスペース • Read-only';

  @override
  String get legacyUi50dd7fb720 => 'デバイス Config';

  @override
  String get legacyUi0cf40756a6 => '運用上の境界線を描き、管理する。';

  @override
  String get legacyUi243f6cfeec => '走行キロ';

  @override
  String get legacyUie30d463652 => 'ドライバーの詳細は未公開です。';

  @override
  String get legacyUi251b80c58c => '電子メールサブスクリプション';

  @override
  String get legacyUibe482973b9 => '可能なSMTP';

  @override
  String get legacyUi21685f000f => 'このデバイスでセッションを終了します。';

  @override
  String get legacyUide4f0c9387 => 'イベントフィルター';

  @override
  String get legacyUi6e74f5ccbd => 'イベントタイプ';

  @override
  String get legacyUi74bbe75120 => 'もうすぐ expiring';

  @override
  String get legacyUi8d00705083 => '期限 期限';

  @override
  String get legacyUi0da7bfa1a0 => '期限の締め切り(オプション)';

  @override
  String get legacyUi86baf678e1 => '失敗したラウス';

  @override
  String get legacyUi2b1d93a2c6 => 'フィルター アクティビティログ';

  @override
  String get legacyUi9a4184cef3 => '管理者と日付範囲によるフィルター';

  @override
  String get legacyUi96e578211a => 'フィルター';

  @override
  String get legacyUi5360d40661 => 'フリート OS';

  @override
  String get legacyUi03d25e01e5 => '検索から生成';

  @override
  String get legacyUi4d8abbdc5d => '生成レポート';

  @override
  String get legacyUie16305f8b0 => '世代失敗';

  @override
  String get legacyUid81feb6ae1 => '歴史を手に入れ';

  @override
  String get legacyUi6fa6308619 => '指定された車両が偏差するときに通知されます。';

  @override
  String get legacyUi4b6d6a3015 => '重要な';

  @override
  String get legacyUic5288872fd => '無効なルートはアーカイブされていませんが、見えるように保管されます。';

  @override
  String get legacyUi44caf74675 => 'INBOX 入力';

  @override
  String get legacyUi3f33f2e865 => '完全なパスを含む、例えば http://192.168.1.10:3000/api';

  @override
  String get legacyUi1919090902 => '最後のログイン: ';

  @override
  String get legacyUi1c747b4f98 => '最新サーバーアクション';

  @override
  String get legacyUi9e1bba7129 => '最新期';

  @override
  String get legacyUi72da77c7b7 => 'この車両では、ライブ座標が利用できません。';

  @override
  String get legacyUi3e893cdfd5 => '装置の種類と提供者を…';

  @override
  String get legacyUi93fe7c05af => 'ドキュメント typesを読み込み中…';

  @override
  String get legacyUi75e940ee30 => 'ロード歴史';

  @override
  String get legacyUi59c3981787 => '歴史の積み重ね…';

  @override
  String get legacyUibbe4cbd55c => 'プロフィールを読み込み中';

  @override
  String get legacyUica88017dfa => 'サブスクリプションの状態を…';

  @override
  String get legacyUid1ccf4c3e4 => '車両を読み込み中…';

  @override
  String get legacyUif4e14815b1 => 'ログイン admin';

  @override
  String get legacyUi353bd1ef01 => 'ログカテゴリ';

  @override
  String get legacyUib2af2f11de => 'レベル別ログ';

  @override
  String get legacyUi8c97e4f07d => 'あなたのフロートにリンクされているドライバーとサブユーザーを管理します。';

  @override
  String get legacyUi41948edc3a => 'ドライバー、任務、文書、および活動を管理します。';

  @override
  String get legacyUi93b23afae0 => '重要な場所や作業ポイントを管理する。';

  @override
  String get legacyUi68669149c0 => 'サブユーザーと車両アクセスを管理する。';

  @override
  String get legacyUi9fcd87c64d => 'サブスクリプション価格の管理';

  @override
  String get legacyUi274ef56d8e => '取引を管理し、車両サブスクリプションを更新';

  @override
  String get legacyUiff92dafaaf => 'ユーザー、ログインアクセス、連絡先、割り当てられた車両を管理します。';

  @override
  String get legacyUib42578bf99 => '手動支払いは、送信が成功した後、取引と分析を更新します。';

  @override
  String get legacyUi421878a774 => '地図データ © Google';

  @override
  String get legacyUi2cf55e0f5b => '地図詳細';

  @override
  String get legacyUi9a3aa11de5 => '地図タイプ';

  @override
  String get legacyUi09d3670056 => 'マックス 10MB。ブロック: exe, js, html, htm';

  @override
  String get legacyUife0c6bc7dd => 'モバイルPush診断';

  @override
  String get legacyUif6f444180f => 'オプティマート、依存性、および安全なサービスアクションを監視';

  @override
  String get legacyUi1a63cbf994 => '新しいリンク';

  @override
  String get legacyUia40ad15529 => '新たなサポートチケット';

  @override
  String get legacyUi9f2d2d7331 => 'ユーザー文書タイプが設定されていない。';

  @override
  String get legacyUi9ec5ec0752 => 'アクティブな地形壁はありません - すべての地形壁を含む。';

  @override
  String get legacyUi0a181de203 => '管理者がいない。リフレッシュして再度試してみてください。';

  @override
  String get legacyUi43f32b9b9d => '連絡先情報なし';

  @override
  String get legacyUie55a0728f0 => '無地質 予測';

  @override
  String get legacyUi115fe0fac7 => 'グループが見つかりませんでした';

  @override
  String get legacyUida501f43fd => 'まだ成長データはありません。';

  @override
  String get legacyUi454fe267a7 => 'メタデータなし';

  @override
  String get legacyUi2540cc1f1a => '更新の要請はなし。';

  @override
  String get legacyUi7cd1d44b3c => 'レコードが見つかりませんでした。';

  @override
  String get legacyUi658e79f9dc => '結果が見つかりませんでした';

  @override
  String get legacyUif018f94f6e => '選択したレポートフィルターに一致する行はありません。';

  @override
  String get legacyUibddbb17fc4 => '選択なし = All';

  @override
  String get legacyUi9aba7bbe44 => '選択なし = すべての Geofences';

  @override
  String get legacyUifd548f1c32 => 'この車両に設定されたセンサーはありません';

  @override
  String get legacyUi162d1ddec0 => 'チーム活動が見つかりませんでした。';

  @override
  String get legacyUi8f91f15684 => 'GPS 場所 無効';

  @override
  String get legacyUi74ac3b3d0d => '車両指定なし';

  @override
  String get legacyUia26d9edac3 => 'あなたのアカウントに割り当てられた車両はありません';

  @override
  String get legacyUie4b1dbf423 => '車両が見つかりません';

  @override
  String get legacyUi6eef664840 => '誰も';

  @override
  String get legacyUif8ae6c8bbe => '未承認';

  @override
  String get legacyUia92e15bc0a => '通知の優先順位';

  @override
  String get legacyUic71ffe5d22 => 'コールドダウン通知';

  @override
  String get legacyUicb88cbc310 => '車が路線を離れる時にお知らせ';

  @override
  String get legacyUi0049196b0b => '裸10m';

  @override
  String get legacyUia49d76ddc1 => '1 車両';

  @override
  String get legacyUi0080aaa977 => 'Open VTS';

  @override
  String get legacyUi032a6dcfd8 => 'サポートチケットを開いて、会話全体をレビューします。';

  @override
  String get legacyUi50f8c47b2b => 'ナビで開く';

  @override
  String get legacyUi89202c7fd8 => '他の文書';

  @override
  String get legacyUi27b4bf6d1b => '出力メールは、アクティブなときにこのサーバーを使用します。';

  @override
  String get legacyUi619d7adc2c => '支払いは直ちに取引リストに表示されます。';

  @override
  String get legacyUidc32a816e9 => '保存期間より古い歴史行を永久に削除します。';

  @override
  String get legacyUic2ff2762ca => 'a ファイルを選択してください';

  @override
  String get legacyUi3585d74456 => '現行の期限を保存';

  @override
  String get legacyUia9a96ec019 => '主な';

  @override
  String get legacyUi668c4636aa => '配達の証明書';

  @override
  String get legacyUif702b26481 => 'トランザクションカウントによるランキング';

  @override
  String get legacyUid03c65244f => 'プランから再計算';

  @override
  String get legacyUi72d5617f3f => '最近の活動';

  @override
  String get legacyUi255e5788a2 => 'あなたのアカウントを復元';

  @override
  String get legacyUi505dddc915 => 'リフレッシュ';

  @override
  String get legacyUi54dd5046d0 => 'リフレッシュは、保存されていない通知の現在の編集を最新のサーバー設定で置き換える。';

  @override
  String get legacyUi199ed09ba9 => 'アクセスレポート';

  @override
  String get legacyUibd7b4f006d => '報告 1件';

  @override
  String get legacyUi8115c55b47 => 'レポートはDemoモードで制限されます';

  @override
  String get legacyUi6b5890ba0b => 'OTP を要求して確認してメールと WhatsApp 番号を確認します。';

  @override
  String get legacyUif7194e6a0d => '要請';

  @override
  String get legacyUif25bbab45d => '収入予想';

  @override
  String get legacyUiec40affa3e => '収入の傾向';

  @override
  String get legacyUic53c3605a0 => '顧客再生要望の審査。アプリの外で実際に受け取った支払いだけを確認します。';

  @override
  String get legacyUiffbfe1e822 => '道路停留';

  @override
  String get legacyUi50eec1a359 => 'ランニング結果';

  @override
  String get legacyUi339225895f => 'クリーンアップを実行すると、データが永久に削除されます。常に先に予想する';

  @override
  String get legacyUifee1dff0c6 => '走り止め vs 停止';

  @override
  String get legacyUi0fb59422f6 => 'サンプル';

  @override
  String get legacyUide6472b8d3 => '日付範囲を選択';

  @override
  String get legacyUia35cfe395a => '選択グループ';

  @override
  String get legacyUi2564e1a2c5 => '選択センサー';

  @override
  String get legacyUifea7a520f3 => '車両を選択';

  @override
  String get legacyUi70037936c0 => 'チケット選び';

  @override
  String get legacyUieeaf903bb8 => '車両を先に選ぶ';

  @override
  String get legacyUiad7a8a1750 => '管理者を選択し、問題を説明し、必要に応じてファイルを添付します。';

  @override
  String get legacyUi9bb7b69035 => '少なくとも1つの国を選択';

  @override
  String get legacyUifcfe92e583 => 'ダッシュボードを選択';

  @override
  String get legacyUif9f50c1c30 => '車両、日付範囲、フィルターを選択し、結果を表示するために生成します。';

  @override
  String get legacyUi0e40d8b0bf => '選択された車両';

  @override
  String get legacyUi43e146fb62 => 'サーバー健康監視';

  @override
  String get legacyUi644899c565 =>
      'サービス終了制御は、Live Trackingです。管理者に連絡して更新。支払いが確認されるまでサービスを延長することはありません。';

  @override
  String get legacyUi5cbd584046 => 'サービス';

  @override
  String get legacyUi758d7f7281 => 'Set アクティブ';

  @override
  String get legacyUi7c9275ee4b => 'Set 非アクティブ';

  @override
  String get legacyUiddbe3ed1a3 => 'スティーブ EXPIRY';

  @override
  String get legacyUi7b53693e94 => 'シェア・トラック 左';

  @override
  String get legacyUidc1649a16c => 'ログアウト';

  @override
  String get legacyUi2f32be1dc7 => 'サイン';

  @override
  String get legacyUi51070e69d1 => 'サイト写真';

  @override
  String get legacyUi93773568cf => 'スピード制限';

  @override
  String get legacyUicb672694bb => '国フィルター';

  @override
  String get legacyUi511404ce3b => '分布状況';

  @override
  String get legacyUie54e98e0cb => '止まる';

  @override
  String get legacyUie48d04b2b6 =>
      'Frontend/Backend/Listener を停止すると、アプリケーションからロックされます。このページでは、これらのサービスの開始と再起動が許可されていますが、停止は無効です。';

  @override
  String get legacyUi16b45ef102 => '成功、未遂、失敗のシェア';

  @override
  String get legacyUi12b71c3e0f => '概要';

  @override
  String get legacyUied9177cab1 => 'システムメトリック';

  @override
  String get legacyUie20a879f45 => 'タップして、Geofenceの通知を編集する';

  @override
  String get legacyUiac8b906fca => 'ターゲット車両';

  @override
  String get legacyUib644561145 => 'テレメトリックログ';

  @override
  String get legacyUi7840676a23 => 'テレメトリックログ';

  @override
  String get legacyUi4ee3736ca6 => 'この行動は取り消すことができない。運転手と関連する任務は削除されます。';

  @override
  String get legacyUi3575c0aec8 =>
      'このアクションは、サブユーザーを永久に削除し、車両へのアクセスを取り消します。これを無視することはできない。';

  @override
  String get legacyUi7f3d98b829 => 'このリンクは、IDが欠けているため削除できません。';

  @override
  String get legacyUi4e81e87c37 => 'これにより、保存期間より古いデータが永久に削除されます。取り消すことはできない。';

  @override
  String get legacyUid8b029df5c => 'この公共の追跡リンクは、すぐに動作を停止します。この行動は取り消すことができない。';

  @override
  String get legacyUida735ce16c => 'このレポートはあなたのアカウントでは利用できません。';

  @override
  String get legacyUidf3e8a5fdd => 'このチケットは閉鎖または解決されています。回答は障害者です。';

  @override
  String get legacyUif9c732c3c6 =>
      'このチケットは閉鎖です。Reply はバックエンドの動作に基づいて再開または In Progress に移動することができます。';

  @override
  String get legacyUif3a8370f38 => '総収入';

  @override
  String get legacyUie273941b29 => '通貨による総合';

  @override
  String get legacyUiaa7d3d7dd9 => '取引の歴史';

  @override
  String get legacyUib174443b0e => '取引と収入';

  @override
  String get legacyUi9dda9aa776 => 'TRIP';

  @override
  String get legacyUic948ed8076 => 'TRIP 証拠';

  @override
  String get legacyUid67a44f68d => 'フィルターや日付範囲を調整してみてください。';

  @override
  String get legacyUi078f02fe7b => '文書の読み込みができない';

  @override
  String get legacyUi3b37311cd6 => '歴史を積み重ねることはできない';

  @override
  String get legacyUicaa5bd27e5 => 'ログをロードできない';

  @override
  String get legacyUi92078d350e => '支払いを積み重ねられない';

  @override
  String get legacyUi5db77ece1a => 'プロフィールをロードできない';

  @override
  String get legacyUi081863e321 => 'チケットの持ち込みができない';

  @override
  String get legacyUi11f14b7638 => '会社のアイデンティティとソーシャルリンクを更新します。';

  @override
  String get legacyUieb58c61a89 => '個人・住所情報の更新。変更は、確認したときにのみ保存されます。';

  @override
  String get legacyUid19cf73ae1 => '更新されました ';

  @override
  String get legacyUi9db8e8ec0b => 'ライブマップの車両リストを使用して、停止値と日付時間帯を選択します。';

  @override
  String get legacyUid337d1a0d6 => '変数予測';

  @override
  String get legacyUi63dfad55e0 => '車両情報';

  @override
  String get legacyUi7f4567c8c2 => '車両のライブステータス';

  @override
  String get legacyUiceedc505bd => '車両 ステータス';

  @override
  String get legacyUi1f41948d84 => '車両イベント';

  @override
  String get legacyUid3aee04e65 => '車両マトリックス Geofence Matrix';

  @override
  String get legacyUiefd8355920 => '表示 すべて';

  @override
  String get legacyUi50ad3280e1 => '車両見る';

  @override
  String get legacyUi2c3c7c93f8 => '支払い、クレジット、デビット、および請求記録を表示します。';

  @override
  String get legacyUi7d9ff4f0de => '視覚化';

  @override
  String get legacyUi79c6a6033a => '見える admin';

  @override
  String get legacyUied0069155f => 'ユーザーに視覚化';

  @override
  String get legacyUia56d85fb20 =>
      'Web ブラウザでは、サーバーがクロス・オリジン・リクエスト(CORS)を許可することを要求します。接続エラーでログインが失敗した場合は、サーバー上でCORSを有効にします。';

  @override
  String get legacyUi4dd079044f => '全旅行';

  @override
  String get legacyUi4515b6c7b7 => 'あなたの日';

  @override
  String get legacyUi50f19ac0b4 =>
      'あなたのドキュメントとドキュメントは、あなたのフロートマネージャーによって共有されます。';

  @override
  String get legacyUi4e697d55ce => 'ソフトウェアの所有者との取引';

  @override
  String get legacyUi678830983a => 'パイロットは、 display に truncated -';

  @override
  String legacyUi1e22f79cd9(Object value1) {
    return 'ランキング $value1';
  }

  @override
  String legacyUi57fdb35e30(Object value1) {
    return '$value1 未使用';
  }

  @override
  String legacyUi1fd3e5084a(Object value1) {
    return '$value1 見つかりました';
  }

  @override
  String get legacyUie16f97dcfd => '明確な歴史';

  @override
  String legacyUiabd4cd39b9(Object value1) {
    return '$value1 ポイント';
  }

  @override
  String legacyUi90eaac7e8b(Object value1) {
    return '$value1 ストップ';
  }

  @override
  String legacyUi865d65baea(Object value1) {
    return '$value1 スピードアップ';
  }

  @override
  String legacyUi7326be7e87(Object value1, Object value2) {
    return '$value1 $value2 マックス';
  }

  @override
  String legacyUi5fd7f54937(Object value1, Object value2) {
    return '$value1 $value2 エイグ';
  }

  @override
  String legacyUi5f2ee53a4c(Object value1) {
    return '$value1 走り方';
  }

  @override
  String legacyUi5c24a04874(Object value1) {
    return '$value1 止まって';
  }

  @override
  String legacyUi2b4b82c8bb(Object value1) {
    return '期間:$value1';
  }

  @override
  String legacyUi27a82a7136(Object value1) {
    return '$value1 運転';
  }

  @override
  String legacyUi92edf7854b(Object value1) {
    return '$value1車両';
  }

  @override
  String get legacyUi5d12bd5355 => '再生';

  @override
  String get legacyUi4e39567064 => 'メモ(オプション)';

  @override
  String get legacyUi932fc13e7f => 'タイトル(オプション)';

  @override
  String legacyUi2c904359f5(Object value1) {
    return 'ファイルの限界を超える${value1}MB';
  }

  @override
  String legacyUi66db457b99(Object value1) {
    return 'サポートされていない形式。許可 : $value1';
  }

  @override
  String get legacyUia7cf7b25a7 => '置き換え';

  @override
  String legacyUidf1d5f2730(Object value1) {
    return 'メールの送信は$value1';
  }

  @override
  String get legacyUi044b852f30 => 'パスワード表示';

  @override
  String get legacyUie40123b4e7 => 'パスワード隠し';

  @override
  String get legacyUi82f47c3d4d => 'メールチェック';

  @override
  String get legacyUib1a273086c => 'WhatsApp 確認';

  @override
  String legacyUi908e5c8ce5(Object value1) {
    return '出演者: 出演者: $value1';
  }

  @override
  String get legacyUi33ce417454 => '読み込み中…';

  @override
  String get legacyUi71ae0ec96e => '失敗した - retry';

  @override
  String get legacyUi67c4d0506a => '適用不可';

  @override
  String get legacyUia0b1fb2afb => 'パスワード確認の表示';

  @override
  String get legacyUie2196c3942 => 'パスワード確認の隠し方';

  @override
  String get legacyUi7c073937c6 => 'OTP あなたのメールに送信';

  @override
  String get legacyUi8532209c49 => 'OTP 送信 WhatsApp';

  @override
  String get legacyUi0d455a4e26 => 'メールチェック';

  @override
  String get legacyUi9cb68a6dd3 => 'WhatsApp チェック';

  @override
  String legacyUi8cf58d99c1(Object value1) {
    return 'から $value1';
  }

  @override
  String legacyUif41a1a65a6(Object value1) {
    return 'たとえば$value1';
  }

  @override
  String legacyUia801634da8(Object value1) {
    return '$value1 削除されました。';
  }

  @override
  String legacyUi73f15343e6(Object value1) {
    return '$value1 にサインした。';
  }

  @override
  String get legacyUi48138f08cd => '管理者無効化';

  @override
  String get legacyUif9494a277e => 'アクティベート管理者';

  @override
  String get legacyUi13a84a7390 => '管理者アクティベート';

  @override
  String get legacyUi8181bbb7c7 => '管理者無効';

  @override
  String get legacyUid65ded9428 => '無効化';

  @override
  String get legacyUi92ef08325a => '有効化';

  @override
  String get legacyUiacfd05ab80 => '未確認メール';

  @override
  String get legacyUi23c9dd8809 => '車両を積み上げることはできない。リトル';

  @override
  String legacyUib089c07088(Object value1) {
    return 'GMT $value1';
  }

  @override
  String legacyUi73585fdb6f(Object value1) {
    return '追加 $value1';
  }

  @override
  String get legacyUi410bebb5ea => '文書の読み込みができません。リトル';

  @override
  String get legacyUi7f10270c45 => '文書の種類を表示できません。リトル';

  @override
  String get legacyUid4c2792a72 => '隠し方';

  @override
  String get legacyUi1b7cd8a9bf => 'ドキュメント 更新されました。';

  @override
  String get legacyUi895a77b095 => 'ドキュメント アップロードされました。';

  @override
  String get legacyUief6604a13d => 'ドキュメントを編集';

  @override
  String get legacyUif6769b696e => 'クレジット追加';

  @override
  String get legacyUib16dd3b790 => 'クレジットが引退';

  @override
  String get legacyUie890b12b34 => '条件に一致する取引はありません';

  @override
  String get legacyUib71113c83a =>
      'この admin で支払いが見つかりませんでした。フィルターの掃除を試してみてください。';

  @override
  String get legacyUi472af48c6d => '手動で支払いを開始するために、';

  @override
  String legacyUi46f7e02bd0(Object value1) {
    return '$value1 コピー';
  }

  @override
  String legacyUi70d9eead51(Object value1) {
    return 'テーマは$value1文字以下でなければなりません。';
  }

  @override
  String legacyUifee6584f1b(Object value1) {
    return '説明は$value1文字またはそれ以下でなければなりません。';
  }

  @override
  String legacyUi830e676993(Object value1) {
    return '最大$value1ファイルまでアップロードできます。';
  }

  @override
  String legacyUi4e5f407ec5(Object value1) {
    return 'ファイルの削除: $value1';
  }

  @override
  String legacyUib5d0b873d0(Object value1) {
    return 'ファイルの削除: $value1';
  }

  @override
  String legacyUid1740cec1d(Object value1) {
    return 'ファイルサイズ 5MB: $value1';
  }

  @override
  String legacyUie33e0ec27a(Object value1) {
    return '答えは$value1文字以下でなければなりません。';
  }

  @override
  String legacyUid9e484645b(Object value1) {
    return 'チケットは$value1枚。';
  }

  @override
  String legacyUiebbf66ef0e(Object value1, Object value2) {
    return '開始: $value1$value2';
  }

  @override
  String legacyUi94cf932307(Object value1) {
    return '創業 $value1';
  }

  @override
  String legacyUib5ae5701b9(Object value1) {
    return '更新されました$value1';
  }

  @override
  String legacyUi1a150ff203(Object value1) {
    return '閉店 $value1';
  }

  @override
  String get legacyUiec6952e09b => '更新';

  @override
  String legacyUi190040d9d3(Object value1) {
    return 'ファイルのサイズは5MBを超え、削除された$value1。';
  }

  @override
  String legacyUi2a432bdd06(Object value1) {
    return '地元のスタッフ:$value1';
  }

  @override
  String get legacyUi3adb8e50db => 'チームメンバーを作成してスタートする';

  @override
  String legacyUiabad5c010f(Object value1) {
    return '$value1 許可';
  }

  @override
  String get legacyUifb91e24fa5 => '更新';

  @override
  String get legacyUia9d4f0d3b6 => '許可を更新できない';

  @override
  String get legacyUi918bffea2f => '現行パスワードを表示';

  @override
  String get legacyUifa0245c379 => '現行パスワードを隠す';

  @override
  String get legacyUi9a569782b5 => 'パスワード新規表示';

  @override
  String get legacyUiaa10918381 => '隠す新しいパスワード';

  @override
  String get legacyUi39b0c83afa => 'パスワードを確認する新規パスワード';

  @override
  String get legacyUiea6f8ea221 => 'Hide 確認新パスワード';

  @override
  String legacyUie30362677c(Object value1) {
    return '$value1 登録';
  }

  @override
  String legacyUi060250e9ba(Object value1) {
    return '$value1 レコード';
  }

  @override
  String get legacyUi53e337d44c => 'プランを保存';

  @override
  String get legacyUi4fc636d1bb => 'プラン更新';

  @override
  String get legacyUidc5a367e83 => '創作計画';

  @override
  String get legacyUi2325fc9152 => '車両タイプなし 可用';

  @override
  String get legacyUi4e4664e8e9 => '車両タイプを選択';

  @override
  String get legacyUi37282b63dd => 'Usersを読み込み中…';

  @override
  String get legacyUide2b4561e4 => 'ユーザーのロードに失敗';

  @override
  String get legacyUif1b918acaf => '作成または選択するメインユーザー';

  @override
  String get legacyUic96ec8c8a6 => '装置なし 可用';

  @override
  String get legacyUieeed87c94b => 'GPS デバイス選び';

  @override
  String get legacyUie5a3dc6c41 => 'プラン 未提供';

  @override
  String get legacyUi509d83b55f => '選択価格プラン';

  @override
  String legacyUi91c69c8c0d(Object value1) {
    return '「$value1」の車が作られた。';
  }

  @override
  String get legacyUi048e2d12ad => '車両が無効化';

  @override
  String get legacyUib042915cc0 => '車が動作する。';

  @override
  String get legacyUi3741f56c60 => 'センサーを作る';

  @override
  String get legacyUi996e719712 => 'セーナーを守る';

  @override
  String get legacyUiaa9bf6a127 => 'サービス更新ができませんでした';

  @override
  String legacyUif17fe09e18(Object value1) {
    return '$value1年 更新';
  }

  @override
  String get legacyUid55d13471f => '年次更新失敗';

  @override
  String get legacyUi2caa5892b7 => '投票の状況…';

  @override
  String get legacyUid56ae084ba => 'ドキュメントを編集';

  @override
  String get legacyUi47396c4fcf => 'ドライバーを始めるために、';

  @override
  String get legacyUie4c5584c2a => 'ドライバーがアクティブ';

  @override
  String get legacyUi255f9b5d50 => '運転手が無効';

  @override
  String legacyUi2c5ad08780(Object value1) {
    return 'エクスプレス:$value1';
  }

  @override
  String get legacyUifc3606d535 => '運転免許無効';

  @override
  String get legacyUic82a768102 => 'アクティブドライバー';

  @override
  String legacyUi3c2dd46009(Object value1) {
    return '$value1(現在)';
  }

  @override
  String get legacyUi9e9d25ea74 => 'まずは国を選択';

  @override
  String get legacyUi789073b300 => 'まずは国を選択';

  @override
  String get legacyUie0c7a349f8 => 'すべてのフィルターを削除';

  @override
  String get legacyUi30a4c62f4d => 'すべてのフィルターを選択';

  @override
  String get legacyUi303e32bfd9 => '支払い確認、サービス更新';

  @override
  String get legacyUiad3c7489f5 => '更新申請キャンセル';

  @override
  String get legacyUi91027c0a9a => '申請更新できませんでした';

  @override
  String get legacyUi3fb82cbe4b => 'ユーザーチケット検索';

  @override
  String get legacyUi3263ab8929 => 'チケット検索';

  @override
  String get legacyUi24cae41f13 => 'ユーザーがアクティブ化';

  @override
  String get legacyUi48d348ab09 => 'ユーザーが無効化';

  @override
  String legacyUi515200de54(Object value1) {
    return '最低$value1文字';
  }

  @override
  String get legacyUiea03fca475 => 'まずは国を選択';

  @override
  String get legacyUi01d9797a19 => '国有なし 可用';

  @override
  String get legacyUic234150a07 => '選択して国';

  @override
  String get legacyUida9ca145a1 => 'まずは国を選択';

  @override
  String get legacyUi12fb8b7d21 => '市内利用不可';

  @override
  String get legacyUia8ab373cf7 => '都市を選択';

  @override
  String legacyUi99c1db6636(Object value1) {
    return 'ユーザー「$value1」が作成しました。';
  }

  @override
  String get legacyUi6ea66e7cf8 => '運転手の指定なし';

  @override
  String get legacyUi6b4d2e8347 => '運転手が検索に合わない';

  @override
  String legacyUic7a9755928(Object value1) {
    return 'ライセンス $value1';
  }

  @override
  String get legacyUi530530a405 => '運転手が利用できない';

  @override
  String legacyUied9f265a0a(Object value1) {
    return '検索 $value1…';
  }

  @override
  String get legacyUia269afc99c => 'チケットが見つかりませんでした';

  @override
  String get legacyUifd0ab9a284 => '検索条件に一致するチケットはありません';

  @override
  String legacyUic93cd16b9b(Object value1) {
    return '最後の$value1';
  }

  @override
  String legacyUib68af38cf0(Object value1) {
    return 'チケットは$value1枚。';
  }

  @override
  String get legacyUi9ddc709693 => 'ユーザーの無効化';

  @override
  String get legacyUiaebaaf50f8 => 'ユーザーアクティベーション';

  @override
  String get legacyUi8ed321fdf0 => '許可を保存できない';

  @override
  String get legacyUi51c4b07667 => '検索結果に合致する車両はありません';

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
    return 'スレ $value1';
  }

  @override
  String get legacyUif0dc6b09f8 => '車両なし 未使用';

  @override
  String get legacyUi39d436aaba => 'エクスピリア';

  @override
  String get legacyUic15c47e4c9 => '検索結果 IMEI、デバイスタイプ、SIM番号…';

  @override
  String get legacyUibc139b1c14 => '検索結果 SIM、IMSI、ICCID、プロバイダー…';

  @override
  String get legacyUiaa729739dd => '装置が見つかりませんでした';

  @override
  String get legacyUi679d782d32 => 'SIM カードが見つかりました';

  @override
  String get legacyUi613b9215a5 => 'インベントリを追加して始める';

  @override
  String get legacyUi9f91b0dc33 => 'デバイス typesを読み込み中…';

  @override
  String legacyUi9ba6bfee17(Object value1) {
    return '安全なデフォルトを使用する $value1';
  }

  @override
  String get legacyUi2919b3cdf5 => 'メール待機';

  @override
  String get legacyUidfd4099c87 => 'WhatsApp が待機';

  @override
  String legacyUif0dd87cef8(Object value1) {
    return '$value1タブに切り替える';
  }

  @override
  String legacyUi364cdce6f9(Object value1) {
    return '$value1 クレジット';
  }

  @override
  String get legacyUi070e328ec8 => 'アップロード…';

  @override
  String get legacyUie8d33553f6 => '変身アバター';

  @override
  String legacyUi56b3825e50(Object value1) {
    return 'プレスリリース $value1';
  }

  @override
  String get legacyUi28e40daab7 => '送り…';

  @override
  String get legacyUib707b694b2 => 'リリース OTP';

  @override
  String legacyUia648c7bbe2(Object value1) {
    return '$value1 ピクチャー';
  }

  @override
  String get legacyUidd1242a8fc => 'サイン';

  @override
  String get legacyUibbf5d78203 => '未署名';

  @override
  String get legacyUi0e42454279 => 'すべて 車両';

  @override
  String get legacyUi12e7d6beac => '未知の源泉';

  @override
  String get legacyUifb2269d326 => '運用車両は利用できません。';

  @override
  String get legacyUi9dd705b078 => '車両 availableなし';

  @override
  String legacyUi8879fce2e7(Object value1, Object value2) {
    return '$value1 ブロック車両$value2 排除された';
  }

  @override
  String legacyUif039d146e6(Object value1) {
    return '$value1 車両の配送';
  }

  @override
  String get legacyUi02b460b2cf => '車両の合併なし';

  @override
  String get legacyUi537da7f70e => 'すべての車両はすでにこのサブユーザーに割り当てられている。';

  @override
  String get legacyUif614a2e6b5 => '別の検索クエリを試してみてください。';

  @override
  String get legacyUi28516f977e => 'ユーザーが無効に';

  @override
  String get legacyUi7841e93192 => 'ユーザーがアクティブ化した';

  @override
  String get legacyUi87e328dc94 => 'クリア 検索';

  @override
  String get legacyUi72556ffa55 => '運転手の目に見える';

  @override
  String get legacyUi355f129929 => 'ドライバーから隠れた';

  @override
  String get legacyUib68e795ff9 => '車両変更';

  @override
  String get legacyUi0cb329674a => 'ユーザー文書に表示される';

  @override
  String get legacyUi7ab98ca9b9 => 'ユーザー文書から隠す';

  @override
  String get legacyUi5f22178640 => 'ドライバーはこの文書を見ることができます';

  @override
  String get legacyUiaf7ad5ad5c => 'ドライバーはこのドキュメントを見ることができません';

  @override
  String get legacyUib544cc3e95 => '未指定の車両なし';

  @override
  String get legacyUidf10a27148 => 'すでに全ての車両が配備されています。';

  @override
  String get legacyUic3763af773 => '更新なし';

  @override
  String get legacyUia1f5a8dbd3 => 'センサーが見つかりません';

  @override
  String get legacyUi6a3625800c => 'この車両にはセンサーが設定されていません。';

  @override
  String get legacyUi5fdd1b0855 => 'センサー設定';

  @override
  String get legacyUi2524c34a0d => '新しいセンサー';

  @override
  String get legacyUiae7e887517 => '保存中…';

  @override
  String get legacyUi126eda8b21 => '走行中…';

  @override
  String get legacyUi7745774c38 => 'センサーが作られた。';

  @override
  String get legacyUi2a367dafb5 => 'センサー更新';

  @override
  String get legacyUi4abc320492 => 'コンフィギュアのロード';

  @override
  String get legacyUic0ae8f6ea8 => '救われた';

  @override
  String get legacyUif352418f58 => 'typesを読み込み中…';

  @override
  String get legacyUi82385d8917 => 'タイムゾーンを読み込み中…';

  @override
  String get legacyUi22e6340f2c => 'タイムゾーンを選択';

  @override
  String get legacyUicc4889261c => '歴史再生';

  @override
  String get legacyUi9e8a1c5b7b => 'センサーを読み込み中…';

  @override
  String legacyUic0a743750e(Object value1) {
    return '$value1 レポート範囲を選択';
  }

  @override
  String legacyUi26362a69a0(Object value1) {
    return '走行: $value1';
  }

  @override
  String legacyUicbbef93382(Object value1) {
    return '出場者: $value1';
  }

  @override
  String legacyUic1d252d58b(Object value1) {
    return '$value1 - スピード';
  }

  @override
  String legacyUidf3ab0c2d9(Object value1) {
    return '時間:$value1';
  }

  @override
  String legacyUi20076143b6(Object value1) {
    return '夜: $value1';
  }

  @override
  String legacyUie296339b1e(Object value1, Object value2) {
    return '$value1 トリップ$value2';
  }

  @override
  String legacyUib4c5c14ddb(Object value1) {
    return 'マックス $value1 km/h';
  }

  @override
  String legacyUi491fa657c5(Object value1, Object value2) {
    return '$value1: $value2 キロ';
  }

  @override
  String legacyUia6587e8e7b(Object value1) {
    return '車両による距離(トップ$value1)';
  }

  @override
  String legacyUi6eca89289b(Object value1) {
    return '$value1 km/h';
  }

  @override
  String legacyUib9a5d6824c(Object value1, Object value2) {
    return 'Geofence $value1 for $value2 シングル';
  }

  @override
  String legacyUi4d24bcb058(Object value1, Object value2) {
    return '超速制限($value1) for $value2';
  }

  @override
  String get legacyUi56a2285c5b => '保存中…';

  @override
  String legacyUia1f38b12bb(Object value1) {
    return '$value1 トリガー';
  }

  @override
  String legacyUic3b516d33c(Object value1) {
    return '$value1 地理学';
  }

  @override
  String get legacyUi010f99630a => 'Edit Track リンク';

  @override
  String get legacyUibb53b1c483 => '新しいトレイルリンク';

  @override
  String legacyUi9287b718c6(Object value1) {
    return '$value1 選択';
  }

  @override
  String get legacyUib948ff19e4 => 'オブロック広場';

  @override
  String get legacyUi85a3ef0c3f => 'LOCK 広場';

  @override
  String get legacyUi9dd7a6b201 => '創造地質';

  @override
  String get legacyUidccb573a71 => 'トレード コース';

  @override
  String legacyUi4c91961249(Object value1) {
    return '$value1 ラウンドアップ';
  }

  @override
  String legacyUi0ff9c73519(Object value1) {
    return '$value1 正しい';
  }

  @override
  String legacyUifa7ec0ed62(Object value1) {
    return '$value1 障害者';
  }

  @override
  String legacyUi1483db1240(Object value1) {
    return '$value1 いいね';
  }

  @override
  String legacyUi2c661fac7f(Object value1) {
    return '$value1失敗';
  }

  @override
  String get legacyUi7e613c0b85 => '場所 POI';

  @override
  String get legacyUi4405592a72 => '移動 POI';

  @override
  String get legacyUi91fbb41bfb => 'この場所を利用する';

  @override
  String get legacyUif05f282071 => '地図をタップしてPOI';

  @override
  String get legacyUie8f485c68a => 'フィルターや日付範囲を調整してみてください。';

  @override
  String get legacyUia0c0bb9e85 => 'この期間に利用可能な取引はありません。';

  @override
  String legacyUid7d6dade2a(Object value1) {
    return '成功: $value1';
  }

  @override
  String legacyUi3a0d457cee(Object value1) {
    return '保留中: $value1';
  }

  @override
  String legacyUi07d104432b(Object value1) {
    return '失敗: $value1';
  }

  @override
  String get legacyUi3fb75e3bfe => 'パスワードをリセット';

  @override
  String get legacyUif99d98e85f => 'パスワードをお忘れですか';

  @override
  String get legacyUi0d2afda86b => 'Demo Workspace オープン';

  @override
  String get legacyUif06ccf010d => '成功ログイン';

  @override
  String get legacyUifc45091249 => 'ライトモードに切り替える';

  @override
  String get legacyUic29220f958 => 'ダークモードに切り替える';

  @override
  String get legacyUi257616b8e4 => '未読の通知なし';

  @override
  String get legacyUid2609b6af1 => '通知はまだありません';

  @override
  String get legacyUi04d956a670 => 'すべてが読書として表示されます。新しい警告は、到着時にここに表示されます。';

  @override
  String get legacyUi7fe220bd95 => '車両の警告、システムイベント、および運用更新プログラムはここに表示されます。';

  @override
  String get legacyUib2f3a86e84 => 'すべての読書';

  @override
  String get legacyUicbf6939e9e => 'マーク…';

  @override
  String get legacyUi8958e22c23 => 'Mark すべての読書';

  @override
  String legacyUicb9ae54e8a(Object value1, Object value2) {
    return '表示$value1 / $value2';
  }

  @override
  String legacyUie5b28b8ae4(Object value1, Object value2) {
    return '$value1 / $value2 ページ';
  }

  @override
  String get legacyUic1d317a815 => '合計チケットなし';

  @override
  String get legacyUiae9e814889 => 'チケットなし';

  @override
  String get legacyUicc80739f43 => '別の検索またはステータスフィルターを試してみてください。';

  @override
  String get legacyUib1ac2d29f2 => 'チケットを作成し、チームがここに追跡します。';

  @override
  String legacyUia6864fdac8(Object value1) {
    return '$value1 ラスト';
  }

  @override
  String get legacyUi8f26c6520d => '読み込み中';

  @override
  String legacyUie7a93c340a(Object value1) {
    return '$value1 イベント';
  }

  @override
  String get legacyUia4ab77ad86 => 'OpenVTS イベント';

  @override
  String get legacyUif55aae5a86 => 'IMEI 未使用';

  @override
  String get legacyUib8eb4a7ee3 => 'コマンドのロード…';

  @override
  String get legacyUif7933da683 => '互換性のあるコマンドがない';

  @override
  String get legacyUi4be4430e57 => '選択コマンド';

  @override
  String legacyUi70ac5dd63e(Object value1) {
    return 'タイムライン($value1)';
  }

  @override
  String legacyUi24d8fbef9d(Object value1, Object value2) {
    return '$value1 $value2 クロス';
  }

  @override
  String legacyUibde2a7e880(Object value1, Object value2, Object value3) {
    return 'Page $value1 of $value2 · $value3 トリップ';
  }

  @override
  String legacyUi08343b3fe7(Object value1) {
    return '$value1 残り';
  }

  @override
  String legacyUi843b148bbc(Object value1) {
    return 'エタ $value1';
  }

  @override
  String legacyUi46d11990c5(Object value1) {
    return '更新のポイント$value1';
  }

  @override
  String legacyUiecd87f34a4(Object value1) {
    return '$value1 リリース?';
  }

  @override
  String legacyUi666b616488(Object value1) {
    return '終了 $value1';
  }

  @override
  String get legacyUic7ac551ef0 => '削除中…';

  @override
  String legacyUi27015ac78b(Object value1, Object value2) {
    return '未読の記事$value1件 · 最新のニュース$value2件';
  }

  @override
  String legacyUi46b0a7d4ca(Object value1, Object value2) {
    return '$value1 / $value2 停止終了';
  }

  @override
  String get legacyUidc7f2c3785 => 'デート 未利用';

  @override
  String get legacyUib11b062b52 => 'トリップ・プロフ';

  @override
  String get legacyUi8f1a9ca44a => 'PDF, JPG、PNG、またはWebP · 最大 5 MB';

  @override
  String get legacyUi91df716a6b => 'PDF, JPG、PNG、WebP、DOCまたはDOCX · 最大 5 MB';

  @override
  String get legacyUid921a79afa => 'アップロード…';

  @override
  String legacyUiba9b85b92a(Object value1) {
    return '最新情報 $value1';
  }

  @override
  String legacyUib9f8dfe265(Object value1) {
    return '今日の距離:$value1';
  }

  @override
  String legacyUif0ea529a1a(Object value1) {
    return '$value1日間';
  }

  @override
  String legacyUi387c4ee271(Object value1, Object value2) {
    return '$value1日 $value2日';
  }

  @override
  String get legacyUideba3e1d0f => 'ドライ・ランの概要';

  @override
  String get legacyUia7d0c36803 => '最後の清掃';

  @override
  String legacyUia24243eb0c(Object value1) {
    return 'テーブル($value1)';
  }

  @override
  String get legacyUic74a3012a0 => '状態をチェック…';

  @override
  String get legacyUie991a76914 => '未知の状態';

  @override
  String get legacyUia722bd6476 => 'ユーザー、車両、ライセンスをめぐるプラットフォームの成長。';

  @override
  String legacyUi852c487a99(Object value1) {
    return 'ライセンスピーク$value1';
  }

  @override
  String legacyUic44efcae53(Object value1) {
    return 'プラットフォームから$value1を削除する?この行動は取り消すことができない。';
  }

  @override
  String legacyUicac4f1ac56(Object value1) {
    return '$value1 アダム';
  }

  @override
  String legacyUi68401f3c9e(Object value1, Object value2) {
    return 'Avg $value1 $value2 per transaction トランザクション';
  }

  @override
  String get legacyUi526698fef7 => '車両を冷やしきれない。';

  @override
  String legacyUie9b7179dd3(Object value1) {
    return '書類($value1)';
  }

  @override
  String get legacyUiefd8314874 => '文書を更新できない';

  @override
  String get legacyUie214b8a299 => 'ドキュメント';

  @override
  String legacyUidb4675bc22(Object value1) {
    return 'バランス $value1';
  }

  @override
  String legacyUi16be827cb6(Object value1) {
    return '車両$value1';
  }

  @override
  String get legacyUibd5caf1601 => '追跡はソフトウェアライセンス制限によってブロックされます。';

  @override
  String get legacyUid8663517be => '最後のチェック:';

  @override
  String get legacyUi1be0035c25 => '独自';

  @override
  String get legacyUi5f1184f7df => 'グローバル';

  @override
  String get legacyUif5f940cfe2 => 'Save 許可';

  @override
  String legacyUi8a9135d5ad(Object value1) {
    return '$value1% 収集';
  }

  @override
  String legacyUi3b0c54fa00(Object value1) {
    return 'プロジェクト $value1';
  }

  @override
  String legacyUi16ff2e7fa9(Object value1) {
    return 'デルタ $value1';
  }

  @override
  String legacyUi4956298616(Object value1, Object value2) {
    return '$value1 車の $value2';
  }

  @override
  String legacyUi120d777276(Object value1) {
    return '支払い $value1';
  }

  @override
  String legacyUi617d0ebe3d(Object value1, Object value2) {
    return '$value1 of $value2 プラン';
  }

  @override
  String get legacyUi25422daedb => '未指定車両';

  @override
  String legacyUicbbe928bb9(Object value1) {
    return '毎年、$value1';
  }

  @override
  String legacyUiec60ebb81f(Object value1) {
    return '顧客サービス:$value1';
  }

  @override
  String legacyUiced28bc228(Object value1) {
    return '会計基準:$value1';
  }

  @override
  String get legacyUic1a90693df => 'アクティブ・トラッキング Live Tracking';

  @override
  String legacyUi4bdc33e519(Object value1, Object value2) {
    return '$value1日 $value2日';
  }

  @override
  String get legacyUi889f282a7d => '日付と時間を選択';

  @override
  String get legacyUi83cbbbc297 => 'サービス変更の保存';

  @override
  String get legacyUi69feaaf8cd => 'すべての日付';

  @override
  String get legacyUi0c6c4102d4 => 'オプション';

  @override
  String legacyUic57882f9c9(Object value1) {
    return 'ステータス: $value1';
  }

  @override
  String legacyUiae3c1f8817(Object value1) {
    return 'コマンドを$value1に送る';
  }

  @override
  String legacyUic51f739b4e(Object value1) {
    return '利用者($value1)';
  }

  @override
  String get legacyUibc7819b34f => '不明';

  @override
  String legacyUi46aece3259(Object value1) {
    return '$value1 車から消す';
  }

  @override
  String legacyUi3d2bb84b75(Object value1, Object value2) {
    return 'ライブ 価値:$value1$value2';
  }

  @override
  String legacyUieb3a3daafa(Object value1) {
    return 'コード:$value1';
  }

  @override
  String legacyUi93aa5178d6(Object value1) {
    return '資料の種類: $value1';
  }

  @override
  String legacyUi0e12da1c5e(Object value1) {
    return 'ファイル: $value1';
  }

  @override
  String legacyUi3ce1585208(Object value1) {
    return '出演者:$value1名';
  }

  @override
  String legacyUiaeafae8a12(Object value1) {
    return '視聴数:$value1';
  }

  @override
  String legacyUi39d7217391(Object value1) {
    return 'タグ : $value1';
  }

  @override
  String legacyUi4439ddf5a2(Object value1) {
    return '作成: $value1';
  }

  @override
  String legacyUid5c6adaee3(Object value1) {
    return '$value1 ドライバーの手元から';
  }

  @override
  String get legacyUieb7eb7a819 => 'ファイルを選択';

  @override
  String get legacyUi8f8dd8dbd3 => '隠されたAdmin';

  @override
  String get legacyUi65d06317e9 => 'Admin ユーザーはこの文書を見ることができます';

  @override
  String get legacyUic0e9577a75 => 'オーナーだけが見える';

  @override
  String legacyUi864cf8bc08(Object value1) {
    return '特典:$value1';
  }

  @override
  String legacyUi90d40c4249(Object value1) {
    return 'ラウンド: $value1';
  }

  @override
  String get legacyUia4d06ed284 => '車両イベント';

  @override
  String legacyUifba61e1a50(Object value1, Object value2, Object value3,
      Object value4, Object value5, Object value6) {
    return '$value1 • $value2 • 送信 $value3 • 配達 $value4 • リリース $value5$value6';
  }

  @override
  String legacyUi9c07a085f8(Object value1, Object value2) {
    return '$value1 件中 $value2 件の取引';
  }

  @override
  String legacyUi26b3b5dfb3(Object value1) {
    return '$value1 リベラル';
  }

  @override
  String legacyUi05563fda41(Object value1, Object value2, Object value3) {
    return 'プラン: $value1 • $value2 $value3';
  }

  @override
  String legacyUi26400a7353(Object value1, Object value2) {
    return '$value1 車両$value2 選択';
  }

  @override
  String legacyUi8f4ab245d3(Object value1, Object value2) {
    return '車両数: $value1$value2';
  }

  @override
  String get legacyUi493de0b548 => '引用期限 終了';

  @override
  String legacyUi78218dbd5f(Object value1, Object value2, Object value3) {
    return '$value1 · $value2 · $value3日間';
  }

  @override
  String legacyUi13e7357d18(Object value1) {
    return '受付 $value1';
  }

  @override
  String get legacyUi7e72a446c4 => '隠し支払いフィルター';

  @override
  String get legacyUi8f642c1d28 => '支払いフィルターを表示';

  @override
  String legacyUi184c3f0cbb(Object value1) {
    return '取引番号:$value1';
  }

  @override
  String legacyUi281961b9ee(Object value1) {
    return '数 : $value1';
  }

  @override
  String legacyUib40416c0af(Object value1) {
    return '支払い方法:$value1';
  }

  @override
  String legacyUia0d65517a6(Object value1) {
    return '支払い方法:$value1';
  }

  @override
  String legacyUic2d62e9f71(Object value1) {
    return '参考: $value1';
  }

  @override
  String legacyUib0f627962a(Object value1) {
    return 'プロバイダー:$value1';
  }

  @override
  String legacyUie802a1b0a0(Object value1) {
    return 'プロバイダー Ref: $value1';
  }

  @override
  String legacyUi2751887374(Object value1) {
    return '出典: $value1';
  }

  @override
  String legacyUi250106ee83(Object value1) {
    return '終了: $value1';
  }

  @override
  String legacyUi5ff8e9357b(Object value1) {
    return '登録者数:$value1';
  }

  @override
  String legacyUi7565bbdff9(Object value1) {
    return '車両$value1';
  }

  @override
  String legacyUi2b542f8050(Object value1) {
    return 'IMEI: $value1';
  }

  @override
  String legacyUi76e24a00cf(Object value1) {
    return 'プロジェクト:$value1';
  }

  @override
  String legacyUi972db7d65e(Object value1) {
    return 'コード : $value1';
  }

  @override
  String legacyUif147c11396(Object value1) {
    return '失敗のメッセージ:$value1';
  }

  @override
  String get legacyUic3146cdbec => 'サポート会話を開始するためのチケットを作成します。';

  @override
  String legacyUi2cbdc50885(Object value1) {
    return '$value1 管理者アカウントから削除する';
  }

  @override
  String legacyUi073ab8a05c(Object value1, Object value2) {
    return '$value1 割り当てられた - $value2 利用可能';
  }

  @override
  String legacyUidcc59f9fcf(Object value1) {
    return '選択 $value1';
  }

  @override
  String get legacyUi7a19b6deae => '選択肢なし 可用';

  @override
  String get legacyUif28cfb8eb0 => '1 チケット';

  @override
  String legacyUidf08f563b7(Object value1) {
    return 'ファイルの選択肢は、最大$value1まで。';
  }

  @override
  String get legacyUi5f2b4010d1 => '1 支払い';

  @override
  String get legacyUi876081608a => '自動車 - 1台';

  @override
  String legacyUia034f3f5e5(Object value1) {
    return '総合評価 $value1';
  }

  @override
  String legacyUic07d143675(Object value1) {
    return '自動車の再生($value1)';
  }

  @override
  String legacyUiff384c8aa4(Object value1) {
    return '$value1 ユーザーから削除する';
  }

  @override
  String legacyUicb6d241451(Object value1, Object value2) {
    return '$value1 ファイル - $value2 ユーザタイプ';
  }

  @override
  String get legacyUif63f04564a => 'ユーザータイプのロード';

  @override
  String get legacyUi74b1d89d85 => 'ファイルを選択';

  @override
  String get legacyUi62783d600b => 'ユーザー文書に表示される';

  @override
  String get legacyUi38fc177e28 => 'ユーザーから隠された';

  @override
  String legacyUibce346e856(Object value1, Object value2) {
    return '$value1 ユーザー$value2';
  }

  @override
  String get legacyUi674b652fca => '変更日付';

  @override
  String get legacyUi08d0e4f72a => 'transactionsを読み込み中…';

  @override
  String get legacyUib3a56d64d2 => '取引はこれらのフィルターに一致しません。';

  @override
  String get legacyUi049ac820da => '働く…';

  @override
  String legacyUie783127bc1(Object value1) {
    return '参加 $value1';
  }

  @override
  String legacyUieb587f7802(Object value1) {
    return 'プロフィール更新 $value1';
  }

  @override
  String get legacyUi1dfc507715 => '国およびモバイルプレフィックスの参照は利用できません。手動で編集できます。';

  @override
  String get legacyUia7c1498ab2 => 'プロフィールメールの通知にサブスクリプトされています。';

  @override
  String get legacyUi77653a7db4 => 'プロフィールとアカウントのメール更新を受信するためにサブスクリプションします。';

  @override
  String get legacyUid3b8add13e => '選択肢が不可能です。';

  @override
  String legacyUi08b544b680(Object value1) {
    return 'ドライブ $value1';
  }

  @override
  String legacyUi6c783ae69f(Object value1) {
    return '最新の警告の$value1件中10件を表示';
  }

  @override
  String get legacyUi45ef37a941 => 'メッセージが届いていない';

  @override
  String get legacyUia2ae39a298 => '未知のチャンネル';

  @override
  String get legacyUiceafde86d6 => '送信';

  @override
  String get legacyUi46cefb25e2 => 'コマンド送信';

  @override
  String legacyUib3d1704245(Object value1) {
    return '窓口:$value1';
  }

  @override
  String legacyUi735f148a9a(Object value1) {
    return 'タイプ: $value1';
  }

  @override
  String legacyUi828a91effc(Object value1, Object value2, Object value3) {
    return '$value1 件中 $value2 車両 • $value3 選択';
  }

  @override
  String legacyUia0ebdc2307(Object value1, Object value2, Object value3) {
    return '$value1 見える • $value2/$value3 ロード';
  }

  @override
  String legacyUi1d483a1343(Object value1) {
    return '$value1 はこの Sub User から削除します。';
  }

  @override
  String legacyUi02b84d460d(Object value1) {
    return '$value1 入力可能';
  }

  @override
  String get legacyUi65ad788d45 => '未利用の料金';

  @override
  String get legacyUi7bb4f2808b => 'Sub User は、割り当てられた車両にアクセスできます';

  @override
  String get legacyUi26b21a0d91 => 'ユーザーが障害者';

  @override
  String legacyUibceb1630f0(Object value1, Object value2) {
    return '$value1 ファイル - $value2 ドキュメントタイプ';
  }

  @override
  String get legacyUi107b9056eb => '運転手タイプのロード';

  @override
  String legacyUifd7e37cf51(Object value1, Object value2) {
    return '$value1 オブ $value2 ドライバー';
  }

  @override
  String legacyUi14b274c7ae(Object value1, Object value2) {
    return '$value1 オブ $value2 車両';
  }

  @override
  String legacyUi79a100acf7(Object value1) {
    return '$value1 消し去る';
  }

  @override
  String legacyUi26875fe2e3(Object value1, Object value2) {
    return '$value1ファイル - $value2 車両タイプ';
  }

  @override
  String legacyUi7970bd3e0b(Object value1) {
    return '$value1 は、入力できませんでした。';
  }

  @override
  String get legacyUi5eaf2646c3 => '車両タイプの充電';

  @override
  String get legacyUi6ca60537ae => '車両の書類に表示される';

  @override
  String get legacyUi4e3d045a97 => 'ユーザーから隠された';

  @override
  String get legacyUid3ce77345e => 'センサーの歴史';

  @override
  String legacyUi5aba89cd2f(Object value1) {
    return '$value1 数字のポイント';
  }

  @override
  String get legacyUie86a33f16a => 'すべての地質';

  @override
  String legacyUi5321a316d0(Object value1) {
    return '出典: $value1';
  }

  @override
  String legacyUifabeb88d9c(Object value1) {
    return '$value1 選択したもの';
  }

  @override
  String legacyUi343ceded71(Object value1) {
    return 'イベント by Geofence (top $value1)';
  }

  @override
  String legacyUide36170209(Object value1) {
    return 'トップ > トップ > $value1';
  }

  @override
  String legacyUi019e5212ef(Object value1, Object value2) {
    return '$value1 km/h (限界 $value2)';
  }

  @override
  String legacyUicaae0add4a(Object value1, Object value2) {
    return '$value1 アクティブな日$value2';
  }

  @override
  String legacyUi7911e1ad0c(Object value1, Object value2) {
    return '$value1 結果$value2';
  }

  @override
  String legacyUi15b175bbc9(Object value1) {
    return '生まれ変わった$value1';
  }

  @override
  String legacyUi92a50db48d(Object value1) {
    return '輸出$value1件';
  }

  @override
  String legacyUida6472ea1a(Object value1) {
    return '全$value1車両が含まれる';
  }

  @override
  String get legacyUib0c379b2f8 => '車両グループを選択';

  @override
  String get legacyUi23d6943e8b => '車両選び';

  @override
  String legacyUi47b7508acb(Object value1) {
    return 'ドンナ($value1)';
  }

  @override
  String legacyUid495bed9d8(Object value1) {
    return 'すべての視覚を選択する($value1)';
  }

  @override
  String legacyUi096909f019(Object value1, Object value2) {
    return '$value1 車両$value2';
  }

  @override
  String legacyUie003b8a491(Object value1) {
    return 'レポートタイプのためのマックス$value1日';
  }

  @override
  String legacyUif386fe6e70(Object value1) {
    return 'シンプル($value1)';
  }

  @override
  String get legacyUi706049c6a9 => 'センサーを選択';

  @override
  String legacyUi2841c7f501(Object value1) {
    return '「$value1」の検索結果はありません';
  }

  @override
  String legacyUi8002c1aa36(Object value1) {
    return '使用時間 $value1';
  }

  @override
  String legacyUieaa190f343(Object value1) {
    return '$value1 オープン';
  }

  @override
  String legacyUidc179fe07f(Object value1) {
    return '制限速度は 1 $value1 以上である必要があります。';
  }

  @override
  String legacyUi11003e8471(Object value1) {
    return '$value1チャンネル配信';
  }

  @override
  String legacyUidc7454d672(Object value1) {
    return '最後の救済 $value1';
  }

  @override
  String get legacyUi7968beb979 => 'コード -';

  @override
  String legacyUi0528ad37c9(Object value1, Object value2) {
    return '$value1 から $value2 へ';
  }

  @override
  String get legacyUiac2a036e38 => 'まだ活動なし';

  @override
  String legacyUi3a4361ec75(Object value1) {
    return '「$value1」は永久に削除されます。';
  }

  @override
  String get legacyUi50a9e13fce => '無名の地質';

  @override
  String legacyUi760cb5d683(Object value1, Object value2) {
    return '$value1 ポイント$value2';
  }

  @override
  String legacyUifa6e784713(Object value1) {
    return '消し去る #$value1';
  }

  @override
  String legacyUi27a25269f5(Object value1) {
    return 'フィン・アジュイ(${value1}m)';
  }

  @override
  String get legacyUi39706b5a17 => 'まだ、Geometry';

  @override
  String get legacyUi1bf6cb6c45 => '地理準備';

  @override
  String get legacyUi5d437ca98b => 'イベントはこの地質のためのトリックを引き起こすでしょう。';

  @override
  String get legacyUi6d8b4724c6 => 'ジオフィンが休止。';

  @override
  String get legacyUi7e9f5c3026 => '地図に少なくとも2点を描く。';

  @override
  String get legacyUi28134edb87 => 'Edit on マップ';

  @override
  String get legacyUi0f873fbc31 => '地図に描く';

  @override
  String legacyUi48f6c8c8ac(Object value1) {
    return '${value1}m た';
  }

  @override
  String legacyUicde59da67c(Object value1) {
    return '$value1分';
  }

  @override
  String get legacyUi4bd1e22ea7 => '未定のルート';

  @override
  String legacyUi198f442dfb(Object value1) {
    return 'ヴェルテックス $value1';
  }

  @override
  String legacyUibae08b3767(Object value1, Object value2) {
    return 'ルート $value1 : $value2';
  }

  @override
  String get legacyUi93039e609d => '設定なし';

  @override
  String get legacyUid33a96e366 => 'Pick on map マップ';

  @override
  String get legacyUiecd575d434 => 'ライブマップと近接警報に表示されます。';

  @override
  String get legacyUi92a172ce15 => '警告から隠れ、リストに残る。';

  @override
  String get legacyUi8019307fe5 => '無名 POI';

  @override
  String get legacyUid14e0c02a9 => 'ライブ・トラッキング可用';

  @override
  String legacyUic814ea2b6e(Object value1) {
    return 'サービス開始:$value1';
  }

  @override
  String legacyUic926abedfd(Object value1) {
    return 'サービス終了時点: $value1';
  }

  @override
  String legacyUiae0052da76(Object value1) {
    return 'サービス提供者数:$value1';
  }

  @override
  String legacyUi633ec01c21(Object value1, Object value2) {
    return '$value1日 $value2日';
  }

  @override
  String get legacyUicf765512cc => '送信…';

  @override
  String get legacyUi50756f98a3 => '更新要請';

  @override
  String legacyUid52adacef9(Object value1) {
    return '質問 #$value1';
  }

  @override
  String get legacyUicfeb791a76 => '申請期限';

  @override
  String legacyUif0d8958371(Object value1, Object value2, Object value3,
      Object value4, Object value5) {
    return '$value1\n$value2 - $value3日間\n$value4 $value5\n\nサービスの延長前に、管理者が支払いを確認する必要があります。';
  }

  @override
  String get legacyUifdb17036d5 => 'OpenVTS ユーザー';

  @override
  String legacyUif7e83b3f19(Object value1) {
    return 'デフォルトにリセット($value1)';
  }

  @override
  String legacyUi54e519da7f(Object value1) {
    return 'エラー:$value1';
  }

  @override
  String get legacyUi7eb29d3565 => '日付 & 時刻';

  @override
  String get legacyUib1deb07e61 => 'オープン Geofence';

  @override
  String get legacyUi1dce4bf43b => 'オープン POI';

  @override
  String get legacyUi4a0d050737 => 'オープンルート';

  @override
  String get legacyUib6bd42e4e7 => '進行中';

  @override
  String get legacyUi91edf8aff9 => '旅の途中';

  @override
  String get legacyUi20c7c5522f => '準備';

  @override
  String get legacyUi0a2b58e839 => '任命なし';

  @override
  String get legacyUi6cf3d41f08 => 'トリプス全';

  @override
  String get legacyUif7a616a336 => 'アクセスブロック';

  @override
  String get legacyUiac7b5dd3a8 => '受信者未利用';

  @override
  String get legacyUi936d2e8552 => '車両問題';

  @override
  String get legacyUi51cea59031 => '道路問題';

  @override
  String get legacyUia972b55b1a => '配送の問題を説明します。';

  @override
  String get legacyUie0cdc02f99 => '12時間';

  @override
  String get legacyUif910251f7c => '24時間 時間';

  @override
  String get legacyUi34ce147724 => '左は右';

  @override
  String get legacyUida502a644e => '右 左';

  @override
  String get legacyUiec45717e13 => '詳細はディスパイプでご連絡ください。';

  @override
  String get legacyUi8a783eb3d6 => '認定された任務';

  @override
  String get legacyUi00e1e19595 => 'トリップ開始';

  @override
  String get legacyUi0015b1903d =>
      'トリップは通常、車両テレメトリーから始まります。このマニュアルは、旅の開始時にのみ使用してください。';

  @override
  String get legacyUib20bd98ae2 => 'コメント追加';

  @override
  String get legacyUi42477e82cf => '航海をオープンできない。';

  @override
  String get legacyUiea0bd6ff3d => '完全停止';

  @override
  String get legacyUi3d93beaa39 => '空のファイルを最大 5 MB まで選択します。';

  @override
  String get legacyUid2085cce0d => 'アップロードするファイルを選択します。';

  @override
  String get legacyUid0193e6956 => 'ドキュメントの種類を選択します。';

  @override
  String get legacyUif378218081 => '少なくとも2つの文字を入力します。';

  @override
  String get legacyUi63f72dce85 => '選択ファイル';

  @override
  String get legacyUi1255774559 => '今日の任務';

  @override
  String get legacyUi3528465759 => '完成したトリプス';

  @override
  String get legacyUi28793a4155 => '完成停止';

  @override
  String get legacyUi1683af6ce8 => '待合室停留';

  @override
  String mobilePluralTrips(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件の走行',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralBlockedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ブロック済みの車両 $count 台を除外しました。',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralSelectedVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台の車両を選択中',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralUsers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 人のユーザー',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralActiveDays(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '稼働日数 $count 日',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralResults(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件の結果',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralVehicles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台の車両',
    );
    return '$_temp0';
  }

  @override
  String mobilePluralPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 地点',
    );
    return '$_temp0';
  }

  @override
  String get relativeJustNow => 'たった今';

  @override
  String relativeMinutesAgo(int count) {
    return '${count}m前';
  }

  @override
  String relativeHoursAgo(int count) {
    return '$count時間前';
  }

  @override
  String relativeDaysAgo(int count) {
    return '${count}D 以前';
  }

  @override
  String get relativeYesterday => '昨日';

  @override
  String savingChangesForTab(String tab) {
    return '$tab 変えられる…';
  }

  @override
  String unsavedChangesForTab(String tab) {
    return '$tab 変更を無効にしました。';
  }

  @override
  String get saving => '保存中…';

  @override
  String validationRequired(String field) {
    return '$fieldは必須です';
  }

  @override
  String validationAscii(String field) {
    return '$field は ASCII 文字のみを含む必要があります';
  }

  @override
  String validationMinCharacters(String field, int count) {
    return '$field は少なくとも $count 文字でなければなりません';
  }

  @override
  String validationMaxCharacters(String field, int count) {
    return '$field は $count 文字またはそれより少ないでなければなりません';
  }

  @override
  String validationMinDigits(String field, int count) {
    return '$field は少なくとも $count 桁でなければなりません';
  }

  @override
  String validationMaxDigits(String field, int count) {
    return '$field は $count 桁またはそれ以下でなければなりません';
  }

  @override
  String validationNumeric(String field) {
    return '$field は数字でなければならない';
  }

  @override
  String validationMinimumCharacters(int count) {
    return '最低$count文字';
  }

  @override
  String get validationValidEmail => '正しい電子メールアドレスを入力する';

  @override
  String get validationValidNumber => '正規の番号を入力する';

  @override
  String get validationNonnegativeCredits => 'クレジットはネガティブにならない';

  @override
  String get validationConfirmPassword => 'パスワードを確認してください';

  @override
  String get validationPasswordsMismatch => 'パスワードは一致しない';

  @override
  String get validationStandardVin =>
      'VIN は 17 文字のアルファナウマリ文字でなければなりません(I、O、Q を除く)';

  @override
  String get validationVinAlphanumeric => 'VINは文字と数字のみを含むべきです';

  @override
  String get validationThisField => 'このフィールド';

  @override
  String get validationFieldSimNumber => 'SIM ナンバー';

  @override
  String get mobileDataBackup => 'データバックアップ';

  @override
  String get mobileEffectiveRetention => '効果的な保留';

  @override
  String get mobileAdministratorLimit => '管理者制限';

  @override
  String get mobilePolicySource => '政策源';

  @override
  String mobileUseAdministratorPolicy(String value1) {
    return '管理者ポリシーの使用($value1)';
  }

  @override
  String get mobileRetentionCleanupNotice =>
      '保存期間より古い歴史的テレメトリは、予定されたクリーニングによって削除されます。増加した保存は、削除されたデータを復元しません。';

  @override
  String mobileRetentionLimitError(String value1) {
    return '保管期間は$value1日を超えることはできません。';
  }

  @override
  String get mobileRetentionLoadError => 'データ保存を無効にする方法';

  @override
  String get mobileRetentionSaveError => 'データ保存を防ぐことができない';

  @override
  String get mobileRetentionSaved => 'データ保存更新';

  @override
  String get mobileRetentionUnsupported =>
      'サーバーがサポートされていない保存ポリシーを返しました。編集は障害者です。';

  @override
  String get mobileDiscardDetailChanges => '変化は失われるでしょう。続ける?';

  @override
  String get mobileLiveTrackingReconnecting => '再接続の追跡…';

  @override
  String get mobileLastConnection => '最後の接続';

  @override
  String get mobileTeamLoadError => 'チームは積み上げられなかった。';

  @override
  String get mobilePermissionsLoadError => '許可は充電できませんでした。';

  @override
  String get mobileActivityLoadError => 'アクティビティは充電できませんでした。';

  @override
  String get mobilePermissionsRetryError =>
      'ライセンスをダウンロードしたり保存したりできません。再度お試しください。';

  @override
  String get mobilePermissionMaps => '地図';

  @override
  String get mobilePermissionLandmarks => '地図';

  @override
  String get mobilePermissionShareTracking => 'トレーニングリンク';

  @override
  String get mobilePrivacyPolicyLink => 'プライバシーポリシー';

  @override
  String get mobilePageLinkError => 'このページを開くことができません。再度お試しください。';

  @override
  String get mobileInvalidServerQr => 'この QR コードには有効なサーバー URL が含まれていません。';

  @override
  String get mobileServerUrlUpdated => 'URL 更新';

  @override
  String get mobileServerUrlSaveFailed => 'このサーバーを保存できません URL。再度試してみる';

  @override
  String get mobileCameraConfigureManually => 'カメラ未使用。URL サーバーを手動で設定します。';

  @override
  String get mobileScanServerQr => 'サーバーQRコード';

  @override
  String get mobileServerQrInstruction =>
      'あなたのカメラを、API URLの完全な番号を含むQRコードに指し示します。';

  @override
  String get mobileCameraPermissionManual => 'カメラ未使用。カメラの許可を確認するか、手動で設定します。';

  @override
  String get mobileCameraUnavailableDevice => 'カメラスキャンはこのデバイスでは利用できません。';

  @override
  String get mobileConfigureManually => '手動で設定';

  @override
  String get mobileScanServerQrAction => 'サーバーQRコード';

  @override
  String get mobileTrackingVehicleUnavailable =>
      'この車両は利用できなくなり、またはあなたのアカウントに割り当てられなくなりました。';

  @override
  String get mobileClusterSafetyDescription =>
      '近くの車両集団。密度の高いビューは、地図が反応するように自動的にグループ化されます。';

  @override
  String get mobileWaitingForVehicle => '車を待つと・・・…';

  @override
  String get mobileLicenseTrackingBlocked => '追跡不可:ライセンスブロック';

  @override
  String get mobileServiceTrackingBlocked => '追跡不可:サービスがブロックされた';

  @override
  String get mobileNoTrackingDevice => '追跡装置が割り当てられていない';

  @override
  String get mobileVehicleTracking => '車両追跡';

  @override
  String get mobileLastGps => '最後のGPS';

  @override
  String get mobileCurrentMonthTransactionsEmpty => '今月は取引なし。';

  @override
  String get mobileViewAllHistory => 'すべての歴史を見る';

  @override
  String get mobileTrackVehicle => 'トラック車両';

  @override
  String get mobileGpsTimeUnavailable => 'GPS タイムスタンプ 未使用';

  @override
  String get mobileWaitingGps => 'GPS 場所の見学';

  @override
  String get mobileLiveConnectionConnected => 'ライブ接続 接続';

  @override
  String get mobilePauseFollowVehicle => '車両の後ろに休憩';

  @override
  String get mobileFollowVehicle => '車両を追跡';

  @override
  String get mobileVehicleNoLocation => 'この車両はまだ有効な場所はありません。';

  @override
  String get mobileLoadingVehicle => '車両の充電…';

  @override
  String get mobileVehicleLoadRetry => 'この車両を積み上げることはできません。リトル';

  @override
  String get mobileErrorSessionExpired => 'あなたのセッションが終了しました。再度サインしてください。';

  @override
  String get mobileErrorAccessDenied => 'あなたはこの情報にアクセスできません。';

  @override
  String get mobileErrorUnavailable => 'この情報はもはや利用できません。';

  @override
  String get mobileErrorTimeout => '要望がタイムアップ。再度お試しください。';

  @override
  String get mobileErrorRateLimit => '要求が多すぎる。しばらく待って、また試してみてください。';

  @override
  String get mobileErrorServiceUnavailable => 'この情報は一時的に利用できません。後で再度お試しください。';

  @override
  String get mobileErrorConnection => '接続できない。インターネット接続を確認して、もう一度試してみてください。';

  @override
  String get mobileErrorSecureConnection => '安全な接続は確立できませんでした。後で再度お試しください。';

  @override
  String get mobileErrorCancelled => '申請はキャンセルされました。再度お試しください。';

  @override
  String get mobileErrorRequest => '要求を完了できない。再度お試しください。';

  @override
  String get mobileErrorTimeZone => '自分のタイムゾーンを検出できない。アプリを再起動して、もう一度試してみてください。';

  @override
  String get adminLogBilling => '請求';

  @override
  String get adminAddDevice => 'デバイスを追加';

  @override
  String get mobileBlockedOnPage => 'ページにブロック';

  @override
  String get mobileExpiringOnPage => 'ページの外出';

  @override
  String get validationAccountNameLetter => '名前は少なくとも1文字を含む必要があります';

  @override
  String get validationAccountNameCharacters => '名前は無効な文字を含む';

  @override
  String get validationAccountNameSpaces => '名称は連続スペースを含むことができない';

  @override
  String get validationAccountUsernameLetter => 'ユーザー名は少なくとも1文字を含む必要があります';

  @override
  String get validationAccountUsernameCharacters => 'ユーザー名には無効な文字が含まれています';

  @override
  String get validationAccountAddressText => '住所は無効なテキストを含む';

  @override
  String get validationAccountPostal => '正規郵便コードを入力する';

  @override
  String get mobileCreateDriverError => 'ドライバーを作ることはできない。';

  @override
  String get mobileCreateSubuserError => 'サブユーザーを作成できない';

  @override
  String get mobileLabelErrorRetry => '再試行';

  @override
  String get mobileLabelLoadMore => 'ロード More';

  @override
  String get mobileLabelDateEnd => '終日 デート';

  @override
  String get mobileLabelValidationScopeRequired => '少なくとも one 車両を選択してください';

  @override
  String get mobileLabelFilterAlertSeverity => '重力';

  @override
  String get mobileLabelFilterAlertAckAcknowledged => '認定';

  @override
  String get mobileLabelFilterLogsCategory => 'カテゴリ';

  @override
  String get mobileLabelFilterSensorSensor => 'センサー';

  @override
  String get mobileLabelCatalogDetailsTitle => '車両の詳細';

  @override
  String get mobileLabelCatalogOverspeedTitle => '速度超過';

  @override
  String get mobileLabelCatalogGeofenceTitle => 'ジオフェンス';

  @override
  String get mobileLabelCatalogSensorTitle => 'センサー';

  @override
  String get mobileLabelKpiEngineHours => 'エンジン時間';

  @override
  String get mobileLabelKpiCritical => '批判';

  @override
  String get mobileLabelKpiAcknowledged => '認定';

  @override
  String get mobileLabelDetailCopied => 'コピー';

  @override
  String get mobileLabelDetailCopy => 'コピー';

  @override
  String get mobileConfigureSensor => 'センサー設定';

  @override
  String get mobileCommandType => 'コマンドタイプ';

  @override
  String get mobileCommandFields => '送信前にコマンドの位置保持者を置き換える';

  @override
  String get backendDiskPool => 'バックエンド Disk Pool';

  @override
  String get listenerDiskPool => 'ディスク・プールの聴き方';

  @override
  String get diskPoolData => 'ディスク・プールデータ';

  @override
  String get poolUnavailable => 'コンタクト 未利用';

  @override
  String get poolPending => '処理を待つ予想された記録';

  @override
  String get jobVehicleId => '車両ID';

  @override
  String get jobDistance => '距離';

  @override
  String get jobMoving => '走行中';

  @override
  String get jobTrips => '走行履歴';

  @override
  String get jobStatus => 'ステータス';

  @override
  String get jobVehicle => '車両';

  @override
  String get jobVelocity => '速度';

  @override
  String get jobEngine => 'エンジン';

  @override
  String get jobIdle => 'アイドリング';

  @override
  String get jobStopped => '停車中';

  @override
  String get jobAlerts => 'アラート';

  @override
  String get jobType => 'タイプ';

  @override
  String get jobTop => '最大速度';

  @override
  String get jobAverage => '平均速度';

  @override
  String get jobStart => '開始';

  @override
  String get jobEnd => '終点';

  @override
  String get jobLocation => '場所';

  @override
  String get jobDriver => 'ドライバー';

  @override
  String get jobTimestamp => '日付と時間';

  @override
  String get jobCreateError => '報告は生成できませんでした。';

  @override
  String get jobSeeSaved => '保存レポートを見る';

  @override
  String get jobSpeedLimit => 'スピード制限';

  @override
  String get jobUnavailable => '選択肢はもはや利用できません。';

  @override
  String get mobileAcknowledgement => '認定';

  @override
  String get fleetAllLabel => 'すべて';

  @override
  String get fleetTimeline => 'タイムライン';

  @override
  String get homeVersion => 'バージョン';

  @override
  String get jobEmptyPlan => 'この期間に任意の割り当てはありません';

  @override
  String get jobEventTime => 'イベント時間';

  @override
  String get jobLast => '最新更新';

  @override
  String get jobGaps => 'レポートガラス';

  @override
  String get jobIgnition => 'イグニッション';

  @override
  String get jobPacketType => 'パッケージタイプ';

  @override
  String get jobNotes => 'ノート';

  @override
  String get jobLocalTime => '現地デバイス時間で表示される時刻';

  @override
  String get jobZone => 'タイムゾーン';

  @override
  String get jobYes => 'はい';

  @override
  String get jobNo => 'いいえ';

  @override
  String get jobLoadError => '報告書は載せられなかった。';

  @override
  String get mapFloat => 'オープンフローティングマップ';

  @override
  String get mapFloatError =>
      '浮動地図を開くことができません。Android 設定で OpenVTS の画像の許可を確認してください。';

  @override
  String get cameraLive => 'ライブ映像';

  @override
  String get cameraLiveBadge => 'ライブ';

  @override
  String get cameraOffline => 'オフラインダッシュカム。再接続して、ライブまたは録音されたビデオを表示します。';

  @override
  String get cameraReplayFailed => 'レコードを載せられなかった。接続を確認して、再度試してみてください。';

  @override
  String get cameraMute => 'ミュート';

  @override
  String get cameraUnmute => 'ミュート解除';

  @override
  String get cameraVolume => '動画の音量';

  @override
  String get cameraTalk => 'ドライバーと通話';

  @override
  String get cameraStopTalk => 'マイクをオフにする';

  @override
  String get cameraMicPermission => 'マイクのアクセスを許可して、運転手と話す。';

  @override
  String get cameraTalkFailed => 'インターコムは利用できません。マイクを切る。';

  @override
  String get cameraResize => 'ドラッグしてサイズを変更';

  @override
  String get cameraMove => 'ドラッグして動画を移動';

  @override
  String get cameraSpeed => '再生速度';

  @override
  String get cameraReconnect => '再接続…';

  @override
  String get cameraChannel => 'チャンネル';

  @override
  String get cameraAddWindow => '新しいウィンドウでチャンネルを開く';

  @override
  String get cameraFloat => 'ピクチャー イン ピクチャーで動画を開く';

  @override
  String get cameraFloatError =>
      '浮遊動画を開くことができません。Android 設定で OpenVTS の画像の許可を確認してください。';

  @override
  String get cameraShowWindow => '窓を前面に';

  @override
  String cameraWindowLimit(int count) {
    return '同時に最大$countのビデオウィンドウを開くことができます。別のチャンネルを開くために窓を閉じます。';
  }

  @override
  String get cameraWait => 'カメラに接続する…';

  @override
  String get cameraRecordingWait => '録音の充電…';

  @override
  String get cameraNoFrames => 'ダッシュカムの動画はありません。接続を確認してリリース。';

  @override
  String get cameraPaused => 'アプリが背景にあったときにビデオは停止した。';

  @override
  String get cameraFailed => 'ライブビデオは利用できません。カメラとアクセスをチェック。';

  @override
  String get cameraReplay => '録画再生';

  @override
  String get cameraRange => '過去の間隔を最大24時間まで選択してください。';

  @override
  String get cameraNoVideo => 'この時間と品質の記録はありません。別の時間や質を試してみてください。';

  @override
  String get cameraBusy =>
      'オフラインまたはオフラインのカメラ。他のライブまたは再生ウィンドウを閉じ、もう一度試してみてください。';

  @override
  String get cameraReplayEnd => '選択したレコーディングの終了';

  @override
  String get cameraPlay => '動画を再生';

  @override
  String get cameraExpand => '全画面表示';

  @override
  String get cameraShrink => '全画面表示を終了';

  @override
  String get cameraQuality => '録画画質';

  @override
  String get cameraOptimized => '楽観化';

  @override
  String get mapReplayLabel => '再生';

  @override
  String get mapEventsLabel => 'イベント';
}
