class AuthState {
  static String? accessToken;

  static bool get isLoggedIn => accessToken != null;
}
