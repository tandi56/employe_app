import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repositories/employee_repository.dart';
import 'employee_event.dart';
import 'employee_state.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  final EmployeeRepository repository;

  EmployeeBloc(this.repository) : super(EmployeeInitial()) {
    on<GetEmployeesEvent>((event, emit) async {
      print("BLOC GET JALAN");

      emit(EmployeeLoading());

      try {
        final employees = await repository.getEmployees();

        print("TOTAL DATA:");
        print(employees.length);

        emit(EmployeeLoaded(employees));
      } catch (e) {
        print("ERROR:");
        print(e);

        emit(EmployeeError(e.toString()));
      }
    });

    on<InsertEmployeeEvent>((event, emit) async {
      emit(EmployeeLoading());

      try {
        await repository.insertEmployee(event.employee);

        emit(EmployeeSuccess("Data berhasil ditambahkan"));

        final employees = await repository.getEmployees();

        emit(EmployeeLoaded(employees));
      } catch (e) {
        emit(EmployeeError("Gagal menambahkan data"));
      }
    });
  }
}
