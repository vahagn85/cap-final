const convertWeatherCode =(code)=>{
    const condition={
      0: "Clear sky",
      1: "Mainly clear",
      2: "Partly cloudy",
      3: "Overcast",
      45: "Fog",
      48: "Depositing rime fog",
      51: "Light drizzle",
      53: "Moderate drizzle",
      55: "Dense drizzle",
      56: "Light freezing drizzle",
      57: "Dense freezing drizzle",
      61: "SLight rain",
      63: "Moderate rain",
      65: "Heavy rain",
      66: "Light freezing rain",
      67: "Heavy freezing rain",
      71: "Light snow fall",
      73: "Moderate snow fall",
      75: "Heavy snow fall",
      77: "Snow grains",
      80: "Light rain showers",
      81: "Moderate rain showers",
      82: "Violent rain showers",
      85: "Light snow showers",
      86: "Heavy snow showers",
      95: "Thunderstorm",
      96: "Thunderstorm with light hail",
      99: "Thunderstorm with heavy hail"
    }
    return condition[code] || 'Unknown weather'
}

const getWeatherFromApi = async (lat, long) => {
  return  {
time: "2025-11-26T15:15",
interval: 900,
temperature: -1.9,
cloud: 50,
windSpeed: 35.8,
condition: 2
}
    const url = `https://api.open-meteo.com/v1/forecast?latitude=${lat}&longitude=${long}&current=temperature_2m,cloud_cover,wind_speed_10m,weather_code`;

    const res = await fetch(url);
 
    if (!res.ok) {
      // throw new Error('Weather API failed');
    }

    const result = await res.json();
      //  console.log('111',result)
    const current = result.current;
    
    return {
      temperature: current.temperature_2m,
      cloud: current.cloud_cover,
      windSpeed: current.wind_speed_10m,
      condition: current.weather_code
    };
}

module.exports={
  convertWeatherCode,
  getWeatherFromApi
}