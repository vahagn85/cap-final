using RentalService as service from '../../srv/rental-service';

annotate service.Bicycles with {
    brand @Common.ValueList: {
        $Type         : 'Common.ValueListType',
        CollectionPath: 'Brand',
        Parameters    : [
            {
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: brand_ID,
                ValueListProperty: 'ID',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'name',
            },
        ],
    }
};

annotate service.Bicycles with {
    model @Common.ValueList: {
        $Type         : 'Common.ValueListType',
        CollectionPath: 'Model',
        Parameters    : [
            {
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: model_ID,
                ValueListProperty: 'ID',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'name',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'brand_ID',
            },
        ],
    }
};



// annotate service.Bicycles with @(
//     UI : { 
//       CreateHidden : true 
//     },
//     UI.DeleteHidden : true,
// ) 

// annotate service.Bicycles with @UI : { 
// CreateHidden : true,
// } 

// annotate service.Bicycles with @(
//     Capabilities.InsertRestrictions : {
//         // This is a UI-specific hint within the capabilities block
//         Insertable @UI.CreateHidden : true,
//     }
// );