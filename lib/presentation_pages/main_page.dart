import 'package:flutter/material.dart';
import '../models/food_model.dart';
import '../models/category.dart';

const Color black = Color(0xFF101010);
const Color darkCard = Color(0xFF1C1C1C);
const Color gold = Color(0xFFD6B36A);
const Color ivory = Color(0xFFF5F1E8);
const Color muted = Color(0xFF999999);

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
final List<FoodModel> foods = FoodModel.getFoods();
final List<CategoryModel> categories = CategoryModel.getCategories();

final Map<String, int> cart = {};
final Set<String> favorites = {};

int currentTab = 0;
int selectedCategory = 0;
String searchText = '';

int get cartCount =>
cart.values.fold(0, (total, quantity) => total + quantity);

double get cartTotal {
double total = 0;
for (final food in foods) {
total += food.price * (cart[food.name] ?? 0);
}
return total;
}

List<FoodModel> get visibleFoods {
final category = categories[selectedCategory].name;

return foods.where((food) {
final matchesCategory = food.category == category;
final matchesSearch =
food.name.toLowerCase().contains(searchText.toLowerCase());

return matchesCategory && matchesSearch;
}).toList();
}

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: black,
body: SafeArea(
child: IndexedStack(
index: currentTab,
children: [
homeScreen(),
menuScreen(),
favoritesScreen(),
cartScreen(),
profileScreen(),
],
),
),
bottomNavigationBar: navigationBar(),
);
}

// ================= HOME =================

Widget homeScreen() {
final popular = foods.take(6).toList();

return SingleChildScrollView(
padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
header(),
const SizedBox(height: 28),
searchField(),
const SizedBox(height: 28),
heroBanner(),
const SizedBox(height: 30),
sectionHeader(
'Categories',
'Explore our menu',
onTap: () => setState(() => currentTab = 1),
),
const SizedBox(height: 16),
categoryList(),
const SizedBox(height: 30),
sectionHeader('Popular Dishes', 'Our guests love these'),
const SizedBox(height: 16),
SizedBox(
height: 260,
child: ListView.separated(
scrollDirection: Axis.horizontal,
itemCount: popular.length,
separatorBuilder: (_, _) => const SizedBox(width: 14),
itemBuilder: (context, index) =>
foodCard(popular[index], width: 185),
),
),
const SizedBox(height: 30),
sectionHeader('Our Philosophy', 'Quality in every detail'),
const SizedBox(height: 15),
philosophyCard(),
],
),
);
}

Widget header() {
return Row(
children: [
Container(
width: 48,
height: 48,
decoration: BoxDecoration(
border: Border.all(color: gold, width: 1.2),
borderRadius: BorderRadius.circular(15),
),
child: const Icon(Icons.restaurant, color: gold, size: 25),
),
const SizedBox(width: 12),
const Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
'PIZZA_SEZIM',
style: TextStyle(
color: ivory,
fontWeight: FontWeight.bold,
fontSize: 19,
letterSpacing: 2,
),
),
Text(
'MODERN LUXURY CAFE',
style: TextStyle(
color: gold,
fontSize: 9,
letterSpacing: 2,
),
),
],
),
),
IconButton(
onPressed: () => setState(() => currentTab = 3),
icon: const Icon(Icons.shopping_bag_outlined, color: ivory),
),
if (cartCount > 0)
Text(
'$cartCount',
style: const TextStyle(
color: gold,
fontWeight: FontWeight.bold,
),
),
],
);
}

Widget heroBanner() {
return Container(
height: 220,
width: double.infinity,
decoration: BoxDecoration(
color: darkCard,
borderRadius: BorderRadius.circular(24),
border: Border.all(color: gold.withValues(alpha: 0.4)),
),
child: Stack(
children: [
Positioned(
right: 0,
top: 0,
bottom: 0,
width: 165,
child: ClipRRect(
borderRadius: BorderRadius.circular(24),
child: Image.asset(
'assets/images/burgers.jpg',
fit: BoxFit.cover,
errorBuilder: (_, _, _) =>
const Icon(Icons.restaurant, color: gold, size: 70),
),
),
),
Container(
width: 225,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
borderRadius: BorderRadius.circular(24),
gradient: LinearGradient(
colors: [
darkCard,
darkCard.withValues(alpha: 0.95),
darkCard.withValues(alpha: 0.0),
],
),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
mainAxisAlignment: MainAxisAlignment.center,
children: [
const Text(
'EXCLUSIVE TASTE',
style: TextStyle(
color: gold,
fontSize: 10,
letterSpacing: 2,
),
),
const SizedBox(height: 12),
const Text(
'Taste the\nDifference.',
style: TextStyle(
color: ivory,
fontSize: 25,
height: 1.2,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 12),
ElevatedButton(
onPressed: () => setState(() => currentTab = 1),
style: ElevatedButton.styleFrom(
backgroundColor: gold,
foregroundColor: black,
padding: const EdgeInsets.symmetric(horizontal: 13),
),
child: const Text(
'EXPLORE MENU',
style: TextStyle(
fontSize: 10,
fontWeight: FontWeight.bold,
),
),
),
],
),
),
],
),
);
}

Widget searchField() {
return TextField(
onChanged: (value) => setState(() => searchText = value),
style: const TextStyle(color: ivory),
decoration: InputDecoration(
hintText: 'Search dishes...',
hintStyle: const TextStyle(color: muted),
prefixIcon: const Icon(Icons.search, color: gold),
filled: true,
fillColor: darkCard,
contentPadding: const EdgeInsets.all(17),
border: OutlineInputBorder(
borderRadius: BorderRadius.circular(16),
borderSide: BorderSide.none,
),
),
);
}

Widget categoryList() {
return SizedBox(
height: 115,
child: ListView.separated(
scrollDirection: Axis.horizontal,
itemCount: categories.length,
separatorBuilder: (_, _) => const SizedBox(width: 12),
itemBuilder: (context, index) {
final category = categories[index];
final selected = selectedCategory == index;

return GestureDetector(
onTap: () {
setState(() {
selectedCategory = index;
currentTab = 1;
});
},
child: Container(
width: 95,
padding: const EdgeInsets.all(8),
decoration: BoxDecoration(
color: selected ? gold : darkCard,
borderRadius: BorderRadius.circular(17),
border: Border.all(
color: selected ? gold : Colors.white10,
),
),
child: Column(
children: [
Expanded(
child: ClipRRect(
borderRadius: BorderRadius.circular(10),
child: Image.asset(
category.vector,
width: double.infinity,
fit: BoxFit.cover,
errorBuilder: (_, _, _) => const Icon(
Icons.restaurant,
color: gold,
size: 35,
),
),
),
),
const SizedBox(height: 7),
Text(
category.name,
maxLines: 1,
overflow: TextOverflow.ellipsis,
style: TextStyle(
color: selected ? black : ivory,
fontSize: 10,
fontWeight: FontWeight.bold,
),
),
],
),
),
);
},
),
);
}

Widget sectionHeader(
String title,
String subtitle, {
VoidCallback? onTap,
}) {
return Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
title,
style: const TextStyle(
color: ivory,
fontSize: 21,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 4),
Text(
subtitle,
style: const TextStyle(color: muted, fontSize: 12),
),
],
),
),
if (onTap != null)
TextButton(
onPressed: onTap,
child: const Text(
'VIEW ALL',
style: TextStyle(color: gold, fontSize: 10),
),
),
],
);
}

Widget philosophyCard() {
return Container(
width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: darkCard,
borderRadius: BorderRadius.circular(20),
border: Border.all(color: Colors.white10),
),
child: const Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Icon(Icons.workspace_premium, color: gold, size: 32),
SizedBox(height: 12),
Text(
'Made with passion.',
style: TextStyle(
color: ivory,
fontSize: 19,
fontWeight: FontWeight.bold,
),
),
SizedBox(height: 7),
Text(
'Fresh ingredients, beautiful presentation and unforgettable taste.',
style: TextStyle(color: muted, height: 1.5),
),
],
),
);
}

// ================= MENU =================

Widget menuScreen() {
final result = visibleFoods;

return Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
pageHeader('Our Menu', 'Discover something delicious'),
Padding(
padding: const EdgeInsets.symmetric(horizontal: 20),
child: searchField(),
),
const SizedBox(height: 18),
categoryList(),
const SizedBox(height: 15),
Padding(
padding: const EdgeInsets.symmetric(horizontal: 20),
child: Text(
categories[selectedCategory].name,
style: const TextStyle(
color: gold,
fontSize: 19,
fontWeight: FontWeight.bold,
),
),
),
const SizedBox(height: 12),
Expanded(
child: result.isEmpty
? const Center(
child: Text(
'No dishes found',
style: TextStyle(color: muted),
),
)
: GridView.builder(
padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
gridDelegate:
const SliverGridDelegateWithFixedCrossAxisCount(
crossAxisCount: 2,
childAspectRatio: 0.68,
crossAxisSpacing: 13,
mainAxisSpacing: 15,
),
itemCount: result.length,
itemBuilder: (context, index) =>
foodCard(result[index]),
),
),
],
);
}
// ================= FOOD CARD =================

Widget foodCard(FoodModel food, {double width = double.infinity}) {
final isFavorite = favorites.contains(food.name);

return GestureDetector(
onTap: () => showFoodDetails(food),
child: Container(
width: width,
decoration: BoxDecoration(
color: darkCard,
borderRadius: BorderRadius.circular(19),
border: Border.all(color: Colors.white10),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Expanded(
child: Stack(
children: [
Positioned.fill(
child: ClipRRect(
borderRadius: const BorderRadius.vertical(
top: Radius.circular(19),
),
child: Image.asset(
food.image,
fit: BoxFit.cover,
errorBuilder: (_, _, _) => const Center(
child: Icon(
Icons.restaurant,
color: gold,
size: 45,
),
),
),
),
),
Positioned(
top: 8,
right: 8,
child: GestureDetector(
onTap: () {
setState(() {
if (isFavorite) {
favorites.remove(food.name);
} else {
favorites.add(food.name);
}
});
},
child: CircleAvatar(
radius: 17,
backgroundColor: black.withValues(alpha: 0.85),
child: Icon(
isFavorite
? Icons.favorite
: Icons.favorite_border,
color: isFavorite ? Colors.redAccent : gold,
size: 18,
),
),
),
),
],
),
),
Padding(
padding: const EdgeInsets.fromLTRB(11, 10, 11, 3),
child: Text(
food.name,
maxLines: 1,
overflow: TextOverflow.ellipsis,
style: const TextStyle(
color: ivory,
fontSize: 14,
fontWeight: FontWeight.bold,
),
),
),
Padding(
padding: const EdgeInsets.fromLTRB(11, 5, 11, 11),
child: Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Flexible(
child: Text(
'\$${food.price.toStringAsFixed(2)}',
style: const TextStyle(
color: gold,
fontWeight: FontWeight.bold,
fontSize: 16,
),
),
),
GestureDetector(
onTap: () => addToCart(food),
child: Container(
padding: const EdgeInsets.all(8),
decoration: BoxDecoration(
color: gold,
borderRadius: BorderRadius.circular(10),
),
child: const Icon(
Icons.add,
color: black,
size: 19,
),
),
),
],
),
),
],
),
),
);
}

// ================= DETAILS =================

void showFoodDetails(FoodModel food) {
showModalBottomSheet(
context: context,
isScrollControlled: true,
backgroundColor: darkCard,
shape: const RoundedRectangleBorder(
borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
),
builder: (sheetContext) {
return Padding(
padding: const EdgeInsets.fromLTRB(22, 22, 22, 30),
child: SingleChildScrollView(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
mainAxisSize: MainAxisSize.min,
children: [
Center(
child: Container(
width: 45,
height: 4,
decoration: BoxDecoration(
color: gold,
borderRadius: BorderRadius.circular(5),
),
),
),
const SizedBox(height: 20),
ClipRRect(
borderRadius: BorderRadius.circular(20),
child: Image.asset(
food.image,
width: double.infinity,
height: 220,
fit: BoxFit.cover,
errorBuilder: (_, _, _) => const SizedBox(
height: 220,
child: Icon(
Icons.restaurant,
color: gold,
size: 70,
),
),
),
),
const SizedBox(height: 20),
Text(
food.name,
style: const TextStyle(
color: ivory,
fontSize: 25,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 10),
Text(
food.description,
style: const TextStyle(color: muted, height: 1.5),
),
const SizedBox(height: 18),
const Text(
'INGREDIENTS',
style: TextStyle(
color: gold,
fontSize: 11,
letterSpacing: 2,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 9),
Text(
food.ingredients.join('  •  '),
style: const TextStyle(color: ivory),
),
const SizedBox(height: 22),
Row(
children: [
Expanded(
child: Text(
'\$${food.price.toStringAsFixed(2)}',
style: const TextStyle(
color: gold,
fontSize: 26,
fontWeight: FontWeight.bold,
),
),
),
ElevatedButton.icon(
onPressed: () {
addToCart(food);
Navigator.pop(sheetContext);
},
icon: const Icon(Icons.shopping_bag_outlined),
label: const Text('ADD TO CART'),
style: ElevatedButton.styleFrom(
backgroundColor: gold,
foregroundColor: black,
padding: const EdgeInsets.symmetric(
horizontal: 18,
vertical: 15,
),
),
),
],
),
],
),
),
);
},
);
}

// ================= FAVORITES =================

Widget favoritesScreen() {
final favoriteFoods =
foods.where((food) => favorites.contains(food.name)).toList();

return Column(
children: [
pageHeader('Favorites', 'Your selected dishes'),
Expanded(
child: favoriteFoods.isEmpty
? emptyState(Icons.favorite_border, 'No favorites yet')
: GridView.builder(
padding: const EdgeInsets.all(20),
gridDelegate:
const SliverGridDelegateWithFixedCrossAxisCount(
crossAxisCount: 2,
childAspectRatio: 0.68,
crossAxisSpacing: 13,
mainAxisSpacing: 15,
),
itemCount: favoriteFoods.length,
itemBuilder: (context, index) =>
foodCard(favoriteFoods[index]),
),
),
],
);
}

// ================= CART =================

Widget cartScreen() {
final cartFoods = foods
.where((food) => (cart[food.name] ?? 0) > 0)
.toList();

return Column(
children: [
pageHeader('My Cart', 'Your delicious selection'),
Expanded(
child: cartFoods.isEmpty
? emptyState(
Icons.shopping_bag_outlined,
'Your cart is empty',
)
: ListView(
padding: const EdgeInsets.all(20),
children: [
...cartFoods.map((food) => cartItem(food)),
const SizedBox(height: 20),
Container(
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: darkCard,
borderRadius: BorderRadius.circular(20),
border: Border.all(
color: gold.withValues(alpha: 0.3),
),
),
child: Column(
children: [
totalRow('Subtotal', cartTotal),
const Divider(
color: Colors.white12,
height: 25,
),
totalRow(
'Total',
cartTotal,
isTotal: true,
),
const SizedBox(height: 20),
SizedBox(
width: double.infinity,
child: ElevatedButton(
onPressed: checkout,
style: ElevatedButton.styleFrom(
backgroundColor: gold,
foregroundColor: black,
padding: const EdgeInsets.all(16),
),
child: const Text(
'PROCEED TO CHECKOUT',
style: TextStyle(
fontWeight: FontWeight.bold,
),
),
),
),
],
),
),
],
),
),
],
);
}

Widget cartItem(FoodModel food) {
final quantity = cart[food.name] ?? 0;

return Container(
margin: const EdgeInsets.only(bottom: 13),
padding: const EdgeInsets.all(12),
decoration: BoxDecoration(
color: darkCard,
borderRadius: BorderRadius.circular(17),
),
child: Row(
children: [
ClipRRect(
borderRadius: BorderRadius.circular(12),
child: Image.asset(
food.image,
width: 75,
height: 75,
fit: BoxFit.cover,
errorBuilder: (_, _, _) => const SizedBox(
width: 75,
height: 75,
child: Icon(Icons.restaurant, color: gold),
),
),
),
const SizedBox(width: 13),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
food.name,
style: const TextStyle(
color: ivory,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 7),
Text(
'\$${(food.price * quantity).toStringAsFixed(2)}',
style: const TextStyle(color: gold),
),
],
),
),
IconButton(
onPressed: () => changeQuantity(food, -1),
icon: const Icon(
Icons.remove_circle_outline,
color: gold,
),
),
Text(
'$quantity',
style: const TextStyle(color: ivory, fontSize: 16),
),
IconButton(
onPressed: () => changeQuantity(food, 1),
icon: const Icon(
Icons.add_circle_outline,
color: gold,
),
),
],
),
);
}

Widget totalRow(
String title,
double amount, {
bool isTotal = false,
}) {
return Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Text(
title,
style: TextStyle(
color: isTotal ? ivory : muted,
fontSize: isTotal ? 18 : 14,
fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
),
),
Text(
'\$${amount.toStringAsFixed(2)}',
style: TextStyle(
color: gold,
fontSize: isTotal ? 21 : 15,
fontWeight: FontWeight.bold,
),
),
],
);
}
  // ================= PROFILE =================

  Widget profileScreen() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        children: [
          pageHeader('My Profile', 'Welcome to Pizza_Sezim'),
          const SizedBox(height: 30),
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: gold, width: 2),
              color: darkCard,
            ),
            child: const Icon(Icons.person, color: gold, size: 55),
          ),
          const SizedBox(height: 15),
          const Text(
            'Guest User',
            style: TextStyle(
              color: ivory,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            'PIZZA_SEZIM MEMBER',
            style: TextStyle(
              color: gold,
              fontSize: 10,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 35),
          profileOption(Icons.favorite_border, 'My Favorites', () {
            setState(() => currentTab = 2);
          }),
          profileOption(Icons.shopping_bag_outlined, 'My Cart', () {
            setState(() => currentTab = 3);
          }),
          profileOption(Icons.info_outline, 'About Us', () {
            showAboutDialog(
              context: context,
              applicationName: 'Pizza_Sezim',
              applicationVersion: '1.0.0',
              children: const [
                Text('Modern Luxury Cafe & Restaurant'),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget profileOption(
      IconData icon,
      String title,
      VoidCallback onTap,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: darkCard,
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: gold),
        title: Text(title, style: const TextStyle(color: ivory)),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: muted,
          size: 15,
        ),
      ),
    );
  }

  // ================= SHARED WIDGETS =================

  Widget pageHeader(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: ivory,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(color: muted, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget emptyState(IconData icon, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: gold, size: 65),
          const SizedBox(height: 15),
          Text(
            message,
            style: const TextStyle(
              color: ivory,
              fontSize: 17,
            ),
          ),
        ],
      ),
    );
  }

  // ================= ACTIONS =================

  void addToCart(FoodModel food) {
    setState(() {
      cart[food.name] = (cart[food.name] ?? 0) + 1;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${food.name} added to cart'),
        backgroundColor: darkCard,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void changeQuantity(FoodModel food, int change) {
    setState(() {
      final newQuantity = (cart[food.name] ?? 0) + change;

      if (newQuantity <= 0) {
        cart.remove(food.name);
      } else {
        cart[food.name] = newQuantity;
      }
    });
  }

  void checkout() {
    if (cart.isEmpty) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CheckoutPage(
          foods: foods,
          cart: Map<String, int>.from(cart),
          total: cartTotal,
          onOrderPlaced: () => setState(() => cart.clear()),
        ),
      ),
    );
  }

  // ================= NAVIGATION =================

  Widget navigationBar() {
    final icons = [
      Icons.home_outlined,
      Icons.restaurant_menu,
      Icons.favorite_border,
      Icons.shopping_bag_outlined,
      Icons.person_outline,
    ];

    final labels = [
      'Home',
      'Menu',
      'Favorites',
      'Cart',
      'Profile',
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF191919),
        border: Border(
          top: BorderSide(color: Colors.white10),
        ),
      ),
      padding: const EdgeInsets.only(top: 9, bottom: 8),
      child: Row(
        children: List.generate(icons.length, (index) {
          final selected = currentTab == index;

          return Expanded(
            child: InkWell(
              onTap: () => setState(() => currentTab = index),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Icon(
                        icons[index],
                        color: selected ? gold : muted,
                        size: 23,
                      ),
                      if (index == 3 && cartCount > 0)
                        Positioned(
                          right: -8,
                          top: -6,
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: const BoxDecoration(
                              color: gold,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '$cartCount',
                              style: const TextStyle(
                                color: black,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    labels[index],
                    style: TextStyle(
                      color: selected ? gold : muted,
                      fontSize: 9,
                      fontWeight: selected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ================= CHECKOUT PAGE =================

class CheckoutPage extends StatefulWidget {
  final List<FoodModel> foods;
  final Map<String, int> cart;
  final double total;
  final VoidCallback onOrderPlaced;

  const CheckoutPage({
    super.key,
    required this.foods,
    required this.cart,
    required this.total,
    required this.onOrderPlaced,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  String orderType = 'Delivery';
  String paymentMethod = 'Cash';

  List<FoodModel> get orderedFoods => widget.foods
      .where((food) => (widget.cart[food.name] ?? 0) > 0)
      .toList();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final deliveryFee = orderType == 'Delivery' ? 3.0 : 0.0;
    final finalTotal = widget.total + deliveryFee;

    return Scaffold(
      backgroundColor: black,
      appBar: AppBar(
        backgroundColor: black,
        foregroundColor: ivory,
        title: const Text(
          'Checkout',
          style: TextStyle(
            color: ivory,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
          children: [
            _heading(
              'DELIVERY DETAILS',
              'Tell us how to reach you',
            ),
            const SizedBox(height: 14),
            _field(
              _nameController,
              'Full name',
              'Enter your name',
              Icons.person_outline,
              validator: (v) =>
              v == null || v.trim().isEmpty
                  ? 'Please enter your name'
                  : null,
            ),
            const SizedBox(height: 13),
            _field(
              _phoneController,
              'Phone number',
              '+996 000 000 000',
              Icons.phone_outlined,
              keyboard: TextInputType.phone,
              validator: (v) =>
              v == null || v.trim().length < 7
                  ? 'Please enter a valid phone number'
                  : null,
            ),
            const SizedBox(height: 22),
            _heading('ORDER TYPE', 'Delivery or pickup'),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _typeChoice(
                    'Delivery',
                    Icons.delivery_dining,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _typeChoice(
                    'Pickup',
                    Icons.storefront_outlined,
                  ),
                ),
              ],
            ),
            if (orderType == 'Delivery') ...[
              const SizedBox(height: 13),
              _field(
                _addressController,
                'Delivery address',
                'Street, building, apartment',
                Icons.location_on_outlined,
                validator: (v) =>
                v == null || v.trim().isEmpty
                    ? 'Please enter your address'
                    : null,
              ),
            ],
            const SizedBox(height: 22),
            _heading(
              'PAYMENT METHOD',
              'Choose how you want to pay',
            ),
            const SizedBox(height: 12),
            _paymentChoice('Cash', Icons.payments_outlined),
            const SizedBox(height: 9),
            _paymentChoice('Card on delivery', Icons.credit_card),
            const SizedBox(height: 22),
            _heading(
              'YOUR ORDER',
              '${orderedFoods.length} item types',
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: darkCard,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                children: [
                  ...orderedFoods.map((food) {
                    final qty = widget.cart[food.name] ?? 0;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${food.name} × $qty',
                              style: const TextStyle(color: ivory),
                            ),
                          ),
                          Text(
                            '\$${(food.price * qty).toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: gold,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  const Divider(
                    color: Colors.white12,
                    height: 22,
                  ),
                  _price('Subtotal', widget.total),
                  const SizedBox(height: 9),
                  _price('Delivery fee', deliveryFee),
                  const Divider(
                    color: Colors.white12,
                    height: 22,
                  ),
                  _price('Total', finalTotal, total: true),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 54,
              child: ElevatedButton(
                onPressed: _placeOrder,
                style: ElevatedButton.styleFrom(
                  backgroundColor: gold,
                  foregroundColor: black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  'PLACE ORDER',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Demo checkout: no real payment or restaurant notification is processed.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: muted,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _heading(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: gold,
            fontSize: 11,
            letterSpacing: 1.8,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style: const TextStyle(color: muted, fontSize: 12),
        ),
      ],
    );
  }

  Widget _field(
      TextEditingController controller,
      String label,
      String hint,
      IconData icon, {
        TextInputType keyboard = TextInputType.text,
        String? Function(String?)? validator,
      }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboard,
      validator: validator,
      style: const TextStyle(color: ivory),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: gold),
        labelStyle: const TextStyle(color: muted),
        hintStyle: const TextStyle(color: muted),
        filled: true,
        fillColor: darkCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.white10),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: gold),
        ),
      ),
    );
  }

  Widget _typeChoice(String value, IconData icon) {
    final selected = orderType == value;

    return GestureDetector(
      onTap: () => setState(() => orderType = value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: selected
              ? gold.withValues(alpha: 0.13)
              : darkCard,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: selected ? gold : Colors.white10,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: selected ? gold : muted,
              size: 25,
            ),
            const SizedBox(height: 7),
            Text(
              value,
              style: TextStyle(
                color: selected ? gold : ivory,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _paymentChoice(String value, IconData icon) {
    final selected = paymentMethod == value;

    return GestureDetector(
      onTap: () => setState(() => paymentMethod = value),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: darkCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? gold : Colors.white10,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: gold),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                value,
                style: const TextStyle(color: ivory),
              ),
            ),
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off,
              color: selected ? gold : muted,
            ),
          ],
        ),
      ),
    );
  }

  Widget _price(
      String label,
      double amount, {
        bool total = false,
      }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: total ? ivory : muted,
            fontSize: total ? 17 : 13,
            fontWeight:
            total ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          '\$${amount.toStringAsFixed(2)}',
          style: TextStyle(
            color: gold,
            fontSize: total ? 20 : 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  void _placeOrder() {
    if (!_formKey.currentState!.validate()) return;

    final fee = orderType == 'Delivery' ? 3.0 : 0.0;
    final amount = widget.total + fee;
    final customer = _nameController.text.trim();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: darkCard,
        title: const Text(
          'Order received!',
          style: TextStyle(
            color: gold,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Thank you, $customer!\n\n'
              'Order type: $orderType\n'
              'Payment: $paymentMethod\n'
              'Total: \$${amount.toStringAsFixed(2)}\n\n'
              'This is a demo confirmation. The order was not sent to a real restaurant.',
          style: const TextStyle(
            color: ivory,
            height: 1.5,
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              widget.onOrderPlaced();
              Navigator.pop(dialogContext);
              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Demo order completed successfully!',
                  ),
                  backgroundColor: darkCard,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: gold,
              foregroundColor: black,
            ),
            child: const Text('DONE'),
          ),
        ],
      ),
    );
  }
}