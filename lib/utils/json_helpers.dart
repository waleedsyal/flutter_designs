Map<String, dynamic> asJsonMap(dynamic json) => json is Map ? Map<String, dynamic>.from(json) : <String, dynamic>{};

List<Map<String, dynamic>> asJsonList(dynamic json) =>
    json is List ? json.whereType<Map>().map(Map<String, dynamic>.from).toList() : const [];
