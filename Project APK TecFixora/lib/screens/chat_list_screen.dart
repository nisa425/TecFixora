import 'package:flutter/material.dart';

import '../app_scope.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../theme/app_colors.dart';
import '../widgets/app_card.dart';
import '../widgets/technician_avatar.dart';
import 'chat_screen.dart';

/// Tab Chat — daftar percakapan dengan teknisi.
class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final active = state.technician;

    final candidates = <({Technician tech, String subtitle, String time})>[
      if (active != null)
        (
          tech: active,
          subtitle: 'Saya sudah kirim penawaran resminya ya Pak.',
          time: '09:41',
        ),
      (
        tech: MockData.technicians[1],
        subtitle: 'Servis mesin cuci sudah selesai, terima kasih!',
        time: 'Kemarin',
      ),
      (
        tech: MockData.technicians[2],
        subtitle: 'Garansi 30 hari tetap berlaku untuk servis kulkas.',
        time: 'Sen',
      ),
    ];

    // Hindari percakapan ganda untuk teknisi yang sama.
    final seen = <String>{};
    final conversations = [
      for (final candidate in candidates)
        if (seen.add(candidate.tech.name)) candidate,
    ];

    return ColoredBox(
      color: AppColors.background,
      child: Column(
        children: [
          Container(
            color: AppColors.white,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Chat',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          color: AppColors.navyDark,
                          letterSpacing: -0.5,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Konsultasi & penawaran teknisi',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: AppColors.gray,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.blueSoft,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.chat_bubble_rounded,
                    size: 18,
                    color: AppColors.navy,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
              children: [
                AppCard(
                  color: AppColors.blueSoft,
                  borderColor: const Color(0xFFD7E4FB),
                  shadow: false,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.verified_user_rounded,
                        size: 16,
                        color: AppColors.navy,
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Semua kesepakatan harga wajib lewat penawaran '
                          'resmi di chat agar terlindungi escrow.',
                          style: TextStyle(
                            fontSize: 10.5,
                            height: 1.45,
                            fontWeight: FontWeight.w600,
                            color: AppColors.navy,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                for (final conversation in conversations)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: AppCard(
                      padding: const EdgeInsets.all(12),
                      onTap: () {
                        // Atur teknisi yang dipilih sebelum membuka chat.
                        state.selectTechnician(conversation.tech);

                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                ChatScreen(technician: conversation.tech),
                          ),
                        );
                      },
                      child: Row(
                        children: [
                          TechnicianAvatar(
                            photoAsset: conversation.tech.photoAsset,
                            size: 44,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        conversation.tech.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w800,
                                          color: AppColors.navyDark,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      conversation.time,
                                      style: const TextStyle(
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.grayLight,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  conversation.subtitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.gray,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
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
