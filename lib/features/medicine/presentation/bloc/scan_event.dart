part of 'scan_bloc.dart';

abstract class ScanEvent {}

class StartScan extends ScanEvent {
  final String imagePath;
  StartScan(this.imagePath);
}

class ResetScan extends ScanEvent {}
