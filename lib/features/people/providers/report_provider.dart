import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/errors/app_exceptions.dart';
import '../models/person_model.dart';
import 'people_provider.dart';

class ReportState {
  final bool isLoading;
  final String? error;
  final bool isSuccess;

  ReportState({this.isLoading = false, this.error, this.isSuccess = false});
}

class ReportNotifier extends StateNotifier<ReportState> {
  final Ref ref;
  ReportNotifier(this.ref) : super(ReportState());

  Future<void> submitReport(PersonModel person) async {
    state = ReportState(isLoading: true);
    try {
      // In production, we'd also handle image uploads here using FirebaseService.uploadFile
      await ref.read(peopleServiceProvider).reportPerson(person);
      state = ReportState(isSuccess: true);
    } catch (e) {
      state = ReportState(error: ExceptionHandler.handle(e).message);
    }
  }

  void reset() {
    state = ReportState();
  }
}

final reportProvider = StateNotifierProvider<ReportNotifier, ReportState>((ref) {
  return ReportNotifier(ref);
});
