import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// This class handles all the communication with Firebase.
/// It keeps our UI code clean by separating the logic from the design.
class FirebaseService {
  // We create instances of FirebaseAuth and FirebaseFirestore to use them.
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // --- AUTHENTICATION FUNCTIONS ---

  /// Register a new user with email and password.
  Future<User?> signUp(String email, String password) async {
    try {
      // Firebase handles the creation of the user.
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      // If something goes wrong, we rethrow the error so the UI can show it.
      rethrow;
    }
  }

  /// Log in an existing user.
  Future<User?> signIn(String email, String password) async {
    try {
      // Firebase checks if the email and password are correct.
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      rethrow;
    }
  }

  /// Log out the current user.
  Future<void> signOut() async {
    await _auth.signOut();
  }

  /// Get the current logged-in user's ID.
  String? get userId => _auth.currentUser?.uid;

  // --- FIRESTORE FUNCTIONS ---

  /// Add a new task to the user's specific collection.
  /// Structure: users -> userId -> tasks -> taskId
  Future<void> addTask(String title) async {
    if (userId == null) return;

    await _firestore
        .collection('users')
        .doc(userId)
        .collection('tasks')
        .add({
      'title': title,
      'completed': false,
      'createdAt': FieldValue.serverTimestamp(), // Stores the time the task was created
    });
  }

  /// Get a stream of tasks for the current user.
  /// A Stream is like a pipe of data that updates in real-time.
  Stream<QuerySnapshot> getTasks() {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('tasks')
        .orderBy('createdAt', descending: true) // Newest tasks first
        .snapshots();
  }

  /// Change the completed status of a task.
  Future<void> toggleTaskStatus(String taskId, bool currentStatus) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('tasks')
        .doc(taskId)
        .update({
      'completed': !currentStatus,
    });
  }

  /// Delete a task from Firestore.
  Future<void> deleteTask(String taskId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('tasks')
        .doc(taskId)
        .delete();
  }
}
