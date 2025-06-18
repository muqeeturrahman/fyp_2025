String? validateBusinessNameField(String? value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else if (value.length < 5) {
    return "Please enter atleast 5 characters";
  } else {
    return null;
  }
}

String? validateBusinessCategoryField(dynamic value) {
  if (value == null || value.isEmpty) {
    return "* Required";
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

String? validateLocationField(String? value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else {
    return null;
  }
}

String? validateOpenTimeField(String? value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else {
    return null;
  }
}

String? validateCloseTimeField(String? value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else {
    return null;
  }
}
