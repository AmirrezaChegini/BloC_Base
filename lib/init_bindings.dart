import 'package:bloc_base/core/network/http_request.dart';
import 'package:bloc_base/core/network/http_request_impl.dart';
import 'package:bloc_base/features/sample/data/datasource/sample_datasource.dart';
import 'package:bloc_base/features/sample/data/repository_impl/sample_repository_impl.dart';
import 'package:bloc_base/features/sample/domain/repository/sample_repository.dart';
import 'package:bloc_base/features/sample/domain/usecases/get_sample_usecase.dart';
import 'package:get_it/get_it.dart';

final GetIt locator = GetIt.I;

void initBindings() {
  /// ----- Classes -----
  locator.registerSingleton<IHttpRequest>(HttpRequestImpl());

  /// ----- Sample Feature -----
  locator.registerLazySingleton<ISampleDatasource>(() => SampleDatasourceImpl(locator()));
  locator.registerLazySingleton<ISampleRepository>(() => SampleRepositoryImpl(locator()));
  locator.registerLazySingleton<GetSampleUseCase>(() => GetSampleUseCase(locator()));
}
