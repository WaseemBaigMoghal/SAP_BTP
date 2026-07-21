using my from '../db/schema';

@(path:'/SalesOrderService')
service SalesOrderService
@(requires:'authenticated-user')
{

    @restrict:[
        {
            grant:'READ',
            to:'SalesOrderViewer'
        },
        {
            grant:['READ','CREATE','UPDATE','DELETE'],
            to:'SalesOrderAdmin'
        }
    ]

    entity SalesOrders
        as projection on my.SalesOrders;

    entity SalesOrderItems
        as projection on my.SalesOrderItems;

    entity Customers
        as projection on my.Customers;

    entity Addresses
        as projection on my.Addresses;

}