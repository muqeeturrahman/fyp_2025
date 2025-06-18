String? validateTitleField(String? value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else {
    return null;
  }
}

String? validateActivityTypeField(dynamic value) {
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

String? validatePricingField(String? value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else {
    return null;
  }
}
