import 'package:flutter/material.dart';
import 'models/user.dart';
import 'services/user_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final UserService service = UserService();
  late Future<List<User>> usersFuture;

  @override
  void initState() {
    super.initState();
    usersFuture = service.getUsers();
  }

  void recargarUsuarios() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Recargando información...'),
        duration: Duration(seconds: 1),
      ),
    );

    setState(() {
      usersFuture = service.reloadUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Control de errores'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: recargarUsuarios,
            child: const Text('Recargar información'),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: FutureBuilder<List<User>>(
              future: usersFuture,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(
                    child: Text(
                      'Ocurrió un error al recargar los datos',
                      style: TextStyle(color: Colors.red),
                    ),
                  );
                }

                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                final users = snapshot.data!;
                return ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: const Icon(Icons.person),
                      title: Text(users[index].name),
                      subtitle: Text(users[index].email),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
