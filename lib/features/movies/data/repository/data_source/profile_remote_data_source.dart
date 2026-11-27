import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:watch4me/features/movies/data/models/movie_model.dart';
import 'package:watch4me/features/movies/domain/entities/user_entity.dart';

abstract class ProfileRemoteDataSource {
  Future<List<MovieModel>> getWishlist();
  Future<List<MovieModel>> getHistory();
  Future<void> logout();
  Future<UserEntity> getUserData();
  Future<void> excuteAccountAction({
    required bool isDelete,
    String? name,
    String? phone,
    int? avatarIndex,
  });
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  ProfileRemoteDataSourceImpl({required this.auth, required this.firestore});

  @override
  Future<void> excuteAccountAction({
    // IsDelete function => to know we will update or delete.
    required bool isDelete,
    String? name,
    String? phone,
    int? avatarIndex,
  }) async {
    final user = auth.currentUser;
    // Guard Clause
    if (user == null) throw Exception("No User Loged In");
    final userRef = firestore.collection('users').doc(user.uid);
    if (isDelete) {
      // if variable of(isDelete) is true => this is meaning that the user click on delete button.
      await userRef.delete();
      // delete the account from FirebaseAuth
      await user.delete();
    } else {
      // if is delete is false this is meaning that the user click on update button.
      //and send the updated data to firestore
      // merge: creates the profile if it is missing (for example when the
      // profile write failed during sign-up) instead of failing like update.
      await userRef.set({
        'name': name ?? '',
        'email': user.email ?? '',
        'phone': phone ?? '',
        'avatarIndex': avatarIndex ?? 0,
      }, SetOptions(merge: true));
      if (name != null) {
        await user.updateDisplayName(name);
      }
    }
  }

  @override
  Future<List<MovieModel>> getHistory() async {
    final userId = auth.currentUser?.uid;
    final result = await firestore
        .collection('users')
        .doc(userId)
        .collection('history')
        .orderBy('visitedAt', descending: true)
        .get();
    return result.docs
        .map((doc) => MovieModel.fromFirestore(doc.data()))
        .toList();
  }

  @override
  Future<List<MovieModel>> getWishlist() async {
    final userId = auth.currentUser?.uid;
    final result = await firestore
        .collection('users')
        .doc(userId)
        .collection('watchlist')
        .orderBy('createdAt', descending: true)
        .get();
    return result.docs
        .map((doc) => MovieModel.fromFirestore(doc.data()))
        .toList();
  }

  @override
  Future<void> logout() async {
    await auth.signOut();
  }

  @override
  Future<UserEntity> getUserData() async {
    final doc =
        await firestore.collection('users').doc(auth.currentUser?.uid).get();
    // A missing profile shows as empty instead of crashing; saving from
    // Edit profile creates it.
    final data = doc.data() ??
        <String, dynamic>{'name': auth.currentUser?.displayName ?? ''};
    return UserEntity(
      name: data['name'] ?? '',
      phone: data['phone'] ?? '',
      avatarIndex: data['avatarIndex'] ?? 0,
    );
  }
}
