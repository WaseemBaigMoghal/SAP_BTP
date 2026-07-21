namespace deploy;

entity sample {
    key ID          : Integer;
        Customer    : String(100);
        Product     : String(100);
        Quantity    : Integer;
        Price       : Decimal(10,2);
        OrderDate   : Date;
        Status      : String(20);
}