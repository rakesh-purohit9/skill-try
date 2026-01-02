import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../core/theme/theme.dart';
import '../../widgets/widgets.dart';

/// Date ideas browsing screen with categories.
class IdeasScreen extends StatefulWidget {
  const IdeasScreen({super.key});

  @override
  State<IdeasScreen> createState() => _IdeasScreenState();
}

class _IdeasScreenState extends State<IdeasScreen> {
  int _selectedCategory = 0;
  final Set<int> _savedIdeas = {};

  final List<String> _categories = [
    'All',
    'Movies',
    'Games',
    'Cook',
    'Talk',
    'Adventure',
  ];

  final List<_DateIdea> _featuredIdeas = [
    _DateIdea(
      id: 0,
      title: 'Stargazing Video Call',
      category: 'Adventure',
      duration: '1-2 hours',
      saveCount: 234,
      description: 'Both go outside at night and stargaze together while on a video call.',
    ),
    _DateIdea(
      id: 1,
      title: 'Virtual Museum Tour',
      category: 'Adventure',
      duration: '1-2 hours',
      saveCount: 189,
      description: 'Explore world-famous museums together from home.',
    ),
  ];

  final List<_DateIdea> _popularIdeas = [
    _DateIdea(
      id: 2,
      title: 'Movie Marathon',
      category: 'Movies',
      duration: '3+ hours',
      saveCount: 567,
      description: 'Pick a trilogy or series and watch it together.',
    ),
    _DateIdea(
      id: 3,
      title: 'Online Escape Room',
      category: 'Games',
      duration: '1 hour',
      saveCount: 423,
      description: 'Solve puzzles together in a virtual escape room.',
    ),
    _DateIdea(
      id: 4,
      title: 'Cooking Challenge',
      category: 'Cook',
      duration: '1-2 hours',
      saveCount: 312,
      description: 'Cook the same recipe together and compare results.',
    ),
    _DateIdea(
      id: 5,
      title: 'Book Club for Two',
      category: 'Talk',
      duration: '1 hour',
      saveCount: 198,
      description: 'Read the same book and discuss it together.',
    ),
  ];

  final List<_DateIdea> _quickIdeas = [
    _DateIdea(
      id: 6,
      title: '20 Questions Game',
      category: 'Games',
      duration: '15-30 min',
      saveCount: 445,
      description: 'Take turns asking each other 20 questions.',
    ),
    _DateIdea(
      id: 7,
      title: 'Spotify Blend',
      category: 'Talk',
      duration: '15-30 min',
      saveCount: 378,
      description: 'Create a shared playlist and listen together.',
    ),
    _DateIdea(
      id: 8,
      title: 'Would You Rather',
      category: 'Games',
      duration: '15-30 min',
      saveCount: 289,
      description: 'Fun hypothetical questions to learn about each other.',
    ),
  ];

  void _toggleSave(int id) {
    setState(() {
      if (_savedIdeas.contains(id)) {
        _savedIdeas.remove(id);
      } else {
        _savedIdeas.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bgPrimary,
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
                      'Date Ideas',
                      style: AppTypography.headingLg(color: context.textPrimary),
                    ),
                    AppIconButton(
                      icon: PhosphorIconsDuotone.magnifyingGlass,
                      size: AppIconButtonSize.small,
                      tooltip: 'Search',
                      onPressed: () {
                        // Show search
                      },
                    ),
                  ],
                ),
              ),
            ),

            // Category tabs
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

            // Featured section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space5,
                ),
                child: Text(
                  'Featured',
                  style: AppTypography.headingSm(color: context.textPrimary),
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.space3),
            ),

            // Featured carousel
            SliverToBoxAdapter(
              child: SizedBox(
                height: 240,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.space5,
                  ),
                  itemCount: _featuredIdeas.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(width: AppSpacing.space4),
                  itemBuilder: (context, index) {
                    final idea = _featuredIdeas[index];
                    return SizedBox(
                      width: 280,
                      child: DateIdeaCard(
                        title: idea.title,
                        category: idea.category,
                        duration: idea.duration,
                        saveCount: idea.saveCount,
                        isSaved: _savedIdeas.contains(idea.id),
                        onTap: () => _showIdeaDetail(idea),
                        onSave: () => _toggleSave(idea.id),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.space8),
            ),

            // Popular section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space5,
                ),
                child: Text(
                  'Popular This Week',
                  style: AppTypography.headingSm(color: context.textPrimary),
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.space3),
            ),

            // Popular horizontal scroll
            SliverToBoxAdapter(
              child: SizedBox(
                height: 200,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.space5,
                  ),
                  itemCount: _popularIdeas.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(width: AppSpacing.space3),
                  itemBuilder: (context, index) {
                    final idea = _popularIdeas[index];
                    return SizedBox(
                      width: 160,
                      child: _CompactIdeaCard(
                        idea: idea,
                        isSaved: _savedIdeas.contains(idea.id),
                        onTap: () => _showIdeaDetail(idea),
                        onSave: () => _toggleSave(idea.id),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.space8),
            ),

            // Quick & Easy section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space5,
                ),
                child: Text(
                  'Quick & Easy (Under 30 min)',
                  style: AppTypography.headingSm(color: context.textPrimary),
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.space3),
            ),

            // Quick ideas horizontal scroll
            SliverToBoxAdapter(
              child: SizedBox(
                height: 200,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.space5,
                  ),
                  itemCount: _quickIdeas.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(width: AppSpacing.space3),
                  itemBuilder: (context, index) {
                    final idea = _quickIdeas[index];
                    return SizedBox(
                      width: 160,
                      child: _CompactIdeaCard(
                        idea: idea,
                        isSaved: _savedIdeas.contains(idea.id),
                        onTap: () => _showIdeaDetail(idea),
                        onSave: () => _toggleSave(idea.id),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.space8),
            ),

            // Suggest idea CTA
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space5,
                ),
                child: GestureDetector(
                  onTap: () {
                    AppToast.info(context, 'Thanks for the interest! Coming soon.');
                  },
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.space4),
                    decoration: BoxDecoration(
                      color: AppColors.primary50,
                      borderRadius: AppSpacing.borderRadiusLg,
                      border: Border.all(
                        color: AppColors.primary200,
                        style: BorderStyle.solid,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          PhosphorIconsDuotone.lightbulb,
                          color: AppColors.primary500,
                        ),
                        const SizedBox(width: AppSpacing.space2),
                        Text(
                          "Have an idea we're missing? Share it!",
                          style: AppTypography.bodySm(
                            color: AppColors.primary700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.space10),
            ),
          ],
        ),
      ),
    );
  }

  void _showIdeaDetail(_DateIdea idea) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _IdeaDetailSheet(
        idea: idea,
        isSaved: _savedIdeas.contains(idea.id),
        onSave: () => _toggleSave(idea.id),
      ),
    );
  }
}

class _DateIdea {
  final int id;
  final String title;
  final String category;
  final String duration;
  final int saveCount;
  final String description;

  _DateIdea({
    required this.id,
    required this.title,
    required this.category,
    required this.duration,
    required this.saveCount,
    required this.description,
  });
}

class _CompactIdeaCard extends StatelessWidget {
  final _DateIdea idea;
  final bool isSaved;
  final VoidCallback? onTap;
  final VoidCallback? onSave;

  const _CompactIdeaCard({
    required this.idea,
    required this.isSaved,
    this.onTap,
    this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return BaseCard(
      onTap: onTap,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image placeholder
          Container(
            height: 100,
            decoration: BoxDecoration(
              color: AppColors.primary100,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppSpacing.radiusLg),
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    _getCategoryIcon(idea.category),
                    size: 40,
                    color: AppColors.primary300,
                  ),
                ),
                // Save button
                Positioned(
                  top: AppSpacing.space2,
                  right: AppSpacing.space2,
                  child: GestureDetector(
                    onTap: onSave,
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: context.bgSecondary.withValues(alpha: 0.9),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isSaved ? Icons.favorite : Icons.favorite_border,
                        size: 14,
                        color: isSaved
                            ? AppColors.secondary500
                            : context.textSecondary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(AppSpacing.space3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  idea.title,
                  style: AppTypography.bodySm(color: context.textPrimary)
                      .copyWith(fontWeight: FontWeight.w600),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.space1),
                Text(
                  '⏱ ${idea.duration}',
                  style: AppTypography.caption(color: context.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Movies':
        return PhosphorIconsDuotone.filmSlate;
      case 'Games':
        return PhosphorIconsDuotone.gameController;
      case 'Cook':
        return PhosphorIconsDuotone.cookingPot;
      case 'Talk':
        return PhosphorIconsDuotone.chatCircle;
      case 'Adventure':
        return PhosphorIconsDuotone.compass;
      default:
        return PhosphorIconsDuotone.heart;
    }
  }
}

class _IdeaDetailSheet extends StatelessWidget {
  final _DateIdea idea;
  final bool isSaved;
  final VoidCallback onSave;

  const _IdeaDetailSheet({
    required this.idea,
    required this.isSaved,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.7,
      ),
      decoration: BoxDecoration(
        color: context.bgSecondary,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusXl),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.space4),
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: context.textTertiary,
                borderRadius: AppSpacing.borderRadiusFull,
              ),
            ),
          ),

          // Image
          Container(
            height: 160,
            width: double.infinity,
            margin: const EdgeInsets.all(AppSpacing.space5),
            decoration: BoxDecoration(
              color: AppColors.primary100,
              borderRadius: AppSpacing.borderRadiusLg,
            ),
            child: Center(
              child: Icon(
                PhosphorIconsDuotone.heart,
                size: 64,
                color: AppColors.primary300,
              ),
            ),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category & duration
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.space3,
                        vertical: AppSpacing.space1,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary100,
                        borderRadius: AppSpacing.borderRadiusFull,
                      ),
                      child: Text(
                        idea.category,
                        style: AppTypography.caption(
                          color: AppColors.primary700,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.space2),
                    Text(
                      '⏱ ${idea.duration}',
                      style: AppTypography.caption(color: context.textSecondary),
                    ),
                    const Spacer(),
                    Text(
                      '❤️ ${idea.saveCount}',
                      style: AppTypography.caption(color: context.textSecondary),
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.space3),

                // Title
                Text(
                  idea.title,
                  style: AppTypography.headingLg(color: context.textPrimary),
                ),

                const SizedBox(height: AppSpacing.space3),

                // Description
                Text(
                  idea.description,
                  style: AppTypography.bodyMd(color: context.textSecondary),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.space6),

          // Actions
          Padding(
            padding: const EdgeInsets.all(AppSpacing.space5),
            child: Row(
              children: [
                Expanded(
                  child: SecondaryButton(
                    label: isSaved ? 'Saved' : 'Save',
                    leadingIcon:
                        isSaved ? Icons.favorite : Icons.favorite_border,
                    onPressed: onSave,
                  ),
                ),
                const SizedBox(width: AppSpacing.space3),
                Expanded(
                  child: PrimaryButton(
                    label: 'Schedule',
                    leadingIcon: PhosphorIconsDuotone.calendarPlus,
                    onPressed: () {
                      Navigator.of(context).pop();
                      AppToast.success(context, 'Opening scheduler...');
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
