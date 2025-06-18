String? validateReasonField(String? value) {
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
