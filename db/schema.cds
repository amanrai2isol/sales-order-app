namespace sales.order;

using { cuid, managed } from '@sap/cds/common';

entity SalesOrders : cuid, managed {
    customerName : String(100);
    orderDate    : Date;
    status       : String(20);
    amount       : Decimal(10,2);
}