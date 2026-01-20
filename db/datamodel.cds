namespace krish.db;

using { cuid } from '@sap/cds/common';
using { krish.commons as common } from './commons';

context master {
   
   entity businesspartner { 
         key NODE_KEY: common.Guid;
         BP_ROLE: String(2);
        EMAIL_ADDRESS: String(108);
        PHONE_NUMBER: String(32);
        FAX_NUMBER: String(32);
        WEB_ADDRESS: String(44);
        ADDRESS_GUID: Association to address;
        BP_ID: String(32);
        COMPANY_NAME: String(250);
   }

   entity address {
        key NODE_KEY: common.Guid;
        CITY: String(44);
        POSTAL_CODE: String(8);
        STREET: String(44);
        BUILDING: String(128);
        COUNTRY: String(44);
        ADDRESS_TYPE: String(44);
        VAL_START_DATE: Date;
        VAL_END_DATE: Date; 
        LATITUDE: Decimal;
        LONGITUDE: Decimal;
        BUSINESSPARTNER: ASSOCIATION TO ONE businesspartner ON
        BUSINESSPARTNER.ADDRESS_GUID = $self;
   }

   entity product {
        key NODE_KEY: common.Guid;
        PRODUCT_ID: String(28);
        TYPE_CODE: String(2);
        CATEGORY: String(32);
        DESCRIPTION: localized String(255);
        SUPPLIER_GUID: Association to master.businesspartner;
        TAX_TARIF_CODE: Integer;
        MEASURE_UNIT: String(2);
        WEIGHT_MEASURE: Decimal(5,2);
        WEIGHT_UNIT: String(2); 
        CURRENCY_CODE: String(4);
        PRICE: Decimal(15,2);
        WIDTH:Decimal(5,2);
        DEPTH:  Decimal(5,2);
        HEIGHT: Decimal(5,2);   
        DIM_UNIT: String(2);
   }

   entity employees: cuid {
        NAMEFIRST: String(44);
        NAMEMIDDLE: String(40);
        NAMELAST: String(44);
        NAMEINITIALS: String(40);
        SEX: common.Gender;
        LANGUAGE: String(1);
        PHONENUMBER: common.PhoneNumber;
        EMAIL: common.Email;
        LOGINNAME: String(12);
        CURRENCY_CODE: String(3);
        SALARYAMOUNT: common.AmountT;
        ACCOUNTNUMBER: String(16);
        BANKID: String(28);
        BANKNAME: String(64);
    }
}
context transaction {
    entity purchaseorder: common.Amount{
       key NODE_KEY: common.Guid;
        PO_ID: String(40);
        PARTNER_GUID: Association to master.businesspartner;
        LIFECYCLE_STATUS: String(1);
        OVERALL_STATUS: String(1);
        NOTE: String(45) default 'null';
        ITEMS: Association to many poitems on ITEMS.PARENT_KEY = $self;
        
    }

    entity poitems: common.Amount{
       key NODE_KEY: common.Guid;
        PARENT_KEY: Association to purchaseorder;
        PO_ITEM_POS: Integer;
        PRODUCT_GUID: Association to master.product;
    }


}