sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/cappractice/purchaseorderapp/test/integration/pages/POsList",
	"com/cappractice/purchaseorderapp/test/integration/pages/POsObjectPage",
	"com/cappractice/purchaseorderapp/test/integration/pages/PurchaseOrderItemsObjectPage"
], function (JourneyRunner, POsList, POsObjectPage, PurchaseOrderItemsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/cappractice/purchaseorderapp') + '/test/flp.html#app-preview',
        pages: {
			onThePOsList: POsList,
			onThePOsObjectPage: POsObjectPage,
			onThePurchaseOrderItemsObjectPage: PurchaseOrderItemsObjectPage
        },
        async: true
    });

    return runner;
});

