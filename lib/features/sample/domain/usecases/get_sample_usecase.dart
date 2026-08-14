import 'package:bloc_base/core/error_handler/my_exception.dart';
import 'package:bloc_base/features/sample/params/sample_params.dart';
import 'package:bloc_base/core/utils/usecase.dart';
import 'package:bloc_base/core/utils/data_state.dart';
import 'package:bloc_base/features/sample/domain/entity/sample_entity.dart';
import 'package:bloc_base/features/sample/domain/repository/sample_repository.dart';

class GetSampleUseCase implements UseCase<SampleEntity, SampleParams> {
  final ISampleRepository _repository;

  const GetSampleUseCase(this._repository);

  @override
  Future<DataState<SampleEntity, MyException>> call(SampleParams params) {
    return _repository.getData(params: params);
  }
}
