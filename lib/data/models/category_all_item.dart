import 'package:delgo/data/models/category_item_model.dart';

class CategoryAllItem {
  static const List<String> categories = [
    "Fast Food",
    "Ichimliklar",
    "Shirinliklar",
    "Milliy Taomlar",
  ];

  static final Map<String, List<dynamic>> itemsByCategory = {
    "Fast Food": [
      CategoryItem(
        name: "Burger",
        price: 25000,
        imageUrl:
            "https://static.vecteezy.com/system/resources/previews/027/671/366/large_2x/pepperoni-pizza-on-the-wooden-board-with-dark-lighting-and-black-background-food-and-delivery-concept-generative-ai-free-photo.jpg",
      ),
      CategoryItem(
        name: "Pizza",
        price: 45000,
        imageUrl:"https://www.simplotfoods.com/_next/image?url=https%3A%2F%2Fimages.ctfassets.net%2F0dkgxhks0leg%2F30QsCbbMsiCoVN2RXvWExm%2F86b4c3fe242cb0d6283a27070556fd90%2Fburgers_20with_20avocado_171_20copy.jpg%3Ffm%3Dwebp&w=3840&q=75",

      ),
      CategoryItem(
        name: "Hotdog",
        price: 20000,
        imageUrl: "https://via.placeholder.com/150?text=Hotdog",
      ),
      CategoryItem(
        name: "Sandwich",
        price: 18000,
        imageUrl: "https://via.placeholder.com/150?text=Sandwich",
      ),
    ],
    "Ichimliklar": [
      CategoryItem(
        name: "Coca Cola",
        price: 8000,
        imageUrl: "https://via.placeholder.com/150?text=CocaCola",
      ),
      CategoryItem(
        name: "Pepsi",
        price: 7000,
        imageUrl: "https://via.placeholder.com/150?text=Pepsi",
      ),
      CategoryItem(
        name: "Fanta",
        price: 7000,
        imageUrl: "https://via.placeholder.com/150?text=Fanta",
      ),
      CategoryItem(
        name: "Sharbat",
        price: 12000,
        imageUrl: "https://via.placeholder.com/150?text=Sharbat",
      ),
    ],
    "Shirinliklar": [
      CategoryItem(
        name: "Tort",
        price: 30000,
        imageUrl: "https://via.placeholder.com/150?text=Tort",
      ),
      CategoryItem(
        name: "Shirinlik",
        price: 15000,
        imageUrl: "https://via.placeholder.com/150?text=Shirinlik",
      ),
      CategoryItem(
        name: "Pirog",
        price: 20000,
        imageUrl: "https://via.placeholder.com/150?text=Pirog",
      ),
    ],
    "Milliy Taomlar": [
      CategoryItem(
        name: "Palov",
        price: 25000,
        imageUrl: "https://via.placeholder.com/150?text=Palov",
      ),
      CategoryItem(
        name: "Shashlik",
        price: 30000,
        imageUrl: "https://via.placeholder.com/150?text=Shashlik",
      ),
      CategoryItem(
        name: "Somsa",
        price: 10000,
        imageUrl: "https://via.placeholder.com/150?text=Somsa",
      ),
    ],
  };
}
