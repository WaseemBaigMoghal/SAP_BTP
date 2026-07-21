namespace CAPM;

entity Authors {

    key ID : Integer;
    FirstName : String(50);
    SecondName : String(50);
    virtual TotalBooks : Integer;

    books : Association to many Books
        on books.author = $self;
}

entity Books {

    key BookID : Integer;
    BookTitle : String(50);

    author : Association to Authors;
}