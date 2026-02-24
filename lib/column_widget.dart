import 'package:flutter/material.dart';

class ColumnWidget extends StatelessWidget {
  const ColumnWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Column'),
        centerTitle: true, 
        elevation: 0,
      ),
      body: Container(
        width: double.infinity, 
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, 
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildTextItem('Kolom 1', Colors.blue),
            const SizedBox(height: 10), 
            _buildTextItem('Kolom 2', Colors.red),
            const SizedBox(height: 10),
            _buildTextItem('Kolom 3', Colors.green),
            const SizedBox(height: 10),
            _buildTextItem('Kolom 4', Colors.orange),
          ],
        ),
      ),
    );
  }
  Widget _buildTextItem(String teks, Color warna) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: warna.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: warna),
      ),
      child: Text(
        teks,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: warna,
        ),
      ),
    );
  }
}