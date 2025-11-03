export interface ProvinceDefinitionsResponse {
  result:      ResultProvinceDefinitionsResponse[];
  refId:       number;
  id:          number;
  mesajBaslik: string;
  mesajIcerik: string;
  mesajDetay:  string;
}

export interface ResultProvinceDefinitionsResponse {
  provinceName: string;
  countryId:    string;
  id:           string;
  createdAt:    Date;
  isActive:     number;
}
