sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/pp/project1/test/integration/pages/EmployeesList",
	"com/pp/project1/test/integration/pages/EmployeesObjectPage"
], function (JourneyRunner, EmployeesList, EmployeesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/pp/project1') + '/test/flpSandbox.html#comppproject1-tile',
        pages: {
			onTheEmployeesList: EmployeesList,
			onTheEmployeesObjectPage: EmployeesObjectPage
        },
        async: true
    });

    return runner;
});

