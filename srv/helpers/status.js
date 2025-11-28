 const getBicycleCriticalCode=(statusCode)=> {
    switch (statusCode) {
      case 'A': return 3; 
      case 'R': return 2;  
      case 'U': return 1; 
      default:  return 0; 
    }
  }
const getRentalCriticalCode=(status)=> {
    switch (status) {
      case 'active':   return 3;
      case 'expired':  return 2;
      default:         return 0;
    }
  }

module.exports ={
    getBicycleCriticalCode,
    getRentalCriticalCode
}