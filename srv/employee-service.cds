using { customer.sample_proj as cs } from '../db/schema';

service EmployeeService @(requires: 'authenticated-user') {
    
    entity Employees @(
        odata.draft.enabled : true,
        restrict:[
            { grant: '*', to: ['AdminRole'] }
        ]
    ) as projection on cs.Employees;

}