class StateTax {
  // This is a private static variable to hold the tax data

  static final taxData = {
    "Alaska": {
      "taxRate": 15.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Both",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Arizona": {
      "taxRate": 16.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Pick-up only",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "California (a)": {
      "taxRate": 15.0,
      "type": "percentage",
      "licenseType": "Medical Use only",
      "deliveryType": "Pick-up only",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Colorado": {
      "taxRate": 15.0,
      "type": "percentage",
      "licenseType": "Legal/Operational",
      "deliveryType": "Both",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Connecticut": {
      "taxRate": 3.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Pick-up only",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Delaware (b)": {
      "taxRate": 15.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Both",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Illinois": {
      "taxRate": 10.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Pick-up only",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Maine": {
      "taxRate": 10.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Both",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Maryland": {
      "taxRate": 9.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Pick-up only",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Massachusetts": {
      "taxRate": 10.75,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Both",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Michigan": {
      "taxRate": 10.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Pick-up only",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Minnesota (b)": {
      "taxRate": 10.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Pick-up only",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Missouri": {
      "taxRate": 6.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Both",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Montana": {
      "taxRate": 20.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Pick-up only",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Nevada": {
      "taxRate": 10.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Both",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "New Jersey": {
      "taxRate": 0.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Pick-up only",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "New Mexico (a)": {
      "taxRate": 12.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Pick-up only",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "New York": {
      "taxRate": 13.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Pick-up only",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Ohio": {
      "taxRate": 10.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Pick-up only",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Oregon": {
      "taxRate": 17.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Both",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Rhode Island": {
      "taxRate": 13.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Pick-up only",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Vermont": {
      "taxRate": 14.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Both",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    },
    "Washington": {
      "taxRate": 37.0,
      "type": "percentage",
      "licenseType": "Fully Legal",
      "deliveryType": "Pick-up only",
      "customerId": "Driving License",
      "dispensaryId": "State license(s) required 1",
      "deliveryPartnerId": "License, Insurance",
      "infoForDriver": "Name, license, car registration"
    }
  };

}
