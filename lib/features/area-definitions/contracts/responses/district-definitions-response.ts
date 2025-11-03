export interface DistrictDefinitionsResponse {
  result:      ResultDistrictDefinitionsResponse[];
  refId:       number;
  id:          number;
  mesajBaslik: string;
  mesajIcerik: string;
  mesajDetay:  string;
}

export interface ResultDistrictDefinitionsResponse {
  districtName: string;
  provinceId:   string;
  countryId:    string;
  id:           string;
  createdAt:    Date;
  isActive:     number;
}
