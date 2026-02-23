// lib/screens/create_post_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _controller = TextEditingController();
  int _charCount = 0;
  String? _selectedTag;
  final _tags = ['Design', 'Dev', 'Art', 'Life', 'Tech'];

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() => _charCount = _controller.text.length);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_charCount / 280).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: AppColors.text),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'New Post',
          style: GoogleFonts.spaceGrotesk(
            color: AppColors.text,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () {},
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: _charCount > 0 ? AppColors.accent : AppColors.card,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Pulse',
                  style: GoogleFonts.spaceGrotesk(
                    color: _charCount > 0 ? Colors.white : AppColors.textSub,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(height: 1, color: AppColors.border),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundImage: const NetworkImage(
                            'https://i.pravatar.cc/150?img=5'),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          maxLines: null,
                          maxLength: 280,
                          autofocus: true,
                          style: GoogleFonts.spaceGrotesk(
                            color: AppColors.text,
                            fontSize: 16,
                            height: 1.5,
                          ),
                          decoration: InputDecoration(
                            hintText:
                            'What\'s on your mind?',
                            hintStyle: GoogleFonts.spaceGrotesk(
                              color: AppColors.textSub,
                              fontSize: 16,
                            ),
                            border: InputBorder.none,
                            counterText: '',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Tags
                  Text(
                    'Add a tag',
                    style: GoogleFonts.spaceGrotesk(
                      color: AppColors.textSub,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: _tags
                        .map((t) => GestureDetector(
                      onTap: () => setState(() =>
                      _selectedTag = _selectedTag == t ? null : t),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 7),
                        decoration: BoxDecoration(
                          color: _selectedTag == t
                              ? AppColors.accent
                              : AppColors.card,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: _selectedTag == t
                                ? AppColors.accent
                                : AppColors.border,
                          ),
                        ),
                        child: Text(
                          t,
                          style: GoogleFonts.spaceGrotesk(
                            color: _selectedTag == t
                                ? Colors.white
                                : AppColors.textSub,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ))
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
          // Bottom toolbar
          Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AppColors.border)),
              color: AppColors.background,
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.image_outlined,
                      color: AppColors.textSub),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.gif_box_outlined,
                      color: AppColors.textSub),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.location_on_outlined,
                      color: AppColors.textSub),
                  onPressed: () {},
                ),
                const Spacer(),
                // Character counter ring
                SizedBox(
                  width: 36,
                  height: 36,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 3,
                        backgroundColor: AppColors.border,
                        color: progress > 0.9
                            ? Colors.red
                            : progress > 0.7
                            ? AppColors.accent
                            : AppColors.lime,
                      ),
                      if (_charCount > 240)
                        Text(
                          '${280 - _charCount}',
                          style: GoogleFonts.spaceGrotesk(
                            color: AppColors.textSub,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                    ],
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