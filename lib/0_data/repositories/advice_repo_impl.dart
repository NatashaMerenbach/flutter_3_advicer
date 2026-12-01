import 'package:flutter_3_advicer/0_data/datasources/advice_remote_datasource.dart';

import 'package:flutter_3_advicer/1_domain/repositories/advice_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_3_advicer/1_domain/entities/advice_entity.dart';
import 'package:flutter_3_advicer/1_domain/failures/failures.dart';
import 'package:flutter_3_advicer/0_data/exceptions/exceptions.dart';

class AdviceRepoImpl implements AdviceRepo {
  AdviceRepoImpl({required this.adviceRemoteDatasource});
  AdviceRemoteDataSource adviceRemoteDatasource;
  @override
  Future<Either<Failure, AdviceEntity>> getAdviceFromDataSource() async {
    try {
      final result = await adviceRemoteDatasource.getRandomAdviceFromApi();
      return right(result);
    } on ServerException catch (_) {
      return left(ServerFailure());
    } on FormatException catch (_) {
      return left(FormatFailure());
    } catch (e) {
      return left(GeneralFailure());
    }
  }
}
