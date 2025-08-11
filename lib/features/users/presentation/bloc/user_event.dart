part of 'user_bloc.dart';

@immutable
sealed class UserEvent {}

final class CreateUser extends UserEvent {
  final String name;
  final String email;
  final String phone;
  final bool isActive;
  final String role;
  final String? profile;
  final String? about;
  CreateUser({
    required this.name,
    required this.email,
    required this.phone,
    required this.isActive,
    required this.role,
    this.profile,
    this.about,
  });
}
