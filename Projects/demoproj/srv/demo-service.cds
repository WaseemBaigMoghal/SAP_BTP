using {demo as demoval} from '../db/demo';

service CatalogService @(path:'/browse') {
    entity Books as projection on demoval.Books;
}