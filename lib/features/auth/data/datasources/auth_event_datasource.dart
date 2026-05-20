import 'package:cloud_firestore/cloud_firestore.dart';

abstract class AuthEventDataSource {
  Future<void> logEvent(Map<String, dynamic> data);
}

class AuthEventDataSourceImpl implements AuthEventDataSource {
  final FirebaseFirestore _firestore;
  final String _collection;

  AuthEventDataSourceImpl(this._firestore, {String collection = 'auth_events'})
      : _collection = collection;

  @override
  Future<void> logEvent(Map<String, dynamic> data) =>
      _firestore.collection(_collection).add(data);
}
