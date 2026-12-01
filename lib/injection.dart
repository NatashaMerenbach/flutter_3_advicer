import 'package:flutter_3_advicer/2_application/pages/advice/cubit/advicer_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_3_advicer/1_domain/usecases/advice_usecases.dart';
import 'package:flutter_3_advicer/0_data/repositories/advice_repo_impl.dart';
import 'package:flutter_3_advicer/1_domain/repositories/advice_repo.dart';
import 'package:flutter_3_advicer/0_data/datasources/advice_remote_datasource.dart';
import 'package:http/http.dart' as http;

final sl = GetIt.instance; // service locator

Future<void> init() async {
  // Initialize your services here
  //application layer
  sl.registerFactory(() => AdvicerCubit(adviceUsecases: sl()));

  //domain layer
  sl.registerFactory(() => AdviceUsecases(adviceRepo: sl()));

  //data layer
  sl.registerFactory<AdviceRepo>(
    () => AdviceRepoImpl(adviceRemoteDatasource: sl()),
  );
  sl.registerFactory<AdviceRemoteDataSource>(
    () => AdviceRemoteDatasourceImpl(client: sl()),
  );

  //external layer
  sl.registerFactory(() => http.Client());
}
