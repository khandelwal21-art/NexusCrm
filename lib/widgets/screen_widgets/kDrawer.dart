import 'package:flutter/material.dart';
import 'package:nexuscrm/widgets/kListTile.dart';

class Kdrawer extends StatefulWidget {
  final int selectedIndex; // tracks selected parent tile
  final Function(int parentIndex, int? childIndex) onItemTap;

  const Kdrawer({
    Key? key,
    required this.selectedIndex,
    required this.onItemTap,
  }) : super(key: key);

  @override
  State<Kdrawer> createState() => _KdrawerState();
}

class _KdrawerState extends State<Kdrawer> {
  final List<Map<String, dynamic>> drawerItems = [
    {'icon': Icons.dashboard_outlined, 'title': "Dashboard"},
    {
      'icon': Icons.person_2_outlined,
      'title': "User",
      'children': ['Profile', 'Settings', 'Logout'],
    },
    {
      'icon': Icons.bar_chart_outlined,
      'title': "Productivity",
      'children': ['Report 1', 'Report 2'],
    },
    {
      'icon': Icons.assignment_outlined,
      'title': "Leads Report",
      'children': ['Auto Call', 'Lead 2'],
    },
    {
      'icon': Icons.campaign_outlined,
      'title': "Marketing",
      'children': ['Campaign 1', 'Campaign 2'],
    },
    {'icon': Icons.access_time_outlined, 'title': "Time Sheet"},
    {'icon': Icons.work_outline, 'title': "Project"},
    {'icon': Icons.sell_outlined, 'title': "Add Sell"},
  ];
  int? expandedTileIndex; // only one expansion at a time
  int? selectedChildIndex; // tracks child selection

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 🔹 Drawer Header
        const Padding(
          padding: EdgeInsets.all(18.0),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.orange,
              child: Icon(Icons.touch_app, color: Colors.white),
            ),
            title: Text(
              "Super Admin",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),

        // 🔹 Drawer Items
        Expanded(
          child: ListView.builder(
            itemCount: drawerItems.length,
            itemBuilder: (context, index) {
              final item = drawerItems[index];
              final bool isParentSelected = widget.selectedIndex == index && selectedChildIndex == null;
              final bool isExpanded = expandedTileIndex == index;

              // ✅ Parent has children → ExpansionTile
              if (item.containsKey('children')) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: isParentSelected ? Colors.orange : Colors.black,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Theme(
                    data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      key: Key(index.toString()),
                      leading: Icon(item['icon'], color: Colors.white, size: 16),
                      title: Text(
                        item['title'],
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      iconColor: Colors.white,
                      collapsedIconColor: Colors.white,
                      initiallyExpanded: isExpanded,
                      onExpansionChanged: (expanded) {
                        setState(() {
                          expandedTileIndex = expanded ? index : null;
                          selectedChildIndex = null; // reset child selection
                          if (expanded) {
                            widget.onItemTap(index, null); // parent selected
                          }
                        });
                      },
                      children: [
                        for (int childIndex = 0; childIndex < item['children'].length; childIndex++)
                          ListTile(
                            title: Text(
                              item['children'][childIndex],
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            tileColor: (widget.selectedIndex == index && selectedChildIndex == childIndex)
                                ? Colors.orange
                                : Colors.black,
                            onTap: () {
                              setState(() {
                                expandedTileIndex = index;
                                selectedChildIndex = childIndex;
                              });
                              widget.onItemTap(index, childIndex); // notify parent
                            },
                          ),
                      ],
                    ),
                  ),
                );
              }

              // ✅ Simple tile (no children)
              return GestureDetector(
                onTap: () {
                  setState(() {
                    expandedTileIndex = null;
                    selectedChildIndex = null;
                  });
                  widget.onItemTap(index, null); // parent tile selected
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: Klisttile(
                    leading: item['icon'],
                    title: item['title'],
                    selected: isParentSelected,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
