using deploy as dp from '../db/schema.cds';

service myService {
    entity deploy as projection on dp.sample;
}