// lib/models/post_model.dart
import 'package:flutter/material.dart';

class PostModel {
  final String id;
  final String username;
  final String handle;
  final String avatarUrl;
  final String? imageUrl;
  final String content;
  final int likes;
  final int comments;
  final int reposts;
  final String timeAgo;
  final String? tag;
  bool isLiked;
  bool isBookmarked;

  PostModel({
    required this.id,
    required this.username,
    required this.handle,
    required this.avatarUrl,
    this.imageUrl,
    required this.content,
    required this.likes,
    required this.comments,
    required this.reposts,
    required this.timeAgo,
    this.tag,
    this.isLiked = false,
    this.isBookmarked = false,
  });
}

class StoryModel {
  final String username;
  final String avatarUrl;
  final bool hasNew;
  final Color? ringColor;

  StoryModel({
    required this.username,
    required this.avatarUrl,
    this.hasNew = false,
    this.ringColor,
  });
}

// ignore: depend_on_referenced_packages
