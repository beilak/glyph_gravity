import 'package:flutter/material.dart';

import '../model/glyph_type.dart';
import '../model/level_definition.dart';
import '../model/win_condition.dart';
import '../model/zones.dart';

abstract final class LevelCatalog {
  static final List<LevelDefinition> levels = [
    LevelDefinition(
      id: 1,
      chapter: 'PULL',
      title: 'First Pull',
      instruction: 'Tap to pull symbols. Bring all * here.',
      seed: 1101,
      glyphs: const [
        GlyphSpawn(type: GlyphType.star, x: .18, y: .22),
        GlyphSpawn(type: GlyphType.star, x: .78, y: .28),
        GlyphSpawn(type: GlyphType.star, x: .22, y: .78),
      ],
      targets: const [
        TargetZone(id: 'center', bounds: Rect.fromLTWH(.33, .38, .34, .24)),
      ],
      condition: const WinCondition(
        type: WinConditionType.collect,
        holdDuration: 3,
      ),
      pulseStrength: .18,
      damping: .975,
    ),
    LevelDefinition(
      id: 2,
      chapter: 'PULL',
      title: 'Hold Still',
      instruction: 'Gather four stars, then let the field grow quiet.',
      seed: 1102,
      glyphs: const [
        GlyphSpawn(type: GlyphType.star, x: .16, y: .2),
        GlyphSpawn(type: GlyphType.star, x: .82, y: .2),
        GlyphSpawn(type: GlyphType.star, x: .16, y: .8),
        GlyphSpawn(type: GlyphType.star, x: .82, y: .8),
      ],
      targets: const [
        TargetZone(id: 'center', bounds: Rect.fromLTWH(.3, .35, .4, .3)),
      ],
      condition: const WinCondition(
        type: WinConditionType.collect,
        holdDuration: 5,
      ),
      pulseStrength: .17,
      damping: .973,
    ),
    LevelDefinition(
      id: 3,
      chapter: 'PULL',
      title: 'Soft Walls',
      instruction: 'Use the soft bounce. Settle every * in the lower field.',
      seed: 1103,
      glyphs: const [
        GlyphSpawn(type: GlyphType.star, x: .1, y: .12, vx: -.08, vy: -.04),
        GlyphSpawn(type: GlyphType.star, x: .3, y: .2, vx: .08),
        GlyphSpawn(type: GlyphType.star, x: .5, y: .1, vy: -.08),
        GlyphSpawn(type: GlyphType.star, x: .7, y: .18, vx: -.08),
        GlyphSpawn(type: GlyphType.star, x: .9, y: .12, vx: .08),
      ],
      targets: const [
        TargetZone(
          id: 'lower',
          bounds: Rect.fromLTWH(.24, .64, .52, .25),
          label: 'SOFT FIELD',
        ),
      ],
      condition: const WinCondition(
        type: WinConditionType.collect,
        holdDuration: 4,
      ),
      bounce: .68,
      pulseStrength: .18,
    ),
    LevelDefinition(
      id: 4,
      chapter: 'PULL',
      title: 'Heavy Star',
      instruction: 'The o is heavy. Pull close and patiently.',
      seed: 1104,
      glyphs: const [
        GlyphSpawn(
          type: GlyphType.neutral,
          x: .18,
          y: .2,
          radius: .026,
          mass: 3.2,
        ),
      ],
      targets: const [
        TargetZone(
          id: 'heavy',
          bounds: Rect.fromLTWH(.55, .58, .3, .25),
          label: 'HEAVY REST',
          accepts: {GlyphType.neutral},
        ),
      ],
      condition: const WinCondition(
        type: WinConditionType.collect,
        holdDuration: 4,
      ),
      pulseStrength: .3,
      damping: .978,
    ),
    LevelDefinition(
      id: 5,
      chapter: 'PULL',
      title: 'Quiet Field',
      instruction: 'Calm every moving glyph below the quiet threshold.',
      seed: 1105,
      glyphs: const [
        GlyphSpawn(type: GlyphType.star, x: .2, y: .25, vx: .23, vy: .12),
        GlyphSpawn(type: GlyphType.neutral, x: .78, y: .22, vx: -.18, vy: .16),
        GlyphSpawn(type: GlyphType.star, x: .3, y: .72, vx: .2, vy: -.17),
        GlyphSpawn(type: GlyphType.neutral, x: .72, y: .75, vx: -.2, vy: -.12),
        GlyphSpawn(type: GlyphType.star, x: .5, y: .48, vx: .14, vy: -.2),
      ],
      targets: const [],
      condition: const WinCondition(
        type: WinConditionType.stabilize,
        holdDuration: 8,
        speedThreshold: .026,
      ),
      damping: .966,
      pulseStrength: .13,
    ),
    LevelDefinition(
      id: 6,
      chapter: 'AVOID',
      title: 'First Obstacle',
      instruction: 'Guide the stars around the # block.',
      seed: 2201,
      glyphs: const [
        GlyphSpawn(type: GlyphType.star, x: .16, y: .25),
        GlyphSpawn(type: GlyphType.star, x: .18, y: .48),
        GlyphSpawn(type: GlyphType.star, x: .16, y: .72),
      ],
      targets: const [
        TargetZone(
          id: 'right',
          bounds: Rect.fromLTWH(.7, .3, .23, .4),
          label: 'SAFE',
        ),
      ],
      obstacles: const [
        ObstacleZone(bounds: Rect.fromLTWH(.42, .22, .16, .56)),
      ],
      condition: const WinCondition(
        type: WinConditionType.collect,
        holdDuration: 4,
      ),
      pulseStrength: .18,
    ),
    LevelDefinition(
      id: 7,
      chapter: 'AVOID',
      title: 'Narrow Gate',
      instruction: 'Thread four stars through the quiet opening.',
      seed: 2202,
      glyphs: const [
        GlyphSpawn(type: GlyphType.star, x: .12, y: .3),
        GlyphSpawn(type: GlyphType.star, x: .2, y: .4),
        GlyphSpawn(type: GlyphType.star, x: .12, y: .6),
        GlyphSpawn(type: GlyphType.star, x: .2, y: .7),
      ],
      targets: const [
        TargetZone(
          id: 'right',
          bounds: Rect.fromLTWH(.7, .25, .24, .5),
          label: 'THROUGH',
        ),
      ],
      obstacles: const [
        ObstacleZone(bounds: Rect.fromLTWH(.44, 0, .12, .39)),
        ObstacleZone(bounds: Rect.fromLTWH(.44, .61, .12, .39)),
      ],
      condition: const WinCondition(
        type: WinConditionType.collect,
        holdDuration: 4,
      ),
      pulseStrength: .17,
    ),
    LevelDefinition(
      id: 8,
      chapter: 'AVOID',
      title: 'Fragile Center',
      instruction: 'Move * to safety. Keep the drifting # away from @.',
      seed: 2203,
      glyphs: const [
        GlyphSpawn(
          type: GlyphType.core,
          x: .5,
          y: .5,
          goalRelevant: false,
          movable: false,
        ),
        GlyphSpawn(
          type: GlyphType.obstacle,
          x: .27,
          y: .25,
          vx: .03,
          vy: .02,
          goalRelevant: false,
          mass: 2,
        ),
        GlyphSpawn(type: GlyphType.star, x: .15, y: .42),
        GlyphSpawn(type: GlyphType.star, x: .2, y: .7),
        GlyphSpawn(type: GlyphType.star, x: .72, y: .18),
      ],
      targets: const [
        TargetZone(
          id: 'safe',
          bounds: Rect.fromLTWH(.68, .58, .25, .3),
          label: 'STARS ONLY',
          accepts: {GlyphType.star},
        ),
      ],
      condition: const WinCondition(
        type: WinConditionType.collect,
        holdDuration: 5,
        avoidCoreType: GlyphType.obstacle,
        avoidCoreDistance: .14,
      ),
      pulseStrength: .17,
    ),
    LevelDefinition(
      id: 9,
      chapter: 'AVOID',
      title: 'Dust Storm',
      instruction: 'The dots are only dust. Gather the four *.',
      seed: 2204,
      glyphs: const [
        GlyphSpawn(type: GlyphType.star, x: .12, y: .2),
        GlyphSpawn(type: GlyphType.star, x: .85, y: .24),
        GlyphSpawn(type: GlyphType.star, x: .15, y: .78),
        GlyphSpawn(type: GlyphType.star, x: .82, y: .74),
        ..._dust,
      ],
      targets: const [
        TargetZone(
          id: 'center',
          bounds: Rect.fromLTWH(.33, .36, .34, .28),
          label: 'FIND *',
        ),
      ],
      condition: const WinCondition(
        type: WinConditionType.collect,
        holdDuration: 5,
      ),
      pulseStrength: .16,
    ),
    LevelDefinition(
      id: 10,
      chapter: 'AVOID',
      title: 'Calm Path',
      instruction: 'Gather every star in 10 taps or fewer.',
      seed: 2205,
      glyphs: const [
        GlyphSpawn(type: GlyphType.star, x: .12, y: .16),
        GlyphSpawn(type: GlyphType.star, x: .28, y: .28),
        GlyphSpawn(type: GlyphType.star, x: .84, y: .18),
        GlyphSpawn(type: GlyphType.star, x: .82, y: .78),
        GlyphSpawn(type: GlyphType.star, x: .18, y: .82),
        GlyphSpawn(type: GlyphType.star, x: .5, y: .12),
      ],
      targets: const [
        TargetZone(
          id: 'center',
          bounds: Rect.fromLTWH(.27, .31, .46, .38),
          label: '10 TAPS',
        ),
      ],
      condition: const WinCondition(
        type: WinConditionType.collect,
        holdDuration: 4,
      ),
      maxTaps: 10,
      pulseStrength: .22,
      damping: .97,
    ),
    LevelDefinition(
      id: 11,
      chapter: 'FLOW',
      title: 'First Swipe',
      instruction: 'Swipe right to make a broad, gentle wind.',
      seed: 3301,
      glyphs: const [
        GlyphSpawn(type: GlyphType.star, x: .12, y: .25),
        GlyphSpawn(type: GlyphType.star, x: .18, y: .4),
        GlyphSpawn(type: GlyphType.star, x: .14, y: .58),
        GlyphSpawn(type: GlyphType.star, x: .2, y: .73),
        GlyphSpawn(type: GlyphType.neutral, x: .1, y: .48),
      ],
      targets: const [
        TargetZone(
          id: 'wind',
          bounds: Rect.fromLTWH(.68, .18, .26, .64),
          label: 'SWIPE →',
        ),
      ],
      condition: const WinCondition(
        type: WinConditionType.collect,
        holdDuration: 4,
      ),
      tapEnabled: false,
      swipeEnabled: true,
      windStrength: .19,
      damping: .971,
    ),
    LevelDefinition(
      id: 12,
      chapter: 'FLOW',
      title: 'Crosswind',
      instruction: 'Swipe for broad motion. Tap for careful placement.',
      seed: 3302,
      glyphs: const [
        GlyphSpawn(type: GlyphType.star, x: .12, y: .18),
        GlyphSpawn(type: GlyphType.star, x: .2, y: .32),
        GlyphSpawn(type: GlyphType.star, x: .15, y: .5),
        GlyphSpawn(type: GlyphType.star, x: .22, y: .7),
        GlyphSpawn(type: GlyphType.star, x: .12, y: .82),
      ],
      targets: const [
        TargetZone(
          id: 'cross',
          bounds: Rect.fromLTWH(.68, .34, .25, .32),
          label: 'FLOW',
        ),
      ],
      obstacles: const [
        ObstacleZone(bounds: Rect.fromLTWH(.43, .08, .1, .36)),
        ObstacleZone(bounds: Rect.fromLTWH(.43, .58, .1, .34)),
      ],
      condition: const WinCondition(
        type: WinConditionType.collect,
        holdDuration: 5,
      ),
      swipeEnabled: true,
      windStrength: .14,
      pulseStrength: .15,
    ),
    LevelDefinition(
      id: 13,
      chapter: 'FLOW',
      title: 'Polarity',
      instruction: 'Settle + on the left and - on the right.',
      seed: 3303,
      glyphs: const [
        GlyphSpawn(type: GlyphType.positive, x: .45, y: .18),
        GlyphSpawn(type: GlyphType.positive, x: .58, y: .32),
        GlyphSpawn(type: GlyphType.positive, x: .48, y: .72),
        GlyphSpawn(type: GlyphType.negative, x: .54, y: .22),
        GlyphSpawn(type: GlyphType.negative, x: .42, y: .48),
        GlyphSpawn(type: GlyphType.negative, x: .55, y: .8),
      ],
      targets: const [
        TargetZone(
          id: 'positive',
          bounds: Rect.fromLTWH(.06, .25, .3, .5),
          label: '+ + +',
          accepts: {GlyphType.positive},
        ),
        TargetZone(
          id: 'negative',
          bounds: Rect.fromLTWH(.64, .25, .3, .5),
          label: '- - -',
          accepts: {GlyphType.negative},
        ),
      ],
      condition: const WinCondition(
        type: WinConditionType.separate,
        holdDuration: 6,
      ),
      swipeEnabled: true,
      pulseStrength: .16,
      windStrength: .1,
    ),
    LevelDefinition(
      id: 14,
      chapter: 'FLOW',
      title: 'Orbit Seed',
      instruction: 'Calm three * near @, but do not touch the core.',
      seed: 3304,
      glyphs: const [
        GlyphSpawn(
          type: GlyphType.core,
          x: .5,
          y: .5,
          goalRelevant: false,
          movable: false,
          radius: .026,
        ),
        GlyphSpawn(type: GlyphType.star, x: .16, y: .22, vx: .08, vy: -.02),
        GlyphSpawn(type: GlyphType.star, x: .84, y: .28, vx: -.06, vy: .04),
        GlyphSpawn(type: GlyphType.star, x: .28, y: .82, vx: .04, vy: -.06),
      ],
      targets: const [
        TargetZone(
          id: 'orbit',
          bounds: Rect.fromLTWH(.22, .22, .56, .56),
          label: 'ORBIT FIELD',
          shape: ZoneShape.circle,
          accepts: {GlyphType.star},
        ),
      ],
      condition: const WinCondition(
        type: WinConditionType.orbit,
        holdDuration: 8,
        speedThreshold: .04,
        orbitInnerRadius: .11,
        orbitOuterRadius: .27,
      ),
      swipeEnabled: true,
      pulseStrength: .12,
      windStrength: .08,
      damping: .974,
    ),
    LevelDefinition(
      id: 15,
      chapter: 'FLOW',
      title: 'Glyph Garden',
      instruction:
          'Plant each symbol in its matching garden. Hold the balance.',
      seed: 3305,
      glyphs: const [
        GlyphSpawn(type: GlyphType.star, x: .15, y: .16),
        GlyphSpawn(type: GlyphType.star, x: .82, y: .2),
        GlyphSpawn(type: GlyphType.star, x: .48, y: .18),
        GlyphSpawn(type: GlyphType.positive, x: .2, y: .48),
        GlyphSpawn(type: GlyphType.positive, x: .75, y: .42),
        GlyphSpawn(type: GlyphType.positive, x: .52, y: .52),
        GlyphSpawn(type: GlyphType.neutral, x: .18, y: .78, mass: 1.6),
        GlyphSpawn(type: GlyphType.neutral, x: .8, y: .76, mass: 1.6),
        GlyphSpawn(type: GlyphType.neutral, x: .48, y: .82, mass: 1.6),
      ],
      targets: const [
        TargetZone(
          id: 'stars',
          bounds: Rect.fromLTWH(.05, .12, .27, .28),
          label: '* GARDEN',
          accepts: {GlyphType.star},
        ),
        TargetZone(
          id: 'plus',
          bounds: Rect.fromLTWH(.365, .59, .27, .28),
          label: '+ GARDEN',
          accepts: {GlyphType.positive},
        ),
        TargetZone(
          id: 'neutral',
          bounds: Rect.fromLTWH(.68, .12, .27, .28),
          label: 'o GARDEN',
          accepts: {GlyphType.neutral},
        ),
      ],
      condition: const WinCondition(
        type: WinConditionType.garden,
        holdDuration: 15,
        speedThreshold: .045,
      ),
      swipeEnabled: true,
      pulseStrength: .15,
      windStrength: .075,
      damping: .971,
    ),
  ];

  static LevelDefinition byId(int id) =>
      levels.firstWhere((level) => level.id == id, orElse: () => levels.first);
}

const List<GlyphSpawn> _dust = [
  GlyphSpawn(
    type: GlyphType.dust,
    x: .08,
    y: .42,
    goalRelevant: false,
    radius: .008,
  ),
  GlyphSpawn(
    type: GlyphType.dust,
    x: .22,
    y: .12,
    goalRelevant: false,
    radius: .008,
  ),
  GlyphSpawn(
    type: GlyphType.dust,
    x: .34,
    y: .32,
    goalRelevant: false,
    radius: .008,
  ),
  GlyphSpawn(
    type: GlyphType.dust,
    x: .42,
    y: .72,
    goalRelevant: false,
    radius: .008,
  ),
  GlyphSpawn(
    type: GlyphType.dust,
    x: .52,
    y: .18,
    goalRelevant: false,
    radius: .008,
  ),
  GlyphSpawn(
    type: GlyphType.dust,
    x: .6,
    y: .84,
    goalRelevant: false,
    radius: .008,
  ),
  GlyphSpawn(
    type: GlyphType.dust,
    x: .7,
    y: .45,
    goalRelevant: false,
    radius: .008,
  ),
  GlyphSpawn(
    type: GlyphType.dust,
    x: .88,
    y: .52,
    goalRelevant: false,
    radius: .008,
  ),
  GlyphSpawn(
    type: GlyphType.dust,
    x: .62,
    y: .62,
    goalRelevant: false,
    radius: .008,
  ),
  GlyphSpawn(
    type: GlyphType.dust,
    x: .28,
    y: .88,
    goalRelevant: false,
    radius: .008,
  ),
];
