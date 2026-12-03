import 'package:dart_data_class_generatorr/models/user.dart';
import 'package:flutter/material.dart';

class UserDetailsPage extends StatelessWidget {
  const UserDetailsPage({required this.user, super.key});

  final User user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ListTile(
          leading: CircleAvatar(child: Text(user.id.toString())),
          title: Text(user.username ?? ""),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Name: ${user.name}"),
              Text("E-mail: ${user.email}"),
              Text("Phone: ${user.phone}"),
            ],
          ),
          Container(
            color: Colors.brown[50],
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: ShowAddress(address: user.address!),
          ),

          Container(
            color: Colors.amber[50],
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: ShowCompany(company: user.company!),
          ),
        ],
      ),
    );
  }
}

class ShowAddress extends StatelessWidget {
  const ShowAddress({super.key, required this.address});

  final Address address;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Address", style: Theme.of(context).textTheme.headlineMedium),

        Text("Street: ${address.street}"),
        Text("Suite: ${address.suite}"),
        Text("Street: ${address.city}"),
        Text("Zipcode: ${address.zipcode}"),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("latitude: ${address.geo?.lat}"),
            Text("longitude: ${address.geo?.lng}"),
          ],
        ),
      ],
    );
  }
}

class ShowCompany extends StatelessWidget {
  const ShowCompany({super.key, required this.company});
  final Company company;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text("Company", style: Theme.of(context).textTheme.headlineMedium),

        Text("name ${company.name}"),
        Text("Catch Prase: ${company.catchPhrase}"),
        Text("bse Prase: ${company.bs}"),
      ],
    );
  }
}
