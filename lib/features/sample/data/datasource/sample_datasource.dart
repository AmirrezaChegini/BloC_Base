import 'package:bloc_base/core/constants/my_api.dart';
import 'package:bloc_base/core/network/http_request.dart';
import 'package:bloc_base/features/sample/params/sample_params.dart';
import 'package:bloc_base/core/utils/base_response.dart';
import 'package:bloc_base/features/sample/data/model/sample_model.dart';
import 'package:bloc_base/features/sample/domain/entity/sample_entity.dart';

abstract class ISampleDatasource {
  Future<SampleEntity> getData({required SampleParams params});
}

class SampleDatasourceImpl implements ISampleDatasource {
  final IHttpRequest _httpRequest;

  const SampleDatasourceImpl(this._httpRequest);

  @override
  Future<SampleEntity> getData({required SampleParams params}) async {
    final response = await _httpRequest.get(
        path: MyApi.baseUrl,
    );

    return BaseResponse.getData<SampleEntity>(
      response?['data'],
      (json) => SampleModel.fromJson(json),
    );
  }
}
