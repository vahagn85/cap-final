sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'vava.bicycle',
            componentId: 'BicyclesList',
            contextPath: '/Bicycles'
        },
        CustomPageDefinitions
    );
});