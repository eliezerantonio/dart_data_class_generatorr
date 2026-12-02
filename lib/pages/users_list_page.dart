import 'package:flutter/material.dart';

class UsersListPage extends StatefulWidget {
  const UsersListPage({super.key});

  @override
  State<UsersListPage> createState() => _UsersListPageState();
}

class _UsersListPageState extends State<UsersListPage> {
  bool _isLoading = false;
  String errorMessage = '';

  void _fetchUsers() async {
    try {
      setState(() {
        _isLoading = true;
      });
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
    return Scaffold();
  }
}
