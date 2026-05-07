using {my.company.leavemanagement as my} from '../db/schema';

service MyService {

    entity Employee     as projection on my.Employees;

    entity LeaveRequest as projection on my.LeaveRequests;

    entity Status       as projection on my.Status;

    action createEmployee(empName: String,email: String,department: String) returns Employee;
}
// @odata.draft.enabled
