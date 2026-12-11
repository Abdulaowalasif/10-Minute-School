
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
      id: json['id'] as String,
      category: json['category'] as String,
      titleEn: json['title_en'] as String,
      titleBn: json['title_bn'] as String,
      bodyEn: json['body_en'] as String,
      bodyBn: json['body_bn'] as String,
      publishedAt: json['published_at'] as String,
      isRead: json['is_read'] as bool,
    );
  }
}
