using { krish.db } from '../db/datamodel';
using { krish.cds } from '../db/CDSViews';

//Demo change for git
service CatalogService @(path:'catalogService') {

    entity BusinessPartnerSet as projection on db.master.businesspartner;
    entity AddressSet as projection on db.master.address;
   
    entity EmployeesSet as projection on db.master.employees;
    entity PurchaseOrderItems as projection on db.transaction.poitems;
    entity POs as projection on db.transaction.purchaseorder{
        *,
        round(GROSS_AMOUNT) as GROSS_AMOUNT: Decimal(10,2),
        ITEMS: redirected to PurchaseOrderItems  
        }actions{
            action boost();
            function largestOrder() returns array of POs;
    
        };
    

entity CProductValuesView as projection on cds.CDSViews.CProductValuesView;
}
