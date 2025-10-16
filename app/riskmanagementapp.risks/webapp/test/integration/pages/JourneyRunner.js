sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"riskmanagementapp/risks/test/integration/pages/risksList",
	"riskmanagementapp/risks/test/integration/pages/risksObjectPage"
], function (JourneyRunner, risksList, risksObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('riskmanagementapp/risks') + '/test/flpSandbox.html#riskmanagementapprisks-tile',
        pages: {
			onTherisksList: risksList,
			onTherisksObjectPage: risksObjectPage
        },
        async: true
    });

    return runner;
});

