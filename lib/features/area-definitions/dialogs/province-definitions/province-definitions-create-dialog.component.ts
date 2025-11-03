import { HttpErrorResponse } from '@angular/common/http';
import { Component, Inject, OnInit } from '@angular/core';
import { FormBuilder, FormGroup, Validators } from '@angular/forms';
import { MAT_MOMENT_DATE_ADAPTER_OPTIONS, MomentDateAdapter } from '@angular/material-moment-adapter';
import { DateAdapter, MAT_DATE_FORMATS, MAT_DATE_LOCALE } from '@angular/material/core';
import { MAT_DIALOG_DATA, MatDialogRef } from '@angular/material/dialog';
import { MaterialDialogModule } from '@common/models/material-dialog.module';
import { MY_FORMATS } from '@common/utils/date-format';
import { AlertService } from '@core/services/alert.service';
import { EncryptionService } from '@core/services/encryption.service';
import { RequestProvinceDefinitions } from '@features/area-definitions/contracts/requests/request-province-definitions';
import { ResponseSelectCountry, Resultcountry } from '@features/area-definitions/contracts/responses/response-select-country-definitions';
import { ResultDistrict } from '@features/area-definitions/contracts/responses/response-select-district';
import { ResultProvince } from '@features/area-definitions/contracts/responses/response-select-province';
import { CountryService } from '@features/area-definitions/services/country.service';
import { ProvinceDefinitionsService } from '@features/area-definitions/services/province-definitions.service';
import { BaseDialogComponent, FormFieldConfig } from '@shared/components/base/dialog/base-dialog/base-dialog.component';
import { CoderBaseDialogComponent } from '@shared/components/base/dialog/coder-pioneers-dialog/coder-pioneers-dialog.component';
import { NgxSpinnerService } from 'ngx-spinner';

@Component({
  selector: 'app-province-definitions',
  standalone: true,
  imports: [
    BaseDialogComponent,
    MaterialDialogModule
  ],
  templateUrl: './province-definitions-create-dialog.component.html',
  styleUrl: './province-definitions-create-dialog.component.scss',
    providers: [
    {
      provide: DateAdapter,
      useClass: MomentDateAdapter,
      deps: [MAT_DATE_LOCALE, MAT_MOMENT_DATE_ADAPTER_OPTIONS]
    },
    { provide: MAT_MOMENT_DATE_ADAPTER_OPTIONS, useValue: { useUtc: true } },
    { provide: MAT_DATE_FORMATS, useValue: MY_FORMATS },
  ],
})
export class ProvinceDefinitionsCreateDialogComponent
  extends CoderBaseDialogComponent<ProvinceDefinitionsCreateDialogComponent>
  implements OnInit {
  frm!: FormGroup;
  fields: FormFieldConfig[] = [];
  // #region listeleme İşlemleri
  ulkes: Resultcountry[] = [];
  cityList: ResultProvince[] = [];
  districtList: ResultDistrict[] = [];
  selectedCountryId: string | undefined;
  selectedProvinceId: string | undefined;
  // #endregion
  constructor(
    dialogRef: MatDialogRef<ProvinceDefinitionsCreateDialogComponent>,
    @Inject(MAT_DIALOG_DATA) public data: RequestProvinceDefinitions,
    private formBuilder: FormBuilder,
    private adapter: DateAdapter<any>,
    spinner: NgxSpinnerService,
    alertService:AlertService,
    private ProvinceDefinitionsService:ProvinceDefinitionsService,
    private countryservice: CountryService,
    private encryptionService: EncryptionService
  )
  {
    super(dialogRef,spinner,alertService);
    this.dialogTitle = 'İl İşlemleri';
    this.titleIcon = 'account_circle';
    this.initializeForm();
  }
  
  // #region Form İşlemleri
  private initializeForm(): void {
    const userId = this.encryptionService.getSecureItem<string>('userId')!;
    const customerId = this.encryptionService.getSecureItem<string>('customerId')!;
    const institutionId = this.encryptionService.getSecureItem<string>('institutionId')!;

    this.frm = this.formBuilder.group({
      id: [],
      userId: [userId],
      customerId: [customerId],
      institutionId: [institutionId],
      provinceName: ['', [Validators.required]],
      countryId: [null],
      provinceId: [null],
    });
    if (this.data?.id) {
      this.frm.patchValue(this.data);
    }
  }
  // #endregion

  ngOnInit() {
    this.adapter.getFirstDayOfWeek = () => 1;
    if (this.data?.id) {
      this.frm?.patchValue(this.data);
      this.loadData();
    } else {
      this.loadCountries();
    }
  }

  private async loadData() {
    this.selectedCountryId = this.frmControls?.countryId.value;
    this.selectedProvinceId = this.frmControls?.provinceId.value;
    await Promise.all([
      this.loadCountries(),

    ]);
  }

  private async loadCountries() {
    try {
      const response: ResponseSelectCountry | undefined =
      await this.countryservice.readDropbox().then();
      if (response?.result) {
        this.ulkes = response.result;
      }
    } catch (error) {
      this.alertService.error('Server ile iletişim sağlanamadı lütfen daha sonra tekrar deneyiniz.');
    }
  }

  get frmControls() {
    return this.frm?.controls;
  }

  onSubmit(requestProvinceDefinitions: RequestProvinceDefinitions) {
     if (this.frm?.invalid)
       return;

       this.spinner.show('s2');
       if (this.data && this.data.id){
       (this.ProvinceDefinitionsService.update(requestProvinceDefinitions))
       .subscribe(result => {
         this.spinner.hide('s2');
         const errorMessage: string = result?.mesajDetay;
         this.alertService.success(errorMessage);
         this.dialogRef.close();
       },(errorResponse: HttpErrorResponse) => {
         const errorMessage: string = errorResponse?.error?.mesajDetay;
         this.alertService.error(errorMessage);
         this.spinner.hide('s2');
        });
      }
       else{
        (this.ProvinceDefinitionsService.create(requestProvinceDefinitions))
        .subscribe(result => {
          this.spinner.hide('s2');
          const errorMessage: string = result?.mesajDetay;
          this.alertService.success(errorMessage);
          this.dialogRef.close();
        },(errorResponse: HttpErrorResponse) => {
          const errorMessage: string = errorResponse?.error?.mesajDetay;
          this.alertService.error(errorMessage);
          this.spinner.hide('s2');
         });
      }
     this.spinner.hide('s2');
   }
}
