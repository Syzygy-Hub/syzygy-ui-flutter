/// Every built-in English string used by Syzygy components. Pass your own to
/// `SyzygyThemeProvider(strings: ...)` to translate or reword them.
class SyzygyStrings {
  const SyzygyStrings({
    this.confirm = 'Confirm',
    this.cancel = 'Cancel',
    this.retry = 'Retry',
    this.back = 'Back',
    this.selectDate = 'Select date',
    this.selectTime = 'Select time',
    this.search = 'Search',
    this.searchHint = 'Search...',
    this.clearSearch = 'Clear search',
    this.showPassword = 'Show password',
    this.hidePassword = 'Hide password',
    this.noConnection = 'No internet connection',
    this.phoneNumber = 'Phone number',
    this.selectCountry = 'Select country',
    this.passwordWeak = 'Weak',
    this.passwordFair = 'Fair',
    this.passwordStrong = 'Strong',
    this.passwordVeryStrong = 'Very Strong',
    this.passwordStrength = _passwordStrength,
    this.otpLabel = _otpLabel,
    this.decrease = 'Decrease',
    this.increase = 'Increase',
    this.quantity = _quantity,
    this.addTag = 'Add tag',
    this.removeTag = _removeTag,
    this.loading = 'Loading',
    this.progress = 'Progress',
    this.percent = _percent,
    this.imageFailed = 'Image failed to load',
    this.unreadCount = _unreadCount,
    this.newItem = 'New',
    this.pageOf = _pageOf,
    this.rating = _rating,
    this.stars = _stars,
    this.colorSwatch = 'Color swatch',
    this.popover = 'Popover',
    this.stepCompleted = 'completed',
    this.stepCurrent = 'current',
    this.trendUp = 'Up',
    this.trendDown = 'Down',
    this.trendNeutral = 'No change',
    this.errorTitle = 'Something went wrong',
    this.emptyTitle = 'Nothing here yet',
    this.emptyMessage = 'There is nothing to show.',
    this.justNow = 'just now',
    this.minutesAgo = _minutesAgo,
    this.hoursAgo = _hoursAgo,
    this.daysAgo = _daysAgo,
    this.inMinutes = _inMinutes,
    this.inHours = _inHours,
    this.inDays = _inDays,
  });

  final String confirm;
  final String cancel;
  final String retry;
  final String back;
  final String selectDate;
  final String selectTime;
  final String search;
  final String searchHint;
  final String clearSearch;
  final String showPassword;
  final String hidePassword;
  final String noConnection;
  final String phoneNumber;
  final String selectCountry;
  final String passwordWeak;
  final String passwordFair;
  final String passwordStrong;
  final String passwordVeryStrong;
  final String Function(String strength) passwordStrength;
  final String Function(int length) otpLabel;
  final String decrease;
  final String increase;
  final String Function(int value) quantity;
  final String addTag;
  final String Function(String tag) removeTag;
  final String loading;
  final String progress;
  final String Function(int percent) percent;
  final String imageFailed;
  final String Function(int count) unreadCount;
  final String newItem;
  final String Function(int page, int count) pageOf;
  final String Function(int rating, int max) rating;
  final String Function(int count) stars;
  final String colorSwatch;
  final String popover;
  final String stepCompleted;
  final String stepCurrent;
  final String trendUp;
  final String trendDown;
  final String trendNeutral;
  final String errorTitle;
  final String emptyTitle;
  final String emptyMessage;
  final String justNow;
  final String Function(int count) minutesAgo;
  final String Function(int count) hoursAgo;
  final String Function(int count) daysAgo;
  final String Function(int count) inMinutes;
  final String Function(int count) inHours;
  final String Function(int count) inDays;

  /// Returns a copy with the given strings replaced.
  SyzygyStrings copyWith({
    String? confirm,
    String? cancel,
    String? retry,
    String? back,
    String? selectDate,
    String? selectTime,
    String? search,
    String? searchHint,
    String? clearSearch,
    String? showPassword,
    String? hidePassword,
    String? noConnection,
    String? phoneNumber,
    String? selectCountry,
    String? passwordWeak,
    String? passwordFair,
    String? passwordStrong,
    String? passwordVeryStrong,
    String Function(String strength)? passwordStrength,
    String Function(int length)? otpLabel,
    String? decrease,
    String? increase,
    String Function(int value)? quantity,
    String? addTag,
    String Function(String tag)? removeTag,
    String? loading,
    String? progress,
    String Function(int percent)? percent,
    String? imageFailed,
    String Function(int count)? unreadCount,
    String? newItem,
    String Function(int page, int count)? pageOf,
    String Function(int rating, int max)? rating,
    String Function(int count)? stars,
    String? colorSwatch,
    String? popover,
    String? stepCompleted,
    String? stepCurrent,
    String? trendUp,
    String? trendDown,
    String? trendNeutral,
    String? errorTitle,
    String? emptyTitle,
    String? emptyMessage,
    String? justNow,
    String Function(int count)? minutesAgo,
    String Function(int count)? hoursAgo,
    String Function(int count)? daysAgo,
    String Function(int count)? inMinutes,
    String Function(int count)? inHours,
    String Function(int count)? inDays,
  }) => SyzygyStrings(
    confirm: confirm ?? this.confirm,
    cancel: cancel ?? this.cancel,
    retry: retry ?? this.retry,
    back: back ?? this.back,
    selectDate: selectDate ?? this.selectDate,
    selectTime: selectTime ?? this.selectTime,
    search: search ?? this.search,
    searchHint: searchHint ?? this.searchHint,
    clearSearch: clearSearch ?? this.clearSearch,
    showPassword: showPassword ?? this.showPassword,
    hidePassword: hidePassword ?? this.hidePassword,
    noConnection: noConnection ?? this.noConnection,
    phoneNumber: phoneNumber ?? this.phoneNumber,
    selectCountry: selectCountry ?? this.selectCountry,
    passwordWeak: passwordWeak ?? this.passwordWeak,
    passwordFair: passwordFair ?? this.passwordFair,
    passwordStrong: passwordStrong ?? this.passwordStrong,
    passwordVeryStrong: passwordVeryStrong ?? this.passwordVeryStrong,
    passwordStrength: passwordStrength ?? this.passwordStrength,
    otpLabel: otpLabel ?? this.otpLabel,
    decrease: decrease ?? this.decrease,
    increase: increase ?? this.increase,
    quantity: quantity ?? this.quantity,
    addTag: addTag ?? this.addTag,
    removeTag: removeTag ?? this.removeTag,
    loading: loading ?? this.loading,
    progress: progress ?? this.progress,
    percent: percent ?? this.percent,
    imageFailed: imageFailed ?? this.imageFailed,
    unreadCount: unreadCount ?? this.unreadCount,
    newItem: newItem ?? this.newItem,
    pageOf: pageOf ?? this.pageOf,
    rating: rating ?? this.rating,
    stars: stars ?? this.stars,
    colorSwatch: colorSwatch ?? this.colorSwatch,
    popover: popover ?? this.popover,
    stepCompleted: stepCompleted ?? this.stepCompleted,
    stepCurrent: stepCurrent ?? this.stepCurrent,
    trendUp: trendUp ?? this.trendUp,
    trendDown: trendDown ?? this.trendDown,
    trendNeutral: trendNeutral ?? this.trendNeutral,
    errorTitle: errorTitle ?? this.errorTitle,
    emptyTitle: emptyTitle ?? this.emptyTitle,
    emptyMessage: emptyMessage ?? this.emptyMessage,
    justNow: justNow ?? this.justNow,
    minutesAgo: minutesAgo ?? this.minutesAgo,
    hoursAgo: hoursAgo ?? this.hoursAgo,
    daysAgo: daysAgo ?? this.daysAgo,
    inMinutes: inMinutes ?? this.inMinutes,
    inHours: inHours ?? this.inHours,
    inDays: inDays ?? this.inDays,
  );

  static String _passwordStrength(String s) => 'Password strength: $s';
  static String _otpLabel(int n) => 'One-time passcode entry, $n digits';
  static String _quantity(int v) => 'Quantity: $v';
  static String _removeTag(String t) => 'Remove $t';
  static String _percent(int p) => '$p percent';
  static String _unreadCount(int c) => '$c unread';
  static String _pageOf(int p, int c) => 'Page $p of $c';
  static String _rating(int r, int m) => 'Rating: $r out of $m stars';
  static String _stars(int n) => '$n star${n == 1 ? '' : 's'}';
  static String _minutesAgo(int n) => '$n min ago';
  static String _hoursAgo(int n) => '$n h ago';
  static String _daysAgo(int n) => '$n day${n == 1 ? '' : 's'} ago';
  static String _inMinutes(int n) => 'in $n min';
  static String _inHours(int n) => 'in $n h';
  static String _inDays(int n) => 'in $n day${n == 1 ? '' : 's'}';
}
