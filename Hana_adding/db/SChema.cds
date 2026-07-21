namespace addinghana;

Entity Orders {
    key OrderNo : String(10);
    CustomerNo : String(20);
    Channel : String(20);
    OrderQty : Integer;
    GroupNo : Integer;
}

Entity Products {
    key ProductId : Integer;
    ProductName : String(100);
    Price : Decimal(10,2);
    Review : Integer;
    StockQty : Integer;
}