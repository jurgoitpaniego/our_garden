import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
//import 'package:firebase_database/firebase_database.dart';

class FirebaseService {
  FirebaseService._();

  static Future<void> initialize() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    //FirebaseDatabase.instance.setPersistenceEnabled(true);
  }

  static FirebaseAuth get auth => FirebaseAuth.instance;
  //static FirebaseDatabase get database => FirebaseDatabase.instance;

  static Future<UserCredential> signInAnonymously() {
    return auth.signInAnonymously();
  }

  static String? get currentUserId => auth.currentUser?.uid;
}
