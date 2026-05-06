import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/tiffin_provider_list_provider.dart';
import '../../widgets/cards/provider_card.dart';
import '../../widgets/empty_states/app_empty_state.dart';
import '../../widgets/loaders/app_inline_loader.dart';

class ProviderListScreen extends StatefulWidget {
  const ProviderListScreen({super.key});

  @override
  State<ProviderListScreen> createState() => _ProviderListScreenState();
}

class _ProviderListScreenState extends State<ProviderListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Tiffin Providers'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<TiffinProviderListProvider>().retry();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search & Filter Panel
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: (val) {
                context.read<TiffinProviderListProvider>().searchProviders(val);
              },
              decoration: InputDecoration(
                hintText: 'Search kitchen name, area or food type...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    context.read<TiffinProviderListProvider>().searchProviders('');
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          
          Expanded(
            child: Consumer<TiffinProviderListProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading) {
                  return const Center(child: AppInlineLoader());
                }

                if (provider.errorMessage != null) {
                  return AppEmptyState(
                    title: 'Error Loading Providers',
                    message: provider.errorMessage!,
                    onAction: () => provider.retry(),
                    actionLabel: 'Retry',
                  );
                }

                final list = provider.filteredProviders;
                if (list.isEmpty) {
                  return AppEmptyState(
                    title: 'No Providers Found',
                    message: 'Try clearing filters or trying another search term.',
                    onAction: () {
                      _searchController.clear();
                      provider.clearFilters();
                    },
                    actionLabel: 'Clear Filters',
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final p = list[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: ProviderCard(
                        provider: p,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            '/provider_detail',
                            arguments: p.id,
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
