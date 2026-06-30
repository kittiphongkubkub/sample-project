import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const JokeListScreen(),
    );
  }
}

class JokeListScreen extends StatefulWidget {
  const JokeListScreen({super.key});

  @override
  State<JokeListScreen> createState() => _JokeListScreenState();
}

class _JokeListScreenState extends State<JokeListScreen> {
  // 1. เปลี่ยนจากตัวแปรเดี่ยว ให้เป็น List เพื่อเก็บข้อมูลหลายๆ ตัว
  List _jokesList = []; 
  bool _isLoading = false;
  String _errorMessage = "";

  Future<void> fetchJokes() async {
    setState(() {
      _isLoading = true;
      _errorMessage = ""; 
    });

    // เปลี่ยน URL เป็น IP สำหรับ Emulator ของคุณ
    final url = Uri.parse('http://10.0.2.2:5000/api/Products'); 

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        // แปลงข้อมูล JSON ที่ได้มา (ซึ่งเป็น List ของ Object)
        final List data = jsonDecode(response.body);
        
        // 2. อัปเดต State โดยเอาข้อมูลทั้ง List ไปเก็บไว้ใน _jokesList
        setState(() {
          _jokesList = data;
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = "เกิดข้อผิดพลาด: ${response.statusCode}";
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = "ไม่สามารถเชื่อมต่อเครื่องคอมพิวเตอร์ (Localhost) ได้";
        _isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchJokes(); // ให้ดึงข้อมูลทันทีที่เปิดหน้านี้ขึ้นมา
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data List จาก Localhost'),
        backgroundColor: Colors.blueAccent,
      ),
      // 3. ส่วนแสดงผลบนหน้าจอ (UI)
      body: _isLoading
          ? const Center(child: CircularProgressIndicator()) // แสดงตอนกำลังโหลด
          : _errorMessage.isNotEmpty
              ? Center(child: Text(_errorMessage, style: const TextStyle(color: Colors.red))) // แสดงตอน Error
              : _jokesList.isEmpty
                  ? const Center(child: Text('ไม่มีข้อมูลในระบบ')) // แสดงตอน List ว่างเปล่า
                  : ListView.builder( // วนลูปแสดงผล List ข้อมูลทั้งหมด
                      itemCount: _jokesList.length,
                      itemBuilder: (context, index) {
                        // ดึงข้อมูลแถวปัจจุบัน (index) ออกมาเก็บไว้ในตัวแปร item
                        final item = _jokesList[index];

                        return Card(
                          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          elevation: 2,
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ProductDetailScreen(product: item),
                                ),
                              );
                            },
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: Colors.blueAccent,
                                child: Text('${index + 1}', style: const TextStyle(color: Colors.white)),
                              ),
                              title: Text(
                                item['name'] ?? 'ไม่มีข้อความ',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 6.0),
                                child: Text(
                                  item['description'] ?? '',
                                  style: TextStyle(color: Colors.grey[700], fontStyle: FontStyle.italic),
                                ),
                              ),
                              trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                            ),
                          ),
                        );
                      },
                    ),
      floatingActionButton: FloatingActionButton(
        onPressed: fetchJokes, // กดเพื่อ Refresh ข้อมูลใหม่
        child: const Icon(Icons.refresh),
      ),
    );
  }
}

class ProductDetailScreen extends StatelessWidget {
  final Map product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product['name'] ?? 'รายละเอียด'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product['name'] ?? '',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 12),
            _buildDetailRow('รายละเอียด', product['description'] ?? 'ไม่มีรายละเอียด'),
            const SizedBox(height: 12),
            _buildDetailRow('ราคา', '${product['price'] ?? '-'} บาท'),
            const SizedBox(height: 12),
            _buildDetailRow('จำนวนในสต็อก', '${product['stock'] ?? '-'}'),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }
}