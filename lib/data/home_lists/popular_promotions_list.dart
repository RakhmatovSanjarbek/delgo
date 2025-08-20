class PopularPromotionsList {
  static const List<Map<String, dynamic>> promotions = [
  {
  "id": 1,
  "title": "🍕 Pizza 2+1",
  "description": "2 ta pizza buyurtma qil, 1 tasi bepul!",
  "imageUrl": "https://static.vecteezy.com/system/resources/previews/027/671/366/large_2x/pepperoni-pizza-on-the-wooden-board-with-dark-lighting-and-black-background-food-and-delivery-concept-generative-ai-free-photo.jpg",
  "discount": "2+1",
  "validUntil": "20-avgustgacha amal qiladi",
  "price": 120000.0,
  },
  {
  "id": 2,
  "title": "🍔 Burger Embassy",
  "description": "Cheeseburgerlarga 30% chegirma",
  "imageUrl": "https://images.unsplash.com/photo-1550547660-d9450f859349?w=800",
  "discount": "-30%",
  "validUntil": "25-avgustgacha amal qiladi",
  "price": 45000.0,
  },
  {
  "id": 3,
  "title": "🍣 Sushi Time",
  "description": "Setlarga maxsus 2 ta narxiga 3 ta!",
  "imageUrl": "https://images.unsplash.com/photo-1553621042-f6e147245754?w=800",
  "discount": "3=2",
  "validUntil": "30-avgustgacha amal qiladi",
  "price": 200000.0,
  },
  {
  "id": 4,
  "title": "🥤 Max Way",
  "description": "Har bir Lavash bilan Coca-Cola bepul",
  "imageUrl": "https://lh3.googleusercontent.com/Uh4kaun9cCY2Ik8-k1liejrpTG6sxD2UWmWz71o6qPqIAJvH5fywml4IJdfLop_NuI3ocfARXGlQYhvQwhmFKsjjV-YM0LBUUs-_fwwc=w300-rw",
  "discount": "Free Drink",
  "validUntil": "15-avgustgacha amal qiladi",
  "price": 32000.0,
  },
  {
  "id": 5,
  "title": "🍩 Donut House",
  "description": "Har kuni ertalab 09:00 gacha 40% skidka",
  "imageUrl": "https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=800",
  "discount": "-40%",
  "validUntil": "Doimiy aksiya",
  "price": 15000.0,
  },
  ];
  }


class PromotionModel {
  final int id;
  final String title;
  final String description;
  final String imageUrl;
  final String discount;
  final String validUntil;
  final double price;

  PromotionModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.discount,
    required this.validUntil,
    required this.price,
  });

  // Map -> Model
  factory PromotionModel.fromMap(Map<String, dynamic> map) {
    return PromotionModel(
      id: map['id'] ?? 0,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      discount: map['discount'] ?? '',
      validUntil: map['validUntil'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
    );
  }

  // Model -> Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'discount': discount,
      'validUntil': validUntil,
      'price': price,
    };
  }
}

