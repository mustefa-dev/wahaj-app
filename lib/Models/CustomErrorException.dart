class CustomErrorException implements Exception {
  final dynamic error;

  CustomErrorException(this.error);

  @override
  String toString() {
    try {
      if (error == null) {
        return 'An error occurred. Please try again later.';
      }

      // Handle DioException with response
      if (error.response != null && error.response.data != null) {
        final data = error.response.data;

        // Handle {"errors": ["error1", "error2"]} format
        if (data is Map && data['errors'] != null) {
          final errors = data['errors'];
          if (errors is List && errors.isNotEmpty) {
            return errors.join('\n');
          }
        }

        // Handle {"message": "error"} format
        if (data is Map && data['message'] != null) {
          return data['message'].toString();
        }

        // Handle plain string response
        if (data is String) {
          return data;
        }

        // Handle {"error": "message"} format
        if (data is Map && data['error'] != null) {
          return data['error'].toString();
        }
      }

      // Handle error message property
      if (error.message != null) {
        return error.message.toString();
      }

      return error.toString();
    } catch (e) {
      return 'An error occurred. Please try again later.';
    }
  }
}
