// lib/screens/notifications_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        'avatar': 'https://i.pravatar.cc/150?img=47',
        'text': 'aria.designs liked your post about design systems.',
        'time': '2m',
        'type': 'like',
        'isNew': true,
      },
      {
        'avatar': 'https://i.pravatar.cc/150?img=12',
        'text': 'mwebb.dev commented: "100% agree on the signal-to-noise ratio point."',
        'time': '15m',
        'type': 'comment',
        'isNew': true,
      },
      {
        'avatar': 'https://i.pravatar.cc/150?img=23',
        'text': 'luna.makes started following you.',
        'time': '1h',
        'type': 'follow',
        'isNew': true,
      },
      {
        'avatar': 'https://i.pravatar.cc/150?img=68',
        'text': 'kaitorres reposted your post.',
        'time': '2h',
        'type': 'repost',
        'isNew': false,
      },
      {
        'avatar': 'https://i.pravatar.cc/150?img=34',
        'text': 'noor.vis liked your comment.',
        'time': '3h',
        'type': 'like',
        'isNew': false,
      },
      {
        'avatar': 'https://i.pravatar.cc/150?img=8',
        'text': 'sam.r mentioned you in a post.',
        'time': '5h',
        'type': 'mention',
        'isNew': false,
      },
      {
        'avatar': 'https://i.pravatar.cc/150?img=45',
        'text': 'priyanair liked your post.',
        'time': '8h',
        'type': 'like',
        'isNew': false,
      },
    ];

    final typeIcons = {
      'like': (Icons.favorite_rounded, AppColors.accent),
      'comment': (Icons.chat_bubble_rounded, AppColors.purple),
      'follow': (Icons.person_add_rounded, AppColors.lime),
      'repost': (Icons.repeat_rounded, const Color(0xFF00D4FF)),
      'mention': (Icons.alternate_email_rounded, AppColors.accent),
    };

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Text(
                'Notifications',
                style: GoogleFonts.spaceGrotesk(
                  color: AppColors.text,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: notifications.length,
                itemBuilder: (ctx, i) {
                  final n = notifications[i];
                  final type = n['type'] as String;
                  final iconData = typeIcons[type]!;
                  final isNew = n['isNew'] as bool;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isNew
                          ? AppColors.card
                          : AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isNew
                            ? AppColors.accent.withOpacity(0.2)
                            : AppColors.border,
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 22,
                              backgroundImage:
                              NetworkImage(n['avatar'] as String),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                width: 18,
                                height: 18,
                                decoration: BoxDecoration(
                                  color: (iconData.$2),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: AppColors.background, width: 2),
                                ),
                                child: Icon(iconData.$1,
                                    size: 10, color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                n['text'] as String,
                                style: GoogleFonts.spaceGrotesk(
                                  color: AppColors.text,
                                  fontSize: 13.5,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                n['time'] as String,
                                style: GoogleFonts.spaceGrotesk(
                                  color: AppColors.textSub,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (isNew)
                          Container(
                            width: 8,
                            height: 8,
                            margin: const EdgeInsets.only(top: 4),
                            decoration: const BoxDecoration(
                              color: AppColors.accent,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}