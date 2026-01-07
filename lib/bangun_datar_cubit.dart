import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:belajar_bloc/bangun_datar_state.dart';

class BangunDatarCubit extends Cubit<BangunDatarState> {
  BangunDatarCubit() : super(BangunDatarState(hasil: "Hasil"));

  void hitungLuas(double p, double l) {
    final luas = p * l;
    emit(BangunDatarState(hasil: "Luas = $luas"));
  }

  void hitungKeliling(double p, double l) {
    final keliling = 2 * (p + l);
    emit(BangunDatarState(hasil: "Keliling = $keliling"));
  }

  void reset() {
    emit(BangunDatarState(hasil: "Hasil"));
  }
}