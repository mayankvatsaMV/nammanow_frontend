// import 'dart:convert';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:http/http.dart' as http;
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:jwt_decoder/jwt_decoder.dart';

// class AuthService {
//   final GoogleSignIn _googleSignIn = GoogleSignIn(
//     scopes: ['email'],
//     serverClientId:
//         '111937339877-4ebd46etvl3qv3ebv5ko9e0m3cp6km60.apps.googleusercontent.com',
//   );

//   final FlutterSecureStorage _storage = const FlutterSecureStorage();

//   // 🔥 LOGIN METHOD
//   Future<void> signInWithGoogle() async {
//     try {
//       final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

//       if (googleUser == null) return;

//       final GoogleSignInAuthentication googleAuth =
//           await googleUser.authentication;

//       final String? idToken = googleAuth.idToken;

//       final response = await http.post(
//         Uri.parse("https://nammanow-backend.onrender.com/auth/google"),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({"idToken": idToken}),
//       );

//       final data = jsonDecode(response.body);

//       if (response.statusCode == 200) {
//         await _storage.write(key: "token", value: data["token"]);
//         print("Login Success");
//       } else {
//         print("Login Failed");
//       }
//     } catch (e) {
//       print("Error: $e");
//     }
//   }

//   // 🔥 CHECK LOGIN STATUS
//   Future<bool> isLoggedIn() async {
//     final token = await _storage.read(key: "token");

//     if (token == null) return false;

//     // Check expiry
//     bool isExpired = JwtDecoder.isExpired(token);

//     return !isExpired;
//   }

//   // 🔥 GET TOKEN
//   Future<String?> getToken() async {
//     return await _storage.read(key: "token");
//   }

//   // 🔥 LOGOUT
//   Future<void> logout() async {
//     await _googleSignIn.signOut();
//     await _storage.delete(key: "token");
//   }
// }

import 'dart:convert';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class AuthService {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email'],
    serverClientId:
        '111937339877-4ebd46etvl3qv3ebv5ko9e0m3cp6km60.apps.googleusercontent.com',
  );

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  /// 🔥 LOGIN
  Future<void> signInWithGoogle() async {
    final GoogleSignInAccount? googleUser =
        await _googleSignIn.signIn();

    if (googleUser == null) return;

    final googleAuth = await googleUser.authentication;

    final response = await http.post(
      Uri.parse("https://nammanow-backend.onrender.com/auth/google"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"idToken": googleAuth.idToken}),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      await _storage.write(key: "token", value: data["token"]);
    } else {
      throw Exception("Login failed");
    }
  }

  /// 🔐 CHECK LOGIN
  Future<bool> isLoggedIn() async {
    final token = await _storage.read(key: "token");

    if (token == null) return false;

    return !JwtDecoder.isExpired(token);
  }

  /// 🎟 GET TOKEN
  Future<String?> getToken() async {
    return await _storage.read(key: "token");
  }

  /// 🚪 LOGOUT
  Future<void> logout() async {
    await _googleSignIn.signOut();
    await _storage.delete(key: "token");
  }
}