import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app_scope.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../state/chat_store.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import '../widgets/technician_avatar.dart';
import 'payment_screen.dart';

/// Layar 04 — Chat & Penawaran Resmi Teknisi.
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, this.technician});

  final Technician? technician;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _input = TextEditingController();
  final ScrollController _scroll = ScrollController();

  final ChatStore _chatStore = ChatStore.instance;

  bool _loading = true;

  Technician get _technician => widget.technician ?? MockData.technicians.first;

  /// Setiap teknisi memiliki ruang percakapan sendiri.
  String get _conversationId =>
      (_technician.phone ?? '').replaceAll(RegExp(r'[^0-9]'), '');

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  /// Mengambil pesan dari penyimpanan lokal.
  Future<void> _loadMessages() async {
    await _chatStore.loadConversation(
      _conversationId,
      initialMessages: [
        ChatMessage(
          me: false,
          text:
              'Halo ${MockData.customerName.split(' ').first}! '
              'Selamat pagi. Saya ${_technician.name.replaceFirst('Pak ', '')} '
              'dari ${_technician.specialty}. '
              'Ada kendala perangkat elektronik atau AC yang bisa saya bantu '
              'hari ini? Silakan ceritakan keluhannya ya.',
          time: '09.15',
        ),
      ],
    );

    if (!mounted) return;

    setState(() {
      _loading = false;
    });
  }

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  /// Mengirim pesan dan menyimpannya.
  Future<void> _send() async {
    final text = _input.text.trim();

    if (text.isEmpty || _loading) return;

    _input.clear();

    await _chatStore.addMessage(
      _conversationId,
      ChatMessage(me: true, text: text, time: TimeOfDay.now().format(context)),
    );

    if (!mounted) return;

    _scrollToBottom();
  }

  /// Mengirim pesan negosiasi.
  Future<void> _negotiate() async {
    await _chatStore.addMessage(
      _conversationId,
      ChatMessage(
        me: true,
        text:
            'Terima kasih penawarannya. Apakah bisa nego harga '
            'jasa servisnya, Pak?',
        time: TimeOfDay.now().format(context),
      ),
    );

    if (!mounted) return;

    _scrollToBottom();
  }

  /// Menggeser percakapan ke pesan paling bawah.
  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent + 200,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  /// Membuka aplikasi telepon untuk menghubungi teknisi.
  Future<void> _callTechnician() async {
    final phone = (_technician.phone ?? '').replaceAll(RegExp(r'[\s()-]'), '');

    final uri = Uri(scheme: 'tel', path: phone);

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Tidak dapat membuka aplikasi telepon.'),
          ),
        );
      }
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Fitur telepon tidak tersedia pada perangkat ini.'),
        ),
      );
    }
  }

  /// Menampilkan pilihan menu percakapan.
  void _showChatMenu() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.person_outline_rounded,
                    color: AppColors.navy,
                  ),
                  title: const Text('Informasi Teknisi'),
                  subtitle: Text(_technician.name),
                  onTap: () {
                    Navigator.pop(sheetContext);

                    showDialog<void>(
                      context: context,
                      builder: (dialogContext) {
                        return AlertDialog(
                          title: const Text('Informasi Teknisi'),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(_technician.name),
                              const SizedBox(height: 6),
                              Text(_technician.specialty),
                              const SizedBox(height: 6),
                              Text('Telepon: ${_technician.phone}'),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(dialogContext);
                              },
                              child: const Text('Tutup'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(
                    Icons.report_outlined,
                    color: AppColors.orange,
                  ),
                  title: const Text('Laporkan Percakapan'),
                  onTap: () {
                    Navigator.pop(sheetContext);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Fitur laporan akan diteruskan ke pusat bantuan.',
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final technician = _technician;
    final category = state.category ?? MockData.categories.first;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _ChatHeader(
              technician: technician,
              onCall: _callTechnician,
              onMore: _showChatMenu,
            ),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : AnimatedBuilder(
                      animation: _chatStore,
                      builder: (context, child) {
                        final messages = _chatStore.messagesFor(
                          _conversationId,
                        );

                        return ListView(
                          controller: _scroll,
                          padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
                          children: [
                            const Center(child: _DateDivider()),
                            const SizedBox(height: 8),

                            for (final message in messages) ...[
                              _Bubble(
                                mine: message.me,
                                text: message.text,
                                time: message.time,
                                technician: technician,
                              ),
                              const SizedBox(height: 8),
                            ],

                            // Penawaran hanya muncul sebelum transaksi dimulai.
                            if (state.phase == OrderPhase.idle) ...[
                              _OfferCard(
                                category: category,
                                technician: technician,
                                onAccept: () {
                                  state.acceptOffer();

                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => const PaymentScreen(),
                                    ),
                                  );
                                },
                                onNegotiate: _negotiate,
                              ),
                            ],

                            const SizedBox(height: 10),

                            const Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.lock_rounded,
                                    size: 10,
                                    color: AppColors.grayLight,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    'Transaksi dilindungi escrow OmahServis',
                                    style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.grayLight,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
            ),
            _InputBar(controller: _input, onSend: _send),
          ],
        ),
      ),
    );
  }
}

/// Header percakapan teknisi.
class _ChatHeader extends StatelessWidget {
  const _ChatHeader({
    required this.technician,
    required this.onCall,
    required this.onMore,
  });

  final Technician technician;
  final VoidCallback onCall;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(
              Icons.arrow_back_rounded,
              size: 20,
              color: AppColors.navyDark,
            ),
          ),
          TechnicianAvatar(
            photoAsset: technician.photoAsset,
            size: 38,
            showOnline: true,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        technician.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          color: AppColors.navyDark,
                        ),
                      ),
                    ),
                    const SizedBox(width: 3),
                    const Icon(
                      Icons.verified_rounded,
                      size: 12,
                      color: AppColors.green,
                    ),
                  ],
                ),
                Text(
                  technician.specialty,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.gray,
                  ),
                ),
                const SizedBox(height: 2),
                const StatusPillSmall(label: 'Biaya Kunjungan Rp 10.000'),
              ],
            ),
          ),
          IconButton(
            onPressed: onCall,
            tooltip: 'Telepon teknisi',
            icon: const Icon(
              Icons.call_outlined,
              size: 19,
              color: AppColors.navy,
            ),
          ),
          IconButton(
            onPressed: onMore,
            tooltip: 'Menu lainnya',
            icon: const Icon(
              Icons.more_vert_rounded,
              size: 19,
              color: AppColors.navy,
            ),
          ),
        ],
      ),
    );
  }
}

class StatusPillSmall extends StatelessWidget {
  const StatusPillSmall({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
      decoration: BoxDecoration(
        color: AppColors.blueSoft,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 8,
          fontWeight: FontWeight.w700,
          color: AppColors.navy,
        ),
      ),
    );
  }
}

class _DateDivider extends StatelessWidget {
  const _DateDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.border),
      ),
      child: const Text(
        'Hari ini, 09.15 WIB',
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w600,
          color: AppColors.gray,
        ),
      ),
    );
  }
}

/// Tampilan satu pesan percakapan.
class _Bubble extends StatelessWidget {
  const _Bubble({
    required this.mine,
    required this.text,
    required this.time,
    required this.technician,
  });

  final bool mine;
  final String text;
  final String time;
  final Technician technician;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mine ? MainAxisAlignment.end : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (!mine) ...[
          TechnicianAvatar(photoAsset: technician.photoAsset, size: 26),
          const SizedBox(width: 5),
        ],
        Flexible(
          child: Column(
            crossAxisAlignment: mine
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                decoration: BoxDecoration(
                  color: mine ? AppColors.navy : AppColors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(14),
                    topRight: const Radius.circular(14),
                    bottomLeft: Radius.circular(mine ? 14 : 4),
                    bottomRight: Radius.circular(mine ? 4 : 14),
                  ),
                  border: mine ? null : Border.all(color: AppColors.border),
                ),
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.55,
                    fontWeight: FontWeight.w500,
                    color: mine ? AppColors.white : AppColors.navyDark,
                  ),
                ),
              ),
              const SizedBox(height: 2),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    time,
                    style: const TextStyle(
                      fontSize: 8.5,
                      fontWeight: FontWeight.w500,
                      color: AppColors.grayLight,
                    ),
                  ),
                  if (mine) ...[
                    const SizedBox(width: 3),
                    const Icon(
                      Icons.done_all_rounded,
                      size: 11,
                      color: AppColors.navy,
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
        if (mine) const SizedBox(width: 4),
      ],
    );
  }
}

/// Kartu penawaran resmi teknisi.
class _OfferCard extends StatelessWidget {
  const _OfferCard({
    required this.category,
    required this.technician,
    required this.onAccept,
    required this.onNegotiate,
  });

  final ServiceCategory category;
  final Technician technician;
  final VoidCallback onAccept;
  final VoidCallback onNegotiate;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFC7D8FA)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: const BoxDecoration(
              color: AppColors.navy,
              borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
            ),
            child: Row(
              children: [
                const Icon(Icons.shield_rounded, size: 15, color: Colors.white),
                const SizedBox(width: 6),
                const Expanded(
                  child: Text(
                    'Penawaran Resmi Teknisi',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),
                const Icon(
                  Icons.schedule_rounded,
                  size: 12,
                  color: Color(0xFFB3C5FF),
                ),
                const SizedBox(width: 3),
                const Text(
                  'Berlaku s.d 23.59 WIB',
                  style: TextStyle(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFD6E0FF),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.blueSoft,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Icon(
                        category.icon,
                        size: 20,
                        color: AppColors.navy,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Paket Servis ${category.label} Standard + '
                            'Pengecekan',
                            style: const TextStyle(
                              fontSize: 12,
                              height: 1.35,
                              fontWeight: FontWeight.w800,
                              color: AppColors.navyDark,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${state.unitCount} Unit • Garansi Servis 30 Hari',
                            style: const TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w500,
                              color: AppColors.gray,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      PriceRow(
                        label: 'Ongkos Kunjungan & Transport',
                        value: rupiah(state.transportFee),
                      ),
                      PriceRow(
                        label: 'Jasa ${category.label} & Filter',
                        sub: 'Pembersihan unit indoor & outdoor',
                        value: rupiah(state.serviceFee),
                      ),
                      PriceRow(
                        label: 'Biaya Layanan Aplikasi',
                        value: rupiah(state.platformFee),
                      ),
                      const Divider(height: 14, color: AppColors.border),
                      PriceRow(
                        label: 'Total Nilai Penawaran',
                        value: rupiah(state.estimateTotal),
                        bold: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF6F1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFFBD9C8)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Nominal DP Wajib (30%):',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                color: AppColors.navyDark,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '(Jasa DP ${rupiah((state.serviceFee * 0.3).round())} '
                              '+ Platform ${rupiah(state.platformFee)})',
                              style: const TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w500,
                                color: AppColors.gray,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Sisa Pelunasan (70%):',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: AppColors.gray,
                              ),
                            ),
                            Text(
                              rupiah(state.remainingAmount),
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                color: AppColors.navyDark,
                              ),
                            ),
                            const Text(
                              'dibayar setelah tuntas & dinding optimal',
                              style: TextStyle(
                                fontSize: 8,
                                fontWeight: FontWeight.w500,
                                color: AppColors.grayLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            rupiah(state.dpAmount),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppColors.orange,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FAF3),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.verified_user_rounded,
                        size: 14,
                        color: AppColors.green,
                      ),
                      SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Garansi 30 Hari & Dana DP tersimpan aman di Escrow '
                          'OmahServis hingga Anda puas.',
                          style: TextStyle(
                            fontSize: 8.8,
                            height: 1.4,
                            fontWeight: FontWeight.w600,
                            color: AppColors.navyDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 44,
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: onAccept,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.orange,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        fontFamily: AppTheme.fontFamily,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            'Terima & Bayar DP (${rupiah(state.dpAmount)})',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 5),
                        const Icon(Icons.arrow_forward_rounded, size: 16),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 36,
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: onNegotiate,
                    icon: const Icon(
                      Icons.chat_bubble_outline_rounded,
                      size: 14,
                    ),
                    label: const Text('Tawar / Negosiasi'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.navyDark,
                      side: const BorderSide(color: AppColors.border),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        fontFamily: AppTheme.fontFamily,
                      ),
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

/// Baris rincian harga penawaran.
class PriceRow extends StatelessWidget {
  const PriceRow({
    super.key,
    required this.label,
    required this.value,
    this.sub,
    this.bold = false,
  });

  final String label;
  final String value;
  final String? sub;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: bold ? 11.5 : 10.5,
                    fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
                    color: bold ? AppColors.navyDark : AppColors.gray,
                  ),
                ),
                if (sub != null)
                  Text(
                    sub!,
                    style: const TextStyle(
                      fontSize: 8.5,
                      fontWeight: FontWeight.w500,
                      color: AppColors.grayLight,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: bold ? 13.5 : 10.5,
              fontWeight: bold ? FontWeight.w800 : FontWeight.w700,
              color: AppColors.navyDark,
            ),
          ),
        ],
      ),
    );
  }
}

/// Kolom untuk mengetik dan mengirim pesan.
class _InputBar extends StatelessWidget {
  const _InputBar({required this.controller, required this.onSend});

  final TextEditingController controller;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.fromLTRB(
        12,
        8,
        12,
        8 + MediaQuery.of(context).padding.bottom,
      ),
      child: Row(
        children: [
          const Icon(
            Icons.attach_file_rounded,
            size: 20,
            color: AppColors.gray,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      onSubmitted: (_) => onSend(),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.navyDark,
                      ),
                      decoration: const InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        hintText: 'Ketik pesan untuk teknisi...',
                        hintStyle: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: AppColors.grayLight,
                        ),
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.photo_camera_outlined,
                    size: 17,
                    color: AppColors.gray,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onSend,
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: AppColors.navy,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.send_rounded,
                size: 18,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
