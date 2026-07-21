using my.bookshop as my from '../db/data-model';

service CatalogService {
  entity Books as projection on my.Books;
}
using demo as d from '../db/schema';

service UserService {
  @readonly entity Users as projection on d.Users;
  @readonly entity Projects as projection on d.Projects;
}

using com.acc.customtype as ct from '../db/Schema';

service MyService {

  @readonly entity Product as projection on ct.ProductEntity;
  @readonly entity PharmProduct as projection on ct.PharmProductEntity;
  @readonly entity Customer as projection on ct.CustomerEntity;

}

using com.acc.selectincds as sc from '../db/Schema_1';

service PartnerService {
  
  entity Partner as projection on sc.Partner;
  entity Partners1 as select from sc.Partner {
    id,
    name,
    country
  };
  entity Partners2 as select from sc.Partner {*};
  entity Customer_from_USA as select from sc.Partner {
    id,
    name,
    country
  } where country = 'USA';

  entity Homeless_Customers as select from sc.Partner {*} where country is null;

  entity Customers_with_Home as select from sc.Partner {
    id,
    name,
    country as HomeCountry
  } where country is not null;

  entity Customers_without_Countyname as select from sc.Partner {
    id,
    name,
    country
  } where country like '%known%';

  entity first_10_Customers as select from sc.Partner {
    id,
    name,
    country
  } order by id asc limit 10;

  entity few_Customers as select from sc.Partner {
    id,
    name,
    country
  } where id between 100 and 600;

  entity customer_not_in_USA as select from sc.Partner[country != 'USA']{*} order by id asc;
}

using com.acc.odataproj as od from '../db/Schema_2';

service ODataService {
  entity data as projection on od.data
  excluding {
    createdAt,
    createdBy,
    deliveryCustomerAddress,
    deliveryCustomerName
  };
}
