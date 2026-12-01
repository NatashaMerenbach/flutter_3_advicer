import '../entities/advice_entity.dart';
import '../failures/failures.dart';

import 'package:dartz/dartz.dart';
import 'package:flutter_3_advicer/1_domain/repositories/advice_repo.dart';

class AdviceUsecases {
  AdviceUsecases({required this.adviceRepo});
  final AdviceRepo adviceRepo;
  Future<Either<Failure, AdviceEntity>> getAdvice() async {
    return await adviceRepo.getAdviceFromDataSource();
  }
}
