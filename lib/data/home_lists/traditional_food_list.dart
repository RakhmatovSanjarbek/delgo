class TraditionalFoodList {
  static const List<MilliyTaomModel> milliyTaomlar = [
    MilliyTaomModel(
      name: "Uyghur Manty",
      imageUrl: "https://petersfoodadventures.com/wp-content/uploads/2016/05/Manti-2-1024x768.png",
      category: "Milliy Taom",
      deliveryTime: "45–60 daq",
      rating: 4.6,
      extraLabel: "Bepul yetkazib berish",
    ),
    MilliyTaomModel(
      name: "Palov Osh",
      imageUrl: "https://cdn.tasteatlas.com/images/dishes/27db9824904b49ec8e4164ce73bafb12.jpg?w=600",
      category: "Milliy Taom",
      deliveryTime: "30–45 daq",
      rating: 4.8,
      extraLabel: "Chegirma 20%",
    ),
    MilliyTaomModel(
      name: "Shashliklar",
      imageUrl: "https://menu.myqrcodemenu.com/files/categories/2e52b26f-0d5d-4af2-83ad-13584dafa92e4f5134d4-2b3c-4858-93f6-b5a8dff5ee92.jpg",
      category: "Milliy Taom",
      deliveryTime: "40–55 daq",
      rating: 4.7,
      extraLabel: "Bepul yetkazib berish",
    ),
    MilliyTaomModel(
      name: "Lag‘mon House",
      imageUrl: "https://makepedia.uz/wp-content/uploads/2018/10/qovurma-lagmon.jpg",
      category: "Milliy Taom",
      deliveryTime: "25–40 daq",
      rating: 4.5,
      extraLabel: "Yangilik",
    ),
    MilliyTaomModel(
      name: "Somsa Uyi",
      imageUrl: "https://zira.uz/wp-content/uploads/2018/12/somsa-maselko-4-1.jpg",
      category: "Milliy Taom",
      deliveryTime: "20–35 daq",
      rating: 4.4,
      extraLabel: "Chegirma 10%",
    ),
    MilliyTaomModel(
      name: "Chuchvara Corner",
      imageUrl: "https://t3.ftcdn.net/jpg/03/53/33/94/360_F_353339452_3P2JBtwqnCNrps90PirwNpS9fluHUbPO.jpg",
      category: "Milliy Taom",
      deliveryTime: "30–45 daq",
      rating: 4.6,
      extraLabel: "Bepul yetkazib berish",
    ),
    MilliyTaomModel(
      name: "Norin Express",
      imageUrl: "https://novotours.uz/wp-content/uploads/2017/11/norin.jpg",
      category: "Milliy Taom",
      deliveryTime: "35–50 daq",
      rating: 4.3,
      extraLabel: "Chegirma 15%",
    ),
    MilliyTaomModel(
      name: "Qozon Kabob",
      imageUrl: "https://i.pinimg.com/736x/3c/ce/2b/3cce2b10e264c37f3cac16be70b391f0.jpg",
      category: "Milliy Taom",
      deliveryTime: "40–60 daq",
      rating: 4.7,
      extraLabel: "Bepul yetkazib berish",
    ),
    MilliyTaomModel(
      name: "Beshbarmoq",
      imageUrl: "https://zira.uz/wp-content/uploads/2019/01/beshbarmak-6.jpg",
      category: "Milliy Taom",
      deliveryTime: "45–70 daq",
      rating: 4.5,
      extraLabel: "Yangilik",
    ),
    MilliyTaomModel(
      name: "Shurva",
      imageUrl: "https://img.freepik.com/premium-photo/uzbek-national-soup-shurva_622485-10.jpg",
      category: "Milliy Taom",
      deliveryTime: "25–40 daq",
      rating: 4.4,
      extraLabel: "Bepul yetkazib berish",
    ),
  ];
}

class MilliyTaomModel {
  final String name;
  final String imageUrl;
  final String category;
  final String deliveryTime;
  final double rating;
  final String? extraLabel;

  const MilliyTaomModel({
    required this.name,
    required this.imageUrl,
    required this.category,
    required this.deliveryTime,
    required this.rating,
    this.extraLabel,
  });
}
