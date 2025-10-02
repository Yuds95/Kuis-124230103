import 'package:flutter/material.dart';
import 'book.dart';

class DetailPage extends StatelessWidget {
  final Book book;
  const DetailPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(book.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            book.imageUrls.isNotEmpty
                ? Image.network(book.imageUrls[0], height: 180, fit: BoxFit.cover)
                : Container(height: 180, color: Colors.lightBlueAccent),
            const SizedBox(height: 16),
            Text(book.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(book.author, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text('Harga: ${book.price}'),
            const SizedBox(height: 12),
            Text(book.description),
            const SizedBox(height: 12),
             const SizedBox(height: 20),
            ElevatedButton(
              onPressed:() {(book.officialUrl); },
              child: const Text("Cek Situs Resmi"),
            ),
      
            if (book.imageUrls.length > 1)
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: book.imageUrls.length,
                  itemBuilder: (context, idx) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Image.network(book.imageUrls[idx], width: 100, fit: BoxFit.cover),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
