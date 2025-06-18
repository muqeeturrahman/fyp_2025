String? validateCategoryField(dynamic value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else {
    return null;
  }
}

String? validateRatingField(dynamic value) {
  if (value == null || value.isEmpty) {
    return "* Required";
  } else {
    return null;
  }
}
