
class CustomErrorException implements Exception {
  final dynamic error;

  CustomErrorException(this.error);

  @override
  String toString() {
    print("error $error");
    if (error == null || error.response == null) {
      return 'حدثت مشكله يرجى المحاولة في وقت لاحق';
    }
    return error.response.data['message'] ?? 'حدثت مشكله يرجى المحاولة في وقت لاحق';
  }
}
