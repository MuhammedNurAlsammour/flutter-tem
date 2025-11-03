export interface ResponseSelectProvince {
  result?: ResultProvince[];
  refId:  number;
  id:     number;
}

export interface ResultProvince {
  id:           string;
  provinceName: string;
  countryId:    string;
}
