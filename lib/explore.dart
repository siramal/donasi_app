import 'package:flutter/material.dart';
import 'donate.dart';

class ItemData {
  final String title;
  final String subtitle;
  final double progressValue;

  ItemData({
    required this.title,
    required this.subtitle,
    required this.progressValue,
  });
}


final List<ItemData> itemList = [
  ItemData(
      title: "Help Lorem ipsum 01",
      subtitle:
          "Lorem ipsum dolor sit amet, adipiscing elit, sed diam nonummy nibh euismod",
      progressValue: 0.7),
  ItemData(
      title: "Help Lorem ipsum 02",
      subtitle:
          "Lorem ipsum dolor sit amet, adipiscing elit, sed diam nonummy nibh euismod",
      progressValue: 0.4),
  ItemData(
      title: "Help Lorem ipsum 03",
      subtitle:
          "Lorem ipsum dolor sit amet, adipiscing elit, sed diam nonummy nibh euismod",
      progressValue: 0.9),
  ItemData(
      title: "Help Lorem ipsum 04",
      subtitle:
          "Lorem ipsum dolor sit amet, adipiscing elit, sed diam nonummy nibh euismod",
      progressValue: 0.2),
  ItemData(
      title: "Help Lorem ipsum 05",
      subtitle:
          "Lorem ipsum dolor sit amet, adipiscing elit, sed diam nonummy nibh euismod",
      progressValue: 0.6),
  ItemData(
      title: "Help Lorem ipsum 06",
      subtitle:
          "Lorem ipsum dolor sit amet, adipiscing elit, sed diam nonummy nibh euismod",
      progressValue: 0.1),
];

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  int _activeTabIndex = 1;

  final Color _primaryColor = const Color(0xFF32C7B4);
  final Color _subTextColor = Colors.grey.shade600;

  Widget _buildAppBar() {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); 
          },
        ),
        const Expanded(
          child: Center(
            child: Text(
              "SEARCH FILTER",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.black,
              ),
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.more_vert, color: Colors.black),
          onPressed: () {
          },
        ),
      ],
    );
  }

  Widget _buildTabItem(String title, int index) {
    bool isActive = index == _activeTabIndex;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _activeTabIndex = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.only(top: 12, bottom: 8),
          color: Colors.transparent, 
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Text Tab
              Text(
                title,
                style: TextStyle(
                  color: isActive ? _primaryColor : Colors.grey.shade700,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                height: 3,
                width: double.infinity,
                color: isActive ? _primaryColor : Colors.transparent,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildListItem(BuildContext context, ItemData item) { 
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const DonateScreen(),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.15),
                spreadRadius: 1,
                blurRadius: 5,
                offset: const Offset(0, 3), 
              ),
            ],
          ),
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Container(
                  width: 60,
                  height: 60,
                  color: _primaryColor,
                  child: const Center(
                    child: Icon(
                      Icons.camera_alt,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: _subTextColor,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // icon info
                        Icon(
                          Icons.monetization_on, 
                          color: _subTextColor,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: SizedBox(
                            height: 10, 
                            child: SliderTheme(
                              data: SliderThemeData(
                                trackHeight: 3.0, 
                                thumbShape: const RoundSliderThumbShape(
                                    enabledThumbRadius: 5.0), 
                                overlayShape: SliderComponentShape.noOverlay,
                                activeTrackColor: _primaryColor,
                                inactiveTrackColor:
                                    _primaryColor.withOpacity(0.3),
                              ),
                              child: Slider(
                                value: item.progressValue,
                                min: 0,
                                max: 1,
                                onChanged: (double value) {},
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 0),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100, 
      body: SafeArea(
        child: Column(
          children: [
            // Header: AppBar Kustom
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
              child: _buildAppBar(),
            ),
            const Divider(height: 1, thickness: 1, color: Colors.black12),

            // Tab Bar
            Container(
              color: Colors.white,
              child: Row(
                children: [
                  _buildTabItem("Option 1", 0),
                  _buildTabItem("Option 2", 1),
                  _buildTabItem("Option 3", 2),
                ],
              ),
            ),
            const Divider(height: 1, thickness: 1, color: Colors.black12),
            // Konten: List Item
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                itemCount: itemList.length,
                itemBuilder: (context, index) {
                  // Panggil _buildListItem dengan context
                  return _buildListItem(context, itemList[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}