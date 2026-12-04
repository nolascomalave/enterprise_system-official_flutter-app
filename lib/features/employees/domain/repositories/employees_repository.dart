import '../entities/employee.dart';

/// Puerto del repositorio de empleados.
abstract interface class EmployeesRepository {
  Future<List<Employee>> getEmployees();

  /// El backend no expone `GET /employees/{id}`: se filtra el listado.
  Future<Employee> getEmployeeById(String employeeId);

  Future<Employee> createEmployee(CreateEmployeeParams params);
}

/// Puerto de estructura organizativa (jobs/departments).
abstract interface class OrgStructureRepository {
  Future<List<Job>> getJobs();

  Future<List<JobFamily>> getJobFamilies();

  Future<Job> createJob(CreateJobParams params);

  Future<List<Department>> getDepartments();
}

/// Datos para crear un puesto.
class CreateJobParams {
  const CreateJobParams({
    required this.jobFamilyId,
    required this.title,
    required this.code,
    this.description,
    this.minSalary,
    this.maxSalary,
  });

  final String jobFamilyId;
  final String title;
  final String code;
  final String? description;
  final String? minSalary;
  final String? maxSalary;
}

/// Datos del formulario de creación de empleado.
class CreateEmployeeParams {
  const CreateEmployeeParams({
    required this.partyId,
    required this.employeeCode,
    required this.hireDate,
    required this.jobId,
    required this.departmentId,
    this.managerPartyId,
    this.status = EmployeeStatus.active,
  });

  final String partyId;
  final String employeeCode;

  /// RFC3339, p. ej. `2026-12-04T00:00:00.000Z`.
  final String hireDate;
  final String jobId;
  final String departmentId;
  final String? managerPartyId;
  final EmployeeStatus status;
}
