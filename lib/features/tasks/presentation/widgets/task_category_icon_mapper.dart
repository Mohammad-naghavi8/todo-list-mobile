// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../domain/entities/task_category.dart';

IconData taskCategoryIconData(TaskCategoryIcon icon) {
  return switch (icon) {
    TaskCategoryIcon.grocery => Icons.local_grocery_store_outlined,
    TaskCategoryIcon.work => Icons.work_outline_rounded,
    TaskCategoryIcon.sport => Icons.fitness_center_rounded,
    TaskCategoryIcon.design => Icons.palette_outlined,
    TaskCategoryIcon.university => Icons.school_outlined,
    TaskCategoryIcon.social => Icons.campaign_outlined,
    TaskCategoryIcon.music => Icons.music_note_outlined,
    TaskCategoryIcon.health => Icons.favorite_border_rounded,
    TaskCategoryIcon.movie => Icons.videocam_outlined,
    TaskCategoryIcon.home => Icons.home_outlined,
    TaskCategoryIcon.family => Icons.groups_outlined,
    TaskCategoryIcon.travel => Icons.flight_takeoff_rounded,
    TaskCategoryIcon.book => Icons.menu_book_outlined,
    TaskCategoryIcon.code => Icons.code_rounded,
    TaskCategoryIcon.pets => Icons.pets_outlined,
    TaskCategoryIcon.finance => Icons.account_balance_wallet_outlined,
  };
}
