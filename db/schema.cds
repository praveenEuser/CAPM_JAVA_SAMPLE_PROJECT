namespace customer.sample_proj;


entity Employees {
    key ID   : UUID @Core.Computed;
    name : String;
    role : String;
    salary : Decimal(10, 2);
}