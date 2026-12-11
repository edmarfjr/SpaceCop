import 'dart:ui';

import 'package:flame/cache.dart';
import 'package:flame/components.dart';

import '../domain/battle/battle_state.dart';
import '../domain/battle/enemies.dart';
import '../domain/battle/panels.dart';
import '../domain/chips/battle_chip.dart';
import '../domain/chips/chip_library.dart';
import '../domain/element.dart' as el;
import '../domain/grid.dart';
import '../domain/map/run_map.dart';
import '../domain/run/events.dart';
import '../domain/run/relics.dart';

/// Where each piece of art lives under `assets/images/`. One file per
/// element. Every file must be in [all], or drawing it throws (and the rest
/// of the frame is not drawn).
///
/// Render-only data, so it lives here and not in the domain.
abstract final class SpriteFiles {
  /// Three 24x24 frames: idle, shooting, melee / toss.
  static const player = 'actors/plr.png';

  static const _fallback = 'actors/inimigos_canhaoMovel.png';

  /// Gun tips set by hand, in the attack frame's art pixels, for art where
  /// the leftmost pixel is not the gun (see
  /// `GameSprites._findEnemyGunTip`): the Sentinela's base sticks out
  /// further than its barrel. The Drone Laser fires from the middle of
  /// its eye.
  static final enemyGunTips = <String, Vector2>{
    'actors/inimigos_turret.png': Vector2(5, 6),
    'actors/inimigos2_droneLaser.png': Vector2(10.5, 7.5),
    'actors/Tank.png': Vector2(11, 24),
  };

  /// Where each enemy's lobbed attacks leave from, in its attack frame's art
  /// pixels from the frame's top-left corner (like [enemyGunTips]): a
  /// raised hand, a cannon's mouth. Enemies missing here throw from the
  /// center of their panel.
  static final enemyLobOrigins = <String, Vector2>{
    'actors/inimigos_Artilharia.png': Vector2(4, 9),
    'actors/inimigos_gruntArt.png': Vector2(7, 11),
    'actors/Tank.png': Vector2(28, 13),
  };

  /// Frames side by side, square: idle (also moving), attack. The older art
  /// is 16x16, the capangas, Colosso and Maestro 24x24 (the capanga strips
  /// have 6 empty frames after those two), the Etéreos 32x32, the tank
  /// 40x40.
  static const enemies = <EnemyDef, String>{
    Enemies.gruntGun: 'actors/inimigos_gruntGun.png',
    Enemies.gruntDuck: 'actors/inimigos_gruntDuck.png',
    Enemies.gruntMelee: 'actors/inimigos_gruntMellee.png',
    Enemies.gruntGrenade: 'actors/inimigos_gruntGran.png',
    Enemies.gruntArtillery: 'actors/inimigos_gruntArt.png',
    Enemies.sentry: 'actors/inimigos_turret.png',
    Enemies.tank: 'actors/Tank.png',
    Enemies.mobileCannon: _fallback,
    Enemies.brute: 'actors/inimigos_gruntBrute.png',
    Enemies.cannon: 'actors/inimigos_canhaoFixo.png',
    Enemies.root: 'actors/inimigos_toco.png',
    Enemies.bubbler: 'actors/inimigos_peixe.png',
    Enemies.digger: 'actors/inimigos_gruntDigger.png',
    Enemies.prism: 'actors/inimigos_gruntStealth.png',
    Enemies.lavaGuard: 'actors/inimigos_Artilharia.png',
    Enemies.colossus: 'actors/bosses_colosso.png',
    Enemies.colossusFist: 'actors/inimigos_punho.png',
    Enemies.maestro: 'actors/bosses_maestro.png',
    Enemies.note: 'actors/inimigos_nota.png',
    Enemies.etWarrior: 'actors/inimigos2_etMellee.png',
    Enemies.etGunner: 'actors/inimigos2_etGun.png',
    Enemies.etTrap: 'actors/inimigos2_etTrap.png',
    Enemies.etShaman: 'actors/inimigos2_etShaman.png',
    Enemies.energySphere: 'actors/inimigos2_esfera.png',
    Enemies.etRider: 'actors/inimigos2_etRider.png',
    Enemies.etShieldBearer: 'actors/inimigos2_etEscudo.png',
    Enemies.etHealer: 'actors/inimigos2_etCura.png',
    Enemies.sentinel: 'actors/inimigos2_sentinelaAncestral.png',
    Enemies.scarab: 'actors/inimigos2_escaravelho.png',
    Enemies.rooster: 'actors/inimigos_rooster.png',
    Enemies.twoHead: 'actors/inimigos_2HeadGrunt.png',
    Enemies.leaper: 'actors/saltador.png',
    Enemies.laserDrone: 'actors/inimigos2_droneLaser.png',
    Enemies.ruinGolem: 'actors/inimigos2_golen.png',
    Enemies.etChampion: 'actors/inimigos2_etCampeao.png',
    Enemies.priestess: 'actors/inimigos2_etSacerdotiza.png',
    Enemies.illusion: 'actors/inimigos2_etSacerdotiza.png',
    Enemies.portal: 'chips/stasisGen.png',
    Enemies.colonel: 'actors/coronel.png',
    Enemies.colonelGuard: 'actors/inimigos_gruntBrute.png',
    Enemies.argos: 'actors/bossArgos.png',
    Enemies.argosTurret: 'actors/inimigos_turret.png',
    Enemies.tribeKing: 'actors/etRei.png',
    Enemies.highPriest: 'actors/bossSacerdote.png',
    Enemies.serpent: 'actors/bossSerpente.png',
    Enemies.serpentBody: 'actors/serpenteCorpo.png',
    Enemies.serpentTail: 'actors/serpenteCauda.png',
    Enemies.totem: 'actors/inimigos2_totem.png',
    Enemies.ragingTotem: 'actors/inimigos2_totem.png',
    Enemies.tribeWarrior: 'actors/inimigos2_etMellee.png',
    Enemies.tribeGunner: 'actors/inimigos2_etGun.png',
    Enemies.voidEye: 'actors/boss3.png',
    Enemies.hemisphere: 'actors/inimigos3_hemisferio.png',
    Enemies.shadowGun: 'actors/inimigos3_shadowGun.png',
    Enemies.shadowFly: 'actors/inimigos3_shadowFly.png',
    Enemies.shadowJumper: 'actors/inimigos3_shadowJumper.png',
    Enemies.shadowNest: 'actors/inimigos3_shadowTick.png',
    Enemies.shadowTick: 'actors/inimigos3_shadowTickP.png',
    Enemies.predator: 'actors/inimigos3_shadowPredator.png',
    Enemies.stalker: 'actors/inimigos3_shadowStalker.png',
  };

  /// Strips with one frame per [EnemyFighter.stage] instead of idle and
  /// attack (Olho do Abismo: eye, Cisão, Despertar).
  static const stageStrips = {Enemies.voidEye};

  /// Strips with one frame per [EnemyFighter.pose], set by the behavior
  /// (see [ColonelBehavior] and [ArgosBehavior]). A pose past the end of the
  /// art wraps around: without its alert frames ARGOS shows the normal ones,
  /// and the Coronel without his fury frame shows the idle one.
  static const poseStrips = {
    Enemies.colonel,
    Enemies.argos,
    Enemies.highPriest,
    Enemies.serpent,
    Enemies.twoHead,
  };

  /// Projectiles and effects, 16x16 frames side by side.
  static const shot = 'projeteis/tiro.png';

  /// Enemy shots in act 2, lobbed ones from [shotLobs] included.
  static const shot2 = 'projeteis/tiro2.png';

  /// The Lança in flight, drawn like [shot] (one frame).
  static const spear = 'projeteis/lanca.png';
  static const ball = 'projeteis/bola.png';
  static const pickaxe = 'projeteis/picareta.png';
  static const molotov = 'projeteis/molotov.png';
  static const missile = 'projeteis/missil.png';

  /// The Carga C4 in flight and stuck on its victim (one frame).
  static const c4 = 'projeteis/c4.png';
  static const mortarShell = 'projeteis/morteiro.png';
  static const grenade = 'projeteis/granada.png';

  /// What flies along the arc of each kind of [Lob]. A card the player
  /// throws with art of its own in [thrown], or an enemy with its own in
  /// [enemyLobs], takes that instead. Lobbed art is one square frame, or
  /// the first frame of a strip of square ones.
  static const lobs = <Lob, String>{
    Lob.ball: ball,
    Lob.pickaxe: pickaxe,
    Lob.molotov: molotov,
    Lob.rocket: missile,
    Lob.stickGrenade: 'projeteis/granadaCapanga.png',
    Lob.mortar: mortarShell,
  };

  /// What each enemy throws in its lobbed attacks, by the enemy itself;
  /// enemies missing here throw their [Lob]'s art (the [ball] for now).
  /// Uncomment a line once its file is in `projeteis/` (a missing file
  /// stops the game from loading).
  static final enemyLobs = <EnemyDef, String>{
    // Enemies.root: 'projeteis/raiz.png',
    // Enemies.bubbler: 'projeteis/bolha.png',
    // Enemies.lavaGuard: 'projeteis/lava.png',
    // Enemies.colossus: 'projeteis/colosso.png',
    // Enemies.ruinGolem: 'projeteis/golem.png',
    // Enemies.maestro: 'projeteis/nota.png',
    // Enemies.energySphere: 'projeteis/esfera.png',
    // Enemies.priestess: 'projeteis/sacerdotisa.png',
    // Enemies.voidEye: 'projeteis/olhoAbismo.png',
    // Enemies.shadowFly: 'projeteis/sombraAlada.png',
  };

  /// Enemies whose lobbed attacks fly as the [shot] animation ([shot2] in
  /// act 2), upright.
  static final shotLobs = <EnemyDef>{Enemies.ruinGolem, Enemies.energySphere};

  /// What the player lobs using each card, by card id. Cards missing here
  /// lob their [Lob]'s art.
  static final thrown = <String, String>{
    Chips.tnt.id: obstacles[ObstacleKind.dynamite]!,
    // Mines are tossed onto their panels.
    Chips.mine.id: obstacles[ObstacleKind.mine]!,
    Chips.minefield.id: obstacles[ObstacleKind.mine]!,
    Chips.grenade.id: grenade,
    Chips.incendiaryGrenade.id: 'projeteis/granadaFogo.png',
    Chips.crossFlame.id: 'projeteis/granadaFogo.png',
    Chips.cryoGrenade.id: 'projeteis/granadaCrio.png',
    Chips.stunGrenade.id: 'projeteis/granadaStun.png',
    Chips.smokeGrenade.id: 'projeteis/granadaFumaca.png',
    Chips.fragGrenade.id: 'projeteis/granadaFrag.png',
    Chips.gravityGrenade.id: 'projeteis/granaGrav.png',
    Chips.emp.id: 'projeteis/emp.png',
    Chips.fissureBomb.id: grenade,
    Chips.mortar.id: mortarShell,
  };

  /// Lobbed art drawn upright the whole flight. The rest tumbles, except
  /// the missile, which points along its arc.
  static const upright = {ball, mortarShell};

  /// Sumo-Sacerdote's rune on a panel, 16x16 frames.
  static const rune = 'projeteis/runa.png';
  static const explosion = 'projeteis/explosao.png';

  /// Smoke cloud over a panel, 2 frames of 16x16 looped.
  static const smoke = 'projeteis/nuvem.png';

  /// Espada's vertical slash: one 16x48 frame, 3 rows tall.
  static const slash = 'projeteis/slash3Vertical.png';
  static const slashH = 'projeteis/slash2Horizontal.png';

  static const cut = 'projeteis/cut.png';

  /// Energy shield, square frames looped (player's barrier, Brute).
  static const energyShield = 'projeteis/eShld.png';

  /// Front shield (Brutamontes, ET Escudeiro), 8x24 frames: stops only
  /// straight shots from the front.
  static const frontShield = 'projeteis/escudoFrontal.png';

  /// Warning sign over an enemy about to attack, 2 frames blinking.
  static const attackSign = 'actors/sign.png';

  /// The menu's title, 160x160 frames: it plays once and stays on the last.
  static const titleFx = 'titleFx.png';

  /// Battle background, a seamless tile scrolled diagonally.
  static const battleBackground = 'backgrounds/bg_dataGrid.png';

  /// Battle background, a still image at half the view's size (192x96),
  /// drawn at 2x over the whole view.
  static const battleBackdrop = 'backgrounds/panel_background.png';

  /// Battle background for acts 2 and 3, same size as [battleBackdrop].
  static const battleBackdrop2 = 'backgrounds/panel_background2.png';

  /// Battle background for act 3, drawn over the scrolling
  /// [battleBackground] grid, which shows through its transparent pixels.
  static const battleBackdrop3 = 'backgrounds/panel_background3.png';

  /// Battle buttons, top right: 8x8 icons.
  static const deckIcon = 'icons/deck.png';
  static const pauseIcon = 'icons/pause.png';
  static const parryIcon = 'icons/parry.png';

  /// Status icons of a card with no [Status]: Leitura de Padrão on the
  /// player, an Etéreo held solid (Ancoragem Quântica, a blast).
  static const guardIcon = 'icons/guarda.png';
  static const anchorIcon = 'icons/ancora.png';

  /// A card, for effects that put cards in the hand (card showcase).
  static const cardIcon = 'icons/card.png';

  /// 32x32 frame every chip card is drawn on.
  static const chipFrame = 'chips/chip.png';
  static const chipIncFrame = 'chips/chipInc.png';
  static const chipRaroFrame = 'chips/chipRaro.png';

  /// Same frame for upgraded ("+") cards.
  static const chipFrameUpgraded = 'chips/chipEvo.png';
  static const chipIncFrameUpgraded = 'chips/chipEvoInc.png';
  static const chipRaroFrameUpgraded = 'chips/chipEvoRaro.png';

  static const obstacles = <ObstacleKind, String>{
    ObstacleKind.rock: 'obstacles/pedra.png',
    ObstacleKind.barricade: 'chips/barricata.png',
    ObstacleKind.turret: 'obstacles/drone.png',
    ObstacleKind.reflector: 'chips/stasisGen.png',
    ObstacleKind.tesla: 'chips/teslaCoil.png',
    ObstacleKind.medic: 'obstacles/droneCura.png',
    ObstacleKind.decoy: player,
    ObstacleKind.spear: 'obstacles/lanca.png',
    ObstacleKind.dynamite: 'obstacles/dinamite.png',
    ObstacleKind.mine: 'obstacles/mina.png',
  };

  static final chips = <String, String>{
    Chips.shot.id: 'chips/pistola.png',
    Chips.smg.id: 'chips/smg.png',
    Chips.shotgun.id: 'chips/shotgun.png',
    Chips.cannon.id: 'chips/revolverMira.png',
    Chips.vShot.id: 'chips/plasmaPistol.png',
    Chips.melta.id: 'chips/melta.png',
    Chips.missile.id: 'chips/missilItem.png',
    Chips.baton.id: 'chips/stunIten.png',
    Chips.sword.id: 'chips/sword.png',
    Chips.grenade.id: 'chips/granada.png',
    Chips.incendiaryGrenade.id: 'chips/granadaIncend.png',
    Chips.smokeGrenade.id: 'chips/granadaFumaca.png',
    Chips.stunGrenade.id: 'chips/granadaFlash.png',
    Chips.recover.id: 'chips/hp.png',
    Chips.atkBoost.id: 'chips/hollowBlt.png',
    Chips.energyDrink.id: 'chips/energDrink.png',
    Chips.energyTank.id: 'chips/etank.png',
    Chips.powerGenerator.id: 'chips/pwrGen.png',
    Chips.cracker.id: 'chips/martelo.png',
    Chips.bubblePush.id: 'chips/bolha.png',
    Chips.crossFlame.id: 'chips/explosao.png',
    Chips.thunderLance.id: 'chips/raio.png',
    Chips.barrier.id: 'chips/energyShield.png',
    Chips.mirror.id: 'chips/stasisGen.png',
    Chips.seedGrass.id: 'chips/broto.png',
    Chips.areaSteal.id: 'chips/roubaColuna.png',
    Chips.barricade.id: 'chips/barricata.png',
    Chips.mine.id: 'chips/mina.png',
    Chips.turret.id: 'chips/droneItn.png',
    Chips.hook.id: 'chips/hook.png',
    Chips.bug.id: 'chips/bug.png',
    Chips.whisper.id: 'chips/sussurro.png',
    Chips.cryoGrenade.id: 'chips/granadaCrio.png',
    Chips.emp.id: 'chips/emp.png',
    Chips.neuralVine.id: 'chips/cabos.png',
    Chips.laserSight.id: 'chips/laserSign.png',
    Chips.overcharge.id: 'chips/sobrecarga.png',
    Chips.tractorBeam.id: 'chips/raioTrator.png',
    Chips.teslaCoil.id: 'chips/teslaCoil.png',
    Chips.overclock.id: 'chips/overclock.png',
    Chips.piercingShot.id: 'chips/piercingBlt.png',
    Chips.combatScan.id: 'chips/analiseCombate.png',
    Chips.voltaicArc.id: 'chips/arcoVolt.png',
    Chips.wildcard.id: 'chips/coringa.png',
    Chips.steadyBeam.id: 'chips/feixeContinuo.png',
    Chips.jammer.id: 'chips/interferencia.png',
    Chips.dash.id: 'chips/investida.png',
    Chips.repairKit.id: 'chips/kitReparos.png',
    Chips.thermalBlade.id: 'chips/laminaTermica.png',
    Chips.fusionLaser.id: 'chips/laserFusao.png',
    Chips.assistedAim.id: 'chips/miraAssistida.png',
    Chips.specialAmmo.id: 'chips/municaoEspecial.png',
    Chips.resonance.id: 'chips/pulsoResoa.png',
    Chips.freezeRay.id: 'chips/raioCongela.png',
    Chips.tacticalReload.id: 'chips/recargaTatica.png',
    Chips.sniper.id: 'chips/rifle.png',
    Chips.incendiaryRound.id: 'chips/flameBuller.png',
    Chips.tranqDart.id: 'chips/dardo.png',
    Chips.fragGrenade.id: 'chips/fragGranada.png',
    Chips.mortar.id: 'chips/morteiro.png',
    Chips.fissureBomb.id: 'chips/bombaFissura.png',
    Chips.dagger.id: 'chips/adaga.png',
    Chips.scythe.id: 'chips/foice.png',
    Chips.hydraulicFist.id: 'chips/powerFist.png',
    Chips.fireTurret.id: 'chips/torreIncendiaria.png',
    Chips.minefield.id: 'chips/campoMinado.png',
    Chips.stimulant.id: 'chips/estimulante.png',
    Chips.medicDrone.id: 'chips/droneCura.png',
    Chips.domeGenerator.id: 'chips/geradorDomo.png',
    Chips.nanobots.id: 'chips/nanorobo.png',
    Chips.adrenaline.id: 'chips/adrenalina.png',
    Chips.ricochet.id: 'chips/ricochete.png',
    Chips.homingRocket.id: 'chips/missilTeleguiado.png',
    Chips.c4.id: 'chips/c4.png',
    Chips.tnt.id: 'chips/dinamite.png',
    Chips.hologram.id: 'chips/holograma.png',
    Chips.shoulderBash.id: 'chips/ombreiras.png',
    Chips.energyWhip.id: 'chips/chicote.png',
    Chips.seismicHammer.id: 'chips/marreta.png',
    Chips.spear.id: 'chips/lanca.png',
    Chips.energyCannon.id: 'chips/canhao.png',
    Chips.polearm.id: 'chips/armaHaste.png',
    Chips.executionShot.id: 'chips/execucao.png',
    Chips.stackingRound.id: 'chips/balaAcumulativa.png',
    Chips.staticDischarge.id: 'chips/descargaEstatica.png',
    Chips.conductor.id: 'chips/condutor.png',
    Chips.quantumAnchor.id: 'chips/ancora.png',
    Chips.sweepLaser.id: 'chips/laserVarredura.png',
    Chips.detonator.id: 'chips/detonador.png',
    Chips.gravityGrenade.id: 'chips/granadaGravidade.png',
    Chips.parry.id: 'chips/aparar.png',
    Chips.acrobaticLeap.id: 'chips/saltoAcrobatico.png',
    Chips.vampireBlade.id: 'chips/laminaVampirica.png',
    Chips.ammoKit.id: 'chips/kitMunicao.png',
    Chips.recycleCapsule.id: 'chips/reciclagem.png',
    Chips.reserveBattery.id: 'chips/bateriaReserva.png',
    Chips.stabilizer.id: 'chips/estabilizador.png',
    Chips.emergencySyringe.id: 'chips/seringaEmergancia.png',
    Chips.repairPlatform.id: 'chips/plataformaReparo.png',
    Chips.chargePad.id: 'chips/placaRecarga.png',
    Chips.patternReading.id: 'chips/leituraPadrao.png',
    Chips.networkSurge.id: 'chips/sobrecargaRede.png',
    Chips.freezeSpray.id: 'chips/sprayCongelante.png',
    Chips.retreatOrder.id: 'chips/ordemRetirada.png',
  };

  /// Weapon in hand during a melee card's swing, pointing forward. The
  /// pixel on the left edge, middle row, sits on the player's fist.
  static final weapons = <String, String>{
    Chips.baton.id: 'weapons/baton.png',
    Chips.sword.id: 'weapons/sword.png',
    Chips.energyWhip.id: 'weapons/energy_whip.png',
    Chips.seismicHammer.id: 'weapons/seismic_hammer.png',
    Chips.cracker.id: 'weapons/cracker.png',
    Chips.dagger.id: 'weapons/dagger.png',
    Chips.vampireBlade.id: 'weapons/dagger.png',
    Chips.thermalBlade.id: 'weapons/thermal_blade.png',
    Chips.scythe.id: 'weapons/scythe.png',
    Chips.hydraulicFist.id: 'weapons/hydraulic_fist.png',
    Chips.polearm.id: 'weapons/polearm.png',
  };

  /// Gun in hand while firing a shoot card, pointing forward. Same rule
  /// as [weapons]: the left edge, middle row, sits on the player's fist.
  static final guns = <String, String>{
    Chips.shot.id: 'weapons/pistola.png',
    Chips.cannon.id: 'weapons/revolver.png',
    Chips.melta.id: 'weapons/melta.png',
    Chips.vShot.id: 'weapons/plasma.png',
    Chips.shotgun.id: 'weapons/shotgun.png',
    Chips.smg.id: 'weapons/smg.png',
    Chips.hook.id: 'weapons/hook.png',
    // Revolver until each card gets its own gun.
    Chips.missile.id: 'weapons/revolver.png',
    Chips.bubblePush.id: 'weapons/revolver.png',
    Chips.thunderLance.id: 'weapons/revolver.png',
    Chips.neuralVine.id: 'weapons/revolver.png',
    Chips.tractorBeam.id: 'weapons/revolver.png',
    Chips.sniper.id: 'weapons/rifle.png',
    Chips.incendiaryRound.id: 'weapons/revolver.png',
    Chips.piercingShot.id: 'weapons/revolver.png',
    Chips.tranqDart.id: 'weapons/revolver.png',
    Chips.fusionLaser.id: 'weapons/revolver.png',
    Chips.freezeRay.id: 'weapons/revolver.png',
    Chips.steadyBeam.id: 'weapons/revolver.png',
    Chips.fireTurret.id: 'weapons/revolver.png',
    Chips.stimulant.id: 'weapons/revolver.png',
    Chips.specialAmmo.id: 'weapons/revolver.png',
    Chips.combatScan.id: 'weapons/revolver.png',
    Chips.jammer.id: 'weapons/revolver.png',
    Chips.ricochet.id: 'weapons/revolver.png',
    Chips.voltaicArc.id: 'weapons/revolver.png',
    Chips.energyCannon.id: 'weapons/armCannon.png',
    Chips.executionShot.id: 'weapons/revolver.png',
    Chips.stackingRound.id: 'weapons/revolver.png',
    Chips.staticDischarge.id: 'weapons/revolver.png',
    Chips.conductor.id: 'weapons/revolver.png',
    Chips.quantumAnchor.id: 'weapons/revolver.png',
    Chips.networkSurge.id: 'weapons/revolver.png',
    Chips.sweepLaser.id: 'weapons/revolver.png',
  };

  /// What the player holds using each card, by card id: its gun or its
  /// melee weapon, whatever its pose (the Gancho fires its gun in the swing
  /// frame). A gun's barrel tip, where the flash and effects come out, is
  /// read from its art. Poses without a fist (toss, ombrada; see
  /// `PlayerAttackArt`) are drawn empty-handed.
  static final held = <String, String>{...weapons, ...guns};

  /// Frame drawn over every panel, by the side that owns it.
  static const panelFrames = <Team, String>{
    Team.player: 'panels/panel_panelPlr.png',
    Team.enemy: 'panels/panel_panelEnemy.png',
    Team.neutral: 'panels/panel_panelNeutro.png',
  };

  /// Normal panel for act 2, in place of [panels]' normal one.
  static const panel2 = 'panels/panel2_panel2_0.png';

  /// Normal panel for act 3, in place of [panels]' normal one.
  static const panel3 = 'panels/panel3.png';

  static const panels = <PanelState, String>{
    PanelState.normal: 'panels/panel_panel.png',
    PanelState.cracked: 'panels/panel_panelRachado.png',
    PanelState.hole: 'panels/panel_panelBuraco.png',
    PanelState.ice: 'panels/panel_panelGelo.png',
    PanelState.grass: 'panels/panel_panelGrama.png',
    PanelState.lava: 'panels/panel_panelLava.png',
  };

  static const statuses = <Status, String>{
    Status.burning: 'icons/fogo.png',
    Status.wet: 'icons/agua.png',
    Status.stunned: 'icons/stun.png',
    Status.rooted: 'icons/raiz.png',
    Status.marked: 'icons/target.png',
    Status.regen: 'icons/folha.png',
  };

  static const credits = 'chips/cred.png';
  static const muzzle = 'projeteis/muzzle.png';

  /// Relics without art of their own yet.
  static const relicPlaceholder = 'relics/placeholder.png';

  static final relics = <String, String>{
    Relics.extraBattery.id: 'relics/ram.png',
    Relics.sortedFolder.id: 'relics/pasta.png',
    Relics.memberCard.id: 'relics/cartao.png',
    Relics.frontLine.id: 'relics/bandeira.png',
    Relics.collisionCore.id: 'relics/circulos.png',
    Relics.chainTrigger.id: 'relics/corrente.png',
    Relics.iceBoots.id: 'relics/bota.png',
    Relics.piercingAmmo.id: 'relics/piercingBlt.png',
    Relics.extendedMag.id: 'relics/penteAlongado.png',
    Relics.doubleCharge.id: 'relics/cargaDupla.png',
    Relics.shortFuse.id: 'relics/pavioCurto.png',
    Relics.superconductor.id: 'relics/bobina.png',
    Relics.capacitor.id: 'relics/capacitor.png',
    Relics.servoArm.id: 'relics/exoArm.png',
    Relics.monoBlade.id: 'relics/lamina.png',
    Relics.engineeringKit.id: 'relics/chaveFenda.png',
    Relics.armorPlate.id: 'relics/barreira.png',
    Relics.armor.id: 'relics/armor.png',
    Relics.tacticalPack.id: 'relics/mochila.png',
    Relics.symbiote.id: 'relics/simbionte.png',
    Relics.phaseTuner.id: 'relics/antena.png',
    Relics.decoder.id: 'relics/criptografia.png',
    Relics.luckyChip.id: 'relics/chipSorte.png',
    Relics.fieldRation.id: 'relics/racao.png',
    Relics.kevlarVest.id: 'relics/colete.png',
    Relics.bionicHeart.id: 'relics/coracao.png',
    Relics.syntheticMarrow.id: 'relics/medula.png',
    Relics.jumpPack.id: 'relics/mochilaJato.png',
    Relics.quantumCloner.id: 'relics/cloneCarta.png',
    Relics.dataBank.id: 'relics/hardDisc.png',
    Relics.dataForge.id: 'relics/bigorna.png',
    Relics.incinerator.id: 'relics/incinerador.png',
    Relics.supplyCrate.id: 'relics/caixoteMilitar.png',
    Relics.printer3d.id: 'relics/impressora3D.png',
    Relics.abyssLink.id: 'relics/eloAbismo.png',
    Relics.lastBlessing.id: 'relics/bencaoUltimo.png',
    Relics.etCrown.id: 'relics/coroa.png',
    Relics.medKit.id: 'relics/kitSocorros.png',
    Relics.helmet.id: 'relics/capacete.png',
    Relics.quickHolster.id: 'relics/coldre.png',
    Relics.humidifier.id: 'relics/umidificador.png',
    Relics.extraFuel.id: 'relics/combustivel.png',
    Relics.reactiveSpikes.id: 'relics/espinhos.png',
    Relics.routeRadar.id: 'relics/radar.png',
    Relics.rewardChip.id: 'relics/chipRecompensa.png',
    Relics.phoenixCore.id: 'relics/fenix.png',
    Relics.escortDrone.id: 'relics/droneEscolta.png',
    Relics.doubleTrigger.id: 'relics/gatilhosDuplo.png',
    Relics.elementalAmp.id: 'relics/amplElement.png',
    Relics.absorbPlate.id: 'relics/placaAbsorv.png',
    Relics.thermalInsulator.id: 'relics/botaIsolante.png',
    Relics.unstableReactor.id: 'relics/reatorInstavel.png',
    Relics.heavyExoskeleton.id: 'relics/exoPesado.png',
    Relics.neuralImplant.id: 'relics/implanteNeural.png',
    Relics.armoredVault.id: 'relics/cofre.png',
    Relics.combatVisor.id: 'relics/visorTatico.png',
  };

  /// Event art, 80x80, by event id. Events without one show a
  /// placeholder.
  static final events = <String, String>{
    Events.armory.id: 'events/arsenalDesprotegido.png',
    Events.informant.id: 'events/celaInformante.png',
    Events.securityTerminal.id: 'events/terminalSeguranca.png',
    Events.vault.id: 'events/cofre.png',
    Events.shootingRange.id: 'events/campoTiro.png',
    Events.undercoverAgent.id: 'events/agenteInfiltrado.png',
    Events.clinic.id: 'events/enfermaria.png',
    Events.hangar.id: 'events/contrabando.png',
    Events.shredder.id: 'events/trituradorEvidencias.png',
    Events.messHall.id: 'events/refeitorio.png',
    Events.mural.id: 'events/muralAncestrais.png',
    Events.altar.id: 'events/altarOferenda.png',
    Events.fountain.id: 'events/fonteLuminosa.png',
    Events.scarabNest.id: 'events/ninhoEscaravelho.png',
    Events.prisoner.id: 'events/prisioneiroTribo.png',
    Events.stasis.id: 'events/camaraEstase.png',
    Events.harvestFeast.id: 'events/festaColheita.png',
    Events.brokenBridge.id: 'events/ponteQuebrada.png',
    Events.forge.id: 'events/forja.png',
    Events.oracle.id: 'events/oraculoTotem.png',
    Events.archive.id: 'events/arquivoUltimosDias.png',
    Events.sleeper.id: 'events/camaraSono.png',
    Events.whisperDark.id: 'events/sussuroEscuridao.png',
    Events.library.id: 'events/biblioteca.png',
    Events.mirror.id: 'events/espelhoErrado.png',
    Events.namelessAltar.id: 'events/altarInominavel.png',
    Events.survivor.id: 'events/ultimoSobrevivente.png',
    Events.fled.id: 'events/fugiram.png',
    Events.rift.id: 'events/fendaReal.png',
    Events.transmission.id: 'events/transmissao.png',
  };

  static const nodes = <NodeType, String>{
    NodeType.battle: 'icons/enemy.png',
    NodeType.event: 'icons/event.png',
    NodeType.elite: 'icons/elite.png',
    NodeType.rest: 'icons/fogueira.png',
    NodeType.shop: 'icons/credit.png',
    NodeType.boss: 'icons/boss.png',
  };

  /// Map art of each boss, by the boss itself; bosses without one show the
  /// boss node icon.
  static final bosses = <EnemyDef, String>{};

  static Set<String> get all => {
    player,
    credits,
    muzzle,
    chipFrame,
    chipIncFrame,
    chipRaroFrame,
    chipFrameUpgraded,
    chipIncFrameUpgraded,
    chipRaroFrameUpgraded,
    shot,
    shot2,
    spear,
    c4,
    ...lobs.values,
    ...thrown.values,
    ...enemyLobs.values,
    rune,
    explosion,
    slash,
    slashH,
    cut,
    smoke,
    energyShield,
    frontShield,
    attackSign,
    deckIcon,
    pauseIcon,
    parryIcon,
    guardIcon,
    anchorIcon,
    cardIcon,
    titleFx,
    battleBackground,
    battleBackdrop,
    battleBackdrop2,
    battleBackdrop3,
    ...enemies.values,
    ...obstacles.values,
    ...chips.values,
    ...held.values,
    ...panels.values,
    panel2,
    panel3,
    ...panelFrames.values,
    ...statuses.values,
    ...relics.values,
    relicPlaceholder,
    ...events.values,
    ...nodes.values,
    ...bosses.values,
  };
}

/// Every sprite of the game, loaded once by [StarCopGame.onLoad]. Flutter
/// widgets draw them too (see `SheetSprite`).
class GameSprites {
  GameSprites._(this._images, this._barrelTips, this._columnTops);

  /// Loads every file, calling [onProgress] with the share done (0 to 1)
  /// after each one.
  static Future<GameSprites> load(
    Images images, {
    void Function(double done)? onProgress,
  }) async {
    final paths = SpriteFiles.all.toList();
    final loaded = <String, Image>{};
    for (final path in paths) {
      loaded[path] = await images.load(path);
      onProgress?.call(loaded.length / paths.length);
    }
    final tips = <String, Vector2>{
      for (final path in SpriteFiles.guns.values)
        path: ?await _findBarrelTip(loaded[path]!),
      for (final path in SpriteFiles.enemies.values.toSet())
        path:
            ?(SpriteFiles.enemyGunTips[path] ??
            await _findEnemyGunTip(loaded[path]!)),
    };
    final tops = <Image, List<int>>{
      for (final path in {...SpriteFiles.enemies.values, SpriteFiles._fallback})
        loaded[path]!: ?await _findColumnTops(loaded[path]!),
    };
    return GameSprites._(loaded, tips, tops);
  }

  /// The topmost opaque row of each column of [image] (its height for an
  /// empty column), so [opaqueTop] can tell where any frame's art starts.
  static Future<List<int>?> _findColumnTops(Image image) async {
    final data = await image.toByteData();
    if (data == null) return null;
    return [
      for (var x = 0; x < image.width; x++)
        () {
          for (var y = 0; y < image.height; y++) {
            if (data.getUint8((y * image.width + x) * 4 + 3) > 0) return y;
          }
          return image.height;
        }(),
    ];
  }

  /// The leftmost column of an enemy's attack frame (the second one, if
  /// the strip has it), on the middle of the opaque rows there: enemies
  /// face left, so that is the tip of what they shoot with. Read from the
  /// art, like [_findBarrelTip]. Null for an empty frame.
  static Future<Vector2?> _findEnemyGunTip(Image image) async {
    final data = await image.toByteData();
    if (data == null) return null;
    final size = image.height;
    final left = image.width >= 2 * size ? size : 0;
    for (var x = 0; x < size; x++) {
      final rows = [
        for (var y = 0; y < size; y++)
          if (data.getUint8((y * image.width + left + x) * 4 + 3) > 0) y,
      ];
      if (rows.isNotEmpty) {
        return Vector2(
          x.toDouble(),
          ((rows.first + rows.last) ~/ 2).toDouble(),
        );
      }
    }
    return null;
  }

  /// The pixel just past the gun's rightmost column, on the middle of the
  /// opaque rows there: where the flash comes out. Read from the art, so
  /// a new gun needs no numbers. Null for an empty image.
  static Future<Vector2?> _findBarrelTip(Image image) async {
    final data = await image.toByteData();
    if (data == null) return null;
    for (var x = image.width - 1; x >= 0; x--) {
      final rows = [
        for (var y = 0; y < image.height; y++)
          // Alpha is the 4th byte of each RGBA pixel.
          if (data.getUint8((y * image.width + x) * 4 + 3) > 0) y,
      ];
      if (rows.isNotEmpty) {
        return Vector2(x + 1, ((rows.first + rows.last) ~/ 2).toDouble());
      }
    }
    return null;
  }

  final Map<String, Image> _images;

  /// Barrel tip of each gun file, in its art pixels.
  final Map<String, Vector2> _barrelTips;

  /// Topmost opaque row per column of each enemy file.
  final Map<Image, List<int>> _columnTops;

  /// The first row of [sprite]'s frame with any opaque pixel, in its art
  /// pixels from the frame's top; null when its file was not scanned (only
  /// enemies are) or the frame is empty.
  double? opaqueTop(Sprite sprite) {
    final tops = _columnTops[sprite.image];
    if (tops == null) return null;
    final left = sprite.srcPosition.x.toInt();
    final right = (left + sprite.srcSize.x.toInt()).clamp(0, tops.length);
    var top = sprite.image.height;
    for (var x = left; x < right; x++) {
      if (tops[x] < top) top = tops[x];
    }
    final row = top - sprite.srcPosition.y;
    return row >= 0 && row < sprite.srcSize.y ? row : null;
  }

  Sprite _file(String path) => Sprite(_images[path]!);

  Sprite _frame(String path, int index, double size, {sizeY = 0}) => Sprite(
    _images[path]!,
    srcPosition: Vector2(index * size, 0),
    srcSize: Vector2(size, sizeY > 0 ? sizeY : size),
  );

  double sizeY = 0;
  late final Sprite playerIdle = _frame(SpriteFiles.player, 0, 24);
  late final Sprite playerAttack = _frame(SpriteFiles.player, 1, 24);
  late final Sprite playerMelee = _frame(SpriteFiles.player, 2, 24);
  late final Sprite playerOmbrada = _frame(SpriteFiles.player, 3, 24);
  late final Sprite playerConsumo = _frame(SpriteFiles.player, 4, 24);
  late final Sprite playerMelee2 = _frame(SpriteFiles.player, 5, 24);

  /// The player's frame while using a chip of [pose]. The switch is
  /// exhaustive, so a new [ChipPose] won't compile until it gets a frame
  /// here.
  Sprite playerPose(ChipPose pose) => switch (pose) {
    ChipPose.shoot => playerAttack,
    ChipPose.melee || ChipPose.toss => playerMelee,
    ChipPose.melee2 || ChipPose.toss2 => playerMelee2,
    ChipPose.ombrada => playerOmbrada,
    ChipPose.consumo => playerConsumo,
  };

  /// Muzzle flash, drawn in front of the player while shooting, at the
  /// Drone's barrel and at an enemy's gun: square frames side by side
  /// (3 of 8x8), played once per shot (see [muzzleFrame]).
  late final List<Sprite> muzzle = _sheet(SpriteFiles.muzzle);

  /// The [muzzle] frame [elapsed] ticks into a flash that lasts [duration]
  /// ticks: the frames split the flash evenly, the last one holds.
  Sprite muzzleFrame(int elapsed, int duration) =>
      muzzle[(elapsed * muzzle.length ~/ duration).clamp(0, muzzle.length - 1)];

  /// Cropped to the coin: the file has a lot of empty border.
  late final Sprite credits = Sprite(
    _images[SpriteFiles.credits]!,
    srcPosition: Vector2(0, 0),
    srcSize: Vector2(16, 16),
  );

  /// Moving shot, 2 frames looped.
  late final List<Sprite> shot = [
    for (var i = 0; i < 2; i++) _frame(SpriteFiles.shot, i, 16),
  ];

  /// [shot] for enemies in act 2.
  late final List<Sprite> shot2 = [
    for (var i = 0; i < 2; i++) _frame(SpriteFiles.shot2, i, 16),
  ];
  late final Sprite spear = _file(SpriteFiles.spear);
  late final Sprite missile = _file(SpriteFiles.missile);
  late final Sprite c4 = _file(SpriteFiles.c4);
  late final Sprite ball = _file(SpriteFiles.ball);
  late final Sprite chipFrame = _file(SpriteFiles.chipFrame);
  late final Sprite chipIncFrame = _file(SpriteFiles.chipIncFrame);
  late final Sprite chipRaroFrame = _file(SpriteFiles.chipRaroFrame);
  late final Sprite chipFrameUpgraded = _file(SpriteFiles.chipFrameUpgraded);
  late final Sprite chipIncFrameUpgraded = _file(
    SpriteFiles.chipIncFrameUpgraded,
  );
  late final Sprite chipRaroFrameUpgraded = _file(
    SpriteFiles.chipRaroFrameUpgraded,
  );
  late final Sprite pickaxe = _file(SpriteFiles.pickaxe);
  late final Sprite molotov = _file(SpriteFiles.molotov);

  String _lobFile(Lob lob, ChipDef? chip, EnemyDef? enemy) =>
      SpriteFiles.thrown[chip?.id] ??
      SpriteFiles.enemyLobs[enemy] ??
      SpriteFiles.lobs[lob] ??
      SpriteFiles.ball;

  /// What flies along the arc of [lob]: the art of the card the player
  /// threw it with ([chip]) or of the [enemy] that threw it, if it has
  /// one, or the lob's own. The first frame of a strip (the TNT's stick).
  Sprite lobbed(Lob lob, {ChipDef? chip, EnemyDef? enemy}) =>
      _sheet(_lobFile(lob, chip, enemy)).first;

  /// Whether [lobbed] spins in flight; a [Lob.rocket] points along its
  /// arc instead.
  bool tumbles(Lob lob, {ChipDef? chip, EnemyDef? enemy}) =>
      lob != Lob.rocket &&
      !SpriteFiles.upright.contains(_lobFile(lob, chip, enemy));
  late final List<Sprite> rune = [
    for (var i = 0; i < 2; i++) _frame(SpriteFiles.rune, i, 16),
  ];
  late final Sprite deckIcon = _file(SpriteFiles.deckIcon);
  late final Sprite pauseIcon = _file(SpriteFiles.pauseIcon);
  late final Sprite parryIcon = _file(SpriteFiles.parryIcon);
  late final Sprite guardIcon = _file(SpriteFiles.guardIcon);
  late final Sprite anchorIcon = _file(SpriteFiles.anchorIcon);
  late final Sprite cardIcon = _file(SpriteFiles.cardIcon);
  late final List<Sprite> titleFx = _sheet(SpriteFiles.titleFx);
  late final Image battleBackground = _images[SpriteFiles.battleBackground]!;
  late final Sprite battleBackdrop = _file(SpriteFiles.battleBackdrop);
  late final Sprite battleBackdrop2 = _file(SpriteFiles.battleBackdrop2);
  late final Sprite battleBackdrop3 = _file(SpriteFiles.battleBackdrop3);

  /// Hits and area attacks, 4 frames played once.
  /// Energy shield loop; frame size read from the file's height.
  late final List<Sprite> attackSign = [
    for (var i = 0; i < 2; i++) _frame(SpriteFiles.attackSign, i, 16),
  ];

  late final List<Sprite> energyShield = () {
    final image = _images[SpriteFiles.energyShield]!;
    final size = image.height.toDouble();
    return [
      for (var i = 0; i < image.width ~/ image.height; i++)
        _frame(SpriteFiles.energyShield, i, size),
    ];
  }();

  late final List<Sprite> frontShield = [
    for (var i = 0; i < 4; i++)
      Sprite(
        _images[SpriteFiles.frontShield]!,
        srcPosition: Vector2(i * 8, 0),
        srcSize: Vector2(8, 24),
      ),
  ];

  late final List<Sprite> slash = [
    for (var i = 0; i < 4; i++) _frame(SpriteFiles.slash, i, 48),
  ];
  late final List<Sprite> slashH = [
    for (var i = 0; i < 4; i++) _frame(SpriteFiles.slashH, i, 40),
  ];
  late final List<Sprite> cut = [
    for (var i = 0; i < 4; i++) _frame(SpriteFiles.cut, i, 16),
  ];

  /// The middle 16x24 of the slash: a Foice cut.
  // late final Sprite cut = Sprite(
  //   _images[SpriteFiles.slash]!,
  //   srcPosition: Vector2(0, 12),
  //   srcSize: Vector2(16, 24),
  // );

  late final List<Sprite> smoke = [
    for (var i = 0; i < 2; i++) _frame(SpriteFiles.smoke, i, 16),
  ];

  late final List<Sprite> explosion = [
    for (var i = 0; i < 4; i++) _frame(SpriteFiles.explosion, i, 16),
  ];

  /// [def]'s idle frame, or its attack frame when [attacking]; for
  /// [SpriteFiles.stageStrips], the frame of [stage].
  Sprite enemy(
    EnemyDef def, {
    bool attacking = false,
    int stage = 0,
    int pose = 0,
  }) {
    final path = SpriteFiles.enemies[def] ?? SpriteFiles._fallback;
    final image = _images[path]!;
    final frame = image.height.toDouble();
    final frames = image.width ~/ image.height;
    if (SpriteFiles.poseStrips.contains(def)) {
      return _frame(path, pose % frames, frame);
    }
    if (SpriteFiles.stageStrips.contains(def)) {
      return _frame(path, stage.clamp(0, frames - 1), frame);
    }
    // Single-frame art (the Portal) has no attack frame.
    return _frame(path, attacking && frames > 1 ? 1 : 0, frame);
  }

  /// Frames of an obstacle, looped: a sheet of square frames as tall as
  /// the file (the Drone flies in 2). A Fire turret (Torre Incendiária) is
  /// drawn with its card's art and a Holograma as the idle player.
  List<Sprite> obstacleFrames(ObstacleKind kind, {el.Element? element}) =>
      switch (kind) {
        ObstacleKind.decoy => [playerIdle],
        ObstacleKind.turret when element == el.Element.fire => [
          chip(Chips.fireTurret),
        ],
        _ => _sheet(SpriteFiles.obstacles[kind]!),
      };

  Sprite obstacle(ObstacleKind kind, {el.Element? element}) =>
      obstacleFrames(kind, element: element).first;

  final _sheets = <String, List<Sprite>>{};

  List<Sprite> _sheet(String path) => _sheets.putIfAbsent(path, () {
    final image = _images[path]!;
    final size = image.height.toDouble();
    return [
      for (var i = 0; i < image.width ~/ image.height; i++)
        _frame(path, i, size),
    ];
  });

  Sprite chip(ChipDef def) =>
      _file(SpriteFiles.chips[def.id] ?? SpriteFiles.chips[Chips.shot.id]!);

  Sprite rarityCard(Rarity rarity) => switch (rarity) {
    Rarity.common => chipFrame,
    Rarity.uncommon => chipIncFrame,
    Rarity.rare => chipRaroFrame,
  };

  Sprite rarityCardEvo(Rarity rarity) => switch (rarity) {
    Rarity.common => chipFrameUpgraded,
    Rarity.uncommon => chipIncFrameUpgraded,
    Rarity.rare => chipRaroFrameUpgraded,
  };

  /// What the player holds while using [def]: a melee weapon, a gun, or
  /// null for cards used bare-handed. Whether the pose has a fist for it
  /// is `PlayerAttackArt`'s call.
  Sprite? held(ChipDef def) => switch (SpriteFiles.held[def.id]) {
    final path? => _file(path),
    null => null,
  };

  /// Where [def]'s gun fires from, in the gun's art pixels; null when the
  /// card holds no gun.
  Vector2? barrelTip(ChipDef def) => _barrelTips[SpriteFiles.guns[def.id]];

  /// Where [def] fires its shots from, in its frame's art pixels: the left
  /// edge of its gun's tip (see [_findEnemyGunTip]).
  Vector2? enemyGunTip(EnemyDef def) =>
      _barrelTips[SpriteFiles.enemies[def] ?? SpriteFiles._fallback];

  /// Where [def] throws its lobs from, in its frame's art pixels; null to
  /// throw from the center of its panel (see [SpriteFiles.enemyLobOrigins]).
  Vector2? enemyLobOrigin(EnemyDef def) =>
      SpriteFiles.enemyLobOrigins[SpriteFiles.enemies[def] ??
          SpriteFiles._fallback];

  Sprite panel(PanelState state) => _file(SpriteFiles.panels[state]!);
  late final Sprite panel2 = _file(SpriteFiles.panel2);
  late final Sprite panel3 = _file(SpriteFiles.panel3);

  Sprite panelFrame(Team side) => _file(SpriteFiles.panelFrames[side]!);

  Sprite status(Status status) => _file(SpriteFiles.statuses[status]!);

  Sprite relic(RelicDef relic) =>
      _file(SpriteFiles.relics[relic.id] ?? SpriteFiles.relicPlaceholder);

  Sprite? event(EventDef event) => switch (SpriteFiles.events[event.id]) {
    final path? => _file(path),
    null => null,
  };

  Sprite node(NodeType type) => _file(SpriteFiles.nodes[type]!);

  Sprite bossNode(EnemyDef boss) =>
      _file(SpriteFiles.bosses[boss] ?? SpriteFiles.nodes[NodeType.boss]!);
}
