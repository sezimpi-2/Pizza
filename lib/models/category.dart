
class CategoryModel {
  final String name;
  final String vector;
  bool isSelected;

  CategoryModel({
    required this.name,
    required this.vector,
    this.isSelected = false,
  });

  static List<CategoryModel> getCategories() {
    return [
      CategoryModel(
        name: 'Burgers',
        vector: 'assets/images/burgers.jpg',
        isSelected: true,
      ),
      CategoryModel(
        name: 'Pizza',
        vector: 'assets/images/pizzas.jpg',
      ),
      CategoryModel(
        name: 'Bakery',
        vector: 'assets/images/bakery.jpg',
      ),
      CategoryModel(
        name: 'Desserts',
        vector: 'assets/images/desserts.jpg',
      ),
      CategoryModel(
        name: 'Coffee',
        vector: 'assets/images/coffee.jpg',
      ),
      CategoryModel(
        name: 'Drinks',
        vector: 'assets/images/drinks.jpg',
      ),
      CategoryModel(
        name: 'Fast Food',
        vector: 'assets/images/fast_food.jpg',
      ),
      CategoryModel(
        name: 'Salads',
        vector: 'assets/images/salads.jpg',
      ),
    ];
  }
}
