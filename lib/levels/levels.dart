import '../engine/level.dart';
import 'world_concepts.dart';
import 'world_decent.dart';
import 'world_intro.dart';

/// A factory that builds a fresh instance of a level (levels are procedural and
/// stateful, so each play needs a new instance).
typedef LevelFactory = Level Function();

/// A named world: a display title and an ordered list of level factories.
class World {
  const World(this.name, this.levels);
  final String name;
  final List<LevelFactory> levels;
}

/// The 49 shipping levels across 3 worlds, in order. Progression is linear
/// across the concatenation of all three worlds (spec §11.5).
final List<World> worlds = [
  World('INTRO', [
    () => RampUpIntro(),
    () => RampUpGapOne(),
    () => RampUpGapTwo(),
    () => RampUpDropTurn(),
    () => RampUpFlatTurn(),
    () => RampUpFlatTurnGap(),
    () => RampUpPlatform(),
    () => RampUpTurnPlatform(),
    () => RampUpFallTurnGap(),
    () => RampUpFallTurnPlatform(),
    () => RampUpCrossingOne(),
    () => RampUpCrossingTwo(),
    () => RampUpCrossingThree(),
    () => RampUpSpikes(),
    () => RampUpSpikesTwo(),
    () => RampUpSpikesFive(),
  ]),
  World('CONCEPTS', [
    () => RampUpLearnToSwimOne(),
    () => RampUpJumpers(),
    () => RampUpStickiness(),
    () => RampUpFunSeven(),
    () => RampUpHotLavaCrossing(),
    () => GumOne(),
    () => RampUpFunThirtyFour(),
    () => RampUpAmphibious(),
    () => RampUpFunTwentyEight(),
    () => RampUpSimpleStuffTwo(),
    () => RampUpStuffThree(),
    () => RampUpFunEighteen(),
    () => RampUpFunFive(),
    () => RampUpFunTwentyFive(),
    () => RampUpMix(),
  ]),
  World('DECENT LEVELS', [
    () => RampUpFunSeventeen(),
    () => GumTwo(),
    () => GumThree(),
    () => GumFour(),
    () => GumFive(),
    () => GumSix(),
    () => RampUpFunThree(),
    () => RampUpFunFour(),
    () => RampUpFunSix(),
    () => RampUpBumEight(),
    () => RampUpFunEight(),
    () => RampUpFunTen(),
    () => RampUpFunSixteen(),
    () => RampUpFunNineteen(),
    () => RampUpFunTwenty(),
    () => RampUpFunTwentyOne(),
    () => RampUpFunTwentyFour(),
    () => RampUpFunTwentySix(),
  ]),
];

/// Flattened global order across all worlds, for linear progression.
final List<LevelFactory> allLevels = [
  for (final world in worlds) ...world.levels,
];

/// (worldIndex, indexInWorld) for a given global level index.
({int world, int indexInWorld}) worldPositionFor(int globalIndex) {
  var remaining = globalIndex;
  for (var w = 0; w < worlds.length; w++) {
    if (remaining < worlds[w].levels.length) {
      return (world: w, indexInWorld: remaining);
    }
    remaining -= worlds[w].levels.length;
  }
  return (world: 0, indexInWorld: 0);
}

/// Global index of the first level in [worldIndex].
int globalIndexForWorldStart(int worldIndex) {
  var index = 0;
  for (var w = 0; w < worldIndex; w++) {
    index += worlds[w].levels.length;
  }
  return index;
}
