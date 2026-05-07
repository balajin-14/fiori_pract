namespace my.company.leavemanagement;

using {cuid} from '@sap/cds/common';

entity Employees : cuid {
    empName       : String(100);
    email         : String(100);
    department    : String(50);
    leaveRequests : Composition of many LeaveRequests
                        on leaveRequests.employee = $self;
}

entity LeaveRequests : cuid {
    employee  : Association to Employees;
    leaveType : String(50);
    startDate : Date;
    endDate   : Date;
    @assert.range : {PENDING,APPROVED,REJECTED}
    status    : Association to Status;
}

entity Status{
    key code : String;
    name : String;
}

