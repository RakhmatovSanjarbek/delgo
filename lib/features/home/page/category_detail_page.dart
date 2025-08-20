import 'package:delgo/data/home_lists/traditional_food_list.dart';
import 'package:delgo/features/home/widgets/category_widget/category_milliy_food_widget.dart';
import 'package:flutter/material.dart';
import '../../../data/models/category_model.dart';

class CategoryDetailPage extends StatefulWidget {

  const CategoryDetailPage({super.key});

  @override
  State<CategoryDetailPage> createState() => _CategoryDetailPageState();
}

class _CategoryDetailPageState extends State<CategoryDetailPage> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // 🔝 SliverAppBar - restoran rasmi va nomi
          SliverAppBar(
            pinned: true,
            expandedHeight: 200,
            flexibleSpace: FlexibleSpaceBar(
              title:  Text(
                'Milliy Taomlar',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    "https://wizabroad.com/uzbekistan/wp-content/uploads/sites/2/2024/11/Food-Options-for-International-Students-in-Uzbekistan.jpg",
                     // restoran rasmi
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Container(
                      padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.yellow.shade700,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        "1+1",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 🔹 Do'kon haqida qisqa info
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  _InfoItem(icon: Icons.timer, text: "40-55 daqiqa"),
                  _InfoItem(icon: Icons.star, text: "4.6 reyting"),
                  _InfoItem(icon: Icons.handshake, text: "Narxlar"),
                  _InfoItem(icon: Icons.info, text: "Xabar"),
                ],
              ),
            ),
          ),

          // 🔹 Banner / aksiya
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.purple.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "1+1 aksiyasi — Ikkinchi taom sovg‘a!\nBatafsil ma’lumot olish uchun bosing 👇",
                  style: TextStyle(color: Colors.purple, fontSize: 14),
                ),
              ),
            ),
          ),

          // 🔹 GridView - taomlar ro‘yxati
          SliverPadding(
            padding: const EdgeInsets.all(12),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final food = TraditionalFoodList.milliyTaomlar[index];
                  return CategoryMilliyFoodWidget(
                    milliyTaomModel: MilliyTaomModel.fromMap(food),
                  );
                },
                childCount: TraditionalFoodList.milliyTaomlar.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 3 / 4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 🔹 InfoItem widgeti (icon + matn)
class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.deepPurple, size: 28),
        const SizedBox(height: 4),
        Text(
          text,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
