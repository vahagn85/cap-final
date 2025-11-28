sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"br/customers/test/integration/pages/BicyclesList",
	"br/customers/test/integration/pages/BicyclesObjectPage"
], function (JourneyRunner, BicyclesList, BicyclesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('br/customers') + '/test/flp.html#app-preview',
        pages: {
			onTheBicyclesList: BicyclesList,
			onTheBicyclesObjectPage: BicyclesObjectPage
        },
        async: true
    });

    return runner;
});

