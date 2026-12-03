import 'package:dart_data_class_generatorr/models/user.dart';
import 'package:dart_data_class_generatorr/pages/user_details_page.dart';
import 'package:dart_data_class_generatorr/repositories/fetch_users.dart';
import 'package:flutter/material.dart';

class UsersListPage extends StatefulWidget {
  const UsersListPage({super.key});

  @override
  State<UsersListPage> createState() => _UsersListPageState();
}

class _UsersListPageState extends State<UsersListPage> {
  List<User> users = [];
  bool _isLoading = false;
  String errorMessage = '';

  @override
  initState() {
    super.initState();
    _fetchUsers();
  }

  void _fetchUsers() async {
    try {
      setState(() {
        _isLoading = true;
      });

      users = await fetchUsers();
      errorMessage = '';
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage.isEmpty
          ? ListUsers(users: users)
          : Center(child: Text(errorMessage)),
    );
  }

  Widget builderror() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Text(
              errorMessage,
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () {
                fetchUsers();
              },
              child: Text("Retry"),
            ),
          ],
        ),
      ),
    );
  }
}

class ListUsers extends StatelessWidget {
  const ListUsers({required this.users, super.key});

  final List<User> users;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (_, index) {
        final user = users[index];

        return ListTile(
          leading: CircleAvatar(child: Text(user.name?[0] ?? "")),
          title: Text(user.name ?? ""),

          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => UserDetailsPage(user: user)),
          ),
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return Divider();
      },
      itemCount: users.length,
    );
  }
}
