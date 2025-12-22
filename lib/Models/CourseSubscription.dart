import 'package:wahaj/Models/Information.dart';

class CourseSubscription {
  final String id;
  final String subscriptionPackageID;
  final String subscriptionPackageNameEN;
  final String subscriptionPackageNameAR;
  final String status;
  final String startDate;
  final String endDate;
  final List<Information> courses;

  // Alias for bundles to maintain compatibility
  List<Information> get bundles => courses;

  CourseSubscription({
    required this.id,
    required this.subscriptionPackageNameEN,
    required this.subscriptionPackageNameAR,
    required this.subscriptionPackageID,
    required this.status,
    required this.startDate,
    required this.endDate,
    required this.courses,
  });

  factory CourseSubscription.fromJson(Map<String, dynamic> json) {
    // Check if it's the new C# backend format (has bundle_id directly)
    final isNewFormat = json.containsKey('bundle_id') && !json.containsKey('courses');

    if (isNewFormat) {
      // New backend format: bundle_id is directly in the subscription
      final bundleId = json['bundle_id']?.toString() ?? '';
      final bundleName = json['bundle_name']?.toString() ?? '';

      return CourseSubscription(
        id: json['id']?.toString() ?? '',
        subscriptionPackageID: bundleId, // Use bundle_id as package ID
        subscriptionPackageNameAR: bundleName,
        subscriptionPackageNameEN: bundleName,
        startDate: json['start_date']?.toString() ?? '',
        endDate: json['end_date']?.toString() ?? '',
        status: (json['is_active'] == true) ? '1' : '0',
        // Create a single-item courses list with the bundle
        courses: bundleId.isNotEmpty
            ? [Information(id: bundleId, title: bundleName)]
            : [],
      );
    }

    // Old format (snake_case with courses array)
    return CourseSubscription(
        id: json['id'].toString(),
        subscriptionPackageID: json['subscription_package_id'].toString(),
        subscriptionPackageNameAR: json['subscription_package_name_ar'] ?? '',
        subscriptionPackageNameEN: json['subscription_package_name_en'] ?? '',
        startDate: json['start_date'] ?? '',
        endDate: json['end_date'] ?? '',
        status: json['status'].toString(),
        courses: json['courses'] != null
            ? (json['courses'] as List<dynamic>).map((element) => Information(id: element['id'].toString(), title: element['title'])).toList()
            : []
    );
  }
}

List<CourseSubscription> getCourseSubscriptionList(dynamic json) {
  if (json == null) return [];
  return (json as List<dynamic>).map((e) => CourseSubscription.fromJson(e)).toList();
}
