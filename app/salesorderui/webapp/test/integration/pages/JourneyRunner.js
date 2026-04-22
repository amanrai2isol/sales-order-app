sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/salesorder/salesorderui/test/integration/pages/SalesOrdersList",
	"com/salesorder/salesorderui/test/integration/pages/SalesOrdersObjectPage"
], function (JourneyRunner, SalesOrdersList, SalesOrdersObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/salesorder/salesorderui') + '/test/flp.html#app-preview',
        pages: {
			onTheSalesOrdersList: SalesOrdersList,
			onTheSalesOrdersObjectPage: SalesOrdersObjectPage
        },
        async: true
    });

    return runner;
});

