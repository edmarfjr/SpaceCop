import 'package:flutter_test/flutter_test.dart';
import 'package:starcop/domain/battle/bestiary.dart';
import 'package:starcop/domain/battle/enemies.dart';

FoeEntry _foe(String id) => Bestiary.all.firstWhere((e) => e.id == id);

void main() {
  test('every bestiary enemy can be fought alone', () {
    for (final entry in Bestiary.all) {
      expect(Arena.encounter([entry]), isNotNull, reason: entry.id);
    }
  });

  test('three of any non-boss fit, unless they are too big', () {
    for (final entry in Bestiary.all) {
      if (entry.tier == FoeTier.boss) continue;
      final fight = Arena.encounter([entry, entry, entry]);
      if (fight == null) continue;
      final cells = {
        for (final s in fight.spawns)
          for (final part in s.def.footprint) s.pos + part,
      };
      final size = fight.spawns.fold(0, (n, s) => n + s.def.footprint.length);
      expect(cells.length, size, reason: entry.id);
      expect(cells.every((c) => c.inBounds && c.x >= 3), isTrue);
    }
    expect(Arena.encounter(List.filled(3, _foe('gruntGun'))), isNotNull);
    expect(Arena.encounter(List.filled(3, _foe('etRider'))), isNotNull);
  });

  test('a boss fights alone, with its own fight', () {
    expect(Arena.encounter([_foe('tank'), _foe('gruntGun')]), isNull);
    final colonel = Arena.encounter([_foe('colonel')])!;
    expect(colonel.spawns.first.def, same(Enemies.colonel));
    expect(colonel.spawns.length, 3);
  });

  test('no more than three, and not none', () {
    expect(Arena.encounter([]), isNull);
    expect(Arena.encounter(List.filled(4, _foe('gruntGun'))), isNull);
  });

  test('drawn in the latest mission picked', () {
    expect(Arena.act([_foe('gruntGun'), _foe('shadowFly')]), 3);
  });
}
