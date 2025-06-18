import 'package:Fate/utils/utils.dart';

String? validateTitleField(String? value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else {
    return null;
  }
}

String? validateDateField(String? value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else {
    return null;
  }
}

String? validateTimeField(String? value) {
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

String? validateUrlField(String? value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else if (!Utils.validateUrl(value)) {
    return "Invalid URL";
  } else {
    return null;
  }
}


String? validateDescriptionField(String? value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else {
    return null;
  }
}

