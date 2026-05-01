import 'package:flutter/material.dart';
import '../services/api_service.dart';

class CreateCultureScreen extends StatefulWidget {
  final String token;

  CreateCultureScreen({required this.token});

  @override
  _CreateCultureScreenState createState() => _CreateCultureScreenState();
}

class _CreateCultureScreenState extends State<CreateCultureScreen> {
  final title = TextEditingController();
  final desc = TextEditingController();
  final category = TextEditingController();
  final location = TextEditingController();

  String message = "";

  void submit() async {
  final success = await ApiService.createCulture(
    widget.token,
    title.text,
    desc.text,
    category.text,
    location.text,
  );

  if (success) {
    Navigator.pop(context, true); // kirim sinyal ke home
  } else {
    setState(() {
      message = "Gagal upload ";
    });
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tambah Culture")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: title,
              decoration: InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: desc,
              decoration: InputDecoration(labelText: "Description"),
            ),
            TextField(
              controller: category,
              decoration: InputDecoration(labelText: "Category"),
            ),
            TextField(
              controller: location,
              decoration: InputDecoration(labelText: "Location"),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: submit, child: Text("Submit")),
            SizedBox(height: 10),
            Text(message),
          ],
        ),
      ),
    );
  }
}
