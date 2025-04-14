import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import './model.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? _firebaseUser;
  UserModel? _userModel;

  User? get firebaseUser => _firebaseUser;
  UserModel? get userModel => _userModel;

  Stream get authStateChanges => _auth.authStateChanges();

  AuthProvider() {
    _auth.authStateChanges().listen(_onAuthStateChanged);
  }

  void _onAuthStateChanged(User? user) async {
    _firebaseUser = user;
    if (user != null) {
      await _fetchUserData(user.uid);
    } else {
      _userModel = null;
    }
    notifyListeners();
  }

  Future<void> _fetchUserData(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (doc.exists) {
      _userModel = UserModel.fromMap(doc.data() as Map<String, dynamic>, uid);
    }
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String name,
    required String gender,
    required String region,
    required String dob,
  }) async {
    try {
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      _firebaseUser = credential.user;

      UserModel newUser = UserModel(
        uid: _firebaseUser!.uid,
        email: email,
        name: name,
        gender: gender,
        region: region,
        dob: dob,
      );

      await _firestore
          .collection('users')
          .doc(_firebaseUser!.uid)
          .set(newUser.toMap());

      _userModel = newUser;
      notifyListeners();
    } catch (e) {
      throw Exception('Sign Up Error: $e');
    }
  }

  Future<void> login({required String email, required String password}) async {
    try {
      UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      _firebaseUser = credential.user;
      await _fetchUserData(_firebaseUser!.uid);
      notifyListeners();
    } catch (e) {
      throw Exception('Login Error: $e');
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
    _firebaseUser = null;
    _userModel = null;
    notifyListeners();
  }
}
