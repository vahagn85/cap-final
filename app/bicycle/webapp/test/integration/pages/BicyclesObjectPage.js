sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'vava.bicycle',
            componentId: 'BicyclesObjectPage',
            contextPath: '/Bicycles'
        },
        CustomPageDefinitions
    );
});