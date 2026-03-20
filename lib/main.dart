import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'dart:developer';
//import 'package:testapp/firebase_options.dart';
import '../models/property.dart';
import '../models/unit.dart';
import '../models/tenant.dart';
import 'screens/properties_screen.dart';

final FirebaseFirestore _firestore = FirebaseFirestore.instance;

// دالة لتعبئة قاعدة البيانات ببيانات تجريبية
Future<void> createInitialData() async {
  try {
    // 1. إنشاء بيانات مستأجر تجريبي
    final tenant1 = Tenant(
      tenantId: 'T-001',
      name: 'عبد الرحمن خالد',
      age: 35,
      profession: 'مهندس مدني',
      phoneNumber: '0551234567',
      nationalId: '12345678901234',
      lastPaidMonth: DateTime(2025, 10, 1),
    );

    // 2. إنشاء بيانات عقار تجريبي
    final property1 = Property(
      propertyName: 'عقار آل عثمان 1',
      address: 'حي الواحة، الرياض',
      totalUnits: 22,
    );

    // 3. إنشاء بيانات وحدة تجريبية (مربوطة بالمستأجر)
    final unit1 = Unit(
      unitId: 'P1-1-A1',
      propertyName: property1.propertyName,
      floorNumber: 1,
      unitType: 'Apartment',
      rentAmount: 1200.0,
      isRented: true,
      rentStatusThisMonth: 'Unpaid',
      tenantId: tenant1.tenantId,
      contractEndDate: DateTime(2026, 6, 30),
    );

    // ----------------------------------------------------
    // التنفيذ الفعلي لإرسال البيانات إلى Firestore
    // ----------------------------------------------------

    // إنشاء المستأجر في مجموعة Tenants
    await _firestore
        .collection('Tenants')
        .doc(tenant1.tenantId)
        .set(tenant1.toFirestore());

    // إنشاء العقار في مجموعة Properties
    await _firestore
        .collection('Properties')
        .doc(property1.propertyName)
        .set(property1.toFirestore());

    // إنشاء الوحدة في مجموعة Units
    await _firestore
        .collection('Units')
        .doc(unit1.unitId)
        .set(unit1.toFirestore());

    // تم استبدال print() بـ log()
    log('تم إنشاء البيانات الأولية بنجاح! تحقق من Firebase Console.',
        name: 'Firestore Init');
  } catch (e) {
    // تسجيل الأخطاء باستخدام log()
    log('حدث خطأ في إنشاء البيانات الأولية لـ Firestore: $e',
        name: 'Firestore Error', error: e);
  }
}

// -------------------------------------------------------------------
// تصحيح دالة main() لتهيئة Firebase واستدعاء دالة البيانات
// -------------------------------------------------------------------
void main() async {
  // يجب أن تكون الدالة async لاستخدام await
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      // 🛑🛑🛑 المفتاحان الحَرِجَان اللذان يجب التأكد منهما 🛑🛑🛑
      apiKey: "ضع مفتاح apiKey لتطبيق الويب هنا",
      appId: "ضع appId لتطبيق الويب هنا",

      // ℹ️ هذه القيم الثابتة من إعدادات مشروعك
      messagingSenderId: "40661773796",
      projectId: "realestatemanager-4d988",
      storageBucket: "realestatemanager-4d988.firebasestorage.app",
    ),
  );

  // استدعاء دالة إنشاء البيانات التجريبية
  //await createInitialData();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
// ... (بقية كلاس MyApp تبقى كما هي)
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Real Estate Manager',
      theme: ThemeData(
        // 🎨 نستخدم تدرج لوني يعتمد على اللون البني (Brown) أو الكاكي (Khaki)
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.brown, // اللون الأساسي هو البني الدافئ
          primary: Colors.brown.shade700, // لون أساسي أغمق قليلاً
          secondary: Colors.amber.shade300, // لون ثانوي فاتح (كريمي/بيج)
          surface: const Color(0xFFFBF5E9), // لون خلفية فاتح جداً (بيج/كريمي)
        ),
        useMaterial3: true,
        // يمكننا أيضاً تعديل لون الخلفية الأساسي (Scaffold)
        scaffoldBackgroundColor: const Color(0xFFFBF5E9),
      ),
      // ... باقي الكود يبقى كما هو
      home: const PropertiesScreen(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
