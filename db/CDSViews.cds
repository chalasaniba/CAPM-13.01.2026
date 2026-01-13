namespace krish.cds;

using { krish.db.master, krish.db.transaction } from '../db/datamodel';

context CDSViews {
    define view![POWorklist] as 
        select from transaction.purchaseorder {
            key PO_ID as ![purchaseOrderID],
            key ITEMS.PO_ITEM_POS as ![itemPosition],
            PARTNER_GUID.BP_ID as ![PartnerId],
            PARTNER_GUID.COMPANY_NAME as ![PartnerName],
            GROSS_AMOUNT as ![GROSS_AMOUNT],
            NET_AMOUNT as ![Net Amount],
            TAX_AMOUNT as ![Tax Amount],
            CURRENCY as ![CurrencyCode],
            OVERALL_STATUS as ![Status],
            ITEMS.PRODUCT_GUID.PRODUCT_ID as ![ProductID],
            ITEMS.PRODUCT_GUID.DESCRIPTION as ![ProductName],
            PARTNER_GUID.ADDRESS_GUID.CITY as ![City],
            PARTNER_GUID.ADDRESS_GUID.COUNTRY as ![Country]
    };

    // define view ![ProductValueHelp] as 
    // select from master.product {
    // };


    define view ![ItemView] as 
    select from transaction.poitems {
        key PARENT_KEY.PARTNER_GUID.NODE_KEY  as ![CustomerId],
        PRODUCT_GUID.NODE_KEY as ![ProductId],
        CURRENCY as ![CurrencyCode],
        GROSS_AMOUNT as ![GrossAmount],
        NET_AMOUNT as ![NetAmount],
        TAX_AMOUNT as ![TaxAmount], 
        PARENT_KEY.OVERALL_STATUS as ![Status]
    };

// creating a view with the existing view called ItemView 
// to display list of orders when user clicks on a product of a specific product
    define view ProductView as select from master.product

    mixin{
        PO_ORDER: association to many ItemView on PO_ORDER.ProductId = $projection.ProductId
    } into {
        NODE_KEY as ![ProductId],
        DESCRIPTION as ![Description],
        CATEGORY as ![Category],
        PRICE as ![Price],
        SUPPLIER_GUID.BP_ID as ![SupplierId],
        SUPPLIER_GUID.COMPANY_NAME as ![SupplierName],
        SUPPLIER_GUID.ADDRESS_GUID.CITY as ![City],
        SUPPLIER_GUID.ADDRESS_GUID.COUNTRY as ![Country],

        PO_ORDER as ![To_Items]

    };

    define view CProductValuesView as 
        select from ProductView{
            ProductId,
            Country,
            round(sum(To_Items.GrossAmount),2) as ![TotalPurchaseAmount] : Decimal(10,2),
            To_Items.CurrencyCode as ![CurrencyCode]
        } group by ProductId, Country, To_Items.CurrencyCode
    };
    