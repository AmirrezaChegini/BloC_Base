import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:bloc_base/core/utils/base_status.dart';
import 'package:bloc_base/features/sample/domain/entity/sample_entity.dart';
import 'package:bloc_base/features/sample/domain/usecases/get_sample_usecase.dart';
import 'package:bloc_base/features/sample/params/sample_params.dart';
import 'package:bloc_base/features/sample/presentation/bloc/sample_event.dart';
import 'package:bloc_base/features/sample/presentation/bloc/sample_state.dart';

class SampleBloc extends Bloc<SampleEvent, SampleState> {
  /// ------------constructor------------
  SampleBloc(
      this.getSampleUseCase,
      ) : super(const SampleState()) {
    on<GetSampleEvent>(_getSampleEvent);
  }

  /// ------------UseCases------------
  final GetSampleUseCase getSampleUseCase;

  /// ------------Variables------------
  SampleEntity sampleEntity = const SampleEntity();
  SampleParams sampleParams = SampleParams();

  /// ------------Controllers------------

  /// ------------Functions------------

  /// ------------Event Calls------------
  FutureOr<void> _getSampleEvent(
    GetSampleEvent event,
    Emitter<SampleState> emit,
  ) async {
    await getSampleUseCase(sampleParams).then(
      (value) => value.fold(
        (data) {
          sampleEntity = data;
          emit(state.copyWith(getSampleStatus: const BaseComplete('')));
        },
        (error) {
          emit(state.copyWith(getSampleStatus: BaseError(error.errorMessage)));
        },
      ),
    );
  }
}
