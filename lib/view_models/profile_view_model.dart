import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/user.dart';

class ProfileViewModel extends ChangeNotifier {
  // Private state
  User _user = User(name: "Loading..", imageUrl: null);
  bool _isLoading = false;

  // Getter - helps view to read the data
  User get user => _user;
  bool get isLoading => _isLoading;

  // HTTP call - fetch data from server
  Future<void> fetchUserFromServer() async {
    _isLoading = true;
    notifyListeners();

    try {
      // We use public API for testing with user ID 1
      final response = await http.get(Uri.parse("https://jsonplaceholder.typicode.com/users/1"));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _user = User(
          name: data['name'],
          imageUrl: "https://upload.wikimedia.org/wikipedia/sr/thumb/3/3c/%D0%A4%D0%B8%D1%84%D0%B8_%D0%B8_%D1%86%D0%B2%D0%B5%D1%82%D0%BD%D0%BE_%D0%B4%D1%80%D1%83%D1%88%D1%82%D0%B2%D0%BE.jpg/960px-%D0%A4%D0%B8%D1%84%D0%B8_%D0%B8_%D1%86%D0%B2%D0%B5%D1%82%D0%BD%D0%BE_%D0%B4%D1%80%D1%83%D1%88%D1%82%D0%B2%D0%BE.jpg");
      } else {
        throw Exception("Server Error: ${response.statusCode}");
      }
    } catch (e) {
      print("QA Log: Error fetching data $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Logic with validation
  void updateUrl(String newUrl) {
    if (newUrl.isEmpty) {
      throw Exception("EMPTY_URL");
    }

    _user.imageUrl = newUrl;
    
    // This is the KEY - it notifies all the users that something has changed
    notifyListeners();
  }
}