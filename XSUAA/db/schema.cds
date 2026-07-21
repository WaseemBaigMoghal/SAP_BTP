namespace my;

entity Addresses {
    key ID      : Integer;
    Street      : String(100);
    City        : String(50);
    Country     : String(50);

    Customers   : Association to many Customers
        on Customers.Address = $self;
}

entity Customers {
    key ID      : Integer;
    Name        : String(100);
    Email       : String(100);

    Address     : Association to Addresses;

    SalesOrders : Composition of many SalesOrders
        on SalesOrders.Customer = $self;
}

entity SalesOrders {
    key ID          : Integer;
    OrderDate       : Date;
    TotalAmount     : Decimal(10,2);

    Customer        : Association to Customers;

    Items           : Composition of many SalesOrderItems
        on Items.Order = $self;
}

entity SalesOrderItems {
    key ID          : Integer;
    ProductName     : String(100);
    Quantity        : Integer;
    Price           : Decimal(10,2);

    Order           : Association to SalesOrders;
}