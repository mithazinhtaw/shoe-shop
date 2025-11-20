import 'package:flutter/material.dart';


const Color pinkColor = Color(0xFFE44E68);


class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
 
  int _selectedIndex = 0; 

  
  final List<IconData> _icons = [
    Icons.home_outlined,
    Icons.search,
    Icons.shopping_cart_outlined,
    Icons.person_outline,
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    
  }

  
  Widget _buildNavItem(IconData icon, int index) {
    final isSelected = index == _selectedIndex;

    return Expanded(
      child: GestureDetector(
        onTap: () => _onItemTapped(index),
        child: Container(
          
          color: Colors.transparent,
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                
                margin: isSelected
                    ? const EdgeInsets.only(bottom: 10)
                    : EdgeInsets.zero,

                
                padding: const EdgeInsets.all(12),
                decoration: isSelected
                    ? BoxDecoration(
                        color: pinkColor,
                        borderRadius: BorderRadius.circular(50),
                       
                        boxShadow: [
                            BoxShadow(
                              color: pinkColor.withOpacity(0.5),
                              blurRadius: 5,
                              spreadRadius: 1,
                            ),
                          ])
                    : null,

                child: Icon(
                  icon,
                  color: isSelected ? Colors.white : Colors.grey,
                  size: 28,
                ),
              ),
              
              if (!isSelected) const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80, 
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            spreadRadius: 1,
            offset: Offset(0, -1),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_icons.length, (index) {
          return _buildNavItem(_icons[index], index);
        }),
      ),
    );
  }
}
