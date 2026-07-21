using project as pr from '../db/schema.cds';

service MyService {

    @readonly
    entity Orders as projection on pr.Orders;

}