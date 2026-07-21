using project as pr from '../db/Schema';

service MyService {

    @readonly entity Orders as projection on pr.Orders;

}