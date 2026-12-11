import 'package:projects/core/networks/dio_networks.dart';

import '../models/notice_model.dart';

class NoticeRemoteDataSource {
  Future<List<NoticeModel>> getNotices() async {
    final response = await DioNetworks.get('notices');

    final List<dynamic> notices = response.data['notices'];

    return notices.map((json) {
      return NoticeModel.fromJson(
        json as Map<String, dynamic>,
      );
    }).toList();
  }
}
