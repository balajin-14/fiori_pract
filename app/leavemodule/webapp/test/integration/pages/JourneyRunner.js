sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"leavemodule/test/integration/pages/EmployeeList",
	"leavemodule/test/integration/pages/EmployeeObjectPage",
	"leavemodule/test/integration/pages/LeaveRequestObjectPage"
], function (JourneyRunner, EmployeeList, EmployeeObjectPage, LeaveRequestObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('leavemodule') + '/test/flp.html#app-preview',
        pages: {
			onTheEmployeeList: EmployeeList,
			onTheEmployeeObjectPage: EmployeeObjectPage,
			onTheLeaveRequestObjectPage: LeaveRequestObjectPage
        },
        async: true
    });

    return runner;
});

