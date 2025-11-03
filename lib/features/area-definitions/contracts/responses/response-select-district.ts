export interface ResponseSelectDistrict {
  result: ResultDistrict[];
  refId:  number;
}

export interface ResultDistrict {
  id:           string;
  districtName: string;
  provinceId:    string;

}
