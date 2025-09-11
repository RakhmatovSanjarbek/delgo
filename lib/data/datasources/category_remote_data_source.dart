import 'package:delgo/core/constants/constants.dart';
import 'package:delgo/core/network/api_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CategoryRemoteDataSource {
  final ApiClient apiClient;
  CategoryRemoteDataSource(this.apiClient);

  Future<String?> getSavedToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(Constants.token);
  }

  Future<List<dynamic>> getCategories() async {
    final token = await getSavedToken();

    if (token == null) {
      throw Exception("Token mavjud emas. Iltimos login qiling.");
    }

    final client = ApiClient(token: token);
    final response = await client.get("/api/mobile-client/category");

    if (response["data"] is List) {
      return response["data"];
    } else {
      throw Exception("Kategoriya ma'lumotlari noto‘g‘ri formatda keldi: ${response["data"]}");
    }
  }
}
