namespace bicycle.rental;

using {
    cuid,
    Country,
    Currency,
    sap.common.CodeList,
    managed
} from '@sap/cds/common';
using {WeatherInfo} from './types/weather';


entity Bicycles : cuid {
            brand        : Association to Brand        @mandatory;
            model        : Association to Model        @mandatory;
            type         : Association to BicycleTypes @mandatory;
            imgUrl       : String;
            color        : String;
            frameSize    : Integer;
            wheelSize    : UInt8;
            description  : String;
            status       : Association to BicycleStatus;
            location     : Association to Location     @mandatory;
            priceHourly  : Decimal(10, 3)              @mandatory;
    virtual priceDaily   : Decimal(10, 3);
    virtual criticalCode : UInt8;
    virtual weather      : WeatherInfo;
            currency     : Currency                    @mandatory;
}

entity Brand {
    key ID     : Integer;
        name   : String;
        models : Association to many Model
                     on models.brand = $self
};

entity Model {
    key ID    : Integer;
        name  : String;
        brand : Association to Brand
};

entity Location : cuid {
    country  : Country;
    city     : String;
    address  : String;
    lat      : Double;
    long     : Double;
    bicycles : Association to many Bicycles
                   on bicycles.location = $self
};

entity BicycleTypes : CodeList {
    key code : String enum {
            City = 'C';
            Road = 'R';
            Electric = 'E';
            Kids = 'K';
            Touring = 'T';
            Cruiser = 'CR';
            Recumbent = 'RC';
            Mountain = 'M'
        } default 'C';
}

entity BicycleStatus : CodeList {
    key code : String enum {
            Available = 'A';
            Rented = 'R';
            Unavailable = 'U'
        } default 'A';
}

entity Rentals : cuid, managed {
            bicycle      : Association to Bicycles;
            totalPrice   : Decimal(10, 2);
            currency     : Currency;
            status       : String enum {
                active;
                expired;
            } default 'active';
    virtual criticalCode : UInt8;
            items        : Composition of many RentalItems
                               on items.parent = $self;
}

entity RentalItems {
    key parent    : Association to Rentals;
    key pos       : Integer;
        startDate : DateTime       @mandatory;
        endDate   : DateTime       @mandatory;
        price     : Decimal(10, 3) @mandatory;
}
