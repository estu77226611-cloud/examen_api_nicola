import 'package:flutter/material.dart';
import '../models/random_user.dart';
import '../services/api_random_user.dart';

class RandomUserScreen extends StatefulWidget {
  const RandomUserScreen({super.key});

  @override
  State<RandomUserScreen> createState() => _RandomUserScreenState();
}

class _RandomUserScreenState extends State<RandomUserScreen> {
  final ApiRandomUser apiRandomUser = ApiRandomUser();

  late Future<List<RandomUser>> users;

  @override
  void initState() {
    super.initState();
    users = apiRandomUser.getUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F1F8),
      appBar: AppBar(
        title: const Text('Lista Random User'),
        backgroundColor: Colors.green,
      ),
      body: FutureBuilder<List<RandomUser>>(
        future: users,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Error al cargar usuarios'));
          }

          final usersList = snapshot.data ?? [];

          return ListView.builder(
            itemCount: usersList.length,
            itemBuilder: (context, index) {
              final user = usersList[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(user.image),
                  ),
                  title: Text(user.name),
                  subtitle: Text(
                    '${user.email}\n${user.city}, ${user.country}',
                  ),
                  isThreeLine: true,
                  trailing: Text(user.gender),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
