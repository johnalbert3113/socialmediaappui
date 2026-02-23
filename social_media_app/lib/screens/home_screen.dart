// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/sample_data.dart';
import '../theme/app_theme.dart';
import '../widgets/post_card.dart';
import '../widgets/story_bubble.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.background.withOpacity(0.95),
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                        color: AppColors.border.withOpacity(0.5), width: 1),
                  ),
                ),
              ),
            ),
            title: Row(
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Anime App',
                        style: GoogleFonts.spaceGrotesk(
                          color: AppColors.text,
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -1,
                        ),
                      ),
                      TextSpan(
                        text: '.',
                        style: GoogleFonts.spaceGrotesk(
                          color: AppColors.accent,
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Icon(Icons.notifications_none_rounded,
                      color: AppColors.text, size: 20),
                ),
                onPressed: () {},
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: CircleAvatar(
                  radius: 18,
                  backgroundImage: const NetworkImage(
                    'https://i.pravatar.cc/150?img=5',
                  ),
                ),
              ),
            ],
          ),

          // Stories
          SliverToBoxAdapter(
            child: Container(
              height: 110,
              margin: const EdgeInsets.only(top: 16),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 16),
                itemCount: sampleStories.length,
                itemBuilder: (ctx, i) => StoryBubble(
                  story: sampleStories[i],
                  isFirst: i == 0,
                ),
              ),
            ),
          ),

          // Trending chips
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
              child: Row(
                children: [
                  Text(
                    'Trending',
                    style: GoogleFonts.spaceGrotesk(
                      color: AppColors.textSub,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(width: 12),
                  _TrendChip(label: 'All', active: true),
                  _TrendChip(label: 'Design'),
                  _TrendChip(label: 'Dev'),
                  _TrendChip(label: 'Art'),
                ],
              ),
            ),
          ),

          // Posts
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (ctx, i) => PostCard(post: samplePosts[i]),
              childCount: samplePosts.length,
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }
}

class _TrendChip extends StatelessWidget {
  final String label;
  final bool active;

  const _TrendChip({required this.label, this.active = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: active ? AppColors.accent : AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: active ? AppColors.accent : AppColors.border,
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.spaceGrotesk(
          color: active ? Colors.white : AppColors.textSub,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}