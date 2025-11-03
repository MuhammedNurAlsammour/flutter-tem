export interface ListCountryResponse {
  result:      ResultCountry[];
  refId:       number;
  id:          null;
  mesajBaslik: string;
  mesajIcerik: string;
  mesajDetay:  string;
}

export interface ResultCountry {
  countryName: string;
  countryCode: number;
  id:          string;
  createdAt:   Date;
  isActive:    number;
}
