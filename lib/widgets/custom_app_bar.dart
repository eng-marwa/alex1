import 'package:alex1/utils/ui_constants.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            'https://www.verdissimo.com/wp-content/uploads/2023/08/Verdissimo_flores_bonitas_CONT_09.jpg',
          ),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(40),
          bottomLeft: Radius.circular(40),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            decoration: InputDecoration(
              suffixIcon: Icon(Icons.search, color: Colors.indigo[300]),
              hintText: 'Search',
              hintStyle: TextStyle(color: Colors.indigo[300]),
              filled: true,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 0,
              ),
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(40)),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          SizedBox(height: 32),
          TabBar(indicatorColor: Colors.transparent,dividerColor: Colors.transparent,
            tabs: tabItems
                .map(
                  (e) => Container(
                    padding: EdgeInsets.symmetric(vertical: 4.0, horizontal: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Icon(e.icon, color: Colors.indigo[300]),
                        SizedBox(width: 2),
                        Text(
                          e.title,
                          style: TextStyle(color: Colors.indigo[300]),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight * 4);
}
