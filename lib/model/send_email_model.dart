class EmailResponse {
  final int responseCode;
  final String responseState;
  final String responseText;
  final dynamic data; // can be null or any type

  EmailResponse({
    required this.responseCode,
    required this.responseState,
    required this.responseText,
    this.data,
  });

  factory EmailResponse.fromJson(Map<String, dynamic> json) {
    return EmailResponse(
      responseCode: json['responseCode'] ?? 0,
      responseState: json['responseState'] ?? '',
      responseText: json['responseText'] ?? '',
      data: json['data'], // might be null
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'responseCode': responseCode,
      'responseState': responseState,
      'responseText': responseText,
      'data': data,
    };
  }
}
