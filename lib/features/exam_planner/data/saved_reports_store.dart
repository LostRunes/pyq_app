import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';

/// A report saved inside the app (never exported). Stored as a PDF in the
/// app's private documents folder and deleted automatically after
/// [SavedReportsStore.keepFor].
class SavedReport {
  final String id;
  final String subjectId;
  final String subjectName;
  final String title;
  final String examType;
  final DateTime createdAt;
  final DateTime expiresAt;
  final String fileName;

  const SavedReport({
    required this.id,
    required this.subjectId,
    required this.subjectName,
    required this.title,
    required this.examType,
    required this.createdAt,
    required this.expiresAt,
    required this.fileName,
  });

  int get daysLeft {
    final d = expiresAt.difference(DateTime.now());
    return d.isNegative ? 0 : (d.inHours / 24).ceil();
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'subjectId': subjectId,
        'subjectName': subjectName,
        'title': title,
        'examType': examType,
        'createdAt': createdAt.toIso8601String(),
        'expiresAt': expiresAt.toIso8601String(),
        'fileName': fileName,
      };

  factory SavedReport.fromJson(Map<String, dynamic> j) => SavedReport(
        id: j['id'] as String,
        subjectId: j['subjectId'] as String,
        subjectName: j['subjectName'] as String? ?? '',
        title: j['title'] as String? ?? 'Exam plan',
        examType: j['examType'] as String? ?? 'endsem',
        createdAt: DateTime.parse(j['createdAt'] as String),
        expiresAt: DateTime.parse(j['expiresAt'] as String),
        fileName: j['fileName'] as String,
      );
}

class SavedReportsStore {
  SavedReportsStore._();
  static final instance = SavedReportsStore._();

  static const keepFor = Duration(days: 30);

  Directory? _dir;

  /// Overridable for tests.
  Future<Directory> Function() baseDir = getApplicationDocumentsDirectory;

  Future<Directory> _folder() async {
    if (_dir != null) return _dir!;
    final base = await baseDir();
    final d = Directory('${base.path}${Platform.pathSeparator}saved_reports');
    if (!await d.exists()) await d.create(recursive: true);
    return _dir = d;
  }

  Future<File> _indexFile() async => File('${(await _folder()).path}${Platform.pathSeparator}index.json');

  Future<File> fileFor(SavedReport r) async =>
      File('${(await _folder()).path}${Platform.pathSeparator}${r.fileName}');

  Future<List<SavedReport>> _readIndex() async {
    try {
      final f = await _indexFile();
      if (!await f.exists()) return [];
      final list = jsonDecode(await f.readAsString()) as List;
      return [for (final e in list) SavedReport.fromJson(Map<String, dynamic>.from(e as Map))];
    } catch (_) {
      return [];
    }
  }

  Future<void> _writeIndex(List<SavedReport> reports) async {
    final f = await _indexFile();
    await f.writeAsString(jsonEncode([for (final r in reports) r.toJson()]));
  }

  /// All reports that have not expired, newest first. Expired ones (and
  /// entries whose file is gone) are removed on the way.
  Future<List<SavedReport>> list({String? subjectId}) async {
    final all = await _readIndex();
    final now = DateTime.now();
    final keep = <SavedReport>[];
    var changed = false;
    for (final r in all) {
      final file = await fileFor(r);
      if (r.expiresAt.isBefore(now) || !await file.exists()) {
        changed = true;
        if (await file.exists()) await file.delete();
        continue;
      }
      keep.add(r);
    }
    if (changed) await _writeIndex(keep);
    keep.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return subjectId == null ? keep : keep.where((r) => r.subjectId == subjectId).toList();
  }

  /// Deletes expired reports; safe to call at app start.
  Future<void> cleanup() async {
    try {
      await list();
    } catch (_) {}
  }

  Future<SavedReport> save({
    required String subjectId,
    required String subjectName,
    required String title,
    required String examType,
    required Uint8List pdfBytes,
  }) async {
    final now = DateTime.now();
    final id = now.microsecondsSinceEpoch.toString();
    final report = SavedReport(
      id: id,
      subjectId: subjectId,
      subjectName: subjectName,
      title: title,
      examType: examType,
      createdAt: now,
      expiresAt: now.add(keepFor),
      fileName: 'report_$id.pdf',
    );
    await (await fileFor(report)).writeAsBytes(pdfBytes, flush: true);
    final all = await _readIndex()..add(report);
    await _writeIndex(all);
    return report;
  }

  Future<void> delete(SavedReport report) async {
    final f = await fileFor(report);
    if (await f.exists()) await f.delete();
    final all = await _readIndex()..removeWhere((r) => r.id == report.id);
    await _writeIndex(all);
  }
}
