import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../products/cubit/product_cubit.dart';

class FilterBar extends StatelessWidget {
  const FilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      buildWhen: (p, c) =>
          p.categories != c.categories ||
          p.selectedCategory != c.selectedCategory ||
          p.sortBy != c.sortBy,
      builder: (context, state) {
        return Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(child: CategoryDropdown(state: state)),
              const SizedBox(width: 12),
              Expanded(child: SortDropdown(state: state)),
              IconButton(
                icon: const Icon(Icons.filter_list),
                onPressed: () => _showRatingFilter(context, state),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showRatingFilter(BuildContext context, ProductState state) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        double tempRating = state.minRating;

        return AlertDialog(
          title: const Text('Filter by Rating'),
          content: StatefulBuilder(
            builder: (context, setStateDialog) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Minimum Rating: ${tempRating.toStringAsFixed(1)}'),
                  Slider(
                    value: tempRating,
                    min: 0,
                    max: 5,
                    divisions: 10,
                    onChanged: (v) => setStateDialog(() => tempRating = v),
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                context.read<ProductCubit>().filterByRating(0);
                Navigator.pop(dialogContext);
              },
              child: const Text('Clear'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                context.read<ProductCubit>().filterByRating(tempRating);
                Navigator.pop(dialogContext);
              },
              child: const Text('Apply'),
            ),
          ],
        );
      },
    );
  }
}

class CategoryDropdown extends StatelessWidget {
  final ProductState state;

  const CategoryDropdown({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      isExpanded: true,
      initialValue : state.selectedCategory,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      items: state.categories
          .map((cat) => DropdownMenuItem(
                value: cat,
                child: Text(cat, style: const TextStyle(fontSize: 14), overflow: TextOverflow.ellipsis),
              ))
          .toList(),
      onChanged: (value) {
        if (value != null) {
          context.read<ProductCubit>().filterByCategory(value);
        }
      },
    );
  }
}

class SortDropdown extends StatelessWidget {
  final ProductState state;

  const SortDropdown({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      isExpanded: true,
      initialValue: state.sortBy,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      items: const [
        DropdownMenuItem(
          value: 'none',
          child: Text('Sort By', style: TextStyle(fontSize: 14)),
        ),
        DropdownMenuItem(
          value: 'price_asc',
          child: Text('Price ↑', style: TextStyle(fontSize: 14)),
        ),
        DropdownMenuItem(
          value: 'price_desc',
          child: Text('Price ↓', style: TextStyle(fontSize: 14)),
        ),
        DropdownMenuItem(
          value: 'rating_asc',
          child: Text('Rating ↑', style: TextStyle(fontSize: 14)),
        ),
        DropdownMenuItem(
          value: 'rating_desc',
          child: Text('Rating ↓', style: TextStyle(fontSize: 14)),
        ),
      ],
      onChanged: (value) {
        if (value != null) {
          context.read<ProductCubit>().sortProducts(value);
        }
      },
    );
  }
}
