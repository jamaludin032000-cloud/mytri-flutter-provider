import 'package:flutter/material.dart';

class PackageProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _packages = [
    {
      'name': 'Happy 10GB',
      'price': 25000,
    },
    {
      'name': 'Happy 25GB',
      'price': 50000,
    },
    {
      'name': 'Happy 40GB',
      'price': 75000,
    },
  ];

  List<Map<String, dynamic>> get packages => _packages;
}