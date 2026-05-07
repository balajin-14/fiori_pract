using from '../../srv/service';
using from '../../db/schema';

annotate MyService.Employee with @(
    UI.LineItem                   : [
        {
            $Type: 'UI.DataField',
            Value: empName,
            Label: 'EmpName',
        },
        {
            $Type: 'UI.DataField',
            Value: email,
            Label: 'email',
        },
        {
            $Type: 'UI.DataField',
            Value: department,
            Label: 'department',
        },
    ],
    UI.Facets                     : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Employee Details',
            ID    : 'EmployeeDetails',
            Target: '@UI.FieldGroup#EmployeeDetails',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Leave Requests',
            ID    : 'LeaveRequests',
            Target: 'leaveRequests/@UI.LineItem#LeaveRequests',
        },
    ],
    UI.FieldGroup #EmployeeDetails: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: empName,
                Label: 'empName',
            },
            {
                $Type: 'UI.DataField',
                Value: email,
                Label: 'email',
            },
            {
                $Type: 'UI.DataField',
                Value: department,
                Label: 'department',
            },
        ],
    },
);


annotate MyService.LeaveRequest with @(UI.LineItem #LeaveRequests: [
    {
        $Type: 'UI.DataField',
        Value: leaveType,
        Label: 'leaveType',
    },
    {
        $Type: 'UI.DataField',
        Value: startDate,
        Label: 'startDate',
    },
    {
        $Type: 'UI.DataField',
        Value: endDate,
        Label: 'endDate',
    },
    {
        $Type      : 'UI.DataField',
        Value: status.name,
        Label      : 'Status',
    },
]);

annotate MyService.Status with {
    name @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Status',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : name,
                    ValueListProperty : 'code',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
)};

annotate MyService.Status with {
    code @(
        Common.Text : name,
        Common.Text.@UI.TextArrangement : #TextSeparate,
    )
};

