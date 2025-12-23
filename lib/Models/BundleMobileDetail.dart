import 'package:intl/intl.dart';

/// Complete bundle detail model for mobile app (matches API response)
class BundleMobileDetail {
  final String id;
  final String titleAr;
  final String titleEn;
  final String? descriptionAr;
  final String? descriptionEn;
  final String? thumbnailUrl;
  final String? promoVideoUrl;
  final double price;
  final double? originalPrice;
  final bool isFree;
  final bool isFeatured;
  final double rating;
  final int reviewsCount;
  final int studentsCount;
  final int favoriteCount;
  bool isFavorited;
  final bool isSubscribed;
  final String? subscriptionEndDate;
  final List<BundleTeacherMobile> teachers;
  final List<BundleChapterMobile> chapters;
  final int totalVideos;
  final int totalDurationMinutes;
  final int totalPdfs;
  final int totalExams;
  final String subjectId;
  final String subjectNameAr;
  final String subjectNameEn;
  final String stageId;
  final String stageNameAr;
  final String stageNameEn;
  final int status;
  final String? lastUpdateDate;

  BundleMobileDetail({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    this.descriptionAr,
    this.descriptionEn,
    this.thumbnailUrl,
    this.promoVideoUrl,
    required this.price,
    this.originalPrice,
    required this.isFree,
    required this.isFeatured,
    required this.rating,
    required this.reviewsCount,
    required this.studentsCount,
    required this.favoriteCount,
    required this.isFavorited,
    required this.isSubscribed,
    this.subscriptionEndDate,
    required this.teachers,
    required this.chapters,
    required this.totalVideos,
    required this.totalDurationMinutes,
    required this.totalPdfs,
    required this.totalExams,
    required this.subjectId,
    required this.subjectNameAr,
    required this.subjectNameEn,
    required this.stageId,
    required this.stageNameAr,
    required this.stageNameEn,
    required this.status,
    this.lastUpdateDate,
  });

  /// Get title based on locale
  String getTitle(String locale) {
    if (locale == 'ar') {
      return titleAr.isNotEmpty ? titleAr : titleEn;
    }
    return titleEn.isNotEmpty ? titleEn : titleAr;
  }

  /// Get description based on locale
  String getDescription(String locale) {
    if (locale == 'ar') {
      return descriptionAr ?? descriptionEn ?? '';
    }
    return descriptionEn ?? descriptionAr ?? '';
  }

  /// Get subject name based on locale
  String getSubjectName(String locale) {
    if (locale == 'ar') {
      return subjectNameAr.isNotEmpty ? subjectNameAr : subjectNameEn;
    }
    return subjectNameEn.isNotEmpty ? subjectNameEn : subjectNameAr;
  }

  /// Get stage name based on locale
  String getStageName(String locale) {
    if (locale == 'ar') {
      return stageNameAr.isNotEmpty ? stageNameAr : stageNameEn;
    }
    return stageNameEn.isNotEmpty ? stageNameEn : stageNameAr;
  }

  /// Get formatted price
  String get formattedPrice {
    final formatter = NumberFormat('#,###');
    return '${formatter.format(price)} IQD';
  }

  /// Get formatted original price (for showing discount)
  String? get formattedOriginalPrice {
    if (originalPrice == null) return null;
    final formatter = NumberFormat('#,###');
    return '${formatter.format(originalPrice!)} IQD';
  }

  /// Get discount percentage if applicable
  int? get discountPercent {
    if (originalPrice == null || originalPrice! <= price) return null;
    return ((originalPrice! - price) / originalPrice! * 100).round();
  }

  /// Get formatted duration
  String get formattedDuration {
    final hours = totalDurationMinutes ~/ 60;
    final minutes = totalDurationMinutes % 60;
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }
    return '${minutes}m';
  }

  /// Get primary teacher (first in the list)
  BundleTeacherMobile? get primaryTeacher {
    if (teachers.isEmpty) return null;
    return teachers.first;
  }

  /// Check if content is accessible (free or subscribed)
  bool get hasAccess => isFree || isSubscribed;

  factory BundleMobileDetail.fromJson(Map<String, dynamic> json) {
    return BundleMobileDetail(
      id: json['id']?.toString() ?? '',
      titleAr: json['titleAr'] ?? json['title_ar'] ?? '',
      titleEn: json['titleEn'] ?? json['title_en'] ?? '',
      descriptionAr: json['descriptionAr'] ?? json['description_ar'],
      descriptionEn: json['descriptionEn'] ?? json['description_en'],
      thumbnailUrl: json['thumbnailUrl'] ?? json['thumbnail_url'],
      promoVideoUrl: json['promoVideoUrl'] ?? json['promo_video_url'],
      price: (json['price'] ?? 0).toDouble(),
      originalPrice: json['originalPrice']?.toDouble() ?? json['original_price']?.toDouble(),
      isFree: json['isFree'] ?? json['is_free'] ?? false,
      isFeatured: json['isFeatured'] ?? json['is_featured'] ?? false,
      rating: (json['rating'] ?? 0).toDouble(),
      reviewsCount: json['reviewsCount'] ?? json['reviews_count'] ?? 0,
      studentsCount: json['studentsCount'] ?? json['students_count'] ?? 0,
      favoriteCount: json['favoriteCount'] ?? json['favorite_count'] ?? 0,
      isFavorited: json['isFavorited'] ?? json['is_favorited'] ?? false,
      isSubscribed: json['isSubscribed'] ?? json['is_subscribed'] ?? false,
      subscriptionEndDate: json['subscriptionEndDate'] ?? json['subscription_end_date'],
      teachers: (json['teachers'] as List<dynamic>?)
              ?.map((t) => BundleTeacherMobile.fromJson(t))
              .toList() ??
          [],
      chapters: (json['chapters'] as List<dynamic>?)
              ?.map((c) => BundleChapterMobile.fromJson(c))
              .toList() ??
          [],
      totalVideos: json['totalVideos'] ?? json['total_videos'] ?? 0,
      totalDurationMinutes: json['totalDurationMinutes'] ?? json['total_duration_minutes'] ?? 0,
      totalPdfs: json['totalPdfs'] ?? json['total_pdfs'] ?? 0,
      totalExams: json['totalExams'] ?? json['total_exams'] ?? 0,
      subjectId: json['subjectId']?.toString() ?? json['subject_id']?.toString() ?? '',
      subjectNameAr: json['subjectNameAr'] ?? json['subject_name_ar'] ?? '',
      subjectNameEn: json['subjectNameEn'] ?? json['subject_name_en'] ?? '',
      stageId: json['stageId']?.toString() ?? json['stage_id']?.toString() ?? '',
      stageNameAr: json['stageNameAr'] ?? json['stage_name_ar'] ?? '',
      stageNameEn: json['stageNameEn'] ?? json['stage_name_en'] ?? '',
      status: json['status'] ?? 1,
      lastUpdateDate: json['lastUpdateDate'] ?? json['last_update_date'],
    );
  }
}

/// Teacher info in bundle detail
class BundleTeacherMobile {
  final String id;
  final String fullName;
  final String? imageUrl;
  final String? specialization;
  final double rating;
  final bool isPrimary;

  BundleTeacherMobile({
    required this.id,
    required this.fullName,
    this.imageUrl,
    this.specialization,
    required this.rating,
    required this.isPrimary,
  });

  factory BundleTeacherMobile.fromJson(Map<String, dynamic> json) {
    return BundleTeacherMobile(
      id: json['teacherId']?.toString() ?? json['id']?.toString() ?? '',
      fullName: json['fullName'] ?? json['full_name'] ?? '',
      imageUrl: json['imageUrl'] ?? json['image_url'],
      specialization: json['subjectName'] ?? json['specialization'],
      rating: (json['rating'] ?? 0).toDouble(),
      isPrimary: json['isPrimary'] ?? json['is_primary'] ?? false,
    );
  }
}

/// Chapter info in bundle detail
class BundleChapterMobile {
  final String id;
  final String nameAr;
  final String nameEn;
  final String? description;
  final int sortOrder;
  final int videosCount;
  final int pdfsCount;
  final int examsCount;
  final String? teacherId;
  final String? teacherName;
  final List<BundleVideoMobile> videos;
  final List<BundlePdfMobile> pdfs;
  final List<BundleExamMobile> exams;

  BundleChapterMobile({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    this.description,
    required this.sortOrder,
    required this.videosCount,
    required this.pdfsCount,
    required this.examsCount,
    this.teacherId,
    this.teacherName,
    required this.videos,
    required this.pdfs,
    required this.exams,
  });

  String getName(String locale) {
    if (locale == 'ar') {
      return nameAr.isNotEmpty ? nameAr : nameEn;
    }
    return nameEn.isNotEmpty ? nameEn : nameAr;
  }

  factory BundleChapterMobile.fromJson(Map<String, dynamic> json) {
    return BundleChapterMobile(
      id: json['id']?.toString() ?? '',
      nameAr: json['nameAr'] ?? json['name_ar'] ?? '',
      nameEn: json['nameEn'] ?? json['name_en'] ?? '',
      description: json['description'],
      sortOrder: json['sortOrder'] ?? json['sort_order'] ?? 0,
      videosCount: json['videoCount'] ?? json['videos_count'] ?? 0,
      pdfsCount: json['pdfCount'] ?? json['pdfs_count'] ?? 0,
      examsCount: json['examCount'] ?? json['exams_count'] ?? 0,
      teacherId: json['teacherId']?.toString() ?? json['teacher_id']?.toString(),
      teacherName: json['teacherName'] ?? json['teacher_name'],
      videos: (json['videos'] as List<dynamic>?)
              ?.map((v) => BundleVideoMobile.fromJson(v))
              .toList() ??
          [],
      pdfs: (json['pdfs'] as List<dynamic>?)
              ?.map((p) => BundlePdfMobile.fromJson(p))
              .toList() ??
          [],
      exams: (json['exams'] as List<dynamic>?)
              ?.map((e) => BundleExamMobile.fromJson(e))
              .toList() ??
          [],
    );
  }
}

/// Video info in bundle detail
class BundleVideoMobile {
  final String id;
  final String title;
  final String? description;
  final String videoUrl;
  final String? thumbnailUrl;
  final int durationSeconds;
  final int sortOrder;
  final bool isFree;
  final int viewCount;
  final int likeCount;
  final String? chapterId;
  final String? chapterName;
  final String? teacherId;
  final String? teacherName;

  BundleVideoMobile({
    required this.id,
    required this.title,
    this.description,
    required this.videoUrl,
    this.thumbnailUrl,
    required this.durationSeconds,
    required this.sortOrder,
    required this.isFree,
    required this.viewCount,
    required this.likeCount,
    this.chapterId,
    this.chapterName,
    this.teacherId,
    this.teacherName,
  });

  /// Get formatted duration
  String get formattedDuration {
    final minutes = durationSeconds ~/ 60;
    final seconds = durationSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  /// Check if video is locked (not free and no URL provided)
  bool get isLocked => !isFree && videoUrl.isEmpty;

  factory BundleVideoMobile.fromJson(Map<String, dynamic> json) {
    return BundleVideoMobile(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'],
      videoUrl: json['videoUrl'] ?? json['video_url'] ?? '',
      thumbnailUrl: json['thumbnailUrl'] ?? json['thumbnail_url'],
      durationSeconds: json['durationSeconds'] ?? json['duration_seconds'] ?? 0,
      sortOrder: json['sortOrder'] ?? json['sort_order'] ?? 0,
      isFree: json['isFree'] ?? json['is_free'] ?? false,
      viewCount: json['viewCount'] ?? json['view_count'] ?? 0,
      likeCount: json['likeCount'] ?? json['like_count'] ?? 0,
      chapterId: json['chapterId']?.toString() ?? json['chapter_id']?.toString(),
      chapterName: json['chapterName'] ?? json['chapter_name'],
      teacherId: json['teacherId']?.toString() ?? json['teacher_id']?.toString(),
      teacherName: json['teacherName'] ?? json['teacher_name'],
    );
  }
}

/// PDF info in bundle detail
class BundlePdfMobile {
  final String id;
  final String title;
  final String? description;
  final String fileUrl;
  final String? fileType;
  final int? fileSize;
  final int sortOrder;
  final bool isFree;
  final String? chapterId;
  final String? chapterName;
  final String? teacherId;
  final String? teacherName;

  BundlePdfMobile({
    required this.id,
    required this.title,
    this.description,
    required this.fileUrl,
    this.fileType,
    this.fileSize,
    required this.sortOrder,
    required this.isFree,
    this.chapterId,
    this.chapterName,
    this.teacherId,
    this.teacherName,
  });

  /// Check if PDF is locked
  bool get isLocked => !isFree && fileUrl.isEmpty;

  /// Get formatted file size
  String get formattedFileSize {
    if (fileSize == null) return '';
    if (fileSize! < 1024) return '$fileSize B';
    if (fileSize! < 1024 * 1024) return '${(fileSize! / 1024).toStringAsFixed(1)} KB';
    return '${(fileSize! / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  factory BundlePdfMobile.fromJson(Map<String, dynamic> json) {
    return BundlePdfMobile(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'],
      fileUrl: json['fileUrl'] ?? json['file_url'] ?? '',
      fileType: json['fileType'] ?? json['file_type'],
      fileSize: json['fileSize'] ?? json['file_size'],
      sortOrder: json['sortOrder'] ?? json['sort_order'] ?? 0,
      isFree: json['isFree'] ?? json['is_free'] ?? false,
      chapterId: json['chapterId']?.toString() ?? json['chapter_id']?.toString(),
      chapterName: json['chapterName'] ?? json['chapter_name'],
      teacherId: json['teacherId']?.toString() ?? json['teacher_id']?.toString(),
      teacherName: json['teacherName'] ?? json['teacher_name'],
    );
  }
}

/// Exam info in bundle detail
class BundleExamMobile {
  final String id;
  final String titleAr;
  final String titleEn;
  final String? description;
  final int durationMinutes;
  final int questionsCount;
  final bool isFree;

  BundleExamMobile({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    this.description,
    required this.durationMinutes,
    required this.questionsCount,
    required this.isFree,
  });

  String getTitle(String locale) {
    if (locale == 'ar') {
      return titleAr.isNotEmpty ? titleAr : titleEn;
    }
    return titleEn.isNotEmpty ? titleEn : titleAr;
  }

  factory BundleExamMobile.fromJson(Map<String, dynamic> json) {
    return BundleExamMobile(
      id: json['id']?.toString() ?? '',
      titleAr: json['titleAr'] ?? json['title_ar'] ?? '',
      titleEn: json['titleEn'] ?? json['title_en'] ?? '',
      description: json['description'],
      durationMinutes: json['durationMinutes'] ?? json['duration_minutes'] ?? 0,
      questionsCount: json['questionsCount'] ?? json['questions_count'] ?? 0,
      isFree: json['isFree'] ?? json['is_free'] ?? false,
    );
  }
}
