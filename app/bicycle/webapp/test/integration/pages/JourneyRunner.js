sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"vava/bicycle/test/integration/pages/BicyclesList",
	"vava/bicycle/test/integration/pages/BicyclesObjectPage"
], function (JourneyRunner, BicyclesList, BicyclesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('vava/bicycle') + '/test/flp.html#app-preview',
        pages: {
			onTheBicyclesList: BicyclesList,
			onTheBicyclesObjectPage: BicyclesObjectPage
        },
        async: true
    });

    return runner;
});

