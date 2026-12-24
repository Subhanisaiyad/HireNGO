import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_model.dart';

class AuthService {

  FirebaseAuth auth = FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> users = FirebaseFirestore.instance.collection('users');

  Future<void> register(String name, String email, String phone, String password) async{
    UserCredential credential = await auth.createUserWithEmailAndPassword(email: email, password: password);
    
    UserModel user = UserModel(uid: credential.user!.uid, name: name, email: email,
        phone: phone, role: 'candidate', status: 'active');
    
    try{
      await users.doc(user.uid).set(user.toMap());
    }
    catch(e){
      await credential.user!.delete();
      rethrow;
    }
  }
  
  Future<void> login(String email, String password) async{
    await auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> resetPassword(String email) async{
    await auth.sendPasswordResetEmail(email: email);
  }

  Future<UserModel> getProfile() async{
    String uid = auth.currentUser!.uid;

    DocumentSnapshot<Map<String, dynamic>> document = await users.doc(uid).get();
    
    return UserModel.fromMap(uid, document.data()!);
  }
  
  Future<void> updateProfile(String name, String phone) async{
    await users.doc(auth.currentUser!.uid).update({'name':name,'phone':phone}).timeout(const Duration(seconds: 10));
  }

  Future<void> logout() async{
    await auth.signOut();
  }
  Stream<List<UserModel>> getUsers(){
    return users.snapshots().map((snapshot) => snapshot.docs
      .map((document) => UserModel.fromMap(document.id, document.data())).toList());
  }

  Future<void> updateStatus(String uid, String status) async{
    await users.doc(uid).update({'status':status}).timeout(const Duration(seconds: 10));
  }
}