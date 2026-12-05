import 'package:equatable/equatable.dart';

class AppException extends Equatable implements Exception {
  final String message;

  const AppException({required this.message});

  @override
  List<Object?> get props => [message];
}
