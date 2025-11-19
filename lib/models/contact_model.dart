import 'package:equatable/equatable.dart';

class Contact extends Equatable {
  final String id;
  final String name;
  final String phone;
  final String email;

  const Contact({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
  });

  Contact copyWith({
    String? id,
    String? name,
    String? phone,
    String? email,
  }) {
    return Contact(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
    );
  }

  @override
  List<Object?> get props => [id, name, phone, email];
}
