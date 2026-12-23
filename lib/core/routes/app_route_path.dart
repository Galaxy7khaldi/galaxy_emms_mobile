enum AppRoutePath {
  onBoarding(path: '/'),
  login(path: '/login'),
  home(path: '/home');

  const AppRoutePath({required this.path});

  final String path;
}
