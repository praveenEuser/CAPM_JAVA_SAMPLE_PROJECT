using EmployeeService as service from '../../srv/employee-service';
annotate service.Employees with @(
    

    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'Name',
            Value : name,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Role',
            Value : role,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Salary',
            Value : salary,
        },
    ],

     UI.HeaderInfo:{
        TypeName : 'Employee',
        TypeNamePlural : 'Employees',
        Title:{
            $Type : 'UI.DataField',
            Value : name,
        }
    },

    UI.Facets : [
        {
            $Type : 'UI.CollectionFacet',
            ID: 'EmpSection',
            Label: 'General Information',
            Facets : [
                {
                    $Type : 'UI.ReferenceFacet',
                    Label : 'Emp Info',
                    Target : '@UI.Identification',
                }
            ], 
            
        },
        
    ],

    UI.Identification:[
            {
                $Type : 'UI.DataField',
                Label : 'Name',
                Value : name,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Role',
                Value : role,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Salary',
                Value : salary,
            }
    ],


);

