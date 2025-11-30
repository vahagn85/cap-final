using RentalService as service from '../../srv/rental-service';
using from '../../db/schema';
using from '@sap/cds/common';


annotate service.Bicycles with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : '{i18n>Photo}',
                Value : imgUrl,
            },

            {
                $Type : 'UI.DataField',
                Value : brand_ID,
            },
            {
                $Type : 'UI.DataField',
                Value : model_ID,
                Label : 'Model',
            },
            {
                $Type : 'UI.DataField',
                Value : type_code,
                Label : '{i18n>Type}',
            },
            {
                $Type : 'UI.DataField',
                Value : priceHourly,
                Label : '{i18n>PriceHourly}',
            },
            {
                $Type : 'UI.DataField',
                Value : currency_code,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>Details}',
            ID : 'ffffff',
            Target : '@UI.Identification',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Location',
            ID : 'Location',
            Target : '@UI.FieldGroup#Location',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Photo}',
            Value : imgUrl,
        },
        {
            $Type : 'UI.DataField',
            Value : brand.name,
            Label : '{i18n>Brand}',
        },
        {
            $Type : 'UI.DataField',
            Value : model.name,
            Label : '{i18n>Model}',
        },
        {
            $Type : 'UI.DataField',
            Value : type.name,
            Label : '{i18n>Type}',
        },
        {
            $Type : 'UI.DataField',
            Value : location_ID,
            Label : '{i18n>Location}',
        },
        {
            $Type : 'UI.DataField',
            Value : priceHourly,
            Label : '{i18n>PriceHourly}',
        },
        {
            $Type : 'UI.DataField',
            Value : priceDaily,
            Label : '{i18n>PriceDaily10}',
        },
        {
            $Type : 'UI.DataField',
            Value : currency_code,
        },
        {
            $Type : 'UI.DataField',
            Value : status.name,
            Label : '{i18n>Status}',
            Criticality : criticalCode,
        },
    ],
    UI.SelectionFields : [
        location.country_code,
        brand.name,
        model.name,
        type.name,
        status.name,
    ],
    UI.HeaderFacets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'weather_temperature',
            Target : '@UI.DataPoint#weather_temperature1',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'weather_condition',
            Target : '@UI.DataPoint#weather_condition1',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'weather_cloud',
            Target : '@UI.DataPoint#weather_cloud',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'weather_windSpeed',
            Target : '@UI.DataPoint#weather_windSpeed1',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'code',
            Target : 'status/@UI.DataPoint#code',
        },
    ],
    UI.FieldGroup #Details : {
        $Type : 'UI.FieldGroupType',
        Data : [
            
        ],
    },
    Communication.Contact #contact : {
        $Type : 'Communication.ContactType',
        fn : description,
    },
    UI.DataPoint #description : {
        $Type : 'UI.DataPointType',
        Value : description,
        Title : 'description',
    },
    UI.DataPoint #price_daily : {
        $Type : 'UI.DataPointType',
        Value : price_daily,
        Title : 'price_daily',
    },
    UI.DataPoint #price_weekly : {
        $Type : 'UI.DataPointType',
        Value : price_weekly,
        Title : 'price_weekly',
    },
    UI.HeaderInfo : {
        TypeName : '',
        TypeNamePlural : '',
        Title : {
            $Type : 'UI.DataField',
            Value : brand.name,
        },
        Description : {
            $Type : 'UI.DataField',
            Value : model.name,
        },
        ImageUrl : imgUrl,
    },
    UI.Identification : [
        {
            $Type : 'UI.DataField',
            Value : color,
            Label : '{i18n>Color}',
        },
        {
            $Type : 'UI.DataField',
            Value : frameSize,
            Label : '{i18n>FrameSize}',
        },
        {
            $Type : 'UI.DataField',
            Value : wheelSize,
            Label : '{i18n>WheelSize}',
        },
        {
            $Type : 'UI.DataField',
            Value : description,
            Label : '{i18n>Description}',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'RentalService.rentBicycle',
            Label : '{i18n>RentBicycle}',
            Criticality : #Positive,
        },
    ],
    UI.ConnectedFields #connected : {
        $Type : 'UI.ConnectedFieldsType',
        Template : '{brand_name} {model_name}',
        Data : {
            $Type : 'Core.Dictionary',
            brand_name : {
                $Type : 'UI.DataField',
                Value : brand.name,
            },
            model_name : {
                $Type : 'UI.DataField',
                Value : model.name,
            },
        },
    },
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : '{i18n>Bicycles}',
    },
    UI.FieldGroup #Location : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : location_ID,
                Label : '{i18n>Location}',
            },
            {
                $Type : 'UI.DataField',
                Value : location.lat,
                Label : '{i18n>Latitude}',
            },
            {
                $Type : 'UI.DataField',
                Value : location.long,
                Label : '{i18n>Longitude}',
            },
        ],
    },
    UI.DataPoint #weather_cloud : {
        $Type : 'UI.DataPointType',
        Value : weather_cloud,
        Title : '{i18n>CloudCover}',
    },
    UI.DataPoint #weather_condition1 : {
        $Type : 'UI.DataPointType',
        Value : weather_condition,
        Title : '{i18n>Condition}',
    },
    UI.DataPoint #weather_temperature1 : {
        $Type : 'UI.DataPointType',
        Value : weather_temperature,
        Title : '{i18n>Temperature2M}',
    },
    UI.DataPoint #weather_windSpeed1 : {
        $Type : 'UI.DataPointType',
        Value : weather_windSpeed,
        Title : '{i18n>WindSpeed10m}',
    },
    UI.DataPoint #priceDaily : {
        $Type : 'UI.DataPointType',
        Value : priceDaily,
        Title : 'priceDaily',
    },
    UI.DataPoint #status_code : {
        $Type : 'UI.DataPointType',
        Value : status_code,
        Title : 'status_code',
        Criticality : criticalCode,
    },
    UI.DataPoint #status_code1 : {
        $Type : 'UI.DataPointType',
        Value : status_code,
        Title : 'status_code',
    },
    UI.ConnectedFields #connected1 : {
        $Type : 'UI.ConnectedFieldsType',
        Template : '{brand_ID}-{model_ID}',
        Data : {
            $Type : 'Core.Dictionary',
            brand_ID : {
                $Type : 'UI.DataField',
                Value : brand_ID,
            },
            model_ID : {
                $Type : 'UI.DataField',
                Value : model_ID,
            },
        },
    },
);




annotate service.BicycleTypes with {
    text @Common.Text : text
};

annotate service.BicycleTypes with {
    ID @(
        Common.Text : text,
        Common.Text.@UI.TextArrangement : #TextOnly,
)};

annotate service.Bicycles with {
    brand @(
        Common.Label : '{i18n>Brand}',
        Common.Text : brand.name,
        Common.Text.@UI.TextArrangement : #TextOnly,
        Common.FieldControl : #Mandatory,
        )
};

annotate service.BicycleTypes with {
    name @(
        Common.Label : '{i18n>Type}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'BicycleTypes',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : name,
                    ValueListProperty : 'name',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
        Common.FieldControl : #Mandatory,
    )
};

annotate service.BicycleStatus with {
    name @(
        Common.Label : '{i18n>Status}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'BicycleStatus',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : name,
                    ValueListProperty : 'name',
                },
            ],
            Label : '{i18n>Status}',
        },
        Common.ValueListWithFixedValues : true,
        )
};

annotate service.BicycleStatus with {
    code @Common.Text : name
};

annotate service.Brand with {
    name @(
        Common.Label : '{i18n>Brand}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Brand',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : name,
                    ValueListProperty : 'name',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.Model with {
    name @(
        Common.Label : '{i18n>Model}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Model',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : name,
                    ValueListProperty : 'name',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.BicycleStatus with @(
    UI.LineItem : [
          {
            $Type : 'UI.DataField',
            Value : texts.code,
            Criticality : texts.code,
            CriticalityRepresentation : #WithIcon,
            @UI.Importance : #High,
        },
    ],
    UI.DataPoint #name : {
        $Type : 'UI.DataPointType',
        Value : name,
        Title : 'name',
    },
    UI.DataPoint #name1 : {
        $Type : 'UI.DataPointType',
        Value : name,
        Title : 'name',
        @Common.QuickInfo : name,
    },
    UI.DataPoint #name2 : {
        $Type : 'UI.DataPointType',
        Value : name,
        Title : 'name',
    },
    UI.DataPoint #code : {
        $Type : 'UI.DataPointType',
        Value : code,
        Title : '{i18n>Status}',
        @Common.QuickInfo : descr,
    },
);

annotate service.Rentals with @(
    UI.LineItem #tableView : [
        {
            $Type : 'UI.DataField',
            Value : createdAt,
        },
        {
            $Type : 'UI.DataField',
            Value : bicycle.brand.name,
        },
        {
            $Type : 'UI.DataField',
            Value : bicycle.model.name,
        },
        {
            $Type : 'UI.DataField',
            Value : bicycle.type.name,
        },
        {
            $Type : 'UI.DataField',
            Value : totalPrice,
            Label : '{i18n>Price}',
        },
        {
            $Type : 'UI.DataField',
            Value : status,
            Label : '{i18n>Status}',
            Criticality : criticalCode,
        },
        {
            $Type : 'UI.DataField',
            Value : items.startDate,
            Label : '{i18n>StartDate}',
        },
        {
            $Type : 'UI.DataField',
            Value : items.endDate,
            Label : '{i18n>EndDate}',
        },
    ],
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem#tableView',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : '{i18n>Rentals}'
    },
);

annotate service.Bicycles with {
    priceDaily @(
        Common.FieldControl : #ReadOnly,
        )
};

annotate service.Bicycles with @(
    UI.CreateHidden : { $edmJson: { $Path: '/Configuration/isAdmin'}  },
    UI.UpdateHidden : { $edmJson:  { $Path: '/Configuration/isAdmin'}  },
    UI.DeleteHidden : { $edmJson: { $Path: '/Configuration/isAdmin'}  }
);

annotate service.Bicycles : weather.temperature with @Measures.Unit : '°C';

annotate service.Bicycles : weather.cloud with @Measures.Unit : '%';

annotate service.Bicycles : weather.windSpeed with @Measures.Unit : 'km/h';

annotate service.Bicycles with {
    imgUrl @UI.IsImageURL : true
};

annotate service.Countries with @(
    Communication.Contact #contact : {
        $Type : 'Communication.ContactType',
        fn : name,
    }
);

annotate service.Countries with {
    code @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Location',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : code,
                    ValueListProperty : 'country_code',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
)};

annotate service.Bicycles with {
    color @Common.FieldControl : #Optional
};

annotate service.Rentals with {
    totalPrice @Measures.ISOCurrency : currency.symbol
};

annotate service.Bicycles with {
    description @UI.MultiLineText : true
};

annotate service.Bicycles with {
    model @(
        Common.Text : model.name,
        Common.Text.@UI.TextArrangement : #TextOnly,
    )
};

annotate service.Bicycles with {
    type @(
        Common.Text : type.name,
        Common.Text.@UI.TextArrangement : #TextOnly,
        )
};

annotate service.Bicycles with {
    location @(
        Common.Label : 'Location',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Location',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : location_ID,
                    ValueListProperty : 'ID',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'city',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'country_code',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'address',
                },
            ]
        },
        Common.ValueListWithFixedValues : true,
        Common.Text : location.fullAddress,
        Common.Text.@UI.TextArrangement : #TextOnly,
    )
};

annotate service.Location with {
    ID @(
        Common.Text : country_code,
        Common.Text.@UI.TextArrangement : #TextOnly,
    )
};
annotate service.Location with {
    long @Common.FieldControl : #ReadOnly
};

annotate service.Location with {
    lat @Common.FieldControl : #ReadOnly
};

annotate service.Location with {
    country @(
        Common.ValueListWithFixedValues : true,
)};
