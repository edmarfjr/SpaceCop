// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'StarCop\'s Raid';

  @override
  String get commonBack => 'Volver';

  @override
  String get commonContinue => 'Continuar';

  @override
  String get commonManual => 'Manual';

  @override
  String get commonSettings => 'Ajustes';

  @override
  String get commonMainMenu => 'Menú principal';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsSound => 'SONIDO';

  @override
  String get settingsMusic => 'Música';

  @override
  String get settingsEffects => 'Efectos';

  @override
  String get settingsAudio => 'Audio';

  @override
  String get settingsOn => 'Activado';

  @override
  String get settingsOff => 'Silencio';

  @override
  String get settingsLanguage => 'IDIOMA';

  @override
  String get settingsLanguageHint => 'Los textos cambian al instante.';

  @override
  String settingsVolume(int percent) {
    return '$percent%';
  }

  @override
  String get pauseTitle => 'PAUSA';

  @override
  String pauseTime(String time) {
    return 'Tiempo $time';
  }

  @override
  String get pauseViewDeck => 'Ver mazo';

  @override
  String get pauseAbandon => 'Abandonar partida';

  @override
  String get abandonTitle => '¿ABANDONAR PARTIDA?';

  @override
  String get abandonBody => 'La partida termina aquí, como una derrota.';

  @override
  String get abandonConfirm => 'Abandonar';

  @override
  String get deckTabDraw => 'Robo';

  @override
  String get deckTabHand => 'Mano';

  @override
  String get deckTabDiscard => 'Descarte';

  @override
  String get deckTabAll => 'Mazo';

  @override
  String deckTab(String tab, int count) {
    return '$tab $count';
  }

  @override
  String get deckEmpty => 'Ninguna carta aquí · toca para cerrar';

  @override
  String deckHintRun(int count) {
    return 'Mazo ($count) · toca una carta para verla · fuera para cerrar';
  }

  @override
  String get deckHintBattle =>
      'Toca una carta para verla · fuera de las pestañas para cerrar';

  @override
  String get enemyMobileCannonName => 'Cañón Móvil';

  @override
  String get enemyRootName => 'Raíz';

  @override
  String get enemyBubblerName => 'Burbujeador';

  @override
  String get enemyCannonName => 'Cañón Fijo';

  @override
  String get enemyBruteName => 'Matón Bruto';

  @override
  String get enemyDiggerName => 'Matón Ingeniero';

  @override
  String get enemyPrismName => 'Matón Infiltrado';

  @override
  String get enemyLavaGuardName => 'Artillería Autónoma';

  @override
  String get enemyColossusName => 'Coloso Sísmico';

  @override
  String get enemyColossusFistName => 'Puño';

  @override
  String get enemyMaestroName => 'Maestro Elemental';

  @override
  String get enemyNoteName => 'Nota';

  @override
  String get enemyGruntGunName => 'Matón Tirador';

  @override
  String get enemyGruntDuckName => 'Matón Tirador Agachado';

  @override
  String get enemyGruntMeleeName => 'Matón Cuerpo a Cuerpo';

  @override
  String get enemyGruntGrenadeName => 'Matón Granadero';

  @override
  String get enemyGruntArtilleryName => 'Matón de Artillería';

  @override
  String get enemySentryName => 'Torreta';

  @override
  String get enemyRoosterName => 'TecnoCocó';

  @override
  String get enemyTwoHeadName => 'Matón de Dos Cabezas';

  @override
  String get enemyTankName => 'Tanque de Guerra';

  @override
  String get enemyColonelName => 'Coronel';

  @override
  String get enemyColonelGuardName => 'Guardaespaldas';

  @override
  String get enemyArgosName => 'ARGOS';

  @override
  String get enemyArgosTurretName => 'Torre de Defensa';

  @override
  String get enemyEtWarriorName => 'Nativo Guerrero';

  @override
  String get enemyEtGunnerName => 'Nativo Tirador';

  @override
  String get enemyEtTrapName => 'Bestia Emboscadora';

  @override
  String get enemyEtShamanName => 'Nativo Chamán';

  @override
  String get enemyEnergySphereName => 'Esfera de Energía';

  @override
  String get enemyEtRiderName => 'Nativo Montado';

  @override
  String get enemyEtShieldBearerName => 'Nativo Escudero';

  @override
  String get enemyEtHealerName => 'Nativo Curandero';

  @override
  String get enemySentinelName => 'Centinela Ancestral';

  @override
  String get enemyScarabName => 'Escarabajo Mecánico';

  @override
  String get enemyLeaperName => 'Bestia Saltadora';

  @override
  String get enemyLaserDroneName => 'Dron Láser';

  @override
  String get enemyRuinGolemName => 'Gólem de las Ruinas';

  @override
  String get enemyEtChampionName => 'Nativo Campeón';

  @override
  String get enemyPriestessName => 'Sacerdotisa Nativa';

  @override
  String get enemyPortalName => 'Portal Ancestral';

  @override
  String get enemyTribeKingName => 'Rey de la Tribu';

  @override
  String get enemyTotemName => 'Tótem Ancestral';

  @override
  String get enemyHighPriestName => 'Sacerdote del Dios Serpiente';

  @override
  String get enemySerpentName => 'Serpiente Ancestral';

  @override
  String get enemySerpentBodyName => 'Cuerpo de la Serpiente';

  @override
  String get enemySerpentTailName => 'Cola de la Serpiente';

  @override
  String get enemyVoidEyeName => 'Ojo del Abismo';

  @override
  String get enemyHemisphereName => 'Hemisferio';

  @override
  String get enemyShadowGunName => 'Sombra Tiradora';

  @override
  String get enemyShadowFlyName => 'Sombra Alada';

  @override
  String get enemyShadowJumperName => 'Sombra Saltadora';

  @override
  String get enemyShadowNestName => 'Nido de Sombras';

  @override
  String get enemyShadowTickName => 'Garrapata de Sombra';

  @override
  String get enemyPredatorName => 'Sombra Depredadora';

  @override
  String get enemyStalkerName => 'Sombra Acechante';

  @override
  String get enemyKindMachine => 'Máquina';

  @override
  String get enemyKindOrganic => 'Orgánico';

  @override
  String get enemyKindEthereal => 'Etéreo';

  @override
  String get elementNeutral => 'Neutro';

  @override
  String get elementFire => 'Fuego';

  @override
  String get elementAqua => 'Aqua';

  @override
  String get elementElec => 'Eléctrico';

  @override
  String get elementWood => 'Madera';

  @override
  String get bestiaryTierCommon => 'Común';

  @override
  String get bestiaryTierElite => 'Élite';

  @override
  String get bestiaryTierBoss => 'Jefe';

  @override
  String get bestiaryGruntGunDesc => 'Matón armado con un rifle de asalto.';

  @override
  String get bestiaryGruntDuckDesc =>
      'Se queda agachado en posición disparando ráfagas.';

  @override
  String get bestiaryGruntMeleeDesc => 'Entrenado en combate cuerpo a cuerpo.';

  @override
  String get bestiaryGruntGrenadeDesc =>
      'Granadero, usa granadas incendiarias.';

  @override
  String get bestiaryGruntArtilleryDesc => 'Opera un mortero.';

  @override
  String get bestiarySentryDesc => 'Torreta retráctil.';

  @override
  String get bestiaryRoosterDesc => 'Gallo cíborg, embiste rápidamente.';

  @override
  String get bestiaryBruteDesc =>
      'Usa un escudo frontal y está armado con una escopeta. Espera a que lo baje para atacar, o atácalo por los flancos.';

  @override
  String get bestiaryDiggerDesc => 'Ingeniero especialista en túneles.';

  @override
  String get bestiaryPrismDesc =>
      'Armado con una subametralladora; siempre va en pareja.';

  @override
  String get bestiaryLavaGuardDesc =>
      'Pieza de artillería automática que dispara morteros y granadas incendiarias.';

  @override
  String get bestiaryTwoHeadDesc =>
      'Aberración creada en laboratorio, armada con una subametralladora y granadas.';

  @override
  String get bestiaryTankDesc =>
      'Tanque de guerra ligero modelo TAURUS-RTX74, armado con lanzamisiles y ametralladora.';

  @override
  String get bestiaryColonelDesc =>
      'Comandante táctico de toda la operación, siempre acompañado de guardaespaldas.';

  @override
  String get bestiaryArgosDesc =>
      'Mainframe central de la base. Tiene una IA autónoma.';

  @override
  String get bestiaryEtWarriorDesc =>
      'Nativo armado con una especie de arma de asta, muy ágil.';

  @override
  String get bestiaryEtGunnerDesc =>
      'Nativo armado con una especie de cañón improvisado, muy ágil.';

  @override
  String get bestiaryEtTrapDesc =>
      'Criatura que acecha bajo tierra; hay que atraerla para dejarla expuesta.';

  @override
  String get bestiaryEtShamanDesc =>
      'Especie de chamán de los nativos, crea esferas de energía.';

  @override
  String get bestiaryEtShieldBearerDesc =>
      'Nativo con una especie de escudo de energía frontal rudimentario; suele proteger a otros.';

  @override
  String get bestiaryEtHealerDesc =>
      'Especie de curandero de los nativos, elimínalo primero.';

  @override
  String get bestiarySentinelDesc =>
      'Antigua arma de defensa automática de las ruinas, dispara fuego de barrido.';

  @override
  String get bestiaryScarabDesc =>
      'Especie de dron explosivo, se mueve en enjambres.';

  @override
  String get bestiaryLeaperDesc => 'Bestia nativa que ataca con largos saltos.';

  @override
  String get bestiaryLaserDroneDesc =>
      'Dron de vigilancia de las ruinas. Muy ágil, fija tu panel y dispara un láser (15).';

  @override
  String get bestiaryEtRiderDesc =>
      'Nativo que monta una bestia de carga, cuidado con sus embestidas.';

  @override
  String get bestiaryRuinGolemDesc =>
      'Antiguo constructo de las ruinas, demuele todo a su alrededor.';

  @override
  String get bestiaryEtChampionDesc =>
      'Guerrero veterano de la tribu. Alterna un corte que alcanza 2 paneles en línea y otro que barre la columna entera (25).';

  @override
  String get bestiaryPriestessDesc =>
      'Sacerdotisa de los nativos, crea ilusiones y se mezcla entre ellas.';

  @override
  String get bestiaryPortalDesc =>
      'Antigua tecnología de portales presente en las ruinas, usada por los nativos.';

  @override
  String get bestiaryTribeKingDesc =>
      'Líder tribal de los nativos. Sus tótems de energía lo mantienen invulnerable.';

  @override
  String get bestiaryHighPriestDesc =>
      'Sumo sacerdote de los nativos, interrumpe su ritual antes de que se complete.';

  @override
  String get bestiarySerpentDesc =>
      'Antiguo constructo que acecha en las ruinas, venerado como dios por los nativos.';

  @override
  String get bestiaryShadowGunDesc =>
      'Ser que dispara algún tipo de proyectil de energía oscura.';

  @override
  String get bestiaryShadowFlyDesc =>
      'Ser flotante que parece desaparecer y dispara esferas de energía oscura.';

  @override
  String get bestiaryShadowJumperDesc =>
      'Bestia depredadora que se materializa en el momento del ataque.';

  @override
  String get bestiaryShadowNestDesc => 'Nido de criaturas nefastas.';

  @override
  String get bestiaryPredatorDesc =>
      'Depredador que desaparece en las sombras y reaparece para dar un golpe certero; atráelo a una trampa.';

  @override
  String get bestiaryStalkerDesc => 'Ataca con una ráfaga de energía oscura.';

  @override
  String get bestiaryVoidEyeDesc =>
      'Al partirse, suelta Hemisferios y es invulnerable.';

  @override
  String get rarityCommon => 'Común';

  @override
  String get rarityUncommon => 'Poco común';

  @override
  String get rarityRare => 'Raro';

  @override
  String get familyProjectile => 'Proyectil';

  @override
  String get familyExplosive => 'Explosivo';

  @override
  String get familyEnergy => 'Energía';

  @override
  String get familyMelee => 'Cuerpo a cuerpo';

  @override
  String get familyEquipment => 'Equipo';

  @override
  String get familyConsumable => 'Consumible';

  @override
  String get familyTactical => 'Táctico';

  @override
  String get deckTestName => 'prueba y animación';

  @override
  String get deckTestTagline => 'Probar animaciones de las cartas.';

  @override
  String get deckStandardName => 'Kit Estándar';

  @override
  String get deckStandardTagline =>
      'Ve equipada y preparada para cualquier desafío.';

  @override
  String get deckProjectileName => 'Proyectiles';

  @override
  String get deckProjectileTagline =>
      'Armada hasta los dientes. Enfrenta a tus enemigos con puro poder de fuego.';

  @override
  String get deckMeleeName => 'Cuerpo a cuerpo';

  @override
  String get deckMeleeTagline =>
      'Domina el combate cuerpo a cuerpo. Enfrenta a tus enemigos cara a cara.';

  @override
  String get deckEnergyName => 'Energía';

  @override
  String get deckEnergyTagline =>
      'Usando las armas más avanzadas. Causa daño en área e incapacita a tus enemigos.';

  @override
  String get deckExplosiveName => 'Explosivos';

  @override
  String get deckExplosiveTagline =>
      'Especialízate en explosivos. Haz volar tus problemas por los aires.';

  @override
  String get cardViewCancel => 'Cancelar';

  @override
  String get chipShotName => 'Disparo Rápido';

  @override
  String get chipShotDesc => 'Dispara un proyectil.';

  @override
  String get chipCannonName => 'Disparo Apuntado';

  @override
  String get chipCannonDesc => 'Dispara un proyectil.';

  @override
  String get chipSmgName => 'SMG';

  @override
  String get chipSmgDesc => 'Ráfaga de 3 tiros.';

  @override
  String get chipShotgunName => 'Escopeta';

  @override
  String get chipShotgunDesc => 'Golpea al objetivo y al panel de atrás.';

  @override
  String get chipVShotName => 'Plasma';

  @override
  String get chipVShotDesc => 'Golpea al objetivo y las diagonales tras él.';

  @override
  String get chipMeltaName => 'Melta';

  @override
  String get chipMeltaDesc => 'Golpea toda la fila frente a ti.';

  @override
  String get chipMissileName => 'Misil';

  @override
  String get chipMissileDesc =>
      'Explota en cruz en el primer objetivo de la fila.';

  @override
  String get chipBatonName => 'Porra';

  @override
  String get chipBatonDesc => 'Golpe frontal que aturde por 3 s.';

  @override
  String get chipSwordName => 'Espada';

  @override
  String get chipSwordDesc => 'Golpea la columna de enfrente.';

  @override
  String get chipShoulderBashName => 'Embestida';

  @override
  String get chipShoulderBashDesc => 'Golpe frontal que empuja al objetivo.';

  @override
  String get chipEnergyWhipName => 'Látigo de Energía';

  @override
  String get chipEnergyWhipDesc =>
      'Golpea los 2 paneles de enfrente y jala a quien esté en el segundo.';

  @override
  String get chipSeismicHammerName => 'Martillo Sísmico';

  @override
  String get chipSeismicHammerDesc => 'Golpea el panel de enfrente y lo rompe.';

  @override
  String get chipGrenadeName => 'Granada';

  @override
  String get chipGrenadeDesc => 'Lanza al 3.er panel de enfrente. Un solo uso.';

  @override
  String get chipIncendiaryGrenadeName => 'Granada Incendiaria';

  @override
  String get chipIncendiaryGrenadeDesc =>
      'Lanza al 3.er panel de enfrente: el centro se vuelve Lava. Un solo uso.';

  @override
  String get chipSmokeGrenadeName => 'Granada de Humo';

  @override
  String get chipSmokeGrenadeDesc =>
      'Lanza al 3.er panel de enfrente: deja Humo. Un solo uso.';

  @override
  String get chipStunGrenadeName => 'Granada Aturdidora';

  @override
  String get chipStunGrenadeDesc =>
      'Lanza al 3.er panel de enfrente: aturde. Un solo uso.';

  @override
  String get chipRecoverName => 'Primeros Auxilios';

  @override
  String get chipRecoverDesc => 'Recupera 10 de vida. Un solo uso.';

  @override
  String get chipAtkBoostName => 'Bala Hueca';

  @override
  String get chipAtkBoostDesc => 'El próximo ataque causa +10 de daño.';

  @override
  String get chipEnergyDrinkName => 'Energizante';

  @override
  String get chipEnergyDrinkDesc => '+2 de Energía este turno.';

  @override
  String get chipEnergyTankName => 'Tanque de Energía';

  @override
  String get chipEnergyTankDesc =>
      '+1 de Energía máx. hasta el fin del combate. Un solo uso.';

  @override
  String get chipPowerGeneratorName => 'Generador de Energía';

  @override
  String get chipPowerGeneratorDesc =>
      'La carga se llena 20% más rápido hasta el fin del combate. Un solo uso.';

  @override
  String get chipCrackerName => 'Rompedor';

  @override
  String get chipCrackerDesc => 'Proyectil que rompe el panel del objetivo.';

  @override
  String get chipBubblePushName => 'Cañón de Agua';

  @override
  String get chipBubblePushDesc => 'Moja y empuja al objetivo.';

  @override
  String get chipCrossFlameName => 'Llama Cruzada';

  @override
  String get chipCrossFlameDesc =>
      'Lanzada al primer enemigo de la fila, sobre obstáculos: explota en cruz.';

  @override
  String get chipThunderLanceName => 'Lanza Trueno';

  @override
  String get chipThunderLanceDesc =>
      'Golpea las 3 columnas enemigas de tu fila.';

  @override
  String get chipBarrierName => 'Escudo de Energía';

  @override
  String get chipBarrierDesc => 'Anula el próximo daño. Dura hasta 5 s.';

  @override
  String get chipMirrorName => 'Escudo Reflector';

  @override
  String get chipMirrorDesc =>
      'Escudo en tu panel por 5 s: devuelve los tiros enemigos con el doble de daño.';

  @override
  String get chipSeedGrassName => 'Sembrar Hierba';

  @override
  String get chipSeedGrassDesc => 'Tus paneles se vuelven Hierba por 15 s.';

  @override
  String get chipAreaStealName => 'Avance';

  @override
  String get chipAreaStealDesc =>
      'Roba una columna enemiga, causa 5 de daño y empuja a quien esté allí.';

  @override
  String get chipBarricadeName => 'Barricada';

  @override
  String get chipBarricadeDesc =>
      'Barricada de 40 HP frente a ti. Bloquea tiros enemigos.';

  @override
  String get chipMineName => 'Mina';

  @override
  String get chipMineDesc => 'Mina oculta en el lado enemigo: 40 de daño.';

  @override
  String get chipTurretName => 'Dron';

  @override
  String get chipTurretDesc =>
      'Dron de 30 HP que dispara 5 de daño por segundo durante 10 s.';

  @override
  String get chipHookName => 'Gancho';

  @override
  String get chipHookDesc =>
      'Jala al primer objetivo de la fila hacia el frente y lo aturde.';

  @override
  String get chipCryoGrenadeName => 'Criogranada';

  @override
  String get chipCryoGrenadeDesc =>
      'Lanza al 3.er panel de enfrente: moja y el centro se congela. Un solo uso.';

  @override
  String get chipEmpName => 'Pulso EMP';

  @override
  String get chipEmpDesc =>
      'Lanza al 3.er panel de enfrente: derriba escudos. Un solo uso.';

  @override
  String get chipNeuralVineName => 'Vid Neural';

  @override
  String get chipNeuralVineDesc => 'Proyectil que enraíza al objetivo por 3 s.';

  @override
  String get chipLaserSightName => 'Mira Láser';

  @override
  String get chipLaserSightDesc => 'Marca al primer objetivo de la fila.';

  @override
  String get chipOverchargeName => 'Sobrecarga';

  @override
  String get chipOverchargeDesc =>
      'La próxima carta de Ataque cuenta 2 veces en la cadena.';

  @override
  String get chipTractorBeamName => 'Rayo Tractor';

  @override
  String get chipTractorBeamDesc =>
      'Jala 1 panel a todos los enemigos de la fila.';

  @override
  String get chipTeslaCoilName => 'Bobina Tesla';

  @override
  String get chipTeslaCoilDesc =>
      'Bobina de 30 HP al frente: causa 5 de daño de energía.';

  @override
  String get chipOverclockName => 'Overclock';

  @override
  String get chipOverclockDesc =>
      'La próxima carta se usa 2 veces. Un solo uso.';

  @override
  String get chipSniperName => 'Rifle de Precisión';

  @override
  String get chipSniperDesc =>
      'Dispara un proyectil; +15 si el objetivo está en la columna del fondo.';

  @override
  String get chipIncendiaryRoundName => 'Bala Incendiaria';

  @override
  String get chipIncendiaryRoundDesc =>
      'Dispara un proyectil que incendia al objetivo.';

  @override
  String get chipPiercingShotName => 'Disparo Perforante';

  @override
  String get chipPiercingShotDesc =>
      'Dispara un proyectil que atraviesa objetivos.';

  @override
  String get chipTranqDartName => 'Dardo Tranquilizante';

  @override
  String get chipTranqDartDesc =>
      'Dispara un proyectil que aturde al objetivo.';

  @override
  String get chipFragGrenadeName => 'Granada Frag.';

  @override
  String get chipFragGrenadeDesc =>
      'Lanza al 3.er panel de enfrente: explota en un cuadrado 3x3. Un solo uso.';

  @override
  String get chipMortarName => 'Mortero';

  @override
  String get chipMortarDesc => 'Bombardea la columna del fondo. Un solo uso.';

  @override
  String get chipFissureBombName => 'Bomba de Fisura';

  @override
  String get chipFissureBombDesc =>
      'Ataca el 3er panel al frente: agrieta la columna. Uso único.';

  @override
  String get chipFusionLaserName => 'Láser de Fusión';

  @override
  String get chipFusionLaserDesc =>
      'Láser que atraviesa toda la fila; el panel del primer objetivo se vuelve Lava.';

  @override
  String get chipFreezeRayName => 'Rayo Congelante';

  @override
  String get chipFreezeRayDesc =>
      'Rayo que moja al objetivo y congela su panel';

  @override
  String get chipSteadyBeamName => 'Haz Continuo';

  @override
  String get chipSteadyBeamDesc => 'Haz continuo de energía.';

  @override
  String get chipDaggerName => 'Daga';

  @override
  String get chipDaggerDesc => 'Golpe frontal.';

  @override
  String get chipThermalBladeName => 'Hoja Térmica';

  @override
  String get chipThermalBladeDesc =>
      'Golpea la columna al frente e incendia a los objetivos.';

  @override
  String get chipScytheName => 'Guadaña';

  @override
  String get chipScytheDesc => 'Golpea los 2 paneles diagonales al frente.';

  @override
  String get chipHydraulicFistName => 'Puño Hidráulico';

  @override
  String get chipHydraulicFistDesc =>
      'Golpe frontal que empuja al objetivo 3 paneles.';

  @override
  String get chipFireTurretName => 'Torre Incendiaria';

  @override
  String get chipFireTurretDesc =>
      'Torre de 30 HP que causa 5 de daño cada 2 s durante 10 s; incendia a los objetivos.';

  @override
  String get chipMinefieldName => 'Campo Minado';

  @override
  String get chipMinefieldDesc =>
      '2 minas ocultas en el lado enemigo: 25 de daño cada una.';

  @override
  String get chipStimulantName => 'Estimulante';

  @override
  String get chipStimulantDesc => '+3 de Energía este turno. Uso único.';

  @override
  String get chipSpecialAmmoName => 'Munición Especial';

  @override
  String get chipSpecialAmmoDesc =>
      'Tus cartas de Proyectil causan +3 de daño hasta el fin del combate. Uso único.';

  @override
  String get chipCombatScanName => 'Análisis de Combate';

  @override
  String get chipCombatScanDesc =>
      'Marca a todos los enemigos por 3 s: cada impacto causa +5.';

  @override
  String get chipJammerName => 'Interferencia';

  @override
  String get chipJammerDesc => 'Aturde a todos los enemigos por 3 s.';

  @override
  String get chipDashName => 'Embestida';

  @override
  String get chipDashDesc =>
      'Avanza hasta el frente de tu lado y golpea el panel al frente.';

  @override
  String get chipMedicDroneName => 'Dron Médico';

  @override
  String get chipMedicDroneDesc =>
      'Dron de 20 HP que cura 2 de vida por segundo durante 8 s.';

  @override
  String get chipDomeGeneratorName => 'Generador de Domo';

  @override
  String get chipDomeGeneratorDesc =>
      'Anula los 3 próximos daños. Dura hasta 10 s.';

  @override
  String get chipRepairKitName => 'Kit de Reparación';

  @override
  String get chipRepairKitDesc =>
      'Recupera 5 de vida y quita los estados negativos. Uso único.';

  @override
  String get chipNanobotsName => 'Nanobots';

  @override
  String get chipNanobotsDesc =>
      'Regenera 1 de vida por segundo durante 15 s. Uso único.';

  @override
  String get chipTacticalReloadName => 'Recarga Táctica';

  @override
  String get chipTacticalReloadDesc => 'Roba 2 cartas (máximo 7 cartas).';

  @override
  String get chipResonanceName => 'Pulso Resonante';

  @override
  String get chipResonanceDesc =>
      'Proyectil de energía: daño extra según la posición en la cadena.';

  @override
  String get chipWildcardName => 'Comodín';

  @override
  String get chipWildcardDesc =>
      'La próxima carta de Ataque cuenta como de la familia de la cadena actual.';

  @override
  String get chipAdrenalineName => 'Adrenalina';

  @override
  String get chipAdrenalineDesc =>
      'Los 3 próximos ataques causan +5 de daño. Uso único.';

  @override
  String get chipRicochetName => 'Rebote';

  @override
  String get chipRicochetDesc =>
      'Dispara un proyectil que rebota en un objetivo aleatorio.';

  @override
  String get chipVoltaicArcName => 'Arco Voltaico';

  @override
  String get chipVoltaicArcDesc =>
      'Proyectil de energía que salta a un enemigo adyacente al objetivo';

  @override
  String get chipHomingRocketName => 'Cohete Teledirigido';

  @override
  String get chipHomingRocketDesc =>
      'Impacta al objetivo con menos vida; explota en cruz. Uso único.';

  @override
  String get chipC4Name => 'Carga C4';

  @override
  String get chipC4Desc =>
      'Se pega al primer enemigo de la fila y explota en cruz 3 s después. Uso único.';

  @override
  String get chipTntName => 'TNT';

  @override
  String get chipTntDesc =>
      'Lanza TNT al 3er panel al frente, que explota 2 s después. Uso único.';

  @override
  String get chipAssistedAimName => 'Puntería Asistida';

  @override
  String get chipAssistedAimDesc =>
      'El próximo disparo impacta al objetivo con menos vida, en cualquier fila.';

  @override
  String get chipHologramName => 'Holograma';

  @override
  String get chipHologramDesc =>
      'Señuelo de 40 HP en tu panel por 5 s: atrae enemigos.';

  @override
  String get chipSpearName => 'Lanza';

  @override
  String get chipSpearDesc =>
      'Lanza que empuja al objetivo y se clava en el suelo bloqueando movimientos enemigos.';

  @override
  String get chipEnergyCannonName => 'Cañón de brazo';

  @override
  String get chipEnergyCannonDesc => 'Proyectil de energía.';

  @override
  String get chipPolearmName => 'Arma de Asta';

  @override
  String get chipPolearmDesc =>
      'Golpea los 2 paneles al frente y empuja al objetivo en el segundo panel.';

  @override
  String get chipBugName => 'Bug';

  @override
  String get chipBugDesc => 'No hace nada.';

  @override
  String get chipWhisperName => 'Susurro';

  @override
  String get chipWhisperDesc => 'Al robarla, te causa 2 de daño.';

  @override
  String get chipExecutionShotName => 'Disparo de Ejecución';

  @override
  String get chipExecutionShotDesc =>
      'Dispara un proyectil; +20 de daño si el objetivo tiene menos del 30% de vida.';

  @override
  String get chipStackingRoundName => 'Disparo Continuo';

  @override
  String get chipStackingRoundDesc =>
      'Dispara un proyectil. +5 de daño en todas las copias de esta carta.';

  @override
  String get chipStaticDischargeName => 'Descarga Estática';

  @override
  String get chipStaticDischargeDesc =>
      'Dispara un proyectil de energía; si el objetivo está Mojado, aturde por 1 s.';

  @override
  String get chipConductorName => 'Conductor';

  @override
  String get chipConductorDesc =>
      'Proyectil de energía; si el objetivo está Mojado, salta a todos los objetivos mojados.';

  @override
  String get chipQuantumAnchorName => 'Anclaje Cuántico';

  @override
  String get chipQuantumAnchorDesc =>
      'Dispara un proyectil de energía; un objetivo Etéreo impactado se vuelve sólido por 3 s.';

  @override
  String get chipNetworkSurgeName => 'Sobrecarga de Red';

  @override
  String get chipNetworkSurgeDesc =>
      'Impacta a todas las Máquinas de la arena.';

  @override
  String get chipSweepLaserName => 'Láser de Barrido';

  @override
  String get chipSweepLaserDesc =>
      'Dispara láseres a los primeros objetivos de las 3 filas.';

  @override
  String get chipDetonatorName => 'Detonador';

  @override
  String get chipDetonatorDesc =>
      'Cada enemigo Quemando recibe el daño de la carta y deja de quemar.';

  @override
  String get chipGravityGrenadeName => 'Granada Grav.';

  @override
  String get chipGravityGrenadeDesc =>
      'Ataca el 3er panel al frente: atrae a los objetivos al centro. Uso único.';

  @override
  String get chipParryName => 'Parar';

  @override
  String get chipParryDesc =>
      'Por 3 s, para todo ataque y contraataca al primer enemigo de tu fila.';

  @override
  String get chipAcrobaticLeapName => 'Salto Acrobático';

  @override
  String get chipAcrobaticLeapDesc =>
      'Golpea el panel al frente y retrocede 1 panel.';

  @override
  String get chipVampireBladeName => 'Hoja Vampírica';

  @override
  String get chipVampireBladeDesc =>
      'Golpe frontal que cura la mitad del daño causado.';

  @override
  String get chipAmmoKitName => 'Kit de Munición';

  @override
  String get chipAmmoKitDesc =>
      'Pone 2 Disparos Rápidos en tu mano, en este combate. Uso único.';

  @override
  String get chipRecycleCapsuleName => 'Reciclaje';

  @override
  String get chipRecycleCapsuleDesc =>
      'La última carta usada vuelve del descarte a la mano. Uso único.';

  @override
  String get chipReserveBatteryName => 'Batería de Reserva';

  @override
  String get chipReserveBatteryDesc =>
      'La Energía que sobre este turno pasa al siguiente. Uso único.';

  @override
  String get chipStabilizerName => 'Estabilizador';

  @override
  String get chipStabilizerDesc =>
      'Las cartas de la próxima mano cuestan 1 menos. Uso único.';

  @override
  String get chipEmergencySyringeName => 'Jeringa de Emergencia';

  @override
  String get chipEmergencySyringeDesc =>
      'Cura 25 de vida si tienes menos del 30% de vida; si no, cura 5. Uso único.';

  @override
  String get chipFreezeSprayName => 'Nitrógeno Líq.';

  @override
  String get chipFreezeSprayDesc => 'Los paneles frente a ti se congelan.';

  @override
  String get chipRepairPlatformName => 'Plataforma de Reparación';

  @override
  String get chipRepairPlatformDesc => 'Restaura los paneles de tu lado.';

  @override
  String get chipChargePadName => 'Placa de Recarga';

  @override
  String get chipChargePadDesc =>
      'Tu panel llena la carga 50% más rápido mientras estés en él, por 10 s.';

  @override
  String get chipRetreatOrderName => 'Intimidar';

  @override
  String get chipRetreatOrderDesc =>
      'Empuja a todos los enemigos 1 panel hacia atrás.';

  @override
  String get chipPatternReadingName => 'Lectura de Patrón';

  @override
  String get chipPatternReadingDesc => 'Por 5 s, recibes la mitad del daño.';

  @override
  String get chipSmgUpDesc => 'Ráfaga de 4 disparos.';

  @override
  String get chipBatonUpDesc => 'Golpea la columna al frente y aturde por 4 s.';

  @override
  String get chipStunGrenadeUpDesc =>
      'Ataca el 3er panel al frente: aturde por 4 s. Uso único.';

  @override
  String get chipSmokeGrenadeUpDesc =>
      'Ataca el 3er panel al frente: deja Humo por 15 s. Uso único.';

  @override
  String get chipRecoverUpDesc => 'Recupera 15 de vida. Uso único.';

  @override
  String get chipAtkBoostUpDesc => 'El próximo ataque causa +20 de daño.';

  @override
  String get chipPowerGeneratorUpDesc =>
      'La carga se llena 30% más rápido hasta el fin del combate. Uso único.';

  @override
  String get chipBubblePushUpDesc => 'Moja y empuja al objetivo 2 paneles.';

  @override
  String get chipBarrierUpDesc => 'Anula el próximo daño. Dura hasta 8 s.';

  @override
  String get chipMirrorUpDesc =>
      'Escudo en tu panel por 8 s: devuelve los disparos enemigos con el doble de daño.';

  @override
  String get chipAreaStealUpDesc =>
      'Roba una columna enemiga, causa 10 de daño y empuja a quien esté allí.';

  @override
  String get chipBarricadeUpDesc =>
      'Barricada de 60 HP frente a ti. Bloquea disparos enemigos.';

  @override
  String get chipMineUpDesc => 'Mina oculta en el lado enemigo: 60 de daño.';

  @override
  String get chipTurretUpDesc =>
      'Dron de 30 HP que dispara 5 de daño por segundo durante 15 s.';

  @override
  String get chipLaserSightUpDesc =>
      'Marca al primer objetivo de la fila por 8 s.';

  @override
  String get chipTractorBeamUpDesc =>
      'Atrae 2 paneles a todos los enemigos de la fila.';

  @override
  String get chipTeslaCoilUpDesc =>
      'Bobina de 30 HP al frente: causa 5 de daño de energía por 12 s.';

  @override
  String get chipTranqDartUpDesc =>
      'Dispara un proyectil que aturde al objetivo por 4 s.';

  @override
  String get chipFireTurretUpDesc =>
      'Torre de 30 HP que causa 5 de daño cada 2 s durante 15 s; incendia a los objetivos.';

  @override
  String get chipMinefieldUpDesc =>
      '3 minas ocultas en el lado enemigo: 25 de daño cada una.';

  @override
  String get chipStimulantUpDesc => '+4 de Energía este turno. Uso único.';

  @override
  String get chipSpecialAmmoUpDesc =>
      'Tus cartas de Proyectil causan +5 de daño hasta el fin del combate. Uso único.';

  @override
  String get chipCombatScanUpDesc =>
      'Marca a todos los enemigos por 5 s: cada impacto causa +5.';

  @override
  String get chipMedicDroneUpDesc =>
      'Dron de 20 HP que cura 2 de vida por segundo durante 12 s.';

  @override
  String get chipDomeGeneratorUpDesc =>
      'Anula los 4 próximos daños. Dura hasta 10 s.';

  @override
  String get chipRepairKitUpDesc =>
      'Recupera 10 de vida y quita los estados negativos. Uso único.';

  @override
  String get chipNanobotsUpDesc =>
      'Regenera 1 de vida por segundo durante 20 s. Uso único.';

  @override
  String get chipStackingRoundUpDesc =>
      'Dispara un proyectil. +8 de daño en todas las copias de esta carta.';

  @override
  String get chipAmmoKitUpDesc =>
      'Pone 3 Disparos Rápidos en tu mano, en este combate. Uso único.';

  @override
  String get chipEmergencySyringeUpDesc =>
      'Cura 35 de vida si tienes menos del 30% de vida; si no, cura 8. Uso único.';

  @override
  String get chipChargePadUpDesc =>
      'Tu panel llena la carga 50% más rápido mientras estés en él, por 15 s.';

  @override
  String get chipPatternReadingUpDesc => 'Por 8 s, recibes la mitad del daño.';

  @override
  String get chipHologramUpDesc =>
      'Señuelo de 40 HP en tu panel por 8 s: atrae enemigos.';

  @override
  String get chipAssistedAimUpDesc =>
      'Los 2 próximos disparos impactan al objetivo con menos vida, en cualquier fila.';

  @override
  String get chipAdrenalineUpDesc =>
      'Los 3 próximos ataques causan +8 de daño. Uso único.';

  @override
  String get eventLeave => 'Salir';

  @override
  String get eventChooseRelic => 'Elige una reliquia';

  @override
  String get eventChooseCard => 'Elige una carta';

  @override
  String get eventChooseSecondCard => 'Elige la segunda carta';

  @override
  String get eventChooseUpgrade => 'Elige la carta a mejorar';

  @override
  String eventNoticeFound(String name) {
    return 'Encontraste: $name';
  }

  @override
  String eventNoticeTake(String name) {
    return 'Te llevas: $name';
  }

  @override
  String eventNoticeReceive(String name) {
    return 'Recibes: $name';
  }

  @override
  String eventNoticeAltarGrants(String name) {
    return 'El altar te concede: $name';
  }

  @override
  String eventNoticeBecame(String from, String to) {
    return '$from se convirtió en $to';
  }

  @override
  String eventAnd(String first, String second) {
    return '$first y $second';
  }

  @override
  String eventLoseHp(int hp) {
    return '-$hp HP';
  }

  @override
  String eventLoseMaxHp(int hp) {
    return '-$hp de HP máximo';
  }

  @override
  String eventGainMaxHp(int hp) {
    return '+$hp de HP máximo';
  }

  @override
  String eventHealHp(int hp) {
    return 'Recupera $hp HP';
  }

  @override
  String eventGainCredits(int amount) {
    return '+$amount Créditos';
  }

  @override
  String eventCredits(int amount) {
    return '$amount Créditos';
  }

  @override
  String eventRelicOrCredits(String relic, int credits) {
    return '$relic (o +$credits Créditos)';
  }

  @override
  String eventGetCard(String card) {
    return 'Recibe la carta $card';
  }

  @override
  String eventGetOneCard(String card) {
    return 'Recibe 1 $card';
  }

  @override
  String get eventRemoveCard => 'Quita 1 carta';

  @override
  String get eventRemoveUpTo2 => 'Quita hasta 2 cartas';

  @override
  String get eventUpgradeCard => 'Mejora 1 carta';

  @override
  String get eventRelicOf2 => '1 reliquia entre 2';

  @override
  String get eventRareRelic => '1 reliquia Rara';

  @override
  String get eventRareCardOf3 => '1 carta Rara entre 3';

  @override
  String get eventStunNextFight =>
      'En el próximo combate, los enemigos empiezan aturdidos por 2 s';

  @override
  String get eventOptHack => 'Hackear';

  @override
  String get eventArmoryTitle => 'Arsenal Desprotegido';

  @override
  String get eventArmoryBody =>
      'Un depósito de armas de la organización, con el guardia dormitando.';

  @override
  String get eventArmoryOptLoot => 'Saquear el arsenal';

  @override
  String get eventArmoryOptLootCost => '-10 HP (suena la alarma)';

  @override
  String get eventArmoryOptLootReward => '1 carta de ataque entre 3';

  @override
  String get eventArmoryChooseWeapon => 'Elige un arma';

  @override
  String get eventArmoryOptDismantle => 'Desmontar un arma';

  @override
  String get eventArmoryOptSneak => 'Escabullirte';

  @override
  String get eventInformantTitle => 'Celda del Informante';

  @override
  String get eventInformantBody =>
      'Un prisionero te hace señas desde la celda: dice que conoce los secretos de la base.';

  @override
  String get eventInformantOptFree => 'Liberar al informante';

  @override
  String get eventInformantOptFreeCost =>
      'Combate contra los guardias, sin carta de recompensa';

  @override
  String get eventInformantOptInterrogate => 'Interrogar';

  @override
  String get eventInformantOptIgnore => 'Ignorar';

  @override
  String get eventTerminalTitle => 'Terminal de Seguridad';

  @override
  String get eventTerminalBody =>
      'Una terminal de seguridad, con sesión abierta y nadie cerca.';

  @override
  String get eventTerminalOptHackCost => '50%: la alarma llama a una élite';

  @override
  String get eventTerminalOptHackReward => '50%: +75 Créditos';

  @override
  String get eventTerminalHacked => 'Acceso concedido: +75 Créditos';

  @override
  String get eventTerminalOptCopy => 'Copiar los archivos';

  @override
  String get eventTerminalOptCopyCost => '-1 de Energía base';

  @override
  String get eventTerminalOptCopyReward => '1 reliquia de combate';

  @override
  String get eventTerminalOptShutDown => 'Apagar la terminal';

  @override
  String get eventVaultTitle => 'Bóveda de la Organización';

  @override
  String get eventVaultBody =>
      'La bóveda donde la pandilla guarda el dinero sucio.';

  @override
  String get eventVaultOptForce => 'Abrir a la fuerza';

  @override
  String get eventVaultOptBlow => 'Usar un explosivo';

  @override
  String get eventVaultOptBlowCost => 'Gasta 1 Misil o Mina del mazo';

  @override
  String get eventVaultOptLeave => 'Dejar la bóveda';

  @override
  String get eventRangeTitle => 'Campo de Tiro';

  @override
  String get eventRangeBody =>
      'El campo de tiro donde entrenan los matones. Ahora está vacío.';

  @override
  String get eventRangeOptPractice => 'Entrenar la puntería';

  @override
  String get eventRangeOptPracticeReward => 'Mejora 1 carta de ataque';

  @override
  String get eventRangeOptHard => 'Entrenamiento intenso';

  @override
  String get eventRangeOptHardReward => 'Mejora 2 cartas de ataque';

  @override
  String get eventRangeOptWatch => 'Solo observar';

  @override
  String get eventAgentTitle => 'Agente Infiltrada';

  @override
  String get eventAgentBody =>
      'Una colega de la policía, disfrazada de matón, te lleva a un rincón.';

  @override
  String get eventAgentOptGear => 'Tomar su equipo';

  @override
  String get eventAgentOptCover => 'Pedir cobertura';

  @override
  String get eventAgentOptCoverReward => 'Recupera 30% del HP y mejora 1 carta';

  @override
  String get eventAgentOptSendAway => 'Mandarla a irse de ahí';

  @override
  String get eventAgentOptSendAwayReward => '1 carta Rara aleatoria';

  @override
  String get eventClinicTitle => 'Enfermería Clandestina';

  @override
  String get eventClinicBody =>
      'La enfermería de la organización, con una cámara médica aún encendida.';

  @override
  String get eventClinicOptChamber => 'Usar la cámara médica';

  @override
  String eventClinicOptChamberCost(String card) {
    return 'Recibe la carta $card (efecto secundario)';
  }

  @override
  String get eventClinicOptSupplies => 'Robar suministros';

  @override
  String eventClinicOptSuppliesReward(String card) {
    return '2 $card';
  }

  @override
  String get eventClinicOptImplant => 'Instalar un implante';

  @override
  String get eventClinicOptImplantReward => '+1 de Energía base';

  @override
  String get eventHangarTitle => 'Hangar de Contrabando';

  @override
  String get eventHangarBody =>
      'Cajas de contrabando apiladas junto a una nave de carga.';

  @override
  String get eventHangarOptBox => 'Abrir una caja misteriosa';

  @override
  String eventHangarOptBoxReward(String card) {
    return '50%: 1 reliquia; 50%: la carta $card';
  }

  @override
  String eventHangarBoxJunk(String card) {
    return 'La caja solo tenía chatarra: recibes $card';
  }

  @override
  String eventHangarBoxRelic(String name) {
    return 'Dentro de la caja: $name';
  }

  @override
  String get eventHangarOptTrade => 'Intercambiar mercancía';

  @override
  String get eventHangarOptTradeCost => '1 carta Común o Poco común';

  @override
  String get eventHangarOptTradeReward => '1 carta aleatoria de mayor rareza';

  @override
  String get eventShredderTitle => 'Trituradora de Pruebas';

  @override
  String get eventShredderBody =>
      'La pandilla tritura aquí todo lo que pudiera incriminarla.';

  @override
  String get eventShredderOptShred => 'Destruir archivos';

  @override
  String eventShredderOptShredCost(int hp) {
    return '-$hp HP por carta';
  }

  @override
  String eventShredderMore(int hp) {
    return '¿Destruir 1 carta más? (-$hp HP)';
  }

  @override
  String get eventShredderOptRecover => 'Recuperar un documento';

  @override
  String get eventShredderOptRecoverReward => '1 carta aleatoria de costo 2';

  @override
  String eventShredderRecovered(String name) {
    return 'Recuperaste: $name';
  }

  @override
  String get eventMessHallTitle => 'Comedor de los Matones';

  @override
  String get eventMessHallBody =>
      'Los matones comen distraídos, de espaldas a la puerta.';

  @override
  String get eventMessHallOptSabotage => 'Sabotear la comida';

  @override
  String get eventMessHallOptAmbush => 'Atacar por sorpresa';

  @override
  String get eventMessHallOptAmbushCost =>
      'Combate contra una élite, sin carta de recompensa';

  @override
  String get eventMessHallOptAmbushReward => '1 reliquia entre 2 + 50 Créditos';

  @override
  String get eventMuralTitle => 'Mural de los Ancestros';

  @override
  String get eventMuralBody =>
      'Una pared entera grabada con la historia de la civilización antigua.';

  @override
  String get eventMuralOptDecipher => 'Descifrar';

  @override
  String get eventMuralOptDecipherReward => '1 carta de Energía de 3';

  @override
  String get eventMuralChooseEnergy => 'Elige una carta de Energía';

  @override
  String get eventMuralOptCopy => 'Copiar los símbolos';

  @override
  String eventMuralKnown(int credits) {
    return 'Ya entiendes los símbolos: +$credits Créditos';
  }

  @override
  String get eventAltarTitle => 'Altar de la Ofrenda';

  @override
  String get eventAltarBody =>
      'Un pedestal con la marca de una mano. La inscripción exige un tributo.';

  @override
  String get eventAltarOptBlood => 'Ofrecer sangre';

  @override
  String get eventAltarOptCard => 'Ofrecer una carta';

  @override
  String get eventAltarOptCardReward => 'Mejora otra carta';

  @override
  String get eventFountainTitle => 'Fuente Luminosa';

  @override
  String get eventFountainBody =>
      'Un líquido brillante que los nativos beben en sus rituales.';

  @override
  String get eventFountainOptDrink => 'Beber';

  @override
  String eventFountainOptDrinkCost(String card) {
    return 'Recibes la carta $card (alucinación)';
  }

  @override
  String get eventFountainOptDrinkReward => 'Recupera todo el HP';

  @override
  String get eventFountainOptFlask => 'Llenar un frasco';

  @override
  String get eventFountainOptFlaskReward => '1 carta Consumible Rara';

  @override
  String get eventNestTitle => 'Nido del Escarabajo';

  @override
  String get eventNestBody =>
      'Mecanismos antiguos zumban en una cámara llena de capullos de metal.';

  @override
  String get eventNestOptDisarm => 'Desactivar el nido';

  @override
  String get eventNestOptDisarmCost =>
      'Lucha contra 3 Escarabajos, sin carta de recompensa';

  @override
  String eventNestWon(int credits) {
    return 'Piezas valiosas en el nido: +$credits Créditos';
  }

  @override
  String get eventNestOptGrab => 'Arrancar una pieza';

  @override
  String eventNestSpareCoil(int credits) {
    return 'Una bobina repetida: +$credits Créditos';
  }

  @override
  String eventNestRipped(String name) {
    return 'Arrancaste: $name';
  }

  @override
  String get eventPrisonerTitle => 'Prisionero de la Tribu';

  @override
  String get eventPrisonerBody =>
      'Un nativo de otra tribu, atrapado en una jaula de energía, pide ayuda.';

  @override
  String get eventPrisonerOptFree => 'Liberar';

  @override
  String eventPrisonerOptFreeCost(int hp) {
    return '-$hp HP (la jaula electrocuta)';
  }

  @override
  String get eventPrisonerOptTrade => 'Intercambiar información';

  @override
  String get eventPrisonerOptLeave => 'Dejarlo';

  @override
  String get eventStasisTitle => 'Cámara de Estasis';

  @override
  String get eventStasisBody =>
      'Una cápsula antigua, aún encendida, guarda un equipo intacto.';

  @override
  String get eventStasisOptForce => 'Abrir a la fuerza';

  @override
  String get eventStasisOptForceCost =>
      'Lucha contra 2 Centinelas, sin carta de recompensa';

  @override
  String eventStasisOptHackCost(int hp) {
    return '50%: -$hp HP';
  }

  @override
  String get eventStasisOptHackReward => '50%: 1 reliquia';

  @override
  String eventStasisShock(int hp) {
    return 'La cápsula te electrocuta: -$hp HP';
  }

  @override
  String eventStasisOpen(String name) {
    return 'La cápsula se abre: $name';
  }

  @override
  String get eventFeastTitle => 'Fiesta de la Cosecha';

  @override
  String get eventFeastBody =>
      'La tribu baila alrededor de una hoguera, distraída con el ritual.';

  @override
  String get eventFeastOptLoot => 'Saquear';

  @override
  String eventFeastOptLootReward(int credits) {
    return '+$credits Créditos y 1 carta Común de 3';
  }

  @override
  String get eventFeastOptDance => 'Unirse al baile';

  @override
  String eventFeastOptDanceReward(int energy) {
    return 'Recupera 30% del HP; +$energy de Energía en la próxima lucha';
  }

  @override
  String get eventFeastOptSabotage => 'Sabotear';

  @override
  String get eventForgeTitle => 'Forja Ancestral';

  @override
  String get eventForgeBody =>
      'Un yunque de plasma que aún funciona tras milenios.';

  @override
  String get eventForgeOptForge => 'Forjar';

  @override
  String get eventForgeOptForgeReward => 'Mejora 2 cartas';

  @override
  String get eventForgeOptSmelt => 'Fundir';

  @override
  String get eventForgeOptSmeltCost => 'Elimina hasta 2 cartas de Proyectil';

  @override
  String get eventForgeOptSmeltReward => '1 carta Cuerpo a cuerpo Poco común';

  @override
  String get eventForgeChooseSecond => 'Elige el segundo Proyectil';

  @override
  String get eventForgeChooseWeapon => 'Elige un arma forjada';

  @override
  String get eventOracleTitle => 'Oráculo del Tótem';

  @override
  String get eventOracleBody =>
      'Un tótem habla con voz metálica. Los nativos creen que es un dios.';

  @override
  String get eventOracleOptAsk => 'Preguntar por el futuro';

  @override
  String get eventOracleOptAskReward => '1 carta de 3';

  @override
  String get eventOracleOptDestroy => 'Destruir el tótem';

  @override
  String get eventOracleOptDestroyCost =>
      'Lucha contra los guardianes, sin carta de recompensa';

  @override
  String get eventOracleOptKneel => 'Arrodillarse';

  @override
  String get eventBridgeTitle => 'Puente Roto';

  @override
  String get eventBridgeBody =>
      'Una pasarela sobre el abismo, con paneles sueltos e inestables.';

  @override
  String get eventBridgeOptJump => 'Saltar';

  @override
  String eventBridgeOptJumpCost(int hp) {
    return '30%: caes y pierdes $hp HP';
  }

  @override
  String eventBridgeOptJumpReward(int credits) {
    return '70%: +$credits Créditos y 1 carta';
  }

  @override
  String eventBridgeFell(int hp) {
    return 'Resbalas y caes: -$hp HP';
  }

  @override
  String eventBridgeCrossed(int credits, String card) {
    return 'Al otro lado: +$credits Créditos y $card';
  }

  @override
  String get eventBridgeOptBuild => 'Construir con cartas';

  @override
  String get eventBridgeMore => '¿Usar 1 carta más?';

  @override
  String get eventArchiveTitle => 'Archivo de los Últimos Días';

  @override
  String get eventArchiveBody =>
      'Pantallas holográficas reproducen la última transmisión de la civilización: gritos, y una forma que ninguna cámara logra enfocar.';

  @override
  String get eventArchiveOptWatch => 'Ver hasta el final';

  @override
  String get eventArchiveOptCopy => 'Copiar los datos';

  @override
  String get eventArchiveOptOff => 'Apagar';

  @override
  String get eventFledTitle => 'Los Que Huyeron';

  @override
  String get eventFledBody =>
      'Cientos de nativos petrificados en plena carrera, todos mirando al mismo punto detrás de ti.';

  @override
  String get eventFledOptSearch => 'Registrar los cuerpos';

  @override
  String get eventFledOptSearchCost =>
      '50%: lucha contra los Ecos, sin carta de recompensa';

  @override
  String get eventFledOptSearchReward => '1 reliquia';

  @override
  String eventFledOnBodies(String name) {
    return 'En los cuerpos: $name';
  }

  @override
  String get eventFledOptFollow => 'Seguir su mirada';

  @override
  String get eventSleeperTitle => 'Cámara del Sueño Eterno';

  @override
  String get eventSleeperBody =>
      'Algo duerme, atado con cadenas del tamaño de edificios. Las cadenas están agrietadas.';

  @override
  String get eventSleeperOptChains => 'Reforzar las cadenas';

  @override
  String get eventSleeperOptChainsCost => 'Elimina 2 cartas';

  @override
  String eventSleeperOptChainsReward(int percent) {
    return 'El jefe del acto empieza con -$percent% de HP';
  }

  @override
  String get eventSleeperChooseSecond => 'Elige la segunda carta a eliminar';

  @override
  String get eventSleeperOptLink => 'Robar un eslabón';

  @override
  String eventSleeperSpareLink(int credits) {
    return 'Un eslabón repetido: +$credits Créditos';
  }

  @override
  String get eventSleeperOptTiptoe => 'Salir de puntillas';

  @override
  String get eventWhisperTitle => 'Susurro en la Oscuridad';

  @override
  String get eventWhisperBody =>
      'Una voz sin boca promete poder. Sabe tu nombre y el número de tu placa.';

  @override
  String get eventWhisperOptPact => 'Aceptar el pacto';

  @override
  String get eventWhisperOptPactCost => 'Recibes 2 Susurros';

  @override
  String get eventWhisperOptPactReward =>
      'Mejora todas las cartas de una familia';

  @override
  String get eventWhisperChooseFamily => 'Elige una familia';

  @override
  String eventWhisperFamilyDescription(String family) {
    return 'Mejora todas las cartas de $family';
  }

  @override
  String get eventWhisperOptAnswer => 'Responder con orden de arresto';

  @override
  String get eventWhisperOptAnswerCost =>
      'Lucha contra un élite, sin la recompensa habitual';

  @override
  String get eventWhisperOptEars => 'Taparte los oídos';

  @override
  String get eventLibraryTitle => 'Biblioteca Viva';

  @override
  String get eventLibraryBody =>
      'Libros de carne y metal que se reescriben mientras lees.';

  @override
  String get eventLibraryOptRead => 'Leer un libro';

  @override
  String get eventLibraryOptReadReward =>
      'Una carta se vuelve otra de la misma rareza, ya mejorada';

  @override
  String get eventLibraryOptBurn => 'Quemar la biblioteca';

  @override
  String eventLibraryOptBurnReward(String bug, String whisper) {
    return 'Elimina todas las cartas $bug y $whisper';
  }

  @override
  String get eventMirrorTitle => 'Espejo Equivocado';

  @override
  String get eventMirrorBody =>
      'Tu reflejo se mueve medio segundo tarde. Luego, medio segundo antes.';

  @override
  String get eventMirrorOptTouch => 'Tocar el espejo';

  @override
  String get eventMirrorOptTouchReward => 'Duplica 1 carta';

  @override
  String eventMirrorTwo(String name) {
    return 'Ahora tienes dos: $name';
  }

  @override
  String get eventMirrorOptBreak => 'Romper el espejo';

  @override
  String get eventMirrorOptBreakCost =>
      'Lucha contra tu Reflejo, sin la recompensa habitual';

  @override
  String get eventMirrorOptBreakReward => '2 cartas Poco comunes';

  @override
  String eventMirrorWon(String cards) {
    return 'Del espejo: $cards';
  }

  @override
  String get eventMirrorOptTurn => 'Darle la espalda';

  @override
  String get eventSurvivorTitle => 'Último Superviviente';

  @override
  String get eventSurvivorBody =>
      'Un nativo ancianísimo, medio fundido en la pared, aún vivo y lúcido.';

  @override
  String get eventSurvivorOptStory => 'Escuchar la historia';

  @override
  String eventSurvivorOptStoryReward(int battles) {
    return 'Recupera 50% del HP; +1 de Energía en las próximas $battles luchas';
  }

  @override
  String get eventSurvivorOptMercy => 'Dar un final misericordioso';

  @override
  String get eventNamelessTitle => 'Altar del Innombrable';

  @override
  String get eventNamelessBody =>
      'Un altar sin inscripción alguna. Todas las demás salas apuntan hacia aquí.';

  @override
  String get eventNamelessOptMaxHp => 'Ofrecer HP máximo';

  @override
  String get eventNamelessOptMaxHpReward => '1 reliquia de jefe de 3';

  @override
  String get eventNamelessOptBadge => 'Ofrecer la placa';

  @override
  String get eventNamelessOptBadgeCost => 'Pierdes todos los Créditos';

  @override
  String get eventNamelessOptBadgeReward => '2 reliquias Raras';

  @override
  String get eventNamelessOptDesecrate => 'Profanar';

  @override
  String get eventNamelessOptDesecrateCost =>
      'Lucha contra los Acólitos, sin carta de recompensa';

  @override
  String get eventRiftTitle => 'Grieta en lo Real';

  @override
  String get eventRiftBody =>
      'Una grieta en el aire. Al otro lado, la misma sala, con otra versión de ti ya muerta.';

  @override
  String get eventRiftOptGear => 'Tomar su equipo';

  @override
  String get eventRiftOptGearReward => '1 carta y 1 reliquia aleatorias';

  @override
  String get eventRiftOptClose => 'Cerrar la grieta';

  @override
  String get eventTransmissionTitle => 'Transmisión a la Base';

  @override
  String get eventTransmissionBody =>
      'Un terminal de comunicación aún funciona. Puedes pedir refuerzos, o avisar a la galaxia.';

  @override
  String get eventTransmissionOptSupplies => 'Pedir suministros';

  @override
  String eventTransmissionOptSuppliesReward(int credits) {
    return '+$credits Créditos; 1 artículo gratis en la próxima tienda';
  }

  @override
  String get eventTransmissionOptAlert => 'Enviar la alerta';

  @override
  String get eventTransmissionOptAlertReward =>
      'Empieza la lucha contra el jefe del acto con Escudo de Energía';

  @override
  String get eventTransmissionOptNoRisk => 'No arriesgar';

  @override
  String get manualPrev => '< Anterior';

  @override
  String get manualNext => 'Siguiente >';

  @override
  String get manualIndex => 'Índice';

  @override
  String get manualBossTag => 'Jefe';

  @override
  String manualEnemyStats(int hp, String kind) {
    return 'HP $hp · $kind';
  }

  @override
  String get manualMissionTitle => 'La misión';

  @override
  String get manualMissionIntro =>
      'Eres una *policía espacial*. Sin compañero y sin refuerzos, vas a atender un aviso en un remoto planeta...';

  @override
  String get manualMissionActs =>
      'Cada partida tiene *3 Actos*. En cada uno subes un mapa hasta el jefe en la cima.';

  @override
  String get manualMissionDeck =>
      'Luchas con un *mazo de cartas* que crece con cada victoria.';

  @override
  String get manualControlsTitle => 'Controles';

  @override
  String get manualControlsSwipe =>
      '*Desliza el dedo* en cualquier lugar: la policía se mueve un panel.';

  @override
  String get manualControlsDrag =>
      '*Sigue arrastrando* sin soltar para moverte más.';

  @override
  String get manualControlsTap =>
      '*Toca una carta* para usarla. *Mantenla* para leerla: el combate se pausa.';

  @override
  String get manualControlsTwoFingers =>
      'Puedes mantener pulsada una carta con un dedo y deslizar con otro.';

  @override
  String get manualControlsKeyboard =>
      'Teclado y ratón: *flechas* o *WASD* mueven. *Pasa el ratón* sobre una carta para leerla; *haz clic y suelta* encima para usarla.';

  @override
  String get manualControlsIcons =>
      'Los iconos de arriba muestran el *mazo* y *pausan*. Toca en cualquier lugar para cerrar.';

  @override
  String get manualControlsFreeze =>
      'Con cada mano nueva la batalla se *congela* hasta que actúes: planifica.';

  @override
  String get manualBattleTitle => 'La batalla';

  @override
  String get manualBattleGrid =>
      'Cuadrícula de *6×3*: 2 columnas tuyas (rojas), 2 neutrales (grises) y 2 de los enemigos (azules). Te mueves por las tuyas y las neutrales.';

  @override
  String get manualBattleFacing =>
      'La policía siempre dispara y golpea hacia la derecha.';

  @override
  String get manualBattleWarning =>
      'Los paneles en rojo y la *señal de alerta* parpadeando sobre el enemigo avisan dónde y cuándo caerá el ataque.';

  @override
  String get manualBattleTurn =>
      'Cada *10 s* se llena el medidor de turno: la mano va al descarte y robas *5 cartas*.';

  @override
  String get manualBattleEnergy =>
      'Cada mano trae *3 de Energía*. La carta cuesta el número azul; el rojo es el daño. La Energía que sobra *no se acumula*.';

  @override
  String get manualBattleSingleUse =>
      'Las cartas de *un solo uso* salen del mazo hasta el fin de la lucha.';

  @override
  String get manualChainsTitle => 'Cadenas';

  @override
  String get manualChainsRule =>
      'Cartas de la *misma familia* con hasta *2 s* entre ellas forman una cadena: la 2ª causa *×1,25*, la 3ª *×1,5* y un estado.';

  @override
  String manualChainsStatus(String family, String status) {
    return '$family: la 3ª deja al objetivo *$status*.';
  }

  @override
  String get manualChainsNeutral =>
      'Equipo, Consumible y Táctico no rompen la cadena.';

  @override
  String get manualStatusNameMarked => 'Marcado';

  @override
  String get manualStatusNameBurning => 'Quemando';

  @override
  String get manualStatusNameStunned => 'Aturdido';

  @override
  String get manualStatusNameRooted => 'Enraizado';

  @override
  String get manualFoesTitle => 'Enemigos y estados';

  @override
  String get manualFoesMachine => '*Máquina*: Proyectil -50%; Energía +100%.';

  @override
  String get manualFoesOrganic => '*Orgánico*: Proyectil +50%; Energía -50%.';

  @override
  String get manualFoesEthereal =>
      '*Etéreo*: en fase, Proyectil y Cuerpo a cuerpo lo atraviesan y Explosivo causa -50%. Se vuelve sólido al atacar, Enraizado y durante 2 s tras recibir un Explosivo.';

  @override
  String get manualFoesShields =>
      'Los escudos frontales solo detienen *disparos rectos* de frente: Cuerpo a cuerpo y Explosivo pasan. El Pulso EMP los derriba.';

  @override
  String get manualStatusBurning => '*Quemando*: 3 de daño por segundo.';

  @override
  String get manualStatusWet =>
      '*Mojado*: mitad de velocidad. Algunas cartas de choque lo aturden.';

  @override
  String get manualStatusStunned => '*Aturdido*: no se mueve ni ataca.';

  @override
  String get manualStatusRooted => '*Enraizado*: no se mueve, pero ataca.';

  @override
  String get manualStatusMarked => '*Marcado*: +5 de daño en cada impacto.';

  @override
  String get manualStatusRegen =>
      '*Regenerando*: recupera 1 de vida por segundo.';

  @override
  String get manualTerrainTitle => 'Terreno';

  @override
  String get manualTerrainCracked =>
      '*Agrietado*: quien sale de él abre un Hoyo.';

  @override
  String get manualTerrainHole => '*Hoyo*: nadie lo pisa. Los disparos pasan.';

  @override
  String get manualTerrainIce => '*Hielo*: quien lo pisa resbala.';

  @override
  String get manualTerrainGrass => '*Hierba*: cura 1 HP por segundo.';

  @override
  String get manualTerrainLava => '*Lava*: 5 de daño por segundo.';

  @override
  String get manualTerrainNormal =>
      'Los paneles vuelven a la normalidad con el tiempo.';

  @override
  String get manualTerrainBump =>
      'Chocar con alguien o con el borde: *10* de daño y 0,5 s aturdido.';

  @override
  String get manualTerrainRock => 'Chocar con una roca: *30* de daño.';

  @override
  String get manualTerrainPit =>
      'Empujado a un hoyo: *20* de daño y 1 s aturdido.';

  @override
  String get manualTerrainBarricade =>
      'La *Barricada* bloquea disparos enemigos, pero todos pasan por ella.';

  @override
  String get manualMapTitle => 'El mapa';

  @override
  String get manualMapBattle => '*Combate*: 20 Créditos y una carta.';

  @override
  String get manualMapElite =>
      '*Élite*: 40 Créditos, una carta y una reliquia.';

  @override
  String get manualMapEvent => '*Evento*: decisiones. Puede haber lucha.';

  @override
  String get manualMapRest => '*Descanso*: descansa o mejora.';

  @override
  String get manualMapShop => '*Tienda*: compra o elimina cartas.';

  @override
  String get manualMapBoss =>
      '*Jefe*: 40 Créditos, una carta rara y 1 de 3 reliquias.';

  @override
  String get manualMapFloors =>
      '16 pisos. El primero es siempre combate; el último, un descanso antes del jefe. Arrastra el mapa para verlo todo.';

  @override
  String get manualMapRewards =>
      'Tras cada victoria, elige *1 de 3 cartas* (o ninguna). Los élites dan mejores cartas; el jefe, solo raras.';

  @override
  String get manualMapBossHeal =>
      'Al empezar un nuevo acto, recuperas *75%* del HP que faltaba.';

  @override
  String get manualRestShopTitle => 'Descanso y tienda';

  @override
  String get manualRestShopRest =>
      'Descanso: *descansa* (30% del HP máximo) o *mejora* una carta, que obtiene la versión \"+\".';

  @override
  String get manualRestShopShop =>
      'Tienda: cartas por *40/65/100 C*, reliquias por *110/150/200 C* (común/poco común/rara). Eliminar una carta: *75 C*, *+25 C* por cada eliminación hecha en la partida.';

  @override
  String get manualEventsTitle => 'Eventos';

  @override
  String get manualCardsTitle => 'Cartas';

  @override
  String get manualRelicsTitle => 'Reliquias';

  @override
  String get manualEnemiesTitle => 'Enemigos';

  @override
  String manualFoesCommon(int mission) {
    return 'Acto $mission · Comunes';
  }

  @override
  String manualFoesElites(int mission) {
    return 'Acto $mission · Élites';
  }

  @override
  String manualFoesBosses(int mission) {
    return 'Acto $mission · Jefes';
  }

  @override
  String manualFoesElitesAndBoss(int mission) {
    return 'Acto $mission · Élites y jefe';
  }

  @override
  String get manualFoeGruntGun => 'Se alinea contigo y dispara (10).';

  @override
  String get manualFoeGruntDuck => 'Al fondo, ráfagas de 3 disparos de 5.';

  @override
  String get manualFoeGruntMelee =>
      'Avanza, corta y vuelve. Agrieta los paneles.';

  @override
  String get manualFoeGruntGrenade =>
      'Granada en tu panel, que se vuelve Lava.';

  @override
  String get manualFoeGruntArtillery =>
      'Misiles en tu panel. El aviso es largo.';

  @override
  String get manualFoeSentry => 'Sube del suelo, dispara a la fila y se hunde.';

  @override
  String get manualFoeRooster =>
      'Al fondo. Embiste (15) si te quedas en su fila.';

  @override
  String get manualFoeBrute => 'Escudo frontal. Embiste por tu fila.';

  @override
  String get manualFoeDigger => 'Cava, surge y perfora tu panel.';

  @override
  String get manualFoePrism => 'En pareja. Bloquea disparos fuera de la fila.';

  @override
  String get manualFoeLavaGuard => 'Esparce Lava y barre tu fila con fuego.';

  @override
  String get manualFoeTwoHead =>
      'En tu fila: ráfaga de 3. Fuera: 2 granadas de Lava.';

  @override
  String get manualFoeTank => '2 paneles. Ráfagas, morteros y embestidas.';

  @override
  String get manualFoeColonel =>
      'Con 2 Guardaespaldas. Ráfaga, tiro de precisión y molotov.';

  @override
  String get manualFoeArgos =>
      'La IA de la base. Con el núcleo abierto, Energía causa el triple.';

  @override
  String get manualFoeEtWarrior => 'Golpe de alcance 2. Luego huye.';

  @override
  String get manualFoeEtGunner => 'Dispara (10) y huye.';

  @override
  String get manualFoeEtTrap => 'Enterrado: solo Explosivo lo alcanza.';

  @override
  String get manualFoeEtShaman => 'Deja Esferas que lanzan morteros.';

  @override
  String get manualFoeEtShieldBearer => 'Protege a un aliado con el escudo.';

  @override
  String get manualFoeEtHealer => 'Cura al aliado más herido. Atúrdelo.';

  @override
  String get manualFoeSentinel => 'Barre tus filas con láser.';

  @override
  String get manualFoeScarab =>
      'En trío. A tu lado, parpadea y explota en cruz.';

  @override
  String get manualFoeLeaper => 'Salta a tu panel (20). Sal de él.';

  @override
  String get manualFoeLaserDrone =>
      'Fija tu panel y dispara un láser (15). Sal de él.';

  @override
  String get manualFoeEtRider => '2 paneles. Solo embiste por tu fila.';

  @override
  String get manualFoeRuinGolem => 'Agrieta tu columna. Golpea el puño.';

  @override
  String get manualFoeEtChampion =>
      'Alterna corte de 2 paneles y corte de columna.';

  @override
  String get manualFoePriestess => 'Se teletransporta y crea copias frágiles.';

  @override
  String get manualFoePortal => 'Suelta guerreros cada pocos segundos.';

  @override
  String get manualFoeTribeKing => 'Invulnerable mientras haya Tótems.';

  @override
  String get manualFoeHighPriest => 'Runas en tu lado: písalas para borrarlas.';

  @override
  String get manualFoeSerpent =>
      'Se sumerge y surge bajo ti. Rompe los segmentos.';

  @override
  String get manualFoeShadowGun => 'Se alinea contigo y dispara (10).';

  @override
  String get manualFoeShadowFly => 'Se teletransporta y lanza una bola.';

  @override
  String get manualFoeShadowJumper => 'Sólida solo durante el salto.';

  @override
  String get manualFoeShadowNest => 'Incuba Garrapatas de Sombra que explotan.';

  @override
  String get manualFoePredator => 'Desaparece y corta toda tu columna.';

  @override
  String get manualFoeStalker => 'Embiste por tu fila, rompiendo el suelo.';

  @override
  String get manualFoeVoidEye =>
      'Al partirse, suelta Hemisferios y se vuelve invulnerable.';

  @override
  String get manualTipsTitle => 'Consejos';

  @override
  String get manualTipsDodge => '*Sal de la fila* cuando parpadee la señal.';

  @override
  String get manualTipsEnergy =>
      '*Gasta la Energía*: no pasa a la próxima mano.';

  @override
  String get manualTipsKinds =>
      'Energía contra Máquinas, Proyectil contra Orgánicos.';

  @override
  String get manualTipsChains =>
      '*Arma cadenas*: 3 de la misma familia dejan un estado.';

  @override
  String get manualTipsLeanDeck =>
      'Un mazo ligero pega fuerte: quita cartas débiles en la tienda.';

  @override
  String get manualCareerTitle => 'Carrera';

  @override
  String get manualCareerXp =>
      'Cada partida da *XP*, ganada o no: pisos, combates, élites, jefes y la victoria.';

  @override
  String get manualCareerRanks =>
      'El XP se suma entre partidas. Cada *rango*, de Recluta a Comandante, desbloquea cartas y reliquias nuevas.';

  @override
  String get manualCareerDecks =>
      'Un mazo bloqueado muestra una *misión*: cúmplela para desbloquearlo.';

  @override
  String get manualCareerThreat =>
      'Con la misión principal cumplida, elige el nivel de *Amenaza* de la partida: más difícil, más XP.';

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
    return '+$amount En. Máx';
  }

  @override
  String fxDamage(int amount) {
    return '+$amount Daño';
  }

  @override
  String fxGauge(int percent) {
    return '+$percent% Barra';
  }

  @override
  String fxProjectile(int amount) {
    return '+$amount Proy.';
  }

  @override
  String get fxCarry => 'Guardar En.';

  @override
  String fxCarried(int amount) {
    return '+$amount En. guardada';
  }

  @override
  String fxDiscount(int amount) {
    return '-$amount coste';
  }

  @override
  String fxWildcard(String family) {
    return '= $family';
  }

  @override
  String get fxExecute => '¡EJECUCIÓN!';

  @override
  String get fxFarShot => '¡En el blanco!';

  @override
  String get fxShock => '¡Descarga!';

  @override
  String get fxAnchored => 'Anclado';

  @override
  String get fxParried => '¡Desviado!';

  @override
  String get fxCleansed => '¡Limpio!';

  @override
  String get fxError => 'ERROR';

  @override
  String get relicExtraBatteryName => 'Batería Extra';

  @override
  String get relicExtraBatteryDesc => '+1 de Energía base.';

  @override
  String get relicSortedFolderName => 'Carpeta Ordenada';

  @override
  String get relicSortedFolderDesc =>
      'Al recargar, muestra las 2 próximas cartas; manda 1 al fondo del mazo.';

  @override
  String get relicMemberCardName => 'Tarjeta de Socio';

  @override
  String get relicMemberCardDesc =>
      'Tienda 25% más barata; quitar carta es gratis.';

  @override
  String get relicFrontLineName => 'Línea de Frente';

  @override
  String get relicFrontLineDesc =>
      'Las cartas usadas en la columna más adelantada de tu lado causan +20% de daño.';

  @override
  String get relicCollisionCoreName => 'Núcleo de Colisión';

  @override
  String get relicCollisionCoreDesc =>
      'Colisiones que causas: +20 de daño y +1 s aturdido.';

  @override
  String get relicChainTriggerName => 'Gatillo de Cadena';

  @override
  String get relicChainTriggerDesc =>
      'Cadena de 3 completa: la próxima recarga es 50% más rápida.';

  @override
  String get relicIceBootsName => 'Botas de Hielo';

  @override
  String get relicIceBootsDesc =>
      'No te deslizas en el Hielo ni abres Agujeros.';

  @override
  String get relicPiercingAmmoName => 'Munición Perforante';

  @override
  String get relicPiercingAmmoDesc =>
      'Las cartas de Proyectil causan +3 de daño.';

  @override
  String get relicExtendedMagName => 'Cargador Extendido';

  @override
  String get relicExtendedMagDesc =>
      'La 1ª carta de Proyectil de cada turno devuelve la Energía gastada.';

  @override
  String get relicDoubleChargeName => 'Carga Doble';

  @override
  String get relicDoubleChargeDesc =>
      'Las cartas de Explosivo causan +5 de daño.';

  @override
  String get relicShortFuseName => 'Mecha Corta';

  @override
  String get relicShortFuseDesc =>
      'Los explosivos agrietan el panel donde explotan.';

  @override
  String get relicSuperconductorName => 'Bobina Superconductora';

  @override
  String get relicSuperconductorDesc =>
      'Energía sobre un objetivo Mojado aturde por 1 segundo.';

  @override
  String get relicCapacitorName => 'Capacitor';

  @override
  String get relicCapacitorDesc =>
      'Al recargar, hasta 2 de Energía sobrante pasan al próximo turno.';

  @override
  String get relicServoArmName => 'Servobrazo';

  @override
  String get relicServoArmDesc =>
      'Las cartas Cuerpo a cuerpo empujan al objetivo.';

  @override
  String get relicMonoBladeName => 'Hoja Monomolecular';

  @override
  String get relicMonoBladeDesc =>
      'Las cartas Cuerpo a cuerpo causan +50% de daño a objetivos aturdidos.';

  @override
  String get relicEngineeringKitName => 'Kit de Ingeniería';

  @override
  String get relicEngineeringKitDesc => 'Tus equipos duran 50% más.';

  @override
  String get relicArmorPlateName => 'Placa Blindada';

  @override
  String get relicArmorPlateDesc =>
      'Empiezas cada combate con una Barricada delante.';

  @override
  String get relicArmorName => 'Armadura';

  @override
  String get relicArmorDesc =>
      'Anula el primer daño que recibes en cada combate.';

  @override
  String get relicTacticalPackName => 'Mochila Táctica';

  @override
  String get relicTacticalPackDesc =>
      'La 1ª carta de un solo uso de cada combate va al descarte en vez de agotarse.';

  @override
  String get relicSymbioteName => 'Simbionte';

  @override
  String get relicSymbioteDesc => 'Cada carta Consumible usada cura 5.';

  @override
  String get relicPhaseTunerName => 'Sintonizador de Fase';

  @override
  String get relicPhaseTunerDesc =>
      'Los proyectiles golpean a Enemigos Etéreos en fase con 50% del daño.';

  @override
  String get relicDecoderName => 'Decodificador';

  @override
  String get relicDecoderDesc => '+25% de daño contra Máquinas.';

  @override
  String get relicLuckyChipName => 'Chip de la Suerte';

  @override
  String get relicLuckyChipDesc =>
      'Las cartas raras aparecen con el doble de probabilidad.';

  @override
  String get relicFieldRationName => 'Ración de Campaña';

  @override
  String get relicFieldRationDesc => '+5 de HP máximo.';

  @override
  String get relicKevlarVestName => 'Chaleco de Kevlar';

  @override
  String get relicKevlarVestDesc => '+8 de HP máximo.';

  @override
  String get relicBionicHeartName => 'Corazón Biónico';

  @override
  String get relicBionicHeartDesc => '+12 de HP máximo.';

  @override
  String get relicSyntheticMarrowName => 'Médula Sintética';

  @override
  String get relicSyntheticMarrowDesc => '+16 de HP máximo.';

  @override
  String get relicJumpPackName => 'Propulsor de Salto';

  @override
  String get relicJumpPackDesc =>
      'Ignora los caminos de las próximas salas 3 veces.';

  @override
  String get relicQuantumClonerName => 'Clonador Cuántico';

  @override
  String get relicQuantumClonerDesc =>
      'Al obtenerla, elige una carta del mazo para duplicar.';

  @override
  String get relicDataBankName => 'Banco de Datos Táctico';

  @override
  String get relicDataBankDesc => 'Al obtenerla, ganas 5 recompensas de carta.';

  @override
  String get relicDataForgeName => 'Forja de Datos';

  @override
  String get relicDataForgeDesc =>
      'Al obtenerla, transforma 3 cartas del mazo en cartas mejoradas aleatorias.';

  @override
  String get relicIncineratorName => 'Incinerador';

  @override
  String get relicIncineratorDesc => 'Al obtenerla, quita 2 cartas del mazo.';

  @override
  String get relicSupplyCrateName => 'Caja de Suministros';

  @override
  String get relicSupplyCrateDesc =>
      'Al obtenerla: +50 Créditos, +5 de HP máximo, una recompensa de carta y una carta aleatoria mejorada.';

  @override
  String get relicPrinter3dName => 'Impresora 3D';

  @override
  String get relicPrinter3dDesc =>
      'Al inicio de cada combate, ganas una carta aleatoria temporal; se agota al usarla.';

  @override
  String get relicUnstableReactorName => 'Reactor Inestable';

  @override
  String get relicUnstableReactorDesc =>
      '+1 de Energía base. No puedes descansar en la hoguera.';

  @override
  String get relicEtCrownName => 'Corona del Rey de la Tribu';

  @override
  String get relicEtCrownDesc =>
      '+1 de Energía base. Las recompensas de batalla ofrecen 2 cartas a menos.';

  @override
  String get relicHeavyExoskeletonName => 'Exoesqueleto Pesado';

  @override
  String get relicHeavyExoskeletonDesc =>
      '+1 de Energía base. Cada paso tuyo tarda 60% más.';

  @override
  String get relicNeuralImplantName => 'Implante Neural';

  @override
  String get relicNeuralImplantDesc =>
      'Mano de 6 cartas. El medidor se llena 25% más lento.';

  @override
  String get relicArmoredVaultName => 'Cofre Blindado';

  @override
  String get relicArmoredVaultDesc =>
      '+1 de Energía base. Ya no ganas Créditos.';

  @override
  String get relicCombatVisorName => 'Visor de Combate';

  @override
  String get relicCombatVisorDesc =>
      'Muestra junto a los enemigos cuánto falta para su próximo ataque. -15 de HP máximo.';

  @override
  String get relicMedKitName => 'Botiquín';

  @override
  String get relicMedKitDesc => 'Cura 6 HP al final de cada combate.';

  @override
  String get relicHelmetName => 'Casco Táctico';

  @override
  String get relicHelmetDesc => 'Reduce en 1 todo el daño que recibes.';

  @override
  String get relicQuickHolsterName => 'Funda Rápida';

  @override
  String get relicQuickHolsterDesc => 'La 1ª carta de cada combate cuesta 0.';

  @override
  String get relicHumidifierName => 'Humidificador';

  @override
  String get relicHumidifierDesc =>
      'Los enemigos empiezan los combates Mojados.';

  @override
  String get relicExtraFuelName => 'Combustible Extra';

  @override
  String get relicExtraFuelDesc => 'Quemando dura el doble en los enemigos.';

  @override
  String get relicReactiveSpikesName => 'Púas Reactivas';

  @override
  String get relicReactiveSpikesDesc =>
      'Cuando recibes daño, los enemigos adyacentes a ti reciben 5 de daño.';

  @override
  String get relicRouteRadarName => 'Radar de Ruta';

  @override
  String get relicRouteRadarDesc => 'Las salas \"?\" ya no esconden combates.';

  @override
  String get relicRewardChipName => 'Chip de Recompensa';

  @override
  String get relicRewardChipDesc => '+10 Créditos por batalla ganada.';

  @override
  String get relicAbyssLinkName => 'Eslabón del Abismo';

  @override
  String get relicAbyssLinkDesc =>
      'Las cartas de ataque de un solo uso causan +10 de daño.';

  @override
  String get relicLastBlessingName => 'Bendición del Último';

  @override
  String get relicLastBlessingDesc =>
      'Una vez por partida, al morir, te quedas con 1 HP. Luego se apaga.';

  @override
  String get relicPhoenixCoreName => 'Núcleo Fénix';

  @override
  String get relicPhoenixCoreDesc =>
      'Una vez por partida, al morir, revives con 30% del HP. Luego se apaga.';

  @override
  String get relicEscortDroneName => 'Dron de Escolta';

  @override
  String get relicEscortDroneDesc =>
      'Cada 5 segundos, causa 5 de daño al primer enemigo de la fila.';

  @override
  String get relicDoubleTriggerName => 'Gatillo Doble';

  @override
  String get relicDoubleTriggerDesc =>
      'Cada 8 cartas usadas, la siguiente se usa dos veces.';

  @override
  String get relicElementalAmpName => 'Amplificador Elemental';

  @override
  String get relicElementalAmpDesc =>
      'Los estados causados a los enemigos duran el doble.';

  @override
  String get relicAbsorbPlateName => 'Placa de Absorción';

  @override
  String get relicAbsorbPlateDesc =>
      'Al recibir daño, ganas 1 de Energía (una vez por turno).';

  @override
  String get relicThermalInsulatorName => 'Aislante Térmico';

  @override
  String get relicThermalInsulatorDesc =>
      'Los paneles de lava no te causan daño.';

  @override
  String get relicClonerPickTitle =>
      'Clonador Cuántico: elige una carta para duplicar';

  @override
  String relicDataBankRewardTitle(int index, int total) {
    return 'Banco de Datos Táctico ($index/$total)';
  }

  @override
  String get relicDataForgePickTitle =>
      'Forja de Datos: elige 3 cartas para transformar';

  @override
  String relicIncineratorPickTitle(int index, int total) {
    return 'Incinerador: elige una carta para quitar ($index/$total)';
  }

  @override
  String get menuLoading => 'Cargando...';

  @override
  String get menuWindowTitle => 'MENÚ';

  @override
  String get menuNewGame => 'Nueva partida';

  @override
  String get menuArena => 'Arena';

  @override
  String arenaFoesTitle(int count, int max) {
    return 'ENEMIGOS · $count/$max';
  }

  @override
  String get arenaListTitle => 'BESTIARIO';

  @override
  String get arenaHint =>
      'Hasta 3 enemigos, o 1 jefe solo. Toca uno elegido para quitarlo.';

  @override
  String get arenaNoFoes =>
      'Aún no hay enemigos registrados en el Compendio. Lucha en una misión para desbloquearlos.';

  @override
  String arenaDraftName(int count) {
    return 'Draft · $count cartas';
  }

  @override
  String arenaDraftTitle(int index, int total) {
    return 'Draft ($index/$total)';
  }

  @override
  String get arenaFight => 'Luchar';

  @override
  String get arenaLeave => 'Salir de la arena';

  @override
  String get menuCompendium => 'Compendio';

  @override
  String deckSelectCardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count CARTAS',
      one: '1 CARTA',
    );
    return 'MAZO · $_temp0';
  }

  @override
  String get deckSelectStart => 'Comenzar';

  @override
  String get rewardTitle => 'Botín';

  @override
  String rewardTitleRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Botín · $count restantes',
      one: 'Botín · 1 restante',
    );
    return '$_temp0';
  }

  @override
  String get rewardNothingLeft => 'Nada más que tomar.';

  @override
  String get rewardSkipRemaining => 'Saltar el resto';

  @override
  String rewardCredits(int amount) {
    return '$amount Créditos';
  }

  @override
  String get rewardAddCard => 'Añade una carta a tu mazo';

  @override
  String get rewardChooseCard => 'Elige una carta';

  @override
  String get rewardChooseBossRelic => 'Elige una reliquia de jefe';

  @override
  String rewardTakenCard(String name) {
    return 'Carta: $name';
  }

  @override
  String rewardTakenRelic(String name) {
    return 'Reliquia: $name';
  }

  @override
  String get rewardTaken => 'TOMADO';

  @override
  String get rewardSkipTitle => '¿SALTAR BOTÍN?';

  @override
  String get rewardSkipBody => 'Estos se perderán:';

  @override
  String get rewardSkipConfirm => 'Saltar de todos modos';

  @override
  String get rewardSkip => 'Saltar';

  @override
  String get rewardPick => 'ELEGIR';

  @override
  String get restTitle => 'Descanso';

  @override
  String get restRest => 'Descansar (+30%)';

  @override
  String get restRestBlocked => 'Descansar (Reactor)';

  @override
  String get restUpgrade => 'Mejorar una carta';

  @override
  String get restMoveOn => 'Seguir';

  @override
  String get restUpgradeTitle => 'Mejorar carta';

  @override
  String get restUpgradePick => 'Elige la carta a mejorar';

  @override
  String get shopScreenTitle => 'Tienda';

  @override
  String get shopScreenLeave => 'Salir';

  @override
  String get shopScreenBuy => 'Comprar';

  @override
  String get shopScreenRemove => 'Quitar';

  @override
  String shopScreenRemoveTitle(int cost) {
    return 'Quitar carta ($cost C)';
  }

  @override
  String get shopScreenRemovePick => 'Elige la carta a quitar';

  @override
  String get shopScreenService => 'SERVICIO';

  @override
  String get shopScreenServiceText => 'Quitar\nuna carta\ndel mazo';

  @override
  String get shopScreenServiceUsed => 'Servicio\nusado';

  @override
  String get shopScreenRemoveName => 'Quitar carta';

  @override
  String shopScreenRemoveText(int step) {
    return 'Quita una carta del mazo. Cuesta $step C más con cada uso.';
  }

  @override
  String get shopScreenInfo => 'INFO';

  @override
  String get shopScreenHint => 'Toca un objeto para ver qué es.';

  @override
  String shopScreenMissing(int amount) {
    return 'Faltan $amount C';
  }

  @override
  String get eventScreenNoPicture => 'imagen';

  @override
  String get eventScreenPickCard => 'Elige una carta del mazo';

  @override
  String get pickupTitle => 'Reliquia';

  @override
  String get pickupConfirm => 'Confirmar';

  @override
  String get gameOverWon => 'MISIÓN CUMPLIDA';

  @override
  String get gameOverAbandoned => 'MISIÓN ABANDONADA';

  @override
  String get gameOverFailed => 'MISIÓN FALLIDA';

  @override
  String get gameOverReport => 'INFORME';

  @override
  String gameOverFinalDeck(int count) {
    return 'MAZO FINAL · $count';
  }

  @override
  String get gameOverActFloor => 'Acto · piso';

  @override
  String get gameOverTime => 'Tiempo';

  @override
  String get gameOverBattlesWon => 'Batallas ganadas';

  @override
  String get gameOverEnemiesDefeated => 'Enemigos derrotados';

  @override
  String get gameOverCreditsEarned => 'Créditos ganados';

  @override
  String get gameOverRelics => 'Reliquias';

  @override
  String get gameOverFavoriteCard => 'Carta más usada';

  @override
  String get gameOverNewRun => 'Nueva partida';

  @override
  String get gameOverMenu => 'Menú';

  @override
  String mapScreenAct(int act) {
    return 'ACTO $act';
  }

  @override
  String mapScreenDeck(int count) {
    return 'Mazo $count';
  }

  @override
  String get mapScreenYou => 'TÚ';

  @override
  String get mapScreenLegend => 'LEYENDA';

  @override
  String get mapScreenLegendHint => 'Mantén pulsado un nodo para ver qué da.';

  @override
  String get mapScreenBattle => 'Batalla';

  @override
  String get mapScreenBattleText =>
      'Enemigos comunes. Da Créditos y una carta.';

  @override
  String get mapScreenElite => 'Élite';

  @override
  String get mapScreenEliteText =>
      'Enemigos fuertes. Da una reliquia y mejores cartas.';

  @override
  String get mapScreenEvent => 'Evento';

  @override
  String get mapScreenEventText => 'Un evento aleatorio.';

  @override
  String get mapScreenRest => 'Descanso';

  @override
  String get mapScreenRestText => 'Descansa o mejora tu arsenal.';

  @override
  String get mapScreenShop => 'Tienda';

  @override
  String get mapScreenShopText =>
      'Gasta tus Créditos en productos y servicios.';

  @override
  String get mapScreenBoss => 'Jefe';

  @override
  String get compendiumCards => 'Cartas';

  @override
  String get compendiumRelics => 'Reliquias';

  @override
  String get compendiumEnemies => 'Enemigos';

  @override
  String get compendiumAll => 'Todas';

  @override
  String get compendiumSortRarity => 'Rareza';

  @override
  String get compendiumSortType => 'Tipo';

  @override
  String get compendiumSortCost => 'Costo';

  @override
  String get compendiumShowUpgrades => 'Ver mejoras';

  @override
  String get compendiumCommon => 'Común';

  @override
  String get compendiumCommonText => 'Reliquias débiles, fáciles de hallar.';

  @override
  String get compendiumUncommon => 'Poco común';

  @override
  String get compendiumUncommonText =>
      'Más fuertes, aparecen menos que las comunes.';

  @override
  String get compendiumRare => 'Rara';

  @override
  String get compendiumRareText => 'Únicas y poderosas, rara vez vistas.';

  @override
  String get compendiumEvent => 'Evento';

  @override
  String get compendiumEventText =>
      'Solo dadas por eventos: no caen ni se venden.';

  @override
  String get compendiumBoss => 'Jefe';

  @override
  String get compendiumBossText => 'Solo en el botín de un jefe.';

  @override
  String get compendiumRelicHint => 'Toca una reliquia para ver qué hace.';

  @override
  String get compendiumMachineText => 'Proyectil -50%; Energía +100%.';

  @override
  String get compendiumOrganicText => 'Proyectil +50%; Energía -50%.';

  @override
  String get compendiumEtherealText =>
      'Mientras está en fase, Proyectil y Cuerpo a cuerpo lo atraviesan; Explosivo -50%.';

  @override
  String compendiumRegistered(int known, int total) {
    return 'Registrados: $known/$total';
  }

  @override
  String compendiumMission(int act) {
    return 'Acto $act';
  }

  @override
  String get compendiumEnemyHint =>
      'Toca un enemigo para ver su ficha. Enfrenta a un enemigo 5 veces (jefes: 1 vez) para registrarlo.';

  @override
  String compendiumUnlockHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enfrenta a este enemigo $count veces para registrarlo.',
      one: 'Enfrenta a este jefe para registrarlo.',
    );
    return '$_temp0';
  }

  @override
  String compendiumBattles(int fights, int needed) {
    return 'Batallas: $fights/$needed';
  }

  @override
  String compendiumTraitSize(int count) {
    return 'Ocupa $count paneles.';
  }

  @override
  String get compendiumTraitUnpushable => 'No se puede empujar.';

  @override
  String get compendiumTraitFrontShield =>
      'Escudo frontal: bloquea disparos de frente.';

  @override
  String get compendiumTraitPrism =>
      'Bloquea los tiros fuera de fila junto con su compañero.';

  @override
  String get compendiumTraitLavaImmune => 'Inmune a la Lava.';

  @override
  String get compendiumStatKind => 'Tipo';

  @override
  String get compendiumStatElement => 'Elemento';

  @override
  String get attackKindShot => 'Disparo';

  @override
  String get attackKindLob => 'Lanzamiento';

  @override
  String get attackKindMelee => 'Golpe';

  @override
  String get attackKindCharge => 'Embestida';

  @override
  String get attackKindGrenade => 'Granada';

  @override
  String get attackKindMissile => 'Misil';

  @override
  String get attackKindExplosion => 'Explosión';

  @override
  String get attackKindBeam => 'Rayo';

  @override
  String get attackKindArea => 'Área';

  @override
  String get attackKindFire => 'Llamas';

  @override
  String get attackKindLeap => 'Salto';

  @override
  String get attackKindAmbush => 'Emboscada';

  @override
  String get attackKindSnipe => 'Disparo certero';

  @override
  String get attackKindRune => 'Runa (cada una)';

  @override
  String compendiumDamage(int damage) {
    return '$damage de daño';
  }

  @override
  String compendiumFaced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: '1 vez',
    );
    return 'Enfrentado $_temp0.';
  }

  @override
  String get hudWaiting => 'ESPERANDO · muévete o usa una carta';

  @override
  String get hudGauge => 'CARGA';

  @override
  String get hudReshuffle => 'Baraja en la próxima mano';

  @override
  String hudChain(String family, int count) {
    return 'Cadena $family x$count';
  }

  @override
  String get hudEmptyHand => 'MANO VACÍA\nnueva mano al llenar la CARGA';

  @override
  String get hudPeekHint => 'Toca una carta para mandarla al fondo del mazo';

  @override
  String get hudKeepOrder => 'Mantener orden';

  @override
  String get rankRecruit => 'Recluta';

  @override
  String get rankCorporal => 'Cabo';

  @override
  String get rankSergeant => 'Sargento';

  @override
  String get rankWarrantOfficer => 'Suboficial';

  @override
  String get rankLieutenant => 'Teniente';

  @override
  String get rankCaptain => 'Capitana';

  @override
  String get rankMajor => 'Mayor';

  @override
  String get rankColonel => 'Coronel';

  @override
  String get rankInspector => 'Inspectora';

  @override
  String get rankCommissioner => 'Comisaria';

  @override
  String get rankSuperintendent => 'Superintendente';

  @override
  String get rankCommander => 'Comandante';

  @override
  String careerRank(String rank) {
    return 'Rango: $rank';
  }

  @override
  String careerXpGain(int xp) {
    return '+$xp XP';
  }

  @override
  String careerToNext(int xp, String rank) {
    return '$xp XP para $rank';
  }

  @override
  String careerLevel(int level) {
    return 'NIV. $level';
  }

  @override
  String get careerMaxRank => 'Rango máximo';

  @override
  String careerNewRank(String rank) {
    return 'NUEVO RANGO: $rank';
  }

  @override
  String get careerUnlocked =>
      'Nuevas cartas y reliquias entran en tus próximas partidas.';

  @override
  String get commendationFirstActName => 'Redada Policial';

  @override
  String get commendationFirstActTask => 'completa el Acto 1';

  @override
  String get commendationEliteHunterName => 'Cazadora de Élites';

  @override
  String commendationEliteHunterTask(int count) {
    return 'derrota $count élites en una partida';
  }

  @override
  String get commendationCloseQuartersName => 'Mano Dura';

  @override
  String get commendationCloseQuartersTask =>
      'gana una batalla solo con Cuerpo a cuerpo';

  @override
  String get commendationHighVoltageName => 'Alto Voltaje';

  @override
  String commendationHighVoltageTask(int count) {
    return 'usa $count cartas de Energía';
  }

  @override
  String deckSelectLocked(String name, String task, int done, int goal) {
    return 'BLOQUEADO · Misión $name: $task ($done/$goal)';
  }

  @override
  String get careerNewCommendation => 'MISIÓN CUMPLIDA';

  @override
  String careerDeckUnlocked(String name, String deck) {
    return 'Misión $name: ¡mazo $deck desbloqueado!';
  }

  @override
  String compendiumLockedRank(String rank) {
    return 'Rango $rank';
  }

  @override
  String get threatMod1 => 'enemigos con +10% de HP';

  @override
  String get threatMod2 => 'empiezas con 10 de HP máximo menos';

  @override
  String get threatMod3 => 'las batallas dan 25% menos Créditos';

  @override
  String get threatMod4 => 'recibes 15% más daño';

  @override
  String get threatMod5 => 'jefes con +20% de HP';

  @override
  String get threatMod6 => 'un nuevo acto cura solo 40% del HP perdido';

  @override
  String deckSelectThreatLabel(int level) {
    return 'AMENAZA $level';
  }

  @override
  String deckSelectThreat(int level, String modifier) {
    return 'Amenaza $level: $modifier.';
  }

  @override
  String deckSelectThreatAndBelow(int level, String modifier) {
    return 'Amenaza $level: $modifier, y todo lo de los niveles inferiores.';
  }

  @override
  String get careerNewThreatTitle => 'NUEVA AMENAZA';

  @override
  String careerThreatUnlocked(int level) {
    return '¡Amenaza $level desbloqueada!';
  }

  @override
  String compendiumLockedShort(int level) {
    return 'Rango\n$level';
  }

  @override
  String compendiumLockedHint(String rank, int xp) {
    return 'Se desbloquea en el rango $rank ($xp XP de carrera)';
  }

  @override
  String get settingsCrt => 'CRT';

  @override
  String get settingsTutorial => 'Tutorial';

  @override
  String get settingsTutorialOff => 'Desactivado';

  @override
  String get tutorialCentral => '> CENTRAL';

  @override
  String get tutorialMove =>
      '*Desliza el dedo* en cualquier lugar para ir al panel que parpadea.';

  @override
  String get tutorialMoveDrag =>
      'Ahora *sigue arrastrando* sin soltar para avanzar varias casillas.';

  @override
  String get tutorialMoveKeys =>
      'Usa las *flechas* o *WASD* para ir al panel que parpadea.';

  @override
  String get tutorialMoveDragKeys =>
      'Ahora *mantén la tecla* para avanzar varias casillas.';

  @override
  String tutorialAimKeys(String card) {
    return 'Siempre disparas a la derecha. Ponte en la *fila del matón* y haz *clic* en *$card*.';
  }

  @override
  String tutorialHoldKeys(String card) {
    return '*Pasa el ratón* sobre $card para leerla. *Haz clic y suelta encima* para usarla; suelta fuera para cancelar.';
  }

  @override
  String tutorialAim(String card) {
    return 'Siempre disparas a la derecha. Ponte en la *fila del matón* y usa *$card*.';
  }

  @override
  String get tutorialAimMiss =>
      '¡Fallaste! Alinéate con él *antes* de usar la carta.';

  @override
  String tutorialHold(String card) {
    return '*Mantén* $card para leerla: la pelea se detiene. *Suelta encima* para usarla.';
  }

  @override
  String get tutorialEnergy =>
      'Empiezas con *3 de Energía Máxima* cada turno. Azul: coste. Rojo: daño. ¡Gasta tu Energía!';

  @override
  String get tutorialEnergyShort =>
      '*Falta Energía* para esa carta. Elige otra.';

  @override
  String get tutorialEnergyLeft =>
      'Sobró Energía, pero *no se acumula*: cada turno nuevo trae tu ENERGÍA MÁXIMA.';

  @override
  String get tutorialEnergyDone =>
      '¡Eso! La Energía vuelve *llena* con cada mano nueva.';

  @override
  String get tutorialDodge =>
      'Paneles marcados en *BLANCO* y la *señal* parpadeando: el disparo pasará ahí. ¡Sal de la fila!';

  @override
  String get tutorialDodgeHit =>
      '¡Te dieron! Sal de los paneles marcados en *BLANCO* antes del disparo.';

  @override
  String get tutorialTurn =>
      'La *CARGA* se llena cada 10 s: la mano va al descarte y robas *5 cartas*.';

  @override
  String get tutorialTurnFreeze =>
      'Turno nuevo: la pelea se *congela* hasta que actúes. Planea y luego muévete o usa una carta.';

  @override
  String get tutorialChain =>
      'Cartas de la *misma familia* con hasta *2 s* entre ellas forman una *cadena*. ¡Usa las 3!';

  @override
  String get tutorialChainBroken =>
      'Se rompió la cadena: como mucho *2 s* entre cartas. ¡Otra vez!';

  @override
  String get tutorialChainDone =>
      'Cadena de 3: daño *×1,5* y el objetivo queda *Marcado*.';

  @override
  String tutorialHook(String card) {
    return '*$card* atrae al enemigo y lo aturde. ¡Alinéate y úsalo!';
  }

  @override
  String tutorialBaton(String card) {
    return 'Ahora ponte *justo delante* y usa la carta *$card*.';
  }

  @override
  String get tutorialComboMiss =>
      'No salió. Otra vez: primero *atrae*, luego *golpea* de cerca.';

  @override
  String get tutorialGood => '¡Muy bien!';

  @override
  String get tutorialFree =>
      'Entrenamiento terminado. Ahora tú: *¡derrota a los matones!*';

  @override
  String get tutorialSkip => 'Saltar tutorial';

  @override
  String get tutorialSkipTitle => '¿Saltar tutorial?';

  @override
  String get tutorialSkipBody =>
      'El resto de la pelea será normal. Puedes reactivarlo en Configuración.';

  @override
  String get tutorialSkipConfirm => 'Saltar';
}
