import 'package:google_sign_in/google_sign_in.dart';
import '../core/api_client.dart';
import '../core/api_constants.dart';
import '../models/user_model.dart';
import 'session_manager.dart';

class SendOtpResponse {
  final String message;
  final dynamic userId;
  final String? type;
  final String? action;

  SendOtpResponse({
    required this.message,
    required this.userId,
    this.type,
    this.action,
  });

  factory SendOtpResponse.fromJson(Map<String, dynamic> json) {
    return SendOtpResponse(
      message: json['message']?.toString() ?? 'OTP sent',
      userId: json['userId'] ?? json['user_id'] ?? json['id'],
      type: json['type']?.toString(),
      action: json['action']?.toString(),
    );
  }
}

class AuthResponse {
  final String message;
  final String token;
  final UserModel user;

  AuthResponse({
    required this.message,
    required this.token,
    required this.user,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      message: json['message']?.toString() ?? 'Success',
      token: json['token']?.toString() ?? '',
      user: UserModel.fromJson(
        json['user'] is Map<String, dynamic> ? json['user'] : {},
      ),
    );
  }
}

class AuthService {
  /// Sends an OTP code to email or phone number for login or register
  static Future<SendOtpResponse> sendOtp({
    required String identifier,
    required String action, // 'login' or 'register'
  }) async {
    final endpoint =
        action == 'login' ? ApiConstants.sendOtp : ApiConstants.register;

    final response = await ApiClient.post(
      endpoint,
      body: {
        'identifier': identifier.trim(),
        'action': action,
      },
    );

    return SendOtpResponse.fromJson(response as Map<String, dynamic>);
  }

  /// Verifies 6-digit OTP code and persists token + user upon success
  static Future<AuthResponse> verifyOtp({
    required dynamic userId,
    required String otp,
  }) async {
    final response = await ApiClient.post(
      ApiConstants.verifyOtp,
      body: {
        'userId': userId,
        'otp': otp.trim(),
      },
    );

    final authRes = AuthResponse.fromJson(response as Map<String, dynamic>);

    if (authRes.token.isNotEmpty) {
      await SessionManager.saveSession(
        token: authRes.token,
        user: authRes.user,
      );
    }

    return authRes;
  }

  static final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
    serverClientId: '363178141500-qkcs3su9hsg96qlrmu0dbfv7q8e5rji9.apps.googleusercontent.com',
  );

  /// Performs real Google Sign-In via native Google Play Services / Web GIS
  static Future<AuthResponse?> signInWithGoogle() async {
    try {
      await _googleSignIn.signOut().catchError((_) => null);

      final GoogleSignInAccount? account = await _googleSignIn.signIn();
      if (account == null) {
        return null; // User cancelled
      }

      final GoogleSignInAuthentication auth = await account.authentication;
      final String? idToken = auth.idToken;

      return await googleLogin(
        credential: idToken,
        email: account.email,
        name: account.displayName,
        isMock: false,
      );
    } catch (e) {
      rethrow;
    }
  }

  /// Google login with credential token or mock profile
  static Future<AuthResponse> googleLogin({
    String? credential,
    String? email,
    String? name,
    bool isMock = false,
  }) async {
    final response = await ApiClient.post(
      ApiConstants.googleLogin,
      body: {
        if (credential != null) 'credential': credential,
        if (email != null) 'email': email,
        if (name != null) 'name': name,
        'isMock': isMock,
      },
    );

    final authRes = AuthResponse.fromJson(response as Map<String, dynamic>);

    if (authRes.token.isNotEmpty) {
      await SessionManager.saveSession(
        token: authRes.token,
        user: authRes.user,
      );
    }

    return authRes;
  }

  /// Updates personal details or onboarding role/location
  static Future<UserModel> updateProfile({
    String? profession,
    String? location,
    String? firstName,
    String? lastName,
    String? companyName,
    String? bio,
    dynamic age,
  }) async {
    final body = <String, dynamic>{};
    if (profession != null) body['profession'] = profession;
    if (location != null) body['location'] = location;
    if (firstName != null) body['first_name'] = firstName;
    if (lastName != null) body['last_name'] = lastName;
    if (companyName != null) body['company_name'] = companyName;
    if (bio != null) body['bio'] = bio;
    if (age != null) body['age'] = age;

    await ApiClient.put(
      ApiConstants.profile,
      body: body,
    );

    // Refresh full profile with merged user + profile columns from backend
    final updatedUser = await getProfile();
    return updatedUser;
  }

  /// Fetches latest user profile from server
  static Future<UserModel> getProfile() async {
    final response = await ApiClient.get(ApiConstants.profile);
    final user = UserModel.fromJson(response as Map<String, dynamic>);
    await SessionManager.updateUser(user);
    return user;
  }

  /// Fetches dashboard statistics from server
  static Future<Map<String, dynamic>> getDashboard() async {
    final response = await ApiClient.get(ApiConstants.dashboard);
    if (response is Map && response['stats'] is Map) {
      return Map<String, dynamic>.from(response['stats']);
    }
    return <String, dynamic>{};
  }

  /// Logs user out and clears session
  static Future<void> logout() async {
    try {
      await ApiClient.post(ApiConstants.logout);
    } catch (_) {
      // Continue clearing local session even if network fails
    }
    await SessionManager.clearSession();
  }
}

