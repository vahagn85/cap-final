using {bicycle.rental as db} from '../db/schema';

//    grant: [
//                 'READ',
//                 'WRITE',
//                 'CREATE',
//                 'UPDATE',
//                 'DELETE',
//             ],
service RentalService @(requires: 'authenticated-user') {
            @odata.draft.enabled
            @(restrict: [
        {
            grant: ['*'],
            to   : 'admin'
        },
        {
            grant: ['READ'],
            to   : 'user'
        }
    ])

    entity Bicycles     as projection on db.Bicycles
        actions {
            @(restrict: [{
                grant: ['EXECUTE'],
                to   : ['admin','user']
            }
        ])
            action rentBicycle(startDate: DateTime, endDate: DateTime) returns {
                bikeID         : UUID;
                fullDays       : Integer;
                remaininghours : Integer;
                totalHours     : Integer;
                price          : Decimal(10, 2);
                startDate      : DateTime;
                endDate        : DateTime
            };
        };

    entity BicycleTypes as projection on db.BicycleTypes;
    entity Brand        as projection on db.Brand;
    entity Model        as projection on db.Model;

    entity Location     as
        projection on db.Location {
            *,
            (
                country.name || ' / ' || city || ', ' || address
            ) as fullAddress : String
        };

    @requires: 'admin'
    entity Rentals      as projection on db.Rentals;

    @odata.singleton  @cds.persistence.skip
    entity Configuration {
        key ID      : String;
            isAdmin : Boolean;
    }
}
