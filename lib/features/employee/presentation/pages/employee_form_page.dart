import 'package:employee_app/features/employee/data/repositories/employee_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/employee_bloc.dart';
import '../../bloc/employee_event.dart';
import '../../bloc/employee_state.dart';
import '../../data/model/employee_model.dart';

class EmployeeFormPage extends StatefulWidget {
  const EmployeeFormPage({super.key});

  @override
  State<EmployeeFormPage> createState() => _EmployeeFormPageState();
}

class _EmployeeFormPageState extends State<EmployeeFormPage> {
  final _formKey = GlobalKey<FormState>();
  final repository = EmployeeRepository();

  final nikController = TextEditingController();

  final firstNameController = TextEditingController();

  final lastNameController = TextEditingController();

  final alamatController = TextEditingController();

  bool isActive = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Karyawan")),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: SingleChildScrollView(
          child: Form(
            key: _formKey,

            child: Column(
              children: [
                /// NIK
                TextFormField(
                  controller: nikController,

                  keyboardType: TextInputType.number,

                  decoration: const InputDecoration(
                    labelText: "NIK",
                    border: OutlineInputBorder(),
                  ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "NIK wajib diisi";
                    }

                    if (int.tryParse(value) == null) {
                      return "NIK harus angka";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                /// FIRST NAME
                TextFormField(
                  controller: firstNameController,

                  decoration: const InputDecoration(
                    labelText: "First Name",
                    border: OutlineInputBorder(),
                  ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "First Name wajib diisi";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                /// LAST NAME
                TextFormField(
                  controller: lastNameController,

                  decoration: const InputDecoration(
                    labelText: "Last Name",
                    border: OutlineInputBorder(),
                  ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Last Name wajib diisi";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                /// ALAMAT
                TextFormField(
                  controller: alamatController,

                  decoration: const InputDecoration(
                    labelText: "Alamat",
                    border: OutlineInputBorder(),
                  ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Alamat wajib diisi";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                /// SWITCH AKTIF
                SwitchListTile(
                  title: const Text("Status Aktif"),

                  subtitle: Text(
                    isActive ? "Karyawan Aktif" : "Karyawan Tidak Aktif",
                  ),

                  value: isActive,

                  onChanged: (value) {
                    setState(() {
                      isActive = value;
                    });
                  },
                ),

                const SizedBox(height: 20),

                /// BUTTON SIMPAN
                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final employees = await repository.getEmployees();

                        final nikExists = employees.any(
                          (employee) =>
                              employee.nik == int.parse(nikController.text),
                        );

                        if (nikExists) {
                          showDialog(
                            context: context,

                            builder: (context) {
                              return AlertDialog(
                                title: const Text("Peringatan"),

                                content: const Text("NIK sudah digunakan"),

                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },

                                    child: const Text("OKE"),
                                  ),
                                ],
                              );
                            },
                          );

                          return;
                        }

                        final employee = EmployeeModel(
                          nik: int.parse(nikController.text),

                          firstName: firstNameController.text,

                          lastName: lastNameController.text,

                          alamat: alamatController.text,

                          aktif: isActive,
                        );

                        context.read<EmployeeBloc>().add(
                          InsertEmployeeEvent(employee),
                        );
                      }
                    },

                    child: const Text("Simpan"),
                  ),
                ),

                /// LISTENER
                BlocListener<EmployeeBloc, EmployeeState>(
                  listener: (context, state) {
                    /// SUCCESS
                    if (state is EmployeeSuccess) {
                      showDialog(
                        context: context,

                        builder: (context) {
                          return AlertDialog(
                            title: const Text("Sukses"),

                            content: Text(state.message),

                            actions: [
                              TextButton(
                                onPressed: () {
                                  /// tutup popup
                                  Navigator.pop(context);

                                  /// kembali ke halaman list
                                  Navigator.pop(context);
                                },

                                child: const Text("OKE"),
                              ),
                            ],
                          );
                        },
                      );
                    }

                    /// ERROR
                    if (state is EmployeeError) {
                      showDialog(
                        context: context,

                        builder: (context) {
                          return AlertDialog(
                            title: const Text("Error"),

                            content: Text(state.message),

                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },

                                child: const Text("OKE"),
                              ),
                            ],
                          );
                        },
                      );
                    }
                  },

                  child: const SizedBox(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
