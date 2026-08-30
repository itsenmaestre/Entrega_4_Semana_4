import 'package:flutter/material.dart';
import 'package:flutter_application_3/models/user.dart';
import 'package:flutter_application_3/ui/user/detail.dart';
import 'package:flutter_application_3/ui/user/add.dart';

class UserList extends StatefulWidget {
  const UserList({super.key});

  @override
  State<UserList> createState() => _UserListState();
}

class _UserListState extends State<UserList> {
  void _deleteUser(int index) {
    setState(() {
      listUser.removeAt(index);
    });
  }

  void _editUser(User user) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => UserAddScreen(user: user)),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Usuarios'),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const UserAddScreen()),
            ).then((_) => setState(() {})),
            tooltip: 'Agregar usuario',
            icon: const Icon(Icons.person_add_alt_1),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: listUser.length,
        itemBuilder: (BuildContext context, int index) {
          final user = listUser[index];

          return ExpansionTile(
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
              child: Text('${user.id}'),
            ),
            title: Text(user.name),
            subtitle: Text(user.username),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () => _editUser(user),
                  tooltip: 'Editar usuario',
                  icon: const Icon(Icons.edit),
                ),
                IconButton(
                  onPressed: () => _deleteUser(index),
                  tooltip: 'Eliminar usuario',
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            children: [UserDetailCard(user: user)],
          );
        },
      ),
    );
  }
}
