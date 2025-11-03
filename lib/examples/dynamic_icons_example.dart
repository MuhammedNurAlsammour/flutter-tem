import 'package:flutter/material.dart';

import '../shared/helpers/dynamic_icon_helper.dart';

/// مثال على استخدام نظام الأيقونات الديناميكي الجديد
class DynamicIconsExample extends StatelessWidget {
  const DynamicIconsExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('نظام الأيقونات الديناميكي'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'أمثلة على الأيقونات الجديدة:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // أمثلة على الأيقونات من البيانات الفعلية
            Expanded(
              child: GridView.count(
                crossAxisCount: 4,
                children: [
                  // الأيقونات الأساسية
                  _buildIconExample('pets', 'حيوانات أليفة'),
                  _buildIconExample('favorite', 'جمعيات خيرية'),
                  _buildIconExample('assignment', 'تأمين ومعاملات'),
                  _buildIconExample('gavel', 'محامون'),
                  _buildIconExample('inventory_2', 'موزع غذائية'),
                  _buildIconExample('local_shipping', 'شحن وتخليص'),
                  _buildIconExample('biotech', 'مخابر طبية'),
                  _buildIconExample('car_rental', 'تأجير سيارات'),
                  _buildIconExample('hotel', 'فنادق ونزل'),
                  _buildIconExample('celebration', 'صالات أفراح'),
                  _buildIconExample('sports_esports', 'صالة ألعاب'),
                  _buildIconExample('medical', 'خدمات طبية'),

                  // الأيقونات الجديدة
                  _buildIconExample('local_pharmacy', 'صيدلية'),
                  _buildIconExample('currency_exchange', 'صرافة'),
                  _buildIconExample('menu_book', 'كتب ومكتبات'),
                  _buildIconExample('apartment', 'عقارات'),
                  _buildIconExample('dentistry', 'طب أسنان'),
                  _buildIconExample('sports_soccer', 'كرة قدم'),
                  _buildIconExample('luggage', 'سفر وسياحة'),
                  _buildIconExample('local_taxi', 'تاكسي'),
                  _buildIconExample('local_florist', 'زهور ونباتات'),
                  _buildIconExample('spa', 'سبا وجمال'),
                  _buildIconExample('local_cafe', 'مقاهي'),
                  _buildIconExample('cake', 'حلويات'),
                  _buildIconExample('smartphone', 'هواتف ذكية'),
                  _buildIconExample('water_drop', 'خدمات مياه'),
                  _buildIconExample('ac_unit', 'تكييف وتبريد'),
                  _buildIconExample('chair', 'أثاث وديكور'),
                  _buildIconExample('local_car_wash', 'غسيل سيارات'),
                  _buildIconExample('handyman', 'صيانة عامة'),
                  _buildIconExample('carpenter', 'نجارة'),
                  _buildIconExample('forklift', 'معدات ثقيلة'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // مثال على الاستخدام البرمجي
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'مثال على الاستخدام البرمجي:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      DynamicIconHelper.buildIcon('pets', size: 32),
                      const SizedBox(width: 8),
                      const Text('DynamicIconHelper.buildIcon(\'pets\')'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        DynamicIconHelper.getIconFromString('gavel'),
                        color: DynamicIconHelper.getIconColor('gavel'),
                        size: 32,
                      ),
                      const SizedBox(width: 8),
                      const Text('getIconFromString + getIconColor'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconExample(String iconString, String label) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DynamicIconHelper.buildIcon(
              iconString,
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              iconString,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 10,
                color: Colors.grey,
                fontFamily: 'monospace',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
