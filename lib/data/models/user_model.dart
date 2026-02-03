import 'package:custom_library/domain/entities/ueser_entity.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.id,
    required super.name,
    required super.email,
    super.image,
  });

  factory UserModel.fromFirebaseUser(User firebaseUser) {
    return UserModel(
      id: firebaseUser.uid,
      name: firebaseUser.displayName ?? '',
      email: firebaseUser.email ?? '',
      image: firebaseUser.photoURL,
    );
  }
}

// Future<Map<K, List<Result<V>>>> handleRequests<K, V>(
//   Map<K, List<Future<V> Function()>> requests,
// ) async {
//   final futures = requests.entries.map((entry) async {
//     final results = await Future.wait(
//       entry.value.map((func) => func().handleResult()),
//     );
//     return MapEntry(entry.key, results);
//   });

//   final results = await Future.wait(futures);
//   return Map.fromEntries(results);
// }
