import 'package:material_ui/material_ui.dart';

class CustomSurahButton extends StatefulWidget {
  const CustomSurahButton({super.key});

  @override
  State<CustomSurahButton> createState() => _SurahSelectorState();
}

class _SurahSelectorState extends State<CustomSurahButton> {
  int selectedIndex = 0;

  final List<String> surahs = [
    'الفاتحة',
    'البقرة',
    'الكهف',
    'الرحمن',
    'الإخلاص',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: surahs.length,
        itemBuilder: (context, index) {
          final isSelected = selectedIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xff292929) : Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: const Color(0xffE5E5E5)),
                ),
                child: Center(
                  child: Text(
                    surahs[index],
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : const Color(0xff555555),
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
