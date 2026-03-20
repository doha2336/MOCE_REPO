import 'package:flutter/material.dart';
import '../models/property.dart'; // استيراد كائن Property

class PropertyDetailsScreen extends StatelessWidget {
  final Property property; // الشاشة تستقبل كائن Property عند إنشائها

  const PropertyDetailsScreen({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          property.propertyName, // عنوان الـ AppBar هو اسم العقار
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: theme.colorScheme.primary,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 🏷️ بطاقة التفاصيل الرئيسية
            Card(
              elevation: 4.0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'تفاصيل العقار',
                      style: theme.textTheme.headlineSmall!
                          .copyWith(color: theme.colorScheme.primary),
                    ),
                    const Divider(height: 20, thickness: 1.5),

                    // عرض اسم العقار
                    _buildDetailRow(context, 'اسم العقار',
                        property.propertyName, Icons.apartment_rounded),
                    // عرض العنوان
                    _buildDetailRow(context, 'العنوان', property.address,
                        Icons.location_on),
                    // عرض إجمالي الوحدات
                    _buildDetailRow(context, 'إجمالي الوحدات',
                        property.totalUnits.toString(), Icons.meeting_room),
                  ],
                ),
              ),
            ),

            // هنا يمكن إضافة زر لعرض الوحدات/المستأجرين لاحقاً
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.list, color: Colors.white),
              label: const Text('عرض الوحدات التابعة',
                  style: TextStyle(color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // دالة مساعدة لبناء صف من تفاصيل العقار
  Widget _buildDetailRow(
      BuildContext context, String label, String value, IconData icon) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: theme.colorScheme.secondary, size: 24),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodySmall!
                      .copyWith(color: Colors.black54),
                ),
                Text(
                  value,
                  style: theme.textTheme.titleMedium!
                      .copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
