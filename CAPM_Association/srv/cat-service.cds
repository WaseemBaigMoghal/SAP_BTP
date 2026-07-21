using CAPM as my from '../db/data-model';

service CatalogService {

    entity Authors as SELECT from my.Authors {*};
    entity Books as SELECT from my.Books {*};

}