using {sap.localhost.newsintranet as pr} from '../db/schema';

service MyService {

    entity News as projection on pr.News;

}