import '../../domain/entities/notice.dart';

class NoticeModel extends Notice {
  const NoticeModel({
    required super.id,
    required super.category,
    required super.titleEn,
    required super.titleBn,
    required super.bodyEn,
    required super.bodyBn,
    required super.publishedAt,
    required super.isRead,
  });

  factory NoticeModel.fromJson(Map<String, dynamic> json) {
    return NoticeModel(
      id: json['id']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      titleEn: json['title_en']?.toString() ?? json['titleEn']?.toString() ?? '',
      titleBn: json['title_bn']?.toString() ?? json['titleBn']?.toString() ?? '',
      bodyEn: json['body_en']?.toString() ?? json['bodyEn']?.toString() ?? '',
      bodyBn: json['body_bn']?.toString() ?? json['bodyBn']?.toString() ?? '',
      publishedAt: json['published_at']?.toString() ?? json['publishedAt']?.toString() ?? '',
      isRead: json['is_read'] == true || json['isRead'] == true || json['is_read'] == 1,
    );
  }
}
