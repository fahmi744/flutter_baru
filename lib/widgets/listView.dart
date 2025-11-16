import 'package:flutter/material.dart';
import 'package:match6/models/travel_model.dart';
import 'package:match6/screens/detail_page.dart';

Widget listview() {
  Travel data = Travel();
  return ListView.builder(
    itemCount: data.travelData.length,
    itemBuilder: (context, index) {
      final item = data.travelData[index];
      return Card(
        margin: EdgeInsets.symmetric(horizontal: 5, vertical: 15),
        child: ListTile(
          leading: Image.network(
            item['image'] ?? 'Tidak ada gambar',
            width: 100,
            fit: BoxFit.cover,
          ),
          title: Text(item['title'] ?? 'Tidak ada judul'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailPage(item: item),
              ),
            );
          },
        ),
      );
    },
  );
}