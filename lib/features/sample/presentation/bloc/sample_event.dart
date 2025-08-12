import 'package:bloc_base/core/params/sample_params.dart';

sealed class SampleEvent {
  const SampleEvent();
}

class GetSampleEvent extends SampleEvent {
  final SampleParams sampleParams;

  const GetSampleEvent(this.sampleParams);
}
