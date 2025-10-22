
class ErrorModel {
  final String errorMessage;

  ErrorModel({required this.errorMessage});

  factory ErrorModel.fromJson(Map jsonData) {
    final extensions = jsonData['Extensions'];

    if (extensions is Map && extensions.isNotEmpty) {
      // ناخد أول قيمة داخل الماب
      final firstValue = extensions.values.first;
      return ErrorModel(errorMessage: firstValue.toString());
    }

    return ErrorModel(errorMessage: "حدث خطأ غير متوقع");
  }
}
