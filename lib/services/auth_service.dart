import 'package:amazon_cognito_identity_dart_2/cognito.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  // Singleton pattern
  static final AuthService instance = AuthService._internal();

  factory AuthService() => instance;

  AuthService._internal();

  // Replace with your actual AWS Cognito details
  final _userPool = CognitoUserPool(
    'YOUR_COGNITO_USER_POOL_ID',       // e.g. us-east-1_Abc123Xyz
    'YOUR_COGNITO_APP_CLIENT_ID',      // e.g. 4p1q2r3s4t5u6v7w8x9y0zabc
  );
  final _storage = SharedPreferences.getInstance();

  CognitoUser? _cognitoUser;
  CognitoUserSession? _session;
  String? _userRole;

  Future<void> signUpClient({
    required String email,
    required String password,
  }) async {
    final attributes = [
      AttributeArg(name: 'email', value: email),
      AttributeArg(name: 'custom:role', value: 'client'),
    ];
    final result = await _userPool.signUp(email, password, userAttributes: attributes);

    if (!result.userConfirmed!) {
      final cognitoUser = CognitoUser(email, _userPool);
      await cognitoUser.confirmRegistration(result.userSub!);
    }
  }

  /// Returns true if login is successful
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    try {
      _cognitoUser = CognitoUser(email, _userPool);
      final authDetails = AuthenticationDetails(username: email, password: password);
      _session = await _cognitoUser!.authenticateUser(authDetails);

      final attributes = await _cognitoUser!.getUserAttributes();

      _userRole = attributes
          ?.firstWhere(
            (attr) => attr.getName() == 'custom:role',
        orElse: () => CognitoUserAttribute(name: 'custom:role', value: 'client'),
      )
          .getValue();

      // await _storage.write(key: 'idToken', value: _session?.getIdToken().getJwtToken());
      // await _storage.write(key: 'accessToken', value: _session?.getAccessToken().getJwtToken());

      return true;
    } catch (e) {
      _session = null;
      _userRole = null;
      rethrow;
    }
  }

  Future<void> signOut() async {
    await _cognitoUser?.signOut();
    // await _storage.deleteAll();
    _session = null;
    _userRole = null;
  }

  bool get isAuthenticated => _session != null && _session!.isValid();
  bool get isAdmin => _userRole == 'admin';
  bool get isClient => _userRole == 'client';
}
