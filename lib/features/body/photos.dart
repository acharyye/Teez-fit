import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../app/providers.dart';
import '../../data/database.dart';
import '../../data/settings.dart' show isoDate;
import '../../shared/format.dart';
import '../../shared/dots.dart';
import '../../shared/theme.dart';

/// Poses of a progress photo set (spec 02 §6).
const poses = {'front': 'Front', 'side': 'Side', 'back': 'Back'};

/// App-private folder of the photos: the app's files folder, which Android
/// cloud backup excludes (res/xml/data_extraction_rules.xml). Photos are
/// never exported or backed up (owner, 19 Nov). Overridden in tests.
final photoDirProvider = FutureProvider<Directory>((ref) async {
  final base = await getApplicationSupportDirectory();
  return Directory('${base.path}/progress_photos').create(recursive: true);
});

/// Takes one photo for [pose] with [ghost] (the previous photo of that
/// pose) over the viewfinder; returns a temporary file path, or null when
/// cancelled. Overridden in tests (no camera there).
typedef PhotoCapture = Future<String?> Function(
  BuildContext context,
  String pose,
  File? ghost,
);

final photoCaptureProvider = Provider<PhotoCapture>(
  (ref) =>
      (context, pose, ghost) => Navigator.push<String>(
        context,
        MaterialPageRoute(
          builder: (_) => CameraPage(pose: pose, ghost: ghost),
        ),
      ),
);

File _file(Directory dir, ProgressPhoto p) => File('${dir.path}/${p.fileName}');

/// Progress photos (spec 04 §4.4): one tile per pose with its latest photo;
/// a tile opens the camera with that photo as a ghost overlay. Below, every
/// set by month.
class PhotosScreen extends ConsumerWidget {
  const PhotosScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photos = ref.watch(photosProvider).value;
    final dir = ref.watch(photoDirProvider).value;
    final theme = Theme.of(context);
    if (photos == null || dir == null) {
      return Scaffold(appBar: AppBar(title: const Text('Progress photos')));
    }
    final today = isoDate(ref.read(clockProvider)());
    ProgressPhoto? latest(String pose) =>
        photos.where((p) => p.pose == pose).firstOrNull;

    Future<void> take(String pose) async {
      final last = latest(pose);
      final ghost = last == null ? null : _file(dir, last);
      final path = await ref.read(photoCaptureProvider)(
        context,
        pose,
        ghost != null && ghost.existsSync() ? ghost : null,
      );
      if (path == null) return;
      final name = '${today}_${pose}_${const Uuid().v4().substring(0, 8)}.jpg';
      // Synchronous: a few MB, once per photo, right after the camera
      // closes.
      File(path).copySync('${dir.path}/$name');
      await ref
          .read(periodicRepositoryProvider)
          .addPhoto(pose: pose, fileName: name);
      try {
        File(path).deleteSync(); // the camera's temporary copy
      } on FileSystemException {
        // Already gone; nothing to clean up.
      }
    }

    // Sets by month, newest first.
    final byMonth = <String, List<ProgressPhoto>>{};
    for (final p in photos) {
      (byMonth[monthYear(p.takenAt.toLocal())] ??= []).add(p);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Progress photos')),
      body: SingleChildScrollView(
        padding: screenPadding(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Same light, time and pose each month. The previous photo '
              'shows faintly in the camera to line up with. Stored only on '
              'this phone.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: kGapL),
            Row(
              children: [
                for (final e in poses.entries)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: _PoseTile(
                        pose: e.key,
                        label: e.value,
                        latest: latest(e.key),
                        dir: dir,
                        doneToday: latest(e.key)?.date == today,
                        onTap: () => take(e.key),
                      ),
                    ),
                  ),
              ],
            ),
            for (final m in byMonth.entries) ...[
              const SizedBox(height: kGapL),
              Text(m.key, style: theme.textTheme.titleMedium),
              const SizedBox(height: kGapS),
              Wrap(
                spacing: kGapS,
                runSpacing: kGapS,
                children: [
                  for (final p in m.value)
                    _Thumb(
                      file: _file(dir, p),
                      label: poses[p.pose] ?? p.pose,
                      date: shortDate(p.takenAt.toLocal()),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PoseTile extends StatelessWidget {
  const _PoseTile({
    required this.pose,
    required this.label,
    required this.latest,
    required this.dir,
    required this.doneToday,
    required this.onTap,
  });

  final String pose;
  final String label;
  final ProgressPhoto? latest;
  final Directory dir;
  final bool doneToday;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final file = latest == null ? null : _file(dir, latest!);
    return Material(
      color: theme.colorScheme.surfaceContainerHigh,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(kRadius),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: ValueKey('pose-$pose'),
        onTap: onTap,
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 3 / 4,
              child: file != null && file.existsSync()
                  ? Image.file(file, fit: BoxFit.cover, cacheWidth: 300)
                  : Icon(
                      Icons.photo_camera_outlined,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: kGapS),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (doneToday)
                    const Padding(
                      padding: EdgeInsets.only(right: 4),
                      child: Icon(Icons.check, size: 18),
                    ),
                  Text(label, style: theme.textTheme.labelLarge),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.file, required this.label, required this.date});
  final File file;
  final String label;
  final String date;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (_) => Scaffold(
            appBar: AppBar(title: Text('$label · $date')),
            body: Center(child: Image.file(file)),
          ),
        ),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(kRadius),
            child: SizedBox(
              width: kThumb,
              height: kThumb * 4 / 3,
              child: file.existsSync()
                  ? Image.file(file, fit: BoxFit.cover, cacheWidth: 300)
                  : ColoredBox(color: theme.colorScheme.surfaceContainerHigh),
            ),
          ),
          const SizedBox(height: 4),
          for (final t in [label, date])
            SizedBox(
              width: kThumb,
              child: Text(
                t,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall,
              ),
            ),
        ],
      ),
    );
  }
}

/// Body section: date of the last photo set and the button to the photos.
class PhotosSection extends ConsumerWidget {
  const PhotosSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final last = ref.watch(photosProvider).value?.firstOrNull;
    return Column(
      key: const ValueKey('photosSection'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const TileLabel('Progress photos'),
        const SizedBox(height: kGapS),
        Text(
          last == null
              ? 'None yet. Monthly: front, side, back.'
              : 'Last: ${shortDate(last.takenAt.toLocal())}',
          style: theme.textTheme.bodySmall,
        ),
        const SizedBox(height: kGapM),
        OutlinedButton(
          key: const ValueKey('openPhotos'),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (_) => const PhotosScreen()),
          ),
          child: const Text('Open photos'),
        ),
      ],
    );
  }
}

// ---- camera ------------------------------------------------------------------------

/// Full-screen viewfinder with the previous photo of the pose as a ghost
/// (spec 04 §4.4). The front camera is the default, so the screen is
/// visible while posing; the shutter has an optional 10 s timer. Pops with
/// the captured file's path after Keep.
class CameraPage extends StatefulWidget {
  const CameraPage({super.key, required this.pose, this.ghost});
  final String pose;
  final File? ghost;

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> with WidgetsBindingObserver {
  static const _timerSeconds = 10;

  List<CameraDescription> cameras = const [];
  CameraController? controller;
  int lens = 0;
  bool timer = false;
  int? countdown;
  XFile? shot;
  String? error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _init();
  }

  Future<void> _init() async {
    try {
      cameras = await availableCameras();
      if (cameras.isEmpty) {
        setState(() => error = 'No camera found');
        return;
      }
      final front = cameras.indexWhere(
        (c) => c.lensDirection == CameraLensDirection.front,
      );
      lens = front < 0 ? 0 : front;
      await _open();
    } on CameraException catch (e) {
      if (mounted) setState(() => error = _message(e));
    }
  }

  /// A short message on screen; the details go to the log.
  String _message(CameraException e) {
    debugPrint('Camera error ${e.code}: ${e.description}');
    return e.code.contains('AccessDenied')
        ? 'Camera access is off. Allow it for Gym in Android settings.'
        : 'The camera could not start. Go back and try again.';
  }

  /// True while a controller is being opened: the permission dialog sends
  /// the app through inactive → resumed, which must not open a second one
  /// (two sessions on one camera fail to bind; seen on the emulator).
  bool _opening = false;

  Future<void> _open() async {
    if (_opening) return;
    _opening = true;
    final old = controller;
    controller = null;
    if (mounted) setState(() => error = null);
    await old?.dispose();
    CameraException? last;
    // Some cameras can't combine preview and capture at a high resolution;
    // step down until one works.
    for (final preset in const [
      ResolutionPreset.high,
      ResolutionPreset.medium,
      ResolutionPreset.low,
    ]) {
      final c = CameraController(cameras[lens], preset, enableAudio: false);
      try {
        await c.initialize();
      } on CameraException catch (e) {
        last = e;
        await c.dispose();
        if (e.code.contains('AccessDenied')) break;
        continue;
      }
      _opening = false;
      if (!mounted) {
        await c.dispose();
        return;
      }
      setState(() => controller = c);
      return;
    }
    _opening = false;
    if (mounted && last != null) setState(() => error = _message(last!));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (cameras.isEmpty) return;
    if (_opening) return;
    if (state == AppLifecycleState.inactive) {
      final c = controller;
      controller = null;
      c?.dispose();
      if (mounted) setState(() {});
    } else if (state == AppLifecycleState.resumed &&
        controller == null &&
        error == null) {
      _open();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    controller?.dispose();
    super.dispose();
  }

  Future<void> _shoot() async {
    final c = controller;
    if (c == null || !c.value.isInitialized || countdown != null) return;
    if (timer) {
      for (var s = _timerSeconds; s > 0; s--) {
        if (!mounted) return;
        setState(() => countdown = s);
        await Future<void>.delayed(const Duration(seconds: 1));
      }
      if (mounted) setState(() => countdown = null);
    }
    try {
      HapticFeedback.mediumImpact();
      final f = await c.takePicture();
      if (mounted) setState(() => shot = f);
    } on CameraException catch (e) {
      if (mounted) setState(() => error = _message(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = controller;

    Widget body;
    if (error != null) {
      body = Center(
        child: Padding(
          padding: const EdgeInsets.all(kPage),
          child: Text(error!, textAlign: TextAlign.center),
        ),
      );
    } else if (shot != null) {
      body = Center(child: Image.file(File(shot!.path)));
    } else if (c == null || !c.value.isInitialized) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      body = Center(
        child: CameraPreview(
          c,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (widget.ghost != null)
                IgnorePointer(
                  child: Opacity(
                    opacity: kGhostOpacity,
                    // Drawn as saved: on the emulator the saved photo has
                    // the preview's orientation (check on the phone).
                    child: Image.file(widget.ghost!, fit: BoxFit.cover),
                  ),
                ),
              if (countdown != null)
                Center(
                  child: Text(
                    '$countdown',
                    style: theme.textTheme.displayLarge,
                  ),
                ),
            ],
          ),
        ),
      );
    }

    final controls = shot != null
        ? [
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() => shot = null),
                child: const Text('Retake'),
              ),
            ),
            const SizedBox(width: kGapM),
            Expanded(
              child: FilledButton(
                onPressed: () => Navigator.pop(context, shot!.path),
                child: const Text('Keep'),
              ),
            ),
          ]
        : [
            IconButton(
              tooltip: 'Switch camera',
              onPressed: cameras.length < 2 || countdown != null
                  ? null
                  : () {
                      setState(() => lens = (lens + 1) % cameras.length);
                      _open();
                    },
              icon: const Icon(Icons.cameraswitch),
            ),
            const Spacer(),
            SizedBox(
              width: kTarget + 16,
              height: kTarget + 16,
              child: FilledButton(
                onPressed: c == null ? null : _shoot,
                style: FilledButton.styleFrom(padding: EdgeInsets.zero),
                child: const Icon(Icons.photo_camera, size: 32),
              ),
            ),
            const Spacer(),
            FilterChip(
              label: const Text('10 s'),
              avatar: const Icon(Icons.timer_outlined),
              selected: timer,
              showCheckmark: false,
              onSelected: (v) => setState(() => timer = v),
            ),
          ];

    return Scaffold(
      appBar: AppBar(title: Text(poses[widget.pose] ?? widget.pose)),
      body: Column(
        children: [
          Expanded(child: body),
          Padding(
            padding: EdgeInsets.fromLTRB(
              kPage,
              kGapM,
              kPage,
              kGapM + MediaQuery.paddingOf(context).bottom,
            ),
            child: Row(children: controls),
          ),
        ],
      ),
    );
  }
}
