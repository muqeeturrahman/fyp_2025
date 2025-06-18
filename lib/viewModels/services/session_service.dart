import 'package:Fate/viewModels/controller/user_prefrences/user_prefrences_view_model.dart';

class SessionService {
  static Future<String> getSessionCode() async {
    UserPreferences userPreferences = UserPreferences();
    var code = await userPreferences.getSessionCode();
    return code;
  }

  static Future<bool> setSessionCode(String code) async {
    UserPreferences userPreferences = UserPreferences();
    bool result = await userPreferences.setSessionCode(code);
    return result;
  }
}
