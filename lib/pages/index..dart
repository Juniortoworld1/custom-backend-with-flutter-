import 'package:flutter/material.dart';
import 'package:project_01_with_own_backend/model/connection.dart';

class index extends StatefulWidget {
  const index({super.key});

  @override
  State<index> createState() => _indexState();
}

class _indexState extends State<index> {
  final Connection _connection = Connection();

  // FIXED: Changed from Map to List<dynamic> to match your JSON structure
  late Future<List<dynamic>> _backendData;

  @override
  void initState() {
    super.initState();
    // Make sure your connection.dart file's fetchdata return type 
    // is also updated to Future<List<dynamic>> and returns jsonDecode(response.body)
    _backendData = _connection.fetchdata();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Backend Jokes"),
        leading: const Icon(Icons.sentiment_very_satisfied), // Swapped to a joke-themed icon!
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Center(child: Text("First backend")),
          )
        ],
      ),

      // FIXED: FutureBuilder now expects a List<dynamic>
      body: FutureBuilder<List<dynamic>>(
        future: _backendData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            // This prints the exact error (e.g., Connection refused, FormatException) to your VS Code/Studio terminal
            debugPrint("Backend Fetch Error: ${snapshot.error}");

            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  "Error: ${snapshot.error}", // Displays the actual error on the screen temporarily
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          }

          if (snapshot.hasData) {
            final jokesList = snapshot.data!;

            // Displays your 10 jokes in a beautiful, scrollable vertical list
            return ListView.builder(
              padding: const EdgeInsets.all(12.0),
              itemCount: jokesList.length,
              itemBuilder: (context, index) {
                final joke = jokesList[index];

                return Card(
                  color: Colors.black,
                  margin: const EdgeInsets.symmetric(vertical: 8.0),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Tag/Category of the joke
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade100,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            joke['jokes'] ?? 'General Joke',
                            style: TextStyle(
                              color: Colors.blue.shade800,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // The Joke Content itself
                        Text(
                          joke['content'] ?? '',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          return const Center(child: Text("No jokes found"));
        },
      ),
    );
  }
}