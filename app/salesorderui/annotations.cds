using SalesOrderService from '../../srv/sales-service';

annotate SalesOrderService.SalesOrders with @(

    // Search filters at top of list page
    UI.SelectionFields: [
        customerName,
        status,
        orderDate
    ],

    // Table columns
    UI.LineItem: [
        { Value: customerName,  Label: 'Customer Name' },
        { Value: orderDate,     Label: 'Order Date'    },
        { Value: status,        Label: 'Status'        },
        { Value: amount,        Label: 'Amount'        }
    ],

    // Title when you click a row
    UI.HeaderInfo: {
        TypeName:       'Sales Order',
        TypeNamePlural: 'Sales Orders',
        Title:          { Value: customerName },
        Description:    { Value: status }
    },

    // Detail section on Object Page
    UI.FieldGroup#Details: {
        Label: 'Order Details',
        Data: [
            { Value: customerName,  Label: 'Customer Name' },
            { Value: orderDate,     Label: 'Order Date'    },
            { Value: status,        Label: 'Status'        },
            { Value: amount,        Label: 'Amount'        }
        ]
    },

    // Show the section on Object Page
    UI.Facets: [{
        $Type:  'UI.ReferenceFacet',
        Label:  'Order Details',
        Target: '@UI.FieldGroup#Details'
    }]
);