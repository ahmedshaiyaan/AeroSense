import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String baseUrl = "http://10.117.141.57:8000";

  static Future<Map<String, dynamic>?> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");

    if (token == null) return null;

    final response = await http.get(
      Uri.parse("$baseUrl/me"),
      headers: {
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    return null;
  }

static Future<String?> predictCOPD({
  required Map<String, dynamic> data,
}) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString("token");

  if (token == null) return null;

  final response = await http.post(
    Uri.parse("$baseUrl/predict"),
    headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    },
    body: jsonEncode(data),
  );

  if (response.statusCode == 200) {
    final decoded = jsonDecode(response.body);
    return decoded["prediction"];
  } else {
    print(response.body);
    return null;
  }
}

static Future<List<dynamic>> getHistory() async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString("token");

  if (token == null) return [];

  final response = await http.get(
    Uri.parse("$baseUrl/history"),
    headers: {
      "Authorization": "Bearer $token",
    },
  );

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    print("History error: ${response.body}");
    return [];
  }
}

static Future<Map<String, dynamic>?> getLatestPrediction() async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString("token");

  if (token == null) return null;

  final response = await http.get(
    Uri.parse("$baseUrl/history/latest"),
    headers: {
      "Authorization": "Bearer $token",
      "Content-Type": "application/json",
    },
  );

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  }

  return null;
}

static Future<List<dynamic>> getHealthTips() async {
  final response = await http.get(
    Uri.parse("$baseUrl/health-tips"),
    headers: {
      "Content-Type": "application/json",
    },
  );

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    print("Health tips error: ${response.body}");
    return [];
  }
}

static Future<bool> deleteReport(int id) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString("token");

  if (token == null) return false;

  final response = await http.delete(
    Uri.parse("$baseUrl/history/$id"),
    headers: {
      "Authorization": "Bearer $token",
    },
  );

  return response.statusCode == 200;
}

static Future<bool> markBreathingComplete(String name) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString("token");

  final response = await http.post(
    Uri.parse("$baseUrl/breathing/complete?exercise_name=$name"),
    headers: {
      "Authorization": "Bearer $token",
    },
  );

  return response.statusCode == 200;
}

static Future<int> getBreathingProgress() async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString("token");

  final response = await http.get(
    Uri.parse("$baseUrl/breathing/progress"),
    headers: {
      "Authorization": "Bearer $token",
    },
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return data["completed_today"];
  }

  return 0;
}

static Future<List<dynamic>> getRisks() async {
  final response =
      await http.get(Uri.parse("$baseUrl/risks"));

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  }
  return [];
}

static Future<List<int>> getSavedRisks() async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString("token");

  final response = await http.get(
    Uri.parse("$baseUrl/risks/saved"),
    headers: {"Authorization": "Bearer $token"},
  );

  if (response.statusCode == 200) {
    return List<int>.from(jsonDecode(response.body));
  }
  return [];
}

static Future<void> saveRisk(int id) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString("token");

  await http.post(
    Uri.parse("$baseUrl/risks/save/$id"),
    headers: {"Authorization": "Bearer $token"},
  );
}

static Future<void> unsaveRisk(int id) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString("token");

  await http.delete(
    Uri.parse("$baseUrl/risks/save/$id"),
    headers: {"Authorization": "Bearer $token"},
  );
}

static Future<void> updateProfile({required String fullName}) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString("token");

  await http.put(
    Uri.parse("http://10.117.141.57:8000/me/update-profile"),
    headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    },
    body: jsonEncode({
      "full_name": fullName,
    }),
  );
}

static Future<void> uploadProfileImage(File imageFile) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString("token");

  var request = http.MultipartRequest(
    "PUT",
    Uri.parse("http://10.117.141.57:8000/me/upload-profile-image"),
  );

  request.headers["Authorization"] = "Bearer $token";

  request.files.add(
    await http.MultipartFile.fromPath("file", imageFile.path),
  );

  await request.send();
}



}

