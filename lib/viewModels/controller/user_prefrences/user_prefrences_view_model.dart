import 'package:Fate/models/remember_me/remember_me_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  
  
  Future<bool> saveUserId(userID) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.setString('FateUserID', userID.toString());
    return true;
  }


  Future<String> getUserId() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    String? userID = sp.getString('FateUserID');
    return userID.toString();
  }

  Future<bool> saveUserToken(token) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.setString('FateToken', token.toString());
    return true;
  }

  Future<String> getUserToken() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    String? token = sp.getString('FateToken');
    return token.toString();
  }

  Future<bool> removeUserToken() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.remove('FateToken');
    return true;
  }

  Future<bool> removeAll() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.clear();
    return true;
  }

  Future<bool> remeberMe(String email, String password, bool isRemember) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.setString("FateEmail", email);
    sp.setString("FatePassword", password);
    sp.setBool("FateIsRemember", isRemember);
    return true;
  }

  Future<bool> clearRemeberMe() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.remove("FateEmail");
    sp.remove("FatePassword");
    sp.remove("FateIsRemember");
    return true;
  }

  Future<RememberMeModel> getRemberMe() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    String? email = sp.getString("FateEmail");
    String? password = sp.getString("FatePassword");
    bool? remember = sp.getBool("FateIsRemember");
    RememberMeModel rememberData =
        RememberMeModel(email: email, password: password, remeber: remember);
    return rememberData;
  }

  Future<String> getSessionCode() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    String? sessionCode = sp.getString("FateSessionCode");
    return sessionCode.toString();
  }

  Future<bool> setSessionCode(String code) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.setString("FateSessionCode", code);
    return true;
  }
}
