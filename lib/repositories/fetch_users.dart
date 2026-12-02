import 'package:dio/dio.dart';

import '../models/user.dart';

Future<List<User>> fetchUsers() async {
  try {
    final response = await Dio().get(
      "https://jsonplaceholder.typicode.com/users",
    );

    final List userList = response.data;

    final users = [for (final user in userList) User.fromJson(user)];

    print(users[0]);
    return users;
  } catch (e) {
    rethrow;
  }
}
