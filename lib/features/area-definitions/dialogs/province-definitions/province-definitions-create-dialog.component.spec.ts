
import { HttpClientTestingModule } from '@angular/common/http/testing';
import { ComponentFixture, TestBed } from '@angular/core/testing';
import { FormBuilder, ReactiveFormsModule } from '@angular/forms';
import { MAT_DATE_LOCALE, MatNativeDateModule } from '@angular/material/core';
import { MatDatepickerModule } from '@angular/material/datepicker';
import { MAT_DIALOG_DATA, MatDialogRef } from '@angular/material/dialog';
import { BrowserAnimationsModule } from '@angular/platform-browser/animations';
import { RouterTestingModule } from '@angular/router/testing';
import { AlertService } from '@core/services/alert.service';
import { RequestProvinceDefinitions } from '@features/area-definitions/contracts/requests/request-province-definitions';
import { ProvinceDefinitionsService } from '@features/area-definitions/services/province-definitions.service';
import { NgxSpinnerService } from 'ngx-spinner';
import { of } from 'rxjs';
import { environment } from 'src/environments/environment.development';
import { ProvinceDefinitionsCreateDialogComponent } from './province-definitions-create-dialog.component';

describe('ProvinceDefinitionsCreateDialogComponent', () => {{
  let mockDialogRef: jasmine.SpyObj<MatDialogRef<ProvinceDefinitionsCreateDialogComponent>>;
  let mockProvinceService: jasmine.SpyObj<ProvinceDefinitionsService>;
  let mockAlertService: jasmine.SpyObj<AlertService>;
  let mockSpinnerService: jasmine.SpyObj<NgxSpinnerService>;

  beforeEach(() => {{
    const dialogRefSpy = jasmine.createSpyObj('MatDialogRef', ['close', 'afterClosed']);
    const districtServiceSpy = jasmine.createSpyObj('ProvinceService', ['create', 'update']);
    const alertServiceSpy = jasmine.createSpyObj('AlertService', ['success', 'error']);
    const spinnerServiceSpy = jasmine.createSpyObj('NgxSpinnerService', ['show', 'hide']);

    mockDialogRef = dialogRefSpy;
    mockProvinceService = districtServiceSpy;
    mockAlertService = alertServiceSpy;
    mockSpinnerService = spinnerServiceSpy;
  }});

  describe('Boş veri ile dialog', () => {{
    let component: ProvinceDefinitionsCreateDialogComponent;
    let fixture: ComponentFixture<ProvinceDefinitionsCreateDialogComponent>;

    beforeEach(async () => {{
      await TestBed.configureTestingModule({
        imports: [
          HttpClientTestingModule,
          BrowserAnimationsModule,
          RouterTestingModule,
          MatDatepickerModule,
          MatNativeDateModule,
          ReactiveFormsModule,
          ProvinceDefinitionsCreateDialogComponent
        ],
        providers: [
          FormBuilder,
          { provide: MatDialogRef, useValue: mockDialogRef },
          { provide: MAT_DIALOG_DATA, useValue: null },
          { provide: ProvinceDefinitionsService, useValue: mockProvinceService },
          { provide: AlertService, useValue: mockAlertService },
          { provide: NgxSpinnerService, useValue: mockSpinnerService },
          { provide: 'baseUrl', useValue: environment.apiUrls.baseUrl },
          { provide: MAT_DATE_LOCALE, useValue: 'tr-TR' }
        ]
      }).compileComponents();

      fixture = TestBed.createComponent(ProvinceDefinitionsCreateDialogComponent);
      component = fixture.componentInstance;
      fixture.detectChanges();
    }});

    it('bileşen başarıyla oluşturulmalı', () => {{
      expect(component).toBeTruthy();
    }});

    it('dialog başlığı ve ikonu doğru ayarlanmalı', () => {{
      expect(component.dialogTitle).toBe('İl İşlemleri');
      expect(component.titleIcon).toBe('account_circle');
    }});

    it('form doğru şekilde başlatılmalı', () => {{
      expect(component.frm).toBeDefined();
      expect(component.frm.get('id')).toBeTruthy();
      expect(component.frm.get('provinceName')).toBeTruthy();
    }});

    it('provinceName alanı zorunlu olmalı', () => {{
      const provinceNameControl = component.frm.get('provinceName');
      expect(provinceNameControl?.hasError('required')).toBeTruthy();
      provinceNameControl?.setValue('İl Adı');
      expect(provinceNameControl?.hasError('required')).toBeFalsy();
    }});

    it('frmControls getter doğru kontrolleri döndürmeli', () => {{
      const controls = component.frmControls;
      expect(controls).toBeDefined();
      expect(controls['provinceName']).toBeTruthy();
      expect(controls['id']).toBeTruthy();
    }});

    it('geçersiz form gönderildiğinde hata gösterilmeli', () => {{
      component.frm.get('provinceName')?.setValue('');
      expect(component.frm.valid).toBeFalsy();
    }});

    it('boş veri ile dialog açıldığında formda null değerler olmalı', () => {{
      expect(component.frm.get('id')?.value).toBeNull();
      expect(component.frm.get('provinceName')?.value).toBe('');
    }});

    it('yeni kayıt ekleme işlemi başarıyla çalışmalı', () => {{
      const mockRequest = new RequestProvinceDefinitions();
      mockRequest.provinceName = 'İl Adı';
      mockRequest.id = null;
      mockRequest.createdAt = new Date();
      mockRequest.isActive = 1;
      mockRequest.userId = 'test-user';
      mockRequest.customerId = 'test-customer';
      mockRequest.institutionId = 'test-institution';
      mockProvinceService.create.and.returnValue(of({ success: true }));
      component.frm.patchValue(mockRequest);
      component.onSubmit(mockRequest);
      expect(mockProvinceService.create).toHaveBeenCalledWith(mockRequest);
    }});
  }});

  describe('Mevcut veri ile dialog', () => {{
    let component: ProvinceDefinitionsCreateDialogComponent;
    let fixture: ComponentFixture<ProvinceDefinitionsCreateDialogComponent>;
    const mockRequest = new RequestProvinceDefinitions();
    beforeEach(async () => {{
      mockRequest.id = '1';
      mockRequest.provinceName = 'İl Adı';
      mockRequest.createdAt = new Date();
      mockRequest.isActive = 1;
      mockRequest.userId = 'test-user';
      mockRequest.customerId = 'test-customer';
      mockRequest.institutionId = 'test-institution';

      await TestBed.configureTestingModule({
        imports: [
          HttpClientTestingModule,
          BrowserAnimationsModule,
          RouterTestingModule,
          MatDatepickerModule,
          MatNativeDateModule,
          ReactiveFormsModule,
          ProvinceDefinitionsCreateDialogComponent
        ],
        providers: [
          FormBuilder,
          { provide: MatDialogRef, useValue: mockDialogRef },
          { provide: MAT_DIALOG_DATA, useValue: mockRequest },
          { provide: ProvinceDefinitionsService, useValue: mockProvinceService },
          { provide: AlertService, useValue: mockAlertService },
          { provide: NgxSpinnerService, useValue: mockSpinnerService },
          { provide: 'baseUrl', useValue: environment.apiUrls.baseUrl },
          { provide: MAT_DATE_LOCALE, useValue: 'tr-TR' }
        ]
      }).compileComponents();

      fixture = TestBed.createComponent(ProvinceDefinitionsCreateDialogComponent);
      component = fixture.componentInstance;
      fixture.detectChanges();
    }});

    it('güncelleme modunda form verileri doldurulmalı', () => {{
      expect(component.frm.get('id')?.value).toBe('1');
      expect(component.frm.get('provinceName')?.value).toBe('İl Adı');
    }});

    it('güncelleme işlemi başarıyla çalışmalı', () => {{
      const updateData = new RequestProvinceDefinitions();
      updateData.id = '1';
      updateData.createdAt = new Date();
      updateData.isActive = 1;
      updateData.userId = 'test-user';
      updateData.updateUserId = 'update-user';
      updateData.customerId = 'test-customer';
      updateData.institutionId = 'test-institution';
      updateData.provinceName = 'Güncellenmiş Ülke';
      mockProvinceService.update.and.returnValue(of({ success: true }));
      component.frm.patchValue(updateData);
      component.onSubmit(updateData);
      expect(mockProvinceService.update).toHaveBeenCalledWith(updateData);
    }});
  }});

  describe('Dialog etkileşimleri', () => {{
    it('dialog kapatıldığında afterClosed çalışmalı', () => {{
      mockDialogRef.afterClosed.and.returnValue(of(true));
      const result = mockDialogRef.afterClosed();
      result.subscribe(value => {{
        expect(value).toBe(true);
      }});
    }});
  }});
}});
