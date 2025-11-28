const cds = require('@sap/cds')
const {convertWeatherCode, getWeatherFromApi} = require('./helpers/weather')
const {getBicycleCriticalCode,getRentalCriticalCode} = require('./helpers/status');
const { validateDates, calculatePrice } = require('./helpers/rental');
const LOG = cds.log('rental-service');

class RentalService extends cds.ApplicationService {
    init() {
        const { Bicycles,Rentals } = this.entities;

        this.on('READ', 'Configuration', async req => {
            req.reply({
                isAdmin: !req.user.is('admin') 
            });
        });

        this.before('READ', Bicycles, this.cleanExpiredRentals);
        this.after('READ', Bicycles, this.displayBicycles);
        this.on('rentBicycle',Bicycles, this.rentBike);
        this.after('READ', Rentals, this.displayRentals);


        return super.init();
    }

    async displayBicycles(result,req) {
      const isObject = req.params && req.params.length > 0 && req.params[0].ID !== undefined;
        
      const bikes = Array.isArray(result) ? result : [result];
      for (const b of bikes) {
        if (b.priceHourly) {
          const daily = b.priceHourly * 24;
          const discountPrice = daily * 0.9;
          b.priceDaily = parseFloat(discountPrice.toFixed(2));
        }

        b.criticalCode = getBicycleCriticalCode(b.status?.code);
        if (isObject) {
            const bikeID = req.params[0].ID;
            try {
              const w = await this.getWeather(bikeID);
              b.weather_temperature = w.temperature;
              b.weather_cloud = w.cloud;
              b.weather_windSpeed = w.windSpeed;
              b.weather_condition = convertWeatherCode(w.condition);   
            }catch(e){
              LOG('getWeather error:',e.message || e)
            }
                
        }
      }
    }

    displayRentals(rentals) {
      for (const r of rentals) {
        r.criticalCode = getRentalCriticalCode(r.status);
      }
    }

    async getWeather(bicycleID) {
      const { Bicycles } = this.entities;

      const bike = await SELECT.one.from(Bicycles,b=>{
        b.ID,
         b.location(loc => {
            loc.lat,
            loc.long
        })
      }).where({ ID: bicycleID })
      if (!bike) {
        req.error('Bicycle not found')
      }

      const { lat, long } = bike.location   

      const weather = await getWeatherFromApi(lat, long);

      return weather;
    }

    async cleanExpiredRentals() {
        const { Bicycles, Rentals,RentalItems } = this.entities;
        
        LOG("Running rental cleanup...");
        const now = new Date().toISOString();
        return
        
        const expiredItems = await SELECT
          .from(RentalItems)
          .where({ endDate: { '<': now } })

        if (!expiredItems || expiredItems.length === 0) {
            LOG("No expired rental items.");
            return; 
        }

        const parentIDs = [...new Set(expiredItems.map(i => i.parent_ID))]

        const expiredRentals = await SELECT
          .from(Rentals)
          .where({status:'active', ID: parentIDs })
      
        if (!expiredRentals || expiredRentals.length === 0) {
            LOG("No expired rentals.");
            return; 
        }

        const bicycleIDs = expiredRentals.map(item => item.bicycle_ID);


        await UPDATE(Bicycles)
            .set({ status_code: "A" }) 
            .where({ ID: bicycleIDs });
        await UPDATE(Rentals)
            .set({ status: "expired" }) 
            .where({ ID: parentIDs,status:'active' });
    }

    async rentBike(req) {
        const { Bicycles,Rentals,RentalItems } = this.entities;
        const { startDate, endDate } = req.data;

        const ID = req.params[0].ID;
        
        const { start, end } = validateDates(startDate, endDate, req);

        const bike = await SELECT.one.from(Bicycles).where({ ID });

        if (!bike) {
          req.error(`Bike ID:${ID} not found`);
        }

        if (bike.status_code!=='A') {
          req.error(`Bike already rented or unavailable`);
        }

        const { diffHours, fullDays, remainingHours, price } = calculatePrice(start, end, bike.priceHourly);

        const rentalID = cds.utils.uuid();
        await INSERT.into(Rentals).entries({
          ID: rentalID,
          bicycle_ID: ID,
          totalPrice: price,
          currency: bike.currency,
        });

        await INSERT.into(RentalItems).entries({
          parent_ID: rentalID,
          pos: 1,
          startDate,
          endDate,
          price,
        });

        await UPDATE(Bicycles).set({ status_code: "R" }).where({ ID: ID });

        LOG('Rented Bike ID:', ID, req.data,diffHours,price,bike);

        return {
            bikeID: ID,
            fullDays,
            remainingHours,
            totalHours: diffHours,
            price,
            startDate,
            endDate
          };

    }

}

module.exports = RentalService