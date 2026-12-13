import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Membuka aplikasi telepon bawaan perangkat untuk nomor [phone].
///
/// Bila perangkat/browser tidak mendukung panggilan (mis. Flutter web),
/// pengguna tetap diberi tahu nomor yang bisa dihubungi manual.
Future<void> launchPhoneCall(BuildContext context, String phone) async {
  final number = phone.trim();
  final uri = Uri(
    scheme: 'tel',
    path: number.replaceAll(RegExp(r'[^0-9+]'), ''),
  );

  var opened = false;
  try {
    opened = await launchUrl(uri);
  } catch (_) {
    opened = false;
  }

  if (!opened && context.mounted) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            number.isEmpty
                ? 'Nomor telepon belum tersedia.'
                : 'Panggilan tidak bisa dibuka di perangkat ini. '
                      'Nomor: $number',
          ),
        ),
      );
  }
}
