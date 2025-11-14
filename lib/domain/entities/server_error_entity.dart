import 'package:equatable/equatable.dart';

class ServerErrorEntity extends Equatable {
  final String errorMessage;
  final bool success;

  const ServerErrorEntity({
    required this.errorMessage,
    required this.success,
  });

  @override
  List<Object?> get props => [errorMessage, success];
}
