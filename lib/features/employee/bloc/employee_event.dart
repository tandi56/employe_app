abstract class EmployeeEvent {}

class GetEmployeesEvent extends EmployeeEvent {}

class InsertEmployeeEvent extends EmployeeEvent {
  final dynamic employee;

  InsertEmployeeEvent(this.employee);
}
