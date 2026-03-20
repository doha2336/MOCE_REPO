import 'package:cloud_firestore/cloud_firestore.dart';

class Tenant {
  final String tenantId; // يستخدم كمفتاح/ID للمستند (مثال: T-1001)
  final String name;
  final int age;
  final String profession;
  final String phoneNumber;
  final String nationalId;
  final DateTime lastPaidMonth;

  Tenant({
    required this.tenantId,
    required this.name,
    required this.age,
    required this.profession,
    required this.phoneNumber,
    required this.nationalId,
    required this.lastPaidMonth,
  });

  Map<String, dynamic> toFirestore() {
    return {
      'tenant_id': tenantId,
      'name': name,
      'age': age,
      'profession': profession,
      'phone_number': phoneNumber,
      'national_id': nationalId,
      'last_paid_month': Timestamp.fromDate(lastPaidMonth),
    };
  }
}
