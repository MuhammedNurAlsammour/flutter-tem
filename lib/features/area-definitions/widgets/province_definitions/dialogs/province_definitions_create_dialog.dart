import 'package:flutter/material.dart';

import '../../../contracts/models/province_definition_model.dart';

/// İl Tanımları Create Dialog Widget
/// İl ekleme/güncelleme için dialog widget'ı
class ProvinceDefinitionsCreateDialog extends StatefulWidget {
  /// Mevcut il verisi (güncelleme için)
  final ProvinceDefinitionModel? initialData;

  /// Ülke listesi
  final List<SelectCountryModel> countries;

  /// Kaydetme callback'i
  final Function(ProvinceDefinitionModel) onSubmit;

  /// İptal callback'i
  final VoidCallback? onCancel;

  const ProvinceDefinitionsCreateDialog({
    super.key,
    this.initialData,
    required this.countries,
    required this.onSubmit,
    this.onCancel,
  });

  @override
  State<ProvinceDefinitionsCreateDialog> createState() =>
      _ProvinceDefinitionsCreateDialogState();
}

class _ProvinceDefinitionsCreateDialogState
    extends State<ProvinceDefinitionsCreateDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _provinceNameController;
  String? _selectedCountryId;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _provinceNameController = TextEditingController(
      text: widget.initialData?.provinceName ?? '',
    );
    _selectedCountryId = widget.initialData?.countryId;
  }

  @override
  void dispose() {
    _provinceNameController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      if (_selectedCountryId == null || _selectedCountryId!.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Lütfen Ülke Bilgilerini Seçiniz.'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final model = ProvinceDefinitionModel(
        id: widget.initialData?.id,
        provinceName: _provinceNameController.text.trim(),
        countryId: _selectedCountryId,
        userId: widget.initialData?.userId,
        customerId: widget.initialData?.customerId,
        institutionId: widget.initialData?.institutionId,
        updateUserId: widget.initialData?.updateUserId,
      );

      widget.onSubmit(model);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.initialData?.id != null;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        width: 730,
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Başlık
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.account_circle_rounded,
                      color: Colors.blue.shade700,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      'İl İşlemleri',
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Form Alanları
              Row(
                children: [
                  // Ülke Seçimi
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedCountryId,
                      decoration: InputDecoration(
                        labelText: 'Ülke Bilgileri',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: const Icon(Icons.public_rounded),
                      ),
                      items: widget.countries.map((country) {
                        return DropdownMenuItem<String>(
                          value: country.id,
                          child: Text(country.countryName),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedCountryId = value;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Lütfen Ülke Bilgilerini Seçiniz.';
                        }
                        return null;
                      },
                    ),
                  ),

                  const SizedBox(width: 16),

                  // İl Adı
                  Expanded(
                    child: TextFormField(
                      controller: _provinceNameController,
                      decoration: InputDecoration(
                        labelText: 'İl Adı',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: const Icon(Icons.location_city_rounded),
                        counterText:
                            '${_provinceNameController.text.length}/50 karakter kaldı',
                        counterStyle: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      maxLength: 50,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Lütfen İl Adı Giriniz.';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Action Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed:
                        widget.onCancel ?? () => Navigator.of(context).pop(),
                    child: const Text('İptal'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: _isLoading ? null : _handleSubmit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade600,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Text(isEdit ? 'Güncelle' : 'Kaydet'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
