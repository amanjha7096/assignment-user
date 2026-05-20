import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/auth_log_event.dart';

class AuthEventModel extends AuthLogEvent {
  const AuthEventModel({
    required super.userId,
    required super.eventType,
    required super.email,
    required super.timestamp,
  });

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'eventType': eventType.value,
        'email': email,
        'timestamp': Timestamp.fromDate(timestamp),
      };

  factory AuthEventModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AuthEventModel(
      userId: data['userId'] as String,
      eventType: AuthEventType.fromValue(data['eventType'] as String),
      email: data['email'] as String,
      timestamp: (data['timestamp'] as Timestamp).toDate(),
    );
  }
}
