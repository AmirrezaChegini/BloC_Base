import 'package:bloc_base/core/status/base_status.dart';

class SampleState {
  final BaseStatus getSampleStatus;

  const SampleState({
    this.getSampleStatus = const BaseInit(),
  });

  SampleState copyWith({
    BaseStatus? getSampleStatus,
  }) {
    return SampleState(
      getSampleStatus: getSampleStatus ?? this.getSampleStatus,
    );
  }
}
