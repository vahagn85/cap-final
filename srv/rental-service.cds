using {bicycle.rental as db} from '../db/schema';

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

    entity Bicycles      as projection on db.Bicycles
        actions {
            @(restrict: [{
                grant: ['EXECUTE'],
                to   : [
                    'admin',
                    'user'
                ]
            }])
            @(cds.allow: 'WRITE')
            action rentBicycle( @title: 'Start Date' startDate: DateTime, @title: 'End Date' endDate: DateTime);
        };

    @(restrict: [
        {to: 'admin'},
        {
            grant: ['READ'],
            to   : 'user'
        }
    ])
    entity BicycleTypes  as projection on db.BicycleTypes;

    entity Brand         as projection on db.Brand;
    entity Model         as projection on db.Model;
    entity BicycleStatus as projection on db.BicycleStatus;

    entity Location      as
        projection on db.Location {
            *,
            (
                country.name || ' / ' || city || ', ' || address
            ) as fullAddress : String
        };

    @requires: 'admin'
    entity Rentals       as projection on db.Rentals;

    @odata.singleton  @cds.persistence.skip
    entity Configuration {
        key ID      : String;
            isAdmin : Boolean;
    }
}
