abstract class EmployeeState {}

class EmployeeInitial extends EmployeeState {}

class EmployeeLoading extends EmployeeState {}

class EmployeeLoaded extends EmployeeState {
  final List employees;

  EmployeeLoaded(this.employees);
}

class EmployeeSuccess extends EmployeeState {
  final String message;

  EmployeeSuccess(this.message);
}

class EmployeeError extends EmployeeState {
  final String message;

  EmployeeError(this.message);
}
