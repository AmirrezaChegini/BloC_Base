import 'package:bloc_base/core/error_handler/my_exception.dart';
import 'package:bloc_base/features/sample/params/sample_params.dart';
import 'package:bloc_base/core/utils/data_state.dart';
import 'package:bloc_base/features/sample/domain/entity/sample_entity.dart';

abstract class ISampleRepository {
  Future<DataState<SampleEntity, MyException>> getData({required SampleParams params});
}
