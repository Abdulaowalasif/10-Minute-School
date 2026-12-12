import 'dart:convert';
import 'package:projects/core/networks/dio_networks.dart';

import '../models/notice_model.dart';

class NoticeRemoteDataSource {
  Future<List<NoticeModel>> getNotices() async {
    final response = await DioNetworks.get('notices');

    dynamic rawData = response.data;
    if (rawData is String) {
      rawData = jsonDecode(rawData);
    }

    List<dynamic> noticesList = [];
    if (rawData is List) {
      noticesList = rawData;
    } else if (rawData is Map<String, dynamic>) {
      if (rawData['notices'] is List) {
        noticesList = rawData['notices'];
      } else if (rawData['data'] is List) {
        noticesList = rawData['data'];
      }
    }

    return noticesList.map((json) {
      return NoticeModel.fromJson(
        json as Map<String, dynamic>,
      );
    }).toList();
  }

  Future<void> markNoticeAsRead(String id) async {
    await DioNetworks.post('/notices/$id/read');
  }

  Future<int> markAllNoticesAsRead() async {
    final response = await DioNetworks.post('/notices/read-all');

    return (response.data['updated'] as num).toInt();
  }

}
