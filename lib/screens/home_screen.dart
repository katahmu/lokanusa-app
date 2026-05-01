import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'create_culture_screen.dart';

class HomeScreen extends StatefulWidget {
  final String token;

  HomeScreen({required this.token});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List cultures = [];

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  void fetchData() async {
    final data = await ApiService.getCultures(widget.token);
    setState(() {
      cultures = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("LokaNusa"),
        centerTitle: true,
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),

      body: cultures.isEmpty
          ? Center(child: Text("Belum ada data"))
          : ListView.builder(
              itemCount: cultures.length,
              itemBuilder: (context, index) {
                final item = cultures[index];

                return Card(
                  elevation: 0,
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.all(16),

                    leading: CircleAvatar(
                      backgroundColor: Colors.brown,
                      child: Icon(Icons.palette, color: Colors.white),
                    ),

                    title: Text(
                      item['title'] ?? '',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),

                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 4),
                        Text("${item['category']} • ${item['location']}"),

                        SizedBox(height: 6),

                        Text(
                          item['status'],
                          style: TextStyle(
                            color: item['status'] == 'APPROVED'
                                ? Colors.green
                                : Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CreateCultureScreen(token: widget.token),
            ),
          );

          if (result == true) {
            fetchData(); // sekarang ini valid
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
