import '../data/local_store.dart';
import 'warranty_mock.dart';

class WarrantyClaim {
  const WarrantyClaim({
    required this.ticket,
    required this.orderId,
    required this.issue,
    required this.note,
    required this.slot,
    required this.photoPaths,
    required this.stage,
    required this.createdAt,
  });

  final String ticket;
  final String orderId;
  final String issue;
  final String note;
  final int slot;
  final List<String> photoPaths;
  final int stage;
  final DateTime createdAt;

  WarrantyClaim copyWith({int? stage}) {
    return WarrantyClaim(
      ticket: ticket,
      orderId: orderId,
      issue: issue,
      note: note,
      slot: slot,
      photoPaths: photoPaths,
      stage: stage ?? this.stage,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'ticket': ticket,
    'orderId': orderId,
    'issue': issue,
    'note': note,
    'slot': slot,
    'photoPaths': photoPaths,
    'stage': stage,
    'createdAt': createdAt.toIso8601String(),
  };

  factory WarrantyClaim.fromJson(Map<String, dynamic> json) {
    return WarrantyClaim(
      ticket: json['ticket'] as String? ?? '',
      orderId: json['orderId'] as String? ?? '',
      issue: json['issue'] as String? ?? '',
      note: json['note'] as String? ?? '',
      slot: json['slot'] as int? ?? 0,
      photoPaths: (json['photoPaths'] as List<dynamic>? ?? [])
          .map((item) => item.toString())
          .toList(),
      stage: json['stage'] as int? ?? 0,
      createdAt:
          DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}

class ClaimStore {
  ClaimStore._();

  static final ClaimStore instance = ClaimStore._();

  static const String _storageKey = 'warranty.claims';

  final List<WarrantyClaim> _claims = [];
  bool _loaded = false;

  List<WarrantyClaim> get claims => List.unmodifiable(_claims);

  Future<void> load() async {
    if (_loaded) return;

    final records = await LocalStore.instance.readList(_storageKey);
    _claims
      ..clear()
      ..addAll(records.map(WarrantyClaim.fromJson));

    _loaded = true;
  }

  Future<void> _save() async {
    await LocalStore.instance.writeList(
      _storageKey,
      _claims.map((claim) => claim.toJson()).toList(),
    );
  }

  Future<WarrantyClaim> submitClaim({
    required String orderId,
    required String issue,
    required String note,
    required int slot,
    required List<String> photoPaths,
  }) async {
    await load();

    final now = DateTime.now();
    final dateCode =
        '${now.year.toString().padLeft(4, '0')}'
        '${now.month.toString().padLeft(2, '0')}'
        '${now.day.toString().padLeft(2, '0')}';

    final todayPrefix = 'CLM-$dateCode-G';

    final todayCount = _claims
        .where((claim) => claim.ticket.startsWith(todayPrefix))
        .length;

    final ticket = '$todayPrefix${(todayCount + 1).toString().padLeft(2, '0')}';

    final claim = WarrantyClaim(
      ticket: ticket,
      orderId: orderId,
      issue: issue,
      note: note,
      slot: slot,
      photoPaths: List<String>.from(photoPaths),
      stage: 0,
      createdAt: now,
    );

    _claims.add(claim);
    await _save();

    return claim;
  }

  WarrantyClaim? claimByTicket(String ticket) {
    for (final claim in _claims) {
      if (claim.ticket == ticket) return claim;
    }
    return null;
  }

  Future<WarrantyClaim?> advanceStage(String ticket) async {
    await load();

    final index = _claims.indexWhere((claim) => claim.ticket == ticket);

    if (index == -1) return null;

    final current = _claims[index];

    if (current.stage >= warrantyStages.length - 1) {
      return current;
    }

    final updated = current.copyWith(stage: current.stage + 1);
    _claims[index] = updated;

    await _save();
    return updated;
  }
}
