import 'dart:async';

import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserController extends GetxController {
  var userData = {}.obs;
  var userApp = {}.obs;

  StreamSubscription? _userDataSub;
  StreamSubscription? _userAppSub;

  final _firestore = FirebaseFirestore.instance;

  void subscribeUserData() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    _userDataSub?.cancel();
    _userDataSub = _firestore
        .doc('Company/your_company_id/UserData/$uid')
        .snapshots()
        .listen((snapshot) {
          userData.value = snapshot.data() ?? {};
        });
  }

  void subscribeUserApp() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    _userAppSub?.cancel();
    _userAppSub = _firestore
        .doc('Company/your_company_id/UserApp/$uid')
        .snapshots()
        .listen((snapshot) {
          userApp.value = snapshot.data() ?? {};
        });
  }

  void unsubscribeAll() {
    _userDataSub?.cancel();
    _userAppSub?.cancel();
  }
}
