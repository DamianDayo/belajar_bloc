import 'package:belajar_bloc/bangun_datar_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bangun_datar_cubit.dart';

class BangunDatar extends StatelessWidget {
  BangunDatar({super.key});

  final TextEditingController panjangController = TextEditingController();
  final TextEditingController lebarController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BangunDatarCubit(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(title: Text("Hitung Persegi Panjang")),
            body: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: panjangController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: "Input Panjang",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: lebarController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: "Input Lebar",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            final p =
                                double.tryParse(panjangController.text) ?? 0;
                            final l =
                                double.tryParse(lebarController.text) ?? 0;
                            context
                                .read<BangunDatarCubit>()
                                .hitungLuas(p, l);
                          },
                          child: Text("Hitung Luas"),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            final p =
                                double.tryParse(panjangController.text) ?? 0;
                            final l =
                                double.tryParse(lebarController.text) ?? 0;
                            context
                                .read<BangunDatarCubit>()
                                .hitungKeliling(p, l);
                          },
                          child: Text("Hitung Keliling"),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),

                  BlocBuilder<BangunDatarCubit, BangunDatarState>(
                    builder: (context, state) {
                      return Text(
                        state.hasil,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ),

                  Spacer(),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      onPressed: () {
                        panjangController.clear();
                        lebarController.clear();
                        context.read<BangunDatarCubit>().reset();
                      },
                      child: Text("Reset"),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
