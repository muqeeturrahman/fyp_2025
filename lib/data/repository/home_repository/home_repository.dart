import 'package:Fate/data/network/network_api_service.dart';
import 'package:Fate/models/home/user_list_model.dart';
import 'package:Fate/res/app_url/app_url.dart';

class HomeRepository {
  final _network = NetworkApiService();

  Future<UserListModel> getUserListApi() async {
    dynamic response = await _network.getApi(AppUrl.userList);
    return UserListModel.fromJson(response);
  }
}
