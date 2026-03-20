class Property {
  final String propertyName; // يستخدم كمفتاح/ID للمستند
  final String address;
  final int totalUnits;

  Property({
    required this.propertyName,
    required this.address,
    required this.totalUnits,
  });

  // دالة لتحويل كائن Property إلى خريطة (Map) جاهزة للإرسال إلى Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'property_name': propertyName,
      'address': address,
      'total_units': totalUnits,
    };
  }

  factory Property.fromFirestore(Map<String, dynamic> firestoreMap) {
    // 💡 نستخدم (as Type?) لنجعل قيمة المفتاح قابلة للفراغ
    // 💡 ونستخدم (??) لإعطاء قيمة افتراضية في حال كانت القيمة فارغة
    return Property(
      // إذا كانت property_name فارغة، سيستخدم القيمة الافتراضية 'عقار غير مسمى'
      propertyName:
          (firestoreMap['property_name'] as String?) ?? 'عقار غير مسمى',

      // إذا كان address فارغاً، سيستخدم القيمة الافتراضية 'عنوان غير محدد'
      address: (firestoreMap['address'] as String?) ?? 'عنوان غير محدد',

      // نستخدم (as num?)?.toInt() ?? 0 للتعامل الآمن مع الأرقام والقيمة الافتراضية 0
      totalUnits: (firestoreMap['total_units'] as num?)?.toInt() ?? 0,
    );
  }
}
