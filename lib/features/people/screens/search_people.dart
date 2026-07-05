import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/router/route_names.dart';
import '../widgets/filter_chip.dart';
import '../widgets/person_card.dart';
import '../widgets/search_bar.dart';

class SearchPeopleScreen extends StatefulWidget {
  const SearchPeopleScreen({super.key});

  @override
  State<SearchPeopleScreen> createState() => _SearchPeopleScreenState();
}

class _SearchPeopleScreenState extends State<SearchPeopleScreen> {
  String selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search People'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSizes.p24),
            child: Column(
              children: [
                const PeopleSearchBar(hintText: 'Search by name, location...'),
                const SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: ['All', 'Children', 'Adults', 'Elderly', 'Missing', 'Found'].map((filter) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: PeopleFilterChip(
                          label: filter,
                          isSelected: selectedFilter == filter,
                          onTap: () => setState(() => selectedFilter = filter),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(AppSizes.p24),
              itemCount: 3,
              itemBuilder: (context, index) {
                return PersonCard(
                  name: 'Person Name $index',
                  status: index % 2 == 0 ? 'Missing' : 'Found',
                  location: 'Area $index, Delhi',
                  timeAgo: '${index + 1}h ago',
                  isMissing: index % 2 == 0,
                  onTap: () => context.push(RouteNames.personDetails),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
