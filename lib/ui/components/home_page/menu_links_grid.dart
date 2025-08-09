import 'package:auraschool/app_configs/consts.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart' show FaIcon;

import '../../../app_models/menu_models.dart' show MenuItems;

class MenuLinksGrid extends StatelessWidget {
  const MenuLinksGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: LayoutBuilder(
        builder: (context, constraints) {
          int colsCount = (constraints.maxWidth / 100).floor().clamp(2, 6);

          return GridView.builder(
            padding: const EdgeInsets.all(8.0),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: colsCount,
              childAspectRatio: 1,
              crossAxisSpacing: 1.0,
              mainAxisSpacing: 1.0,
            ),
            itemCount: MenuItems.items.length,
            itemBuilder: (context, index) {
              final menuItem = MenuItems.items[index];

              return Card(
                color: WHITE_COLOR,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: InkWell(
                  onTap: menuItem.onClick,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FaIcon(
                          menuItem.icon,
                          size: 24,
                          color: Colors.blueAccent,
                        ),
                        const SizedBox(height: 8),
                        Flexible(
                          child: Text(
                            menuItem.label,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: BLACK_COLOR,
                            ),
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
