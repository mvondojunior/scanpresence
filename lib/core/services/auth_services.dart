import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class AuthService {

  // Firebase Auth
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Firestore
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// ==========================
  /// INSCRIPTION
  /// ==========================
  Future<void> registerUser({
    required String name,
    required String email,
    required String password,
    required String role,
    String? matricule,
  }) async {

    // Création du compte Firebase
    UserCredential userCredential =
    await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );

    String uid = userCredential.user!.uid;

    // Token notifications
    String? fcmToken =
    await FirebaseMessaging.instance.getToken();

    // Sauvegarde Firestore
    await _db.collection("users").doc(uid).set({

      "uid": uid,

      "name": name.trim(),

      "email": email.trim(),

      "role": role,

      "matricule": matricule ?? "",

      "fcmToken": fcmToken,

      "createdAt": Timestamp.now(),
    });
  }

  /// ==========================
  /// CONNEXION
  /// ==========================
  Future<String> loginUser({
    required String email,
    required String password,
  }) async {

    UserCredential userCredential =
    await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );

    String uid = userCredential.user!.uid;

    DocumentSnapshot userDoc =
    await _db.collection("users")
        .doc(uid)
        .get();

    if (!userDoc.exists) {
      throw Exception(
        "Utilisateur introuvable dans Firestore",
      );
    }

    return userDoc["role"];
  }

  /// ==========================
  /// UTILISATEUR CONNECTÉ
  /// ==========================
  User? get currentUser {
    return _auth.currentUser;
  }

  /// ==========================
  /// UID ACTUEL
  /// ==========================
  String? get currentUid {
    return _auth.currentUser?.uid;
  }

  /// ==========================
  /// ROLE ACTUEL
  /// ==========================
  Future<String?> getUserRole() async {

    if (_auth.currentUser == null) {
      return null;
    }

    DocumentSnapshot doc = await _db
        .collection("users")
        .doc(_auth.currentUser!.uid)
        .get();

    if (!doc.exists) {
      return null;
    }

    return doc["role"];
  }

  /// ==========================
  /// INFOS UTILISATEUR
  /// ==========================
  Future<Map<String, dynamic>?> getUserData() async {

    if (_auth.currentUser == null) {
      return null;
    }

    DocumentSnapshot doc = await _db
        .collection("users")
        .doc(_auth.currentUser!.uid)
        .get();

    if (!doc.exists) {
      return null;
    }

    return doc.data() as Map<String, dynamic>;
  }

  /// ==========================
  /// MAJ TOKEN FCM
  /// ==========================
  Future<void> updateFcmToken() async {

    if (_auth.currentUser == null) return;

    String? token =
    await FirebaseMessaging.instance.getToken();

    await _db
        .collection("users")
        .doc(_auth.currentUser!.uid)
        .update({

      "fcmToken": token,
    });
  }

  /// ==========================
  /// DECONNEXION
  /// ==========================
  Future<void> logout() async {
    await _auth.signOut();
  }
}