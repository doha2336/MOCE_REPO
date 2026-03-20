import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/property.dart'; // 💡 يجب استيراد ملف الموديل
import 'property_details_screen.dart'; // 💡 يجب استيراد شاشة التفاصيل

class PropertiesScreen extends StatelessWidget {
  const PropertiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('قائمة العقارات 🏠',
            style: TextStyle(color: Colors.white)),
        backgroundColor: theme.colorScheme.primary,
        centerTitle: true,
      ),
      // StreamBuilder يستمع للتغييرات
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('properties').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            // سيتم عرض الخطأ هنا إذا لم يتم تصحيح المشكلة
            return Center(
                child: Text('حدث خطأ: ${snapshot.error}',
                    style: TextStyle(color: theme.colorScheme.error)));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
                child: CircularProgressIndicator(
                    color: theme.colorScheme.primary));
          }

          final propertiesDocs = snapshot.data!.docs;

          if (propertiesDocs.isEmpty) {
            return const Center(child: Text('لا توجد عقارات مضافة بعد.'));
          }

          return ListView.builder(
            itemCount: propertiesDocs.length,
            itemBuilder: (context, index) {
              final doc = propertiesDocs[index];
              final propertyData = doc.data() as Map<String, dynamic>;

              // 🔑 استخدام دالة fromFirestore المصححة لتحويل البيانات
              final property = Property.fromFirestore(propertyData);

              // تطبيق تنسيق البطاقة (Card) الخشبي
              return Card(
                margin:
                    const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                elevation: 4.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: Icon(
                      Icons.apartment,
                      color: theme.colorScheme.primary,
                      size: 30,
                    ),
                    title: Text(
                      property.propertyName,
                      style: theme.textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text('العنوان: ${property.address}',
                            style: const TextStyle(color: Colors.black54)),
                        Text('إجمالي الوحدات: ${property.totalUnits}',
                            style: const TextStyle(color: Colors.black54)),
                      ],
                    ),
                    trailing: Icon(Icons.arrow_forward_ios,
                        color: theme.colorScheme.secondary),

                    // تنفيذ التنقل إلى شاشة التفاصيل
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              PropertyDetailsScreen(property: property),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
