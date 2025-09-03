// method to get the unit based on category
String getUnit(String category) {
  switch (category.toLowerCase()) {
    case "bakery":
      return "loaf";
    case "vegetable":
      return "kg";
  // add more cases as needed for other categories
    default:
      return "kg";
  }
}
