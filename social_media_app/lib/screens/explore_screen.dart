// lib/screens/explore_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final List<Map<String, dynamic>> _dragonBallMembers = [
    {
      'name': 'Goku',
      'image': 'https://static.wikia.nocookie.net/dragonball/images/5/5b/Goku_Dragon_Ball_GT.png',
      'color': const Color(0xFFFF6B00),
      'badge': 'SSJ Blue',
    },
    {
      'name': 'Vegeta',
      'image': 'https://static.wikia.nocookie.net/dragonball/images/8/8a/Vegeta.png',
      'color': const Color(0xFF7B2FBE),
      'badge': 'Ultra Ego',
    },
    {
      'name': 'Gohan',
      'image': 'https://static.wikia.nocookie.net/dragonball/images/2/2e/Gohan.png',
      'color': const Color(0xFF3B82F6),
      'badge': 'Beast',
    },
    {
      'name': 'Piccolo',
      'image': 'https://static.wikia.nocookie.net/dragonball/images/5/51/Piccolo_DB_Anime.png',
      'color': const Color(0xFF15803D),
      'badge': 'Orange',
    },
    {
      'name': 'Trunks',
      'image': 'https://static.wikia.nocookie.net/dragonball/images/7/79/Trunks_%28Dragon_Ball%29.png',
      'color': const Color(0xFF9333EA),
      'badge': 'Future',
    },
    {
      'name': 'Frieza',
      'image': 'https://static.wikia.nocookie.net/dragonball/images/5/52/Frieza.png',
      'color': const Color(0xFF6B21A8),
      'badge': 'Black',
    },
    {
      'name': 'Krillin',
      'image': 'https://static.wikia.nocookie.net/dragonball/images/5/5d/Krillin.png',
      'color': const Color(0xFFF59E0B),
      'badge': null,
    },
    {
      'name': 'Cell',
      'image': 'https://static.wikia.nocookie.net/dragonball/images/6/6e/Cell_%28Dragon_Ball%29.png',
      'color': const Color(0xFF16A34A),
      'badge': 'Perfect',
    },
    {
      'name': 'Bulma',
      'image': 'https://static.wikia.nocookie.net/dragonball/images/e/ec/Bulma_%28Dragon_Ball%29.png',
      'color': const Color(0xFF0EA5E9),
      'badge': null,
    },
    {
      'name': 'Beerus',
      'image': 'https://static.wikia.nocookie.net/dragonball/images/4/4e/Beerus_Portrait.png',
      'color': const Color(0xFF7C3AED),
      'badge': 'GoD',
    },
    {
      'name': 'Broly',
      'image': 'https://static.wikia.nocookie.net/dragonball/images/d/d5/BrolyDBS.png',
      'color': const Color(0xFF166534),
      'badge': 'Legendary',
    },
    {
      'name': 'Android 18',
      'image': 'https://static.wikia.nocookie.net/dragonball/images/d/d4/Android18Artwork.png',
      'color': const Color(0xFF0EA5E9),
      'badge': 'Cyborg',
    },
  ];

  // Emoji fallbacks per character in case image fails
  final List<String> _emojiFallbacks = [
    '🌀','👑','🔮','🟢','⚔','💀','🥋','🧬','💙','😼','💚','⚡'
  ];

  final List<Map<String, dynamic>> _trending = [
    {'tag': '#DragonBallZ',    'posts': '198.4k posts', 'color': AppColors.accent},
    {'tag': '#SuperSaiyan',    'posts': '87.1k posts',  'color': const Color(0xFFFFD700)},
    {'tag': '#Kamehameha',     'posts': '54.9k posts',  'color': const Color(0xFF00D4FF)},
    {'tag': '#VegetaArmy',     'posts': '42.6k posts',  'color': AppColors.purple},
    {'tag': '#GohanPeak',      'posts': '31.2k posts',  'color': AppColors.lime},
    {'tag': '#DragonBallSuper','posts': '76.7k posts',  'color': AppColors.accent},
  ];

  final List<Map<String, dynamic>> _suggestedUsers = [
    {'name': 'Son Goku',     'handle': '@kakarot_goku',       'avatar': 'https://api.dicebear.com/7.x/adventurer/png?seed=goku&backgroundColor=FFB347',   'followers': '2.1M'},
    {'name': 'Vegeta',       'handle': '@prince_vegeta',      'avatar': 'https://api.dicebear.com/7.x/adventurer/png?seed=vegeta&backgroundColor=4a0e8f', 'followers': '1.8M'},
    {'name': 'Bulma Briefs', 'handle': '@bulma.capsule',      'avatar': 'https://api.dicebear.com/7.x/adventurer/png?seed=bulma&backgroundColor=5599ff',  'followers': '980k'},
    {'name': 'Piccolo',      'handle': '@demon_king_piccolo', 'avatar': 'https://api.dicebear.com/7.x/adventurer/png?seed=piccolo&backgroundColor=2d8a4e','followers': '740k'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── Header + Search ──────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mag Explore KAAA',
                      style: GoogleFonts.spaceGrotesk(
                        color: AppColors.text,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search_rounded, color: AppColors.textSub, size: 20),
                          const SizedBox(width: 12),
                          Text(
                            'Search people, tags, posts...',
                            style: GoogleFonts.spaceGrotesk(color: AppColors.textSub, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Dragon Ball Characters Grid ──────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '🐉 Dragon Ball Characters',
                      style: GoogleFonts.spaceGrotesk(
                        color: AppColors.text,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 0.75,
                      ),
                      itemCount: _dragonBallMembers.length,
                      itemBuilder: (ctx, i) {
                        final member = _dragonBallMembers[i];
                        final color = member['color'] as Color;
                        final badge = member['badge'] as String?;
                        final emoji = _emojiFallbacks[i];

                        return ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              // Background gradient
                              Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      color.withOpacity(0.25),
                                      color.withOpacity(0.5),
                                    ],
                                  ),
                                ),
                              ),

                              // Character image with emoji fallback
                              Image.network(
                                member['image'] as String,
                                fit: BoxFit.cover,
                                loadingBuilder: (ctx, child, progress) {
                                  if (progress == null) return child;
                                  return Container(
                                    color: color.withOpacity(0.2),
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        value: progress.expectedTotalBytes != null
                                            ? progress.cumulativeBytesLoaded /
                                            progress.expectedTotalBytes!
                                            : null,
                                        color: color,
                                        strokeWidth: 2,
                                      ),
                                    ),
                                  );
                                },
                                errorBuilder: (_, __, ___) => Container(
                                  color: color.withOpacity(0.2),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(emoji, style: const TextStyle(fontSize: 40)),
                                    ],
                                  ),
                                ),
                              ),

                              // Bottom gradient overlay
                              Positioned(
                                left: 0, right: 0, bottom: 0,
                                child: Container(
                                  height: 60,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                      colors: [
                                        Colors.black.withOpacity(0.85),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              // Character name at bottom
                              Positioned(
                                left: 8, bottom: 8,
                                child: Text(
                                  member['name'] as String,
                                  style: GoogleFonts.spaceGrotesk(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                              ),

                              // Badge top-right
                              if (badge != null)
                                Positioned(
                                  top: 7, right: 7,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFD700),
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    child: Text(
                                      badge,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 8,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            // ── Trending Tags ────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Trending Tags',
                      style: GoogleFonts.spaceGrotesk(
                        color: AppColors.text,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ..._trending.map((t) => Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 4,
                            height: 36,
                            decoration: BoxDecoration(
                              color: t['color'] as Color,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                t['tag'] as String,
                                style: GoogleFonts.spaceGrotesk(
                                  color: AppColors.text,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                t['posts'] as String,
                                style: GoogleFonts.spaceGrotesk(
                                  color: AppColors.textSub,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          const Icon(Icons.arrow_forward_ios_rounded,
                              color: AppColors.textSub, size: 14),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
            ),

            // ── Suggested Users ──────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Who to Follow',
                      style: GoogleFonts.spaceGrotesk(
                        color: AppColors.text,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ..._suggestedUsers.map((u) => Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundImage: NetworkImage(u['avatar'] as String),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  u['name'] as String,
                                  style: GoogleFonts.spaceGrotesk(
                                    color: AppColors.text,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  u['handle'] as String,
                                  style: GoogleFonts.spaceGrotesk(
                                    color: AppColors.textSub,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            u['followers'] as String,
                            style: GoogleFonts.spaceGrotesk(
                              color: AppColors.textSub,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                            decoration: BoxDecoration(
                              color: AppColors.accent,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'Follow',
                              style: GoogleFonts.spaceGrotesk(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}