import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/news_viewmodel.dart';
import '../widgets/article_card.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({Key? key}) : super(key: key);
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  bool _showSearchField = false;

  static const categories = <String?>[
    null, // no filter
    'business',
    'entertainment',
    'general',
    'health',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openFilterSheet() async {
    final vm = Provider.of<NewsViewModel>(context, listen: false);
    final selected = await showModalBottomSheet<String?>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        String? tmp = vm.selectedCategory;
        return StatefulBuilder(builder: (ctx, setState) {
          return Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Select category', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  SizedBox(height: 12),
                  ...[
                    {'k': null, 't': 'All'},
                    {'k': 'business', 't': 'Business'},
                    {'k': 'entertainment', 't': 'Entertainment'},
                    {'k': 'general', 't': 'General'},
                    {'k': 'health', 't': 'Health'},
                  ].map((m) {
                    final key = m['k'] as String?;
                    final title = m['t'] as String;
                    final selectedNow = key == tmp;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: OutlinedButton(
                        onPressed: () => setState(() => tmp = key),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: selectedNow ? Colors.indigo : null,
                          foregroundColor: selectedNow ? Colors.white : Colors.black,
                          side: BorderSide(color: Colors.indigo),
                          minimumSize: Size(double.infinity, 48),
                        ),
                        child: Text(title),
                      ),
                    );
                  }).toList(),
                  SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => Navigator.of(ctx).pop(tmp),
                    child: Container(padding: EdgeInsets.symmetric(vertical: 12, horizontal: 18), child: Text('Apply')),
                  ),
                ],
              ),
            ),
          );
        });
      },
    );

    if (selected != null || selected == null) {
      // user applied (selected can be null meaning All)
      await Provider.of<NewsViewModel>(context, listen: false).applyCategory(selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<NewsViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('News', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        elevation: 0,
        toolbarHeight: 100,
        backgroundColor: Colors.indigo[900],
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: _openFilterSheet,
            tooltip: 'Filters',
          ),
          IconButton(
            icon: Icon(_showSearchField ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                _showSearchField = !_showSearchField;
                if (!_showSearchField) {
                  _searchController.clear();
                }
              });
            },
          ),
          SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          if (_showSearchField) Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: 'Search',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    ),
                    onSubmitted: (_) => _doSearch(),
                  ),
                ),
                SizedBox(width: 8),
                IconButton(
                  icon: Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                  },
                ),
                ElevatedButton(
                  onPressed: _doSearch,
                  child: Text('Search'),
                )
              ],
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => vm.refresh(),
              child: vm.isLoading
                  ? ListView.separated(
                physics: AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                itemBuilder: (_, __) => SizedBox(
                  height: 100,
                  child: Card(margin: EdgeInsets.zero, color: Colors.white, child: Center(child: CircularProgressIndicator())),
                ),
                separatorBuilder: (_, __) => SizedBox(height: 12),
                itemCount: 6,
              )
                  : vm.articles.isEmpty
                  ? ListView(
                physics: AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(height: 40),
                  Center(
                    child: Column(
                      children: [
                        if (vm.errorMessage != null) Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24),
                          child: Text('Error: ${vm.errorMessage}', textAlign: TextAlign.center),
                        ),
                        SizedBox(height: 20),
                        Text('No Results Found', style: TextStyle(fontSize: 18)),
                      ],
                    ),
                  ),
                ],
              )
                  : ListView.separated(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                itemCount: vm.articles.length,
                separatorBuilder: (_, __) => SizedBox(height: 12),
                itemBuilder: (ctx, idx) {
                  final a = vm.articles[idx];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => DetailsScreen(article: a)));
                    },
                    child: ArticleCard(article: a),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: vm.isOffline
          ? FloatingActionButton.extended(
        icon: Icon(Icons.wifi_off),
        label: Text('Offline'),
        onPressed: () {},
      )
          : null,
    );
  }

  void _doSearch() {
    final text = _searchController.text.trim();
    Provider.of<NewsViewModel>(context, listen: false).search(text);
    FocusScope.of(context).unfocus();
  }
}
