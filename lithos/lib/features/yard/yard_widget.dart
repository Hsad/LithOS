import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:forge2d/forge2d.dart' hide Transform;
import '../../core/constants.dart';
import '../../domain/models/block_model.dart';

const double _worldW = 10.0;
const double _worldH = 20.0;
const double _wallT = 0.5;

class YardPhysicsWidget extends StatefulWidget {
  final List<BlockModel> blocks;
  final void Function(BlockModel block)? onBlockTap;

  const YardPhysicsWidget({
    super.key,
    required this.blocks,
    this.onBlockTap,
  });

  @override
  State<YardPhysicsWidget> createState() => YardPhysicsWidgetState();
}

class YardPhysicsWidgetState extends State<YardPhysicsWidget>
    with SingleTickerProviderStateMixin {
  late World _world;
  final Map<String, Body> _bodies = {};
  late Ticker _ticker;
  int _lastMicros = 0;

  // Drag state
  String? _draggedId;
  Offset? _lastDragWorldPos;
  Offset? _dragVelocity;

  @override
  void initState() {
    super.initState();
    _initWorld();
    _syncBlocks();
    _ticker = createTicker(_tick)..start();
  }

  void _initWorld() {
    _world = World(Vector2(0, 10.0));
    _addWalls();
  }

  void _addWalls() {
    _addStaticBox(Vector2(_worldW / 2, _worldH + _wallT / 2), _worldW, _wallT);
    _addStaticBox(Vector2(-_wallT / 2, _worldH / 2), _wallT, _worldH * 2);
    _addStaticBox(
      Vector2(_worldW + _wallT / 2, _worldH / 2),
      _wallT,
      _worldH * 2,
    );
  }

  void _addStaticBox(Vector2 center, double w, double h) {
    final bodyDef = BodyDef()
      ..type = BodyType.static
      ..position = center;
    final body = _world.createBody(bodyDef);
    final shape = PolygonShape()..setAsBoxXY(w / 2, h / 2);
    body.createFixtureFromShape(shape);
  }

  @override
  void didUpdateWidget(YardPhysicsWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncBlocks();
  }

  void _syncBlocks() {
    final currentIds = widget.blocks.map((b) => b.id).toSet();
    for (final id in _bodies.keys.toList()) {
      if (!currentIds.contains(id)) {
        _world.destroyBody(_bodies.remove(id)!);
      }
    }
    for (final block in widget.blocks) {
      if (!_bodies.containsKey(block.id)) {
        _spawnBlock(block);
      }
    }
  }

  void _spawnBlock(BlockModel block) {
    final w = _blockWidth(block.sizeWeight);
    final h = _blockHeight(block.sizeWeight);

    final bodyDef = BodyDef()
      ..type = BodyType.dynamic
      ..position = Vector2(
        _worldW / 2 + (Random().nextDouble() - 0.5) * 2,
        -h,
      )
      ..angle = (Random().nextDouble() - 0.5) * 0.4;

    final body = _world.createBody(bodyDef);
    final shape = PolygonShape()..setAsBoxXY(w / 2, h / 2);
    body.createFixtureFromShape(
      shape,
      density: 1.0,
      friction: 0.5,
      restitution: 0.1,
    );
    body.userData = block.id;
    _bodies[block.id] = body;
  }

  // Keep blocks visually square by using the same scaling for width and height.
  double _blockWidth(double weight) => (weight / kBlockBase) * 1.0;
  double _blockHeight(double weight) => (weight / kBlockBase) * 1.0;

  void _tick(Duration elapsed) {
    final micros = elapsed.inMicroseconds;
    final dt = (micros - _lastMicros) / 1e6;
    _lastMicros = micros;
    if (dt > 0 && dt < 0.1) {
      _world.stepDt(dt);
    }
    if (mounted) setState(() {});
  }

  Offset _toWorld(Offset screen, Size size) {
    return Offset(
      screen.dx / size.width * _worldW,
      screen.dy / size.height * _worldH,
    );
  }

  String? _bodyAtWorld(Offset worldPos) {
    final pt = Vector2(worldPos.dx, worldPos.dy);
    for (final entry in _bodies.entries) {
      final body = entry.value;
      for (final fixture in body.fixtures) {
        if (fixture.testPoint(pt)) return entry.key;
      }
    }
    return null;
  }

  void handlePanStart(DragStartDetails d, Size size) {
    final wp = _toWorld(d.localPosition, size);
    _draggedId = _bodyAtWorld(wp);
    if (_draggedId != null) {
      _lastDragWorldPos = wp;
      _dragVelocity = Offset.zero;
      _bodies[_draggedId!]?.setType(BodyType.kinematic);
    }
  }

  void handlePanUpdate(DragUpdateDetails d, Size size) {
    if (_draggedId == null) return;
    final wp = _toWorld(d.localPosition, size);
    final body = _bodies[_draggedId!];
    if (body != null) {
      _dragVelocity = wp - (_lastDragWorldPos ?? wp);
      body.setTransform(Vector2(wp.dx, wp.dy), body.angle);
      body.linearVelocity = Vector2.zero();
    }
    _lastDragWorldPos = wp;
  }

  void handlePanEnd(DragEndDetails d, Size size) {
    if (_draggedId == null) return;
    final body = _bodies[_draggedId!];
    if (body != null) {
      body.setType(BodyType.dynamic);
      final vel = _dragVelocity ?? Offset.zero;
      body.linearVelocity = Vector2(
        vel.dx / size.width * _worldW * 60,
        vel.dy / size.height * _worldH * 60,
      );
    }
    _draggedId = null;
    _lastDragWorldPos = null;
    _dragVelocity = null;
  }

  void handleTap(Offset localPos, Size size) {
    final wp = _toWorld(localPos, size);
    final id = _bodyAtWorld(wp);
    if (id != null && widget.onBlockTap != null) {
      final block = widget.blocks.firstWhere((b) => b.id == id);
      widget.onBlockTap!(block);
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);
        return GestureDetector(
          onTapUp: (d) => handleTap(d.localPosition, size),
          onPanStart: (d) => handlePanStart(d, size),
          onPanUpdate: (d) => handlePanUpdate(d, size),
          onPanEnd: (d) => handlePanEnd(d, size),
          child: CustomPaint(
            size: size,
            painter: _YardPainter(
              bodies: Map.unmodifiable(_bodies),
              blocks: {for (final b in widget.blocks) b.id: b},
              worldW: _worldW,
              worldH: _worldH,
            ),
          ),
        );
      },
    );
  }
}

class _YardPainter extends CustomPainter {
  final Map<String, Body> bodies;
  final Map<String, BlockModel> blocks;
  final double worldW;
  final double worldH;

  _YardPainter({
    required this.bodies,
    required this.blocks,
    required this.worldW,
    required this.worldH,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scaleX = size.width / worldW;
    final scaleY = size.height / worldH;

    for (final entry in bodies.entries) {
      final id = entry.key;
      final body = entry.value;
      if (body.bodyType == BodyType.static) continue;

      final block = blocks[id];
      final pos = body.position;
      final angle = body.angle;

      final px = pos.x * scaleX;
      final py = pos.y * scaleY;

      final weight = block?.sizeWeight ?? kBlockBase;
      final bw = (weight / kBlockBase) * 1.0 * scaleX;
      final bh = (weight / kBlockBase) * 1.0 * scaleY;

      final isComposite = block?.type == BlockType.composite;

      canvas.save();
      canvas.translate(px, py);
      canvas.rotate(angle);

      final shadowPaint = Paint()
        ..color = Colors.black.withAlpha(60)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: const Offset(2, 3), width: bw, height: bh),
          Radius.circular(isComposite ? 6 : 3),
        ),
        shadowPaint,
      );

      final fillPaint = Paint()..color = _blockColor(block);
      final rect = Rect.fromCenter(
        center: Offset.zero,
        width: bw,
        height: bh,
      );
      final outerRRect =
          RRect.fromRectAndRadius(rect, Radius.circular(isComposite ? 6 : 3));
      canvas.drawRRect(outerRRect, fillPaint);

      final edgePaint = Paint()
        ..color = Colors.white.withAlpha(30)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1;
      canvas.drawRRect(outerRRect, edgePaint);

      // Internal subdivision for composite blocks: faint grid indicating
      // how many parts (subtasks) the block represents.
      if (isComposite && block != null) {
        _drawCompositeSubdivisions(canvas, rect, block.partCount);
      }

      canvas.restore();
    }
  }

  Color _blockColor(BlockModel? block) {
    if (block == null) return const Color(0xFF8B7355);
    return switch (block.skinId) {
      'skin_wood' => const Color(0xFF8B6914),
      'skin_glass' => const Color(0xFF6AAFCF).withAlpha(180),
      'skin_gold' => const Color(0xFFD4AF37),
      _ => block.type == BlockType.composite
          ? const Color(0xFF5C4A30)
          : const Color(0xFF8B7355),
    };
  }

  void _drawCompositeSubdivisions(
    Canvas canvas,
    Rect rect,
    int partCount,
  ) {
    if (partCount <= 1) return;

    // Partition the partCount into rows such as [4,3,2,2] for 11.
    final rows = _partitionIntoRows(partCount);
    final rowCount = rows.length;
    if (rowCount == 0) return;

    final inset = 2.0;
    final inner = rect.deflate(inset);
    final rowHeight = inner.height / rowCount;
    final maxInRow = rows.reduce(max);

    final paint = Paint()
      ..color = Colors.black.withAlpha(35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    var top = inner.top;
    for (final count in rows) {
      final rowRect = Rect.fromLTWH(
        inner.left,
        top,
        inner.width,
        rowHeight,
      );

      // Width scaling so rows with fewer parts are visually narrower.
      final widthFactor = count / maxInRow;
      final scaledWidth = rowRect.width * widthFactor.clamp(0.4, 1.0);
      final centeredRow = Rect.fromCenter(
        center: rowRect.center,
        width: scaledWidth,
        height: rowRect.height,
      );

      // Draw row outline.
      canvas.drawRect(centeredRow, paint);

      // Vertical splits inside the row.
      if (count > 1) {
        final cellWidth = centeredRow.width / count;
        for (var i = 1; i < count; i++) {
          final x = centeredRow.left + cellWidth * i;
          canvas.drawLine(
            Offset(x, centeredRow.top),
            Offset(x, centeredRow.bottom),
            paint,
          );
        }
      }

      top += rowHeight;
    }
  }

  /// Simple greedy row partitioning: prefer rows of up to 4 cells,
  /// with a reasonable spread (e.g. 11 -> [4,4,3]).
  List<int> _partitionIntoRows(int n) {
    const maxRow = 4;
    if (n <= 0) return const [];
    final rows = <int>[];
    var remaining = n;

    while (remaining > 0) {
      var take = min(maxRow, remaining);
      // Avoid ending with a row of size 1 when possible.
      if (remaining - take == 1 && take > 2) {
        take -= 1;
      }
      rows.add(take);
      remaining -= take;
    }
    return rows;
  }

  @override
  bool shouldRepaint(_YardPainter old) => true;
}
