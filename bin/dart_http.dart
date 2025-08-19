import 'package:http/http.dart' as http;
import 'dart:convert';

void main(List<String> arguments) async {
  var user = await GetUserById(1);
 }

Future<User?> GetUserById(int userId) async {
  var url = Uri.parse("https://jsonplaceholder.typicode.com/users/$userId");
 var response = await http.get(url, headers: {"Content-Type": "application/json"});


 if (response.statusCode == 200){
  String jsonString = response.body;
  Map<String, dynamic> jsonMap = jsonDecode(jsonString);
  User user = User.fromJson(jsonMap);
  return user;
 }
 return null;
}

class User {
  final int id;
  final String name;
  final String email;
 
  User({
    required this.id,
    required this.name,
    required this.email,
  });
 
  // JSON → User
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["id"],
      name: json["name"],
      email: json["email"],
    );
  }
 
  // User → JSON
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
    };
  }
}
