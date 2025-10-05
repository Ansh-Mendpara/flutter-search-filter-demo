import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: SearchList()));

class SearchList extends StatefulWidget {
  const SearchList({super.key});

  @override
  State<SearchList> createState() => _SearchListState();
}

class _SearchListState extends State<SearchList> {
  List<String> allItems = [
    'Apple',
    'Banana',
    'Orange',
    'Mango',
    'Grapes',
    'Pineapple',
    'Strawberry',
    'Watermelon',
    'Papaya',
    'Guava',
    'Kiwi',
    'Blueberry',
    'Cherry',
    'Peach',
    'Pear',
    'Pomegranate',
    'Lemon',
    'Coconut',
    'Lychee',
    'Dragon Fruit',
    'Apricot',
    'Plum',
    'Raspberry',
    'Blackberry',
    'Cantaloupe',
    'Fig',
    'Starfruit',
    'Mulberry',
    'Tangerine',
    'Jackfruit',
  ];

  List<String> filteredItems = [];

  @override
  void initState() {
    super.initState();
    filteredItems = allItems;
  }

  void _filter(String query) {
    setState(() {
      filteredItems = allItems
          .where((item) => item.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Filter')),
      body: Column(
        children: [
          TextField(
            decoration: const InputDecoration(
              hintText: 'Search...',
              contentPadding: EdgeInsets.all(8),
            ),
            onChanged: _filter,
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredItems.length,
              itemBuilder: (_, i) => ListTile(title: Text(filteredItems[i])),
            ),
          ),
        ],
      ),
    );
  }
}
