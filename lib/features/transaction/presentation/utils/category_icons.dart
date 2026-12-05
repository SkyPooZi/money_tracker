import 'package:flutter/material.dart';

class CategoryIcons {
  static IconData of(String category) {
    switch (category) {
      case 'Uang Saku':
        return Icons.account_balance_wallet_outlined;
      case 'Gaji':
        return Icons.payments_outlined;
      case 'Freelance':
        return Icons.work_outline;
      case 'Bonus':
        return Icons.card_giftcard;
      case 'Hadiah':
        return Icons.redeem;
      case 'Makan & Minum':
        return Icons.restaurant;
      case 'Belanja':
        return Icons.shopping_cart_outlined;
      case 'Transportasi':
        return Icons.directions_bus_outlined;
      case 'Tagihan':
        return Icons.receipt_long_outlined;
      case 'Pendidikan':
        return Icons.school_outlined;
      case 'Hiburan':
        return Icons.sports_esports_outlined;
      case 'Kesehatan':
        return Icons.favorite_border;
      default:
        return Icons.more_horiz;
    }
  }
}
