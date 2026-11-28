import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure() : super('Server error occurred.');
}

class CacheFailure extends Failure {
  const CacheFailure() : super('Cache error occurred.');
}

class GeneralFailure extends Failure {
  const GeneralFailure() : super('An error occurred.');
}

class FormatFailure extends Failure {
  const FormatFailure() : super('Invalid format error occurred.');
}
