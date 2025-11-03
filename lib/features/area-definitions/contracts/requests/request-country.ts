import { Base_Contract } from '@contracts/base-contract';

export class RequestCountry extends Base_Contract {
  countryName: string | undefined;
  countryCode: number | undefined;
}
