using { sales.order as my } from '../db/schema';

service SalesOrderService @(path:'/sales') {

    entity SalesOrders as projection on my.SalesOrders;

}