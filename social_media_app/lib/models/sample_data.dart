// lib/models/sample_data.dart
import 'package:flutter/material.dart';
import 'post_model.dart';

// One Piece character avatar seeds via DiceBear
const _luffy   = 'https://api.dicebear.com/7.x/adventurer/png?seed=luffy&backgroundColor=FF6B35';
const _zoro    = 'https://api.dicebear.com/7.x/adventurer/png?seed=zoro&backgroundColor=2d8a4e';
const _nami    = 'https://api.dicebear.com/7.x/adventurer/png?seed=nami&backgroundColor=f5a623';
const _usopp   = 'https://api.dicebear.com/7.x/adventurer/png?seed=usopp&backgroundColor=8B6914';
const _sanji   = 'https://api.dicebear.com/7.x/adventurer/png?seed=sanji&backgroundColor=1a1a2e';
const _chopper = 'https://api.dicebear.com/7.x/adventurer/png?seed=chopper&backgroundColor=e63946';
const _robin   = 'https://api.dicebear.com/7.x/adventurer/png?seed=robin&backgroundColor=4a0e8f';
const _you     = 'https://api.dicebear.com/7.x/adventurer/png?seed=you&backgroundColor=1C1C28';

// Reliable One Piece themed images from Wikimedia / public domain anime CDN
const _imgLuffy  = 'https://upload.wikimedia.org/wikipedia/en/thumb/9/9d/Monkey_D_Luffy.png/220px-Monkey_D_Luffy.png';
const _imgZoro   = 'https://upload.wikimedia.org/wikipedia/en/thumb/1/15/Roronoa_Zoro.png/220px-Roronoa_Zoro.png';
const _imgNami   = 'https://upload.wikimedia.org/wikipedia/en/thumb/f/f7/Nami_One_Piece.png/220px-Nami_One_Piece.png';
const _imgSanji  = 'https://upload.wikimedia.org/wikipedia/en/thumb/b/b1/Vinsmoke_Sanji.png/220px-Vinsmoke_Sanji.png';
const _imgRobin  = 'https://upload.wikimedia.org/wikipedia/en/thumb/6/6b/Nico_Robin.png/220px-Nico_Robin.png';

final List<PostModel> samplePosts = [
  PostModel(
    id: '1',
    username: 'Monkey D. Luffy',
    handle: '@straw_hat_luffy',
    avatarUrl: _luffy,
    imageUrl: _imgLuffy,
    content:
    'I\'m gonna be King of the Pirates!! 🏴‍☠️👒 Nothing will stop me — not the Marines, not the Warlords, not anyone. Meat first, Grand Line second! 🍖🔥',
    likes: 98200,
    comments: 14300,
    reposts: 41000,
    timeAgo: '30m',
    tag: 'OnePiece',
    isLiked: true,
  ),
  PostModel(
    id: '2',
    username: 'Roronoa Zoro',
    handle: '@three_sword_zoro',
    avatarUrl: _zoro,
    imageUrl: _imgZoro,
    content:
    'Nothing happened. 🗡️ If I can\'t even beat this pain then my dream of becoming the world\'s greatest swordsman means nothing. I\'ll get lost again before I admit defeat.',
    likes: 87500,
    comments: 9100,
    reposts: 33200,
    timeAgo: '2h',
    tag: 'OnePiece',
  ),
  PostModel(
    id: '3',
    username: 'Nami',
    handle: '@navigator_nami',
    avatarUrl: _nami,
    imageUrl: _imgNami,
    content:
    'Finished drawing a new sea chart of the New World 🗺️✨ Every island, every current, every danger — marked. You\'re all safe because of me. Also pay me. 💰',
    likes: 61800,
    comments: 5420,
    reposts: 12900,
    timeAgo: '4h',
    tag: 'OnePiece',
  ),
  PostModel(
    id: '4',
    username: 'Vinsmoke Sanji',
    handle: '@black_leg_sanji',
    avatarUrl: _sanji,
    imageUrl: _imgSanji,
    content:
    'Cooked a full course meal for the whole crew tonight 🍽️🔥 Diable Jambe keeps the cold away AND the food warm. You\'re welcome, everyone. Also Nami-swan, Robin-chwan~ 💕',
    likes: 73400,
    comments: 8870,
    reposts: 19100,
    timeAgo: '6h',
    tag: 'OnePiece',
  ),
  PostModel(
    id: '5',
    username: 'Nico Robin',
    handle: '@archaeologist_robin',
    avatarUrl: _robin,
    imageUrl: _imgRobin,
    content:
    'Translated another Poneglyph today 📜🌸 The history of the Void Century grows clearer. I want to live — and I want to find the answer to it all. I have to know. ✨',
    likes: 55900,
    comments: 6310,
    reposts: 17600,
    timeAgo: '9h',
    tag: 'OnePiece',
  ),
];

final List<StoryModel> sampleStories = [
  StoryModel(
    username: 'Your Story',
    avatarUrl: _you,
    hasNew: false,
  ),
  StoryModel(
    username: 'luffy',
    avatarUrl: _luffy,
    hasNew: true,
    ringColor: const Color(0xFFFF6B35),
  ),
  StoryModel(
    username: 'zoro',
    avatarUrl: _zoro,
    hasNew: true,
    ringColor: const Color(0xFF2d8a4e),
  ),
  StoryModel(
    username: 'nami',
    avatarUrl: _nami,
    hasNew: true,
    ringColor: const Color(0xFFf5a623),
  ),
  StoryModel(
    username: 'sanji',
    avatarUrl: _sanji,
    hasNew: false,
    ringColor: const Color(0xFF4a90d9),
  ),
  StoryModel(
    username: 'robin',
    avatarUrl: _robin,
    hasNew: true,
    ringColor: const Color(0xFF7C5CFC),
  ),
  StoryModel(
    username: 'chopper',
    avatarUrl: _chopper,
    hasNew: true,
    ringColor: const Color(0xFFe63946),
  ),
  StoryModel(
    username: 'usopp',
    avatarUrl: _usopp,
    hasNew: false,
    ringColor: const Color(0xFF8B6914),
  ),
];