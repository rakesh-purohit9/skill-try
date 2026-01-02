import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../core/theme/theme.dart';
import '../../widgets/widgets.dart';

/// Bucket list / shared dreams screen.
class BucketListScreen extends StatefulWidget {
  const BucketListScreen({super.key});

  @override
  State<BucketListScreen> createState() => _BucketListScreenState();
}

class _BucketListScreenState extends State<BucketListScreen> {
  int _selectedCategory = 0;

  final List<String> _categories = [
    'All',
    'Travel',
    'Food',
    'Activities',
    'Milestones',
  ];

  final List<_BucketListItem> _items = [
    _BucketListItem(
      id: 0,
      title: 'Watch northern lights',
      category: 'Travel',
      addedBy: 'you',
      isCompleted: false,
    ),
    _BucketListItem(
      id: 1,
      title: 'Cook paella together',
      category: 'Food',
      addedBy: 'them',
      isCompleted: false,
    ),
    _BucketListItem(
      id: 2,
      title: 'Visit Tokyo',
      category: 'Travel',
      addedBy: 'you',
      isCompleted: false,
    ),
    _BucketListItem(
      id: 3,
      title: 'Learn to dance salsa',
      category: 'Activities',
      addedBy: 'them',
      isCompleted: false,
    ),
    _BucketListItem(
      id: 4,
      title: 'Run a 5K together',
      category: 'Activities',
      addedBy: 'you',
      isCompleted: false,
    ),
    _BucketListItem(
      id: 5,
      title: 'First video call',
      category: 'Milestones',
      addedBy: 'you',
      isCompleted: true,
      completedAt: DateTime(2024, 11, 12),
    ),
    _BucketListItem(
      id: 6,
      title: 'Meet in person',
      category: 'Milestones',
      addedBy: 'them',
      isCompleted: true,
      completedAt: DateTime(2024, 10, 5),
    ),
    _BucketListItem(
      id: 7,
      title: 'First trip together',
      category: 'Travel',
      addedBy: 'you',
      isCompleted: true,
      completedAt: DateTime(2024, 12, 15),
    ),
  ];

  List<_BucketListItem> get _filteredItems {
    if (_selectedCategory == 0) return _items;
    final category = _categories[_selectedCategory];
    return _items.where((item) => item.category == category).toList();
  }

  List<_BucketListItem> get _todoItems =>
      _filteredItems.where((item) => !item.isCompleted).toList();

  List<_BucketListItem> get _completedItems =>
      _filteredItems.where((item) => item.isCompleted).toList();

  int get _completedCount => _items.where((item) => item.isCompleted).length;
  double get _progressPercent => _completedCount / _items.length;

  void _toggleComplete(int id) {
    setState(() {
      final index = _items.indexWhere((item) => item.id == id);
      if (index != -1) {
        _items[index] = _items[index].copyWith(
          isCompleted: !_items[index].isCompleted,
          completedAt: !_items[index].isCompleted ? DateTime.now() : null,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bgPrimary,
      floatingActionButton: AppFloatingActionButton(
        icon: Icons.add,
        tooltip: 'Add Dream',
        onPressed: () => _showAddItemSheet(context),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.space5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Our Dreams',
                      style: AppTypography.headingLg(color: context.textPrimary),
                    ),
                  ],
                ),
              ),
            ),

            // Progress card
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space5,
                ),
                child: BaseCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${_items.length} dreams',
                            style: AppTypography.bodySm(
                              color: context.textSecondary,
                            ),
                          ),
                          Text(
                            '$_completedCount completed',
                            style: AppTypography.bodySm(
                              color: context.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.space3),
                      AppProgressBar(
                        value: _progressPercent,
                        showPercentage: true,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.space4),
            ),

            // Category filter
            SliverToBoxAdapter(
              child: AppTabBar(
                tabs: _categories,
                selectedIndex: _selectedCategory,
                onTap: (index) => setState(() => _selectedCategory = index),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.space6),
            ),

            // To Do section
            if (_todoItems.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.space5,
                  ),
                  child: Text(
                    'To Do',
                    style: AppTypography.headingSm(color: context.textPrimary),
                  ),
                ),
              ),
              const SliverToBoxAdapter(
                child: SizedBox(height: AppSpacing.space3),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space5,
                ),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final item = _todoItems[index];
                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: AppSpacing.space3,
                        ),
                        child: BucketListItemCard(
                          title: item.title,
                          category: _getCategoryEmoji(item.category) +
                              ' ' +
                              item.category,
                          addedBy: 'Added by ${item.addedBy}',
                          isCompleted: item.isCompleted,
                          onToggle: () => _toggleComplete(item.id),
                        ),
                      );
                    },
                    childCount: _todoItems.length,
                  ),
                ),
              ),
            ],

            // Completed section
            if (_completedItems.isNotEmpty) ...[
              const SliverToBoxAdapter(
                child: SizedBox(height: AppSpacing.space6),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.space5,
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Completed',
                        style: AppTypography.headingSm(
                          color: context.textPrimary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.space2),
                      Text(
                        '🎉',
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),
              const SliverToBoxAdapter(
                child: SizedBox(height: AppSpacing.space3),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space5,
                ),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final item = _completedItems[index];
                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: AppSpacing.space3,
                        ),
                        child: BucketListItemCard(
                          title: item.title,
                          category: item.category,
                          addedBy: 'Added by ${item.addedBy}',
                          isCompleted: item.isCompleted,
                          completedAt: item.completedAt,
                          onToggle: () => _toggleComplete(item.id),
                        ),
                      );
                    },
                    childCount: _completedItems.length,
                  ),
                ),
              ),
            ],

            // Empty state
            if (_filteredItems.isEmpty)
              SliverFillRemaining(
                child: EmptyStates.noBucketListItems(
                  onAdd: () => _showAddItemSheet(context),
                ),
              ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.space20),
            ),
          ],
        ),
      ),
    );
  }

  String _getCategoryEmoji(String category) {
    switch (category) {
      case 'Travel':
        return '🌍';
      case 'Food':
        return '🍳';
      case 'Activities':
        return '🎯';
      case 'Milestones':
        return '✨';
      default:
        return '⭐';
    }
  }

  void _showAddItemSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _AddBucketItemSheet(
        categories: _categories.sublist(1), // Exclude 'All'
        onAdd: (title, category) {
          setState(() {
            _items.insert(
              0,
              _BucketListItem(
                id: _items.length,
                title: title,
                category: category,
                addedBy: 'you',
                isCompleted: false,
              ),
            );
          });
        },
      ),
    );
  }
}

class _BucketListItem {
  final int id;
  final String title;
  final String category;
  final String addedBy;
  final bool isCompleted;
  final DateTime? completedAt;

  _BucketListItem({
    required this.id,
    required this.title,
    required this.category,
    required this.addedBy,
    required this.isCompleted,
    this.completedAt,
  });

  _BucketListItem copyWith({
    int? id,
    String? title,
    String? category,
    String? addedBy,
    bool? isCompleted,
    DateTime? completedAt,
  }) {
    return _BucketListItem(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      addedBy: addedBy ?? this.addedBy,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt,
    );
  }
}

class _AddBucketItemSheet extends StatefulWidget {
  final List<String> categories;
  final Function(String title, String category) onAdd;

  const _AddBucketItemSheet({
    required this.categories,
    required this.onAdd,
  });

  @override
  State<_AddBucketItemSheet> createState() => _AddBucketItemSheetState();
}

class _AddBucketItemSheetState extends State<_AddBucketItemSheet> {
  final _titleController = TextEditingController();
  String _selectedCategory = 'Travel';

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.categories.first;
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_titleController.text.trim().isEmpty) return;
    widget.onAdd(_titleController.text.trim(), _selectedCategory);
    Navigator.of(context).pop();
    AppToast.success(context, 'Dream added! ✨');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.bgSecondary,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXl),
        ),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
          left: AppSpacing.space5,
          right: AppSpacing.space5,
          top: AppSpacing.space4,
          bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.space6,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Drag handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: context.textTertiary,
                  borderRadius: AppSpacing.borderRadiusFull,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.space4),

            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Add a Dream',
                  style: AppTypography.headingLg(color: context.textPrimary),
                ),
                AppIconButton(
                  icon: Icons.close,
                  size: AppIconButtonSize.small,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.space6),

            // Title input
            AppTextField(
              label: "What's your dream?",
              hint: 'Watch the sunrise in Santorini...',
              controller: _titleController,
            ),
            const SizedBox(height: AppSpacing.space5),

            // Category selector
            Text(
              'Category',
              style: AppTypography.bodySm(color: context.textSecondary),
            ),
            const SizedBox(height: AppSpacing.space2),
            Wrap(
              spacing: AppSpacing.space2,
              runSpacing: AppSpacing.space2,
              children: widget.categories.map((category) {
                final isSelected = category == _selectedCategory;
                return GestureDetector(
                  onTap: () => setState(() => _selectedCategory = category),
                  child: AnimatedContainer(
                    duration: AppAnimations.fast,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.space4,
                      vertical: AppSpacing.space2,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary500
                          : context.bgTertiary,
                      borderRadius: AppSpacing.borderRadiusFull,
                    ),
                    child: Text(
                      category,
                      style: AppTypography.bodySm(
                        color: isSelected ? Colors.white : context.textPrimary,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.space8),

            // Submit button
            PrimaryButton(
              label: 'Add Dream',
              leadingIcon: PhosphorIconsDuotone.sparkle,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
