import 'package:flutter/material.dart';
import 'package:memes/provider/meme_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.grey.shade300,
      appBar: AppBar(
        toolbarHeight: 60,
        shadowColor: Colors.grey,
        shape: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20),bottomRight: Radius.circular(30))
        ),
        backgroundColor: Colors.lightBlueAccent.shade200,
        title: Row(
          children: [
            Icon(Icons.sentiment_very_satisfied, size: 50, color: Colors.white),
            Align(alignment:Alignment.center,child: Text('MEMOO', style: TextStyle(color: Colors.white)),),
          ],
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Consumer<MemeProvider>(
            builder: (context, provider, child) {
              if (provider.isloading) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.blueAccent,),
                );
              }
              return SingleChildScrollView(
                child: Column(
                  children: [
                    if (provider.getapi != null)
                      Card(
                        elevation: 8,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            height: 350,
                            width: 350,
                            provider.getapi.url.toString(),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    if (provider.getapi == null)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Text(
                          "Please Refresh Memes",
                          style: TextStyle(fontSize: 22, color: Colors.white),
                        ),
                      ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.refresh,size: 20,),
                      label: const Text(
                        'Refresh',
                        style: TextStyle(fontSize: 18),
                      ),
                      onPressed: provider.setApi,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightBlueAccent.shade200,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
