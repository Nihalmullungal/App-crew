import 'package:app_crew/domain/constants/app_constants.dart';
import 'package:app_crew/domain/login_model/login_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthenctication {
  static final FirebaseAuth auth = FirebaseAuth.instance;
  static final FirebaseFirestore db = FirebaseFirestore.instance;
  static Future<dynamic> signUp(LoginModel model) async {
    try {
      await auth.createUserWithEmailAndPassword(
        email: model.email,
        password: model.password,
      );
      User? user = auth.currentUser;
      if (user != null && !user.emailVerified) {
        await user.sendEmailVerification();
      }
      model.userId = user?.uid;
      final result = await createUserOnDatabase(model);
      return result;
    } on FirebaseAuthException catch (e) {
      return e.code;
    } catch (e) {
      return e.toString();
    }
  }

  static Future<dynamic> signIn(LoginModel model) async {
    try {
      await auth.signInWithEmailAndPassword(
        email: model.email,
        password: model.password,
      );

      User? user = FirebaseAuth.instance.currentUser;
      if (user != null && !user.emailVerified) {
        return "Please verify email from the link that sent to you!!!";
      }
      model.userId = user?.uid;
      final result = await getUserData(model);
      return result;
    } on FirebaseAuthException catch (e) {
      return e.message.toString();
    } catch (e) {
      e.toString();
    }
  }

  static createUserOnDatabase(LoginModel model) async {
    try {
      final ref = db.collection("Users");
      final snapshot = await ref
          .where("Email", isEqualTo: model.email)
          .limit(1)
          .get();
      if (snapshot.size == 0) {
        ref.add({
          "Email": model.email,
          "User Name": model.userName,
          "User id": model.userId,
        });
      }
      return true;
    } catch (e) {
      return e.toString();
    }
  }

  static Future<dynamic> getUserData(LoginModel model) async {
    try {
      final snapshot = await db.collection("Users").get();
      final user = snapshot.docs.where(
        (element) => element.data()["User id"] == model.userId,
      );
      model.userName = user.first["User Name"];
      await AppConstants.setSharedPreferences(model);
      return true;
    } catch (e) {
      return e.toString();
    }
  }

  static Future<dynamic> signOut() async {
    try {
      await auth.signOut();
      AppConstants.removeSharedPreferences();
    } catch (e) {
      return e.toString();
    }
  }
}
