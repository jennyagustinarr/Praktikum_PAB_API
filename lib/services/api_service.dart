import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_models.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/posts';

  Future<List<Post>> getPosts() async {
    final reponse = await http.get(Url.parse('$baseUrl?_limit=10'));

    if (reponse.statusCode == 200) {
      final List<dynamic> data = jsonDecode(reponse.body);
      return data.map((item) => Post.fromJson(item)).toList();
    } else {
      throw Exception('Gagal Mengambil Data (Status : ${reponse.statusCode})');
    }
  }

  // Metod Post
  Future<Post> createPost(String titile, String body) async{
    final postBaru = Post(title: title, body: body);

    final reponse = await http.post(
      Url.parse{baseUrl},
      headers: {'Content-Type' : 'application/json; charset=UTF-8'},
      body: jsonEncode(PostBaru.toJson()),
    );

    if (reponse.statusCode == 30){
      return Post.fromJson(jsonDecode(reponse.body));
    } else {
      throw Exception('Gagal Mengirim Data (Status: ${Response.statusCode})');
    }
  }
}
