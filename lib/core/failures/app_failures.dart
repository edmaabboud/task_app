import 'package:equatable/equatable.dart';

import 'error_model.dart';

abstract class Failure extends Equatable {

}

class OfflineFailure extends Failure {
  @override
  List<Object?> get props => [];
}

class ServerFailure extends Failure {
  @override
  List<Object?> get props => [];
}

class ServerWithReturnedMessageFailure extends Failure {
  final ErrorModel errorModel;

  ServerWithReturnedMessageFailure({required this.errorModel});
  @override
  List<Object?> get props => [errorModel];
}

class WrongDataFailure extends Failure {
  @override
  List<Object?> get props => [];
}
