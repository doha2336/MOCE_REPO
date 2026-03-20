import 'package:cloud_firestore/cloud_firestore.dart';

class Unit {
  final String unitId; // يستخدم كمفتاح/ID للمستند (مثال: P1-1-A1)
  final String propertyName; // مفتاح ربط بالعقار
  final int floorNumber;
  final String unitType;
  final double rentAmount;
  final bool isRented;
  final String rentStatusThisMonth; // "Paid" أو "Unpaid"
  final String? tenantId; // مفتاح ربط بالمستأجر، قد يكون فارغاً (null)
  final DateTime contractEndDate;

  Unit({
    required this.unitId,
    required this.propertyName,
    required this.floorNumber,
    required this.unitType,
    required this.rentAmount,
    required this.isRented,
    required this.rentStatusThisMonth,
    this.tenantId,
    required this.contractEndDate,
  });

  Map<String, dynamic> toFirestore() {
    return {
      'unit_id': unitId,
      'property_name': propertyName,
      'floor_number': floorNumber,
      'unit_type': unitType,
      'rent_amount': rentAmount,
      'is_rented': isRented,
      'rent_status_this_month': rentStatusThisMonth,
      'tenant_id': tenantId,
      // يجب تحويل DateTime إلى Timestamp عند الإرسال لـ Firestore
      'contract_end_date': Timestamp.fromDate(contractEndDate),
    };
  }
}
