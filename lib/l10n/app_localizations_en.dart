// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'StarCop\'s Raid';

  @override
  String get commonBack => 'Back';

  @override
  String get commonContinue => 'Continue';

  @override
  String get commonManual => 'Manual';

  @override
  String get commonSettings => 'Settings';

  @override
  String get commonMainMenu => 'Main menu';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSound => 'SOUND';

  @override
  String get settingsMusic => 'Music';

  @override
  String get settingsEffects => 'Effects';

  @override
  String get settingsAudio => 'Audio';

  @override
  String get settingsOn => 'On';

  @override
  String get settingsOff => 'Muted';

  @override
  String get settingsLanguage => 'LANGUAGE';

  @override
  String get settingsLanguageHint => 'Texts change right away.';

  @override
  String settingsVolume(int percent) {
    return '$percent%';
  }

  @override
  String get pauseTitle => 'PAUSED';

  @override
  String pauseTime(String time) {
    return 'Time $time';
  }

  @override
  String get pauseViewDeck => 'View deck';

  @override
  String get pauseAbandon => 'Abandon run';

  @override
  String get abandonTitle => 'ABANDON RUN?';

  @override
  String get abandonBody => 'The run ends here, as a defeat.';

  @override
  String get abandonConfirm => 'Abandon';

  @override
  String get deckTabDraw => 'Draw';

  @override
  String get deckTabHand => 'Hand';

  @override
  String get deckTabDiscard => 'Discard';

  @override
  String get deckTabAll => 'Deck';

  @override
  String deckTab(String tab, int count) {
    return '$tab $count';
  }

  @override
  String get deckEmpty => 'No cards here · tap to close';

  @override
  String deckHintRun(int count) {
    return 'Deck ($count) · tap a card to view · outside to close';
  }

  @override
  String get deckHintBattle => 'Tap a card to view · outside the tabs to close';

  @override
  String get enemyMobileCannonName => 'Mobile Cannon';

  @override
  String get enemyRootName => 'Root';

  @override
  String get enemyBubblerName => 'Bubbler';

  @override
  String get enemyCannonName => 'Fixed Cannon';

  @override
  String get enemyBruteName => 'Brute Thug';

  @override
  String get enemyDiggerName => 'Engineer Thug';

  @override
  String get enemyPrismName => 'Infiltrator Thug';

  @override
  String get enemyLavaGuardName => 'Autonomous Artillery';

  @override
  String get enemyColossusName => 'Seismic Colossus';

  @override
  String get enemyColossusFistName => 'Fist';

  @override
  String get enemyMaestroName => 'Elemental Maestro';

  @override
  String get enemyNoteName => 'Note';

  @override
  String get enemyGruntGunName => 'Gunner Thug';

  @override
  String get enemyGruntDuckName => 'Crouching Gunner Thug';

  @override
  String get enemyGruntMeleeName => 'Melee Thug';

  @override
  String get enemyGruntGrenadeName => 'Grenadier Thug';

  @override
  String get enemyGruntArtilleryName => 'Artillery Thug';

  @override
  String get enemySentryName => 'Turret';

  @override
  String get enemyRoosterName => 'TechnoCluck';

  @override
  String get enemyTwoHeadName => 'Two-Headed Thug';

  @override
  String get enemyTankName => 'War Tank';

  @override
  String get enemyColonelName => 'Colonel';

  @override
  String get enemyColonelGuardName => 'Bodyguard';

  @override
  String get enemyArgosName => 'ARGOS';

  @override
  String get enemyArgosTurretName => 'Defense Tower';

  @override
  String get enemyEtWarriorName => 'Native Warrior';

  @override
  String get enemyEtGunnerName => 'Native Gunner';

  @override
  String get enemyEtTrapName => 'Ambush Beast';

  @override
  String get enemyEtShamanName => 'Native Shaman';

  @override
  String get enemyEnergySphereName => 'Energy Sphere';

  @override
  String get enemyEtRiderName => 'Native Rider';

  @override
  String get enemyEtShieldBearerName => 'Native Shieldbearer';

  @override
  String get enemyEtHealerName => 'Native Healer';

  @override
  String get enemySentinelName => 'Ancient Sentinel';

  @override
  String get enemyScarabName => 'Mech Scarab';

  @override
  String get enemyLeaperName => 'Leaping Beast';

  @override
  String get enemyLaserDroneName => 'Laser Drone';

  @override
  String get enemyRuinGolemName => 'Ruin Golem';

  @override
  String get enemyEtChampionName => 'Native Champion';

  @override
  String get enemyPriestessName => 'Native Priestess';

  @override
  String get enemyPortalName => 'Ancient Portal';

  @override
  String get enemyTribeKingName => 'Tribe King';

  @override
  String get enemyTotemName => 'Ancient Totem';

  @override
  String get enemyHighPriestName => 'Priest of the Serpent God';

  @override
  String get enemySerpentName => 'Ancient Serpent';

  @override
  String get enemySerpentBodyName => 'Serpent Body';

  @override
  String get enemySerpentTailName => 'Serpent Tail';

  @override
  String get enemyVoidEyeName => 'Abyss Eye';

  @override
  String get enemyHemisphereName => 'Hemisphere';

  @override
  String get enemyShadowGunName => 'Shadow Gunner';

  @override
  String get enemyShadowFlyName => 'Winged Shadow';

  @override
  String get enemyShadowJumperName => 'Leaping Shadow';

  @override
  String get enemyShadowNestName => 'Shadow Nest';

  @override
  String get enemyShadowTickName => 'Shadow Tick';

  @override
  String get enemyPredatorName => 'Predatory Shadow';

  @override
  String get enemyStalkerName => 'Lurking Shadow';

  @override
  String get enemyKindMachine => 'Machine';

  @override
  String get enemyKindOrganic => 'Organic';

  @override
  String get enemyKindEthereal => 'Ethereal';

  @override
  String get elementNeutral => 'Neutral';

  @override
  String get elementFire => 'Fire';

  @override
  String get elementAqua => 'Aqua';

  @override
  String get elementElec => 'Electric';

  @override
  String get elementWood => 'Wood';

  @override
  String get bestiaryTierCommon => 'Common';

  @override
  String get bestiaryTierElite => 'Elite';

  @override
  String get bestiaryTierBoss => 'Boss';

  @override
  String get bestiaryGruntGunDesc => 'Thug armed with an assault rifle.';

  @override
  String get bestiaryGruntDuckDesc =>
      'Stays crouched in position, firing bursts.';

  @override
  String get bestiaryGruntMeleeDesc => 'Trained in close-quarters combat.';

  @override
  String get bestiaryGruntGrenadeDesc =>
      'Grenadier who uses incendiary grenades.';

  @override
  String get bestiaryGruntArtilleryDesc => 'Operates a mortar.';

  @override
  String get bestiarySentryDesc => 'Retractable turret.';

  @override
  String get bestiaryRoosterDesc => 'Cyborg rooster that charges fast.';

  @override
  String get bestiaryBruteDesc =>
      'Carries a front shield and a shotgun. Wait for it to lower the shield to attack, or hit it from the flanks.';

  @override
  String get bestiaryDiggerDesc => 'Engineer specialized in tunnels.';

  @override
  String get bestiaryPrismDesc =>
      'Armed with a submachine gun; always moves in pairs.';

  @override
  String get bestiaryLavaGuardDesc =>
      'Automated artillery piece that fires mortars and incendiary grenades.';

  @override
  String get bestiaryTwoHeadDesc =>
      'Lab-made aberration armed with a submachine gun and grenades.';

  @override
  String get bestiaryTankDesc =>
      'TAURUS-RTX74 light battle tank, armed with a missile launcher and a machine gun.';

  @override
  String get bestiaryColonelDesc =>
      'Tactical commander of the whole operation, always escorted by bodyguards.';

  @override
  String get bestiaryArgosDesc =>
      'The base’s central mainframe, run by an autonomous AI.';

  @override
  String get bestiaryEtWarriorDesc =>
      'Native armed with a kind of polearm. Very agile.';

  @override
  String get bestiaryEtGunnerDesc =>
      'Native armed with a kind of makeshift cannon. Very agile.';

  @override
  String get bestiaryEtTrapDesc =>
      'Creature lurking underground. You must lure it out to expose it.';

  @override
  String get bestiaryEtShamanDesc =>
      'A kind of native shaman. Creates energy spheres.';

  @override
  String get bestiaryEtShieldBearerDesc =>
      'Native with a crude frontal energy shield, often guarding others.';

  @override
  String get bestiaryEtHealerDesc =>
      'A kind of native healer. Take it out first.';

  @override
  String get bestiarySentinelDesc =>
      'Ancient automated defense weapon of the ruins. Fires sweeping shots.';

  @override
  String get bestiaryScarabDesc =>
      'A kind of explosive drone that moves in swarms.';

  @override
  String get bestiaryLeaperDesc => 'Native beast that attacks with long leaps.';

  @override
  String get bestiaryLaserDroneDesc =>
      'Surveillance drone of the ruins. Very agile, it locks onto your panel and fires a laser (15).';

  @override
  String get bestiaryEtRiderDesc =>
      'Native riding a beast of burden. Watch out for its charges.';

  @override
  String get bestiaryRuinGolemDesc =>
      'Ancient construct of the ruins that demolishes everything around it.';

  @override
  String get bestiaryEtChampionDesc =>
      'Veteran tribe warrior. Alternates a cut reaching 2 panels in a row and one sweeping the whole column (25).';

  @override
  String get bestiaryPriestessDesc =>
      'Native priestess who creates illusions and blends in among them.';

  @override
  String get bestiaryPortalDesc =>
      'Ancient portal technology found in the ruins, used by the natives.';

  @override
  String get bestiaryTribeKingDesc =>
      'Tribal leader of the natives. His energy totems keep him invulnerable.';

  @override
  String get bestiaryHighPriestDesc =>
      'High priest of the natives. Interrupt his ritual before it is complete.';

  @override
  String get bestiarySerpentDesc =>
      'Ancient construct lurking in the ruins, worshipped as a god by the natives.';

  @override
  String get bestiaryShadowGunDesc =>
      'A being that fires some kind of dark energy projectile.';

  @override
  String get bestiaryShadowFlyDesc =>
      'A floating being that seems to vanish and fires dark energy orbs.';

  @override
  String get bestiaryShadowJumperDesc =>
      'Predatory beast that materializes as it pounces.';

  @override
  String get bestiaryShadowNestDesc => 'A nest of vile creatures.';

  @override
  String get bestiaryPredatorDesc =>
      'A predator that vanishes into the shadows and reappears for a precise strike. Lure it into a trap.';

  @override
  String get bestiaryStalkerDesc => 'Attacks with a blast of dark energy.';

  @override
  String get bestiaryVoidEyeDesc =>
      'Splits into Hemispheres and turns invulnerable.';

  @override
  String get rarityCommon => 'Common';

  @override
  String get rarityUncommon => 'Uncommon';

  @override
  String get rarityRare => 'Rare';

  @override
  String get familyProjectile => 'Projectile';

  @override
  String get familyExplosive => 'Explosive';

  @override
  String get familyEnergy => 'Energy';

  @override
  String get familyMelee => 'Melee';

  @override
  String get familyEquipment => 'Equipment';

  @override
  String get familyConsumable => 'Consumable';

  @override
  String get familyTactical => 'Tactical';

  @override
  String get deckTestName => 'test & animation';

  @override
  String get deckTestTagline => 'Test the card animations.';

  @override
  String get deckStandardName => 'Basic Kit';

  @override
  String get deckStandardTagline => 'Be geared up and ready for any challenge.';

  @override
  String get deckProjectileName => 'Bullets';

  @override
  String get deckProjectileTagline =>
      'Armed to the teeth. Face your enemies with pure firepower.';

  @override
  String get deckMeleeName => 'Melee';

  @override
  String get deckMeleeTagline =>
      'Master close-quarters combat. Face your enemies up close.';

  @override
  String get deckEnergyName => 'Energy';

  @override
  String get deckEnergyTagline =>
      'Using the most advanced weapons. Deal area damage and disable your enemies.';

  @override
  String get deckExplosiveName => 'Explosives';

  @override
  String get deckExplosiveTagline =>
      'Specialize in explosives. Blow your problems sky-high.';

  @override
  String get cardViewCancel => 'Cancel';

  @override
  String get chipShotName => 'Quick Shot';

  @override
  String get chipShotDesc => 'Fires a projectile.';

  @override
  String get chipCannonName => 'Aimed Shot';

  @override
  String get chipCannonDesc => 'Fires a projectile.';

  @override
  String get chipSmgName => 'SMG';

  @override
  String get chipSmgDesc => '3-shot burst.';

  @override
  String get chipShotgunName => 'Shotgun';

  @override
  String get chipShotgunDesc => 'Hits the target and one behind.';

  @override
  String get chipVShotName => 'Plasma';

  @override
  String get chipVShotDesc => 'Hits target and the diagonals behind.';

  @override
  String get chipMeltaName => 'Melta';

  @override
  String get chipMeltaDesc => 'Hits the whole row ahead of you.';

  @override
  String get chipMissileName => 'Rocket';

  @override
  String get chipMissileDesc => 'Blasts a cross on the row\'s first target.';

  @override
  String get chipBatonName => 'Baton';

  @override
  String get chipBatonDesc => 'Frontal blow that stuns for 3 s.';

  @override
  String get chipSwordName => 'Sword';

  @override
  String get chipSwordDesc => 'Slashes the column ahead.';

  @override
  String get chipShoulderBashName => 'Bash';

  @override
  String get chipShoulderBashDesc => 'Frontal blow; pushes the target.';

  @override
  String get chipEnergyWhipName => 'Energy Whip';

  @override
  String get chipEnergyWhipDesc =>
      'Hits the 2 panels ahead and pulls whoever is on the 2nd.';

  @override
  String get chipSeismicHammerName => 'Seismic Hammer';

  @override
  String get chipSeismicHammerDesc => 'Hits the panel ahead and cracks it.';

  @override
  String get chipGrenadeName => 'Grenade';

  @override
  String get chipGrenadeDesc => 'Hits the 3rd panel ahead. One use.';

  @override
  String get chipIncendiaryGrenadeName => 'Fire Grenade';

  @override
  String get chipIncendiaryGrenadeDesc =>
      'Hits the 3rd panel ahead: center turns to Lava. One use.';

  @override
  String get chipSmokeGrenadeName => 'Smoke Grenade';

  @override
  String get chipSmokeGrenadeDesc =>
      'Hits the 3rd panel ahead: leaves Smoke. One use.';

  @override
  String get chipStunGrenadeName => 'Stun Grenade';

  @override
  String get chipStunGrenadeDesc => 'Hits the 3rd panel ahead: stuns. One use.';

  @override
  String get chipRecoverName => 'First Aid';

  @override
  String get chipRecoverDesc => 'Restores 10 HP. One use.';

  @override
  String get chipAtkBoostName => 'AP Round';

  @override
  String get chipAtkBoostDesc => 'Your next attack deals +10 damage.';

  @override
  String get chipEnergyDrinkName => 'Energizer';

  @override
  String get chipEnergyDrinkDesc => '+2 Energy this turn.';

  @override
  String get chipEnergyTankName => 'Energy Tank';

  @override
  String get chipEnergyTankDesc =>
      '+1 max Energy until the fight ends. One use.';

  @override
  String get chipPowerGeneratorName => 'Power Generator';

  @override
  String get chipPowerGeneratorDesc =>
      'The gauge fills 20% faster until the fight ends. One use.';

  @override
  String get chipCrackerName => 'Cracker';

  @override
  String get chipCrackerDesc => 'Shot that cracks the target\'s panel.';

  @override
  String get chipBubblePushName => 'Water Cannon';

  @override
  String get chipBubblePushDesc => 'Wets and pushes target.';

  @override
  String get chipCrossFlameName => 'Cross Flame';

  @override
  String get chipCrossFlameDesc =>
      'Lobbed at the row\'s first enemy, over obstacles: explodes in a cross.';

  @override
  String get chipThunderLanceName => 'Thunderlance';

  @override
  String get chipThunderLanceDesc => 'Hits the 3 enemy columns of your row.';

  @override
  String get chipBarrierName => 'Energy Shield';

  @override
  String get chipBarrierDesc => 'Blocks the next hit. Up to 5 s.';

  @override
  String get chipMirrorName => 'Mirror Shield';

  @override
  String get chipMirrorDesc =>
      'Shield on your panel for 5 s: returns enemy shots at double damage.';

  @override
  String get chipSeedGrassName => 'Sow Grass';

  @override
  String get chipSeedGrassDesc => 'Your panels become Grass for 15 s.';

  @override
  String get chipAreaStealName => 'Invade';

  @override
  String get chipAreaStealDesc =>
      'Steals an enemy column, deals 5 damage and pushes whoever is there.';

  @override
  String get chipBarricadeName => 'Barricade';

  @override
  String get chipBarricadeDesc =>
      '40 HP barricade in front of you. Blocks enemy shots.';

  @override
  String get chipMineName => 'Mine';

  @override
  String get chipMineDesc => 'Hidden mine on the enemy side: 40 damage.';

  @override
  String get chipTurretName => 'Drone';

  @override
  String get chipTurretDesc =>
      '30 HP drone that shoots 5 damage per second for 10 s.';

  @override
  String get chipHookName => 'Hook';

  @override
  String get chipHookDesc =>
      'Pulls the row\'s first target forward and stuns it.';

  @override
  String get chipCryoGrenadeName => 'Cryonade';

  @override
  String get chipCryoGrenadeDesc =>
      'Hits the 3rd panel ahead: wets, center freezes. One use.';

  @override
  String get chipEmpName => 'EMP Pulse';

  @override
  String get chipEmpDesc => 'Hits the 3rd panel ahead: drops shields. One use.';

  @override
  String get chipNeuralVineName => 'Neural Vine';

  @override
  String get chipNeuralVineDesc => 'Shot that roots the target for 3 s.';

  @override
  String get chipLaserSightName => 'Laser Aim';

  @override
  String get chipLaserSightDesc => 'Marks the row\'s first target.';

  @override
  String get chipOverchargeName => 'Overcharge';

  @override
  String get chipOverchargeDesc =>
      'Your next Attack card counts twice in the chain.';

  @override
  String get chipTractorBeamName => 'Tractor Beam';

  @override
  String get chipTractorBeamDesc => 'Pulls every enemy in the row 1 panel.';

  @override
  String get chipTeslaCoilName => 'Tesla Coil';

  @override
  String get chipTeslaCoilDesc => '30 HP coil in front: deals 5 energy damage.';

  @override
  String get chipOverclockName => 'Overclock';

  @override
  String get chipOverclockDesc => 'Your next card is used twice. One use.';

  @override
  String get chipSniperName => 'Sniper Rifle';

  @override
  String get chipSniperDesc =>
      'Fires a projectile; +15 if the target is in the back column.';

  @override
  String get chipIncendiaryRoundName => 'Fire Round';

  @override
  String get chipIncendiaryRoundDesc => 'Fires a shot that burns the target.';

  @override
  String get chipPiercingShotName => 'Piercing Shot';

  @override
  String get chipPiercingShotDesc => 'Fires a shot that pierces targets.';

  @override
  String get chipTranqDartName => 'Tranq Dart';

  @override
  String get chipTranqDartDesc => 'Fires a shot that stuns the target.';

  @override
  String get chipFragGrenadeName => 'Frag Grenade';

  @override
  String get chipFragGrenadeDesc =>
      'Hits the 3rd panel ahead: blasts a 3x3 square. One use.';

  @override
  String get chipMortarName => 'Mortar';

  @override
  String get chipMortarDesc => 'Shells the back column. One use.';

  @override
  String get chipFissureBombName => 'Fissure Bomb';

  @override
  String get chipFissureBombDesc =>
      'Hits the 3rd panel ahead: cracks the column. One use.';

  @override
  String get chipFusionLaserName => 'Fusion Laser';

  @override
  String get chipFusionLaserDesc =>
      'Laser through the whole row; the first target\'s panel turns to Lava.';

  @override
  String get chipFreezeRayName => 'Freeze Ray';

  @override
  String get chipFreezeRayDesc => 'Ray: wets the target and freezes its panel';

  @override
  String get chipSteadyBeamName => 'Steady Beam';

  @override
  String get chipSteadyBeamDesc => 'Steady energy beam.';

  @override
  String get chipDaggerName => 'Knife';

  @override
  String get chipDaggerDesc => 'Frontal blow.';

  @override
  String get chipThermalBladeName => 'Thermal Blade';

  @override
  String get chipThermalBladeDesc => 'Slashes the column ahead; burns targets.';

  @override
  String get chipScytheName => 'Scythe';

  @override
  String get chipScytheDesc => 'Slashes the 2 diagonal panels ahead.';

  @override
  String get chipHydraulicFistName => 'Hydraulic Fist';

  @override
  String get chipHydraulicFistDesc => 'Frontal blow; pushes target 3 panels.';

  @override
  String get chipFireTurretName => 'Fire Turret';

  @override
  String get chipFireTurretDesc =>
      '30 HP turret that deals 5 damage every 2 s for 10 s; sets targets on fire.';

  @override
  String get chipMinefieldName => 'Minefield';

  @override
  String get chipMinefieldDesc =>
      '2 hidden mines on the enemy side: 25 damage each.';

  @override
  String get chipStimulantName => 'Stimulant';

  @override
  String get chipStimulantDesc => '+3 Energy this turn. One use.';

  @override
  String get chipSpecialAmmoName => 'Special Ammo';

  @override
  String get chipSpecialAmmoDesc =>
      'Your Projectile cards deal +3 damage until the fight ends. One use.';

  @override
  String get chipCombatScanName => 'Combat Scan';

  @override
  String get chipCombatScanDesc =>
      'Marks every enemy for 3 s: each hit deals +5.';

  @override
  String get chipJammerName => 'Jammer';

  @override
  String get chipJammerDesc => 'Stuns every enemy for 3 s.';

  @override
  String get chipDashName => 'Dash';

  @override
  String get chipDashDesc =>
      'Dashes to your front line, strikes the panel ahead.';

  @override
  String get chipMedicDroneName => 'Medic Drone';

  @override
  String get chipMedicDroneDesc =>
      '20 HP drone that heals 2 HP per second for 8 s.';

  @override
  String get chipDomeGeneratorName => 'Dome Generator';

  @override
  String get chipDomeGeneratorDesc => 'Blocks the next 3 hits. Up to 10 s.';

  @override
  String get chipRepairKitName => 'Repair Kit';

  @override
  String get chipRepairKitDesc =>
      'Restores 5 HP and removes negative statuses. One use.';

  @override
  String get chipNanobotsName => 'Nanobots';

  @override
  String get chipNanobotsDesc =>
      'Regenerates 1 HP per second for 15 s. One use.';

  @override
  String get chipTacticalReloadName => 'Quick Reload';

  @override
  String get chipTacticalReloadDesc => 'Draw 2 cards (max 7 cards).';

  @override
  String get chipResonanceName => 'Resonant Pulse';

  @override
  String get chipResonanceDesc =>
      'Energy shot: extra damage by its place in the chain.';

  @override
  String get chipWildcardName => 'Joker';

  @override
  String get chipWildcardDesc =>
      'Your next Attack card counts as the current chain\'s family.';

  @override
  String get chipAdrenalineName => 'Adrenaline';

  @override
  String get chipAdrenalineDesc =>
      'Your next 3 attacks deal +5 damage. One use.';

  @override
  String get chipRicochetName => 'Ricochet';

  @override
  String get chipRicochetDesc =>
      'Fires a shot that bounces to a random target.';

  @override
  String get chipVoltaicArcName => 'Voltaic Arc';

  @override
  String get chipVoltaicArcDesc =>
      'Energy projectile that jumps to an enemy next to the target';

  @override
  String get chipHomingRocketName => 'Homing Rocket';

  @override
  String get chipHomingRocketDesc =>
      'Hits the lowest-HP target; blasts a cross. One use.';

  @override
  String get chipC4Name => 'C4';

  @override
  String get chipC4Desc =>
      'Sticks to the row\'s first enemy; blasts a cross 3 s later. One use.';

  @override
  String get chipTntName => 'TNT';

  @override
  String get chipTntDesc =>
      'Throws TNT at the 3rd panel ahead; it explodes 2 s later. One use.';

  @override
  String get chipAssistedAimName => 'Assisted Aim';

  @override
  String get chipAssistedAimDesc =>
      'Your next shot hits the lowest-HP target, in any row.';

  @override
  String get chipHologramName => 'Hologram';

  @override
  String get chipHologramDesc =>
      '40 HP decoy on your panel for 5 s: Lures enemies.';

  @override
  String get chipSpearName => 'Spear';

  @override
  String get chipSpearDesc =>
      'Spear that pushes the target and sticks in the floor, blocking enemies.';

  @override
  String get chipEnergyCannonName => 'Arm Cannon';

  @override
  String get chipEnergyCannonDesc => 'Energy projectile.';

  @override
  String get chipPolearmName => 'Polearm';

  @override
  String get chipPolearmDesc =>
      'Strikes the 2 panels ahead and pushes the target on the 2nd panel.';

  @override
  String get chipBugName => 'Bug';

  @override
  String get chipBugDesc => 'Does nothing.';

  @override
  String get chipWhisperName => 'Whisper';

  @override
  String get chipWhisperDesc => 'When drawn, deals 2 damage to you.';

  @override
  String get chipExecutionShotName => 'Execution Shot';

  @override
  String get chipExecutionShotDesc =>
      'Fires a projectile; +20 damage if the target is under 30% HP.';

  @override
  String get chipStackingRoundName => 'Stacking Shot';

  @override
  String get chipStackingRoundDesc =>
      'Fires a projectile. +5 damage on every copy of this card.';

  @override
  String get chipStaticDischargeName => 'Static Discharge';

  @override
  String get chipStaticDischargeDesc =>
      'Fires an energy projectile; if the target is Wet, stuns for 1 s.';

  @override
  String get chipConductorName => 'Conduit';

  @override
  String get chipConductorDesc =>
      'Energy projectile; if the target is Wet, jumps to every Wet target.';

  @override
  String get chipQuantumAnchorName => 'Quantum Anchor';

  @override
  String get chipQuantumAnchorDesc =>
      'Fires an energy projectile; an Ethereal target hit turns solid for 3 s.';

  @override
  String get chipNetworkSurgeName => 'Network Surge';

  @override
  String get chipNetworkSurgeDesc => 'Hits every Machine in the arena.';

  @override
  String get chipSweepLaserName => 'Sweep Laser';

  @override
  String get chipSweepLaserDesc =>
      'Fires lasers at the first targets of all 3 rows.';

  @override
  String get chipDetonatorName => 'Detonator';

  @override
  String get chipDetonatorDesc =>
      'Each Burning enemy takes the card\'s damage and stops burning.';

  @override
  String get chipGravityGrenadeName => 'Grav Grenade';

  @override
  String get chipGravityGrenadeDesc =>
      'Hits the 3rd panel ahead: pulls targets to the center. One use.';

  @override
  String get chipParryName => 'Parry';

  @override
  String get chipParryDesc =>
      'For 3 s, parries every attack and hits back the row\'s 1st enemy.';

  @override
  String get chipAcrobaticLeapName => 'Acrobatic Leap';

  @override
  String get chipAcrobaticLeapDesc =>
      'Hits the panel ahead, steps back 1 panel.';

  @override
  String get chipVampireBladeName => 'Vampire Blade';

  @override
  String get chipVampireBladeDesc =>
      'Frontal blow that heals half the damage dealt.';

  @override
  String get chipAmmoKitName => 'Ammo Kit';

  @override
  String get chipAmmoKitDesc =>
      'Puts 2 Quick Shots in hand this fight. One use.';

  @override
  String get chipRecycleCapsuleName => 'Recycling';

  @override
  String get chipRecycleCapsuleDesc =>
      'The last card used returns from discard to hand. One use.';

  @override
  String get chipReserveBatteryName => 'Reserve Battery';

  @override
  String get chipReserveBatteryDesc =>
      'Energy left this turn carries to the next. One use.';

  @override
  String get chipStabilizerName => 'Stabilizer';

  @override
  String get chipStabilizerDesc =>
      'Cards in your next hand cost 1 less. One use.';

  @override
  String get chipEmergencySyringeName => 'Emergency Shot';

  @override
  String get chipEmergencySyringeDesc =>
      'Heals 25 HP if you are under 30% HP; otherwise, heals 5. One use.';

  @override
  String get chipFreezeSprayName => 'Liquid Nitrogen';

  @override
  String get chipFreezeSprayDesc => 'The panels ahead of you freeze.';

  @override
  String get chipRepairPlatformName => 'Repair Platform';

  @override
  String get chipRepairPlatformDesc => 'Repairs the panels on your side.';

  @override
  String get chipChargePadName => 'Charge Pad';

  @override
  String get chipChargePadDesc =>
      'Your panel fills the gauge 50% faster while you stand on it, for 10 s.';

  @override
  String get chipRetreatOrderName => 'Menace';

  @override
  String get chipRetreatOrderDesc => 'Pushes every enemy 1 panel back.';

  @override
  String get chipPatternReadingName => 'Pattern Reading';

  @override
  String get chipPatternReadingDesc => 'For 5 s, you take half damage.';

  @override
  String get chipSmgUpDesc => '4-shot burst.';

  @override
  String get chipBatonUpDesc => 'Strikes the column ahead and stuns for 4 s.';

  @override
  String get chipStunGrenadeUpDesc =>
      'Hits the 3rd panel ahead: stuns for 4 s. One use.';

  @override
  String get chipSmokeGrenadeUpDesc =>
      'Hits the 3rd panel ahead: leaves Smoke for 15 s. One use.';

  @override
  String get chipRecoverUpDesc => 'Restores 15 HP. One use.';

  @override
  String get chipAtkBoostUpDesc => 'Your next attack deals +20 damage.';

  @override
  String get chipPowerGeneratorUpDesc =>
      'The gauge fills 30% faster until the fight ends. One use.';

  @override
  String get chipBubblePushUpDesc => 'Wets and pushes target 2 panels.';

  @override
  String get chipBarrierUpDesc => 'Blocks the next hit. Up to 8 s.';

  @override
  String get chipMirrorUpDesc =>
      'Shield on your panel for 8 s: returns enemy shots at double damage.';

  @override
  String get chipAreaStealUpDesc =>
      'Steals an enemy column, deals 10 damage and pushes whoever is there.';

  @override
  String get chipBarricadeUpDesc =>
      '60 HP barricade in front of you. Blocks enemy shots.';

  @override
  String get chipMineUpDesc => 'Hidden mine on the enemy side: 60 damage.';

  @override
  String get chipTurretUpDesc =>
      '30 HP drone that shoots 5 damage per second for 15 s.';

  @override
  String get chipLaserSightUpDesc => 'Marks the row\'s first target for 8 s.';

  @override
  String get chipTractorBeamUpDesc => 'Pulls every enemy in the row 2 panels.';

  @override
  String get chipTeslaCoilUpDesc =>
      '30 HP coil in front: deals 5 energy damage for 12 s.';

  @override
  String get chipTranqDartUpDesc =>
      'Fires a shot that stuns the target for 4 s.';

  @override
  String get chipFireTurretUpDesc =>
      '30 HP turret that deals 5 damage every 2 s for 15 s; sets targets on fire.';

  @override
  String get chipMinefieldUpDesc =>
      '3 hidden mines on the enemy side: 25 damage each.';

  @override
  String get chipStimulantUpDesc => '+4 Energy this turn. One use.';

  @override
  String get chipSpecialAmmoUpDesc =>
      'Your Projectile cards deal +5 damage until the fight ends. One use.';

  @override
  String get chipCombatScanUpDesc =>
      'Marks every enemy for 5 s: each hit deals +5.';

  @override
  String get chipMedicDroneUpDesc =>
      '20 HP drone that heals 2 HP per second for 12 s.';

  @override
  String get chipDomeGeneratorUpDesc => 'Blocks the next 4 hits. Up to 10 s.';

  @override
  String get chipRepairKitUpDesc =>
      'Restores 10 HP and removes negative statuses. One use.';

  @override
  String get chipNanobotsUpDesc =>
      'Regenerates 1 HP per second for 20 s. One use.';

  @override
  String get chipStackingRoundUpDesc =>
      'Fires a projectile. +8 damage on every copy of this card.';

  @override
  String get chipAmmoKitUpDesc =>
      'Puts 3 Quick Shots in hand this fight. One use.';

  @override
  String get chipEmergencySyringeUpDesc =>
      'Heals 35 HP if you are under 30% HP; otherwise, heals 8. One use.';

  @override
  String get chipChargePadUpDesc =>
      'Your panel fills the gauge 50% faster while you stand on it, for 15 s.';

  @override
  String get chipPatternReadingUpDesc => 'For 8 s, you take half damage.';

  @override
  String get chipHologramUpDesc =>
      '40 HP decoy on your panel for 8 s: Lures enemies.';

  @override
  String get chipAssistedAimUpDesc =>
      'Your next 2 shots hit the lowest-HP target, in any row.';

  @override
  String get chipAdrenalineUpDesc =>
      'Your next 3 attacks deal +8 damage. One use.';

  @override
  String get eventLeave => 'Leave';

  @override
  String get eventChooseRelic => 'Choose a relic';

  @override
  String get eventChooseCard => 'Choose a card';

  @override
  String get eventChooseSecondCard => 'Choose the second card';

  @override
  String get eventChooseUpgrade => 'Choose a card to upgrade';

  @override
  String eventNoticeFound(String name) {
    return 'You found: $name';
  }

  @override
  String eventNoticeTake(String name) {
    return 'You take: $name';
  }

  @override
  String eventNoticeReceive(String name) {
    return 'You receive: $name';
  }

  @override
  String eventNoticeAltarGrants(String name) {
    return 'The altar grants you: $name';
  }

  @override
  String eventNoticeBecame(String from, String to) {
    return '$from became $to';
  }

  @override
  String eventAnd(String first, String second) {
    return '$first and $second';
  }

  @override
  String eventLoseHp(int hp) {
    return '-$hp HP';
  }

  @override
  String eventLoseMaxHp(int hp) {
    return '-$hp Max HP';
  }

  @override
  String eventGainMaxHp(int hp) {
    return '+$hp Max HP';
  }

  @override
  String eventHealHp(int hp) {
    return 'Heal $hp HP';
  }

  @override
  String eventGainCredits(int amount) {
    return '+$amount Credits';
  }

  @override
  String eventCredits(int amount) {
    return '$amount Credits';
  }

  @override
  String eventRelicOrCredits(String relic, int credits) {
    return '$relic (or +$credits Credits)';
  }

  @override
  String eventGetCard(String card) {
    return 'Gain the $card card';
  }

  @override
  String eventGetOneCard(String card) {
    return 'Gain 1 $card';
  }

  @override
  String get eventRemoveCard => 'Remove 1 card';

  @override
  String get eventRemoveUpTo2 => 'Remove up to 2 cards';

  @override
  String get eventUpgradeCard => 'Upgrade 1 card';

  @override
  String get eventRelicOf2 => '1 of 2 relics';

  @override
  String get eventRareRelic => '1 Rare relic';

  @override
  String get eventRareCardOf3 => '1 of 3 Rare cards';

  @override
  String get eventStunNextFight => 'Next fight, enemies start stunned for 2 s';

  @override
  String get eventOptHack => 'Hack';

  @override
  String get eventArmoryTitle => 'Unguarded Armory';

  @override
  String get eventArmoryBody =>
      'The gang\'s weapons depot, its guard dozing off.';

  @override
  String get eventArmoryOptLoot => 'Loot the armory';

  @override
  String get eventArmoryOptLootCost => '-10 HP (the alarm goes off)';

  @override
  String get eventArmoryOptLootReward => '1 of 3 attack cards';

  @override
  String get eventArmoryChooseWeapon => 'Choose a weapon';

  @override
  String get eventArmoryOptDismantle => 'Dismantle a weapon';

  @override
  String get eventArmoryOptSneak => 'Sneak away';

  @override
  String get eventInformantTitle => 'Informant\'s Cell';

  @override
  String get eventInformantBody =>
      'A prisoner waves from his cell: he claims to know the base\'s secrets.';

  @override
  String get eventInformantOptFree => 'Free the informant';

  @override
  String get eventInformantOptFreeCost => 'Fight the guards, no card reward';

  @override
  String get eventInformantOptInterrogate => 'Interrogate';

  @override
  String get eventInformantOptIgnore => 'Ignore';

  @override
  String get eventTerminalTitle => 'Security Terminal';

  @override
  String get eventTerminalBody =>
      'A security terminal, logged in, nobody around.';

  @override
  String get eventTerminalOptHackCost => '50%: the alarm calls an elite';

  @override
  String get eventTerminalOptHackReward => '50%: +75 Credits';

  @override
  String get eventTerminalHacked => 'Access granted: +75 Credits';

  @override
  String get eventTerminalOptCopy => 'Copy the files';

  @override
  String get eventTerminalOptCopyCost => '-1 base Energy';

  @override
  String get eventTerminalOptCopyReward => '1 combat relic';

  @override
  String get eventTerminalOptShutDown => 'Shut it down';

  @override
  String get eventVaultTitle => 'The Gang\'s Vault';

  @override
  String get eventVaultBody => 'Where the gang keeps its dirty money.';

  @override
  String get eventVaultOptForce => 'Break it open';

  @override
  String get eventVaultOptBlow => 'Use an explosive';

  @override
  String get eventVaultOptBlowCost => 'Spend 1 Missile or Mine from the deck';

  @override
  String get eventVaultOptLeave => 'Leave the vault';

  @override
  String get eventRangeTitle => 'Shooting Range';

  @override
  String get eventRangeBody =>
      'Where the thugs practice their aim. It\'s empty now.';

  @override
  String get eventRangeOptPractice => 'Practice your aim';

  @override
  String get eventRangeOptPracticeReward => 'Upgrade 1 attack card';

  @override
  String get eventRangeOptHard => 'Intense training';

  @override
  String get eventRangeOptHardReward => 'Upgrade 2 attack cards';

  @override
  String get eventRangeOptWatch => 'Just watch';

  @override
  String get eventAgentTitle => 'Undercover Agent';

  @override
  String get eventAgentBody =>
      'A fellow cop, disguised as a thug, pulls you aside.';

  @override
  String get eventAgentOptGear => 'Take his gear';

  @override
  String get eventAgentOptCover => 'Ask for cover';

  @override
  String get eventAgentOptCoverReward => 'Heal 30% HP and upgrade 1 card';

  @override
  String get eventAgentOptSendAway => 'Send him away';

  @override
  String get eventAgentOptSendAwayReward => '1 random Rare card';

  @override
  String get eventClinicTitle => 'Secret Infirmary';

  @override
  String get eventClinicBody =>
      'The gang\'s infirmary, a med chamber still running.';

  @override
  String get eventClinicOptChamber => 'Use the med chamber';

  @override
  String eventClinicOptChamberCost(String card) {
    return 'Gain the $card card (side effect)';
  }

  @override
  String get eventClinicOptSupplies => 'Steal supplies';

  @override
  String eventClinicOptSuppliesReward(String card) {
    return '2 $card';
  }

  @override
  String get eventClinicOptImplant => 'Get an implant';

  @override
  String get eventClinicOptImplantReward => '+1 base Energy';

  @override
  String get eventHangarTitle => 'Smuggler\'s Hangar';

  @override
  String get eventHangarBody => 'Contraband crates stacked by a cargo ship.';

  @override
  String get eventHangarOptBox => 'Open a mystery crate';

  @override
  String eventHangarOptBoxReward(String card) {
    return '50%: 1 relic; 50%: the $card card';
  }

  @override
  String eventHangarBoxJunk(String card) {
    return 'Only junk inside: you get $card';
  }

  @override
  String eventHangarBoxRelic(String name) {
    return 'Inside the crate: $name';
  }

  @override
  String get eventHangarOptTrade => 'Trade goods';

  @override
  String get eventHangarOptTradeCost => '1 Common or Uncommon card';

  @override
  String get eventHangarOptTradeReward => '1 random card of higher rarity';

  @override
  String get eventShredderTitle => 'Evidence Shredder';

  @override
  String get eventShredderBody =>
      'Here the gang shreds anything that could incriminate it.';

  @override
  String get eventShredderOptShred => 'Destroy files';

  @override
  String eventShredderOptShredCost(int hp) {
    return '-$hp HP per card';
  }

  @override
  String eventShredderMore(int hp) {
    return 'Destroy 1 more card? (-$hp HP)';
  }

  @override
  String get eventShredderOptRecover => 'Recover a document';

  @override
  String get eventShredderOptRecoverReward => '1 random 2-cost card';

  @override
  String eventShredderRecovered(String name) {
    return 'You recovered: $name';
  }

  @override
  String get eventMessHallTitle => 'Thugs\' Mess Hall';

  @override
  String get eventMessHallBody =>
      'The thugs eat, distracted, backs to the door.';

  @override
  String get eventMessHallOptSabotage => 'Spike the food';

  @override
  String get eventMessHallOptAmbush => 'Surprise attack';

  @override
  String get eventMessHallOptAmbushCost => 'Fight an elite, no card reward';

  @override
  String get eventMessHallOptAmbushReward => '1 of 2 relics + 50 Credits';

  @override
  String get eventMuralTitle => 'Ancestors\' Mural';

  @override
  String get eventMuralBody =>
      'A whole wall carved with the ancient civilization\'s history.';

  @override
  String get eventMuralOptDecipher => 'Decipher';

  @override
  String get eventMuralOptDecipherReward => '1 of 3 Energy cards';

  @override
  String get eventMuralChooseEnergy => 'Choose an Energy card';

  @override
  String get eventMuralOptCopy => 'Copy the symbols';

  @override
  String eventMuralKnown(int credits) {
    return 'You already know the symbols: +$credits Credits';
  }

  @override
  String get eventAltarTitle => 'Offering Altar';

  @override
  String get eventAltarBody =>
      'A pedestal with a handprint. The inscription demands tribute.';

  @override
  String get eventAltarOptBlood => 'Offer blood';

  @override
  String get eventAltarOptCard => 'Offer a card';

  @override
  String get eventAltarOptCardReward => 'Upgrade another card';

  @override
  String get eventFountainTitle => 'Glowing Fountain';

  @override
  String get eventFountainBody =>
      'A glowing liquid the natives drink in their rituals.';

  @override
  String get eventFountainOptDrink => 'Drink';

  @override
  String eventFountainOptDrinkCost(String card) {
    return 'Gain the $card card (hallucination)';
  }

  @override
  String get eventFountainOptDrinkReward => 'Heal all HP';

  @override
  String get eventFountainOptFlask => 'Fill a flask';

  @override
  String get eventFountainOptFlaskReward => '1 Rare Consumable card';

  @override
  String get eventNestTitle => 'Scarab Nest';

  @override
  String get eventNestBody =>
      'Ancient machines hum in a chamber full of metal cocoons.';

  @override
  String get eventNestOptDisarm => 'Disable the nest';

  @override
  String get eventNestOptDisarmCost => 'Fight 3 Scarabs, no card reward';

  @override
  String eventNestWon(int credits) {
    return 'Valuable parts in the nest: +$credits Credits';
  }

  @override
  String get eventNestOptGrab => 'Rip out a part';

  @override
  String eventNestSpareCoil(int credits) {
    return 'A spare coil: +$credits Credits';
  }

  @override
  String eventNestRipped(String name) {
    return 'You ripped out: $name';
  }

  @override
  String get eventPrisonerTitle => 'Tribal Prisoner';

  @override
  String get eventPrisonerBody =>
      'A native from another tribe, trapped in an energy cage, begs for help.';

  @override
  String get eventPrisonerOptFree => 'Free him';

  @override
  String eventPrisonerOptFreeCost(int hp) {
    return '-$hp HP (the cage shocks)';
  }

  @override
  String get eventPrisonerOptTrade => 'Trade intel';

  @override
  String get eventPrisonerOptLeave => 'Leave him';

  @override
  String get eventStasisTitle => 'Stasis Chamber';

  @override
  String get eventStasisBody =>
      'An ancient pod, still powered, holds intact gear.';

  @override
  String get eventStasisOptForce => 'Force it open';

  @override
  String get eventStasisOptForceCost => 'Fight 2 Sentinels, no card reward';

  @override
  String eventStasisOptHackCost(int hp) {
    return '50%: -$hp HP';
  }

  @override
  String get eventStasisOptHackReward => '50%: 1 relic';

  @override
  String eventStasisShock(int hp) {
    return 'The pod shocks you: -$hp HP';
  }

  @override
  String eventStasisOpen(String name) {
    return 'The pod opens: $name';
  }

  @override
  String get eventFeastTitle => 'Harvest Feast';

  @override
  String get eventFeastBody =>
      'The tribe dances around a bonfire, lost in the ritual.';

  @override
  String get eventFeastOptLoot => 'Loot';

  @override
  String eventFeastOptLootReward(int credits) {
    return '+$credits Credits and 1 of 3 Common cards';
  }

  @override
  String get eventFeastOptDance => 'Join the dance';

  @override
  String eventFeastOptDanceReward(int energy) {
    return 'Heal 30% HP; +$energy Energy next fight';
  }

  @override
  String get eventFeastOptSabotage => 'Sabotage';

  @override
  String get eventForgeTitle => 'Ancient Forge';

  @override
  String get eventForgeBody => 'A plasma anvil, still working after millennia.';

  @override
  String get eventForgeOptForge => 'Forge';

  @override
  String get eventForgeOptForgeReward => 'Upgrade 2 cards';

  @override
  String get eventForgeOptSmelt => 'Smelt';

  @override
  String get eventForgeOptSmeltCost => 'Remove up to 2 Projectile cards';

  @override
  String get eventForgeOptSmeltReward => '1 Uncommon Melee card';

  @override
  String get eventForgeChooseSecond => 'Choose the second Projectile';

  @override
  String get eventForgeChooseWeapon => 'Choose a forged weapon';

  @override
  String get eventOracleTitle => 'Totem Oracle';

  @override
  String get eventOracleBody =>
      'A totem speaks in a metallic voice. The natives think it’s a god.';

  @override
  String get eventOracleOptAsk => 'Ask about the future';

  @override
  String get eventOracleOptAskReward => '1 of 3 cards';

  @override
  String get eventOracleOptDestroy => 'Destroy the totem';

  @override
  String get eventOracleOptDestroyCost => 'Fight the guardians, no card reward';

  @override
  String get eventOracleOptKneel => 'Kneel';

  @override
  String get eventBridgeTitle => 'Broken Bridge';

  @override
  String get eventBridgeBody =>
      'A catwalk over the abyss, its panels loose and shaky.';

  @override
  String get eventBridgeOptJump => 'Jump';

  @override
  String eventBridgeOptJumpCost(int hp) {
    return '30%: fall and lose $hp HP';
  }

  @override
  String eventBridgeOptJumpReward(int credits) {
    return '70%: +$credits Credits and 1 card';
  }

  @override
  String eventBridgeFell(int hp) {
    return 'You slip and fall: -$hp HP';
  }

  @override
  String eventBridgeCrossed(int credits, String card) {
    return 'On the other side: +$credits Credits and $card';
  }

  @override
  String get eventBridgeOptBuild => 'Build with cards';

  @override
  String get eventBridgeMore => 'Use 1 more card?';

  @override
  String get eventArchiveTitle => 'Archive of the Last Days';

  @override
  String get eventArchiveBody =>
      'Holo screens play the civilization\'s last broadcast: screams, and a shape no camera can focus on.';

  @override
  String get eventArchiveOptWatch => 'Watch to the end';

  @override
  String get eventArchiveOptCopy => 'Copy the data';

  @override
  String get eventArchiveOptOff => 'Switch it off';

  @override
  String get eventFledTitle => 'Those Who Fled';

  @override
  String get eventFledBody =>
      'Hundreds of natives frozen mid-run, all staring at the same spot behind you.';

  @override
  String get eventFledOptSearch => 'Search the bodies';

  @override
  String get eventFledOptSearchCost => '50%: fight the Echoes, no card reward';

  @override
  String get eventFledOptSearchReward => '1 relic';

  @override
  String eventFledOnBodies(String name) {
    return 'On the bodies: $name';
  }

  @override
  String get eventFledOptFollow => 'Follow their gaze';

  @override
  String get eventSleeperTitle => 'Chamber of Eternal Sleep';

  @override
  String get eventSleeperBody =>
      'Something sleeps, bound by chains the size of buildings. The chains are cracked.';

  @override
  String get eventSleeperOptChains => 'Reinforce the chains';

  @override
  String get eventSleeperOptChainsCost => 'Remove 2 cards';

  @override
  String eventSleeperOptChainsReward(int percent) {
    return 'The act\'s boss starts with -$percent% HP';
  }

  @override
  String get eventSleeperChooseSecond => 'Choose the second card to remove';

  @override
  String get eventSleeperOptLink => 'Steal a link';

  @override
  String eventSleeperSpareLink(int credits) {
    return 'A spare link: +$credits Credits';
  }

  @override
  String get eventSleeperOptTiptoe => 'Tiptoe out';

  @override
  String get eventWhisperTitle => 'Whisper in the Dark';

  @override
  String get eventWhisperBody =>
      'A mouthless voice promises power. It knows your name and badge number.';

  @override
  String get eventWhisperOptPact => 'Accept the pact';

  @override
  String get eventWhisperOptPactCost => 'Gain 2 Whispers';

  @override
  String get eventWhisperOptPactReward => 'Upgrade all cards of one family';

  @override
  String get eventWhisperChooseFamily => 'Choose a family';

  @override
  String eventWhisperFamilyDescription(String family) {
    return 'Upgrade all $family cards';
  }

  @override
  String get eventWhisperOptAnswer => 'Answer: you\'re under arrest';

  @override
  String get eventWhisperOptAnswerCost =>
      'Fight an elite, without the usual reward';

  @override
  String get eventWhisperOptEars => 'Cover your ears';

  @override
  String get eventLibraryTitle => 'Living Library';

  @override
  String get eventLibraryBody =>
      'Books of flesh and metal that rewrite themselves as you read.';

  @override
  String get eventLibraryOptRead => 'Read a book';

  @override
  String get eventLibraryOptReadReward =>
      'A card becomes another of its rarity, upgraded';

  @override
  String get eventLibraryOptBurn => 'Burn the library';

  @override
  String eventLibraryOptBurnReward(String bug, String whisper) {
    return 'Remove all $bug and $whisper cards';
  }

  @override
  String get eventMirrorTitle => 'Wrong Mirror';

  @override
  String get eventMirrorBody =>
      'Your reflection moves half a second late. Then half a second early.';

  @override
  String get eventMirrorOptTouch => 'Touch the mirror';

  @override
  String get eventMirrorOptTouchReward => 'Duplicate 1 card';

  @override
  String eventMirrorTwo(String name) {
    return 'Now you have two: $name';
  }

  @override
  String get eventMirrorOptBreak => 'Break the mirror';

  @override
  String get eventMirrorOptBreakCost =>
      'Fight your Reflection, without the usual reward';

  @override
  String get eventMirrorOptBreakReward => '2 Uncommon cards';

  @override
  String eventMirrorWon(String cards) {
    return 'From the mirror: $cards';
  }

  @override
  String get eventMirrorOptTurn => 'Turn your back';

  @override
  String get eventSurvivorTitle => 'Last Survivor';

  @override
  String get eventSurvivorBody =>
      'An ancient native, half fused into the wall, still alive and lucid.';

  @override
  String get eventSurvivorOptStory => 'Hear the story';

  @override
  String eventSurvivorOptStoryReward(int battles) {
    return 'Heal 50% HP; +1 Energy for the next $battles fights';
  }

  @override
  String get eventSurvivorOptMercy => 'Grant a merciful end';

  @override
  String get eventNamelessTitle => 'Altar of the Nameless';

  @override
  String get eventNamelessBody =>
      'An altar with no inscription at all. Every other room points here.';

  @override
  String get eventNamelessOptMaxHp => 'Offer Max HP';

  @override
  String get eventNamelessOptMaxHpReward => '1 of 3 boss relics';

  @override
  String get eventNamelessOptBadge => 'Offer your badge';

  @override
  String get eventNamelessOptBadgeCost => 'Lose all Credits';

  @override
  String get eventNamelessOptBadgeReward => '2 Rare relics';

  @override
  String get eventNamelessOptDesecrate => 'Desecrate';

  @override
  String get eventNamelessOptDesecrateCost =>
      'Fight the Acolytes, no card reward';

  @override
  String get eventRiftTitle => 'Rift in Reality';

  @override
  String get eventRiftBody =>
      'A crack in the air. Beyond it, this same room, and another you, already dead.';

  @override
  String get eventRiftOptGear => 'Take her gear';

  @override
  String get eventRiftOptGearReward => '1 random card and relic';

  @override
  String get eventRiftOptClose => 'Close the rift';

  @override
  String get eventTransmissionTitle => 'Message to Base';

  @override
  String get eventTransmissionBody =>
      'A comms terminal still works. You could call for backup, or warn the galaxy.';

  @override
  String get eventTransmissionOptSupplies => 'Request supplies';

  @override
  String eventTransmissionOptSuppliesReward(int credits) {
    return '+$credits Credits; 1 free item at the next shop';
  }

  @override
  String get eventTransmissionOptAlert => 'Send the alert';

  @override
  String get eventTransmissionOptAlertReward =>
      'Start the act\'s boss fight with Energy Shield';

  @override
  String get eventTransmissionOptNoRisk => 'Don\'t risk it';

  @override
  String get manualPrev => '< Prev';

  @override
  String get manualNext => 'Next >';

  @override
  String get manualIndex => 'Index';

  @override
  String get manualBossTag => 'Boss';

  @override
  String manualEnemyStats(int hp, String kind) {
    return 'HP $hp · $kind';
  }

  @override
  String get manualMissionTitle => 'The mission';

  @override
  String get manualMissionIntro =>
      'You are a *space cop*. No partner and no backup, answering a call on a remote planet...';

  @override
  String get manualMissionActs =>
      'Each run has *3 Acts*. In each one you climb a map up to the boss at the top.';

  @override
  String get manualMissionDeck =>
      'You fight with a *deck of cards* that grows with every win.';

  @override
  String get manualControlsTitle => 'Controls';

  @override
  String get manualControlsSwipe =>
      '*Swipe* anywhere: the cop moves one panel.';

  @override
  String get manualControlsDrag =>
      '*Keep dragging* without lifting to move further.';

  @override
  String get manualControlsTap =>
      '*Tap a card* to use it. *Hold* it to read it: the fight pauses.';

  @override
  String get manualControlsTwoFingers =>
      'You can hold a card with one finger and swipe with another.';

  @override
  String get manualControlsKeyboard =>
      'Keyboard and mouse: *arrows* or *WASD* move. *Hover* a card to read it; *click and release* on it to play.';

  @override
  String get manualControlsIcons =>
      'The icons at the top show the *deck* and *pause*. Tap anywhere to close.';

  @override
  String get manualControlsFreeze =>
      'Each new hand *freezes* the battle until you act: plan ahead.';

  @override
  String get manualBattleTitle => 'The battle';

  @override
  String get manualBattleGrid =>
      'A *6×3* grid: 2 columns are yours (red), 2 neutral (gray), 2 the enemies\' (blue). You walk on yours and the neutral ones.';

  @override
  String get manualBattleFacing =>
      'The cop always shoots and strikes to the right.';

  @override
  String get manualBattleWarning =>
      'Red panels and the *warning sign* flashing over the enemy warn where and when the attack will land.';

  @override
  String get manualBattleTurn =>
      'Every *10 s* the turn gauge fills: the hand goes to the discard pile and you draw *5 cards*.';

  @override
  String get manualBattleEnergy =>
      'Each hand brings *3 Energy*. A card costs the blue number; the red one is damage. Leftover Energy *doesn\'t carry over*.';

  @override
  String get manualBattleSingleUse =>
      '*Single-use* cards leave the deck until the fight ends.';

  @override
  String get manualChainsTitle => 'Chains';

  @override
  String get manualChainsRule =>
      'Cards of the *same family* up to *2 s* apart form a chain: the 2nd deals *×1.25*, the 3rd *×1.5* and a status.';

  @override
  String manualChainsStatus(String family, String status) {
    return '$family: the 3rd leaves the target *$status*.';
  }

  @override
  String get manualChainsNeutral =>
      'Equipment, Consumable and Tactical don\'t break the chain.';

  @override
  String get manualStatusNameMarked => 'Marked';

  @override
  String get manualStatusNameBurning => 'Burning';

  @override
  String get manualStatusNameStunned => 'Stunned';

  @override
  String get manualStatusNameRooted => 'Rooted';

  @override
  String get manualFoesTitle => 'Enemies and status';

  @override
  String get manualFoesMachine => '*Machine*: Projectile -50%; Energy +100%.';

  @override
  String get manualFoesOrganic => '*Organic*: Projectile +50%; Energy -50%.';

  @override
  String get manualFoesEthereal =>
      '*Ethereal*: while phased, Projectile and Melee pass through it and Explosive deals -50%. It turns solid while attacking, while Rooted and for 2 s after taking an Explosive.';

  @override
  String get manualFoesShields =>
      'Front shields only stop *straight shots* head-on: Melee and Explosive get through. EMP Pulse knocks them down.';

  @override
  String get manualStatusBurning => '*Burning*: 3 damage per second.';

  @override
  String get manualStatusWet => '*Wet*: half speed. Some shock cards stun it.';

  @override
  String get manualStatusStunned => '*Stunned*: can\'t move or attack.';

  @override
  String get manualStatusRooted => '*Rooted*: can\'t move, but attacks.';

  @override
  String get manualStatusMarked => '*Marked*: +5 damage on each hit.';

  @override
  String get manualStatusRegen => '*Regenerating*: heals 1 HP per second.';

  @override
  String get manualTerrainTitle => 'Terrain';

  @override
  String get manualTerrainCracked => '*Cracked*: leaving it opens a Hole.';

  @override
  String get manualTerrainHole => '*Hole*: no one can stand. Shots pass.';

  @override
  String get manualTerrainIce => '*Ice*: whoever steps on it slides.';

  @override
  String get manualTerrainGrass => '*Grass*: heals 1 HP per second.';

  @override
  String get manualTerrainLava => '*Lava*: 5 damage per second.';

  @override
  String get manualTerrainNormal => 'Panels go back to normal over time.';

  @override
  String get manualTerrainBump =>
      'Hitting someone or the edge: *10* damage and 0.5 s stunned.';

  @override
  String get manualTerrainRock => 'Hitting a rock: *30* damage.';

  @override
  String get manualTerrainPit =>
      'Pushed into a hole: *20* damage and 1 s stunned.';

  @override
  String get manualTerrainBarricade =>
      'The *Barricade* blocks enemy shots, but anyone can walk through it.';

  @override
  String get manualMapTitle => 'The map';

  @override
  String get manualMapBattle => '*Battle*: 20 Credits and a card.';

  @override
  String get manualMapElite => '*Elite*: 40 Credits, a card and a relic.';

  @override
  String get manualMapEvent => '*Event*: choices. May have a fight.';

  @override
  String get manualMapRest => '*Campfire*: rest or upgrade.';

  @override
  String get manualMapShop => '*Shop*: buy or remove cards.';

  @override
  String get manualMapBoss =>
      '*Boss*: 40 Credits, a rare card and 1 of 3 relics.';

  @override
  String get manualMapFloors =>
      '16 floors. The first is always a battle; the last, a campfire before the boss. Drag the map to see it all.';

  @override
  String get manualMapRewards =>
      'After each win, pick *1 of 3 cards* (or none). Elites give better cards; the boss, only rares.';

  @override
  String get manualMapBossHeal =>
      'When a new act starts, you recover *75%* of your missing HP.';

  @override
  String get manualRestShopTitle => 'Campfire and shop';

  @override
  String get manualRestShopRest =>
      'Campfire: *rest* (30% of max HP) or *upgrade* a card to its \"+\" version.';

  @override
  String get manualRestShopShop =>
      'Shop: cards for *40/65/100 C*, relics for *110/150/200 C* (common/uncommon/rare). Removing a card: *75 C*, *+25 C* per removal made this run.';

  @override
  String get manualEventsTitle => 'Events';

  @override
  String get manualCardsTitle => 'Cards';

  @override
  String get manualRelicsTitle => 'Relics';

  @override
  String get manualEnemiesTitle => 'Enemies';

  @override
  String manualFoesCommon(int mission) {
    return 'Act $mission · Commons';
  }

  @override
  String manualFoesElites(int mission) {
    return 'Act $mission · Elites';
  }

  @override
  String manualFoesBosses(int mission) {
    return 'Act $mission · Bosses';
  }

  @override
  String manualFoesElitesAndBoss(int mission) {
    return 'Act $mission · Elites and boss';
  }

  @override
  String get manualFoeGruntGun => 'Lines up with you and shoots (10).';

  @override
  String get manualFoeGruntDuck => 'In the back, bursts of 3 shots of 5.';

  @override
  String get manualFoeGruntMelee =>
      'Advances, slashes and returns. Cracks panels.';

  @override
  String get manualFoeGruntGrenade =>
      'Grenade on your panel, which turns to Lava.';

  @override
  String get manualFoeGruntArtillery => 'Missiles on your panel. Long warning.';

  @override
  String get manualFoeSentry =>
      'Rises from the ground, shoots the row and sinks.';

  @override
  String get manualFoeRooster =>
      'In the back. Charges (15) if you stay in its row.';

  @override
  String get manualFoeBrute => 'Front shield. Charges down your row.';

  @override
  String get manualFoeDigger => 'Digs, pops up and pierces your panel.';

  @override
  String get manualFoePrism => 'In pairs. Blocks off-row shots.';

  @override
  String get manualFoeLavaGuard =>
      'Spreads Lava and sweeps your row with fire.';

  @override
  String get manualFoeTwoHead =>
      'In your row: burst of 3. Off it: 2 Lava grenades.';

  @override
  String get manualFoeTank => '2 panels. Bursts, mortars and charges.';

  @override
  String get manualFoeColonel =>
      'With 2 Bodyguards. Burst, sniper shot and molotov.';

  @override
  String get manualFoeArgos =>
      'The base AI. With its core open, Energy deals triple.';

  @override
  String get manualFoeEtWarrior => 'Range-2 strike. Flees after.';

  @override
  String get manualFoeEtGunner => 'Shoots (10) and flees.';

  @override
  String get manualFoeEtTrap => 'Buried: only Explosive hits it.';

  @override
  String get manualFoeEtShaman => 'Leaves Spheres that fire mortars.';

  @override
  String get manualFoeEtShieldBearer => 'Guards an ally with its shield.';

  @override
  String get manualFoeEtHealer => 'Heals the most hurt ally. Stun it.';

  @override
  String get manualFoeSentinel => 'Sweeps your rows with a laser.';

  @override
  String get manualFoeScarab =>
      'In threes. Next to you, flashes and blasts in a cross.';

  @override
  String get manualFoeLeaper => 'Leaps onto your panel (20). Get off it.';

  @override
  String get manualFoeLaserDrone =>
      'Locks onto your panel and fires a laser (15). Get off it.';

  @override
  String get manualFoeEtRider => '2 panels. Only charges down your row.';

  @override
  String get manualFoeRuinGolem => 'Cracks your column. Hit the fist.';

  @override
  String get manualFoeEtChampion =>
      'Alternates a 2-panel cut and a column cut.';

  @override
  String get manualFoePriestess => 'Teleports and makes frail copies.';

  @override
  String get manualFoePortal => 'Spawns warriors every few seconds.';

  @override
  String get manualFoeTribeKing => 'Invulnerable while Totems stand.';

  @override
  String get manualFoeHighPriest =>
      'Runes on your side: step on them to erase.';

  @override
  String get manualFoeSerpent =>
      'Dives and surfaces under you. Break the segments.';

  @override
  String get manualFoeShadowGun => 'Lines up with you and shoots (10).';

  @override
  String get manualFoeShadowFly => 'Teleports and throws a ball.';

  @override
  String get manualFoeShadowJumper => 'Solid only mid-jump.';

  @override
  String get manualFoeShadowNest => 'Hatches Shadow Ticks that explode.';

  @override
  String get manualFoePredator => 'Vanishes and slashes your whole column.';

  @override
  String get manualFoeStalker => 'Charges down your row, cracking the floor.';

  @override
  String get manualFoeVoidEye =>
      'When it splits, drops Hemispheres and turns invulnerable.';

  @override
  String get manualTipsTitle => 'Tips';

  @override
  String get manualTipsDodge => '*Leave the row* when the sign flashes.';

  @override
  String get manualTipsEnergy =>
      '*Spend your Energy*: it doesn\'t carry to the next hand.';

  @override
  String get manualTipsKinds =>
      'Energy against Machines, Projectile against Organics.';

  @override
  String get manualTipsChains =>
      '*Build chains*: 3 of the same family leave a status.';

  @override
  String get manualTipsLeanDeck =>
      'A lean deck hits hard: remove weak cards at the shop.';

  @override
  String get manualCareerTitle => 'Career';

  @override
  String get manualCareerXp =>
      'Every run gives *XP*, won or lost: floors, battles, elites, bosses and victory.';

  @override
  String get manualCareerRanks =>
      'XP adds up across runs. Each *rank*, from Recruit to Commander, unlocks new cards and relics.';

  @override
  String get manualCareerDecks =>
      'A locked deck shows a *mission*: complete it to unlock the deck.';

  @override
  String get manualCareerThreat =>
      'Once the main mission is done, pick the run\'s *Threat* level: harder, more XP.';

  @override
  String get gameJackInBattle => 'BATTLE';

  @override
  String get gameJackInElite => 'ELITE BATTLE';

  @override
  String fxEnergy(int amount) {
    return '+$amount En.';
  }

  @override
  String fxEnergyMax(int amount) {
    return '+$amount En. Max';
  }

  @override
  String fxDamage(int amount) {
    return '+$amount Dmg';
  }

  @override
  String fxGauge(int percent) {
    return '+$percent% Gauge';
  }

  @override
  String fxProjectile(int amount) {
    return '+$amount Proj.';
  }

  @override
  String get fxCarry => 'Keep En.';

  @override
  String fxCarried(int amount) {
    return '+$amount En. kept';
  }

  @override
  String fxDiscount(int amount) {
    return '-$amount cost';
  }

  @override
  String fxWildcard(String family) {
    return '= $family';
  }

  @override
  String get fxExecute => 'EXECUTE!';

  @override
  String get fxFarShot => 'Bullseye!';

  @override
  String get fxShock => 'Shock!';

  @override
  String get fxAnchored => 'Anchored';

  @override
  String get fxParried => 'Parried!';

  @override
  String get fxCleansed => 'Clean!';

  @override
  String get fxError => 'FAIL';

  @override
  String get relicExtraBatteryName => 'Extra Battery';

  @override
  String get relicExtraBatteryDesc => '+1 base Energy.';

  @override
  String get relicSortedFolderName => 'Sorted Folder';

  @override
  String get relicSortedFolderDesc =>
      'On refill, see the next 2 cards; send 1 to the bottom of the deck.';

  @override
  String get relicMemberCardName => 'Member Card';

  @override
  String get relicMemberCardDesc => 'Shop 25% cheaper; card removal is free.';

  @override
  String get relicFrontLineName => 'Front Line';

  @override
  String get relicFrontLineDesc =>
      'Cards used from your side\'s front column deal +20% damage.';

  @override
  String get relicCollisionCoreName => 'Collision Core';

  @override
  String get relicCollisionCoreDesc =>
      'Collisions you cause: +20 damage and +1 s stun.';

  @override
  String get relicChainTriggerName => 'Chain Trigger';

  @override
  String get relicChainTriggerDesc =>
      'Chain of 3 done: the next refill is 50% faster.';

  @override
  String get relicIceBootsName => 'Ice Boots';

  @override
  String get relicIceBootsDesc => 'You don\'t slide on Ice or open Holes.';

  @override
  String get relicPiercingAmmoName => 'Piercing Ammo';

  @override
  String get relicPiercingAmmoDesc => 'Projectile cards deal +3 damage.';

  @override
  String get relicExtendedMagName => 'Extended Mag';

  @override
  String get relicExtendedMagDesc =>
      'The 1st Projectile card each turn refunds its Energy.';

  @override
  String get relicDoubleChargeName => 'Double Charge';

  @override
  String get relicDoubleChargeDesc => 'Explosive cards deal +5 damage.';

  @override
  String get relicShortFuseName => 'Short Fuse';

  @override
  String get relicShortFuseDesc => 'Explosives crack the panel they hit.';

  @override
  String get relicSuperconductorName => 'Superconductor Coil';

  @override
  String get relicSuperconductorDesc =>
      'Energy on a Wet target stuns for 1 second.';

  @override
  String get relicCapacitorName => 'Capacitor';

  @override
  String get relicCapacitorDesc =>
      'On refill, up to 2 leftover Energy carries to the next turn.';

  @override
  String get relicServoArmName => 'Servo Arm';

  @override
  String get relicServoArmDesc => 'Melee cards push the target.';

  @override
  String get relicMonoBladeName => 'Monomolecular Blade';

  @override
  String get relicMonoBladeDesc =>
      'Melee cards deal +50% damage to stunned targets.';

  @override
  String get relicEngineeringKitName => 'Engineering Kit';

  @override
  String get relicEngineeringKitDesc => 'Your gear lasts 50% longer.';

  @override
  String get relicArmorPlateName => 'Armor Plate';

  @override
  String get relicArmorPlateDesc => 'Start each fight with a Barricade ahead.';

  @override
  String get relicArmorName => 'Armor';

  @override
  String get relicArmorDesc => 'Negates the first damage you take each fight.';

  @override
  String get relicTacticalPackName => 'Tactical Pack';

  @override
  String get relicTacticalPackDesc =>
      'The 1st single-use card each fight is discarded instead of exhausted.';

  @override
  String get relicSymbioteName => 'Symbiote';

  @override
  String get relicSymbioteDesc => 'Each Consumable card used heals 5.';

  @override
  String get relicPhaseTunerName => 'Phase Tuner';

  @override
  String get relicPhaseTunerDesc =>
      'Projectiles hit phased Ethereal enemies for 50% damage.';

  @override
  String get relicDecoderName => 'Decoder';

  @override
  String get relicDecoderDesc => '+25% damage against Machines.';

  @override
  String get relicLuckyChipName => 'Lucky Chip';

  @override
  String get relicLuckyChipDesc => 'Rare cards show up twice as often.';

  @override
  String get relicFieldRationName => 'Field Ration';

  @override
  String get relicFieldRationDesc => '+5 max HP.';

  @override
  String get relicKevlarVestName => 'Kevlar Vest';

  @override
  String get relicKevlarVestDesc => '+8 max HP.';

  @override
  String get relicBionicHeartName => 'Bionic Heart';

  @override
  String get relicBionicHeartDesc => '+12 max HP.';

  @override
  String get relicSyntheticMarrowName => 'Synthetic Marrow';

  @override
  String get relicSyntheticMarrowDesc => '+16 max HP.';

  @override
  String get relicJumpPackName => 'Jump Pack';

  @override
  String get relicJumpPackDesc => 'Ignore the paths to the next rooms 3 times.';

  @override
  String get relicQuantumClonerName => 'Quantum Cloner';

  @override
  String get relicQuantumClonerDesc =>
      'On pickup, choose a deck card to duplicate.';

  @override
  String get relicDataBankName => 'Tactical Data Bank';

  @override
  String get relicDataBankDesc => 'On pickup, gain 5 card rewards.';

  @override
  String get relicDataForgeName => 'Data Forge';

  @override
  String get relicDataForgeDesc =>
      'On pickup, transform 3 deck cards into random upgraded cards.';

  @override
  String get relicIncineratorName => 'Incinerator';

  @override
  String get relicIncineratorDesc => 'On pickup, remove 2 deck cards.';

  @override
  String get relicSupplyCrateName => 'Supply Crate';

  @override
  String get relicSupplyCrateDesc =>
      'On pickup: +50 Credits, +5 max HP, a card reward and a random card upgraded.';

  @override
  String get relicPrinter3dName => '3D Printer';

  @override
  String get relicPrinter3dDesc =>
      'At the start of each fight, gain a random temporary card; it exhausts when used.';

  @override
  String get relicUnstableReactorName => 'Unstable Reactor';

  @override
  String get relicUnstableReactorDesc =>
      '+1 base Energy. You can\'t rest at rest sites.';

  @override
  String get relicEtCrownName => 'Tribe King’s Crown';

  @override
  String get relicEtCrownDesc =>
      '+1 base Energy. Battle rewards offer 2 less cards.';

  @override
  String get relicHeavyExoskeletonName => 'Heavy Exoskeleton';

  @override
  String get relicHeavyExoskeletonDesc =>
      '+1 base Energy. Each of your steps takes 60% longer.';

  @override
  String get relicNeuralImplantName => 'Neural Implant';

  @override
  String get relicNeuralImplantDesc =>
      'Hand of 6 cards. The gauge fills 25% slower.';

  @override
  String get relicArmoredVaultName => 'Armored Vault';

  @override
  String get relicArmoredVaultDesc =>
      '+1 base Energy. You no longer gain Credits.';

  @override
  String get relicCombatVisorName => 'Combat Visor';

  @override
  String get relicCombatVisorDesc =>
      'Shows next to enemies how long until their next attack. -15 max HP.';

  @override
  String get relicMedKitName => 'Medkit';

  @override
  String get relicMedKitDesc => 'Heals 6 HP after each fight.';

  @override
  String get relicHelmetName => 'Tactical Helmet';

  @override
  String get relicHelmetDesc => 'Reduces all damage you take by 1.';

  @override
  String get relicQuickHolsterName => 'Quick Holster';

  @override
  String get relicQuickHolsterDesc => 'The 1st card each fight costs 0.';

  @override
  String get relicHumidifierName => 'Humidifier';

  @override
  String get relicHumidifierDesc => 'Enemies start fights Wet.';

  @override
  String get relicExtraFuelName => 'Extra Fuel';

  @override
  String get relicExtraFuelDesc => 'Burning lasts double on enemies.';

  @override
  String get relicReactiveSpikesName => 'Reactive Spikes';

  @override
  String get relicReactiveSpikesDesc =>
      'When you take damage, adjacent enemies take 5 damage.';

  @override
  String get relicRouteRadarName => 'Route Radar';

  @override
  String get relicRouteRadarDesc => '\"?\" rooms no longer hide fights.';

  @override
  String get relicRewardChipName => 'Reward Chip';

  @override
  String get relicRewardChipDesc => '+10 Credits per battle won.';

  @override
  String get relicAbyssLinkName => 'Abyss Link';

  @override
  String get relicAbyssLinkDesc => 'Single-use attack cards deal +10 damage.';

  @override
  String get relicLastBlessingName => 'Last Blessing';

  @override
  String get relicLastBlessingDesc =>
      'Once per run, on death, keep 1 HP. Then it fades.';

  @override
  String get relicPhoenixCoreName => 'Phoenix Core';

  @override
  String get relicPhoenixCoreDesc =>
      'Once per run, when you die, revive with 30% HP. Then it fades.';

  @override
  String get relicEscortDroneName => 'Escort Drone';

  @override
  String get relicEscortDroneDesc =>
      'Every 5 seconds, deal 5 damage to the first enemy in your row.';

  @override
  String get relicDoubleTriggerName => 'Double Trigger';

  @override
  String get relicDoubleTriggerDesc =>
      'Every 8 cards used, the next one is used twice.';

  @override
  String get relicElementalAmpName => 'Elemental Amp';

  @override
  String get relicElementalAmpDesc => 'Statuses on enemies last twice as long.';

  @override
  String get relicAbsorbPlateName => 'Absorb Plate';

  @override
  String get relicAbsorbPlateDesc =>
      'When you take damage, gain 1 Energy (once per turn).';

  @override
  String get relicThermalInsulatorName => 'Thermal Insulator';

  @override
  String get relicThermalInsulatorDesc => 'Lava panels don\'t damage you.';

  @override
  String get relicClonerPickTitle =>
      'Quantum Cloner: choose a card to duplicate';

  @override
  String relicDataBankRewardTitle(int index, int total) {
    return 'Tactical Data Bank ($index/$total)';
  }

  @override
  String get relicDataForgePickTitle =>
      'Data Forge: choose 3 cards to transform';

  @override
  String relicIncineratorPickTitle(int index, int total) {
    return 'Incinerator: choose a card to remove ($index/$total)';
  }

  @override
  String get menuLoading => 'Loading...';

  @override
  String get menuWindowTitle => 'MENU';

  @override
  String get menuNewGame => 'New game';

  @override
  String get menuArena => 'Arena';

  @override
  String arenaFoesTitle(int count, int max) {
    return 'ENEMIES · $count/$max';
  }

  @override
  String get arenaListTitle => 'BESTIARY';

  @override
  String get arenaHint =>
      'Up to 3 enemies, or 1 boss alone. Tap a picked one to remove it.';

  @override
  String get arenaNoFoes =>
      'No enemies registered in the Compendium yet. Fight in a mission to unlock them.';

  @override
  String arenaDraftName(int count) {
    return 'Draft · $count cards';
  }

  @override
  String arenaDraftTitle(int index, int total) {
    return 'Draft ($index/$total)';
  }

  @override
  String get arenaFight => 'Fight';

  @override
  String get arenaLeave => 'Leave arena';

  @override
  String get menuCompendium => 'Compendium';

  @override
  String deckSelectCardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count CARDS',
      one: '1 CARD',
    );
    return 'DECK · $_temp0';
  }

  @override
  String get deckSelectStart => 'Start';

  @override
  String get rewardTitle => 'Loot';

  @override
  String rewardTitleRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Loot · $count left',
      one: 'Loot · 1 left',
    );
    return '$_temp0';
  }

  @override
  String get rewardNothingLeft => 'Nothing left to take.';

  @override
  String get rewardSkipRemaining => 'Skip the rest';

  @override
  String rewardCredits(int amount) {
    return '$amount Credits';
  }

  @override
  String get rewardAddCard => 'Add a card to your deck';

  @override
  String get rewardChooseCard => 'Choose a card';

  @override
  String get rewardChooseBossRelic => 'Choose a boss relic';

  @override
  String rewardTakenCard(String name) {
    return 'Card: $name';
  }

  @override
  String rewardTakenRelic(String name) {
    return 'Relic: $name';
  }

  @override
  String get rewardTaken => 'TAKEN';

  @override
  String get rewardSkipTitle => 'SKIP LOOT?';

  @override
  String get rewardSkipBody => 'These will be lost:';

  @override
  String get rewardSkipConfirm => 'Skip anyway';

  @override
  String get rewardSkip => 'Skip';

  @override
  String get rewardPick => 'PICK';

  @override
  String get restTitle => 'Rest';

  @override
  String get restRest => 'Rest (+30%)';

  @override
  String get restRestBlocked => 'Rest (Reactor)';

  @override
  String get restUpgrade => 'Upgrade a card';

  @override
  String get restMoveOn => 'Move on';

  @override
  String get restUpgradeTitle => 'Upgrade card';

  @override
  String get restUpgradePick => 'Choose a card to upgrade';

  @override
  String get shopScreenTitle => 'Shop';

  @override
  String get shopScreenLeave => 'Leave';

  @override
  String get shopScreenBuy => 'Buy';

  @override
  String get shopScreenRemove => 'Remove';

  @override
  String shopScreenRemoveTitle(int cost) {
    return 'Remove card ($cost C)';
  }

  @override
  String get shopScreenRemovePick => 'Choose a card to remove';

  @override
  String get shopScreenService => 'SERVICE';

  @override
  String get shopScreenServiceText => 'Remove\na card\nfrom deck';

  @override
  String get shopScreenServiceUsed => 'Service\nused';

  @override
  String get shopScreenRemoveName => 'Remove card';

  @override
  String shopScreenRemoveText(int step) {
    return 'Removes a card from the deck. Costs $step C more each time.';
  }

  @override
  String get shopScreenInfo => 'INFO';

  @override
  String get shopScreenHint => 'Tap an item to see what it is.';

  @override
  String shopScreenMissing(int amount) {
    return '$amount C short';
  }

  @override
  String get eventScreenNoPicture => 'image';

  @override
  String get eventScreenPickCard => 'Choose a card from your deck';

  @override
  String get pickupTitle => 'Relic';

  @override
  String get pickupConfirm => 'Confirm';

  @override
  String get gameOverWon => 'MISSION COMPLETE';

  @override
  String get gameOverAbandoned => 'MISSION ABANDONED';

  @override
  String get gameOverFailed => 'MISSION FAILED';

  @override
  String get gameOverReport => 'REPORT';

  @override
  String gameOverFinalDeck(int count) {
    return 'FINAL DECK · $count';
  }

  @override
  String get gameOverActFloor => 'Act · floor';

  @override
  String get gameOverTime => 'Time';

  @override
  String get gameOverBattlesWon => 'Battles won';

  @override
  String get gameOverEnemiesDefeated => 'Enemies defeated';

  @override
  String get gameOverCreditsEarned => 'Credits earned';

  @override
  String get gameOverRelics => 'Relics';

  @override
  String get gameOverFavoriteCard => 'Most used card';

  @override
  String get gameOverNewRun => 'New run';

  @override
  String get gameOverMenu => 'Menu';

  @override
  String mapScreenAct(int act) {
    return 'ACT $act';
  }

  @override
  String mapScreenDeck(int count) {
    return 'Deck $count';
  }

  @override
  String get mapScreenYou => 'YOU';

  @override
  String get mapScreenLegend => 'LEGEND';

  @override
  String get mapScreenLegendHint => 'Hold a node to see what it gives.';

  @override
  String get mapScreenBattle => 'Battle';

  @override
  String get mapScreenBattleText => 'Common enemies. Gives Credits and a card.';

  @override
  String get mapScreenElite => 'Elite';

  @override
  String get mapScreenEliteText =>
      'Strong enemies. Gives a relic and better cards.';

  @override
  String get mapScreenEvent => 'Event';

  @override
  String get mapScreenEventText => 'A random event.';

  @override
  String get mapScreenRest => 'Rest';

  @override
  String get mapScreenRestText => 'Rest or upgrade your arsenal.';

  @override
  String get mapScreenShop => 'Shop';

  @override
  String get mapScreenShopText => 'Spend your Credits on goods and services.';

  @override
  String get mapScreenBoss => 'Boss';

  @override
  String get compendiumCards => 'Cards';

  @override
  String get compendiumRelics => 'Relics';

  @override
  String get compendiumEnemies => 'Enemies';

  @override
  String get compendiumAll => 'All';

  @override
  String get compendiumSortRarity => 'Rarity';

  @override
  String get compendiumSortType => 'Type';

  @override
  String get compendiumSortCost => 'Cost';

  @override
  String get compendiumShowUpgrades => 'Show upgrades';

  @override
  String get compendiumCommon => 'Common';

  @override
  String get compendiumCommonText => 'Weak relics, easy to find.';

  @override
  String get compendiumUncommon => 'Uncommon';

  @override
  String get compendiumUncommonText =>
      'Stronger, show up less than common ones.';

  @override
  String get compendiumRare => 'Rare';

  @override
  String get compendiumRareText => 'Unique and powerful, rarely seen.';

  @override
  String get compendiumEvent => 'Event';

  @override
  String get compendiumEventText =>
      'Only given by events: never dropped or sold.';

  @override
  String get compendiumBoss => 'Boss';

  @override
  String get compendiumBossText => 'Only in a boss’s loot.';

  @override
  String get compendiumRelicHint => 'Tap a relic to see what it does.';

  @override
  String get compendiumMachineText => 'Projectile -50%; Energy +100%.';

  @override
  String get compendiumOrganicText => 'Projectile +50%; Energy -50%.';

  @override
  String get compendiumEtherealText =>
      'While phased, Projectile and Melee pass through it; Explosive -50%.';

  @override
  String compendiumRegistered(int known, int total) {
    return 'Logged: $known/$total';
  }

  @override
  String compendiumMission(int act) {
    return 'Act $act';
  }

  @override
  String get compendiumEnemyHint =>
      'Tap an enemy to see its file. Face an enemy 5 times (bosses: once) to log it.';

  @override
  String compendiumUnlockHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Face this enemy $count times to log it.',
      one: 'Face this boss to log it.',
    );
    return '$_temp0';
  }

  @override
  String compendiumBattles(int fights, int needed) {
    return 'Battles: $fights/$needed';
  }

  @override
  String compendiumTraitSize(int count) {
    return 'Takes up $count panels.';
  }

  @override
  String get compendiumTraitUnpushable => 'Can\'t be pushed.';

  @override
  String get compendiumTraitFrontShield =>
      'Front shield: blocks shots from the front.';

  @override
  String get compendiumTraitPrism => 'Blocks off-row shots with its partner.';

  @override
  String get compendiumTraitLavaImmune => 'Immune to Lava.';

  @override
  String get compendiumStatKind => 'Type';

  @override
  String get compendiumStatElement => 'Element';

  @override
  String get attackKindShot => 'Shot';

  @override
  String get attackKindLob => 'Lob';

  @override
  String get attackKindMelee => 'Strike';

  @override
  String get attackKindCharge => 'Charge';

  @override
  String get attackKindGrenade => 'Grenade';

  @override
  String get attackKindMissile => 'Missile';

  @override
  String get attackKindExplosion => 'Explosion';

  @override
  String get attackKindBeam => 'Beam';

  @override
  String get attackKindArea => 'Area';

  @override
  String get attackKindFire => 'Flames';

  @override
  String get attackKindLeap => 'Leap';

  @override
  String get attackKindAmbush => 'Ambush';

  @override
  String get attackKindSnipe => 'Sniper shot';

  @override
  String get attackKindRune => 'Rune (each)';

  @override
  String compendiumDamage(int damage) {
    return '$damage damage';
  }

  @override
  String compendiumFaced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: 'once',
    );
    return 'Faced $_temp0.';
  }

  @override
  String get hudWaiting => 'WAITING · move or play a card';

  @override
  String get hudGauge => 'CHARGE';

  @override
  String get hudReshuffle => 'Reshuffles next hand';

  @override
  String hudChain(String family, int count) {
    return '$family chain x$count';
  }

  @override
  String get hudEmptyHand => 'EMPTY HAND\nnew hand when CHARGE fills';

  @override
  String get hudPeekHint => 'Tap a card to send it to the bottom of the deck';

  @override
  String get hudKeepOrder => 'Keep order';

  @override
  String get rankRecruit => 'Recruit';

  @override
  String get rankCorporal => 'Corporal';

  @override
  String get rankSergeant => 'Sergeant';

  @override
  String get rankWarrantOfficer => 'Ensign';

  @override
  String get rankLieutenant => 'Lieutenant';

  @override
  String get rankCaptain => 'Captain';

  @override
  String get rankMajor => 'Major';

  @override
  String get rankColonel => 'Colonel';

  @override
  String get rankInspector => 'Inspector';

  @override
  String get rankCommissioner => 'Commissioner';

  @override
  String get rankSuperintendent => 'Superintendent';

  @override
  String get rankCommander => 'Commander';

  @override
  String careerRank(String rank) {
    return 'Rank: $rank';
  }

  @override
  String careerXpGain(int xp) {
    return '+$xp XP';
  }

  @override
  String careerToNext(int xp, String rank) {
    return '$xp XP to $rank';
  }

  @override
  String careerLevel(int level) {
    return 'LV. $level';
  }

  @override
  String get careerMaxRank => 'Top rank';

  @override
  String careerNewRank(String rank) {
    return 'NEW RANK: $rank';
  }

  @override
  String get careerUnlocked => 'New cards and relics join your next runs.';

  @override
  String get commendationFirstActName => 'Police Raid';

  @override
  String get commendationFirstActTask => 'clear Act 1';

  @override
  String get commendationEliteHunterName => 'Elite Hunter';

  @override
  String commendationEliteHunterTask(int count) {
    return 'defeat $count elites in a run';
  }

  @override
  String get commendationCloseQuartersName => 'Heavy Hand';

  @override
  String get commendationCloseQuartersTask => 'win a battle with Melee only';

  @override
  String get commendationHighVoltageName => 'High Voltage';

  @override
  String commendationHighVoltageTask(int count) {
    return 'use $count Energy cards';
  }

  @override
  String deckSelectLocked(String name, String task, int done, int goal) {
    return 'LOCKED · Mission $name: $task ($done/$goal)';
  }

  @override
  String get careerNewCommendation => 'MISSION COMPLETE';

  @override
  String careerDeckUnlocked(String name, String deck) {
    return 'Mission $name: $deck deck unlocked!';
  }

  @override
  String compendiumLockedRank(String rank) {
    return 'Rank $rank';
  }

  @override
  String get threatMod1 => 'enemies have +10% HP';

  @override
  String get threatMod2 => 'start with 10 less max HP';

  @override
  String get threatMod3 => 'battles pay 25% fewer Credits';

  @override
  String get threatMod4 => 'you take 15% more damage';

  @override
  String get threatMod5 => 'bosses have +20% HP';

  @override
  String get threatMod6 => 'a new act heals only 40% of lost HP';

  @override
  String deckSelectThreatLabel(int level) {
    return 'THREAT $level';
  }

  @override
  String deckSelectThreat(int level, String modifier) {
    return 'Threat $level: $modifier.';
  }

  @override
  String deckSelectThreatAndBelow(int level, String modifier) {
    return 'Threat $level: $modifier, plus all lower levels.';
  }

  @override
  String get careerNewThreatTitle => 'NEW THREAT';

  @override
  String careerThreatUnlocked(int level) {
    return 'Threat $level unlocked!';
  }

  @override
  String compendiumLockedShort(int level) {
    return 'Rank\n$level';
  }

  @override
  String compendiumLockedHint(String rank, int xp) {
    return 'Unlocked at rank $rank ($xp career XP)';
  }

  @override
  String get settingsCrt => 'CRT';

  @override
  String get settingsTutorial => 'Tutorial';

  @override
  String get settingsTutorialOff => 'Off';

  @override
  String get tutorialCentral => '> HQ';

  @override
  String get tutorialMove => '*Swipe* anywhere to walk to the blinking panel.';

  @override
  String get tutorialMoveDrag =>
      'Now *keep dragging* without lifting to walk further.';

  @override
  String get tutorialMoveKeys =>
      'Use the *arrows* or *WASD* to walk to the blinking panel.';

  @override
  String get tutorialMoveDragKeys =>
      'Now *hold the key* to walk several panels.';

  @override
  String tutorialAimKeys(String card) {
    return 'You always shoot right. Get in the *thug\'s row* and *click* *$card*.';
  }

  @override
  String tutorialHoldKeys(String card) {
    return '*Hover* $card to read it. *Click and release on it* to play; release off it to cancel.';
  }

  @override
  String tutorialAim(String card) {
    return 'You always shoot right. Get in the *thug\'s row* and play *$card*.';
  }

  @override
  String get tutorialAimMiss =>
      'Missed! Line up with him *before* playing the card.';

  @override
  String tutorialHold(String card) {
    return '*Hold* $card to read it: the fight stops. *Lift on it* to play.';
  }

  @override
  String get tutorialEnergy =>
      'You start with *3 Max Energy* each turn. Blue: cost. Red: damage. Spend your Energy!';

  @override
  String get tutorialEnergyShort =>
      '*Not enough Energy* for that card. Pick another.';

  @override
  String get tutorialEnergyLeft =>
      'Energy left over, but it *doesn\'t carry*: each new turn brings your MAX ENERGY.';

  @override
  String get tutorialEnergyDone =>
      'Nice! Energy comes back *full* with each new hand.';

  @override
  String get tutorialDodge =>
      'Panels marked in *WHITE* and a blinking *sign*: the shot goes there. Get out of the row!';

  @override
  String get tutorialDodgeHit =>
      'Hit! Leave the panels marked in *WHITE* before the shot.';

  @override
  String get tutorialTurn =>
      'The *CHARGE* fills every 10 s: your hand is discarded and you draw *5 cards*.';

  @override
  String get tutorialTurnFreeze =>
      'New turn: the fight *freezes* until you act. Plan, then move or play.';

  @override
  String get tutorialChain =>
      'Cards of the *same family* up to *2 s* apart form a *chain*. Play all 3!';

  @override
  String get tutorialChainBroken =>
      'Chain broken: at most *2 s* between cards. Again!';

  @override
  String get tutorialChainDone =>
      'Chain of 3: *×1.5* damage and the target is *Marked*.';

  @override
  String tutorialHook(String card) {
    return '*$card* pulls the enemy close and stuns it. Line up and play it!';
  }

  @override
  String tutorialBaton(String card) {
    return 'Now stand *right in front of it* and play *$card*.';
  }

  @override
  String get tutorialComboMiss =>
      'No luck. Again: first *pull*, then *strike* up close.';

  @override
  String get tutorialGood => 'Well done!';

  @override
  String get tutorialFree => 'Training over. Your turn: *take down the thugs*!';

  @override
  String get tutorialSkip => 'Skip tutorial';

  @override
  String get tutorialSkipTitle => 'Skip tutorial?';

  @override
  String get tutorialSkipBody =>
      'The rest of the fight plays normally. Turn it back on in Settings.';

  @override
  String get tutorialSkipConfirm => 'Skip';
}
