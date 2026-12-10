

import 'package:flutter/material.dart';

class FoodModel {
  final String name;
  final String image;
  final String category;
  final String description;
  final List<String> ingredients;
  final double price;
  final Color colorBox;

  FoodModel({
    required this.name,
    required this.image,
    required this.category,
    required this.description,
    required this.ingredients,
    required this.price,
    required this.colorBox,
  });

  static List<FoodModel> getFoods() {
    return [

      // ================= BURGERS =================

      FoodModel(
        name: 'Cheese Burger',
        image: 'assets/images/cheese_burger.jpg',
        category: 'Burgers',
        description: 'Juicy beef burger with melted cheese.',
        ingredients: ['Beef', 'Cheese', 'Tomato'],
        price: 5.99,
        colorBox: Colors.orange,
      ),

      FoodModel(
        name: 'Chicken Burger',
        image: 'assets/images/chiken_burger.jpg',
        category: 'Burgers',
        description: 'Crispy chicken burger with fresh vegetables.',
        ingredients: ['Chicken', 'Lettuce', 'Sauce'],
        price: 6.99,
        colorBox: Colors.green,
      ),

      FoodModel(
        name: 'Classic Burger',
        image: 'assets/images/classic_burger.jpg',
        category: 'Burgers',
        description: 'Classic beef burger.',
        ingredients: ['Beef', 'Tomato', 'Onion'],
        price: 4.99,
        colorBox: Colors.red,
      ),

      // ================= PIZZA =================

      FoodModel(
        name: 'Pepperoni Pizza',
        image: 'assets/images/pepperoni.jpg',
        category: 'Pizza',
        description: 'Italian pizza with pepperoni and mozzarella.',
        ingredients: ['Pepperoni', 'Cheese', 'Tomato sauce'],
        price: 10.99,
        colorBox: Colors.orange,
      ),

      FoodModel(
        name: 'Margherita Pizza',
        image: 'assets/images/margherita.jpg',
        category: 'Pizza',
        description: 'Classic Italian Margherita pizza.',
        ingredients: ['Mozzarella', 'Tomato', 'Basil'],
        price: 9.99,
        colorBox: Colors.red,
      ),

      FoodModel(
        name: 'Four Cheese Pizza',
        image: 'assets/images/pizzas.jpg',
        category: 'Pizza',
        description: 'Delicious pizza with four kinds of cheese.',
        ingredients: ['Mozzarella', 'Cheddar', 'Parmesan', 'Blue cheese'],
        price: 12.99,
        colorBox: Colors.amber,
      ),

      // ================= BAKERY =================

      FoodModel(
        name: 'Croissant',
        image: 'assets/images/cruassan.jpg',
        category: 'Bakery',
        description: 'Fresh buttery French croissant.',
        ingredients: ['Butter', 'Flour'],
        price: 2.99,
        colorBox: Colors.orange,
      ),

      FoodModel(
        name: 'Cinnamon Roll',
        image: 'assets/images/bulochka.jpg',
        category: 'Bakery',
        description: 'Soft cinnamon pastry with icing.',
        ingredients: ['Cinnamon', 'Dough', 'Icing'],
        price: 3.49,
        colorBox: Colors.brown,
      ),

      FoodModel(
        name: 'Maffin',
        image: 'assets/images/maffin.jpg',
        category: 'Bakery',
        description: 'Homemade apple pie.',
        ingredients: ['Apple', 'Flour', 'Cinnamon'],
        price: 3.99,
        colorBox: Colors.amber,
      ),

      // ================= DESSERTS =================

      FoodModel(
        name: 'Cheesecake',
        image: 'assets/images/cheesecake.jpg',
        category: 'Desserts',
        description: 'Creamy classic cheesecake.',
        ingredients: ['Cream cheese', 'Vanilla', 'Biscuit'],
        price: 4.99,
        colorBox: Colors.pink,
      ),

      FoodModel(
        name: 'Tiramisu',
        image: 'assets/images/desserts.jpg',
        category: 'Desserts',
        description: 'Italian coffee-flavoured dessert.',
        ingredients: ['Coffee', 'Cream', 'Cocoa'],
        price: 5.49,
        colorBox: Colors.brown,
      ),

      FoodModel(
        name: 'Chocolate Cake',
        image: 'assets/images/chokolate.jpg',
        category: 'Desserts',
        description: 'Rich chocolate cake.',
        ingredients: ['Chocolate', 'Cream', 'Cocoa'],
        price: 4.49,
        colorBox: Colors.brown,
      ),

      // ================= COFFEE =================

      FoodModel(
        name: 'Cappuccino',
        image: 'assets/images/cappucino.jpg',
        category: 'Coffee',
        description: 'Espresso with steamed milk foam.',
        ingredients: ['Coffee', 'Milk'],
        price: 3.49,
        colorBox: Colors.brown,
      ),

      FoodModel(
        name: 'Latte',
        image: 'assets/images/latte.jpg',
        category: 'Coffee',
        description: 'Smooth espresso with milk.',
        ingredients: ['Espresso', 'Milk'],
        price: 3.99,
        colorBox: Colors.brown,
      ),

      FoodModel(
        name: 'Americano',
        image: 'assets/images/coffee.jpg',
        category: 'Coffee',
        description: 'Classic black coffee.',
        ingredients: ['Coffee', 'Water'],
        price: 2.99,
        colorBox: Colors.brown,
      ),

      // ================= DRINKS =================

      FoodModel(
        name: 'Lemonade',
        image: 'assets/images/lemonade.jpg',
        category: 'Drinks',
        description: 'Refreshing homemade lemonade.',
        ingredients: ['Lemon', 'Water', 'Mint'],
        price: 2.99,
        colorBox: Colors.yellow,
      ),

      FoodModel(
        name: 'Milkshake',
        image: 'assets/images/milkshake.jpg',
        category: 'Drinks',
        description: 'Creamy milkshake.',
        ingredients: ['Milk', 'Ice cream'],
        price: 3.99,
        colorBox: Colors.pink,
      ),

      FoodModel(
        name: 'Orange Juice',
        image: 'assets/images/orange_juice.jpg',
        category: 'Drinks',
        description: 'Freshly squeezed orange juice.',
        ingredients: ['Orange'],
        price: 3.49,
        colorBox: Colors.orange,
      ),

      // ================= FAST FOOD =================

      FoodModel(
        name: 'French Fries',
        image: 'assets/images/French Fries.jpg',
        category: 'Fast Food',
        description: 'Golden crispy French fries.',
        ingredients: ['Potato', 'Salt'],
        price: 2.99,
        colorBox: Colors.amber,
      ),

      FoodModel(
        name: 'Chicken Nuggets',
        image: 'assets/images/Chicken Nuggets.jpg',
        category: 'Fast Food',
        description: 'Crispy chicken nuggets.',
        ingredients: ['Chicken', 'Breadcrumbs'],
        price: 4.99,
        colorBox: Colors.orange,
      ),

      FoodModel(
        name: 'Onion Rings',
        image: 'assets/images/Onion Rings.jpg',
        category: 'Fast Food',
        description: 'Crispy golden onion rings.',
        ingredients: ['Onion', 'Breadcrumbs'],
        price: 3.49,
        colorBox: Colors.amber,
      ),

      FoodModel(
        name: 'Cheese Sticks',
        image: 'assets/images/Cheese Sticks.jpg',
        category: 'Fast Food',
        description: 'Crispy mozzarella cheese sticks.',
        ingredients: ['Cheese', 'Breadcrumbs'],
        price: 4.49,
        colorBox: Colors.orange,
      ),

      // ================= SALADS =================

      FoodModel(
        name: 'Caesar Salad',
        image: 'assets/images/caesar_salad.jpg',
        category: 'Salads',
        description: 'Fresh Caesar salad with chicken.',
        ingredients: ['Chicken', 'Lettuce', 'Parmesan'],
        price: 6.99,
        colorBox: Colors.green,
      ),

      FoodModel(
        name: 'Greek Salad',
        image: 'assets/images/greek_salad.jpg',
        category: 'Salads',
        description: 'Fresh Greek salad with feta cheese.',
        ingredients: ['Tomato', 'Cucumber', 'Feta'],
        price: 5.99,
        colorBox: Colors.green,
      ),

      FoodModel(
        name: 'Vegetable Salad',
        image: 'assets/images/vegetable_salad.jpg',
        category: 'Salads',
        description: 'Healthy fresh vegetable salad.',
        ingredients: ['Lettuce', 'Tomato', 'Cucumber'],
        price: 4.99,
        colorBox: Colors.green,
      ),

      FoodModel(
        name: 'Avocado Salad',
        image: 'assets/images/avocado_salad.jpg',
        category: 'Salads',
        description: 'Fresh avocado salad with vegetables.',
        ingredients: ['Avocado', 'Tomato', 'Lettuce'],
        price: 7.49,
        colorBox: Colors.green,
      ),
    ];
  }
}
