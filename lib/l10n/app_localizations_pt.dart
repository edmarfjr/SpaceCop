// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'StarCop\'s Raid';

  @override
  String get commonBack => 'Voltar';

  @override
  String get commonContinue => 'Continuar';

  @override
  String get commonManual => 'Manual';

  @override
  String get commonSettings => 'Configurações';

  @override
  String get commonMainMenu => 'Menu principal';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsSound => 'SOM';

  @override
  String get settingsMusic => 'Música';

  @override
  String get settingsEffects => 'Efeitos';

  @override
  String get settingsAudio => 'Áudio';

  @override
  String get settingsOn => 'Ligado';

  @override
  String get settingsOff => 'Mudo';

  @override
  String get settingsLanguage => 'IDIOMA';

  @override
  String get settingsLanguageHint => 'Os textos mudam na hora.';

  @override
  String settingsVolume(int percent) {
    return '$percent%';
  }

  @override
  String get pauseTitle => 'PAUSA';

  @override
  String pauseTime(String time) {
    return 'Tempo $time';
  }

  @override
  String get pauseViewDeck => 'Ver deck';

  @override
  String get pauseAbandon => 'Abandonar run';

  @override
  String get abandonTitle => 'ABANDONAR RUN?';

  @override
  String get abandonBody => 'A run termina aqui, como uma derrota.';

  @override
  String get abandonConfirm => 'Abandonar';

  @override
  String get deckTabDraw => 'Compra';

  @override
  String get deckTabHand => 'Mão';

  @override
  String get deckTabDiscard => 'Descarte';

  @override
  String get deckTabAll => 'Deck';

  @override
  String deckTab(String tab, int count) {
    return '$tab $count';
  }

  @override
  String get deckEmpty => 'Nenhuma carta aqui · toque para fechar';

  @override
  String deckHintRun(int count) {
    return 'Deck ($count) · toque numa carta para ver · fora para fechar';
  }

  @override
  String get deckHintBattle =>
      'Toque numa carta para ver · fora das abas para fechar';

  @override
  String get enemyMobileCannonName => 'Canhão Móvel';

  @override
  String get enemyRootName => 'Raiz';

  @override
  String get enemyBubblerName => 'Bolhador';

  @override
  String get enemyCannonName => 'Canhão Fixo';

  @override
  String get enemyBruteName => 'Capanga Bruto';

  @override
  String get enemyDiggerName => 'Capanga Engenheiro';

  @override
  String get enemyPrismName => 'Capanga Infiltrador';

  @override
  String get enemyLavaGuardName => 'Artilharia Autônoma';

  @override
  String get enemyColossusName => 'Colosso Sísmico';

  @override
  String get enemyColossusFistName => 'Punho';

  @override
  String get enemyMaestroName => 'Maestro Elemental';

  @override
  String get enemyNoteName => 'Nota';

  @override
  String get enemyGruntGunName => 'Capanga Atirador';

  @override
  String get enemyGruntDuckName => 'Capanga Atirador Agachado';

  @override
  String get enemyGruntMeleeName => 'Capanga Corpo-a-Corpo';

  @override
  String get enemyGruntGrenadeName => 'Capanga Granadeiro';

  @override
  String get enemyGruntArtilleryName => 'Capanga de Artilharia';

  @override
  String get enemySentryName => 'Torreta';

  @override
  String get enemyRoosterName => 'TecnoCocó';

  @override
  String get enemyTwoHeadName => 'Capanga de Duas Cabeças';

  @override
  String get enemyTankName => 'Tanque de Guerra';

  @override
  String get enemyColonelName => 'Coronel';

  @override
  String get enemyColonelGuardName => 'Guarda-costas';

  @override
  String get enemyArgosName => 'ARGOS';

  @override
  String get enemyArgosTurretName => 'Torre de Defesa';

  @override
  String get enemyEtWarriorName => 'Nativo Guerreiro';

  @override
  String get enemyEtGunnerName => 'Nativo Atirador';

  @override
  String get enemyEtTrapName => 'Besta Emboscadora';

  @override
  String get enemyEtShamanName => 'Nativo Xamã';

  @override
  String get enemyEnergySphereName => 'Esfera de Energia';

  @override
  String get enemyEtRiderName => 'Nativo Montado';

  @override
  String get enemyEtShieldBearerName => 'Nativo Escudeiro';

  @override
  String get enemyEtHealerName => 'Nativo Curandeiro';

  @override
  String get enemySentinelName => 'Sentinela Ancestral';

  @override
  String get enemyScarabName => 'Escaravelho Mecânico';

  @override
  String get enemyLeaperName => 'Besta Saltadora';

  @override
  String get enemyLaserDroneName => 'Drone Laser';

  @override
  String get enemyRuinGolemName => 'Golem das Ruínas';

  @override
  String get enemyEtChampionName => 'Nativo Campeão';

  @override
  String get enemyPriestessName => 'Sacerdotisa Nativa';

  @override
  String get enemyPortalName => 'Portal Ancestral';

  @override
  String get enemyTribeKingName => 'Rei da Tribo';

  @override
  String get enemyTotemName => 'Totem Ancestral';

  @override
  String get enemyHighPriestName => 'Sacerdote do Deus Serpente';

  @override
  String get enemySerpentName => 'Serpente Ancestral';

  @override
  String get enemySerpentBodyName => 'Corpo da Serpente';

  @override
  String get enemySerpentTailName => 'Cauda da Serpente';

  @override
  String get enemyVoidEyeName => 'Olho do Abismo';

  @override
  String get enemyHemisphereName => 'Hemisfério';

  @override
  String get enemyShadowGunName => 'Sombra Atiradora';

  @override
  String get enemyShadowFlyName => 'Sombra Alada';

  @override
  String get enemyShadowJumperName => 'Sombra Saltadora';

  @override
  String get enemyShadowNestName => 'Ninho de Sombras';

  @override
  String get enemyShadowTickName => 'Carrapato de Sombra';

  @override
  String get enemyPredatorName => 'Sombra Predadora';

  @override
  String get enemyStalkerName => 'Sombra Espreitadora';

  @override
  String get enemyKindMachine => 'Máquina';

  @override
  String get enemyKindOrganic => 'Orgânico';

  @override
  String get enemyKindEthereal => 'Etéreo';

  @override
  String get elementNeutral => 'Neutro';

  @override
  String get elementFire => 'Fogo';

  @override
  String get elementAqua => 'Aqua';

  @override
  String get elementElec => 'Elétrico';

  @override
  String get elementWood => 'Madeira';

  @override
  String get bestiaryTierCommon => 'Comum';

  @override
  String get bestiaryTierElite => 'Elite';

  @override
  String get bestiaryTierBoss => 'Chefe';

  @override
  String get bestiaryGruntGunDesc => 'Capanga armado com um rifle de assalto.';

  @override
  String get bestiaryGruntDuckDesc =>
      'Fica posicionado agachado, disparando rajadas de tiros.';

  @override
  String get bestiaryGruntMeleeDesc => 'Treinado no combate corpo-a-corpo.';

  @override
  String get bestiaryGruntGrenadeDesc =>
      'Granadeiro, utiliza granadas incendiárias.';

  @override
  String get bestiaryGruntArtilleryDesc => 'Opera um morteiro.';

  @override
  String get bestiarySentryDesc => 'Torreta retrátil.';

  @override
  String get bestiaryRoosterDesc => 'Galo ciborgue, avança rapidamente.';

  @override
  String get bestiaryBruteDesc =>
      'Usa um escudo frontal e está armado com uma escopeta. Espere ele abaixar o escudo para atacar, ou ataque pelos flancos.';

  @override
  String get bestiaryDiggerDesc => 'Engenheiro especialista em túneis.';

  @override
  String get bestiaryPrismDesc =>
      'Armado com uma submetralhadora; sempre anda em dupla.';

  @override
  String get bestiaryLavaGuardDesc =>
      'Peça de artilharia automática que dispara morteiros e granadas incendiárias.';

  @override
  String get bestiaryTwoHeadDesc =>
      'Aberração criada em laboratório, armada com uma submetralhadora e granadas.';

  @override
  String get bestiaryTankDesc =>
      'Tanque de guerra leve modelo TAURUS-RTX74, armado com lança-mísseis e metralhadora.';

  @override
  String get bestiaryColonelDesc =>
      'Comandante tático de toda a operação, sempre acompanhado de guarda-costas.';

  @override
  String get bestiaryArgosDesc =>
      'Mainframe central da base. Possui uma IA autônoma.';

  @override
  String get bestiaryEtWarriorDesc =>
      'Nativo armado com uma espécie de arma de haste, bastante ágil.';

  @override
  String get bestiaryEtGunnerDesc =>
      'Nativo armado com uma espécie de canhão improvisado, bastante ágil.';

  @override
  String get bestiaryEtTrapDesc =>
      'Criatura que espreita debaixo da terra; é preciso atraí-la para expô-la.';

  @override
  String get bestiaryEtShamanDesc =>
      'Espécie de xamã dos nativos, cria esferas de energia.';

  @override
  String get bestiaryEtShieldBearerDesc =>
      'Nativo com uma espécie de escudo de energia frontal rudimentar; costuma proteger outros.';

  @override
  String get bestiaryEtHealerDesc =>
      'Espécie de curandeiro dos nativos, elimine-o primeiro.';

  @override
  String get bestiarySentinelDesc =>
      'Antiga arma de defesa automática das ruínas, dispara fogo de varredura.';

  @override
  String get bestiaryScarabDesc =>
      'Espécie de drone explosivo, anda em enxames.';

  @override
  String get bestiaryLeaperDesc => 'Besta nativa que ataca com longos saltos.';

  @override
  String get bestiaryLaserDroneDesc =>
      'Drone de vigilância das ruínas. Muito ágil, trava a mira no seu painel e dispara um laser (15).';

  @override
  String get bestiaryEtRiderDesc =>
      'Nativo que cavalga uma besta de carga, cuidado com suas investidas.';

  @override
  String get bestiaryRuinGolemDesc =>
      'Antigo construto das ruínas, demole tudo ao seu redor.';

  @override
  String get bestiaryEtChampionDesc =>
      'Guerreiro veterano da tribo. Alterna um corte que alcança 2 painéis em linha e outro que varre a coluna inteira (25).';

  @override
  String get bestiaryPriestessDesc =>
      'Sacerdotisa dos nativos, cria ilusões e se mistura entre elas.';

  @override
  String get bestiaryPortalDesc =>
      'Antiga tecnologia de portais presente nas ruínas, utilizada pelos nativos.';

  @override
  String get bestiaryTribeKingDesc =>
      'Líder tribal dos nativos. Seus totens de energia o mantêm invulnerável.';

  @override
  String get bestiaryHighPriestDesc =>
      'Alto sacerdote dos nativos, interrompa seu ritual antes que seja completado.';

  @override
  String get bestiarySerpentDesc =>
      'Antigo construto que espreita as ruínas, venerado como deus pelos nativos.';

  @override
  String get bestiaryShadowGunDesc =>
      'Ser que dispara algum tipo de projétil de energia escura.';

  @override
  String get bestiaryShadowFlyDesc =>
      'Ser flutuante que parece desaparecer e dispara esferas de energia escura.';

  @override
  String get bestiaryShadowJumperDesc =>
      'Besta predadora que se materializa no momento do bote.';

  @override
  String get bestiaryShadowNestDesc => 'Ninho de criaturas nefastas.';

  @override
  String get bestiaryPredatorDesc =>
      'Predador que some nas sombras e reaparece para dar um bote certeiro; atraia-o para uma armadilha.';

  @override
  String get bestiaryStalkerDesc => 'Ataca com uma rajada de energia escura.';

  @override
  String get bestiaryVoidEyeDesc =>
      'Ao se partir, solta Hemisférios e fica invulnerável.';

  @override
  String get rarityCommon => 'Comum';

  @override
  String get rarityUncommon => 'Incomum';

  @override
  String get rarityRare => 'Raro';

  @override
  String get familyProjectile => 'Projétil';

  @override
  String get familyExplosive => 'Explosivo';

  @override
  String get familyEnergy => 'Energia';

  @override
  String get familyMelee => 'Corpo-a-corpo';

  @override
  String get familyEquipment => 'Equipamento';

  @override
  String get familyConsumable => 'Consumível';

  @override
  String get familyTactical => 'Tático';

  @override
  String get deckTestName => 'teste e animação';

  @override
  String get deckTestTagline => 'Testar animações das cartas.';

  @override
  String get deckStandardName => 'Kit Padrão';

  @override
  String get deckStandardTagline =>
      'Esteja equipado e preparado para qualquer desafio.';

  @override
  String get deckProjectileName => 'Projéteis';

  @override
  String get deckProjectileTagline =>
      'Armado até os dentes. Encare seus inimigos com puro poder de fogo.';

  @override
  String get deckMeleeName => 'Corpo-a-corpo';

  @override
  String get deckMeleeTagline =>
      'Seja mestre do combate corpo-a-corpo. Enfrente seus inimigos cara a cara.';

  @override
  String get deckEnergyName => 'Energia';

  @override
  String get deckEnergyTagline =>
      'Usando as armas mais avançadas. Cause dano em área e incapacite seus inimigos.';

  @override
  String get deckExplosiveName => 'Explosivos';

  @override
  String get deckExplosiveTagline =>
      'Especialize-se em explosivos. Mande seus problemas pelos ares.';

  @override
  String get cardViewCancel => 'Cancelar';

  @override
  String get chipShotName => 'Tiro Rápido';

  @override
  String get chipShotDesc => 'Dispara um projétil.';

  @override
  String get chipCannonName => 'Tiro Mirado';

  @override
  String get chipCannonDesc => 'Dispara um projétil.';

  @override
  String get chipSmgName => 'SMG';

  @override
  String get chipSmgDesc => 'Rajada de 3 tiros.';

  @override
  String get chipShotgunName => 'Escopeta';

  @override
  String get chipShotgunDesc => 'Acerta o alvo e o painel atrás.';

  @override
  String get chipVShotName => 'Plasma';

  @override
  String get chipVShotDesc => 'Acerta o alvo e as diagonais atrás dele.';

  @override
  String get chipMeltaName => 'Melta';

  @override
  String get chipMeltaDesc => 'Acerta toda a linha à sua frente.';

  @override
  String get chipMissileName => 'Míssil';

  @override
  String get chipMissileDesc => 'Explode em cruz no primeiro alvo da linha.';

  @override
  String get chipBatonName => 'Cacetete';

  @override
  String get chipBatonDesc => 'Golpe frontal que atordoa por 3 s.';

  @override
  String get chipSwordName => 'Espada';

  @override
  String get chipSwordDesc => 'Golpeia a coluna a frente.';

  @override
  String get chipShoulderBashName => 'Ombrada';

  @override
  String get chipShoulderBashDesc => 'Golpe frontal que empurra o alvo.';

  @override
  String get chipEnergyWhipName => 'Chicote de Energia';

  @override
  String get chipEnergyWhipDesc =>
      'Acerta os 2 painéis à frente e puxa quem está no segundo.';

  @override
  String get chipSeismicHammerName => 'Martelo Sísmico';

  @override
  String get chipSeismicHammerDesc => 'Acerta o painel à frente e o racha.';

  @override
  String get chipGrenadeName => 'Granada';

  @override
  String get chipGrenadeDesc => 'Atira no 3º painel à frente. Uso único.';

  @override
  String get chipIncendiaryGrenadeName => 'Granada Incendiária';

  @override
  String get chipIncendiaryGrenadeDesc =>
      'Atira no 3º painel à frente: centro vira Lava. Uso único.';

  @override
  String get chipSmokeGrenadeName => 'Granada de Fumaça';

  @override
  String get chipSmokeGrenadeDesc =>
      'Atira no 3º painel à frente: deixa Fumaça. Uso único.';

  @override
  String get chipStunGrenadeName => 'Granada Atordoante';

  @override
  String get chipStunGrenadeDesc =>
      'Atira no 3º painel à frente: atordoa. Uso único.';

  @override
  String get chipRecoverName => 'Primeiros Socorros';

  @override
  String get chipRecoverDesc => 'Recupera 10 de vida. Uso único.';

  @override
  String get chipAtkBoostName => 'Bala Oca';

  @override
  String get chipAtkBoostDesc => 'O próximo ataque causa +10 de dano.';

  @override
  String get chipEnergyDrinkName => 'Energético';

  @override
  String get chipEnergyDrinkDesc => '+2 de Energia neste turno.';

  @override
  String get chipEnergyTankName => 'Tanque de Energia';

  @override
  String get chipEnergyTankDesc =>
      '+1 de Energia máxima até o fim da luta. Uso único.';

  @override
  String get chipPowerGeneratorName => 'Gerador de Energia';

  @override
  String get chipPowerGeneratorDesc =>
      'A carga carrega 20% mais rápido até o fim da luta. Uso único.';

  @override
  String get chipCrackerName => 'Rachador';

  @override
  String get chipCrackerDesc => 'Projetil que racha o painel do alvo .';

  @override
  String get chipBubblePushName => 'Canhão d\'agua';

  @override
  String get chipBubblePushDesc => 'Molha e empurra o alvo.';

  @override
  String get chipCrossFlameName => 'Chama Cruzada';

  @override
  String get chipCrossFlameDesc =>
      'Lançada no primeiro inimigo da linha, por cima de obstáculos: explode em cruz.';

  @override
  String get chipThunderLanceName => 'Lança Trovão';

  @override
  String get chipThunderLanceDesc =>
      'Acerta as 3 colunas inimigas da sua linha.';

  @override
  String get chipBarrierName => 'Escudo de Energia';

  @override
  String get chipBarrierDesc => 'Anula o próximo dano. Dura até 5 s.';

  @override
  String get chipMirrorName => 'Escudo Refletor';

  @override
  String get chipMirrorDesc =>
      'Escudo no seu painel por 5 s: devolve tiros inimigos com o dobro do dano.';

  @override
  String get chipSeedGrassName => 'Semear Grama';

  @override
  String get chipSeedGrassDesc => 'Seus painéis viram Grama por 15 s.';

  @override
  String get chipAreaStealName => 'Avanço';

  @override
  String get chipAreaStealDesc =>
      'Rouba uma coluna inimiga, causa 5 de dano e empurra quem lá estiver.';

  @override
  String get chipBarricadeName => 'Barricada';

  @override
  String get chipBarricadeDesc =>
      'Barricada de 40 HP à sua frente. Bloqueia tiros inimigos.';

  @override
  String get chipMineName => 'Mina';

  @override
  String get chipMineDesc => 'Mina escondida no lado inimigo: 40 de dano.';

  @override
  String get chipTurretName => 'Drone';

  @override
  String get chipTurretDesc =>
      'Drone de 30 HP que atira 5 de dano por segundo por 10 s.';

  @override
  String get chipHookName => 'Gancho';

  @override
  String get chipHookDesc =>
      'Puxa o primeiro alvo da linha para a frente e o atordoa.';

  @override
  String get chipCryoGrenadeName => 'Criogranada';

  @override
  String get chipCryoGrenadeDesc =>
      'Atira no 3º painel à frente: molha e centro congela. Uso único.';

  @override
  String get chipEmpName => 'Pulso EMP';

  @override
  String get chipEmpDesc =>
      'Atira no 3º painel à frente: derruba escudos. Uso único.';

  @override
  String get chipNeuralVineName => 'Vinha Neural';

  @override
  String get chipNeuralVineDesc => 'Projetil que enraíza o alvo por 3 s.';

  @override
  String get chipLaserSightName => 'Mira Laser';

  @override
  String get chipLaserSightDesc => 'Marca o primeiro alvo da linha.';

  @override
  String get chipOverchargeName => 'Sobrecarga';

  @override
  String get chipOverchargeDesc =>
      'A próxima carta de Ataque conta 2 vezes na corrente.';

  @override
  String get chipTractorBeamName => 'Feixe Trator';

  @override
  String get chipTractorBeamDesc => 'Puxa 1 painel todos os inimigos da linha.';

  @override
  String get chipTeslaCoilName => 'Bobina Tesla';

  @override
  String get chipTeslaCoilDesc =>
      'Bobina de 30 HP na frente: causa 5 de dano de energia.';

  @override
  String get chipOverclockName => 'Overclock';

  @override
  String get chipOverclockDesc => 'A próxima carta é usada 2 vezes. Uso único.';

  @override
  String get chipSniperName => 'Rifle de Precisão';

  @override
  String get chipSniperDesc =>
      'Dispare um projetil; +15 se o alvo estiver na coluna do fundo.';

  @override
  String get chipIncendiaryRoundName => 'Bala Incendiária';

  @override
  String get chipIncendiaryRoundDesc =>
      'Dispare um projetil que incendeia o alvo.';

  @override
  String get chipPiercingShotName => 'Tiro Perfurante';

  @override
  String get chipPiercingShotDesc => 'Dispare um projetil que atravessa alvos.';

  @override
  String get chipTranqDartName => 'Dardo Tranquilizante';

  @override
  String get chipTranqDartDesc => 'Dispare um projetil que atordoa o alvo.';

  @override
  String get chipFragGrenadeName => 'Granada Frag.';

  @override
  String get chipFragGrenadeDesc =>
      'Atira no 3º painel à frente: explode num quadrado 3x3. Uso único.';

  @override
  String get chipMortarName => 'Morteiro';

  @override
  String get chipMortarDesc => 'Bombardeia a coluna do fundo. Uso único.';

  @override
  String get chipFissureBombName => 'Bomba de Fissura';

  @override
  String get chipFissureBombDesc =>
      'Atira no 3º painel à frente: racha a coluna. Uso único.';

  @override
  String get chipFusionLaserName => 'Laser de Fusão';

  @override
  String get chipFusionLaserDesc =>
      'Laser que atravessa toda a linha; o painel do primeiro alvo vira Lava.';

  @override
  String get chipFreezeRayName => 'Raio Congelante';

  @override
  String get chipFreezeRayDesc => 'Raio que molha o alvo e congela seu painél';

  @override
  String get chipSteadyBeamName => 'Feixe Contínuo';

  @override
  String get chipSteadyBeamDesc => 'Feixe Contínuo de energia.';

  @override
  String get chipDaggerName => 'Adaga';

  @override
  String get chipDaggerDesc => 'Golpe frontal.';

  @override
  String get chipThermalBladeName => 'Lâmina Térmica';

  @override
  String get chipThermalBladeDesc =>
      'Golpeia a coluna a frente e incendeia os alvos.';

  @override
  String get chipScytheName => 'Foice';

  @override
  String get chipScytheDesc => 'Golpeia os 2 painéis diagonais à frente.';

  @override
  String get chipHydraulicFistName => 'Punho Hidráulico';

  @override
  String get chipHydraulicFistDesc =>
      'Golpe frontal que empurra o alvo 3 painéis.';

  @override
  String get chipFireTurretName => 'Torre Incendiária';

  @override
  String get chipFireTurretDesc =>
      'Torre de 30 HP que causa 5 de dano a cada 2 s por 10 s; alvos são incendiados.';

  @override
  String get chipMinefieldName => 'Campo Minado';

  @override
  String get chipMinefieldDesc =>
      '2 minas escondidas no lado inimigo: 25 de dano cada.';

  @override
  String get chipStimulantName => 'Estimulante';

  @override
  String get chipStimulantDesc => '+3 de Energia neste turno. Uso único.';

  @override
  String get chipSpecialAmmoName => 'Munição Especial';

  @override
  String get chipSpecialAmmoDesc =>
      'Suas cartas de Projétil causam +3 de dano até o fim da luta. Uso único.';

  @override
  String get chipCombatScanName => 'Análise de Combate';

  @override
  String get chipCombatScanDesc =>
      'Marca todos os inimigos por 3 s: cada acerto causa +5.';

  @override
  String get chipJammerName => 'Interferência';

  @override
  String get chipJammerDesc => 'Atordoa todos os inimigos por 3 s.';

  @override
  String get chipDashName => 'Investida';

  @override
  String get chipDashDesc =>
      'Avança até a frente do seu lado e golpeia o painel à frente.';

  @override
  String get chipMedicDroneName => 'Drone Médico';

  @override
  String get chipMedicDroneDesc =>
      'Drone de 20 HP que cura 2 de vida por segundo por 8 s.';

  @override
  String get chipDomeGeneratorName => 'Gerador de Domo';

  @override
  String get chipDomeGeneratorDesc =>
      'Anula os 3 próximos danos. Dura até 10 s.';

  @override
  String get chipRepairKitName => 'Kit de Reparos';

  @override
  String get chipRepairKitDesc =>
      'Recupera 5 de vida e remove os status negativos. Uso único.';

  @override
  String get chipNanobotsName => 'Nanobots';

  @override
  String get chipNanobotsDesc =>
      'Regenera 1 de vida por segundo por 15 s. Uso único.';

  @override
  String get chipTacticalReloadName => 'Recarga Tática';

  @override
  String get chipTacticalReloadDesc => 'Compra 2 cartas (máximo 7 cartas).';

  @override
  String get chipResonanceName => 'Pulso Ressonante';

  @override
  String get chipResonanceDesc =>
      'Projetil de energia: dano extra pela posição na corrente.';

  @override
  String get chipWildcardName => 'Coringa';

  @override
  String get chipWildcardDesc =>
      'A próxima carta de Ataque conta como da família da corrente atual.';

  @override
  String get chipAdrenalineName => 'Adrenalina';

  @override
  String get chipAdrenalineDesc =>
      'Os 3 próximos ataques causam +5 de dano. Uso único.';

  @override
  String get chipRicochetName => 'Ricochete';

  @override
  String get chipRicochetDesc =>
      'Atira um projétil que rebate em um alvo aleatório.';

  @override
  String get chipVoltaicArcName => 'Arco Voltaico';

  @override
  String get chipVoltaicArcDesc =>
      'Projétil de energia que salta para um inimigo adjacente ao alvo';

  @override
  String get chipHomingRocketName => 'Foguete Teleguiado';

  @override
  String get chipHomingRocketDesc =>
      'Acerta alvo com menos vida; explode em cruz. Uso único.';

  @override
  String get chipC4Name => 'Carga C4';

  @override
  String get chipC4Desc =>
      'Gruda no primeiro inimigo da linha e explode em cruz 3 s depois. Uso único.';

  @override
  String get chipTntName => 'TNT';

  @override
  String get chipTntDesc =>
      'Lançada uma tnt no 3º painel à frente, que explode 2 s depois. Uso único.';

  @override
  String get chipAssistedAimName => 'Mira Assistida';

  @override
  String get chipAssistedAimDesc =>
      'O próximo tiro acerta o alvo com menos vida, em qualquer linha.';

  @override
  String get chipHologramName => 'Holograma';

  @override
  String get chipHologramDesc =>
      'Isca de 40 HP no seu painel por 5 s: Atrai inimigos.';

  @override
  String get chipSpearName => 'Lança';

  @override
  String get chipSpearDesc =>
      'Lança que empurra o alvo e crava no chão bloqueando movimentos inimigos.';

  @override
  String get chipEnergyCannonName => 'Canhão de braço';

  @override
  String get chipEnergyCannonDesc => 'Projetil de energia.';

  @override
  String get chipPolearmName => 'Arma de Haste';

  @override
  String get chipPolearmDesc =>
      'Golpeia os 2 painéis à frente e empurra o alvo que estiver no segundo painel.';

  @override
  String get chipBugName => 'Bug';

  @override
  String get chipBugDesc => 'Não faz nada.';

  @override
  String get chipWhisperName => 'Sussurro';

  @override
  String get chipWhisperDesc => 'Ao ser comprada, causa 2 de dano em você.';

  @override
  String get chipExecutionShotName => 'Tiro de Execução';

  @override
  String get chipExecutionShotDesc =>
      'Dispara um projetil; +20 de dano se o alvo estiver abaixo de 30% da vida.';

  @override
  String get chipStackingRoundName => 'Tiro Contínuo';

  @override
  String get chipStackingRoundDesc =>
      'Dispara um projetil. +5 de dano em todas as copias desta carta.';

  @override
  String get chipStaticDischargeName => 'Descarga Estática';

  @override
  String get chipStaticDischargeDesc =>
      'Dispara um projetil de energia; se o alvo estiver Molhado, atordoa por 1 s.';

  @override
  String get chipConductorName => 'Condutor';

  @override
  String get chipConductorDesc =>
      'Projetil de energia; se o alvo estiver Molhado, salta para todos os alvos molhados.';

  @override
  String get chipQuantumAnchorName => 'Ancoragem Quântica';

  @override
  String get chipQuantumAnchorDesc =>
      'Dispara um projetil de energia; um alvo Etéreo atingido fica sólido por 3 s.';

  @override
  String get chipNetworkSurgeName => 'Sobrecarga de Rede';

  @override
  String get chipNetworkSurgeDesc => 'Atinge todas as Máquinas da arena.';

  @override
  String get chipSweepLaserName => 'Laser de Varredura';

  @override
  String get chipSweepLaserDesc =>
      'Dispara laseres nos primeiros alvos das 3 linhas.';

  @override
  String get chipDetonatorName => 'Detonador';

  @override
  String get chipDetonatorDesc =>
      'Cada inimigo Queimando leva o dano da carta e deixa de queimar.';

  @override
  String get chipGravityGrenadeName => 'Granada Grav.';

  @override
  String get chipGravityGrenadeDesc =>
      'Atira no 3º painel à frente: atrai os alvos para o centro. Uso único.';

  @override
  String get chipParryName => 'Aparar';

  @override
  String get chipParryDesc =>
      'Por 3 s, apara todo ataque e revida no primeiro inimigo da sua linha.';

  @override
  String get chipAcrobaticLeapName => 'Salto Acrobático';

  @override
  String get chipAcrobaticLeapDesc =>
      'Golpeia o painel à frente e recua 1 painel.';

  @override
  String get chipVampireBladeName => 'Lâmina Vampírica';

  @override
  String get chipVampireBladeDesc =>
      'Golpe frontal que cura metade do dano causado.';

  @override
  String get chipAmmoKitName => 'Kit de Munição';

  @override
  String get chipAmmoKitDesc =>
      'Põe 2 Tiros Rápidos na mão, nesta luta. Uso único.';

  @override
  String get chipRecycleCapsuleName => 'Reciclagem';

  @override
  String get chipRecycleCapsuleDesc =>
      'A última carta usada volta do descarte para a mão. Uso único.';

  @override
  String get chipReserveBatteryName => 'Bateria Reserva';

  @override
  String get chipReserveBatteryDesc =>
      'A Energia que sobrar neste turno passa para a próxima. Uso único.';

  @override
  String get chipStabilizerName => 'Estabilizador';

  @override
  String get chipStabilizerDesc =>
      'As cartas da próxima mão custam 1 a menos. Uso único.';

  @override
  String get chipEmergencySyringeName => 'Seringa Emergêncial';

  @override
  String get chipEmergencySyringeDesc =>
      'Cura 25 de vida se você estiver abaixo de 30% da vida; senão, cura 5. Uso único.';

  @override
  String get chipFreezeSprayName => 'Nitrogenio Líq.';

  @override
  String get chipFreezeSprayDesc => 'Os painéis a sua frente congelam.';

  @override
  String get chipRepairPlatformName => 'Plataforma de Reparo';

  @override
  String get chipRepairPlatformDesc => 'Restaura os painéis do seu lado.';

  @override
  String get chipChargePadName => 'Placa de Recarga';

  @override
  String get chipChargePadDesc =>
      'Seu painel enche a carga 50% mais rápido enquanto você estiver nele, por 10 s.';

  @override
  String get chipRetreatOrderName => 'Intimidar';

  @override
  String get chipRetreatOrderDesc =>
      'Empurra todos os inimigos 1 painel para trás.';

  @override
  String get chipPatternReadingName => 'Leitura de Padrão';

  @override
  String get chipPatternReadingDesc => 'Por 5 s, você leva metade do dano.';

  @override
  String get chipSmgUpDesc => 'Rajada de 4 tiros.';

  @override
  String get chipBatonUpDesc => 'Golpeia a coluna à frente e atordoa por 4 s.';

  @override
  String get chipStunGrenadeUpDesc =>
      'Atira no 3º painel à frente: atordoa por 4 s. Uso único.';

  @override
  String get chipSmokeGrenadeUpDesc =>
      'Atira no 3º painel à frente: deixa Fumaça por 15 s. Uso único.';

  @override
  String get chipRecoverUpDesc => 'Recupera 15 de vida. Uso único.';

  @override
  String get chipAtkBoostUpDesc => 'O próximo ataque causa +20 de dano.';

  @override
  String get chipPowerGeneratorUpDesc =>
      'A carga carrega 30% mais rápido até o fim da luta. Uso único.';

  @override
  String get chipBubblePushUpDesc => 'Molha e empurra o alvo 2 painéis.';

  @override
  String get chipBarrierUpDesc => 'Anula o próximo dano. Dura até 8 s.';

  @override
  String get chipMirrorUpDesc =>
      'Escudo no seu painel por 8 s: devolve tiros inimigos com o dobro do dano.';

  @override
  String get chipAreaStealUpDesc =>
      'Rouba uma coluna inimiga, causa 10 de dano e empurra quem lá estiver.';

  @override
  String get chipBarricadeUpDesc =>
      'Barricada de 60 HP à sua frente. Bloqueia tiros inimigos.';

  @override
  String get chipMineUpDesc => 'Mina escondida no lado inimigo: 60 de dano.';

  @override
  String get chipTurretUpDesc =>
      'Drone de 30 HP que atira 5 de dano por segundo por 15 s.';

  @override
  String get chipLaserSightUpDesc => 'Marca o primeiro alvo da linha por 8 s.';

  @override
  String get chipTractorBeamUpDesc =>
      'Puxa 2 painéis todos os inimigos da linha.';

  @override
  String get chipTeslaCoilUpDesc =>
      'Bobina de 30 HP na frente: causa 5 de dano de energia por 12 s.';

  @override
  String get chipTranqDartUpDesc =>
      'Dispare um projetil que atordoa o alvo por 4 s.';

  @override
  String get chipFireTurretUpDesc =>
      'Torre de 30 HP que causa 5 de dano a cada 2 s por 15 s; alvos são incendiados.';

  @override
  String get chipMinefieldUpDesc =>
      '3 minas escondidas no lado inimigo: 25 de dano cada.';

  @override
  String get chipStimulantUpDesc => '+4 de Energia neste turno. Uso único.';

  @override
  String get chipSpecialAmmoUpDesc =>
      'Suas cartas de Projétil causam +5 de dano até o fim da luta. Uso único.';

  @override
  String get chipCombatScanUpDesc =>
      'Marca todos os inimigos por 5 s: cada acerto causa +5.';

  @override
  String get chipMedicDroneUpDesc =>
      'Drone de 20 HP que cura 2 de vida por segundo por 12 s.';

  @override
  String get chipDomeGeneratorUpDesc =>
      'Anula os 4 próximos danos. Dura até 10 s.';

  @override
  String get chipRepairKitUpDesc =>
      'Recupera 10 de vida e remove os status negativos. Uso único.';

  @override
  String get chipNanobotsUpDesc =>
      'Regenera 1 de vida por segundo por 20 s. Uso único.';

  @override
  String get chipStackingRoundUpDesc =>
      'Dispara um projetil. +8 de dano em todas as copias desta carta.';

  @override
  String get chipAmmoKitUpDesc =>
      'Põe 3 Tiros Rápidos na mão, nesta luta. Uso único.';

  @override
  String get chipEmergencySyringeUpDesc =>
      'Cura 35 de vida se você estiver abaixo de 30% da vida; senão, cura 8. Uso único.';

  @override
  String get chipChargePadUpDesc =>
      'Seu painel enche a carga 50% mais rápido enquanto você estiver nele, por 15 s.';

  @override
  String get chipPatternReadingUpDesc => 'Por 8 s, você leva metade do dano.';

  @override
  String get chipHologramUpDesc =>
      'Isca de 40 HP no seu painel por 8 s: Atrai inimigos.';

  @override
  String get chipAssistedAimUpDesc =>
      'Os 2 próximos tiros acertam o alvo com menos vida, em qualquer linha.';

  @override
  String get chipAdrenalineUpDesc =>
      'Os 3 próximos ataques causam +8 de dano. Uso único.';

  @override
  String get eventLeave => 'Sair';

  @override
  String get eventChooseRelic => 'Escolha uma relíquia';

  @override
  String get eventChooseCard => 'Escolha uma carta';

  @override
  String get eventChooseSecondCard => 'Escolha a segunda carta';

  @override
  String get eventChooseUpgrade => 'Escolha a carta a melhorar';

  @override
  String eventNoticeFound(String name) {
    return 'Você encontrou: $name';
  }

  @override
  String eventNoticeTake(String name) {
    return 'Você leva: $name';
  }

  @override
  String eventNoticeReceive(String name) {
    return 'Você recebe: $name';
  }

  @override
  String eventNoticeAltarGrants(String name) {
    return 'O altar lhe concede: $name';
  }

  @override
  String eventNoticeBecame(String from, String to) {
    return '$from virou $to';
  }

  @override
  String eventAnd(String first, String second) {
    return '$first e $second';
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
    return '$relic (ou +$credits Créditos)';
  }

  @override
  String eventGetCard(String card) {
    return 'Recebe a carta $card';
  }

  @override
  String eventGetOneCard(String card) {
    return 'Recebe 1 $card';
  }

  @override
  String get eventRemoveCard => 'Remove 1 carta';

  @override
  String get eventRemoveUpTo2 => 'Remove até 2 cartas';

  @override
  String get eventUpgradeCard => 'Melhora 1 carta';

  @override
  String get eventRelicOf2 => '1 relíquia entre 2';

  @override
  String get eventRareRelic => '1 relíquia Rara';

  @override
  String get eventRareCardOf3 => '1 carta Rara entre 3';

  @override
  String get eventStunNextFight =>
      'Na próxima luta, os inimigos começam atordoados por 2 s';

  @override
  String get eventOptHack => 'Hackear';

  @override
  String get eventArmoryTitle => 'Arsenal Desprotegido';

  @override
  String get eventArmoryBody =>
      'Um depósito de armas da organização, com o guarda cochilando.';

  @override
  String get eventArmoryOptLoot => 'Saquear o arsenal';

  @override
  String get eventArmoryOptLootCost => '-10 HP (o alarme dispara)';

  @override
  String get eventArmoryOptLootReward => '1 carta de ataque entre 3';

  @override
  String get eventArmoryChooseWeapon => 'Escolha uma arma';

  @override
  String get eventArmoryOptDismantle => 'Desmontar uma arma';

  @override
  String get eventArmoryOptSneak => 'Sair de fininho';

  @override
  String get eventInformantTitle => 'Cela do Informante';

  @override
  String get eventInformantBody =>
      'Um prisioneiro acena da cela: diz que conhece os segredos da base.';

  @override
  String get eventInformantOptFree => 'Libertar o informante';

  @override
  String get eventInformantOptFreeCost =>
      'Luta contra os guardas, sem carta de recompensa';

  @override
  String get eventInformantOptInterrogate => 'Interrogar';

  @override
  String get eventInformantOptIgnore => 'Ignorar';

  @override
  String get eventTerminalTitle => 'Terminal de Segurança';

  @override
  String get eventTerminalBody =>
      'Um terminal da segurança, logado e sem ninguém por perto.';

  @override
  String get eventTerminalOptHackCost => '50%: o alarme chama uma elite';

  @override
  String get eventTerminalOptHackReward => '50%: +75 Créditos';

  @override
  String get eventTerminalHacked => 'Acesso liberado: +75 Créditos';

  @override
  String get eventTerminalOptCopy => 'Copiar os arquivos';

  @override
  String get eventTerminalOptCopyCost => '-1 de Energia base';

  @override
  String get eventTerminalOptCopyReward => '1 relíquia de combate';

  @override
  String get eventTerminalOptShutDown => 'Desligar o terminal';

  @override
  String get eventVaultTitle => 'Cofre da Organização';

  @override
  String get eventVaultBody => 'O cofre onde a gangue guarda o dinheiro sujo.';

  @override
  String get eventVaultOptForce => 'Arrombar na força';

  @override
  String get eventVaultOptBlow => 'Usar um explosivo';

  @override
  String get eventVaultOptBlowCost => 'Gasta 1 Míssil ou Mina do deck';

  @override
  String get eventVaultOptLeave => 'Deixar o cofre';

  @override
  String get eventRangeTitle => 'Campo de Tiro';

  @override
  String get eventRangeBody =>
      'O campo de tiro onde os capangas treinam. Está vazio agora.';

  @override
  String get eventRangeOptPractice => 'Treinar a pontaria';

  @override
  String get eventRangeOptPracticeReward => 'Melhora 1 carta de ataque';

  @override
  String get eventRangeOptHard => 'Treino intenso';

  @override
  String get eventRangeOptHardReward => 'Melhora 2 cartas de ataque';

  @override
  String get eventRangeOptWatch => 'Só observar';

  @override
  String get eventAgentTitle => 'Agente Infiltrado';

  @override
  String get eventAgentBody =>
      'Um colega da polícia, disfarçada de capanga, puxa você num canto.';

  @override
  String get eventAgentOptGear => 'Pegar o equipamento dele';

  @override
  String get eventAgentOptCover => 'Pedir cobertura';

  @override
  String get eventAgentOptCoverReward => 'Recupera 30% do HP e melhora 1 carta';

  @override
  String get eventAgentOptSendAway => 'Mandar ele sair dali';

  @override
  String get eventAgentOptSendAwayReward => '1 carta Rara aleatória';

  @override
  String get eventClinicTitle => 'Enfermaria Clandestina';

  @override
  String get eventClinicBody =>
      'A enfermaria da organização, com uma câmara médica ainda ligada.';

  @override
  String get eventClinicOptChamber => 'Usar a câmara médica';

  @override
  String eventClinicOptChamberCost(String card) {
    return 'Recebe a carta $card (efeito colateral)';
  }

  @override
  String get eventClinicOptSupplies => 'Roubar suprimentos';

  @override
  String eventClinicOptSuppliesReward(String card) {
    return '2 $card';
  }

  @override
  String get eventClinicOptImplant => 'Instalar um implante';

  @override
  String get eventClinicOptImplantReward => '+1 de Energia base';

  @override
  String get eventHangarTitle => 'Hangar de Contrabando';

  @override
  String get eventHangarBody =>
      'Caixas de contrabando empilhadas ao lado de uma nave de carga.';

  @override
  String get eventHangarOptBox => 'Abrir uma caixa misteriosa';

  @override
  String eventHangarOptBoxReward(String card) {
    return '50%: 1 relíquia; 50%: a carta $card';
  }

  @override
  String eventHangarBoxJunk(String card) {
    return 'A caixa só tinha sucata: você recebe $card';
  }

  @override
  String eventHangarBoxRelic(String name) {
    return 'Dentro da caixa: $name';
  }

  @override
  String get eventHangarOptTrade => 'Trocar mercadoria';

  @override
  String get eventHangarOptTradeCost => '1 carta Comum ou Incomum';

  @override
  String get eventHangarOptTradeReward => '1 carta aleatória de raridade maior';

  @override
  String get eventShredderTitle => 'Triturador de Evidências';

  @override
  String get eventShredderBody =>
      'A gangue tritura aqui tudo o que poderia incriminá-la.';

  @override
  String get eventShredderOptShred => 'Destruir arquivos';

  @override
  String eventShredderOptShredCost(int hp) {
    return '-$hp HP por carta';
  }

  @override
  String eventShredderMore(int hp) {
    return 'Destruir mais 1 carta? (-$hp HP)';
  }

  @override
  String get eventShredderOptRecover => 'Recuperar um documento';

  @override
  String get eventShredderOptRecoverReward => '1 carta aleatória de custo 2';

  @override
  String eventShredderRecovered(String name) {
    return 'Você recuperou: $name';
  }

  @override
  String get eventMessHallTitle => 'Refeitório dos Capangas';

  @override
  String get eventMessHallBody =>
      'Os capangas comem distraídos, de costas para a porta.';

  @override
  String get eventMessHallOptSabotage => 'Sabotar a comida';

  @override
  String get eventMessHallOptAmbush => 'Atacar de surpresa';

  @override
  String get eventMessHallOptAmbushCost =>
      'Luta contra uma elite, sem carta de recompensa';

  @override
  String get eventMessHallOptAmbushReward => '1 relíquia entre 2 + 50 Créditos';

  @override
  String get eventMuralTitle => 'Mural dos Ancestrais';

  @override
  String get eventMuralBody =>
      'Uma parede inteira gravada com a história da civilização antiga.';

  @override
  String get eventMuralOptDecipher => 'Decifrar';

  @override
  String get eventMuralOptDecipherReward => '1 carta de Energia entre 3';

  @override
  String get eventMuralChooseEnergy => 'Escolha uma carta de Energia';

  @override
  String get eventMuralOptCopy => 'Copiar os símbolos';

  @override
  String eventMuralKnown(int credits) {
    return 'Você já entende os símbolos: +$credits Créditos';
  }

  @override
  String get eventAltarTitle => 'Altar da Oferenda';

  @override
  String get eventAltarBody =>
      'Um pedestal com a marca de uma mão. A inscrição pede um tributo.';

  @override
  String get eventAltarOptBlood => 'Oferecer sangue';

  @override
  String get eventAltarOptCard => 'Oferecer uma carta';

  @override
  String get eventAltarOptCardReward => 'Melhora outra carta';

  @override
  String get eventFountainTitle => 'Fonte Luminosa';

  @override
  String get eventFountainBody =>
      'Um líquido brilhante que os nativos bebem em seus rituais.';

  @override
  String get eventFountainOptDrink => 'Beber';

  @override
  String eventFountainOptDrinkCost(String card) {
    return 'Recebe a carta $card (alucinação)';
  }

  @override
  String get eventFountainOptDrinkReward => 'Recupera todo o HP';

  @override
  String get eventFountainOptFlask => 'Encher um frasco';

  @override
  String get eventFountainOptFlaskReward => '1 carta Consumível Rara';

  @override
  String get eventNestTitle => 'Ninho do Escaravelho';

  @override
  String get eventNestBody =>
      'Mecanismos antigos zumbem numa câmara cheia de casulos de metal.';

  @override
  String get eventNestOptDisarm => 'Desativar o ninho';

  @override
  String get eventNestOptDisarmCost =>
      'Luta contra 3 Escaravelhos, sem carta de recompensa';

  @override
  String eventNestWon(int credits) {
    return 'Peças valiosas no ninho: +$credits Créditos';
  }

  @override
  String get eventNestOptGrab => 'Arrancar uma peça';

  @override
  String eventNestSpareCoil(int credits) {
    return 'Uma bobina repetida: +$credits Créditos';
  }

  @override
  String eventNestRipped(String name) {
    return 'Você arrancou: $name';
  }

  @override
  String get eventPrisonerTitle => 'Prisioneiro da Tribo';

  @override
  String get eventPrisonerBody =>
      'Um nativo de outra tribo, preso numa jaula de energia, pede ajuda.';

  @override
  String get eventPrisonerOptFree => 'Libertar';

  @override
  String eventPrisonerOptFreeCost(int hp) {
    return '-$hp HP (a jaula dá choque)';
  }

  @override
  String get eventPrisonerOptTrade => 'Trocar informação';

  @override
  String get eventPrisonerOptLeave => 'Deixar';

  @override
  String get eventStasisTitle => 'Câmara de Estase';

  @override
  String get eventStasisBody =>
      'Uma cápsula antiga, ainda ligada, guarda um equipamento intacto.';

  @override
  String get eventStasisOptForce => 'Abrir na força';

  @override
  String get eventStasisOptForceCost =>
      'Luta contra 2 Sentinelas, sem carta de recompensa';

  @override
  String eventStasisOptHackCost(int hp) {
    return '50%: -$hp HP';
  }

  @override
  String get eventStasisOptHackReward => '50%: 1 relíquia';

  @override
  String eventStasisShock(int hp) {
    return 'A cápsula dá um choque: -$hp HP';
  }

  @override
  String eventStasisOpen(String name) {
    return 'A cápsula se abre: $name';
  }

  @override
  String get eventFeastTitle => 'Festa da Colheita';

  @override
  String get eventFeastBody =>
      'A tribo dança em volta de uma fogueira, distraída com o ritual.';

  @override
  String get eventFeastOptLoot => 'Saquear';

  @override
  String eventFeastOptLootReward(int credits) {
    return '+$credits Créditos e 1 carta Comum entre 3';
  }

  @override
  String get eventFeastOptDance => 'Juntar-se à dança';

  @override
  String eventFeastOptDanceReward(int energy) {
    return 'Recupera 30% do HP; +$energy de Energia na próxima luta';
  }

  @override
  String get eventFeastOptSabotage => 'Sabotar';

  @override
  String get eventForgeTitle => 'Forja Ancestral';

  @override
  String get eventForgeBody =>
      'Uma bigorna de plasma que ainda funciona depois de milênios.';

  @override
  String get eventForgeOptForge => 'Forjar';

  @override
  String get eventForgeOptForgeReward => 'Melhora 2 cartas';

  @override
  String get eventForgeOptSmelt => 'Fundir';

  @override
  String get eventForgeOptSmeltCost => 'Remove até 2 cartas de Projétil';

  @override
  String get eventForgeOptSmeltReward => '1 carta Corpo-a-corpo Incomum';

  @override
  String get eventForgeChooseSecond => 'Escolha o segundo Projétil';

  @override
  String get eventForgeChooseWeapon => 'Escolha uma arma forjada';

  @override
  String get eventOracleTitle => 'Oráculo do Totem';

  @override
  String get eventOracleBody =>
      'Um totem fala com voz metálica. Os nativos acham que é um deus.';

  @override
  String get eventOracleOptAsk => 'Perguntar sobre o futuro';

  @override
  String get eventOracleOptAskReward => '1 carta entre 3';

  @override
  String get eventOracleOptDestroy => 'Destruir o totem';

  @override
  String get eventOracleOptDestroyCost =>
      'Luta contra os guardiões, sem carta de recompensa';

  @override
  String get eventOracleOptKneel => 'Ajoelhar';

  @override
  String get eventBridgeTitle => 'Ponte Quebrada';

  @override
  String get eventBridgeBody =>
      'Uma passarela sobre o abismo, com painéis soltos e instáveis.';

  @override
  String get eventBridgeOptJump => 'Pular';

  @override
  String eventBridgeOptJumpCost(int hp) {
    return '30%: cai e perde $hp HP';
  }

  @override
  String eventBridgeOptJumpReward(int credits) {
    return '70%: +$credits Créditos e 1 carta';
  }

  @override
  String eventBridgeFell(int hp) {
    return 'Você escorrega e cai: -$hp HP';
  }

  @override
  String eventBridgeCrossed(int credits, String card) {
    return 'Do outro lado: +$credits Créditos e $card';
  }

  @override
  String get eventBridgeOptBuild => 'Construir com cartas';

  @override
  String get eventBridgeMore => 'Usar mais 1 carta?';

  @override
  String get eventArchiveTitle => 'Arquivo dos Últimos Dias';

  @override
  String get eventArchiveBody =>
      'Telas holográficas tocam a última transmissão da civilização: gritos, e uma forma que nenhuma câmera consegue focar.';

  @override
  String get eventArchiveOptWatch => 'Assistir até o fim';

  @override
  String get eventArchiveOptCopy => 'Copiar os dados';

  @override
  String get eventArchiveOptOff => 'Desligar';

  @override
  String get eventFledTitle => 'Os Que Fugiram';

  @override
  String get eventFledBody =>
      'Centenas de nativos petrificados no meio da corrida, todos olhando para o mesmo ponto atrás de você.';

  @override
  String get eventFledOptSearch => 'Revistar os corpos';

  @override
  String get eventFledOptSearchCost =>
      '50%: luta contra os Ecos, sem carta de recompensa';

  @override
  String get eventFledOptSearchReward => '1 relíquia';

  @override
  String eventFledOnBodies(String name) {
    return 'Nos corpos: $name';
  }

  @override
  String get eventFledOptFollow => 'Seguir o olhar deles';

  @override
  String get eventSleeperTitle => 'Câmara do Sono Eterno';

  @override
  String get eventSleeperBody =>
      'Algo dorme, preso por correntes do tamanho de prédios. As correntes estão rachadas.';

  @override
  String get eventSleeperOptChains => 'Reforçar as correntes';

  @override
  String get eventSleeperOptChainsCost => 'Remove 2 cartas';

  @override
  String eventSleeperOptChainsReward(int percent) {
    return 'O boss do ato começa com -$percent% de HP';
  }

  @override
  String get eventSleeperChooseSecond => 'Escolha a segunda carta a remover';

  @override
  String get eventSleeperOptLink => 'Roubar um elo';

  @override
  String eventSleeperSpareLink(int credits) {
    return 'Um elo repetido: +$credits Créditos';
  }

  @override
  String get eventSleeperOptTiptoe => 'Sair na ponta dos pés';

  @override
  String get eventWhisperTitle => 'Sussurro na Escuridão';

  @override
  String get eventWhisperBody =>
      'Uma voz sem boca promete poder. Ela sabe seu nome e o número do seu distintivo.';

  @override
  String get eventWhisperOptPact => 'Aceitar o pacto';

  @override
  String get eventWhisperOptPactCost => 'Recebe 2 Sussurros';

  @override
  String get eventWhisperOptPactReward =>
      'Melhora todas as cartas de uma família';

  @override
  String get eventWhisperChooseFamily => 'Escolha uma família';

  @override
  String eventWhisperFamilyDescription(String family) {
    return 'Melhora todas as cartas de $family';
  }

  @override
  String get eventWhisperOptAnswer => 'Responder com voz de prisão';

  @override
  String get eventWhisperOptAnswerCost =>
      'Luta contra um elite, sem a recompensa de sempre';

  @override
  String get eventWhisperOptEars => 'Tapar os ouvidos';

  @override
  String get eventLibraryTitle => 'Biblioteca Viva';

  @override
  String get eventLibraryBody =>
      'Livros de carne e metal que se reescrevem enquanto você lê.';

  @override
  String get eventLibraryOptRead => 'Ler um livro';

  @override
  String get eventLibraryOptReadReward =>
      'Uma carta vira outra da mesma raridade, já melhorada';

  @override
  String get eventLibraryOptBurn => 'Queimar a biblioteca';

  @override
  String eventLibraryOptBurnReward(String bug, String whisper) {
    return 'Remove todas as cartas $bug e $whisper';
  }

  @override
  String get eventMirrorTitle => 'Espelho Errado';

  @override
  String get eventMirrorBody =>
      'Seu reflexo se move meio segundo atrasado. Depois, meio segundo adiantado.';

  @override
  String get eventMirrorOptTouch => 'Tocar o espelho';

  @override
  String get eventMirrorOptTouchReward => 'Duplica 1 carta';

  @override
  String eventMirrorTwo(String name) {
    return 'Agora você tem duas: $name';
  }

  @override
  String get eventMirrorOptBreak => 'Quebrar o espelho';

  @override
  String get eventMirrorOptBreakCost =>
      'Luta contra o seu Reflexo, sem a recompensa de sempre';

  @override
  String get eventMirrorOptBreakReward => '2 cartas Incomuns';

  @override
  String eventMirrorWon(String cards) {
    return 'Do espelho: $cards';
  }

  @override
  String get eventMirrorOptTurn => 'Virar de costas';

  @override
  String get eventSurvivorTitle => 'Último Sobrevivente';

  @override
  String get eventSurvivorBody =>
      'Um nativo velhíssimo, meio fundido à parede, ainda vivo e lúcido.';

  @override
  String get eventSurvivorOptStory => 'Ouvir a história';

  @override
  String eventSurvivorOptStoryReward(int battles) {
    return 'Recupera 50% do HP; +1 de Energia nas próximas $battles lutas';
  }

  @override
  String get eventSurvivorOptMercy => 'Dar um fim misericordioso';

  @override
  String get eventNamelessTitle => 'Altar do Inominável';

  @override
  String get eventNamelessBody =>
      'Um altar sem inscrição alguma. Todas as outras salas apontam para cá.';

  @override
  String get eventNamelessOptMaxHp => 'Oferecer HP máximo';

  @override
  String get eventNamelessOptMaxHpReward => '1 relíquia de boss entre 3';

  @override
  String get eventNamelessOptBadge => 'Oferecer o distintivo';

  @override
  String get eventNamelessOptBadgeCost => 'Perde todos os Créditos';

  @override
  String get eventNamelessOptBadgeReward => '2 relíquias Raras';

  @override
  String get eventNamelessOptDesecrate => 'Profanar';

  @override
  String get eventNamelessOptDesecrateCost =>
      'Luta contra os Acólitos, sem carta de recompensa';

  @override
  String get eventRiftTitle => 'Fenda no Real';

  @override
  String get eventRiftBody =>
      'Uma rachadura no ar. Do outro lado, a mesma sala, com outra versão de você já morta.';

  @override
  String get eventRiftOptGear => 'Pegar o equipamento dela';

  @override
  String get eventRiftOptGearReward => '1 carta e 1 relíquia aleatórias';

  @override
  String get eventRiftOptClose => 'Fechar a fenda';

  @override
  String get eventTransmissionTitle => 'Transmissão para a Base';

  @override
  String get eventTransmissionBody =>
      'Um terminal de comunicação ainda funciona. Dá pra pedir reforço, ou avisar a galáxia.';

  @override
  String get eventTransmissionOptSupplies => 'Pedir suprimento';

  @override
  String eventTransmissionOptSuppliesReward(int credits) {
    return '+$credits Créditos; 1 item de graça na próxima loja';
  }

  @override
  String get eventTransmissionOptAlert => 'Mandar o alerta';

  @override
  String get eventTransmissionOptAlertReward =>
      'Começa a luta contra o boss do ato com Escudo de Energia';

  @override
  String get eventTransmissionOptNoRisk => 'Não arriscar';

  @override
  String get manualPrev => '< Anterior';

  @override
  String get manualNext => 'Próxima >';

  @override
  String get manualIndex => 'Índice';

  @override
  String get manualBossTag => 'Chefe';

  @override
  String manualEnemyStats(int hp, String kind) {
    return 'HP $hp · $kind';
  }

  @override
  String get manualMissionTitle => 'A missão';

  @override
  String get manualMissionIntro =>
      'Você é uma *policial espacial*. Sem parceiro e sem reforços, vai atender uma ocorrência em um remoto planeta...';

  @override
  String get manualMissionActs =>
      'Cada partida tem *3 Atos*. Em cada um você sobe um mapa até o chefe no topo.';

  @override
  String get manualMissionDeck =>
      'Você luta com um *deck de cartas* que cresce a cada vitória.';

  @override
  String get manualControlsTitle => 'Controles';

  @override
  String get manualControlsSwipe =>
      '*Deslize o dedo* em qualquer lugar: a policial anda uma casa.';

  @override
  String get manualControlsDrag =>
      '*Continue arrastando* sem soltar para andar mais.';

  @override
  String get manualControlsTap =>
      '*Toque numa carta* para usá-la. *Segure* para lê-la: a luta pausa.';

  @override
  String get manualControlsTwoFingers =>
      'Dá para segurar uma carta com um dedo e deslizar com outro.';

  @override
  String get manualControlsKeyboard =>
      'Teclado e mouse: *setas* ou *WASD* movem. *Passe o mouse* numa carta para lê-la; *clique e solte* nela para usar.';

  @override
  String get manualControlsIcons =>
      'Os ícones no topo mostram o *deck* e *pausam*. Toque em qualquer lugar para fechar.';

  @override
  String get manualControlsFreeze =>
      'A cada mão nova a batalha *congela* até você agir: planeje.';

  @override
  String get manualBattleTitle => 'A batalha';

  @override
  String get manualBattleGrid =>
      'Grade de *6×3*: 2 colunas suas (vermelhas), 2 neutras (cinza) e 2 dos inimigos (azuis). Você anda pelas suas e pelas neutras.';

  @override
  String get manualBattleFacing =>
      'A policial atira e golpeia sempre para a direita.';

  @override
  String get manualBattleWarning =>
      'Painéis em vermelho e o *sinal de alerta* piscando sobre o inimigo avisam onde e quando o ataque vai cair.';

  @override
  String get manualBattleTurn =>
      'A cada *10 s* o medidor de turno enche: a mão vai para o descarte e você compra *5 cartas*.';

  @override
  String get manualBattleEnergy =>
      'Cada mão traz *3 de Energia*. A carta custa o número azul; o vermelho é o dano. A Energia que sobra *não acumula*.';

  @override
  String get manualBattleSingleUse =>
      'Cartas de *uso único* saem do deck até o fim da luta.';

  @override
  String get manualChainsTitle => 'Correntes';

  @override
  String get manualChainsRule =>
      'Cartas da *mesma família* com até *2 s* entre elas formam uma corrente: a 2ª causa *×1,25*, a 3ª *×1,5* e um status.';

  @override
  String manualChainsStatus(String family, String status) {
    return '$family: a 3ª deixa o alvo *$status*.';
  }

  @override
  String get manualChainsNeutral =>
      'Equipamento, Consumível e Tático não quebram a corrente.';

  @override
  String get manualStatusNameMarked => 'Marcado';

  @override
  String get manualStatusNameBurning => 'Queimando';

  @override
  String get manualStatusNameStunned => 'Atordoado';

  @override
  String get manualStatusNameRooted => 'Enraizado';

  @override
  String get manualFoesTitle => 'Inimigos e status';

  @override
  String get manualFoesMachine => '*Máquina*: Projétil -50%; Energia +100%.';

  @override
  String get manualFoesOrganic => '*Orgânico*: Projétil +50%; Energia -50%.';

  @override
  String get manualFoesEthereal =>
      '*Etéreo*: em fase, Projétil e Corpo-a-corpo o atravessam e Explosivo causa -50%. Fica sólido ao atacar, Enraizado e por 2 s depois de levar um Explosivo.';

  @override
  String get manualFoesShields =>
      'Escudos frontais só param *tiros retos* de frente: Corpo-a-corpo e Explosivo passam. O Pulso EMP os derruba.';

  @override
  String get manualStatusBurning => '*Queimando*: 3 de dano por segundo.';

  @override
  String get manualStatusWet =>
      '*Molhado*: metade da velocidade. Algumas cartas de choque o atordoam.';

  @override
  String get manualStatusStunned => '*Atordoado*: não anda, não ataca.';

  @override
  String get manualStatusRooted => '*Enraizado*: não anda, mas ataca.';

  @override
  String get manualStatusMarked => '*Marcado*: +5 de dano em cada acerto.';

  @override
  String get manualStatusRegen =>
      '*Regenerando*: recupera 1 de vida por segundo.';

  @override
  String get manualTerrainTitle => 'Terreno';

  @override
  String get manualTerrainCracked => '*Rachado*: quem sai dele abre um Buraco.';

  @override
  String get manualTerrainHole => '*Buraco*: ninguém pisa. Tiros passam.';

  @override
  String get manualTerrainIce => '*Gelo*: quem pisa desliza.';

  @override
  String get manualTerrainGrass => '*Grama*: cura 1 HP por segundo.';

  @override
  String get manualTerrainLava => '*Lava*: 5 de dano por segundo.';

  @override
  String get manualTerrainNormal => 'Os painéis voltam ao normal com o tempo.';

  @override
  String get manualTerrainBump =>
      'Bater em alguém ou na borda: *10* de dano e 0,5 s atordoado.';

  @override
  String get manualTerrainRock => 'Bater numa pedra: *30* de dano.';

  @override
  String get manualTerrainPit =>
      'Empurrado para um buraco: *20* de dano e 1 s atordoado.';

  @override
  String get manualTerrainBarricade =>
      'A *Barricada* bloqueia tiros inimigos, mas todos andam por ela.';

  @override
  String get manualMapTitle => 'O mapa';

  @override
  String get manualMapBattle => '*Combate*: 20 Créditos e uma carta.';

  @override
  String get manualMapElite =>
      '*Elite*: 40 Créditos, uma carta e uma relíquia.';

  @override
  String get manualMapEvent => '*Evento*: escolhas. Pode ter luta.';

  @override
  String get manualMapRest => '*Fogueira*: descanse ou melhore.';

  @override
  String get manualMapShop => '*Loja*: compre ou remova cartas.';

  @override
  String get manualMapBoss =>
      '*Chefe*: 40 Créditos, uma carta rara e 1 de 3 relíquias.';

  @override
  String get manualMapFloors =>
      '16 andares. O primeiro é sempre combate; o último, uma fogueira antes do chefe. Arraste o mapa para ver tudo.';

  @override
  String get manualMapRewards =>
      'Após cada vitória, escolha *1 entre 3 cartas* (ou nenhuma). Elites dão cartas melhores; o chefe, só raras.';

  @override
  String get manualMapBossHeal =>
      'Ao começar um novo ato, você recupera *75%* do HP que faltava.';

  @override
  String get manualRestShopTitle => 'Fogueira e loja';

  @override
  String get manualRestShopRest =>
      'Fogueira: *descanse* (30% do HP máximo) ou *melhore* uma carta, que ganha a versão \"+\".';

  @override
  String get manualRestShopShop =>
      'Loja: cartas por *40/65/100 C*, relíquias por *110/150/200 C* (comum/incomum/rara). Remover uma carta: *75 C*, *+25 C* a cada remoção feita na run.';

  @override
  String get manualEventsTitle => 'Eventos';

  @override
  String get manualCardsTitle => 'Cartas';

  @override
  String get manualRelicsTitle => 'Relíquias';

  @override
  String get manualEnemiesTitle => 'Inimigos';

  @override
  String manualFoesCommon(int mission) {
    return 'Ato $mission · Comuns';
  }

  @override
  String manualFoesElites(int mission) {
    return 'Ato $mission · Elites';
  }

  @override
  String manualFoesBosses(int mission) {
    return 'Ato $mission · Chefes';
  }

  @override
  String manualFoesElitesAndBoss(int mission) {
    return 'Ato $mission · Elites e chefe';
  }

  @override
  String get manualFoeGruntGun => 'Alinha com você e atira (10).';

  @override
  String get manualFoeGruntDuck => 'No fundo, rajadas de 3 tiros de 5.';

  @override
  String get manualFoeGruntMelee => 'Avança, corta e volta. Racha os painéis.';

  @override
  String get manualFoeGruntGrenade => 'Granada no seu painel, que vira Lava.';

  @override
  String get manualFoeGruntArtillery =>
      'Mísseis no seu painel. O aviso é longo.';

  @override
  String get manualFoeSentry => 'Sobe do chão, atira na linha e afunda.';

  @override
  String get manualFoeRooster =>
      'No fundo. Investe (15) se você ficar na linha.';

  @override
  String get manualFoeBrute => 'Escudo frontal. Investe pela sua linha.';

  @override
  String get manualFoeDigger => 'Cava, surge e fura seu painel.';

  @override
  String get manualFoePrism => 'Em dupla. Bloqueia tiros fora de linha.';

  @override
  String get manualFoeLavaGuard => 'Espalha Lava e varre sua linha com fogo.';

  @override
  String get manualFoeTwoHead =>
      'Na linha: rajada de 3. Fora: 2 granadas de Lava.';

  @override
  String get manualFoeTank => '2 painéis. Rajadas, morteiros e investidas.';

  @override
  String get manualFoeColonel =>
      'Com 2 Guarda-costas. Rajada, tiro de precisão e molotov.';

  @override
  String get manualFoeArgos =>
      'A IA da base. Com o núcleo aberto, Energia causa o triplo.';

  @override
  String get manualFoeEtWarrior => 'Golpe de alcance 2. Foge depois.';

  @override
  String get manualFoeEtGunner => 'Atira (10) e foge.';

  @override
  String get manualFoeEtTrap => 'Enterrado: só Explosivo o atinge.';

  @override
  String get manualFoeEtShaman => 'Deixa Esferas que soltam morteiros.';

  @override
  String get manualFoeEtShieldBearer => 'Protege um aliado com o escudo.';

  @override
  String get manualFoeEtHealer => 'Cura o aliado mais ferido. Atordoe-o.';

  @override
  String get manualFoeSentinel => 'Varre suas fileiras com laser.';

  @override
  String get manualFoeScarab =>
      'Em trio. Ao seu lado, pisca e explode em cruz.';

  @override
  String get manualFoeLeaper => 'Salta no seu painel (20). Saia dele.';

  @override
  String get manualFoeLaserDrone =>
      'Trava no seu painel e dispara um laser (15). Saia dele.';

  @override
  String get manualFoeEtRider => '2 painéis. Só investe pela sua linha.';

  @override
  String get manualFoeRuinGolem => 'Racha sua coluna. Acerte o punho.';

  @override
  String get manualFoeEtChampion =>
      'Alterna corte de 2 painéis e corte de coluna.';

  @override
  String get manualFoePriestess => 'Teleporta e cria cópias frágeis.';

  @override
  String get manualFoePortal => 'Solta guerreiros a cada poucos segundos.';

  @override
  String get manualFoeTribeKing => 'Invulnerável enquanto houver Totens.';

  @override
  String get manualFoeHighPriest =>
      'Runas no seu lado: pise nelas para apagar.';

  @override
  String get manualFoeSerpent =>
      'Mergulha e surge sob você. Quebre os segmentos.';

  @override
  String get manualFoeShadowGun => 'Alinha com você e atira (10).';

  @override
  String get manualFoeShadowFly => 'Teleporta e lança uma bola.';

  @override
  String get manualFoeShadowJumper => 'Sólida só durante o salto.';

  @override
  String get manualFoeShadowNest => 'Choca Carrapatos de Sombra que explodem.';

  @override
  String get manualFoePredator => 'Some e corta sua coluna inteira.';

  @override
  String get manualFoeStalker => 'Investe pela sua linha, rachando o chão.';

  @override
  String get manualFoeVoidEye =>
      'Ao se partir, solta Hemisférios e fica invulnerável.';

  @override
  String get manualTipsTitle => 'Dicas';

  @override
  String get manualTipsDodge => '*Saia da linha* quando o sinal piscar.';

  @override
  String get manualTipsEnergy =>
      '*Gaste a Energia*: ela não passa para a próxima mão.';

  @override
  String get manualTipsKinds =>
      'Energia contra Máquinas, Projétil contra Orgânicos.';

  @override
  String get manualTipsChains =>
      '*Monte correntes*: 3 da mesma família deixam um status.';

  @override
  String get manualTipsLeanDeck =>
      'Deck enxuto bate forte: remova cartas fracas na loja.';

  @override
  String get manualCareerTitle => 'Carreira';

  @override
  String get manualCareerXp =>
      'Toda run dá *XP*, vencida ou não: andares, batalhas, elites, chefes e a vitória.';

  @override
  String get manualCareerRanks =>
      'O XP soma entre as runs. Cada *patente*, de Recruta a Comandante, libera cartas e relíquias novas.';

  @override
  String get manualCareerDecks =>
      'Um deck bloqueado mostra uma *missão*: cumpra-a para liberá-lo.';

  @override
  String get manualCareerThreat =>
      'Com a missão principal cumprida, escolha o nível de *Ameaça* da run: mais difícil, mais XP.';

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
    return '+$amount Dano';
  }

  @override
  String fxGauge(int percent) {
    return '+$percent% Carga';
  }

  @override
  String fxProjectile(int amount) {
    return '+$amount Proj.';
  }

  @override
  String get fxCarry => 'Guardar En.';

  @override
  String fxCarried(int amount) {
    return '+$amount En. guardada';
  }

  @override
  String fxDiscount(int amount) {
    return '-$amount custo';
  }

  @override
  String fxWildcard(String family) {
    return '= $family';
  }

  @override
  String get fxExecute => 'EXECUÇÃO!';

  @override
  String get fxFarShot => 'Na mosca!';

  @override
  String get fxShock => 'Choque!';

  @override
  String get fxAnchored => 'Ancorado';

  @override
  String get fxParried => 'Aparado!';

  @override
  String get fxCleansed => 'Limpo!';

  @override
  String get fxError => 'ERRO';

  @override
  String get relicExtraBatteryName => 'Bateria Extra';

  @override
  String get relicExtraBatteryDesc => '+1 de Energia base.';

  @override
  String get relicSortedFolderName => 'Pasta Ordenada';

  @override
  String get relicSortedFolderDesc =>
      'Na recarga, mostra as 2 próximas cartas; mande 1 para o fundo do deck.';

  @override
  String get relicMemberCardName => 'Cartão de Sócio';

  @override
  String get relicMemberCardDesc =>
      'Loja 25% mais barata; remover carta é grátis.';

  @override
  String get relicFrontLineName => 'Linha de Frente';

  @override
  String get relicFrontLineDesc =>
      'Cartas usadas na coluna mais à frente do seu lado causam +20% de dano.';

  @override
  String get relicCollisionCoreName => 'Núcleo de Colisão';

  @override
  String get relicCollisionCoreDesc =>
      'Colisões que você causa: +20 de dano e +1 s atordoado.';

  @override
  String get relicChainTriggerName => 'Gatilho de Corrente';

  @override
  String get relicChainTriggerDesc =>
      'Corrente de 3 completa: a próxima recarga é 50% mais rápida.';

  @override
  String get relicIceBootsName => 'Botas de Gelo';

  @override
  String get relicIceBootsDesc =>
      'Você não desliza no Gelo e não abre Buracos.';

  @override
  String get relicPiercingAmmoName => 'Munição Perfurante';

  @override
  String get relicPiercingAmmoDesc => 'Cartas de Projétil causam +3 de dano.';

  @override
  String get relicExtendedMagName => 'Carregador Estendido';

  @override
  String get relicExtendedMagDesc =>
      'A 1ª carta de Projétil de cada turno devolve a Energia gasta.';

  @override
  String get relicDoubleChargeName => 'Carga Dupla';

  @override
  String get relicDoubleChargeDesc => 'Cartas de Explosivo causam +5 de dano.';

  @override
  String get relicShortFuseName => 'Pavio Curto';

  @override
  String get relicShortFuseDesc => 'Explosivos racham o painel onde explodem.';

  @override
  String get relicSuperconductorName => 'Bobina Supercondutora';

  @override
  String get relicSuperconductorDesc =>
      'Energia em alvo Molhado atordoa por 1 segundo.';

  @override
  String get relicCapacitorName => 'Capacitor';

  @override
  String get relicCapacitorDesc =>
      'Na recarga, até 2 de Energia restantes passam para o próximo turno.';

  @override
  String get relicServoArmName => 'Servo-braço';

  @override
  String get relicServoArmDesc => 'Cartas Corpo-a-corpo empurram o alvo.';

  @override
  String get relicMonoBladeName => 'Lâmina Monomolecular';

  @override
  String get relicMonoBladeDesc =>
      'Cartas Corpo-a-corpo causa +50% de dano em alvo atordoado.';

  @override
  String get relicEngineeringKitName => 'Kit de Engenharia';

  @override
  String get relicEngineeringKitDesc => 'Seus equipamentos duram 50% mais.';

  @override
  String get relicArmorPlateName => 'Placa Blindada';

  @override
  String get relicArmorPlateDesc =>
      'Começa cada luta com uma Barricada à sua frente.';

  @override
  String get relicArmorName => 'Armadura';

  @override
  String get relicArmorDesc =>
      'Anula o primeiro dano que você sofre em cada luta.';

  @override
  String get relicTacticalPackName => 'Mochila Tática';

  @override
  String get relicTacticalPackDesc =>
      'A 1ª carta de uso único de cada luta vai para o descarte em vez de exaurir.';

  @override
  String get relicSymbioteName => 'Simbionte';

  @override
  String get relicSymbioteDesc => 'Cada carta Consumível usada cura 5.';

  @override
  String get relicPhaseTunerName => 'Sintonizador de Fase';

  @override
  String get relicPhaseTunerDesc =>
      'Projéteis acertam Inimigos Etéreos em fase com 50% do dano.';

  @override
  String get relicDecoderName => 'Decodificador';

  @override
  String get relicDecoderDesc => '+25% de dano contra Máquinas.';

  @override
  String get relicLuckyChipName => 'Chip da Sorte';

  @override
  String get relicLuckyChipDesc =>
      'Cartas raras aparecem com o dobro da chance.';

  @override
  String get relicFieldRationName => 'Ração de Campanha';

  @override
  String get relicFieldRationDesc => '+5 de HP máximo.';

  @override
  String get relicKevlarVestName => 'Colete de Kevlar';

  @override
  String get relicKevlarVestDesc => '+8 de HP máximo.';

  @override
  String get relicBionicHeartName => 'Coração Biônico';

  @override
  String get relicBionicHeartDesc => '+12 de HP máximo.';

  @override
  String get relicSyntheticMarrowName => 'Medula Sintética';

  @override
  String get relicSyntheticMarrowDesc => '+16 de HP máximo.';

  @override
  String get relicJumpPackName => 'Propulsor de Salto';

  @override
  String get relicJumpPackDesc =>
      'Ignore caminhos das proximas salas por 3 vezes.';

  @override
  String get relicQuantumClonerName => 'Clonador Quântico';

  @override
  String get relicQuantumClonerDesc =>
      'Ao pegar, escolha uma carta do deck para duplicar.';

  @override
  String get relicDataBankName => 'Banco de Dados Tático';

  @override
  String get relicDataBankDesc => 'Ao pegar, ganhe 5 recompensas de carta.';

  @override
  String get relicDataForgeName => 'Forja de Dados';

  @override
  String get relicDataForgeDesc =>
      'Ao pegar, transforme 3 cartas do deck em cartas melhoradas aleatórias.';

  @override
  String get relicIncineratorName => 'Incinerador';

  @override
  String get relicIncineratorDesc => 'Ao pegar, remova 2 cartas do deck.';

  @override
  String get relicSupplyCrateName => 'Caixa de Suprimentos';

  @override
  String get relicSupplyCrateDesc =>
      'Ao pegar: +50 Créditos, +5 de HP máximo, uma recompensa de carta e uma carta aleatória melhorada.';

  @override
  String get relicPrinter3dName => 'Impressora 3D';

  @override
  String get relicPrinter3dDesc =>
      'No início de cada luta, ganhe uma carta aleatória temporária; ela se exaure ao ser usada.';

  @override
  String get relicUnstableReactorName => 'Reator Instável';

  @override
  String get relicUnstableReactorDesc =>
      '+1 de Energia base. Não pode descansar na fogueira.';

  @override
  String get relicEtCrownName => 'Coroa do Rei da Tribo';

  @override
  String get relicEtCrownDesc =>
      '+1 de Energia base. Recompensas de batalha oferecem 2 cartas a menos.';

  @override
  String get relicHeavyExoskeletonName => 'Exoesqueleto Pesado';

  @override
  String get relicHeavyExoskeletonDesc =>
      '+1 de Energia base. Cada passo seu leva 60% mais tempo.';

  @override
  String get relicNeuralImplantName => 'Implante Neural';

  @override
  String get relicNeuralImplantDesc =>
      'Mão de 6 cartas. O medidor enche 25% mais devagar.';

  @override
  String get relicArmoredVaultName => 'Cofre Blindado';

  @override
  String get relicArmoredVaultDesc =>
      '+1 de Energia base. Você não ganha mais Créditos.';

  @override
  String get relicCombatVisorName => 'Visor de Combate';

  @override
  String get relicCombatVisorDesc =>
      'Mostra ao lado dos inimigos quanto falta para o próximo ataque. -15 de HP máximo.';

  @override
  String get relicMedKitName => 'Kit Médico';

  @override
  String get relicMedKitDesc => 'Cura 6 HP ao fim de cada luta.';

  @override
  String get relicHelmetName => 'Capacete Tático';

  @override
  String get relicHelmetDesc => 'Reduz em 1 todo dano que você sofre.';

  @override
  String get relicQuickHolsterName => 'Coldre Rápido';

  @override
  String get relicQuickHolsterDesc => 'A 1ª carta de cada luta custa 0.';

  @override
  String get relicHumidifierName => 'Umidificador';

  @override
  String get relicHumidifierDesc => 'Os inimigos começam as lutas Molhados.';

  @override
  String get relicExtraFuelName => 'Combustível Extra';

  @override
  String get relicExtraFuelDesc => 'Queimando dura o dobro nos inimigos.';

  @override
  String get relicReactiveSpikesName => 'Espinhos Reativos';

  @override
  String get relicReactiveSpikesDesc =>
      'Quando você sofre dano, inimigos adjacentes a você levam 5 de dano.';

  @override
  String get relicRouteRadarName => 'Radar de Rota';

  @override
  String get relicRouteRadarDesc => 'Salas \"?\" não escondem mais combates.';

  @override
  String get relicRewardChipName => 'Chip de Recompensa';

  @override
  String get relicRewardChipDesc => '+10 Créditos por batalha vencida.';

  @override
  String get relicAbyssLinkName => 'Elo do Abismo';

  @override
  String get relicAbyssLinkDesc =>
      'Cartas de ataque de uso único causam +10 de dano.';

  @override
  String get relicLastBlessingName => 'Bênção do Último';

  @override
  String get relicLastBlessingDesc =>
      'Uma vez por partida, ao morrer, fica com 1 HP. Depois se apaga.';

  @override
  String get relicPhoenixCoreName => 'Núcleo Fênix';

  @override
  String get relicPhoenixCoreDesc =>
      'Uma vez por partida, ao morrer, revive com 30% do HP. Depois se apaga.';

  @override
  String get relicEscortDroneName => 'Drone de Escolta';

  @override
  String get relicEscortDroneDesc =>
      'A cada 5 segundos, cause 5 de dano no primeiro inimigo da linha.';

  @override
  String get relicDoubleTriggerName => 'Gatilho Duplo';

  @override
  String get relicDoubleTriggerDesc =>
      'A cada 8 cartas usadas, a próxima é usada duas vezes.';

  @override
  String get relicElementalAmpName => 'Amplificador Elemental';

  @override
  String get relicElementalAmpDesc =>
      'Status causados aos inimigos duram o dobro.';

  @override
  String get relicAbsorbPlateName => 'Placa de Absorção';

  @override
  String get relicAbsorbPlateDesc =>
      'Ao sofrer dano, ganha 1 de Energia (uma vez por turno).';

  @override
  String get relicThermalInsulatorName => 'Isolante Térmico';

  @override
  String get relicThermalInsulatorDesc =>
      'Painéis de lava não causam dano a você.';

  @override
  String get relicClonerPickTitle =>
      'Clonador Quântico: escolha uma carta para duplicar';

  @override
  String relicDataBankRewardTitle(int index, int total) {
    return 'Banco de Dados Tático ($index/$total)';
  }

  @override
  String get relicDataForgePickTitle =>
      'Forja de Dados: escolha 3 cartas para transformar';

  @override
  String relicIncineratorPickTitle(int index, int total) {
    return 'Incinerador: escolha uma carta para remover ($index/$total)';
  }

  @override
  String get menuLoading => 'Carregando...';

  @override
  String get menuWindowTitle => 'MENU';

  @override
  String get menuNewGame => 'Novo jogo';

  @override
  String get menuArena => 'Arena';

  @override
  String arenaFoesTitle(int count, int max) {
    return 'INIMIGOS · $count/$max';
  }

  @override
  String get arenaListTitle => 'BESTIÁRIO';

  @override
  String get arenaHint =>
      'Até 3 inimigos, ou 1 chefe sozinho. Toque num escolhido para tirá-lo.';

  @override
  String get arenaNoFoes =>
      'Nenhum inimigo registrado no Compêndio ainda. Lute em uma missão para desbloqueá-los.';

  @override
  String arenaDraftName(int count) {
    return 'Draft · $count cartas';
  }

  @override
  String arenaDraftTitle(int index, int total) {
    return 'Draft ($index/$total)';
  }

  @override
  String get arenaFight => 'Lutar';

  @override
  String get arenaLeave => 'Sair da arena';

  @override
  String get menuCompendium => 'Compêndio';

  @override
  String deckSelectCardCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count CARTAS',
      one: '1 CARTA',
    );
    return 'DECK · $_temp0';
  }

  @override
  String get deckSelectStart => 'Começar';

  @override
  String get rewardTitle => 'Espólios';

  @override
  String rewardTitleRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Espólios · $count restantes',
      one: 'Espólios · 1 restante',
    );
    return '$_temp0';
  }

  @override
  String get rewardNothingLeft => 'Nada mais a ser pego.';

  @override
  String get rewardSkipRemaining => 'Pular restantes';

  @override
  String rewardCredits(int amount) {
    return '$amount Créditos';
  }

  @override
  String get rewardAddCard => 'Adicione uma carta ao seu deck';

  @override
  String get rewardChooseCard => 'Escolha uma carta';

  @override
  String get rewardChooseBossRelic => 'Escolha uma relíquia de chefe';

  @override
  String rewardTakenCard(String name) {
    return 'Carta: $name';
  }

  @override
  String rewardTakenRelic(String name) {
    return 'Relíquia: $name';
  }

  @override
  String get rewardTaken => 'PEGO';

  @override
  String get rewardSkipTitle => 'PULAR ESPÓLIOS?';

  @override
  String get rewardSkipBody => 'Estes serão perdidos:';

  @override
  String get rewardSkipConfirm => 'Pular mesmo assim';

  @override
  String get rewardSkip => 'Pular';

  @override
  String get rewardPick => 'ESCOLHER';

  @override
  String get restTitle => 'Descanso';

  @override
  String get restRest => 'Descansar (+30%)';

  @override
  String get restRestBlocked => 'Descansar (Reator)';

  @override
  String get restUpgrade => 'Melhorar uma carta';

  @override
  String get restMoveOn => 'Seguir';

  @override
  String get restUpgradeTitle => 'Melhorar carta';

  @override
  String get restUpgradePick => 'Escolha a carta a melhorar';

  @override
  String get shopScreenTitle => 'Loja';

  @override
  String get shopScreenLeave => 'Sair';

  @override
  String get shopScreenBuy => 'Comprar';

  @override
  String get shopScreenRemove => 'Remover';

  @override
  String shopScreenRemoveTitle(int cost) {
    return 'Remover carta ($cost C)';
  }

  @override
  String get shopScreenRemovePick => 'Escolha a carta a remover';

  @override
  String get shopScreenService => 'SERVIÇO';

  @override
  String get shopScreenServiceText => 'Remover\numa carta\ndo deck';

  @override
  String get shopScreenServiceUsed => 'Serviço\nusado';

  @override
  String get shopScreenRemoveName => 'Remover carta';

  @override
  String shopScreenRemoveText(int step) {
    return 'Tira uma carta do deck. Fica $step C mais cara a cada remoção.';
  }

  @override
  String get shopScreenInfo => 'INFO';

  @override
  String get shopScreenHint => 'Toque num item para ver o que é.';

  @override
  String shopScreenMissing(int amount) {
    return 'Faltam $amount C';
  }

  @override
  String get eventScreenNoPicture => 'imagem';

  @override
  String get eventScreenPickCard => 'Escolha uma carta do deck';

  @override
  String get pickupTitle => 'Relíquia';

  @override
  String get pickupConfirm => 'Confirmar';

  @override
  String get gameOverWon => 'MISSÃO CUMPRIDA';

  @override
  String get gameOverAbandoned => 'MISSÃO ABANDONADA';

  @override
  String get gameOverFailed => 'MISSÃO FALHOU';

  @override
  String get gameOverReport => 'RELATÓRIO';

  @override
  String gameOverFinalDeck(int count) {
    return 'DECK FINAL · $count';
  }

  @override
  String get gameOverActFloor => 'Ato · andar';

  @override
  String get gameOverTime => 'Tempo';

  @override
  String get gameOverBattlesWon => 'Batalhas vencidas';

  @override
  String get gameOverEnemiesDefeated => 'Inimigos derrotados';

  @override
  String get gameOverCreditsEarned => 'Créditos ganhos';

  @override
  String get gameOverRelics => 'Relíquias';

  @override
  String get gameOverFavoriteCard => 'Carta mais usada';

  @override
  String get gameOverNewRun => 'Nova run';

  @override
  String get gameOverMenu => 'Menu';

  @override
  String mapScreenAct(int act) {
    return 'ATO $act';
  }

  @override
  String mapScreenDeck(int count) {
    return 'Deck $count';
  }

  @override
  String get mapScreenYou => 'VOCÊ';

  @override
  String get mapScreenLegend => 'LEGENDA';

  @override
  String get mapScreenLegendHint => 'Segure um nó para ver o que ele dá.';

  @override
  String get mapScreenBattle => 'Batalha';

  @override
  String get mapScreenBattleText => 'Inimigos comuns. Dá Créditos e uma carta.';

  @override
  String get mapScreenElite => 'Elite';

  @override
  String get mapScreenEliteText =>
      'Inimigos fortes. Dá uma relíquia e cartas melhores.';

  @override
  String get mapScreenEvent => 'Evento';

  @override
  String get mapScreenEventText => 'Um evento aleatório.';

  @override
  String get mapScreenRest => 'Descanso';

  @override
  String get mapScreenRestText => 'Descanse ou melhore seu arsenal.';

  @override
  String get mapScreenShop => 'Loja';

  @override
  String get mapScreenShopText =>
      'Gaste seus creditos com produtos e serviços.';

  @override
  String get mapScreenBoss => 'Chefe';

  @override
  String get compendiumCards => 'Cartas';

  @override
  String get compendiumRelics => 'Relíquias';

  @override
  String get compendiumEnemies => 'Inimigos';

  @override
  String get compendiumAll => 'Todas';

  @override
  String get compendiumSortRarity => 'Raridade';

  @override
  String get compendiumSortType => 'Tipo';

  @override
  String get compendiumSortCost => 'Custo';

  @override
  String get compendiumShowUpgrades => 'Ver aprimoramento';

  @override
  String get compendiumCommon => 'Comum';

  @override
  String get compendiumCommonText => 'Relíquias fracas, fáceis de achar.';

  @override
  String get compendiumUncommon => 'Incomum';

  @override
  String get compendiumUncommonText =>
      'Mais fortes, aparecem menos que as comuns.';

  @override
  String get compendiumRare => 'Rara';

  @override
  String get compendiumRareText => 'Únicas e poderosas, raramente vistas.';

  @override
  String get compendiumEvent => 'Evento';

  @override
  String get compendiumEventText =>
      'Só dadas por eventos: não caem nem são vendidas.';

  @override
  String get compendiumBoss => 'Chefe';

  @override
  String get compendiumBossText => 'Só nos espólios de um chefe.';

  @override
  String get compendiumRelicHint =>
      'Toque numa relíquia para ver o que ela faz.';

  @override
  String get compendiumMachineText => 'Projétil -50%; Energia +100%.';

  @override
  String get compendiumOrganicText => 'Projétil +50%; Energia -50%.';

  @override
  String get compendiumEtherealText =>
      'Enquanto em fase, Projétil e Corpo-a-corpo o atravessam; Explosivo -50%.';

  @override
  String compendiumRegistered(int known, int total) {
    return 'Registrados: $known/$total';
  }

  @override
  String compendiumMission(int act) {
    return 'Ato $act';
  }

  @override
  String get compendiumEnemyHint =>
      'Toque num inimigo para ver sua ficha. Enfrente um inimigo 5 vezes (chefes: 1 vez) para registrá-lo.';

  @override
  String compendiumUnlockHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enfrente este inimigo $count vezes para registrá-lo.',
      one: 'Enfrente este chefe para registrá-lo.',
    );
    return '$_temp0';
  }

  @override
  String compendiumBattles(int fights, int needed) {
    return 'Batalhas: $fights/$needed';
  }

  @override
  String compendiumTraitSize(int count) {
    return 'Ocupa $count painéis.';
  }

  @override
  String get compendiumTraitUnpushable => 'Não pode ser empurrado.';

  @override
  String get compendiumTraitFrontShield =>
      'Escudo frontal: bloqueia tiros de frente.';

  @override
  String get compendiumTraitPrism =>
      'Bloqueia tiros fora de linha com o parceiro.';

  @override
  String get compendiumTraitLavaImmune => 'Imune a Lava.';

  @override
  String get compendiumStatKind => 'Tipo';

  @override
  String get compendiumStatElement => 'Elemento';

  @override
  String get attackKindShot => 'Tiro';

  @override
  String get attackKindLob => 'Arremesso';

  @override
  String get attackKindMelee => 'Golpe';

  @override
  String get attackKindCharge => 'Investida';

  @override
  String get attackKindGrenade => 'Granada';

  @override
  String get attackKindMissile => 'Míssil';

  @override
  String get attackKindExplosion => 'Explosão';

  @override
  String get attackKindBeam => 'Raio';

  @override
  String get attackKindArea => 'Área';

  @override
  String get attackKindFire => 'Chamas';

  @override
  String get attackKindLeap => 'Salto';

  @override
  String get attackKindAmbush => 'Emboscada';

  @override
  String get attackKindSnipe => 'Tiro certeiro';

  @override
  String get attackKindRune => 'Runa (cada)';

  @override
  String compendiumDamage(int damage) {
    return '$damage de dano';
  }

  @override
  String compendiumFaced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vezes',
      one: '1 vez',
    );
    return 'Enfrentado $_temp0.';
  }

  @override
  String get hudWaiting => 'AGUARDANDO · mova ou use uma carta';

  @override
  String get hudGauge => 'CARGA';

  @override
  String get hudReshuffle => 'Embaralha na próxima mão';

  @override
  String hudChain(String family, int count) {
    return 'Corrente $family x$count';
  }

  @override
  String get hudEmptyHand => 'MÃO VAZIA\nnova mão quando a CARGA encher';

  @override
  String get hudPeekHint => 'Toque numa carta para mandá-la ao fundo do deck';

  @override
  String get hudKeepOrder => 'Manter ordem';

  @override
  String get rankRecruit => 'Recruta';

  @override
  String get rankCorporal => 'Cabo';

  @override
  String get rankSergeant => 'Sargento';

  @override
  String get rankWarrantOfficer => 'Subtenente';

  @override
  String get rankLieutenant => 'Tenente';

  @override
  String get rankCaptain => 'Capitã';

  @override
  String get rankMajor => 'Major';

  @override
  String get rankColonel => 'Coronel';

  @override
  String get rankInspector => 'Inspetora';

  @override
  String get rankCommissioner => 'Comissária';

  @override
  String get rankSuperintendent => 'Superintendente';

  @override
  String get rankCommander => 'Comandante';

  @override
  String careerRank(String rank) {
    return 'Patente: $rank';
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
    return 'NÍV. $level';
  }

  @override
  String get careerMaxRank => 'Patente máxima';

  @override
  String careerNewRank(String rank) {
    return 'NOVA PATENTE: $rank';
  }

  @override
  String get careerUnlocked =>
      'Novas cartas e relíquias entram nas próximas runs.';

  @override
  String get commendationFirstActName => 'Batida Policial';

  @override
  String get commendationFirstActTask => 'conclua o Ato 1';

  @override
  String get commendationEliteHunterName => 'Caçadora de Elites';

  @override
  String commendationEliteHunterTask(int count) {
    return 'derrote $count elites numa run';
  }

  @override
  String get commendationCloseQuartersName => 'Mão Pesada';

  @override
  String get commendationCloseQuartersTask =>
      'vença uma batalha só no Corpo-a-corpo';

  @override
  String get commendationHighVoltageName => 'Alta Voltagem';

  @override
  String commendationHighVoltageTask(int count) {
    return 'use $count cartas de Energia';
  }

  @override
  String deckSelectLocked(String name, String task, int done, int goal) {
    return 'BLOQUEADO · Missão $name: $task ($done/$goal)';
  }

  @override
  String get careerNewCommendation => 'MISSÃO CUMPRIDA';

  @override
  String careerDeckUnlocked(String name, String deck) {
    return 'Missão $name: deck $deck liberado!';
  }

  @override
  String compendiumLockedRank(String rank) {
    return 'Patente $rank';
  }

  @override
  String get threatMod1 => 'inimigos com +10% de HP';

  @override
  String get threatMod2 => 'começa com 10 de HP máximo a menos';

  @override
  String get threatMod3 => 'batalhas dão 25% menos Créditos';

  @override
  String get threatMod4 => 'você sofre 15% mais dano';

  @override
  String get threatMod5 => 'chefes com +20% de HP';

  @override
  String get threatMod6 => 'novo ato cura só 40% do HP perdido';

  @override
  String deckSelectThreatLabel(int level) {
    return 'AMEAÇA $level';
  }

  @override
  String deckSelectThreat(int level, String modifier) {
    return 'Ameaça $level: $modifier.';
  }

  @override
  String deckSelectThreatAndBelow(int level, String modifier) {
    return 'Ameaça $level: $modifier, e tudo dos níveis abaixo.';
  }

  @override
  String get careerNewThreatTitle => 'NOVA AMEAÇA';

  @override
  String careerThreatUnlocked(int level) {
    return 'Ameaça $level liberada!';
  }

  @override
  String compendiumLockedShort(int level) {
    return 'Patente\n$level';
  }

  @override
  String compendiumLockedHint(String rank, int xp) {
    return 'Liberada na patente $rank ($xp XP de carreira)';
  }

  @override
  String get settingsCrt => 'CRT';

  @override
  String get settingsTutorial => 'Tutorial';

  @override
  String get settingsTutorialOff => 'Desligado';

  @override
  String get tutorialCentral => '> CENTRAL';

  @override
  String get tutorialMove =>
      '*Deslize o dedo* em qualquer lugar para andar até o painel piscando.';

  @override
  String get tutorialMoveDrag =>
      'Agora *continue arrastando* sem soltar para andar várias casas.';

  @override
  String get tutorialMoveKeys =>
      'Use as *setas* ou *WASD* para andar até o painel piscando.';

  @override
  String get tutorialMoveDragKeys =>
      'Agora *segure a tecla* para andar várias casas seguidas.';

  @override
  String tutorialAimKeys(String card) {
    return 'Você atira sempre para a direita. Fique na *linha do capanga* e *clique* em *$card*.';
  }

  @override
  String tutorialHoldKeys(String card) {
    return '*Passe o mouse* sobre $card para ler a carta. *Clique e solte em cima* para usar; solte fora para cancelar.';
  }

  @override
  String tutorialAim(String card) {
    return 'Você atira sempre para a direita. Fique na *linha do capanga* e use *$card*.';
  }

  @override
  String get tutorialAimMiss =>
      'Errou! Alinhe-se com ele *antes* de usar a carta.';

  @override
  String tutorialHold(String card) {
    return '*Segure* $card para ler a carta: a luta para. *Solte em cima* para usar.';
  }

  @override
  String get tutorialEnergy =>
      'Você começa o jogo com *3 de Energia Máxima* a cada turno. Azul: custo. Vermelho: dano. Gaste sua Energia!';

  @override
  String get tutorialEnergyShort =>
      '*Falta Energia* para essa carta. Escolha outra.';

  @override
  String get tutorialEnergyLeft =>
      'Sobrou Energia, mas ela *não acumula*: cada turno novo traz sua ENERGIA MÁXIMA.';

  @override
  String get tutorialEnergyDone =>
      'Isso! A Energia volta *cheia* a cada mão nova.';

  @override
  String get tutorialDodge =>
      'Painéis marcados em *BRANCO* e o *sinal* piscando: o tiro vai passar ali. Saia da linha!';

  @override
  String get tutorialDodgeHit =>
      'Atingida! Fuja dos painéis marcados em *BRANCO* antes do tiro.';

  @override
  String get tutorialTurn =>
      'A *CARGA* enche a cada 10 s: a mão vai para o descarte e você compra *5 cartas*.';

  @override
  String get tutorialTurnFreeze =>
      'Novo turno: a luta *congela* até você agir. Planeje, depois mova ou use uma carta.';

  @override
  String get tutorialChain =>
      'Cartas da *mesma família* com até *2 s* entre elas formam uma *corrente*. Use as 3!';

  @override
  String get tutorialChainBroken =>
      'A corrente quebrou: no máximo *2 s* entre uma carta e outra. De novo!';

  @override
  String get tutorialChainDone =>
      'Corrente de 3: dano *×1,5* e o alvo fica *Marcado*.';

  @override
  String tutorialHook(String card) {
    return '*$card* puxa o inimigo para perto e o atordoa. Alinhe-se e use!';
  }

  @override
  String tutorialBaton(String card) {
    return 'Agora fique *na frente dele* e use a carta *$card*.';
  }

  @override
  String get tutorialComboMiss =>
      'Não deu. De novo: primeiro *puxe*, depois *golpeie* de perto.';

  @override
  String get tutorialGood => 'Muito bem!';

  @override
  String get tutorialFree =>
      'Treino concluído. Agora é com você: *derrote os capangas*!';

  @override
  String get tutorialSkip => 'Pular tutorial';

  @override
  String get tutorialSkipTitle => 'Pular tutorial?';

  @override
  String get tutorialSkipBody =>
      'O resto da luta fica normal. Dá para rever nas Configurações.';

  @override
  String get tutorialSkipConfirm => 'Pular';
}
