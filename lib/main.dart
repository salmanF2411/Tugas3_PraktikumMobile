import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorBMI());
}

class CalculatorBMI extends StatelessWidget {
  const CalculatorBMI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator BMI',
      home: BMIScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

//kerangka widget
class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

//state - logika sama data
class _BMIScreenState extends State<BMIScreen> {
  final _berat = TextEditingController();
  final _tinggi = TextEditingController();

  double? _hasil;
  String? _kategori;
  String _gender = 'Laki-laki';

  void _hitungBMI() {
    final double weight = double.tryParse(_berat.text) ?? 0;
    final double height = double.tryParse(_tinggi.text) ?? 0;

    setState(() {
      if (weight > 0 && height > 0) {
        final double heightInM = height / 100;
        final bmi = weight / (heightInM * heightInM);

        _hasil = bmi;

        // kategori laki laki
        if (_gender == 'Laki-laki') {
          if (bmi < 18.5) {
            _kategori = "Kurus";
          } else if (bmi < 25) {
            _kategori = "Ideal";
          } else if (bmi < 30) {
            _kategori = "Gemuk";
          } else {
            _kategori = "Obesitas";
          }
        } else {
          // perempuan
          if (bmi < 15.5) {
            _kategori = "Kurus";
          } else if (bmi < 22) {
            _kategori = "Ideal";
          } else if (bmi < 25) {
            _kategori = "Gemuk";
          } else {
            _kategori = "Obesitas";
          }
        }
      } else {
        _hasil = null;
        _kategori = "Masukkan Data Yang Valid";
      }
    });
  }

  void _reset() {
    setState(() {
      _berat.clear();
      _tinggi.clear();
      _hasil = null;
      _kategori = null;
      _gender = 'Laki-laki';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'KALKULATOR BMI SALMAN',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.black,
      ),
      body: Container(
        color: Colors.white,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Jenis Kelamin: "),
                DropdownButton<String>(
                  value: _gender,
                  items: [
                    DropdownMenuItem(
                      value: 'Laki-laki',
                      child: Text(
                        'Laki-laki',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'Perempuan',
                      child: Text(
                        'Perempuan',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _gender = value!;
                    });
                  },
                ),
              ],
            ),
            TextField(
              controller: _berat,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Berat Badan (kg)',
                icon: Icon(Icons.monitor_weight),
              ),
            ),
            TextField(
              controller: _tinggi,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Tinggi Badan (cm)',
                icon: Icon(Icons.accessibility_new),
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _hitungBMI,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                  ),
                  child: Text(
                    'Hitung BMI',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _reset,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                  ),
                  child: Text('Reset', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              'Hasil',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 193, 175, 175),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(2, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    _hasil?.toStringAsFixed(1) ?? '--',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    _kategori ?? 'Masukkan Data',
                    style: TextStyle(fontSize: 18, color: Colors.black),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
