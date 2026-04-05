import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/scan_label_usecase.dart';

part 'scan_event.dart';
part 'scan_state.dart';

class ScanBloc extends Bloc<ScanEvent, ScanState> {
  final ScanLabelUseCase scanLabelUseCase;

  ScanBloc({required this.scanLabelUseCase}) : super(ScanIdle()) {
    on<StartScan>((event, emit) async {
      emit(ScanLoading());
      final result = await scanLabelUseCase(event.imagePath);
      result.fold(
        (failure) => emit(ScanError()),
        (scannedText) => emit(ScanSuccess(scannedText)),
      );
    });
    on<ResetScan>((event, emit) => emit(ScanIdle()));
  }
}
