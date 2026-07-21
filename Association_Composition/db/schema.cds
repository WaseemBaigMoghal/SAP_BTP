namespace acc.com.assocreport;

entity CustomerEntity {
    key customerID: Integer;
    companyName: String;
    contactProperty: String;
    linkToContact: Association to ContactEntity
        on linkToContact.contactID = contactProperty;
}

entity ContactEntity {
    key contactID: Integer;
    contactName: String;
    contactPhone: String;
}