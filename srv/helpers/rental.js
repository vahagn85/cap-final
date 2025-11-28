const validateDates=(startDate, endDate, req)=> {
    const start = new Date(startDate);
    const end = new Date(endDate);
    const now = new Date();

    if (start < now || end < now) {
      req.error("Date must not be in the past");
    }

    if (end <= start) {
      req.error("End Date must be later than Start Date");
    }

    return { start, end };
}

const calculatePrice =(start, end, hourly)=> {
    const diffMs = end - start;
    const diffHours = diffMs / (1000 * 60 * 60);

    const daily = hourly * 24 * 0.9; 

    const fullDays = Math.floor(diffHours / 24);
    const remainingHours = diffHours % 24;

    let price = fullDays * daily + remainingHours * hourly;
    price = parseFloat(price.toFixed(2));

    return {
      diffHours,
      fullDays,
      remainingHours,
      price
    };
}

module.exports ={
    validateDates,
    calculatePrice
}
