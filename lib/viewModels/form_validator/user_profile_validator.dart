import 'package:Fate/viewModels/controller/create_profile/create_user_profile_controller.dart';

String? validateFirstNameField(String? value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else {
    return null;
  }
}

String? validateLastNameField(String? value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else {
    return null;
  }
}

String? validateAgeField(
    String? value, CreateUserProfileController controller) {
  if (value == "") {
    Future.delayed(Duration.zero, () {
      controller.padActive.value = true;
    });
    return "* Required";
  } else if (int.parse(value!.toString()) > 100) {
    Future.delayed(Duration.zero, () {
      controller.padActive.value = true;
    });
    return "Two digits only";
  } else {
    Future.delayed(Duration.zero, () {
      controller.padActive.value = false;
    });
    return null;
  }
}

String? validateGenderField(String? value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else {
    return null;
  }
}

String? validateEditAgeField(String? value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else {
    return null;
  }
}

String? validateLocationField(String? value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else {
    return null;
  }
}
