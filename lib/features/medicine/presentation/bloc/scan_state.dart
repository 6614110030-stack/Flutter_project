part of 'scan_bloc.dart';

abstract class ScanState {}
class ScanIdle extends ScanState {}
class ScanLoading extends ScanState {}
class ScanSuccess extends ScanState {
  final String result;
  ScanSuccess(this.result);
}
class ScanError extends ScanState {}
