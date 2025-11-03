import 'package:flutter/material.dart';

import '../../../contracts/models/job_opportunity_model.dart';

/// İş İlanları Create Dialog Widget
/// İş ilanı ekleme/güncelleme için dialog widget'ı
class JobOpportunitiesCreateDialog extends StatefulWidget {
  /// Mevcut iş ilanı verisi (güncelleme için)
  final JobOpportunityModel? initialData;

  /// Kaydetme callback'i
  final Function(JobOpportunityModel) onSubmit;

  /// İptal callback'i
  final VoidCallback? onCancel;

  const JobOpportunitiesCreateDialog({
    super.key,
    this.initialData,
    required this.onSubmit,
    this.onCancel,
  });

  @override
  State<JobOpportunitiesCreateDialog> createState() =>
      _JobOpportunitiesCreateDialogState();
}

class _JobOpportunitiesCreateDialogState
    extends State<JobOpportunitiesCreateDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _phoneNumberController;
  String? _selectedCityId;
  String? _selectedAdDurationId;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.initialData?.title ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.initialData?.description ?? '',
    );
    _phoneNumberController = TextEditingController(
      text: widget.initialData?.phoneNumber ?? '',
    );
    _selectedCityId = widget.initialData?.cityId;
    _selectedAdDurationId = widget.initialData?.adDurationId;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _phoneNumberController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      if (_selectedCityId == null || _selectedCityId!.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('يرجى اختيار المدينة'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      if (_selectedAdDurationId == null || _selectedAdDurationId!.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('يرجى اختيار مدة الإعلان'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final model = JobOpportunityModel(
        id: widget.initialData?.id,
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        phoneNumber: _phoneNumberController.text.trim(),
        cityId: _selectedCityId,
        adDurationId: _selectedAdDurationId,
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
                      Icons.work_rounded,
                      color: Colors.blue.shade700,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      'نشر وظيفة',
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                      textDirection: TextDirection.rtl,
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
              // الاسم (الاسم *)
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'الاسم *',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.person_rounded),
                ),
                textDirection: TextDirection.rtl,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'يرجى إدخال الاسم';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // وصف الوظيفة (وصف الوظيفة *)
              TextFormField(
                controller: _descriptionController,
                decoration: InputDecoration(
                  labelText: 'وصف الوظيفة *',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.description_rounded),
                ),
                textDirection: TextDirection.rtl,
                maxLines: 4,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'يرجى إدخال وصف الوظيفة';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // رقم الهاتف (رقم الهاتف *)
              TextFormField(
                controller: _phoneNumberController,
                decoration: InputDecoration(
                  labelText: 'رقم الهاتف *',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.phone_rounded),
                ),
                textDirection: TextDirection.rtl,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'يرجى إدخال رقم الهاتف';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // اختر المدينة
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedCityId,
                      decoration: InputDecoration(
                        labelText: 'اختر المدينة',
                        hintText: 'المدينة',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: const Icon(Icons.location_city_rounded),
                      ),
                      items: const [
                        // TODO: Load cities from API
                        DropdownMenuItem<String>(
                          value: '1',
                          child: Text('دمشق'),
                        ),
                        DropdownMenuItem<String>(
                          value: '2',
                          child: Text('حلب'),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedCityId = value;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'يرجى اختيار المدينة';
                        }
                        return null;
                      },
                    ),
                  ),

                  const SizedBox(width: 16),

                  // مدة الإعلان
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedAdDurationId,
                      decoration: InputDecoration(
                        labelText: 'مدة الإعلان',
                        hintText: 'المدة',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: const Icon(Icons.schedule_rounded),
                      ),
                      items: const [
                        // TODO: Load ad durations from API
                        DropdownMenuItem<String>(
                          value: '1',
                          child: Text('أسبوع واحد'),
                        ),
                        DropdownMenuItem<String>(
                          value: '2',
                          child: Text('شهر واحد'),
                        ),
                        DropdownMenuItem<String>(
                          value: '3',
                          child: Text('ثلاثة أشهر'),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedAdDurationId = value;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'يرجى اختيار مدة الإعلان';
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
                    child: const Text('إلغاء'),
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
                        : Text(isEdit ? 'تحديث' : 'نشر وظيفة'),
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
