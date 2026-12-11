import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('pt'),
  ];

  /// Nome do jogo (título da janela/tarefa).
  ///
  /// In pt, this message translates to:
  /// **'StarCop\'s Raid'**
  String get appTitle;

  /// Botão que volta à tela anterior.
  ///
  /// In pt, this message translates to:
  /// **'Voltar'**
  String get commonBack;

  /// Botão: continuar a run salva ou sair da pausa.
  ///
  /// In pt, this message translates to:
  /// **'Continuar'**
  String get commonContinue;

  /// No description provided for @commonManual.
  ///
  /// In pt, this message translates to:
  /// **'Manual'**
  String get commonManual;

  /// No description provided for @commonSettings.
  ///
  /// In pt, this message translates to:
  /// **'Configurações'**
  String get commonSettings;

  /// No description provided for @commonMainMenu.
  ///
  /// In pt, this message translates to:
  /// **'Menu principal'**
  String get commonMainMenu;

  /// Título da tela de configurações (mostrado em maiúsculas).
  ///
  /// In pt, this message translates to:
  /// **'Configurações'**
  String get settingsTitle;

  /// Título da janela de áudio, em maiúsculas.
  ///
  /// In pt, this message translates to:
  /// **'SOM'**
  String get settingsSound;

  /// No description provided for @settingsMusic.
  ///
  /// In pt, this message translates to:
  /// **'Música'**
  String get settingsMusic;

  /// No description provided for @settingsEffects.
  ///
  /// In pt, this message translates to:
  /// **'Efeitos'**
  String get settingsEffects;

  /// Rótulo do interruptor que liga/desliga todo o som.
  ///
  /// In pt, this message translates to:
  /// **'Áudio'**
  String get settingsAudio;

  /// No description provided for @settingsOn.
  ///
  /// In pt, this message translates to:
  /// **'Ligado'**
  String get settingsOn;

  /// No description provided for @settingsOff.
  ///
  /// In pt, this message translates to:
  /// **'Mudo'**
  String get settingsOff;

  /// Título da janela de idioma, em maiúsculas.
  ///
  /// In pt, this message translates to:
  /// **'IDIOMA'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageHint.
  ///
  /// In pt, this message translates to:
  /// **'Os textos mudam na hora.'**
  String get settingsLanguageHint;

  /// Volume em porcentagem.
  ///
  /// In pt, this message translates to:
  /// **'{percent}%'**
  String settingsVolume(int percent);

  /// No description provided for @pauseTitle.
  ///
  /// In pt, this message translates to:
  /// **'PAUSA'**
  String get pauseTitle;

  /// Tempo de jogo da run, já formatado (ex.: 12:34).
  ///
  /// In pt, this message translates to:
  /// **'Tempo {time}'**
  String pauseTime(String time);

  /// No description provided for @pauseViewDeck.
  ///
  /// In pt, this message translates to:
  /// **'Ver deck'**
  String get pauseViewDeck;

  /// No description provided for @pauseAbandon.
  ///
  /// In pt, this message translates to:
  /// **'Abandonar run'**
  String get pauseAbandon;

  /// No description provided for @abandonTitle.
  ///
  /// In pt, this message translates to:
  /// **'ABANDONAR RUN?'**
  String get abandonTitle;

  /// No description provided for @abandonBody.
  ///
  /// In pt, this message translates to:
  /// **'A run termina aqui, como uma derrota.'**
  String get abandonBody;

  /// No description provided for @abandonConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Abandonar'**
  String get abandonConfirm;

  /// Aba da pilha de compra.
  ///
  /// In pt, this message translates to:
  /// **'Compra'**
  String get deckTabDraw;

  /// No description provided for @deckTabHand.
  ///
  /// In pt, this message translates to:
  /// **'Mão'**
  String get deckTabHand;

  /// No description provided for @deckTabDiscard.
  ///
  /// In pt, this message translates to:
  /// **'Descarte'**
  String get deckTabDiscard;

  /// No description provided for @deckTabAll.
  ///
  /// In pt, this message translates to:
  /// **'Deck'**
  String get deckTabAll;

  /// Aba do deck com o número de cartas.
  ///
  /// In pt, this message translates to:
  /// **'{tab} {count}'**
  String deckTab(String tab, int count);

  /// No description provided for @deckEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma carta aqui · toque para fechar'**
  String get deckEmpty;

  /// No description provided for @deckHintRun.
  ///
  /// In pt, this message translates to:
  /// **'Deck ({count}) · toque numa carta para ver · fora para fechar'**
  String deckHintRun(int count);

  /// No description provided for @deckHintBattle.
  ///
  /// In pt, this message translates to:
  /// **'Toque numa carta para ver · fora das abas para fechar'**
  String get deckHintBattle;

  /// Nome do inimigo (Enemies.mobileCannon), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Canhão Móvel'**
  String get enemyMobileCannonName;

  /// Nome do inimigo (Enemies.root), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Raiz'**
  String get enemyRootName;

  /// Nome do inimigo (Enemies.bubbler), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Bolhador'**
  String get enemyBubblerName;

  /// Nome do inimigo (Enemies.cannon), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Canhão Fixo'**
  String get enemyCannonName;

  /// Nome do inimigo (Enemies.brute), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Capanga Bruto'**
  String get enemyBruteName;

  /// Nome do inimigo (Enemies.digger), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Capanga Engenheiro'**
  String get enemyDiggerName;

  /// Nome do inimigo (Enemies.prism), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Capanga Infiltrador'**
  String get enemyPrismName;

  /// Nome do inimigo (Enemies.lavaGuard), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Artilharia Autônoma'**
  String get enemyLavaGuardName;

  /// Nome do inimigo (Enemies.colossus), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Colosso Sísmico'**
  String get enemyColossusName;

  /// Nome do inimigo (Enemies.colossusFist), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Punho'**
  String get enemyColossusFistName;

  /// Nome do inimigo (Enemies.maestro), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Maestro Elemental'**
  String get enemyMaestroName;

  /// Nome do inimigo (Enemies.note), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Nota'**
  String get enemyNoteName;

  /// Nome do inimigo (Enemies.gruntGun), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Capanga Atirador'**
  String get enemyGruntGunName;

  /// Nome do inimigo (Enemies.gruntDuck), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Capanga Atirador Agachado'**
  String get enemyGruntDuckName;

  /// Nome do inimigo (Enemies.gruntMelee), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Capanga Corpo-a-Corpo'**
  String get enemyGruntMeleeName;

  /// Nome do inimigo (Enemies.gruntGrenade), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Capanga Granadeiro'**
  String get enemyGruntGrenadeName;

  /// Nome do inimigo (Enemies.gruntArtillery), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Capanga de Artilharia'**
  String get enemyGruntArtilleryName;

  /// Nome do inimigo (Enemies.sentry), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Torreta'**
  String get enemySentryName;

  /// Nome do inimigo (Enemies.rooster), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'TecnoCocó'**
  String get enemyRoosterName;

  /// Nome do inimigo (Enemies.twoHead), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Capanga de Duas Cabeças'**
  String get enemyTwoHeadName;

  /// Nome do inimigo (Enemies.tank), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Tanque de Guerra'**
  String get enemyTankName;

  /// Nome do inimigo (Enemies.colonel), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Coronel'**
  String get enemyColonelName;

  /// Nome do inimigo (Enemies.colonelGuard), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Guarda-costas'**
  String get enemyColonelGuardName;

  /// Nome do inimigo (Enemies.argos), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'ARGOS'**
  String get enemyArgosName;

  /// Nome do inimigo (Enemies.argosTurret), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Torre de Defesa'**
  String get enemyArgosTurretName;

  /// Nome do inimigo (Enemies.etWarrior), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Nativo Guerreiro'**
  String get enemyEtWarriorName;

  /// Nome do inimigo (Enemies.etGunner), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Nativo Atirador'**
  String get enemyEtGunnerName;

  /// Nome do inimigo (Enemies.etTrap), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Besta Emboscadora'**
  String get enemyEtTrapName;

  /// Nome do inimigo (Enemies.etShaman), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Nativo Xamã'**
  String get enemyEtShamanName;

  /// Nome do inimigo (Enemies.energySphere), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Esfera de Energia'**
  String get enemyEnergySphereName;

  /// Nome do inimigo (Enemies.etRider), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Nativo Montado'**
  String get enemyEtRiderName;

  /// Nome do inimigo (Enemies.etShieldBearer), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Nativo Escudeiro'**
  String get enemyEtShieldBearerName;

  /// Nome do inimigo (Enemies.etHealer), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Nativo Curandeiro'**
  String get enemyEtHealerName;

  /// Nome do inimigo (Enemies.sentinel), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Sentinela Ancestral'**
  String get enemySentinelName;

  /// Nome do inimigo (Enemies.scarab), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Escaravelho Mecânico'**
  String get enemyScarabName;

  /// Nome do inimigo (Enemies.leaper), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Besta Saltadora'**
  String get enemyLeaperName;

  /// Nome do inimigo (Enemies.laserDrone), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Drone Laser'**
  String get enemyLaserDroneName;

  /// Nome do inimigo (Enemies.ruinGolem), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Golem das Ruínas'**
  String get enemyRuinGolemName;

  /// Nome do inimigo (Enemies.etChampion), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Nativo Campeão'**
  String get enemyEtChampionName;

  /// Nome do inimigo (Enemies.priestess), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Sacerdotisa Nativa'**
  String get enemyPriestessName;

  /// Nome do inimigo (Enemies.portal), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Portal Ancestral'**
  String get enemyPortalName;

  /// Nome do inimigo (Enemies.tribeKing), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Rei da Tribo'**
  String get enemyTribeKingName;

  /// Nome do inimigo (Enemies.totem), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Totem Ancestral'**
  String get enemyTotemName;

  /// Nome do inimigo (Enemies.highPriest), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Sacerdote do Deus Serpente'**
  String get enemyHighPriestName;

  /// Nome do inimigo (Enemies.serpent), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Serpente Ancestral'**
  String get enemySerpentName;

  /// Nome do inimigo (Enemies.serpentBody), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Corpo da Serpente'**
  String get enemySerpentBodyName;

  /// Nome do inimigo (Enemies.serpentTail), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Cauda da Serpente'**
  String get enemySerpentTailName;

  /// Nome do inimigo (Enemies.voidEye), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Olho do Abismo'**
  String get enemyVoidEyeName;

  /// Nome do inimigo (Enemies.hemisphere), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Hemisfério'**
  String get enemyHemisphereName;

  /// Nome do inimigo (Enemies.shadowGun), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Sombra Atiradora'**
  String get enemyShadowGunName;

  /// Nome do inimigo (Enemies.shadowFly), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Sombra Alada'**
  String get enemyShadowFlyName;

  /// Nome do inimigo (Enemies.shadowJumper), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Sombra Saltadora'**
  String get enemyShadowJumperName;

  /// Nome do inimigo (Enemies.shadowNest), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Ninho de Sombras'**
  String get enemyShadowNestName;

  /// Nome do inimigo (Enemies.shadowTick), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Carrapato de Sombra'**
  String get enemyShadowTickName;

  /// Nome do inimigo (Enemies.predator), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Sombra Predadora'**
  String get enemyPredatorName;

  /// Nome do inimigo (Enemies.stalker), mostrado no HUD da batalha e no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Sombra Espreitadora'**
  String get enemyStalkerName;

  /// Tipo de inimigo: blindado (Projétil -50%, Energia +100%).
  ///
  /// In pt, this message translates to:
  /// **'Máquina'**
  String get enemyKindMachine;

  /// Tipo de inimigo: carne (Projétil +50%, Energia -50%).
  ///
  /// In pt, this message translates to:
  /// **'Orgânico'**
  String get enemyKindOrganic;

  /// Tipo de inimigo: fora da matéria normal (Projétil e Corpo-a-corpo o atravessam).
  ///
  /// In pt, this message translates to:
  /// **'Etéreo'**
  String get enemyKindEthereal;

  /// Elemento de um inimigo.
  ///
  /// In pt, this message translates to:
  /// **'Neutro'**
  String get elementNeutral;

  /// Elemento de um inimigo.
  ///
  /// In pt, this message translates to:
  /// **'Fogo'**
  String get elementFire;

  /// Elemento de um inimigo.
  ///
  /// In pt, this message translates to:
  /// **'Aqua'**
  String get elementAqua;

  /// Elemento de um inimigo.
  ///
  /// In pt, this message translates to:
  /// **'Elétrico'**
  String get elementElec;

  /// Elemento de um inimigo.
  ///
  /// In pt, this message translates to:
  /// **'Madeira'**
  String get elementWood;

  /// Categoria de inimigo no Compêndio: inimigo de batalha normal.
  ///
  /// In pt, this message translates to:
  /// **'Comum'**
  String get bestiaryTierCommon;

  /// Categoria de inimigo no Compêndio: inimigo de batalha de elite.
  ///
  /// In pt, this message translates to:
  /// **'Elite'**
  String get bestiaryTierElite;

  /// Categoria de inimigo no Compêndio: chefe do ato.
  ///
  /// In pt, this message translates to:
  /// **'Chefe'**
  String get bestiaryTierBoss;

  /// Compêndio: como o inimigo gruntGun luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Capanga armado com um rifle de assalto.'**
  String get bestiaryGruntGunDesc;

  /// Compêndio: como o inimigo gruntDuck luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Fica posicionado agachado, disparando rajadas de tiros.'**
  String get bestiaryGruntDuckDesc;

  /// Compêndio: como o inimigo gruntMelee luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Treinado no combate corpo-a-corpo.'**
  String get bestiaryGruntMeleeDesc;

  /// Compêndio: como o inimigo gruntGrenade luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Granadeiro, utiliza granadas incendiárias.'**
  String get bestiaryGruntGrenadeDesc;

  /// Compêndio: como o inimigo gruntArtillery luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Opera um morteiro.'**
  String get bestiaryGruntArtilleryDesc;

  /// Compêndio: como o inimigo sentry luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Torreta retrátil.'**
  String get bestiarySentryDesc;

  /// Compêndio: como o inimigo rooster luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Galo ciborgue, avança rapidamente.'**
  String get bestiaryRoosterDesc;

  /// Compêndio: como o inimigo brute luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Usa um escudo frontal e está armado com uma escopeta. Espere ele abaixar o escudo para atacar, ou ataque pelos flancos.'**
  String get bestiaryBruteDesc;

  /// Compêndio: como o inimigo digger luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Engenheiro especialista em túneis.'**
  String get bestiaryDiggerDesc;

  /// Compêndio: como o inimigo prism luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Armado com uma submetralhadora; sempre anda em dupla.'**
  String get bestiaryPrismDesc;

  /// Compêndio: como o inimigo lavaGuard luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Peça de artilharia automática que dispara morteiros e granadas incendiárias.'**
  String get bestiaryLavaGuardDesc;

  /// Compêndio: como o inimigo twoHead luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Aberração criada em laboratório, armada com uma submetralhadora e granadas.'**
  String get bestiaryTwoHeadDesc;

  /// Compêndio: como o inimigo tank luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Tanque de guerra leve modelo TAURUS-RTX74, armado com lança-mísseis e metralhadora.'**
  String get bestiaryTankDesc;

  /// Compêndio: como o inimigo colonel luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Comandante tático de toda a operação, sempre acompanhado de guarda-costas.'**
  String get bestiaryColonelDesc;

  /// Compêndio: como o inimigo argos luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Mainframe central da base. Possui uma IA autônoma.'**
  String get bestiaryArgosDesc;

  /// Compêndio: como o inimigo etWarrior luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Nativo armado com uma espécie de arma de haste, bastante ágil.'**
  String get bestiaryEtWarriorDesc;

  /// Compêndio: como o inimigo etGunner luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Nativo armado com uma espécie de canhão improvisado, bastante ágil.'**
  String get bestiaryEtGunnerDesc;

  /// Compêndio: como o inimigo etTrap luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Criatura que espreita debaixo da terra; é preciso atraí-la para expô-la.'**
  String get bestiaryEtTrapDesc;

  /// Compêndio: como o inimigo etShaman luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Espécie de xamã dos nativos, cria esferas de energia.'**
  String get bestiaryEtShamanDesc;

  /// Compêndio: como o inimigo etShieldBearer luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Nativo com uma espécie de escudo de energia frontal rudimentar; costuma proteger outros.'**
  String get bestiaryEtShieldBearerDesc;

  /// Compêndio: como o inimigo etHealer luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Espécie de curandeiro dos nativos, elimine-o primeiro.'**
  String get bestiaryEtHealerDesc;

  /// Compêndio: como o inimigo sentinel luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Antiga arma de defesa automática das ruínas, dispara fogo de varredura.'**
  String get bestiarySentinelDesc;

  /// Compêndio: como o inimigo scarab luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Espécie de drone explosivo, anda em enxames.'**
  String get bestiaryScarabDesc;

  /// Compêndio: como o inimigo leaper luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Besta nativa que ataca com longos saltos.'**
  String get bestiaryLeaperDesc;

  /// Compêndio: como o inimigo laserDrone luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Drone de vigilância das ruínas. Muito ágil, trava a mira no seu painel e dispara um laser (15).'**
  String get bestiaryLaserDroneDesc;

  /// Compêndio: como o inimigo etRider luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Nativo que cavalga uma besta de carga, cuidado com suas investidas.'**
  String get bestiaryEtRiderDesc;

  /// Compêndio: como o inimigo ruinGolem luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Antigo construto das ruínas, demole tudo ao seu redor.'**
  String get bestiaryRuinGolemDesc;

  /// Compêndio: como o inimigo etChampion luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Guerreiro veterano da tribo. Alterna um corte que alcança 2 painéis em linha e outro que varre a coluna inteira (25).'**
  String get bestiaryEtChampionDesc;

  /// Compêndio: como o inimigo priestess luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Sacerdotisa dos nativos, cria ilusões e se mistura entre elas.'**
  String get bestiaryPriestessDesc;

  /// Compêndio: como o inimigo portal luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Antiga tecnologia de portais presente nas ruínas, utilizada pelos nativos.'**
  String get bestiaryPortalDesc;

  /// Compêndio: como o inimigo tribeKing luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Líder tribal dos nativos. Seus totens de energia o mantêm invulnerável.'**
  String get bestiaryTribeKingDesc;

  /// Compêndio: como o inimigo highPriest luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Alto sacerdote dos nativos, interrompa seu ritual antes que seja completado.'**
  String get bestiaryHighPriestDesc;

  /// Compêndio: como o inimigo serpent luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Antigo construto que espreita as ruínas, venerado como deus pelos nativos.'**
  String get bestiarySerpentDesc;

  /// Compêndio: como o inimigo shadowGun luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Ser que dispara algum tipo de projétil de energia escura.'**
  String get bestiaryShadowGunDesc;

  /// Compêndio: como o inimigo shadowFly luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Ser flutuante que parece desaparecer e dispara esferas de energia escura.'**
  String get bestiaryShadowFlyDesc;

  /// Compêndio: como o inimigo shadowJumper luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Besta predadora que se materializa no momento do bote.'**
  String get bestiaryShadowJumperDesc;

  /// Compêndio: como o inimigo shadowNest luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Ninho de criaturas nefastas.'**
  String get bestiaryShadowNestDesc;

  /// Compêndio: como o inimigo predator luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Predador que some nas sombras e reaparece para dar um bote certeiro; atraia-o para uma armadilha.'**
  String get bestiaryPredatorDesc;

  /// Compêndio: como o inimigo stalker luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Ataca com uma rajada de energia escura.'**
  String get bestiaryStalkerDesc;

  /// Compêndio: como o inimigo voidEye luta. Caixa pequena; números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Ao se partir, solta Hemisférios e fica invulnerável.'**
  String get bestiaryVoidEyeDesc;

  /// Raridade de carta ou relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Comum'**
  String get rarityCommon;

  /// No description provided for @rarityUncommon.
  ///
  /// In pt, this message translates to:
  /// **'Incomum'**
  String get rarityUncommon;

  /// No description provided for @rarityRare.
  ///
  /// In pt, this message translates to:
  /// **'Raro'**
  String get rarityRare;

  /// Família de carta (tag na carta e no manual).
  ///
  /// In pt, this message translates to:
  /// **'Projétil'**
  String get familyProjectile;

  /// No description provided for @familyExplosive.
  ///
  /// In pt, this message translates to:
  /// **'Explosivo'**
  String get familyExplosive;

  /// Família de carta: armas de energia.
  ///
  /// In pt, this message translates to:
  /// **'Energia'**
  String get familyEnergy;

  /// Família de carta: ataques corpo a corpo.
  ///
  /// In pt, this message translates to:
  /// **'Corpo-a-corpo'**
  String get familyMelee;

  /// No description provided for @familyEquipment.
  ///
  /// In pt, this message translates to:
  /// **'Equipamento'**
  String get familyEquipment;

  /// No description provided for @familyConsumable.
  ///
  /// In pt, this message translates to:
  /// **'Consumível'**
  String get familyConsumable;

  /// No description provided for @familyTactical.
  ///
  /// In pt, this message translates to:
  /// **'Tático'**
  String get familyTactical;

  /// Deck inicial de teste (desenvolvimento).
  ///
  /// In pt, this message translates to:
  /// **'teste e animação'**
  String get deckTestName;

  /// No description provided for @deckTestTagline.
  ///
  /// In pt, this message translates to:
  /// **'Testar animações das cartas.'**
  String get deckTestTagline;

  /// Nome de deck inicial, escolhido em Novo jogo.
  ///
  /// In pt, this message translates to:
  /// **'Kit Padrão'**
  String get deckStandardName;

  /// Frase sob o nome do deck inicial.
  ///
  /// In pt, this message translates to:
  /// **'Esteja equipado e preparado para qualquer desafio.'**
  String get deckStandardTagline;

  /// No description provided for @deckProjectileName.
  ///
  /// In pt, this message translates to:
  /// **'Projéteis'**
  String get deckProjectileName;

  /// No description provided for @deckProjectileTagline.
  ///
  /// In pt, this message translates to:
  /// **'Armado até os dentes. Encare seus inimigos com puro poder de fogo.'**
  String get deckProjectileTagline;

  /// No description provided for @deckMeleeName.
  ///
  /// In pt, this message translates to:
  /// **'Corpo-a-corpo'**
  String get deckMeleeName;

  /// No description provided for @deckMeleeTagline.
  ///
  /// In pt, this message translates to:
  /// **'Seja mestre do combate corpo-a-corpo. Enfrente seus inimigos cara a cara.'**
  String get deckMeleeTagline;

  /// No description provided for @deckEnergyName.
  ///
  /// In pt, this message translates to:
  /// **'Energia'**
  String get deckEnergyName;

  /// No description provided for @deckEnergyTagline.
  ///
  /// In pt, this message translates to:
  /// **'Usando as armas mais avançadas. Cause dano em área e incapacite seus inimigos.'**
  String get deckEnergyTagline;

  /// No description provided for @deckExplosiveName.
  ///
  /// In pt, this message translates to:
  /// **'Explosivos'**
  String get deckExplosiveName;

  /// No description provided for @deckExplosiveTagline.
  ///
  /// In pt, this message translates to:
  /// **'Especialize-se em explosivos. Mande seus problemas pelos ares.'**
  String get deckExplosiveTagline;

  /// Botão que fecha a escolha de carta sem escolher.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get cardViewCancel;

  /// Nome da carta 'shot'.
  ///
  /// In pt, this message translates to:
  /// **'Tiro Rápido'**
  String get chipShotName;

  /// Descrição da carta 'shot'.
  ///
  /// In pt, this message translates to:
  /// **'Dispara um projétil.'**
  String get chipShotDesc;

  /// Nome da carta 'cannon'.
  ///
  /// In pt, this message translates to:
  /// **'Tiro Mirado'**
  String get chipCannonName;

  /// Descrição da carta 'cannon'.
  ///
  /// In pt, this message translates to:
  /// **'Dispara um projétil.'**
  String get chipCannonDesc;

  /// Nome da carta 'smg'.
  ///
  /// In pt, this message translates to:
  /// **'SMG'**
  String get chipSmgName;

  /// Descrição da carta 'smg'.
  ///
  /// In pt, this message translates to:
  /// **'Rajada de 3 tiros.'**
  String get chipSmgDesc;

  /// Nome da carta 'shotgun'.
  ///
  /// In pt, this message translates to:
  /// **'Escopeta'**
  String get chipShotgunName;

  /// Descrição da carta 'shotgun'.
  ///
  /// In pt, this message translates to:
  /// **'Acerta o alvo e o painel atrás.'**
  String get chipShotgunDesc;

  /// Nome da carta 'vshot'.
  ///
  /// In pt, this message translates to:
  /// **'Plasma'**
  String get chipVShotName;

  /// Descrição da carta 'vshot'.
  ///
  /// In pt, this message translates to:
  /// **'Acerta o alvo e as diagonais atrás dele.'**
  String get chipVShotDesc;

  /// Nome da carta 'melta'.
  ///
  /// In pt, this message translates to:
  /// **'Melta'**
  String get chipMeltaName;

  /// Descrição da carta 'melta'.
  ///
  /// In pt, this message translates to:
  /// **'Acerta toda a linha à sua frente.'**
  String get chipMeltaDesc;

  /// Nome da carta 'missile'.
  ///
  /// In pt, this message translates to:
  /// **'Míssil'**
  String get chipMissileName;

  /// Descrição da carta 'missile'.
  ///
  /// In pt, this message translates to:
  /// **'Explode em cruz no primeiro alvo da linha.'**
  String get chipMissileDesc;

  /// Nome da carta 'baton'.
  ///
  /// In pt, this message translates to:
  /// **'Cacetete'**
  String get chipBatonName;

  /// Descrição da carta 'baton'.
  ///
  /// In pt, this message translates to:
  /// **'Golpe frontal que atordoa por 3 s.'**
  String get chipBatonDesc;

  /// Nome da carta 'sword'.
  ///
  /// In pt, this message translates to:
  /// **'Espada'**
  String get chipSwordName;

  /// Descrição da carta 'sword'.
  ///
  /// In pt, this message translates to:
  /// **'Golpeia a coluna a frente.'**
  String get chipSwordDesc;

  /// Nome da carta 'shoulder_bash'.
  ///
  /// In pt, this message translates to:
  /// **'Ombrada'**
  String get chipShoulderBashName;

  /// Descrição da carta 'shoulder_bash'.
  ///
  /// In pt, this message translates to:
  /// **'Golpe frontal que empurra o alvo.'**
  String get chipShoulderBashDesc;

  /// Nome da carta 'energy_whip'.
  ///
  /// In pt, this message translates to:
  /// **'Chicote de Energia'**
  String get chipEnergyWhipName;

  /// Descrição da carta 'energy_whip'.
  ///
  /// In pt, this message translates to:
  /// **'Acerta os 2 painéis à frente e puxa quem está no segundo.'**
  String get chipEnergyWhipDesc;

  /// Nome da carta 'seismic_hammer'.
  ///
  /// In pt, this message translates to:
  /// **'Martelo Sísmico'**
  String get chipSeismicHammerName;

  /// Descrição da carta 'seismic_hammer'.
  ///
  /// In pt, this message translates to:
  /// **'Acerta o painel à frente e o racha.'**
  String get chipSeismicHammerDesc;

  /// Nome da carta 'grenade'.
  ///
  /// In pt, this message translates to:
  /// **'Granada'**
  String get chipGrenadeName;

  /// Descrição da carta 'grenade'.
  ///
  /// In pt, this message translates to:
  /// **'Atira no 3º painel à frente. Uso único.'**
  String get chipGrenadeDesc;

  /// Nome da carta 'incendiary_grenade'.
  ///
  /// In pt, this message translates to:
  /// **'Granada Incendiária'**
  String get chipIncendiaryGrenadeName;

  /// Descrição da carta 'incendiary_grenade'.
  ///
  /// In pt, this message translates to:
  /// **'Atira no 3º painel à frente: centro vira Lava. Uso único.'**
  String get chipIncendiaryGrenadeDesc;

  /// Nome da carta 'smoke_grenade'.
  ///
  /// In pt, this message translates to:
  /// **'Granada de Fumaça'**
  String get chipSmokeGrenadeName;

  /// Descrição da carta 'smoke_grenade'.
  ///
  /// In pt, this message translates to:
  /// **'Atira no 3º painel à frente: deixa Fumaça. Uso único.'**
  String get chipSmokeGrenadeDesc;

  /// Nome da carta 'stun_grenade'.
  ///
  /// In pt, this message translates to:
  /// **'Granada Atordoante'**
  String get chipStunGrenadeName;

  /// Descrição da carta 'stun_grenade'.
  ///
  /// In pt, this message translates to:
  /// **'Atira no 3º painel à frente: atordoa. Uso único.'**
  String get chipStunGrenadeDesc;

  /// Nome da carta 'recover'.
  ///
  /// In pt, this message translates to:
  /// **'Primeiros Socorros'**
  String get chipRecoverName;

  /// Descrição da carta 'recover'.
  ///
  /// In pt, this message translates to:
  /// **'Recupera 10 de vida. Uso único.'**
  String get chipRecoverDesc;

  /// Nome da carta 'atk_boost'.
  ///
  /// In pt, this message translates to:
  /// **'Bala Oca'**
  String get chipAtkBoostName;

  /// Descrição da carta 'atk_boost'.
  ///
  /// In pt, this message translates to:
  /// **'O próximo ataque causa +10 de dano.'**
  String get chipAtkBoostDesc;

  /// Nome da carta 'energy_drink'.
  ///
  /// In pt, this message translates to:
  /// **'Energético'**
  String get chipEnergyDrinkName;

  /// Descrição da carta 'energy_drink'.
  ///
  /// In pt, this message translates to:
  /// **'+2 de Energia neste turno.'**
  String get chipEnergyDrinkDesc;

  /// Nome da carta 'energy_tank'.
  ///
  /// In pt, this message translates to:
  /// **'Tanque de Energia'**
  String get chipEnergyTankName;

  /// Descrição da carta 'energy_tank'.
  ///
  /// In pt, this message translates to:
  /// **'+1 de Energia máxima até o fim da luta. Uso único.'**
  String get chipEnergyTankDesc;

  /// Nome da carta 'power_generator'.
  ///
  /// In pt, this message translates to:
  /// **'Gerador de Energia'**
  String get chipPowerGeneratorName;

  /// Descrição da carta 'power_generator'.
  ///
  /// In pt, this message translates to:
  /// **'A carga carrega 20% mais rápido até o fim da luta. Uso único.'**
  String get chipPowerGeneratorDesc;

  /// Nome da carta 'cracker'.
  ///
  /// In pt, this message translates to:
  /// **'Rachador'**
  String get chipCrackerName;

  /// Descrição da carta 'cracker'.
  ///
  /// In pt, this message translates to:
  /// **'Projetil que racha o painel do alvo .'**
  String get chipCrackerDesc;

  /// Nome da carta 'bubble_push'.
  ///
  /// In pt, this message translates to:
  /// **'Canhão d\'agua'**
  String get chipBubblePushName;

  /// Descrição da carta 'bubble_push'.
  ///
  /// In pt, this message translates to:
  /// **'Molha e empurra o alvo.'**
  String get chipBubblePushDesc;

  /// Nome da carta 'cross_flame'.
  ///
  /// In pt, this message translates to:
  /// **'Chama Cruzada'**
  String get chipCrossFlameName;

  /// Descrição da carta 'cross_flame'.
  ///
  /// In pt, this message translates to:
  /// **'Lançada no primeiro inimigo da linha, por cima de obstáculos: explode em cruz.'**
  String get chipCrossFlameDesc;

  /// Nome da carta 'thunder_lance'.
  ///
  /// In pt, this message translates to:
  /// **'Lança Trovão'**
  String get chipThunderLanceName;

  /// Descrição da carta 'thunder_lance'.
  ///
  /// In pt, this message translates to:
  /// **'Acerta as 3 colunas inimigas da sua linha.'**
  String get chipThunderLanceDesc;

  /// Nome da carta 'barrier'.
  ///
  /// In pt, this message translates to:
  /// **'Escudo de Energia'**
  String get chipBarrierName;

  /// Descrição da carta 'barrier'.
  ///
  /// In pt, this message translates to:
  /// **'Anula o próximo dano. Dura até 5 s.'**
  String get chipBarrierDesc;

  /// Nome da carta 'mirror'.
  ///
  /// In pt, this message translates to:
  /// **'Escudo Refletor'**
  String get chipMirrorName;

  /// Descrição da carta 'mirror'.
  ///
  /// In pt, this message translates to:
  /// **'Escudo no seu painel por 5 s: devolve tiros inimigos com o dobro do dano.'**
  String get chipMirrorDesc;

  /// Nome da carta 'seed_grass'.
  ///
  /// In pt, this message translates to:
  /// **'Semear Grama'**
  String get chipSeedGrassName;

  /// Descrição da carta 'seed_grass'.
  ///
  /// In pt, this message translates to:
  /// **'Seus painéis viram Grama por 15 s.'**
  String get chipSeedGrassDesc;

  /// Nome da carta 'area_steal'.
  ///
  /// In pt, this message translates to:
  /// **'Avanço'**
  String get chipAreaStealName;

  /// Descrição da carta 'area_steal'.
  ///
  /// In pt, this message translates to:
  /// **'Rouba uma coluna inimiga, causa 5 de dano e empurra quem lá estiver.'**
  String get chipAreaStealDesc;

  /// Nome da carta 'rock'.
  ///
  /// In pt, this message translates to:
  /// **'Barricada'**
  String get chipBarricadeName;

  /// Descrição da carta 'rock'.
  ///
  /// In pt, this message translates to:
  /// **'Barricada de 40 HP à sua frente. Bloqueia tiros inimigos.'**
  String get chipBarricadeDesc;

  /// Nome da carta 'mine'.
  ///
  /// In pt, this message translates to:
  /// **'Mina'**
  String get chipMineName;

  /// Descrição da carta 'mine'.
  ///
  /// In pt, this message translates to:
  /// **'Mina escondida no lado inimigo: 40 de dano.'**
  String get chipMineDesc;

  /// Nome da carta 'turret'.
  ///
  /// In pt, this message translates to:
  /// **'Drone'**
  String get chipTurretName;

  /// Descrição da carta 'turret'.
  ///
  /// In pt, this message translates to:
  /// **'Drone de 30 HP que atira 5 de dano por segundo por 10 s.'**
  String get chipTurretDesc;

  /// Nome da carta 'hook'.
  ///
  /// In pt, this message translates to:
  /// **'Gancho'**
  String get chipHookName;

  /// Descrição da carta 'hook'.
  ///
  /// In pt, this message translates to:
  /// **'Puxa o primeiro alvo da linha para a frente e o atordoa.'**
  String get chipHookDesc;

  /// Nome da carta 'cryo_grenade'.
  ///
  /// In pt, this message translates to:
  /// **'Criogranada'**
  String get chipCryoGrenadeName;

  /// Descrição da carta 'cryo_grenade'.
  ///
  /// In pt, this message translates to:
  /// **'Atira no 3º painel à frente: molha e centro congela. Uso único.'**
  String get chipCryoGrenadeDesc;

  /// Nome da carta 'emp'.
  ///
  /// In pt, this message translates to:
  /// **'Pulso EMP'**
  String get chipEmpName;

  /// Descrição da carta 'emp'.
  ///
  /// In pt, this message translates to:
  /// **'Atira no 3º painel à frente: derruba escudos. Uso único.'**
  String get chipEmpDesc;

  /// Nome da carta 'neural_vine'.
  ///
  /// In pt, this message translates to:
  /// **'Vinha Neural'**
  String get chipNeuralVineName;

  /// Descrição da carta 'neural_vine'.
  ///
  /// In pt, this message translates to:
  /// **'Projetil que enraíza o alvo por 3 s.'**
  String get chipNeuralVineDesc;

  /// Nome da carta 'laser_sight'.
  ///
  /// In pt, this message translates to:
  /// **'Mira Laser'**
  String get chipLaserSightName;

  /// Descrição da carta 'laser_sight'.
  ///
  /// In pt, this message translates to:
  /// **'Marca o primeiro alvo da linha.'**
  String get chipLaserSightDesc;

  /// Nome da carta 'overcharge'.
  ///
  /// In pt, this message translates to:
  /// **'Sobrecarga'**
  String get chipOverchargeName;

  /// Descrição da carta 'overcharge'.
  ///
  /// In pt, this message translates to:
  /// **'A próxima carta de Ataque conta 2 vezes na corrente.'**
  String get chipOverchargeDesc;

  /// Nome da carta 'tractor_beam'.
  ///
  /// In pt, this message translates to:
  /// **'Feixe Trator'**
  String get chipTractorBeamName;

  /// Descrição da carta 'tractor_beam'.
  ///
  /// In pt, this message translates to:
  /// **'Puxa 1 painel todos os inimigos da linha.'**
  String get chipTractorBeamDesc;

  /// Nome da carta 'tesla_coil'.
  ///
  /// In pt, this message translates to:
  /// **'Bobina Tesla'**
  String get chipTeslaCoilName;

  /// Descrição da carta 'tesla_coil'.
  ///
  /// In pt, this message translates to:
  /// **'Bobina de 30 HP na frente: causa 5 de dano de energia.'**
  String get chipTeslaCoilDesc;

  /// Nome da carta 'overclock'.
  ///
  /// In pt, this message translates to:
  /// **'Overclock'**
  String get chipOverclockName;

  /// Descrição da carta 'overclock'.
  ///
  /// In pt, this message translates to:
  /// **'A próxima carta é usada 2 vezes. Uso único.'**
  String get chipOverclockDesc;

  /// Nome da carta 'sniper'.
  ///
  /// In pt, this message translates to:
  /// **'Rifle de Precisão'**
  String get chipSniperName;

  /// Descrição da carta 'sniper'.
  ///
  /// In pt, this message translates to:
  /// **'Dispare um projetil; +15 se o alvo estiver na coluna do fundo.'**
  String get chipSniperDesc;

  /// Nome da carta 'incendiary_round'.
  ///
  /// In pt, this message translates to:
  /// **'Bala Incendiária'**
  String get chipIncendiaryRoundName;

  /// Descrição da carta 'incendiary_round'.
  ///
  /// In pt, this message translates to:
  /// **'Dispare um projetil que incendeia o alvo.'**
  String get chipIncendiaryRoundDesc;

  /// Nome da carta 'piercing_shot'.
  ///
  /// In pt, this message translates to:
  /// **'Tiro Perfurante'**
  String get chipPiercingShotName;

  /// Descrição da carta 'piercing_shot'.
  ///
  /// In pt, this message translates to:
  /// **'Dispare um projetil que atravessa alvos.'**
  String get chipPiercingShotDesc;

  /// Nome da carta 'tranq_dart'.
  ///
  /// In pt, this message translates to:
  /// **'Dardo Tranquilizante'**
  String get chipTranqDartName;

  /// Descrição da carta 'tranq_dart'.
  ///
  /// In pt, this message translates to:
  /// **'Dispare um projetil que atordoa o alvo.'**
  String get chipTranqDartDesc;

  /// Nome da carta 'frag_grenade'.
  ///
  /// In pt, this message translates to:
  /// **'Granada Frag.'**
  String get chipFragGrenadeName;

  /// Descrição da carta 'frag_grenade'.
  ///
  /// In pt, this message translates to:
  /// **'Atira no 3º painel à frente: explode num quadrado 3x3. Uso único.'**
  String get chipFragGrenadeDesc;

  /// Nome da carta 'mortar'.
  ///
  /// In pt, this message translates to:
  /// **'Morteiro'**
  String get chipMortarName;

  /// Descrição da carta 'mortar'.
  ///
  /// In pt, this message translates to:
  /// **'Bombardeia a coluna do fundo. Uso único.'**
  String get chipMortarDesc;

  /// Nome da carta 'fissure_bomb'.
  ///
  /// In pt, this message translates to:
  /// **'Bomba de Fissura'**
  String get chipFissureBombName;

  /// Descrição da carta 'fissure_bomb'.
  ///
  /// In pt, this message translates to:
  /// **'Atira no 3º painel à frente: racha a coluna. Uso único.'**
  String get chipFissureBombDesc;

  /// Nome da carta 'fusion_laser'.
  ///
  /// In pt, this message translates to:
  /// **'Laser de Fusão'**
  String get chipFusionLaserName;

  /// Descrição da carta 'fusion_laser'.
  ///
  /// In pt, this message translates to:
  /// **'Laser que atravessa toda a linha; o painel do primeiro alvo vira Lava.'**
  String get chipFusionLaserDesc;

  /// Nome da carta 'freeze_ray'.
  ///
  /// In pt, this message translates to:
  /// **'Raio Congelante'**
  String get chipFreezeRayName;

  /// Descrição da carta 'freeze_ray'.
  ///
  /// In pt, this message translates to:
  /// **'Raio que molha o alvo e congela seu painél'**
  String get chipFreezeRayDesc;

  /// Nome da carta 'steady_beam'.
  ///
  /// In pt, this message translates to:
  /// **'Feixe Contínuo'**
  String get chipSteadyBeamName;

  /// Descrição da carta 'steady_beam'.
  ///
  /// In pt, this message translates to:
  /// **'Feixe Contínuo de energia.'**
  String get chipSteadyBeamDesc;

  /// Nome da carta 'dagger'.
  ///
  /// In pt, this message translates to:
  /// **'Adaga'**
  String get chipDaggerName;

  /// Descrição da carta 'dagger'.
  ///
  /// In pt, this message translates to:
  /// **'Golpe frontal.'**
  String get chipDaggerDesc;

  /// Nome da carta 'thermal_blade'.
  ///
  /// In pt, this message translates to:
  /// **'Lâmina Térmica'**
  String get chipThermalBladeName;

  /// Descrição da carta 'thermal_blade'.
  ///
  /// In pt, this message translates to:
  /// **'Golpeia a coluna a frente e incendeia os alvos.'**
  String get chipThermalBladeDesc;

  /// Nome da carta 'scythe'.
  ///
  /// In pt, this message translates to:
  /// **'Foice'**
  String get chipScytheName;

  /// Descrição da carta 'scythe'.
  ///
  /// In pt, this message translates to:
  /// **'Golpeia os 2 painéis diagonais à frente.'**
  String get chipScytheDesc;

  /// Nome da carta 'hydraulic_fist'.
  ///
  /// In pt, this message translates to:
  /// **'Punho Hidráulico'**
  String get chipHydraulicFistName;

  /// Descrição da carta 'hydraulic_fist'.
  ///
  /// In pt, this message translates to:
  /// **'Golpe frontal que empurra o alvo 3 painéis.'**
  String get chipHydraulicFistDesc;

  /// Nome da carta 'fire_turret'.
  ///
  /// In pt, this message translates to:
  /// **'Torre Incendiária'**
  String get chipFireTurretName;

  /// Descrição da carta 'fire_turret'.
  ///
  /// In pt, this message translates to:
  /// **'Torre de 30 HP que causa 5 de dano a cada 2 s por 10 s; alvos são incendiados.'**
  String get chipFireTurretDesc;

  /// Nome da carta 'minefield'.
  ///
  /// In pt, this message translates to:
  /// **'Campo Minado'**
  String get chipMinefieldName;

  /// Descrição da carta 'minefield'.
  ///
  /// In pt, this message translates to:
  /// **'2 minas escondidas no lado inimigo: 25 de dano cada.'**
  String get chipMinefieldDesc;

  /// Nome da carta 'stimulant'.
  ///
  /// In pt, this message translates to:
  /// **'Estimulante'**
  String get chipStimulantName;

  /// Descrição da carta 'stimulant'.
  ///
  /// In pt, this message translates to:
  /// **'+3 de Energia neste turno. Uso único.'**
  String get chipStimulantDesc;

  /// Nome da carta 'special_ammo'.
  ///
  /// In pt, this message translates to:
  /// **'Munição Especial'**
  String get chipSpecialAmmoName;

  /// Descrição da carta 'special_ammo'.
  ///
  /// In pt, this message translates to:
  /// **'Suas cartas de Projétil causam +3 de dano até o fim da luta. Uso único.'**
  String get chipSpecialAmmoDesc;

  /// Nome da carta 'combat_scan'.
  ///
  /// In pt, this message translates to:
  /// **'Análise de Combate'**
  String get chipCombatScanName;

  /// Descrição da carta 'combat_scan'.
  ///
  /// In pt, this message translates to:
  /// **'Marca todos os inimigos por 3 s: cada acerto causa +5.'**
  String get chipCombatScanDesc;

  /// Nome da carta 'jammer'.
  ///
  /// In pt, this message translates to:
  /// **'Interferência'**
  String get chipJammerName;

  /// Descrição da carta 'jammer'.
  ///
  /// In pt, this message translates to:
  /// **'Atordoa todos os inimigos por 3 s.'**
  String get chipJammerDesc;

  /// Nome da carta 'dash'.
  ///
  /// In pt, this message translates to:
  /// **'Investida'**
  String get chipDashName;

  /// Descrição da carta 'dash'.
  ///
  /// In pt, this message translates to:
  /// **'Avança até a frente do seu lado e golpeia o painel à frente.'**
  String get chipDashDesc;

  /// Nome da carta 'medic_drone'.
  ///
  /// In pt, this message translates to:
  /// **'Drone Médico'**
  String get chipMedicDroneName;

  /// Descrição da carta 'medic_drone'.
  ///
  /// In pt, this message translates to:
  /// **'Drone de 20 HP que cura 2 de vida por segundo por 8 s.'**
  String get chipMedicDroneDesc;

  /// Nome da carta 'dome_generator'.
  ///
  /// In pt, this message translates to:
  /// **'Gerador de Domo'**
  String get chipDomeGeneratorName;

  /// Descrição da carta 'dome_generator'.
  ///
  /// In pt, this message translates to:
  /// **'Anula os 3 próximos danos. Dura até 10 s.'**
  String get chipDomeGeneratorDesc;

  /// Nome da carta 'repair_kit'.
  ///
  /// In pt, this message translates to:
  /// **'Kit de Reparos'**
  String get chipRepairKitName;

  /// Descrição da carta 'repair_kit'.
  ///
  /// In pt, this message translates to:
  /// **'Recupera 5 de vida e remove os status negativos. Uso único.'**
  String get chipRepairKitDesc;

  /// Nome da carta 'nanobots'.
  ///
  /// In pt, this message translates to:
  /// **'Nanobots'**
  String get chipNanobotsName;

  /// Descrição da carta 'nanobots'.
  ///
  /// In pt, this message translates to:
  /// **'Regenera 1 de vida por segundo por 15 s. Uso único.'**
  String get chipNanobotsDesc;

  /// Nome da carta 'tactical_reload'.
  ///
  /// In pt, this message translates to:
  /// **'Recarga Tática'**
  String get chipTacticalReloadName;

  /// Descrição da carta 'tactical_reload'.
  ///
  /// In pt, this message translates to:
  /// **'Compra 2 cartas (máximo 7 cartas).'**
  String get chipTacticalReloadDesc;

  /// Nome da carta 'resonance'.
  ///
  /// In pt, this message translates to:
  /// **'Pulso Ressonante'**
  String get chipResonanceName;

  /// Descrição da carta 'resonance'.
  ///
  /// In pt, this message translates to:
  /// **'Projetil de energia: dano extra pela posição na corrente.'**
  String get chipResonanceDesc;

  /// Nome da carta 'wildcard'.
  ///
  /// In pt, this message translates to:
  /// **'Coringa'**
  String get chipWildcardName;

  /// Descrição da carta 'wildcard'.
  ///
  /// In pt, this message translates to:
  /// **'A próxima carta de Ataque conta como da família da corrente atual.'**
  String get chipWildcardDesc;

  /// Nome da carta 'adrenaline'.
  ///
  /// In pt, this message translates to:
  /// **'Adrenalina'**
  String get chipAdrenalineName;

  /// Descrição da carta 'adrenaline'.
  ///
  /// In pt, this message translates to:
  /// **'Os 3 próximos ataques causam +5 de dano. Uso único.'**
  String get chipAdrenalineDesc;

  /// Nome da carta 'ricochet'.
  ///
  /// In pt, this message translates to:
  /// **'Ricochete'**
  String get chipRicochetName;

  /// Descrição da carta 'ricochet'.
  ///
  /// In pt, this message translates to:
  /// **'Atira um projétil que rebate em um alvo aleatório.'**
  String get chipRicochetDesc;

  /// Nome da carta 'voltaic_arc'.
  ///
  /// In pt, this message translates to:
  /// **'Arco Voltaico'**
  String get chipVoltaicArcName;

  /// Descrição da carta 'voltaic_arc'.
  ///
  /// In pt, this message translates to:
  /// **'Projétil de energia que salta para um inimigo adjacente ao alvo'**
  String get chipVoltaicArcDesc;

  /// Nome da carta 'homing_rocket'.
  ///
  /// In pt, this message translates to:
  /// **'Foguete Teleguiado'**
  String get chipHomingRocketName;

  /// Descrição da carta 'homing_rocket'.
  ///
  /// In pt, this message translates to:
  /// **'Acerta alvo com menos vida; explode em cruz. Uso único.'**
  String get chipHomingRocketDesc;

  /// Nome da carta 'c4'.
  ///
  /// In pt, this message translates to:
  /// **'Carga C4'**
  String get chipC4Name;

  /// Descrição da carta 'c4'.
  ///
  /// In pt, this message translates to:
  /// **'Gruda no primeiro inimigo da linha e explode em cruz 3 s depois. Uso único.'**
  String get chipC4Desc;

  /// Nome da carta 'tnt'.
  ///
  /// In pt, this message translates to:
  /// **'TNT'**
  String get chipTntName;

  /// Descrição da carta 'tnt'.
  ///
  /// In pt, this message translates to:
  /// **'Lançada uma tnt no 3º painel à frente, que explode 2 s depois. Uso único.'**
  String get chipTntDesc;

  /// Nome da carta 'assisted_aim'.
  ///
  /// In pt, this message translates to:
  /// **'Mira Assistida'**
  String get chipAssistedAimName;

  /// Descrição da carta 'assisted_aim'.
  ///
  /// In pt, this message translates to:
  /// **'O próximo tiro acerta o alvo com menos vida, em qualquer linha.'**
  String get chipAssistedAimDesc;

  /// Nome da carta 'hologram'.
  ///
  /// In pt, this message translates to:
  /// **'Holograma'**
  String get chipHologramName;

  /// Descrição da carta 'hologram'.
  ///
  /// In pt, this message translates to:
  /// **'Isca de 40 HP no seu painel por 5 s: Atrai inimigos.'**
  String get chipHologramDesc;

  /// Nome da carta 'spear'.
  ///
  /// In pt, this message translates to:
  /// **'Lança'**
  String get chipSpearName;

  /// Descrição da carta 'spear'.
  ///
  /// In pt, this message translates to:
  /// **'Lança que empurra o alvo e crava no chão bloqueando movimentos inimigos.'**
  String get chipSpearDesc;

  /// Nome da carta 'energy_cannon'.
  ///
  /// In pt, this message translates to:
  /// **'Canhão de braço'**
  String get chipEnergyCannonName;

  /// Descrição da carta 'energy_cannon'.
  ///
  /// In pt, this message translates to:
  /// **'Projetil de energia.'**
  String get chipEnergyCannonDesc;

  /// Nome da carta 'polearm'.
  ///
  /// In pt, this message translates to:
  /// **'Arma de Haste'**
  String get chipPolearmName;

  /// Descrição da carta 'polearm'.
  ///
  /// In pt, this message translates to:
  /// **'Golpeia os 2 painéis à frente e empurra o alvo que estiver no segundo painel.'**
  String get chipPolearmDesc;

  /// Nome da carta 'bug'.
  ///
  /// In pt, this message translates to:
  /// **'Bug'**
  String get chipBugName;

  /// Descrição da carta 'bug'.
  ///
  /// In pt, this message translates to:
  /// **'Não faz nada.'**
  String get chipBugDesc;

  /// Nome da carta 'whisper'.
  ///
  /// In pt, this message translates to:
  /// **'Sussurro'**
  String get chipWhisperName;

  /// Descrição da carta 'whisper'.
  ///
  /// In pt, this message translates to:
  /// **'Ao ser comprada, causa 2 de dano em você.'**
  String get chipWhisperDesc;

  /// Nome da carta 'execution_shot'.
  ///
  /// In pt, this message translates to:
  /// **'Tiro de Execução'**
  String get chipExecutionShotName;

  /// Descrição da carta 'execution_shot'.
  ///
  /// In pt, this message translates to:
  /// **'Dispara um projetil; +20 de dano se o alvo estiver abaixo de 30% da vida.'**
  String get chipExecutionShotDesc;

  /// Nome da carta 'stacking_round'.
  ///
  /// In pt, this message translates to:
  /// **'Tiro Contínuo'**
  String get chipStackingRoundName;

  /// Descrição da carta 'stacking_round'.
  ///
  /// In pt, this message translates to:
  /// **'Dispara um projetil. +5 de dano em todas as copias desta carta.'**
  String get chipStackingRoundDesc;

  /// Nome da carta 'static_discharge'.
  ///
  /// In pt, this message translates to:
  /// **'Descarga Estática'**
  String get chipStaticDischargeName;

  /// Descrição da carta 'static_discharge'.
  ///
  /// In pt, this message translates to:
  /// **'Dispara um projetil de energia; se o alvo estiver Molhado, atordoa por 1 s.'**
  String get chipStaticDischargeDesc;

  /// Nome da carta 'conductor'.
  ///
  /// In pt, this message translates to:
  /// **'Condutor'**
  String get chipConductorName;

  /// Descrição da carta 'conductor'.
  ///
  /// In pt, this message translates to:
  /// **'Projetil de energia; se o alvo estiver Molhado, salta para todos os alvos molhados.'**
  String get chipConductorDesc;

  /// Nome da carta 'quantum_anchor'.
  ///
  /// In pt, this message translates to:
  /// **'Ancoragem Quântica'**
  String get chipQuantumAnchorName;

  /// Descrição da carta 'quantum_anchor'.
  ///
  /// In pt, this message translates to:
  /// **'Dispara um projetil de energia; um alvo Etéreo atingido fica sólido por 3 s.'**
  String get chipQuantumAnchorDesc;

  /// Nome da carta 'network_surge'.
  ///
  /// In pt, this message translates to:
  /// **'Sobrecarga de Rede'**
  String get chipNetworkSurgeName;

  /// Descrição da carta 'network_surge'.
  ///
  /// In pt, this message translates to:
  /// **'Atinge todas as Máquinas da arena.'**
  String get chipNetworkSurgeDesc;

  /// Nome da carta 'sweep_laser'.
  ///
  /// In pt, this message translates to:
  /// **'Laser de Varredura'**
  String get chipSweepLaserName;

  /// Descrição da carta 'sweep_laser'.
  ///
  /// In pt, this message translates to:
  /// **'Dispara laseres nos primeiros alvos das 3 linhas.'**
  String get chipSweepLaserDesc;

  /// Nome da carta 'detonator'.
  ///
  /// In pt, this message translates to:
  /// **'Detonador'**
  String get chipDetonatorName;

  /// Descrição da carta 'detonator'.
  ///
  /// In pt, this message translates to:
  /// **'Cada inimigo Queimando leva o dano da carta e deixa de queimar.'**
  String get chipDetonatorDesc;

  /// Nome da carta 'gravity_grenade'.
  ///
  /// In pt, this message translates to:
  /// **'Granada Grav.'**
  String get chipGravityGrenadeName;

  /// Descrição da carta 'gravity_grenade'.
  ///
  /// In pt, this message translates to:
  /// **'Atira no 3º painel à frente: atrai os alvos para o centro. Uso único.'**
  String get chipGravityGrenadeDesc;

  /// Nome da carta 'parry'.
  ///
  /// In pt, this message translates to:
  /// **'Aparar'**
  String get chipParryName;

  /// Descrição da carta 'parry'.
  ///
  /// In pt, this message translates to:
  /// **'Por 3 s, apara todo ataque e revida no primeiro inimigo da sua linha.'**
  String get chipParryDesc;

  /// Nome da carta 'acrobatic_leap'.
  ///
  /// In pt, this message translates to:
  /// **'Salto Acrobático'**
  String get chipAcrobaticLeapName;

  /// Descrição da carta 'acrobatic_leap'.
  ///
  /// In pt, this message translates to:
  /// **'Golpeia o painel à frente e recua 1 painel.'**
  String get chipAcrobaticLeapDesc;

  /// Nome da carta 'vampire_blade'.
  ///
  /// In pt, this message translates to:
  /// **'Lâmina Vampírica'**
  String get chipVampireBladeName;

  /// Descrição da carta 'vampire_blade'.
  ///
  /// In pt, this message translates to:
  /// **'Golpe frontal que cura metade do dano causado.'**
  String get chipVampireBladeDesc;

  /// Nome da carta 'ammo_kit'.
  ///
  /// In pt, this message translates to:
  /// **'Kit de Munição'**
  String get chipAmmoKitName;

  /// Descrição da carta 'ammo_kit'.
  ///
  /// In pt, this message translates to:
  /// **'Põe 2 Tiros Rápidos na mão, nesta luta. Uso único.'**
  String get chipAmmoKitDesc;

  /// Nome da carta 'recycle_capsule'.
  ///
  /// In pt, this message translates to:
  /// **'Reciclagem'**
  String get chipRecycleCapsuleName;

  /// Descrição da carta 'recycle_capsule'.
  ///
  /// In pt, this message translates to:
  /// **'A última carta usada volta do descarte para a mão. Uso único.'**
  String get chipRecycleCapsuleDesc;

  /// Nome da carta 'reserve_battery'.
  ///
  /// In pt, this message translates to:
  /// **'Bateria Reserva'**
  String get chipReserveBatteryName;

  /// Descrição da carta 'reserve_battery'.
  ///
  /// In pt, this message translates to:
  /// **'A Energia que sobrar neste turno passa para a próxima. Uso único.'**
  String get chipReserveBatteryDesc;

  /// Nome da carta 'stabilizer'.
  ///
  /// In pt, this message translates to:
  /// **'Estabilizador'**
  String get chipStabilizerName;

  /// Descrição da carta 'stabilizer'.
  ///
  /// In pt, this message translates to:
  /// **'As cartas da próxima mão custam 1 a menos. Uso único.'**
  String get chipStabilizerDesc;

  /// Nome da carta 'emergency_syringe'.
  ///
  /// In pt, this message translates to:
  /// **'Seringa Emergêncial'**
  String get chipEmergencySyringeName;

  /// Descrição da carta 'emergency_syringe'.
  ///
  /// In pt, this message translates to:
  /// **'Cura 25 de vida se você estiver abaixo de 30% da vida; senão, cura 5. Uso único.'**
  String get chipEmergencySyringeDesc;

  /// Nome da carta 'freeze_spray'.
  ///
  /// In pt, this message translates to:
  /// **'Nitrogenio Líq.'**
  String get chipFreezeSprayName;

  /// Descrição da carta 'freeze_spray'.
  ///
  /// In pt, this message translates to:
  /// **'Os painéis a sua frente congelam.'**
  String get chipFreezeSprayDesc;

  /// Nome da carta 'repair_platform'.
  ///
  /// In pt, this message translates to:
  /// **'Plataforma de Reparo'**
  String get chipRepairPlatformName;

  /// Descrição da carta 'repair_platform'.
  ///
  /// In pt, this message translates to:
  /// **'Restaura os painéis do seu lado.'**
  String get chipRepairPlatformDesc;

  /// Nome da carta 'charge_pad'.
  ///
  /// In pt, this message translates to:
  /// **'Placa de Recarga'**
  String get chipChargePadName;

  /// Descrição da carta 'charge_pad'.
  ///
  /// In pt, this message translates to:
  /// **'Seu painel enche a carga 50% mais rápido enquanto você estiver nele, por 10 s.'**
  String get chipChargePadDesc;

  /// Nome da carta 'retreat_order'.
  ///
  /// In pt, this message translates to:
  /// **'Intimidar'**
  String get chipRetreatOrderName;

  /// Descrição da carta 'retreat_order'.
  ///
  /// In pt, this message translates to:
  /// **'Empurra todos os inimigos 1 painel para trás.'**
  String get chipRetreatOrderDesc;

  /// Nome da carta 'pattern_reading'.
  ///
  /// In pt, this message translates to:
  /// **'Leitura de Padrão'**
  String get chipPatternReadingName;

  /// Descrição da carta 'pattern_reading'.
  ///
  /// In pt, this message translates to:
  /// **'Por 5 s, você leva metade do dano.'**
  String get chipPatternReadingDesc;

  /// Descrição da carta 'smg' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Rajada de 4 tiros.'**
  String get chipSmgUpDesc;

  /// Descrição da carta 'baton' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Golpeia a coluna à frente e atordoa por 4 s.'**
  String get chipBatonUpDesc;

  /// Descrição da carta 'stun_grenade' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Atira no 3º painel à frente: atordoa por 4 s. Uso único.'**
  String get chipStunGrenadeUpDesc;

  /// Descrição da carta 'smoke_grenade' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Atira no 3º painel à frente: deixa Fumaça por 15 s. Uso único.'**
  String get chipSmokeGrenadeUpDesc;

  /// Descrição da carta 'recover' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Recupera 15 de vida. Uso único.'**
  String get chipRecoverUpDesc;

  /// Descrição da carta 'atk_boost' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'O próximo ataque causa +20 de dano.'**
  String get chipAtkBoostUpDesc;

  /// Descrição da carta 'power_generator' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'A carga carrega 30% mais rápido até o fim da luta. Uso único.'**
  String get chipPowerGeneratorUpDesc;

  /// Descrição da carta 'bubble_push' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Molha e empurra o alvo 2 painéis.'**
  String get chipBubblePushUpDesc;

  /// Descrição da carta 'barrier' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Anula o próximo dano. Dura até 8 s.'**
  String get chipBarrierUpDesc;

  /// Descrição da carta 'mirror' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Escudo no seu painel por 8 s: devolve tiros inimigos com o dobro do dano.'**
  String get chipMirrorUpDesc;

  /// Descrição da carta 'area_steal' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Rouba uma coluna inimiga, causa 10 de dano e empurra quem lá estiver.'**
  String get chipAreaStealUpDesc;

  /// Descrição da carta 'rock' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Barricada de 60 HP à sua frente. Bloqueia tiros inimigos.'**
  String get chipBarricadeUpDesc;

  /// Descrição da carta 'mine' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Mina escondida no lado inimigo: 60 de dano.'**
  String get chipMineUpDesc;

  /// Descrição da carta 'turret' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Drone de 30 HP que atira 5 de dano por segundo por 15 s.'**
  String get chipTurretUpDesc;

  /// Descrição da carta 'laser_sight' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Marca o primeiro alvo da linha por 8 s.'**
  String get chipLaserSightUpDesc;

  /// Descrição da carta 'tractor_beam' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Puxa 2 painéis todos os inimigos da linha.'**
  String get chipTractorBeamUpDesc;

  /// Descrição da carta 'tesla_coil' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Bobina de 30 HP na frente: causa 5 de dano de energia por 12 s.'**
  String get chipTeslaCoilUpDesc;

  /// Descrição da carta 'tranq_dart' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Dispare um projetil que atordoa o alvo por 4 s.'**
  String get chipTranqDartUpDesc;

  /// Descrição da carta 'fire_turret' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Torre de 30 HP que causa 5 de dano a cada 2 s por 15 s; alvos são incendiados.'**
  String get chipFireTurretUpDesc;

  /// Descrição da carta 'minefield' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'3 minas escondidas no lado inimigo: 25 de dano cada.'**
  String get chipMinefieldUpDesc;

  /// Descrição da carta 'stimulant' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'+4 de Energia neste turno. Uso único.'**
  String get chipStimulantUpDesc;

  /// Descrição da carta 'special_ammo' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Suas cartas de Projétil causam +5 de dano até o fim da luta. Uso único.'**
  String get chipSpecialAmmoUpDesc;

  /// Descrição da carta 'combat_scan' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Marca todos os inimigos por 5 s: cada acerto causa +5.'**
  String get chipCombatScanUpDesc;

  /// Descrição da carta 'medic_drone' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Drone de 20 HP que cura 2 de vida por segundo por 12 s.'**
  String get chipMedicDroneUpDesc;

  /// Descrição da carta 'dome_generator' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Anula os 4 próximos danos. Dura até 10 s.'**
  String get chipDomeGeneratorUpDesc;

  /// Descrição da carta 'repair_kit' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Recupera 10 de vida e remove os status negativos. Uso único.'**
  String get chipRepairKitUpDesc;

  /// Descrição da carta 'nanobots' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Regenera 1 de vida por segundo por 20 s. Uso único.'**
  String get chipNanobotsUpDesc;

  /// Descrição da carta 'stacking_round' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Dispara um projetil. +8 de dano em todas as copias desta carta.'**
  String get chipStackingRoundUpDesc;

  /// Descrição da carta 'ammo_kit' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Põe 3 Tiros Rápidos na mão, nesta luta. Uso único.'**
  String get chipAmmoKitUpDesc;

  /// Descrição da carta 'emergency_syringe' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Cura 35 de vida se você estiver abaixo de 30% da vida; senão, cura 8. Uso único.'**
  String get chipEmergencySyringeUpDesc;

  /// Descrição da carta 'charge_pad' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Seu painel enche a carga 50% mais rápido enquanto você estiver nele, por 15 s.'**
  String get chipChargePadUpDesc;

  /// Descrição da carta 'pattern_reading' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Por 8 s, você leva metade do dano.'**
  String get chipPatternReadingUpDesc;

  /// Descrição da carta 'hologram' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Isca de 40 HP no seu painel por 8 s: Atrai inimigos.'**
  String get chipHologramUpDesc;

  /// Descrição da carta 'assisted_aim' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Os 2 próximos tiros acertam o alvo com menos vida, em qualquer linha.'**
  String get chipAssistedAimUpDesc;

  /// Descrição da carta 'adrenaline' melhorada (+).
  ///
  /// In pt, this message translates to:
  /// **'Os 3 próximos ataques causam +8 de dano. Uso único.'**
  String get chipAdrenalineUpDesc;

  /// Opção genérica de evento: ir embora sem fazer nada.
  ///
  /// In pt, this message translates to:
  /// **'Sair'**
  String get eventLeave;

  /// Título da escolha de relíquia de um evento.
  ///
  /// In pt, this message translates to:
  /// **'Escolha uma relíquia'**
  String get eventChooseRelic;

  /// Título da escolha de carta de um evento.
  ///
  /// In pt, this message translates to:
  /// **'Escolha uma carta'**
  String get eventChooseCard;

  /// Título: escolher a segunda carta a melhorar.
  ///
  /// In pt, this message translates to:
  /// **'Escolha a segunda carta'**
  String get eventChooseSecondCard;

  /// Título: escolher uma carta do deck a melhorar.
  ///
  /// In pt, this message translates to:
  /// **'Escolha a carta a melhorar'**
  String get eventChooseUpgrade;

  /// Aviso após uma opção: o que a policial ganhou (relíquia).
  ///
  /// In pt, this message translates to:
  /// **'Você encontrou: {name}'**
  String eventNoticeFound(String name);

  /// Aviso após uma opção: o que a policial levou (carta/relíquia).
  ///
  /// In pt, this message translates to:
  /// **'Você leva: {name}'**
  String eventNoticeTake(String name);

  /// Aviso após uma opção: relíquia recebida.
  ///
  /// In pt, this message translates to:
  /// **'Você recebe: {name}'**
  String eventNoticeReceive(String name);

  /// Aviso: relíquia(s) dadas por um altar.
  ///
  /// In pt, this message translates to:
  /// **'O altar lhe concede: {name}'**
  String eventNoticeAltarGrants(String name);

  /// Aviso: uma carta do deck virou outra.
  ///
  /// In pt, this message translates to:
  /// **'{from} virou {to}'**
  String eventNoticeBecame(String from, String to);

  /// Junta dois nomes (cartas/relíquias) numa lista.
  ///
  /// In pt, this message translates to:
  /// **'{first} e {second}'**
  String eventAnd(String first, String second);

  /// Custo de opção: perde HP.
  ///
  /// In pt, this message translates to:
  /// **'-{hp} HP'**
  String eventLoseHp(int hp);

  /// Custo de opção: perde HP máximo.
  ///
  /// In pt, this message translates to:
  /// **'-{hp} de HP máximo'**
  String eventLoseMaxHp(int hp);

  /// Recompensa de opção: ganha HP máximo.
  ///
  /// In pt, this message translates to:
  /// **'+{hp} de HP máximo'**
  String eventGainMaxHp(int hp);

  /// Recompensa de opção: cura HP.
  ///
  /// In pt, this message translates to:
  /// **'Recupera {hp} HP'**
  String eventHealHp(int hp);

  /// Recompensa de opção: ganha Créditos (dinheiro).
  ///
  /// In pt, this message translates to:
  /// **'+{amount} Créditos'**
  String eventGainCredits(int amount);

  /// Preço de uma opção em Créditos.
  ///
  /// In pt, this message translates to:
  /// **'{amount} Créditos'**
  String eventCredits(int amount);

  /// Recompensa: uma relíquia, ou Créditos se já a tiver.
  ///
  /// In pt, this message translates to:
  /// **'{relic} (ou +{credits} Créditos)'**
  String eventRelicOrCredits(String relic, int credits);

  /// Custo de opção: uma carta ruim entra no deck.
  ///
  /// In pt, this message translates to:
  /// **'Recebe a carta {card}'**
  String eventGetCard(String card);

  /// Custo de opção: uma carta ruim entra no deck.
  ///
  /// In pt, this message translates to:
  /// **'Recebe 1 {card}'**
  String eventGetOneCard(String card);

  /// Custo de opção: tira 1 carta do deck.
  ///
  /// In pt, this message translates to:
  /// **'Remove 1 carta'**
  String get eventRemoveCard;

  /// Efeito de opção: tira até 2 cartas do deck.
  ///
  /// In pt, this message translates to:
  /// **'Remove até 2 cartas'**
  String get eventRemoveUpTo2;

  /// Recompensa de opção: melhora 1 carta do deck.
  ///
  /// In pt, this message translates to:
  /// **'Melhora 1 carta'**
  String get eventUpgradeCard;

  /// Recompensa: escolher 1 entre 2 relíquias.
  ///
  /// In pt, this message translates to:
  /// **'1 relíquia entre 2'**
  String get eventRelicOf2;

  /// Recompensa de opção.
  ///
  /// In pt, this message translates to:
  /// **'1 relíquia Rara'**
  String get eventRareRelic;

  /// Recompensa: escolher 1 entre 3 cartas Raras.
  ///
  /// In pt, this message translates to:
  /// **'1 carta Rara entre 3'**
  String get eventRareCardOf3;

  /// Recompensa de opção (sabotagem).
  ///
  /// In pt, this message translates to:
  /// **'Na próxima luta, os inimigos começam atordoados por 2 s'**
  String get eventStunNextFight;

  /// Opção de evento: hackear um terminal/cápsula.
  ///
  /// In pt, this message translates to:
  /// **'Hackear'**
  String get eventOptHack;

  /// Título do evento (1º ato, base da organização criminosa).
  ///
  /// In pt, this message translates to:
  /// **'Arsenal Desprotegido'**
  String get eventArmoryTitle;

  /// Texto do evento Arsenal Desprotegido.
  ///
  /// In pt, this message translates to:
  /// **'Um depósito de armas da organização, com o guarda cochilando.'**
  String get eventArmoryBody;

  /// Opção do evento Arsenal Desprotegido.
  ///
  /// In pt, this message translates to:
  /// **'Saquear o arsenal'**
  String get eventArmoryOptLoot;

  /// Custo da opção Saquear o arsenal.
  ///
  /// In pt, this message translates to:
  /// **'-10 HP (o alarme dispara)'**
  String get eventArmoryOptLootCost;

  /// Recompensa da opção Saquear o arsenal.
  ///
  /// In pt, this message translates to:
  /// **'1 carta de ataque entre 3'**
  String get eventArmoryOptLootReward;

  /// Título da escolha de carta de ataque após saquear o arsenal.
  ///
  /// In pt, this message translates to:
  /// **'Escolha uma arma'**
  String get eventArmoryChooseWeapon;

  /// Opção do evento Arsenal Desprotegido.
  ///
  /// In pt, this message translates to:
  /// **'Desmontar uma arma'**
  String get eventArmoryOptDismantle;

  /// Opção do evento Arsenal Desprotegido: ir embora.
  ///
  /// In pt, this message translates to:
  /// **'Sair de fininho'**
  String get eventArmoryOptSneak;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Cela do Informante'**
  String get eventInformantTitle;

  /// Texto do evento Cela do Informante.
  ///
  /// In pt, this message translates to:
  /// **'Um prisioneiro acena da cela: diz que conhece os segredos da base.'**
  String get eventInformantBody;

  /// Opção do evento Cela do Informante.
  ///
  /// In pt, this message translates to:
  /// **'Libertar o informante'**
  String get eventInformantOptFree;

  /// Custo da opção Libertar o informante.
  ///
  /// In pt, this message translates to:
  /// **'Luta contra os guardas, sem carta de recompensa'**
  String get eventInformantOptFreeCost;

  /// Opção do evento Cela do Informante.
  ///
  /// In pt, this message translates to:
  /// **'Interrogar'**
  String get eventInformantOptInterrogate;

  /// Opção do evento Cela do Informante: ir embora.
  ///
  /// In pt, this message translates to:
  /// **'Ignorar'**
  String get eventInformantOptIgnore;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Terminal de Segurança'**
  String get eventTerminalTitle;

  /// Texto do evento Terminal de Segurança.
  ///
  /// In pt, this message translates to:
  /// **'Um terminal da segurança, logado e sem ninguém por perto.'**
  String get eventTerminalBody;

  /// Custo da opção Hackear (Terminal de Segurança).
  ///
  /// In pt, this message translates to:
  /// **'50%: o alarme chama uma elite'**
  String get eventTerminalOptHackCost;

  /// Recompensa da opção Hackear (Terminal de Segurança).
  ///
  /// In pt, this message translates to:
  /// **'50%: +75 Créditos'**
  String get eventTerminalOptHackReward;

  /// Aviso: o hack deu certo.
  ///
  /// In pt, this message translates to:
  /// **'Acesso liberado: +75 Créditos'**
  String get eventTerminalHacked;

  /// Opção do evento Terminal de Segurança.
  ///
  /// In pt, this message translates to:
  /// **'Copiar os arquivos'**
  String get eventTerminalOptCopy;

  /// Custo da opção Copiar os arquivos.
  ///
  /// In pt, this message translates to:
  /// **'-1 de Energia base'**
  String get eventTerminalOptCopyCost;

  /// Recompensa da opção Copiar os arquivos.
  ///
  /// In pt, this message translates to:
  /// **'1 relíquia de combate'**
  String get eventTerminalOptCopyReward;

  /// Opção do evento Terminal de Segurança: ir embora.
  ///
  /// In pt, this message translates to:
  /// **'Desligar o terminal'**
  String get eventTerminalOptShutDown;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Cofre da Organização'**
  String get eventVaultTitle;

  /// Texto do evento Cofre da Organização.
  ///
  /// In pt, this message translates to:
  /// **'O cofre onde a gangue guarda o dinheiro sujo.'**
  String get eventVaultBody;

  /// Opção do evento Cofre da Organização.
  ///
  /// In pt, this message translates to:
  /// **'Arrombar na força'**
  String get eventVaultOptForce;

  /// Opção do evento Cofre da Organização.
  ///
  /// In pt, this message translates to:
  /// **'Usar um explosivo'**
  String get eventVaultOptBlow;

  /// Custo da opção Usar um explosivo (cartas Míssil/Mina).
  ///
  /// In pt, this message translates to:
  /// **'Gasta 1 Míssil ou Mina do deck'**
  String get eventVaultOptBlowCost;

  /// Opção do evento Cofre da Organização: ir embora.
  ///
  /// In pt, this message translates to:
  /// **'Deixar o cofre'**
  String get eventVaultOptLeave;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Campo de Tiro'**
  String get eventRangeTitle;

  /// Texto do evento Campo de Tiro.
  ///
  /// In pt, this message translates to:
  /// **'O campo de tiro onde os capangas treinam. Está vazio agora.'**
  String get eventRangeBody;

  /// Opção do evento Campo de Tiro.
  ///
  /// In pt, this message translates to:
  /// **'Treinar a pontaria'**
  String get eventRangeOptPractice;

  /// Recompensa da opção Treinar a pontaria.
  ///
  /// In pt, this message translates to:
  /// **'Melhora 1 carta de ataque'**
  String get eventRangeOptPracticeReward;

  /// Opção do evento Campo de Tiro.
  ///
  /// In pt, this message translates to:
  /// **'Treino intenso'**
  String get eventRangeOptHard;

  /// Recompensa da opção Treino intenso.
  ///
  /// In pt, this message translates to:
  /// **'Melhora 2 cartas de ataque'**
  String get eventRangeOptHardReward;

  /// Opção do evento Campo de Tiro: ir embora.
  ///
  /// In pt, this message translates to:
  /// **'Só observar'**
  String get eventRangeOptWatch;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Agente Infiltrado'**
  String get eventAgentTitle;

  /// Texto do evento Agente Infiltrado.
  ///
  /// In pt, this message translates to:
  /// **'Um colega da polícia, disfarçada de capanga, puxa você num canto.'**
  String get eventAgentBody;

  /// Opção do evento Agente Infiltrado.
  ///
  /// In pt, this message translates to:
  /// **'Pegar o equipamento dele'**
  String get eventAgentOptGear;

  /// Opção do evento Agente Infiltrado.
  ///
  /// In pt, this message translates to:
  /// **'Pedir cobertura'**
  String get eventAgentOptCover;

  /// Recompensa da opção Pedir cobertura.
  ///
  /// In pt, this message translates to:
  /// **'Recupera 30% do HP e melhora 1 carta'**
  String get eventAgentOptCoverReward;

  /// Opção do evento Agente Infiltrado.
  ///
  /// In pt, this message translates to:
  /// **'Mandar ele sair dali'**
  String get eventAgentOptSendAway;

  /// Recompensa da opção Mandar ele sair dali.
  ///
  /// In pt, this message translates to:
  /// **'1 carta Rara aleatória'**
  String get eventAgentOptSendAwayReward;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Enfermaria Clandestina'**
  String get eventClinicTitle;

  /// Texto do evento Enfermaria Clandestina.
  ///
  /// In pt, this message translates to:
  /// **'A enfermaria da organização, com uma câmara médica ainda ligada.'**
  String get eventClinicBody;

  /// Opção do evento Enfermaria Clandestina.
  ///
  /// In pt, this message translates to:
  /// **'Usar a câmara médica'**
  String get eventClinicOptChamber;

  /// Custo da opção Usar a câmara médica; card é o nome da carta Bug.
  ///
  /// In pt, this message translates to:
  /// **'Recebe a carta {card} (efeito colateral)'**
  String eventClinicOptChamberCost(String card);

  /// Opção do evento Enfermaria Clandestina.
  ///
  /// In pt, this message translates to:
  /// **'Roubar suprimentos'**
  String get eventClinicOptSupplies;

  /// Recompensa: 2 cartas; card é o nome da carta (Primeiros Socorros).
  ///
  /// In pt, this message translates to:
  /// **'2 {card}'**
  String eventClinicOptSuppliesReward(String card);

  /// Opção do evento Enfermaria Clandestina.
  ///
  /// In pt, this message translates to:
  /// **'Instalar um implante'**
  String get eventClinicOptImplant;

  /// Recompensa da opção Instalar um implante.
  ///
  /// In pt, this message translates to:
  /// **'+1 de Energia base'**
  String get eventClinicOptImplantReward;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Hangar de Contrabando'**
  String get eventHangarTitle;

  /// Texto do evento Hangar de Contrabando.
  ///
  /// In pt, this message translates to:
  /// **'Caixas de contrabando empilhadas ao lado de uma nave de carga.'**
  String get eventHangarBody;

  /// Opção do evento Hangar de Contrabando.
  ///
  /// In pt, this message translates to:
  /// **'Abrir uma caixa misteriosa'**
  String get eventHangarOptBox;

  /// Recompensa da caixa misteriosa; card é o nome da carta Bug.
  ///
  /// In pt, this message translates to:
  /// **'50%: 1 relíquia; 50%: a carta {card}'**
  String eventHangarOptBoxReward(String card);

  /// Aviso: a caixa misteriosa deu a carta Bug.
  ///
  /// In pt, this message translates to:
  /// **'A caixa só tinha sucata: você recebe {card}'**
  String eventHangarBoxJunk(String card);

  /// Aviso: a relíquia que veio na caixa misteriosa.
  ///
  /// In pt, this message translates to:
  /// **'Dentro da caixa: {name}'**
  String eventHangarBoxRelic(String name);

  /// Opção do evento Hangar de Contrabando.
  ///
  /// In pt, this message translates to:
  /// **'Trocar mercadoria'**
  String get eventHangarOptTrade;

  /// Custo da opção Trocar mercadoria.
  ///
  /// In pt, this message translates to:
  /// **'1 carta Comum ou Incomum'**
  String get eventHangarOptTradeCost;

  /// Recompensa da opção Trocar mercadoria.
  ///
  /// In pt, this message translates to:
  /// **'1 carta aleatória de raridade maior'**
  String get eventHangarOptTradeReward;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Triturador de Evidências'**
  String get eventShredderTitle;

  /// Texto do evento Triturador de Evidências.
  ///
  /// In pt, this message translates to:
  /// **'A gangue tritura aqui tudo o que poderia incriminá-la.'**
  String get eventShredderBody;

  /// Opção do evento Triturador de Evidências.
  ///
  /// In pt, this message translates to:
  /// **'Destruir arquivos'**
  String get eventShredderOptShred;

  /// Custo da opção Destruir arquivos.
  ///
  /// In pt, this message translates to:
  /// **'-{hp} HP por carta'**
  String eventShredderOptShredCost(int hp);

  /// Título da escolha de uma segunda carta a destruir.
  ///
  /// In pt, this message translates to:
  /// **'Destruir mais 1 carta? (-{hp} HP)'**
  String eventShredderMore(int hp);

  /// Opção do evento Triturador de Evidências.
  ///
  /// In pt, this message translates to:
  /// **'Recuperar um documento'**
  String get eventShredderOptRecover;

  /// Recompensa da opção Recuperar um documento.
  ///
  /// In pt, this message translates to:
  /// **'1 carta aleatória de custo 2'**
  String get eventShredderOptRecoverReward;

  /// Aviso: a carta recuperada.
  ///
  /// In pt, this message translates to:
  /// **'Você recuperou: {name}'**
  String eventShredderRecovered(String name);

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Refeitório dos Capangas'**
  String get eventMessHallTitle;

  /// Texto do evento Refeitório dos Capangas.
  ///
  /// In pt, this message translates to:
  /// **'Os capangas comem distraídos, de costas para a porta.'**
  String get eventMessHallBody;

  /// Opção do evento Refeitório dos Capangas.
  ///
  /// In pt, this message translates to:
  /// **'Sabotar a comida'**
  String get eventMessHallOptSabotage;

  /// Opção do evento Refeitório dos Capangas.
  ///
  /// In pt, this message translates to:
  /// **'Atacar de surpresa'**
  String get eventMessHallOptAmbush;

  /// Custo da opção Atacar de surpresa.
  ///
  /// In pt, this message translates to:
  /// **'Luta contra uma elite, sem carta de recompensa'**
  String get eventMessHallOptAmbushCost;

  /// Recompensa da opção Atacar de surpresa.
  ///
  /// In pt, this message translates to:
  /// **'1 relíquia entre 2 + 50 Créditos'**
  String get eventMessHallOptAmbushReward;

  /// Título do evento (2º ato, ruínas de uma civilização antiga).
  ///
  /// In pt, this message translates to:
  /// **'Mural dos Ancestrais'**
  String get eventMuralTitle;

  /// Texto do evento Mural dos Ancestrais.
  ///
  /// In pt, this message translates to:
  /// **'Uma parede inteira gravada com a história da civilização antiga.'**
  String get eventMuralBody;

  /// Opção do evento Mural dos Ancestrais.
  ///
  /// In pt, this message translates to:
  /// **'Decifrar'**
  String get eventMuralOptDecipher;

  /// Recompensa da opção Decifrar.
  ///
  /// In pt, this message translates to:
  /// **'1 carta de Energia entre 3'**
  String get eventMuralOptDecipherReward;

  /// Título da escolha de carta após decifrar o mural.
  ///
  /// In pt, this message translates to:
  /// **'Escolha uma carta de Energia'**
  String get eventMuralChooseEnergy;

  /// Opção do evento Mural dos Ancestrais.
  ///
  /// In pt, this message translates to:
  /// **'Copiar os símbolos'**
  String get eventMuralOptCopy;

  /// Aviso: já tinha o Decodificador, ganha Créditos.
  ///
  /// In pt, this message translates to:
  /// **'Você já entende os símbolos: +{credits} Créditos'**
  String eventMuralKnown(int credits);

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Altar da Oferenda'**
  String get eventAltarTitle;

  /// Texto do evento Altar da Oferenda.
  ///
  /// In pt, this message translates to:
  /// **'Um pedestal com a marca de uma mão. A inscrição pede um tributo.'**
  String get eventAltarBody;

  /// Opção do evento Altar da Oferenda.
  ///
  /// In pt, this message translates to:
  /// **'Oferecer sangue'**
  String get eventAltarOptBlood;

  /// Opção do evento Altar da Oferenda.
  ///
  /// In pt, this message translates to:
  /// **'Oferecer uma carta'**
  String get eventAltarOptCard;

  /// Recompensa da opção Oferecer uma carta.
  ///
  /// In pt, this message translates to:
  /// **'Melhora outra carta'**
  String get eventAltarOptCardReward;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Fonte Luminosa'**
  String get eventFountainTitle;

  /// Texto do evento Fonte Luminosa.
  ///
  /// In pt, this message translates to:
  /// **'Um líquido brilhante que os nativos bebem em seus rituais.'**
  String get eventFountainBody;

  /// Opção do evento Fonte Luminosa.
  ///
  /// In pt, this message translates to:
  /// **'Beber'**
  String get eventFountainOptDrink;

  /// Custo da opção Beber; card é o nome da carta Bug.
  ///
  /// In pt, this message translates to:
  /// **'Recebe a carta {card} (alucinação)'**
  String eventFountainOptDrinkCost(String card);

  /// Recompensa da opção Beber.
  ///
  /// In pt, this message translates to:
  /// **'Recupera todo o HP'**
  String get eventFountainOptDrinkReward;

  /// Opção do evento Fonte Luminosa.
  ///
  /// In pt, this message translates to:
  /// **'Encher um frasco'**
  String get eventFountainOptFlask;

  /// Recompensa da opção Encher um frasco.
  ///
  /// In pt, this message translates to:
  /// **'1 carta Consumível Rara'**
  String get eventFountainOptFlaskReward;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Ninho do Escaravelho'**
  String get eventNestTitle;

  /// Texto do evento Ninho do Escaravelho.
  ///
  /// In pt, this message translates to:
  /// **'Mecanismos antigos zumbem numa câmara cheia de casulos de metal.'**
  String get eventNestBody;

  /// Opção do evento Ninho do Escaravelho.
  ///
  /// In pt, this message translates to:
  /// **'Desativar o ninho'**
  String get eventNestOptDisarm;

  /// Custo da opção Desativar o ninho.
  ///
  /// In pt, this message translates to:
  /// **'Luta contra 3 Escaravelhos, sem carta de recompensa'**
  String get eventNestOptDisarmCost;

  /// Aviso após vencer a luta do ninho.
  ///
  /// In pt, this message translates to:
  /// **'Peças valiosas no ninho: +{credits} Créditos'**
  String eventNestWon(int credits);

  /// Opção do evento Ninho do Escaravelho.
  ///
  /// In pt, this message translates to:
  /// **'Arrancar uma peça'**
  String get eventNestOptGrab;

  /// Aviso: já tinha a Bobina Supercondutora, ganha Créditos.
  ///
  /// In pt, this message translates to:
  /// **'Uma bobina repetida: +{credits} Créditos'**
  String eventNestSpareCoil(int credits);

  /// Aviso: a relíquia arrancada do ninho.
  ///
  /// In pt, this message translates to:
  /// **'Você arrancou: {name}'**
  String eventNestRipped(String name);

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Prisioneiro da Tribo'**
  String get eventPrisonerTitle;

  /// Texto do evento Prisioneiro da Tribo (nativo = alienígena da tribo).
  ///
  /// In pt, this message translates to:
  /// **'Um nativo de outra tribo, preso numa jaula de energia, pede ajuda.'**
  String get eventPrisonerBody;

  /// Opção do evento Prisioneiro da Tribo.
  ///
  /// In pt, this message translates to:
  /// **'Libertar'**
  String get eventPrisonerOptFree;

  /// Custo da opção Libertar.
  ///
  /// In pt, this message translates to:
  /// **'-{hp} HP (a jaula dá choque)'**
  String eventPrisonerOptFreeCost(int hp);

  /// Opção do evento Prisioneiro da Tribo.
  ///
  /// In pt, this message translates to:
  /// **'Trocar informação'**
  String get eventPrisonerOptTrade;

  /// Opção do evento Prisioneiro da Tribo: ir embora.
  ///
  /// In pt, this message translates to:
  /// **'Deixar'**
  String get eventPrisonerOptLeave;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Câmara de Estase'**
  String get eventStasisTitle;

  /// Texto do evento Câmara de Estase.
  ///
  /// In pt, this message translates to:
  /// **'Uma cápsula antiga, ainda ligada, guarda um equipamento intacto.'**
  String get eventStasisBody;

  /// Opção do evento Câmara de Estase.
  ///
  /// In pt, this message translates to:
  /// **'Abrir na força'**
  String get eventStasisOptForce;

  /// Custo da opção Abrir na força.
  ///
  /// In pt, this message translates to:
  /// **'Luta contra 2 Sentinelas, sem carta de recompensa'**
  String get eventStasisOptForceCost;

  /// Custo da opção Hackear (Câmara de Estase).
  ///
  /// In pt, this message translates to:
  /// **'50%: -{hp} HP'**
  String eventStasisOptHackCost(int hp);

  /// Recompensa da opção Hackear (Câmara de Estase).
  ///
  /// In pt, this message translates to:
  /// **'50%: 1 relíquia'**
  String get eventStasisOptHackReward;

  /// Aviso: o hack falhou.
  ///
  /// In pt, this message translates to:
  /// **'A cápsula dá um choque: -{hp} HP'**
  String eventStasisShock(int hp);

  /// Aviso: o hack deu certo; name é a relíquia.
  ///
  /// In pt, this message translates to:
  /// **'A cápsula se abre: {name}'**
  String eventStasisOpen(String name);

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Festa da Colheita'**
  String get eventFeastTitle;

  /// Texto do evento Festa da Colheita.
  ///
  /// In pt, this message translates to:
  /// **'A tribo dança em volta de uma fogueira, distraída com o ritual.'**
  String get eventFeastBody;

  /// Opção do evento Festa da Colheita.
  ///
  /// In pt, this message translates to:
  /// **'Saquear'**
  String get eventFeastOptLoot;

  /// Recompensa da opção Saquear.
  ///
  /// In pt, this message translates to:
  /// **'+{credits} Créditos e 1 carta Comum entre 3'**
  String eventFeastOptLootReward(int credits);

  /// Opção do evento Festa da Colheita.
  ///
  /// In pt, this message translates to:
  /// **'Juntar-se à dança'**
  String get eventFeastOptDance;

  /// Recompensa da opção Juntar-se à dança.
  ///
  /// In pt, this message translates to:
  /// **'Recupera 30% do HP; +{energy} de Energia na próxima luta'**
  String eventFeastOptDanceReward(int energy);

  /// Opção do evento Festa da Colheita.
  ///
  /// In pt, this message translates to:
  /// **'Sabotar'**
  String get eventFeastOptSabotage;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Forja Ancestral'**
  String get eventForgeTitle;

  /// Texto do evento Forja Ancestral.
  ///
  /// In pt, this message translates to:
  /// **'Uma bigorna de plasma que ainda funciona depois de milênios.'**
  String get eventForgeBody;

  /// Opção do evento Forja Ancestral.
  ///
  /// In pt, this message translates to:
  /// **'Forjar'**
  String get eventForgeOptForge;

  /// Recompensa da opção Forjar.
  ///
  /// In pt, this message translates to:
  /// **'Melhora 2 cartas'**
  String get eventForgeOptForgeReward;

  /// Opção do evento Forja Ancestral.
  ///
  /// In pt, this message translates to:
  /// **'Fundir'**
  String get eventForgeOptSmelt;

  /// Custo da opção Fundir (família Projétil).
  ///
  /// In pt, this message translates to:
  /// **'Remove até 2 cartas de Projétil'**
  String get eventForgeOptSmeltCost;

  /// Recompensa da opção Fundir (família Corpo-a-corpo).
  ///
  /// In pt, this message translates to:
  /// **'1 carta Corpo-a-corpo Incomum'**
  String get eventForgeOptSmeltReward;

  /// Título: escolher a segunda carta de Projétil a fundir.
  ///
  /// In pt, this message translates to:
  /// **'Escolha o segundo Projétil'**
  String get eventForgeChooseSecond;

  /// Título da escolha de carta após fundir.
  ///
  /// In pt, this message translates to:
  /// **'Escolha uma arma forjada'**
  String get eventForgeChooseWeapon;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Oráculo do Totem'**
  String get eventOracleTitle;

  /// Texto do evento Oráculo do Totem.
  ///
  /// In pt, this message translates to:
  /// **'Um totem fala com voz metálica. Os nativos acham que é um deus.'**
  String get eventOracleBody;

  /// Opção do evento Oráculo do Totem.
  ///
  /// In pt, this message translates to:
  /// **'Perguntar sobre o futuro'**
  String get eventOracleOptAsk;

  /// Recompensa da opção Perguntar sobre o futuro.
  ///
  /// In pt, this message translates to:
  /// **'1 carta entre 3'**
  String get eventOracleOptAskReward;

  /// Opção do evento Oráculo do Totem.
  ///
  /// In pt, this message translates to:
  /// **'Destruir o totem'**
  String get eventOracleOptDestroy;

  /// Custo da opção Destruir o totem.
  ///
  /// In pt, this message translates to:
  /// **'Luta contra os guardiões, sem carta de recompensa'**
  String get eventOracleOptDestroyCost;

  /// Opção do evento Oráculo do Totem.
  ///
  /// In pt, this message translates to:
  /// **'Ajoelhar'**
  String get eventOracleOptKneel;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Ponte Quebrada'**
  String get eventBridgeTitle;

  /// Texto do evento Ponte Quebrada.
  ///
  /// In pt, this message translates to:
  /// **'Uma passarela sobre o abismo, com painéis soltos e instáveis.'**
  String get eventBridgeBody;

  /// Opção do evento Ponte Quebrada.
  ///
  /// In pt, this message translates to:
  /// **'Pular'**
  String get eventBridgeOptJump;

  /// Custo da opção Pular.
  ///
  /// In pt, this message translates to:
  /// **'30%: cai e perde {hp} HP'**
  String eventBridgeOptJumpCost(int hp);

  /// Recompensa da opção Pular.
  ///
  /// In pt, this message translates to:
  /// **'70%: +{credits} Créditos e 1 carta'**
  String eventBridgeOptJumpReward(int credits);

  /// Aviso: o pulo falhou.
  ///
  /// In pt, this message translates to:
  /// **'Você escorrega e cai: -{hp} HP'**
  String eventBridgeFell(int hp);

  /// Aviso: o pulo deu certo; card é a carta ganha.
  ///
  /// In pt, this message translates to:
  /// **'Do outro lado: +{credits} Créditos e {card}'**
  String eventBridgeCrossed(int credits, String card);

  /// Opção do evento Ponte Quebrada.
  ///
  /// In pt, this message translates to:
  /// **'Construir com cartas'**
  String get eventBridgeOptBuild;

  /// Título da escolha de uma segunda carta a gastar na ponte.
  ///
  /// In pt, this message translates to:
  /// **'Usar mais 1 carta?'**
  String get eventBridgeMore;

  /// Título do evento (3º ato, o abismo).
  ///
  /// In pt, this message translates to:
  /// **'Arquivo dos Últimos Dias'**
  String get eventArchiveTitle;

  /// Texto do evento Arquivo dos Últimos Dias.
  ///
  /// In pt, this message translates to:
  /// **'Telas holográficas tocam a última transmissão da civilização: gritos, e uma forma que nenhuma câmera consegue focar.'**
  String get eventArchiveBody;

  /// Opção do evento Arquivo dos Últimos Dias.
  ///
  /// In pt, this message translates to:
  /// **'Assistir até o fim'**
  String get eventArchiveOptWatch;

  /// Opção do evento Arquivo dos Últimos Dias.
  ///
  /// In pt, this message translates to:
  /// **'Copiar os dados'**
  String get eventArchiveOptCopy;

  /// Opção do evento Arquivo dos Últimos Dias: ir embora.
  ///
  /// In pt, this message translates to:
  /// **'Desligar'**
  String get eventArchiveOptOff;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Os Que Fugiram'**
  String get eventFledTitle;

  /// Texto do evento Os Que Fugiram.
  ///
  /// In pt, this message translates to:
  /// **'Centenas de nativos petrificados no meio da corrida, todos olhando para o mesmo ponto atrás de você.'**
  String get eventFledBody;

  /// Opção do evento Os Que Fugiram.
  ///
  /// In pt, this message translates to:
  /// **'Revistar os corpos'**
  String get eventFledOptSearch;

  /// Custo da opção Revistar os corpos (Ecos são inimigos).
  ///
  /// In pt, this message translates to:
  /// **'50%: luta contra os Ecos, sem carta de recompensa'**
  String get eventFledOptSearchCost;

  /// Recompensa da opção Revistar os corpos.
  ///
  /// In pt, this message translates to:
  /// **'1 relíquia'**
  String get eventFledOptSearchReward;

  /// Aviso: a relíquia achada nos corpos.
  ///
  /// In pt, this message translates to:
  /// **'Nos corpos: {name}'**
  String eventFledOnBodies(String name);

  /// Opção do evento Os Que Fugiram.
  ///
  /// In pt, this message translates to:
  /// **'Seguir o olhar deles'**
  String get eventFledOptFollow;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Câmara do Sono Eterno'**
  String get eventSleeperTitle;

  /// Texto do evento Câmara do Sono Eterno.
  ///
  /// In pt, this message translates to:
  /// **'Algo dorme, preso por correntes do tamanho de prédios. As correntes estão rachadas.'**
  String get eventSleeperBody;

  /// Opção do evento Câmara do Sono Eterno.
  ///
  /// In pt, this message translates to:
  /// **'Reforçar as correntes'**
  String get eventSleeperOptChains;

  /// Custo da opção Reforçar as correntes.
  ///
  /// In pt, this message translates to:
  /// **'Remove 2 cartas'**
  String get eventSleeperOptChainsCost;

  /// Recompensa da opção Reforçar as correntes.
  ///
  /// In pt, this message translates to:
  /// **'O boss do ato começa com -{percent}% de HP'**
  String eventSleeperOptChainsReward(int percent);

  /// Título: escolher a segunda carta a remover.
  ///
  /// In pt, this message translates to:
  /// **'Escolha a segunda carta a remover'**
  String get eventSleeperChooseSecond;

  /// Opção do evento Câmara do Sono Eterno.
  ///
  /// In pt, this message translates to:
  /// **'Roubar um elo'**
  String get eventSleeperOptLink;

  /// Aviso: já tinha o Elo do Abismo, ganha Créditos.
  ///
  /// In pt, this message translates to:
  /// **'Um elo repetido: +{credits} Créditos'**
  String eventSleeperSpareLink(int credits);

  /// Opção do evento Câmara do Sono Eterno: ir embora.
  ///
  /// In pt, this message translates to:
  /// **'Sair na ponta dos pés'**
  String get eventSleeperOptTiptoe;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Sussurro na Escuridão'**
  String get eventWhisperTitle;

  /// Texto do evento Sussurro na Escuridão.
  ///
  /// In pt, this message translates to:
  /// **'Uma voz sem boca promete poder. Ela sabe seu nome e o número do seu distintivo.'**
  String get eventWhisperBody;

  /// Opção do evento Sussurro na Escuridão.
  ///
  /// In pt, this message translates to:
  /// **'Aceitar o pacto'**
  String get eventWhisperOptPact;

  /// Custo da opção Aceitar o pacto (Sussurro é uma carta ruim).
  ///
  /// In pt, this message translates to:
  /// **'Recebe 2 Sussurros'**
  String get eventWhisperOptPactCost;

  /// Recompensa da opção Aceitar o pacto.
  ///
  /// In pt, this message translates to:
  /// **'Melhora todas as cartas de uma família'**
  String get eventWhisperOptPactReward;

  /// Título da escolha de família de cartas.
  ///
  /// In pt, this message translates to:
  /// **'Escolha uma família'**
  String get eventWhisperChooseFamily;

  /// Descrição de uma família na escolha; family é o nome da família.
  ///
  /// In pt, this message translates to:
  /// **'Melhora todas as cartas de {family}'**
  String eventWhisperFamilyDescription(String family);

  /// Opção do evento Sussurro na Escuridão: dar voz de prisão à voz.
  ///
  /// In pt, this message translates to:
  /// **'Responder com voz de prisão'**
  String get eventWhisperOptAnswer;

  /// Custo da opção Responder com voz de prisão.
  ///
  /// In pt, this message translates to:
  /// **'Luta contra um elite, sem a recompensa de sempre'**
  String get eventWhisperOptAnswerCost;

  /// Opção do evento Sussurro na Escuridão.
  ///
  /// In pt, this message translates to:
  /// **'Tapar os ouvidos'**
  String get eventWhisperOptEars;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Biblioteca Viva'**
  String get eventLibraryTitle;

  /// Texto do evento Biblioteca Viva.
  ///
  /// In pt, this message translates to:
  /// **'Livros de carne e metal que se reescrevem enquanto você lê.'**
  String get eventLibraryBody;

  /// Opção do evento Biblioteca Viva.
  ///
  /// In pt, this message translates to:
  /// **'Ler um livro'**
  String get eventLibraryOptRead;

  /// Recompensa da opção Ler um livro.
  ///
  /// In pt, this message translates to:
  /// **'Uma carta vira outra da mesma raridade, já melhorada'**
  String get eventLibraryOptReadReward;

  /// Opção do evento Biblioteca Viva.
  ///
  /// In pt, this message translates to:
  /// **'Queimar a biblioteca'**
  String get eventLibraryOptBurn;

  /// Recompensa da opção Queimar a biblioteca; nomes das cartas Bug e Sussurro.
  ///
  /// In pt, this message translates to:
  /// **'Remove todas as cartas {bug} e {whisper}'**
  String eventLibraryOptBurnReward(String bug, String whisper);

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Espelho Errado'**
  String get eventMirrorTitle;

  /// Texto do evento Espelho Errado.
  ///
  /// In pt, this message translates to:
  /// **'Seu reflexo se move meio segundo atrasado. Depois, meio segundo adiantado.'**
  String get eventMirrorBody;

  /// Opção do evento Espelho Errado.
  ///
  /// In pt, this message translates to:
  /// **'Tocar o espelho'**
  String get eventMirrorOptTouch;

  /// Recompensa da opção Tocar o espelho.
  ///
  /// In pt, this message translates to:
  /// **'Duplica 1 carta'**
  String get eventMirrorOptTouchReward;

  /// Aviso: a carta duplicada.
  ///
  /// In pt, this message translates to:
  /// **'Agora você tem duas: {name}'**
  String eventMirrorTwo(String name);

  /// Opção do evento Espelho Errado.
  ///
  /// In pt, this message translates to:
  /// **'Quebrar o espelho'**
  String get eventMirrorOptBreak;

  /// Custo da opção Quebrar o espelho (Reflexo é um inimigo).
  ///
  /// In pt, this message translates to:
  /// **'Luta contra o seu Reflexo, sem a recompensa de sempre'**
  String get eventMirrorOptBreakCost;

  /// Recompensa da opção Quebrar o espelho.
  ///
  /// In pt, this message translates to:
  /// **'2 cartas Incomuns'**
  String get eventMirrorOptBreakReward;

  /// Aviso após vencer o Reflexo; cards são os nomes das cartas ganhas.
  ///
  /// In pt, this message translates to:
  /// **'Do espelho: {cards}'**
  String eventMirrorWon(String cards);

  /// Opção do evento Espelho Errado: ir embora.
  ///
  /// In pt, this message translates to:
  /// **'Virar de costas'**
  String get eventMirrorOptTurn;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Último Sobrevivente'**
  String get eventSurvivorTitle;

  /// Texto do evento Último Sobrevivente.
  ///
  /// In pt, this message translates to:
  /// **'Um nativo velhíssimo, meio fundido à parede, ainda vivo e lúcido.'**
  String get eventSurvivorBody;

  /// Opção do evento Último Sobrevivente.
  ///
  /// In pt, this message translates to:
  /// **'Ouvir a história'**
  String get eventSurvivorOptStory;

  /// Recompensa da opção Ouvir a história.
  ///
  /// In pt, this message translates to:
  /// **'Recupera 50% do HP; +1 de Energia nas próximas {battles} lutas'**
  String eventSurvivorOptStoryReward(int battles);

  /// Opção do evento Último Sobrevivente.
  ///
  /// In pt, this message translates to:
  /// **'Dar um fim misericordioso'**
  String get eventSurvivorOptMercy;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Altar do Inominável'**
  String get eventNamelessTitle;

  /// Texto do evento Altar do Inominável.
  ///
  /// In pt, this message translates to:
  /// **'Um altar sem inscrição alguma. Todas as outras salas apontam para cá.'**
  String get eventNamelessBody;

  /// Opção do evento Altar do Inominável.
  ///
  /// In pt, this message translates to:
  /// **'Oferecer HP máximo'**
  String get eventNamelessOptMaxHp;

  /// Recompensa da opção Oferecer HP máximo.
  ///
  /// In pt, this message translates to:
  /// **'1 relíquia de boss entre 3'**
  String get eventNamelessOptMaxHpReward;

  /// Opção do evento Altar do Inominável.
  ///
  /// In pt, this message translates to:
  /// **'Oferecer o distintivo'**
  String get eventNamelessOptBadge;

  /// Custo da opção Oferecer o distintivo.
  ///
  /// In pt, this message translates to:
  /// **'Perde todos os Créditos'**
  String get eventNamelessOptBadgeCost;

  /// Recompensa da opção Oferecer o distintivo.
  ///
  /// In pt, this message translates to:
  /// **'2 relíquias Raras'**
  String get eventNamelessOptBadgeReward;

  /// Opção do evento Altar do Inominável.
  ///
  /// In pt, this message translates to:
  /// **'Profanar'**
  String get eventNamelessOptDesecrate;

  /// Custo da opção Profanar (Acólitos são inimigos).
  ///
  /// In pt, this message translates to:
  /// **'Luta contra os Acólitos, sem carta de recompensa'**
  String get eventNamelessOptDesecrateCost;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Fenda no Real'**
  String get eventRiftTitle;

  /// Texto do evento Fenda no Real (a policial vê outra versão dela).
  ///
  /// In pt, this message translates to:
  /// **'Uma rachadura no ar. Do outro lado, a mesma sala, com outra versão de você já morta.'**
  String get eventRiftBody;

  /// Opção do evento Fenda no Real (dela = da outra versão da policial).
  ///
  /// In pt, this message translates to:
  /// **'Pegar o equipamento dela'**
  String get eventRiftOptGear;

  /// Recompensa da opção Pegar o equipamento dela.
  ///
  /// In pt, this message translates to:
  /// **'1 carta e 1 relíquia aleatórias'**
  String get eventRiftOptGearReward;

  /// Opção do evento Fenda no Real.
  ///
  /// In pt, this message translates to:
  /// **'Fechar a fenda'**
  String get eventRiftOptClose;

  /// Título do evento.
  ///
  /// In pt, this message translates to:
  /// **'Transmissão para a Base'**
  String get eventTransmissionTitle;

  /// Texto do evento Transmissão para a Base.
  ///
  /// In pt, this message translates to:
  /// **'Um terminal de comunicação ainda funciona. Dá pra pedir reforço, ou avisar a galáxia.'**
  String get eventTransmissionBody;

  /// Opção do evento Transmissão para a Base.
  ///
  /// In pt, this message translates to:
  /// **'Pedir suprimento'**
  String get eventTransmissionOptSupplies;

  /// Recompensa da opção Pedir suprimento.
  ///
  /// In pt, this message translates to:
  /// **'+{credits} Créditos; 1 item de graça na próxima loja'**
  String eventTransmissionOptSuppliesReward(int credits);

  /// Opção do evento Transmissão para a Base.
  ///
  /// In pt, this message translates to:
  /// **'Mandar o alerta'**
  String get eventTransmissionOptAlert;

  /// Recompensa da opção Mandar o alerta.
  ///
  /// In pt, this message translates to:
  /// **'Começa a luta contra o boss do ato com Escudo de Energia'**
  String get eventTransmissionOptAlertReward;

  /// Opção do evento Transmissão para a Base: ir embora.
  ///
  /// In pt, this message translates to:
  /// **'Não arriscar'**
  String get eventTransmissionOptNoRisk;

  /// Manual: botão que volta uma página.
  ///
  /// In pt, this message translates to:
  /// **'< Anterior'**
  String get manualPrev;

  /// Manual: botão que avança uma página.
  ///
  /// In pt, this message translates to:
  /// **'Próxima >'**
  String get manualNext;

  /// Manual: título da página de índice e botão que volta a ela.
  ///
  /// In pt, this message translates to:
  /// **'Índice'**
  String get manualIndex;

  /// Manual: etiqueta de uma relíquia de chefe.
  ///
  /// In pt, this message translates to:
  /// **'Chefe'**
  String get manualBossTag;

  /// Manual: vida e tipo (Máquina, Orgânico, Etéreo) de um inimigo.
  ///
  /// In pt, this message translates to:
  /// **'HP {hp} · {kind}'**
  String manualEnemyStats(int hp, String kind);

  /// Manual: título de capítulo.
  ///
  /// In pt, this message translates to:
  /// **'A missão'**
  String get manualMissionTitle;

  /// Manual. Em todos os textos do manual, trechos entre *asteriscos* aparecem em amarelo (o negrito do livreto): mantenha os asteriscos na tradução.
  ///
  /// In pt, this message translates to:
  /// **'Você é uma *policial espacial*. Sem parceiro e sem reforços, vai atender uma ocorrência em um remoto planeta...'**
  String get manualMissionIntro;

  /// No description provided for @manualMissionActs.
  ///
  /// In pt, this message translates to:
  /// **'Cada partida tem *3 Atos*. Em cada um você sobe um mapa até o chefe no topo.'**
  String get manualMissionActs;

  /// No description provided for @manualMissionDeck.
  ///
  /// In pt, this message translates to:
  /// **'Você luta com um *deck de cartas* que cresce a cada vitória.'**
  String get manualMissionDeck;

  /// Manual: título de capítulo.
  ///
  /// In pt, this message translates to:
  /// **'Controles'**
  String get manualControlsTitle;

  /// No description provided for @manualControlsSwipe.
  ///
  /// In pt, this message translates to:
  /// **'*Deslize o dedo* em qualquer lugar: a policial anda uma casa.'**
  String get manualControlsSwipe;

  /// No description provided for @manualControlsDrag.
  ///
  /// In pt, this message translates to:
  /// **'*Continue arrastando* sem soltar para andar mais.'**
  String get manualControlsDrag;

  /// No description provided for @manualControlsTap.
  ///
  /// In pt, this message translates to:
  /// **'*Toque numa carta* para usá-la. *Segure* para lê-la: a luta pausa.'**
  String get manualControlsTap;

  /// No description provided for @manualControlsTwoFingers.
  ///
  /// In pt, this message translates to:
  /// **'Dá para segurar uma carta com um dedo e deslizar com outro.'**
  String get manualControlsTwoFingers;

  /// Manual: controles de teclado. Os nomes de tecla (WASD, X, K, Z, J) não se traduzem.
  ///
  /// In pt, this message translates to:
  /// **'Teclado e mouse: *setas* ou *WASD* movem. *Passe o mouse* numa carta para lê-la; *clique e solte* nela para usar.'**
  String get manualControlsKeyboard;

  /// No description provided for @manualControlsIcons.
  ///
  /// In pt, this message translates to:
  /// **'Os ícones no topo mostram o *deck* e *pausam*. Toque em qualquer lugar para fechar.'**
  String get manualControlsIcons;

  /// No description provided for @manualControlsFreeze.
  ///
  /// In pt, this message translates to:
  /// **'A cada mão nova a batalha *congela* até você agir: planeje.'**
  String get manualControlsFreeze;

  /// Manual: título de capítulo.
  ///
  /// In pt, this message translates to:
  /// **'A batalha'**
  String get manualBattleTitle;

  /// No description provided for @manualBattleGrid.
  ///
  /// In pt, this message translates to:
  /// **'Grade de *6×3*: 2 colunas suas (vermelhas), 2 neutras (cinza) e 2 dos inimigos (azuis). Você anda pelas suas e pelas neutras.'**
  String get manualBattleGrid;

  /// No description provided for @manualBattleFacing.
  ///
  /// In pt, this message translates to:
  /// **'A policial atira e golpeia sempre para a direita.'**
  String get manualBattleFacing;

  /// No description provided for @manualBattleWarning.
  ///
  /// In pt, this message translates to:
  /// **'Painéis em vermelho e o *sinal de alerta* piscando sobre o inimigo avisam onde e quando o ataque vai cair.'**
  String get manualBattleWarning;

  /// No description provided for @manualBattleTurn.
  ///
  /// In pt, this message translates to:
  /// **'A cada *10 s* o medidor de turno enche: a mão vai para o descarte e você compra *5 cartas*.'**
  String get manualBattleTurn;

  /// No description provided for @manualBattleEnergy.
  ///
  /// In pt, this message translates to:
  /// **'Cada mão traz *3 de Energia*. A carta custa o número azul; o vermelho é o dano. A Energia que sobra *não acumula*.'**
  String get manualBattleEnergy;

  /// No description provided for @manualBattleSingleUse.
  ///
  /// In pt, this message translates to:
  /// **'Cartas de *uso único* saem do deck até o fim da luta.'**
  String get manualBattleSingleUse;

  /// Manual: título de capítulo.
  ///
  /// In pt, this message translates to:
  /// **'Correntes'**
  String get manualChainsTitle;

  /// No description provided for @manualChainsRule.
  ///
  /// In pt, this message translates to:
  /// **'Cartas da *mesma família* com até *2 s* entre elas formam uma corrente: a 2ª causa *×1,25*, a 3ª *×1,5* e um status.'**
  String get manualChainsRule;

  /// Manual: o status que a 3ª carta de uma corrente da família deixa.
  ///
  /// In pt, this message translates to:
  /// **'{family}: a 3ª deixa o alvo *{status}*.'**
  String manualChainsStatus(String family, String status);

  /// No description provided for @manualChainsNeutral.
  ///
  /// In pt, this message translates to:
  /// **'Equipamento, Consumível e Tático não quebram a corrente.'**
  String get manualChainsNeutral;

  /// Nome do status, como em "deixa o alvo Marcado".
  ///
  /// In pt, this message translates to:
  /// **'Marcado'**
  String get manualStatusNameMarked;

  /// No description provided for @manualStatusNameBurning.
  ///
  /// In pt, this message translates to:
  /// **'Queimando'**
  String get manualStatusNameBurning;

  /// No description provided for @manualStatusNameStunned.
  ///
  /// In pt, this message translates to:
  /// **'Atordoado'**
  String get manualStatusNameStunned;

  /// No description provided for @manualStatusNameRooted.
  ///
  /// In pt, this message translates to:
  /// **'Enraizado'**
  String get manualStatusNameRooted;

  /// Manual: título de capítulo.
  ///
  /// In pt, this message translates to:
  /// **'Inimigos e status'**
  String get manualFoesTitle;

  /// No description provided for @manualFoesMachine.
  ///
  /// In pt, this message translates to:
  /// **'*Máquina*: Projétil -50%; Energia +100%.'**
  String get manualFoesMachine;

  /// No description provided for @manualFoesOrganic.
  ///
  /// In pt, this message translates to:
  /// **'*Orgânico*: Projétil +50%; Energia -50%.'**
  String get manualFoesOrganic;

  /// No description provided for @manualFoesEthereal.
  ///
  /// In pt, this message translates to:
  /// **'*Etéreo*: em fase, Projétil e Corpo-a-corpo o atravessam e Explosivo causa -50%. Fica sólido ao atacar, Enraizado e por 2 s depois de levar um Explosivo.'**
  String get manualFoesEthereal;

  /// No description provided for @manualFoesShields.
  ///
  /// In pt, this message translates to:
  /// **'Escudos frontais só param *tiros retos* de frente: Corpo-a-corpo e Explosivo passam. O Pulso EMP os derruba.'**
  String get manualFoesShields;

  /// No description provided for @manualStatusBurning.
  ///
  /// In pt, this message translates to:
  /// **'*Queimando*: 3 de dano por segundo.'**
  String get manualStatusBurning;

  /// No description provided for @manualStatusWet.
  ///
  /// In pt, this message translates to:
  /// **'*Molhado*: metade da velocidade. Algumas cartas de choque o atordoam.'**
  String get manualStatusWet;

  /// No description provided for @manualStatusStunned.
  ///
  /// In pt, this message translates to:
  /// **'*Atordoado*: não anda, não ataca.'**
  String get manualStatusStunned;

  /// No description provided for @manualStatusRooted.
  ///
  /// In pt, this message translates to:
  /// **'*Enraizado*: não anda, mas ataca.'**
  String get manualStatusRooted;

  /// No description provided for @manualStatusMarked.
  ///
  /// In pt, this message translates to:
  /// **'*Marcado*: +5 de dano em cada acerto.'**
  String get manualStatusMarked;

  /// No description provided for @manualStatusRegen.
  ///
  /// In pt, this message translates to:
  /// **'*Regenerando*: recupera 1 de vida por segundo.'**
  String get manualStatusRegen;

  /// Manual: título de capítulo.
  ///
  /// In pt, this message translates to:
  /// **'Terreno'**
  String get manualTerrainTitle;

  /// No description provided for @manualTerrainCracked.
  ///
  /// In pt, this message translates to:
  /// **'*Rachado*: quem sai dele abre um Buraco.'**
  String get manualTerrainCracked;

  /// No description provided for @manualTerrainHole.
  ///
  /// In pt, this message translates to:
  /// **'*Buraco*: ninguém pisa. Tiros passam.'**
  String get manualTerrainHole;

  /// No description provided for @manualTerrainIce.
  ///
  /// In pt, this message translates to:
  /// **'*Gelo*: quem pisa desliza.'**
  String get manualTerrainIce;

  /// No description provided for @manualTerrainGrass.
  ///
  /// In pt, this message translates to:
  /// **'*Grama*: cura 1 HP por segundo.'**
  String get manualTerrainGrass;

  /// No description provided for @manualTerrainLava.
  ///
  /// In pt, this message translates to:
  /// **'*Lava*: 5 de dano por segundo.'**
  String get manualTerrainLava;

  /// No description provided for @manualTerrainNormal.
  ///
  /// In pt, this message translates to:
  /// **'Os painéis voltam ao normal com o tempo.'**
  String get manualTerrainNormal;

  /// No description provided for @manualTerrainBump.
  ///
  /// In pt, this message translates to:
  /// **'Bater em alguém ou na borda: *10* de dano e 0,5 s atordoado.'**
  String get manualTerrainBump;

  /// No description provided for @manualTerrainRock.
  ///
  /// In pt, this message translates to:
  /// **'Bater numa pedra: *30* de dano.'**
  String get manualTerrainRock;

  /// No description provided for @manualTerrainPit.
  ///
  /// In pt, this message translates to:
  /// **'Empurrado para um buraco: *20* de dano e 1 s atordoado.'**
  String get manualTerrainPit;

  /// No description provided for @manualTerrainBarricade.
  ///
  /// In pt, this message translates to:
  /// **'A *Barricada* bloqueia tiros inimigos, mas todos andam por ela.'**
  String get manualTerrainBarricade;

  /// Manual: título de capítulo.
  ///
  /// In pt, this message translates to:
  /// **'O mapa'**
  String get manualMapTitle;

  /// No description provided for @manualMapBattle.
  ///
  /// In pt, this message translates to:
  /// **'*Combate*: 20 Créditos e uma carta.'**
  String get manualMapBattle;

  /// No description provided for @manualMapElite.
  ///
  /// In pt, this message translates to:
  /// **'*Elite*: 40 Créditos, uma carta e uma relíquia.'**
  String get manualMapElite;

  /// No description provided for @manualMapEvent.
  ///
  /// In pt, this message translates to:
  /// **'*Evento*: escolhas. Pode ter luta.'**
  String get manualMapEvent;

  /// No description provided for @manualMapRest.
  ///
  /// In pt, this message translates to:
  /// **'*Fogueira*: descanse ou melhore.'**
  String get manualMapRest;

  /// No description provided for @manualMapShop.
  ///
  /// In pt, this message translates to:
  /// **'*Loja*: compre ou remova cartas.'**
  String get manualMapShop;

  /// No description provided for @manualMapBoss.
  ///
  /// In pt, this message translates to:
  /// **'*Chefe*: 40 Créditos, uma carta rara e 1 de 3 relíquias.'**
  String get manualMapBoss;

  /// No description provided for @manualMapFloors.
  ///
  /// In pt, this message translates to:
  /// **'16 andares. O primeiro é sempre combate; o último, uma fogueira antes do chefe. Arraste o mapa para ver tudo.'**
  String get manualMapFloors;

  /// No description provided for @manualMapRewards.
  ///
  /// In pt, this message translates to:
  /// **'Após cada vitória, escolha *1 entre 3 cartas* (ou nenhuma). Elites dão cartas melhores; o chefe, só raras.'**
  String get manualMapRewards;

  /// No description provided for @manualMapBossHeal.
  ///
  /// In pt, this message translates to:
  /// **'Ao começar um novo ato, você recupera *75%* do HP que faltava.'**
  String get manualMapBossHeal;

  /// Manual: título de capítulo.
  ///
  /// In pt, this message translates to:
  /// **'Fogueira e loja'**
  String get manualRestShopTitle;

  /// No description provided for @manualRestShopRest.
  ///
  /// In pt, this message translates to:
  /// **'Fogueira: *descanse* (30% do HP máximo) ou *melhore* uma carta, que ganha a versão \"+\".'**
  String get manualRestShopRest;

  /// No description provided for @manualRestShopShop.
  ///
  /// In pt, this message translates to:
  /// **'Loja: cartas por *40/65/100 C*, relíquias por *110/150/200 C* (comum/incomum/rara). Remover uma carta: *75 C*, *+25 C* a cada remoção feita na run.'**
  String get manualRestShopShop;

  /// Manual: título de capítulo.
  ///
  /// In pt, this message translates to:
  /// **'Eventos'**
  String get manualEventsTitle;

  /// Manual: título de capítulo (desativado no momento).
  ///
  /// In pt, this message translates to:
  /// **'Cartas'**
  String get manualCardsTitle;

  /// Manual: título de capítulo (desativado no momento).
  ///
  /// In pt, this message translates to:
  /// **'Relíquias'**
  String get manualRelicsTitle;

  /// Manual: título de capítulo (desativado no momento).
  ///
  /// In pt, this message translates to:
  /// **'Inimigos'**
  String get manualEnemiesTitle;

  /// Manual: grupo de inimigos comuns de um ato.
  ///
  /// In pt, this message translates to:
  /// **'Ato {mission} · Comuns'**
  String manualFoesCommon(int mission);

  /// Manual: grupo de inimigos elite de um ato.
  ///
  /// In pt, this message translates to:
  /// **'Ato {mission} · Elites'**
  String manualFoesElites(int mission);

  /// Manual: grupo de chefes de um ato.
  ///
  /// In pt, this message translates to:
  /// **'Ato {mission} · Chefes'**
  String manualFoesBosses(int mission);

  /// Manual: grupo de elites e chefe de um ato.
  ///
  /// In pt, this message translates to:
  /// **'Ato {mission} · Elites e chefe'**
  String manualFoesElitesAndBoss(int mission);

  /// Manual: como o inimigo luta. Números entre parênteses são dano.
  ///
  /// In pt, this message translates to:
  /// **'Alinha com você e atira (10).'**
  String get manualFoeGruntGun;

  /// No description provided for @manualFoeGruntDuck.
  ///
  /// In pt, this message translates to:
  /// **'No fundo, rajadas de 3 tiros de 5.'**
  String get manualFoeGruntDuck;

  /// No description provided for @manualFoeGruntMelee.
  ///
  /// In pt, this message translates to:
  /// **'Avança, corta e volta. Racha os painéis.'**
  String get manualFoeGruntMelee;

  /// No description provided for @manualFoeGruntGrenade.
  ///
  /// In pt, this message translates to:
  /// **'Granada no seu painel, que vira Lava.'**
  String get manualFoeGruntGrenade;

  /// No description provided for @manualFoeGruntArtillery.
  ///
  /// In pt, this message translates to:
  /// **'Mísseis no seu painel. O aviso é longo.'**
  String get manualFoeGruntArtillery;

  /// No description provided for @manualFoeSentry.
  ///
  /// In pt, this message translates to:
  /// **'Sobe do chão, atira na linha e afunda.'**
  String get manualFoeSentry;

  /// No description provided for @manualFoeRooster.
  ///
  /// In pt, this message translates to:
  /// **'No fundo. Investe (15) se você ficar na linha.'**
  String get manualFoeRooster;

  /// No description provided for @manualFoeBrute.
  ///
  /// In pt, this message translates to:
  /// **'Escudo frontal. Investe pela sua linha.'**
  String get manualFoeBrute;

  /// No description provided for @manualFoeDigger.
  ///
  /// In pt, this message translates to:
  /// **'Cava, surge e fura seu painel.'**
  String get manualFoeDigger;

  /// No description provided for @manualFoePrism.
  ///
  /// In pt, this message translates to:
  /// **'Em dupla. Bloqueia tiros fora de linha.'**
  String get manualFoePrism;

  /// No description provided for @manualFoeLavaGuard.
  ///
  /// In pt, this message translates to:
  /// **'Espalha Lava e varre sua linha com fogo.'**
  String get manualFoeLavaGuard;

  /// No description provided for @manualFoeTwoHead.
  ///
  /// In pt, this message translates to:
  /// **'Na linha: rajada de 3. Fora: 2 granadas de Lava.'**
  String get manualFoeTwoHead;

  /// No description provided for @manualFoeTank.
  ///
  /// In pt, this message translates to:
  /// **'2 painéis. Rajadas, morteiros e investidas.'**
  String get manualFoeTank;

  /// No description provided for @manualFoeColonel.
  ///
  /// In pt, this message translates to:
  /// **'Com 2 Guarda-costas. Rajada, tiro de precisão e molotov.'**
  String get manualFoeColonel;

  /// No description provided for @manualFoeArgos.
  ///
  /// In pt, this message translates to:
  /// **'A IA da base. Com o núcleo aberto, Energia causa o triplo.'**
  String get manualFoeArgos;

  /// No description provided for @manualFoeEtWarrior.
  ///
  /// In pt, this message translates to:
  /// **'Golpe de alcance 2. Foge depois.'**
  String get manualFoeEtWarrior;

  /// No description provided for @manualFoeEtGunner.
  ///
  /// In pt, this message translates to:
  /// **'Atira (10) e foge.'**
  String get manualFoeEtGunner;

  /// No description provided for @manualFoeEtTrap.
  ///
  /// In pt, this message translates to:
  /// **'Enterrado: só Explosivo o atinge.'**
  String get manualFoeEtTrap;

  /// No description provided for @manualFoeEtShaman.
  ///
  /// In pt, this message translates to:
  /// **'Deixa Esferas que soltam morteiros.'**
  String get manualFoeEtShaman;

  /// No description provided for @manualFoeEtShieldBearer.
  ///
  /// In pt, this message translates to:
  /// **'Protege um aliado com o escudo.'**
  String get manualFoeEtShieldBearer;

  /// No description provided for @manualFoeEtHealer.
  ///
  /// In pt, this message translates to:
  /// **'Cura o aliado mais ferido. Atordoe-o.'**
  String get manualFoeEtHealer;

  /// No description provided for @manualFoeSentinel.
  ///
  /// In pt, this message translates to:
  /// **'Varre suas fileiras com laser.'**
  String get manualFoeSentinel;

  /// No description provided for @manualFoeScarab.
  ///
  /// In pt, this message translates to:
  /// **'Em trio. Ao seu lado, pisca e explode em cruz.'**
  String get manualFoeScarab;

  /// No description provided for @manualFoeLeaper.
  ///
  /// In pt, this message translates to:
  /// **'Salta no seu painel (20). Saia dele.'**
  String get manualFoeLeaper;

  /// No description provided for @manualFoeLaserDrone.
  ///
  /// In pt, this message translates to:
  /// **'Trava no seu painel e dispara um laser (15). Saia dele.'**
  String get manualFoeLaserDrone;

  /// No description provided for @manualFoeEtRider.
  ///
  /// In pt, this message translates to:
  /// **'2 painéis. Só investe pela sua linha.'**
  String get manualFoeEtRider;

  /// No description provided for @manualFoeRuinGolem.
  ///
  /// In pt, this message translates to:
  /// **'Racha sua coluna. Acerte o punho.'**
  String get manualFoeRuinGolem;

  /// No description provided for @manualFoeEtChampion.
  ///
  /// In pt, this message translates to:
  /// **'Alterna corte de 2 painéis e corte de coluna.'**
  String get manualFoeEtChampion;

  /// No description provided for @manualFoePriestess.
  ///
  /// In pt, this message translates to:
  /// **'Teleporta e cria cópias frágeis.'**
  String get manualFoePriestess;

  /// No description provided for @manualFoePortal.
  ///
  /// In pt, this message translates to:
  /// **'Solta guerreiros a cada poucos segundos.'**
  String get manualFoePortal;

  /// No description provided for @manualFoeTribeKing.
  ///
  /// In pt, this message translates to:
  /// **'Invulnerável enquanto houver Totens.'**
  String get manualFoeTribeKing;

  /// No description provided for @manualFoeHighPriest.
  ///
  /// In pt, this message translates to:
  /// **'Runas no seu lado: pise nelas para apagar.'**
  String get manualFoeHighPriest;

  /// No description provided for @manualFoeSerpent.
  ///
  /// In pt, this message translates to:
  /// **'Mergulha e surge sob você. Quebre os segmentos.'**
  String get manualFoeSerpent;

  /// No description provided for @manualFoeShadowGun.
  ///
  /// In pt, this message translates to:
  /// **'Alinha com você e atira (10).'**
  String get manualFoeShadowGun;

  /// No description provided for @manualFoeShadowFly.
  ///
  /// In pt, this message translates to:
  /// **'Teleporta e lança uma bola.'**
  String get manualFoeShadowFly;

  /// No description provided for @manualFoeShadowJumper.
  ///
  /// In pt, this message translates to:
  /// **'Sólida só durante o salto.'**
  String get manualFoeShadowJumper;

  /// No description provided for @manualFoeShadowNest.
  ///
  /// In pt, this message translates to:
  /// **'Choca Carrapatos de Sombra que explodem.'**
  String get manualFoeShadowNest;

  /// No description provided for @manualFoePredator.
  ///
  /// In pt, this message translates to:
  /// **'Some e corta sua coluna inteira.'**
  String get manualFoePredator;

  /// No description provided for @manualFoeStalker.
  ///
  /// In pt, this message translates to:
  /// **'Investe pela sua linha, rachando o chão.'**
  String get manualFoeStalker;

  /// No description provided for @manualFoeVoidEye.
  ///
  /// In pt, this message translates to:
  /// **'Ao se partir, solta Hemisférios e fica invulnerável.'**
  String get manualFoeVoidEye;

  /// Manual: título de capítulo.
  ///
  /// In pt, this message translates to:
  /// **'Dicas'**
  String get manualTipsTitle;

  /// No description provided for @manualTipsDodge.
  ///
  /// In pt, this message translates to:
  /// **'*Saia da linha* quando o sinal piscar.'**
  String get manualTipsDodge;

  /// No description provided for @manualTipsEnergy.
  ///
  /// In pt, this message translates to:
  /// **'*Gaste a Energia*: ela não passa para a próxima mão.'**
  String get manualTipsEnergy;

  /// No description provided for @manualTipsKinds.
  ///
  /// In pt, this message translates to:
  /// **'Energia contra Máquinas, Projétil contra Orgânicos.'**
  String get manualTipsKinds;

  /// No description provided for @manualTipsChains.
  ///
  /// In pt, this message translates to:
  /// **'*Monte correntes*: 3 da mesma família deixam um status.'**
  String get manualTipsChains;

  /// No description provided for @manualTipsLeanDeck.
  ///
  /// In pt, this message translates to:
  /// **'Deck enxuto bate forte: remova cartas fracas na loja.'**
  String get manualTipsLeanDeck;

  /// Manual: título de capítulo.
  ///
  /// In pt, this message translates to:
  /// **'Carreira'**
  String get manualCareerTitle;

  /// Manual, capítulo Carreira: de onde vem o XP.
  ///
  /// In pt, this message translates to:
  /// **'Toda run dá *XP*, vencida ou não: andares, batalhas, elites, chefes e a vitória.'**
  String get manualCareerXp;

  /// Manual, capítulo Carreira: patentes liberam cartas e relíquias.
  ///
  /// In pt, this message translates to:
  /// **'O XP soma entre as runs. Cada *patente*, de Recruta a Comandante, libera cartas e relíquias novas.'**
  String get manualCareerRanks;

  /// Manual, capítulo Carreira: as missões (comendas) liberam decks.
  ///
  /// In pt, this message translates to:
  /// **'Um deck bloqueado mostra uma *missão*: cumpra-a para liberá-lo.'**
  String get manualCareerDecks;

  /// Manual, capítulo Carreira: Nível de Ameaça.
  ///
  /// In pt, this message translates to:
  /// **'Com a missão principal cumprida, escolha o nível de *Ameaça* da run: mais difícil, mais XP.'**
  String get manualCareerThreat;

  /// Palavra grande da animação de entrada numa batalha comum.
  ///
  /// In pt, this message translates to:
  /// **'BATTLE'**
  String get gameJackInBattle;

  /// Palavra grande da animação de entrada numa batalha de elite.
  ///
  /// In pt, this message translates to:
  /// **'ELITE BATTLE'**
  String get gameJackInElite;

  /// Texto flutuante na batalha: Energia ganha por uma carta (En. = Energia).
  ///
  /// In pt, this message translates to:
  /// **'+{amount} En.'**
  String fxEnergy(int amount);

  /// Texto flutuante na batalha: Energia máxima ganha por uma carta.
  ///
  /// In pt, this message translates to:
  /// **'+{amount} En. Max'**
  String fxEnergyMax(int amount);

  /// Texto flutuante na batalha: dano extra no próximo ataque (Bala Oca).
  ///
  /// In pt, this message translates to:
  /// **'+{amount} Dano'**
  String fxDamage(int amount);

  /// Texto flutuante na batalha: a barra de recarga enche mais rápido (Gerador de Energia).
  ///
  /// In pt, this message translates to:
  /// **'+{percent}% Carga'**
  String fxGauge(int percent);

  /// Texto flutuante e do HUD: dano extra das cartas Projétil até o fim da batalha (Munição Especial). Proj. = Projétil.
  ///
  /// In pt, this message translates to:
  /// **'+{amount} Proj.'**
  String fxProjectile(int amount);

  /// Texto flutuante na batalha: a Energia que sobrar passa para a próxima mão (Bateria Reserva).
  ///
  /// In pt, this message translates to:
  /// **'Guardar En.'**
  String get fxCarry;

  /// Texto flutuante na batalha: Energia que passou da mão anterior para a nova (Bateria Reserva).
  ///
  /// In pt, this message translates to:
  /// **'+{amount} En. guardada'**
  String fxCarried(int amount);

  /// Texto flutuante e do HUD: as cartas da próxima mão custam menos (Estabilizador).
  ///
  /// In pt, this message translates to:
  /// **'-{amount} custo'**
  String fxDiscount(int amount);

  /// Texto flutuante na batalha: o Coringa fez a carta contar como esta família.
  ///
  /// In pt, this message translates to:
  /// **'= {family}'**
  String fxWildcard(String family);

  /// Texto flutuante na batalha: o bônus do Tiro de Execução acertou.
  ///
  /// In pt, this message translates to:
  /// **'EXECUÇÃO!'**
  String get fxExecute;

  /// Texto flutuante na batalha: o bônus do Rifle de Precisão na coluna de trás acertou.
  ///
  /// In pt, this message translates to:
  /// **'Na mosca!'**
  String get fxFarShot;

  /// Texto flutuante na batalha: uma carta de choque pegou um alvo Molhado.
  ///
  /// In pt, this message translates to:
  /// **'Choque!'**
  String get fxShock;

  /// Texto flutuante na batalha: a Ancoragem Quântica deixou um Etéreo sólido.
  ///
  /// In pt, this message translates to:
  /// **'Ancorado'**
  String get fxAnchored;

  /// Texto flutuante na batalha: o Aparar cancelou um golpe.
  ///
  /// In pt, this message translates to:
  /// **'Aparado!'**
  String get fxParried;

  /// Texto flutuante na batalha: o Kit de Reparos tirou os status negativos.
  ///
  /// In pt, this message translates to:
  /// **'Limpo!'**
  String get fxCleansed;

  /// Texto flutuante na batalha: a carta Bug (ou outra que não faz nada) foi usada.
  ///
  /// In pt, this message translates to:
  /// **'ERRO'**
  String get fxError;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Bateria Extra'**
  String get relicExtraBatteryName;

  /// No description provided for @relicExtraBatteryDesc.
  ///
  /// In pt, this message translates to:
  /// **'+1 de Energia base.'**
  String get relicExtraBatteryDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Pasta Ordenada'**
  String get relicSortedFolderName;

  /// No description provided for @relicSortedFolderDesc.
  ///
  /// In pt, this message translates to:
  /// **'Na recarga, mostra as 2 próximas cartas; mande 1 para o fundo do deck.'**
  String get relicSortedFolderDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Cartão de Sócio'**
  String get relicMemberCardName;

  /// No description provided for @relicMemberCardDesc.
  ///
  /// In pt, this message translates to:
  /// **'Loja 25% mais barata; remover carta é grátis.'**
  String get relicMemberCardDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Linha de Frente'**
  String get relicFrontLineName;

  /// No description provided for @relicFrontLineDesc.
  ///
  /// In pt, this message translates to:
  /// **'Cartas usadas na coluna mais à frente do seu lado causam +20% de dano.'**
  String get relicFrontLineDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Núcleo de Colisão'**
  String get relicCollisionCoreName;

  /// No description provided for @relicCollisionCoreDesc.
  ///
  /// In pt, this message translates to:
  /// **'Colisões que você causa: +20 de dano e +1 s atordoado.'**
  String get relicCollisionCoreDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Gatilho de Corrente'**
  String get relicChainTriggerName;

  /// No description provided for @relicChainTriggerDesc.
  ///
  /// In pt, this message translates to:
  /// **'Corrente de 3 completa: a próxima recarga é 50% mais rápida.'**
  String get relicChainTriggerDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Botas de Gelo'**
  String get relicIceBootsName;

  /// No description provided for @relicIceBootsDesc.
  ///
  /// In pt, this message translates to:
  /// **'Você não desliza no Gelo e não abre Buracos.'**
  String get relicIceBootsDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Munição Perfurante'**
  String get relicPiercingAmmoName;

  /// No description provided for @relicPiercingAmmoDesc.
  ///
  /// In pt, this message translates to:
  /// **'Cartas de Projétil causam +3 de dano.'**
  String get relicPiercingAmmoDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Carregador Estendido'**
  String get relicExtendedMagName;

  /// No description provided for @relicExtendedMagDesc.
  ///
  /// In pt, this message translates to:
  /// **'A 1ª carta de Projétil de cada turno devolve a Energia gasta.'**
  String get relicExtendedMagDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Carga Dupla'**
  String get relicDoubleChargeName;

  /// No description provided for @relicDoubleChargeDesc.
  ///
  /// In pt, this message translates to:
  /// **'Cartas de Explosivo causam +5 de dano.'**
  String get relicDoubleChargeDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Pavio Curto'**
  String get relicShortFuseName;

  /// No description provided for @relicShortFuseDesc.
  ///
  /// In pt, this message translates to:
  /// **'Explosivos racham o painel onde explodem.'**
  String get relicShortFuseDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Bobina Supercondutora'**
  String get relicSuperconductorName;

  /// No description provided for @relicSuperconductorDesc.
  ///
  /// In pt, this message translates to:
  /// **'Energia em alvo Molhado atordoa por 1 segundo.'**
  String get relicSuperconductorDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Capacitor'**
  String get relicCapacitorName;

  /// No description provided for @relicCapacitorDesc.
  ///
  /// In pt, this message translates to:
  /// **'Na recarga, até 2 de Energia restantes passam para o próximo turno.'**
  String get relicCapacitorDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Servo-braço'**
  String get relicServoArmName;

  /// No description provided for @relicServoArmDesc.
  ///
  /// In pt, this message translates to:
  /// **'Cartas Corpo-a-corpo empurram o alvo.'**
  String get relicServoArmDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Lâmina Monomolecular'**
  String get relicMonoBladeName;

  /// No description provided for @relicMonoBladeDesc.
  ///
  /// In pt, this message translates to:
  /// **'Cartas Corpo-a-corpo causa +50% de dano em alvo atordoado.'**
  String get relicMonoBladeDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Kit de Engenharia'**
  String get relicEngineeringKitName;

  /// No description provided for @relicEngineeringKitDesc.
  ///
  /// In pt, this message translates to:
  /// **'Seus equipamentos duram 50% mais.'**
  String get relicEngineeringKitDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Placa Blindada'**
  String get relicArmorPlateName;

  /// No description provided for @relicArmorPlateDesc.
  ///
  /// In pt, this message translates to:
  /// **'Começa cada luta com uma Barricada à sua frente.'**
  String get relicArmorPlateDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Armadura'**
  String get relicArmorName;

  /// No description provided for @relicArmorDesc.
  ///
  /// In pt, this message translates to:
  /// **'Anula o primeiro dano que você sofre em cada luta.'**
  String get relicArmorDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Mochila Tática'**
  String get relicTacticalPackName;

  /// No description provided for @relicTacticalPackDesc.
  ///
  /// In pt, this message translates to:
  /// **'A 1ª carta de uso único de cada luta vai para o descarte em vez de exaurir.'**
  String get relicTacticalPackDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Simbionte'**
  String get relicSymbioteName;

  /// No description provided for @relicSymbioteDesc.
  ///
  /// In pt, this message translates to:
  /// **'Cada carta Consumível usada cura 5.'**
  String get relicSymbioteDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Sintonizador de Fase'**
  String get relicPhaseTunerName;

  /// No description provided for @relicPhaseTunerDesc.
  ///
  /// In pt, this message translates to:
  /// **'Projéteis acertam Inimigos Etéreos em fase com 50% do dano.'**
  String get relicPhaseTunerDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Decodificador'**
  String get relicDecoderName;

  /// No description provided for @relicDecoderDesc.
  ///
  /// In pt, this message translates to:
  /// **'+25% de dano contra Máquinas.'**
  String get relicDecoderDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Chip da Sorte'**
  String get relicLuckyChipName;

  /// No description provided for @relicLuckyChipDesc.
  ///
  /// In pt, this message translates to:
  /// **'Cartas raras aparecem com o dobro da chance.'**
  String get relicLuckyChipDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Ração de Campanha'**
  String get relicFieldRationName;

  /// No description provided for @relicFieldRationDesc.
  ///
  /// In pt, this message translates to:
  /// **'+5 de HP máximo.'**
  String get relicFieldRationDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Colete de Kevlar'**
  String get relicKevlarVestName;

  /// No description provided for @relicKevlarVestDesc.
  ///
  /// In pt, this message translates to:
  /// **'+8 de HP máximo.'**
  String get relicKevlarVestDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Coração Biônico'**
  String get relicBionicHeartName;

  /// No description provided for @relicBionicHeartDesc.
  ///
  /// In pt, this message translates to:
  /// **'+12 de HP máximo.'**
  String get relicBionicHeartDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Medula Sintética'**
  String get relicSyntheticMarrowName;

  /// No description provided for @relicSyntheticMarrowDesc.
  ///
  /// In pt, this message translates to:
  /// **'+16 de HP máximo.'**
  String get relicSyntheticMarrowDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Propulsor de Salto'**
  String get relicJumpPackName;

  /// No description provided for @relicJumpPackDesc.
  ///
  /// In pt, this message translates to:
  /// **'Ignore caminhos das proximas salas por 3 vezes.'**
  String get relicJumpPackDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Clonador Quântico'**
  String get relicQuantumClonerName;

  /// No description provided for @relicQuantumClonerDesc.
  ///
  /// In pt, this message translates to:
  /// **'Ao pegar, escolha uma carta do deck para duplicar.'**
  String get relicQuantumClonerDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Banco de Dados Tático'**
  String get relicDataBankName;

  /// No description provided for @relicDataBankDesc.
  ///
  /// In pt, this message translates to:
  /// **'Ao pegar, ganhe 5 recompensas de carta.'**
  String get relicDataBankDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Forja de Dados'**
  String get relicDataForgeName;

  /// No description provided for @relicDataForgeDesc.
  ///
  /// In pt, this message translates to:
  /// **'Ao pegar, transforme 3 cartas do deck em cartas melhoradas aleatórias.'**
  String get relicDataForgeDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Incinerador'**
  String get relicIncineratorName;

  /// No description provided for @relicIncineratorDesc.
  ///
  /// In pt, this message translates to:
  /// **'Ao pegar, remova 2 cartas do deck.'**
  String get relicIncineratorDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Caixa de Suprimentos'**
  String get relicSupplyCrateName;

  /// No description provided for @relicSupplyCrateDesc.
  ///
  /// In pt, this message translates to:
  /// **'Ao pegar: +50 Créditos, +5 de HP máximo, uma recompensa de carta e uma carta aleatória melhorada.'**
  String get relicSupplyCrateDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Impressora 3D'**
  String get relicPrinter3dName;

  /// No description provided for @relicPrinter3dDesc.
  ///
  /// In pt, this message translates to:
  /// **'No início de cada luta, ganhe uma carta aleatória temporária; ela se exaure ao ser usada.'**
  String get relicPrinter3dDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Reator Instável'**
  String get relicUnstableReactorName;

  /// No description provided for @relicUnstableReactorDesc.
  ///
  /// In pt, this message translates to:
  /// **'+1 de Energia base. Não pode descansar na fogueira.'**
  String get relicUnstableReactorDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Coroa do Rei da Tribo'**
  String get relicEtCrownName;

  /// No description provided for @relicEtCrownDesc.
  ///
  /// In pt, this message translates to:
  /// **'+1 de Energia base. Recompensas de batalha oferecem 2 cartas a menos.'**
  String get relicEtCrownDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Exoesqueleto Pesado'**
  String get relicHeavyExoskeletonName;

  /// No description provided for @relicHeavyExoskeletonDesc.
  ///
  /// In pt, this message translates to:
  /// **'+1 de Energia base. Cada passo seu leva 60% mais tempo.'**
  String get relicHeavyExoskeletonDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Implante Neural'**
  String get relicNeuralImplantName;

  /// No description provided for @relicNeuralImplantDesc.
  ///
  /// In pt, this message translates to:
  /// **'Mão de 6 cartas. O medidor enche 25% mais devagar.'**
  String get relicNeuralImplantDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Cofre Blindado'**
  String get relicArmoredVaultName;

  /// No description provided for @relicArmoredVaultDesc.
  ///
  /// In pt, this message translates to:
  /// **'+1 de Energia base. Você não ganha mais Créditos.'**
  String get relicArmoredVaultDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Visor de Combate'**
  String get relicCombatVisorName;

  /// No description provided for @relicCombatVisorDesc.
  ///
  /// In pt, this message translates to:
  /// **'Mostra ao lado dos inimigos quanto falta para o próximo ataque. -15 de HP máximo.'**
  String get relicCombatVisorDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Kit Médico'**
  String get relicMedKitName;

  /// No description provided for @relicMedKitDesc.
  ///
  /// In pt, this message translates to:
  /// **'Cura 6 HP ao fim de cada luta.'**
  String get relicMedKitDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Capacete Tático'**
  String get relicHelmetName;

  /// No description provided for @relicHelmetDesc.
  ///
  /// In pt, this message translates to:
  /// **'Reduz em 1 todo dano que você sofre.'**
  String get relicHelmetDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Coldre Rápido'**
  String get relicQuickHolsterName;

  /// No description provided for @relicQuickHolsterDesc.
  ///
  /// In pt, this message translates to:
  /// **'A 1ª carta de cada luta custa 0.'**
  String get relicQuickHolsterDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Umidificador'**
  String get relicHumidifierName;

  /// No description provided for @relicHumidifierDesc.
  ///
  /// In pt, this message translates to:
  /// **'Os inimigos começam as lutas Molhados.'**
  String get relicHumidifierDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Combustível Extra'**
  String get relicExtraFuelName;

  /// No description provided for @relicExtraFuelDesc.
  ///
  /// In pt, this message translates to:
  /// **'Queimando dura o dobro nos inimigos.'**
  String get relicExtraFuelDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Espinhos Reativos'**
  String get relicReactiveSpikesName;

  /// No description provided for @relicReactiveSpikesDesc.
  ///
  /// In pt, this message translates to:
  /// **'Quando você sofre dano, inimigos adjacentes a você levam 5 de dano.'**
  String get relicReactiveSpikesDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Radar de Rota'**
  String get relicRouteRadarName;

  /// No description provided for @relicRouteRadarDesc.
  ///
  /// In pt, this message translates to:
  /// **'Salas \"?\" não escondem mais combates.'**
  String get relicRouteRadarDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Chip de Recompensa'**
  String get relicRewardChipName;

  /// No description provided for @relicRewardChipDesc.
  ///
  /// In pt, this message translates to:
  /// **'+10 Créditos por batalha vencida.'**
  String get relicRewardChipDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Elo do Abismo'**
  String get relicAbyssLinkName;

  /// No description provided for @relicAbyssLinkDesc.
  ///
  /// In pt, this message translates to:
  /// **'Cartas de ataque de uso único causam +10 de dano.'**
  String get relicAbyssLinkDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Bênção do Último'**
  String get relicLastBlessingName;

  /// No description provided for @relicLastBlessingDesc.
  ///
  /// In pt, this message translates to:
  /// **'Uma vez por partida, ao morrer, fica com 1 HP. Depois se apaga.'**
  String get relicLastBlessingDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Núcleo Fênix'**
  String get relicPhoenixCoreName;

  /// No description provided for @relicPhoenixCoreDesc.
  ///
  /// In pt, this message translates to:
  /// **'Uma vez por partida, ao morrer, revive com 30% do HP. Depois se apaga.'**
  String get relicPhoenixCoreDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Drone de Escolta'**
  String get relicEscortDroneName;

  /// No description provided for @relicEscortDroneDesc.
  ///
  /// In pt, this message translates to:
  /// **'A cada 5 segundos, cause 5 de dano no primeiro inimigo da linha.'**
  String get relicEscortDroneDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Gatilho Duplo'**
  String get relicDoubleTriggerName;

  /// No description provided for @relicDoubleTriggerDesc.
  ///
  /// In pt, this message translates to:
  /// **'A cada 8 cartas usadas, a próxima é usada duas vezes.'**
  String get relicDoubleTriggerDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Amplificador Elemental'**
  String get relicElementalAmpName;

  /// No description provided for @relicElementalAmpDesc.
  ///
  /// In pt, this message translates to:
  /// **'Status causados aos inimigos duram o dobro.'**
  String get relicElementalAmpDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Placa de Absorção'**
  String get relicAbsorbPlateName;

  /// No description provided for @relicAbsorbPlateDesc.
  ///
  /// In pt, this message translates to:
  /// **'Ao sofrer dano, ganha 1 de Energia (uma vez por turno).'**
  String get relicAbsorbPlateDesc;

  /// Nome de relíquia.
  ///
  /// In pt, this message translates to:
  /// **'Isolante Térmico'**
  String get relicThermalInsulatorName;

  /// No description provided for @relicThermalInsulatorDesc.
  ///
  /// In pt, this message translates to:
  /// **'Painéis de lava não causam dano a você.'**
  String get relicThermalInsulatorDesc;

  /// Título da escolha que a relíquia Clonador Quântico pede ao ser pega.
  ///
  /// In pt, this message translates to:
  /// **'Clonador Quântico: escolha uma carta para duplicar'**
  String get relicClonerPickTitle;

  /// Título de cada recompensa de carta dada pela relíquia Banco de Dados Tático.
  ///
  /// In pt, this message translates to:
  /// **'Banco de Dados Tático ({index}/{total})'**
  String relicDataBankRewardTitle(int index, int total);

  /// Título da escolha que a relíquia Forja de Dados pede ao ser pega.
  ///
  /// In pt, this message translates to:
  /// **'Forja de Dados: escolha 3 cartas para transformar'**
  String get relicDataForgePickTitle;

  /// Título de cada remoção de carta pedida pela relíquia Incinerador.
  ///
  /// In pt, this message translates to:
  /// **'Incinerador: escolha uma carta para remover ({index}/{total})'**
  String relicIncineratorPickTitle(int index, int total);

  /// Tela de carregamento, enquanto a arte do jogo carrega.
  ///
  /// In pt, this message translates to:
  /// **'Carregando...'**
  String get menuLoading;

  /// Barra de título da janela do menu inicial (depois de '> '), em maiúsculas.
  ///
  /// In pt, this message translates to:
  /// **'MENU'**
  String get menuWindowTitle;

  /// Botão do menu inicial: começa uma run nova.
  ///
  /// In pt, this message translates to:
  /// **'Novo jogo'**
  String get menuNewGame;

  /// Botão do menu inicial e título da tela de teste de combate: escolhe um deck inicial e inimigos e luta contra eles.
  ///
  /// In pt, this message translates to:
  /// **'Arena'**
  String get menuArena;

  /// Barra de título da janela com os inimigos escolhidos na Arena (depois de '> '), em maiúsculas. Caixa estreita.
  ///
  /// In pt, this message translates to:
  /// **'INIMIGOS · {count}/{max}'**
  String arenaFoesTitle(int count, int max);

  /// Barra de título da lista de todos os inimigos na Arena (depois de '> '), em maiúsculas.
  ///
  /// In pt, this message translates to:
  /// **'BESTIÁRIO'**
  String get arenaListTitle;

  /// Dica na Arena, sob os inimigos escolhidos. Caixa estreita.
  ///
  /// In pt, this message translates to:
  /// **'Até 3 inimigos, ou 1 chefe sozinho. Toque num escolhido para tirá-lo.'**
  String get arenaHint;

  /// Na lista de inimigos da Arena, quando nenhum foi desbloqueado no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum inimigo registrado no Compêndio ainda. Lute em uma missão para desbloqueá-los.'**
  String get arenaNoFoes;

  /// Arena: nome do deck DRAFT, montado com {count} recompensas de carta antes de cada luta.
  ///
  /// In pt, this message translates to:
  /// **'Draft · {count} cartas'**
  String arenaDraftName(int count);

  /// Arena: título de cada recompensa de carta do DRAFT.
  ///
  /// In pt, this message translates to:
  /// **'Draft ({index}/{total})'**
  String arenaDraftTitle(int index, int total);

  /// Botão da Arena: começa a luta com o deck e os inimigos escolhidos.
  ///
  /// In pt, this message translates to:
  /// **'Lutar'**
  String get arenaFight;

  /// Botão da pausa numa luta da Arena: sai da luta e volta à tela da Arena.
  ///
  /// In pt, this message translates to:
  /// **'Sair da arena'**
  String get arenaLeave;

  /// Botão do menu inicial: abre o compêndio de cartas, relíquias e inimigos.
  ///
  /// In pt, this message translates to:
  /// **'Compêndio'**
  String get menuCompendium;

  /// Barra de título da janela com as cartas do deck inicial (depois de '> '), em maiúsculas. Caixa estreita.
  ///
  /// In pt, this message translates to:
  /// **'DECK · {count, plural, =1{1 CARTA} other{{count} CARTAS}}'**
  String deckSelectCardCount(int count);

  /// Botão: começa a run com o deck inicial mostrado.
  ///
  /// In pt, this message translates to:
  /// **'Começar'**
  String get deckSelectStart;

  /// Título da tela de espólios depois de uma batalha vencida, sem nada restante.
  ///
  /// In pt, this message translates to:
  /// **'Espólios'**
  String get rewardTitle;

  /// Título da tela de espólios com quantos ainda não foram pegos.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{Espólios · 1 restante} other{Espólios · {count} restantes}}'**
  String rewardTitleRemaining(int count);

  /// No description provided for @rewardNothingLeft.
  ///
  /// In pt, this message translates to:
  /// **'Nada mais a ser pego.'**
  String get rewardNothingLeft;

  /// Botão: sai dos espólios deixando os que restam.
  ///
  /// In pt, this message translates to:
  /// **'Pular restantes'**
  String get rewardSkipRemaining;

  /// Espólio de Créditos.
  ///
  /// In pt, this message translates to:
  /// **'{amount} Créditos'**
  String rewardCredits(int amount);

  /// Espólio que abre a escolha de uma carta.
  ///
  /// In pt, this message translates to:
  /// **'Adicione uma carta ao seu deck'**
  String get rewardAddCard;

  /// Título da escolha de carta dos espólios.
  ///
  /// In pt, this message translates to:
  /// **'Escolha uma carta'**
  String get rewardChooseCard;

  /// Espólio de chefe e título da escolha de relíquia de chefe.
  ///
  /// In pt, this message translates to:
  /// **'Escolha uma relíquia de chefe'**
  String get rewardChooseBossRelic;

  /// Espólio já pego: a carta escolhida.
  ///
  /// In pt, this message translates to:
  /// **'Carta: {name}'**
  String rewardTakenCard(String name);

  /// Espólio já pego: a relíquia escolhida.
  ///
  /// In pt, this message translates to:
  /// **'Relíquia: {name}'**
  String rewardTakenRelic(String name);

  /// Marca à direita de um espólio já pego, em maiúsculas.
  ///
  /// In pt, this message translates to:
  /// **'PEGO'**
  String get rewardTaken;

  /// Título do aviso ao pular espólios restantes, em maiúsculas.
  ///
  /// In pt, this message translates to:
  /// **'PULAR ESPÓLIOS?'**
  String get rewardSkipTitle;

  /// Aviso ao pular espólios, seguido da lista dos que se perdem.
  ///
  /// In pt, this message translates to:
  /// **'Estes serão perdidos:'**
  String get rewardSkipBody;

  /// No description provided for @rewardSkipConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Pular mesmo assim'**
  String get rewardSkipConfirm;

  /// Botão: não pega nenhuma das cartas/relíquias oferecidas.
  ///
  /// In pt, this message translates to:
  /// **'Pular'**
  String get rewardSkip;

  /// Botão que pega a relíquia selecionada, em maiúsculas.
  ///
  /// In pt, this message translates to:
  /// **'ESCOLHER'**
  String get rewardPick;

  /// Título da tela de descanso (fogueira).
  ///
  /// In pt, this message translates to:
  /// **'Descanso'**
  String get restTitle;

  /// Botão: recupera 30% do HP máximo.
  ///
  /// In pt, this message translates to:
  /// **'Descansar (+30%)'**
  String get restRest;

  /// Botão desabilitado: a relíquia Reator Instável impede descansar.
  ///
  /// In pt, this message translates to:
  /// **'Descansar (Reator)'**
  String get restRestBlocked;

  /// No description provided for @restUpgrade.
  ///
  /// In pt, this message translates to:
  /// **'Melhorar uma carta'**
  String get restUpgrade;

  /// Botão: sai do descanso quando não há nada a fazer.
  ///
  /// In pt, this message translates to:
  /// **'Seguir'**
  String get restMoveOn;

  /// Título da tela de melhorar carta (descanso e eventos).
  ///
  /// In pt, this message translates to:
  /// **'Melhorar carta'**
  String get restUpgradeTitle;

  /// No description provided for @restUpgradePick.
  ///
  /// In pt, this message translates to:
  /// **'Escolha a carta a melhorar'**
  String get restUpgradePick;

  /// No description provided for @shopScreenTitle.
  ///
  /// In pt, this message translates to:
  /// **'Loja'**
  String get shopScreenTitle;

  /// Botão: sai da loja.
  ///
  /// In pt, this message translates to:
  /// **'Sair'**
  String get shopScreenLeave;

  /// No description provided for @shopScreenBuy.
  ///
  /// In pt, this message translates to:
  /// **'Comprar'**
  String get shopScreenBuy;

  /// Botão de confirmar quando o serviço de remoção está selecionado.
  ///
  /// In pt, this message translates to:
  /// **'Remover'**
  String get shopScreenRemove;

  /// Título da tela de escolher a carta a remover; C = Créditos.
  ///
  /// In pt, this message translates to:
  /// **'Remover carta ({cost} C)'**
  String shopScreenRemoveTitle(int cost);

  /// No description provided for @shopScreenRemovePick.
  ///
  /// In pt, this message translates to:
  /// **'Escolha a carta a remover'**
  String get shopScreenRemovePick;

  /// Barra de título da caixa do serviço de remoção (depois de '> '), em maiúsculas. Caixa de ~50 px.
  ///
  /// In pt, this message translates to:
  /// **'SERVIÇO'**
  String get shopScreenService;

  /// Texto da caixa do serviço de remoção, em linhas curtas: caixa de ~50 px de largura.
  ///
  /// In pt, this message translates to:
  /// **'Remover\numa carta\ndo deck'**
  String get shopScreenServiceText;

  /// Caixa do serviço de remoção, já usado nesta loja. Linhas curtas: ~50 px.
  ///
  /// In pt, this message translates to:
  /// **'Serviço\nusado'**
  String get shopScreenServiceUsed;

  /// Nome do serviço de remoção, na barra de título da caixa de informação (em maiúsculas).
  ///
  /// In pt, this message translates to:
  /// **'Remover carta'**
  String get shopScreenRemoveName;

  /// Descrição do serviço de remoção; C = Créditos.
  ///
  /// In pt, this message translates to:
  /// **'Tira uma carta do deck. Fica {step} C mais cara a cada remoção.'**
  String shopScreenRemoveText(int step);

  /// Barra de título da caixa de informação sem item selecionado (depois de '> ').
  ///
  /// In pt, this message translates to:
  /// **'INFO'**
  String get shopScreenInfo;

  /// No description provided for @shopScreenHint.
  ///
  /// In pt, this message translates to:
  /// **'Toque num item para ver o que é.'**
  String get shopScreenHint;

  /// Quantos Créditos faltam para comprar o item selecionado.
  ///
  /// In pt, this message translates to:
  /// **'Faltam {amount} C'**
  String shopScreenMissing(int amount);

  /// Marcador no lugar da arte de um evento que ainda não tem arte.
  ///
  /// In pt, this message translates to:
  /// **'imagem'**
  String get eventScreenNoPicture;

  /// No description provided for @eventScreenPickCard.
  ///
  /// In pt, this message translates to:
  /// **'Escolha uma carta do deck'**
  String get eventScreenPickCard;

  /// Título das escolhas que uma relíquia recém-pega pede.
  ///
  /// In pt, this message translates to:
  /// **'Relíquia'**
  String get pickupTitle;

  /// No description provided for @pickupConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Confirmar'**
  String get pickupConfirm;

  /// Faixa do fim da run: vitória.
  ///
  /// In pt, this message translates to:
  /// **'MISSÃO CUMPRIDA'**
  String get gameOverWon;

  /// Faixa do fim da run: run abandonada pela pausa.
  ///
  /// In pt, this message translates to:
  /// **'MISSÃO ABANDONADA'**
  String get gameOverAbandoned;

  /// Faixa do fim da run: derrota.
  ///
  /// In pt, this message translates to:
  /// **'MISSÃO FALHOU'**
  String get gameOverFailed;

  /// Título da janela de estatísticas da run, em maiúsculas.
  ///
  /// In pt, this message translates to:
  /// **'RELATÓRIO'**
  String get gameOverReport;

  /// Título da janela com o deck do fim da run e seu número de cartas, em maiúsculas.
  ///
  /// In pt, this message translates to:
  /// **'DECK FINAL · {count}'**
  String gameOverFinalDeck(int count);

  /// Estatística: ato e andar alcançados (valor ex.: '2 · 7').
  ///
  /// In pt, this message translates to:
  /// **'Ato · andar'**
  String get gameOverActFloor;

  /// No description provided for @gameOverTime.
  ///
  /// In pt, this message translates to:
  /// **'Tempo'**
  String get gameOverTime;

  /// No description provided for @gameOverBattlesWon.
  ///
  /// In pt, this message translates to:
  /// **'Batalhas vencidas'**
  String get gameOverBattlesWon;

  /// No description provided for @gameOverEnemiesDefeated.
  ///
  /// In pt, this message translates to:
  /// **'Inimigos derrotados'**
  String get gameOverEnemiesDefeated;

  /// No description provided for @gameOverCreditsEarned.
  ///
  /// In pt, this message translates to:
  /// **'Créditos ganhos'**
  String get gameOverCreditsEarned;

  /// No description provided for @gameOverRelics.
  ///
  /// In pt, this message translates to:
  /// **'Relíquias'**
  String get gameOverRelics;

  /// No description provided for @gameOverFavoriteCard.
  ///
  /// In pt, this message translates to:
  /// **'Carta mais usada'**
  String get gameOverFavoriteCard;

  /// No description provided for @gameOverNewRun.
  ///
  /// In pt, this message translates to:
  /// **'Nova run'**
  String get gameOverNewRun;

  /// Botão: volta ao menu inicial.
  ///
  /// In pt, this message translates to:
  /// **'Menu'**
  String get gameOverMenu;

  /// Etiqueta do ato atual no topo do mapa, em maiúsculas.
  ///
  /// In pt, this message translates to:
  /// **'ATO {act}'**
  String mapScreenAct(int act);

  /// Botão do topo do mapa que mostra o deck, com o número de cartas.
  ///
  /// In pt, this message translates to:
  /// **'Deck {count}'**
  String mapScreenDeck(int count);

  /// Etiqueta ao lado da policial, no nó atual do mapa. Bem curta.
  ///
  /// In pt, this message translates to:
  /// **'VOCÊ'**
  String get mapScreenYou;

  /// Título da legenda dos ícones do mapa. Caixa de 84 px.
  ///
  /// In pt, this message translates to:
  /// **'LEGENDA'**
  String get mapScreenLegend;

  /// No description provided for @mapScreenLegendHint.
  ///
  /// In pt, this message translates to:
  /// **'Segure um nó para ver o que ele dá.'**
  String get mapScreenLegendHint;

  /// Tipo de nó do mapa.
  ///
  /// In pt, this message translates to:
  /// **'Batalha'**
  String get mapScreenBattle;

  /// No description provided for @mapScreenBattleText.
  ///
  /// In pt, this message translates to:
  /// **'Inimigos comuns. Dá Créditos e uma carta.'**
  String get mapScreenBattleText;

  /// No description provided for @mapScreenElite.
  ///
  /// In pt, this message translates to:
  /// **'Elite'**
  String get mapScreenElite;

  /// No description provided for @mapScreenEliteText.
  ///
  /// In pt, this message translates to:
  /// **'Inimigos fortes. Dá uma relíquia e cartas melhores.'**
  String get mapScreenEliteText;

  /// No description provided for @mapScreenEvent.
  ///
  /// In pt, this message translates to:
  /// **'Evento'**
  String get mapScreenEvent;

  /// No description provided for @mapScreenEventText.
  ///
  /// In pt, this message translates to:
  /// **'Um evento aleatório.'**
  String get mapScreenEventText;

  /// No description provided for @mapScreenRest.
  ///
  /// In pt, this message translates to:
  /// **'Descanso'**
  String get mapScreenRest;

  /// No description provided for @mapScreenRestText.
  ///
  /// In pt, this message translates to:
  /// **'Descanse ou melhore seu arsenal.'**
  String get mapScreenRestText;

  /// No description provided for @mapScreenShop.
  ///
  /// In pt, this message translates to:
  /// **'Loja'**
  String get mapScreenShop;

  /// No description provided for @mapScreenShopText.
  ///
  /// In pt, this message translates to:
  /// **'Gaste seus creditos com produtos e serviços.'**
  String get mapScreenShopText;

  /// No description provided for @mapScreenBoss.
  ///
  /// In pt, this message translates to:
  /// **'Chefe'**
  String get mapScreenBoss;

  /// Aba do compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Cartas'**
  String get compendiumCards;

  /// No description provided for @compendiumRelics.
  ///
  /// In pt, this message translates to:
  /// **'Relíquias'**
  String get compendiumRelics;

  /// No description provided for @compendiumEnemies.
  ///
  /// In pt, this message translates to:
  /// **'Inimigos'**
  String get compendiumEnemies;

  /// Filtro de cartas: todas as famílias.
  ///
  /// In pt, this message translates to:
  /// **'Todas'**
  String get compendiumAll;

  /// Ordenar cartas por raridade.
  ///
  /// In pt, this message translates to:
  /// **'Raridade'**
  String get compendiumSortRarity;

  /// No description provided for @compendiumSortType.
  ///
  /// In pt, this message translates to:
  /// **'Tipo'**
  String get compendiumSortType;

  /// No description provided for @compendiumSortCost.
  ///
  /// In pt, this message translates to:
  /// **'Custo'**
  String get compendiumSortCost;

  /// Caixa de marcar: mostra as versões melhoradas (+) das cartas.
  ///
  /// In pt, this message translates to:
  /// **'Ver aprimoramento'**
  String get compendiumShowUpgrades;

  /// Seção de relíquias comuns.
  ///
  /// In pt, this message translates to:
  /// **'Comum'**
  String get compendiumCommon;

  /// No description provided for @compendiumCommonText.
  ///
  /// In pt, this message translates to:
  /// **'Relíquias fracas, fáceis de achar.'**
  String get compendiumCommonText;

  /// No description provided for @compendiumUncommon.
  ///
  /// In pt, this message translates to:
  /// **'Incomum'**
  String get compendiumUncommon;

  /// No description provided for @compendiumUncommonText.
  ///
  /// In pt, this message translates to:
  /// **'Mais fortes, aparecem menos que as comuns.'**
  String get compendiumUncommonText;

  /// No description provided for @compendiumRare.
  ///
  /// In pt, this message translates to:
  /// **'Rara'**
  String get compendiumRare;

  /// No description provided for @compendiumRareText.
  ///
  /// In pt, this message translates to:
  /// **'Únicas e poderosas, raramente vistas.'**
  String get compendiumRareText;

  /// No description provided for @compendiumEvent.
  ///
  /// In pt, this message translates to:
  /// **'Evento'**
  String get compendiumEvent;

  /// No description provided for @compendiumEventText.
  ///
  /// In pt, this message translates to:
  /// **'Só dadas por eventos: não caem nem são vendidas.'**
  String get compendiumEventText;

  /// No description provided for @compendiumBoss.
  ///
  /// In pt, this message translates to:
  /// **'Chefe'**
  String get compendiumBoss;

  /// No description provided for @compendiumBossText.
  ///
  /// In pt, this message translates to:
  /// **'Só nos espólios de um chefe.'**
  String get compendiumBossText;

  /// Caixa de 112 px.
  ///
  /// In pt, this message translates to:
  /// **'Toque numa relíquia para ver o que ela faz.'**
  String get compendiumRelicHint;

  /// Fraquezas de inimigos do tipo Máquina (Projétil e Energia são famílias de cartas).
  ///
  /// In pt, this message translates to:
  /// **'Projétil -50%; Energia +100%.'**
  String get compendiumMachineText;

  /// No description provided for @compendiumOrganicText.
  ///
  /// In pt, this message translates to:
  /// **'Projétil +50%; Energia -50%.'**
  String get compendiumOrganicText;

  /// No description provided for @compendiumEtherealText.
  ///
  /// In pt, this message translates to:
  /// **'Enquanto em fase, Projétil e Corpo-a-corpo o atravessam; Explosivo -50%.'**
  String get compendiumEtherealText;

  /// Quantos inimigos o jogador já registrou no compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Registrados: {known}/{total}'**
  String compendiumRegistered(int known, int total);

  /// Ato em que um inimigo aparece.
  ///
  /// In pt, this message translates to:
  /// **'Ato {act}'**
  String compendiumMission(int act);

  /// Caixa de 120 px.
  ///
  /// In pt, this message translates to:
  /// **'Toque num inimigo para ver sua ficha. Enfrente um inimigo 5 vezes (chefes: 1 vez) para registrá-lo.'**
  String get compendiumEnemyHint;

  /// Inimigo ainda não registrado: quantas lutas são precisas (1 = chefe).
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{Enfrente este chefe para registrá-lo.} other{Enfrente este inimigo {count} vezes para registrá-lo.}}'**
  String compendiumUnlockHint(int count);

  /// No description provided for @compendiumBattles.
  ///
  /// In pt, this message translates to:
  /// **'Batalhas: {fights}/{needed}'**
  String compendiumBattles(int fights, int needed);

  /// Inimigo que ocupa mais de um painel da grade.
  ///
  /// In pt, this message translates to:
  /// **'Ocupa {count} painéis.'**
  String compendiumTraitSize(int count);

  /// No description provided for @compendiumTraitUnpushable.
  ///
  /// In pt, this message translates to:
  /// **'Não pode ser empurrado.'**
  String get compendiumTraitUnpushable;

  /// No description provided for @compendiumTraitFrontShield.
  ///
  /// In pt, this message translates to:
  /// **'Escudo frontal: bloqueia tiros de frente.'**
  String get compendiumTraitFrontShield;

  /// No description provided for @compendiumTraitPrism.
  ///
  /// In pt, this message translates to:
  /// **'Bloqueia tiros fora de linha com o parceiro.'**
  String get compendiumTraitPrism;

  /// No description provided for @compendiumTraitLavaImmune.
  ///
  /// In pt, this message translates to:
  /// **'Imune a Lava.'**
  String get compendiumTraitLavaImmune;

  /// Tipo do inimigo (Máquina, Orgânico, Etéreo).
  ///
  /// In pt, this message translates to:
  /// **'Tipo'**
  String get compendiumStatKind;

  /// No description provided for @compendiumStatElement.
  ///
  /// In pt, this message translates to:
  /// **'Elemento'**
  String get compendiumStatElement;

  /// Nome de um tipo de ataque inimigo, no Compêndio, seguido do dano.
  ///
  /// In pt, this message translates to:
  /// **'Tiro'**
  String get attackKindShot;

  /// No description provided for @attackKindLob.
  ///
  /// In pt, this message translates to:
  /// **'Arremesso'**
  String get attackKindLob;

  /// No description provided for @attackKindMelee.
  ///
  /// In pt, this message translates to:
  /// **'Golpe'**
  String get attackKindMelee;

  /// No description provided for @attackKindCharge.
  ///
  /// In pt, this message translates to:
  /// **'Investida'**
  String get attackKindCharge;

  /// No description provided for @attackKindGrenade.
  ///
  /// In pt, this message translates to:
  /// **'Granada'**
  String get attackKindGrenade;

  /// No description provided for @attackKindMissile.
  ///
  /// In pt, this message translates to:
  /// **'Míssil'**
  String get attackKindMissile;

  /// No description provided for @attackKindExplosion.
  ///
  /// In pt, this message translates to:
  /// **'Explosão'**
  String get attackKindExplosion;

  /// No description provided for @attackKindBeam.
  ///
  /// In pt, this message translates to:
  /// **'Raio'**
  String get attackKindBeam;

  /// No description provided for @attackKindArea.
  ///
  /// In pt, this message translates to:
  /// **'Área'**
  String get attackKindArea;

  /// No description provided for @attackKindFire.
  ///
  /// In pt, this message translates to:
  /// **'Chamas'**
  String get attackKindFire;

  /// No description provided for @attackKindLeap.
  ///
  /// In pt, this message translates to:
  /// **'Salto'**
  String get attackKindLeap;

  /// No description provided for @attackKindAmbush.
  ///
  /// In pt, this message translates to:
  /// **'Emboscada'**
  String get attackKindAmbush;

  /// No description provided for @attackKindSnipe.
  ///
  /// In pt, this message translates to:
  /// **'Tiro certeiro'**
  String get attackKindSnipe;

  /// No description provided for @attackKindRune.
  ///
  /// In pt, this message translates to:
  /// **'Runa (cada)'**
  String get attackKindRune;

  /// No description provided for @compendiumDamage.
  ///
  /// In pt, this message translates to:
  /// **'{damage} de dano'**
  String compendiumDamage(int damage);

  /// Quantas vezes o jogador lutou contra o inimigo.
  ///
  /// In pt, this message translates to:
  /// **'Enfrentado {count, plural, =1{1 vez} other{{count} vezes}}.'**
  String compendiumFaced(int count);

  /// Linha sobre a grade enquanto a batalha espera o jogador agir.
  ///
  /// In pt, this message translates to:
  /// **'AGUARDANDO · mova ou use uma carta'**
  String get hudWaiting;

  /// Rótulo da barra que, cheia, dá uma mão nova. Caixa estreita (~60 px, com a barra).
  ///
  /// In pt, this message translates to:
  /// **'CARGA'**
  String get hudGauge;

  /// O descarte volta à pilha de compra na próxima mão. Caixa de ~60 px.
  ///
  /// In pt, this message translates to:
  /// **'Embaralha na próxima mão'**
  String get hudReshuffle;

  /// Corrente de cartas da mesma família em andamento.
  ///
  /// In pt, this message translates to:
  /// **'Corrente {family} x{count}'**
  String hudChain(String family, int count);

  /// No lugar da mão vazia (caixa de 112x54 px). CARGA é o rótulo de hudGauge.
  ///
  /// In pt, this message translates to:
  /// **'MÃO VAZIA\nnova mão quando a CARGA encher'**
  String get hudEmptyHand;

  /// Relíquia Pasta Ordenada: escolha das 2 próximas cartas.
  ///
  /// In pt, this message translates to:
  /// **'Toque numa carta para mandá-la ao fundo do deck'**
  String get hudPeekHint;

  /// No description provided for @hudKeepOrder.
  ///
  /// In pt, this message translates to:
  /// **'Manter ordem'**
  String get hudKeepOrder;

  /// Patente da carreira: a inicial.
  ///
  /// In pt, this message translates to:
  /// **'Recruta'**
  String get rankRecruit;

  /// No description provided for @rankCorporal.
  ///
  /// In pt, this message translates to:
  /// **'Cabo'**
  String get rankCorporal;

  /// No description provided for @rankSergeant.
  ///
  /// In pt, this message translates to:
  /// **'Sargento'**
  String get rankSergeant;

  /// No description provided for @rankWarrantOfficer.
  ///
  /// In pt, this message translates to:
  /// **'Subtenente'**
  String get rankWarrantOfficer;

  /// No description provided for @rankLieutenant.
  ///
  /// In pt, this message translates to:
  /// **'Tenente'**
  String get rankLieutenant;

  /// No description provided for @rankCaptain.
  ///
  /// In pt, this message translates to:
  /// **'Capitã'**
  String get rankCaptain;

  /// No description provided for @rankMajor.
  ///
  /// In pt, this message translates to:
  /// **'Major'**
  String get rankMajor;

  /// No description provided for @rankColonel.
  ///
  /// In pt, this message translates to:
  /// **'Coronel'**
  String get rankColonel;

  /// No description provided for @rankInspector.
  ///
  /// In pt, this message translates to:
  /// **'Inspetora'**
  String get rankInspector;

  /// No description provided for @rankCommissioner.
  ///
  /// In pt, this message translates to:
  /// **'Comissária'**
  String get rankCommissioner;

  /// No description provided for @rankSuperintendent.
  ///
  /// In pt, this message translates to:
  /// **'Superintendente'**
  String get rankSuperintendent;

  /// No description provided for @rankCommander.
  ///
  /// In pt, this message translates to:
  /// **'Comandante'**
  String get rankCommander;

  /// Patente atual da carreira (fim de run).
  ///
  /// In pt, this message translates to:
  /// **'Patente: {rank}'**
  String careerRank(String rank);

  /// XP da carreira ganho na run.
  ///
  /// In pt, this message translates to:
  /// **'+{xp} XP'**
  String careerXpGain(int xp);

  /// Quanto falta para a próxima patente.
  ///
  /// In pt, this message translates to:
  /// **'{xp} XP para {rank}'**
  String careerToNext(int xp, String rank);

  /// Nível de progressão da carreira (posição da patente), na seleção de deck.
  ///
  /// In pt, this message translates to:
  /// **'NÍV. {level}'**
  String careerLevel(int level);

  /// Já está na última patente.
  ///
  /// In pt, this message translates to:
  /// **'Patente máxima'**
  String get careerMaxRank;

  /// Título da janela do fim de run quando uma patente nova foi alcançada, em maiúsculas.
  ///
  /// In pt, this message translates to:
  /// **'NOVA PATENTE: {rank}'**
  String careerNewRank(String rank);

  /// Explica o que a patente nova liberou.
  ///
  /// In pt, this message translates to:
  /// **'Novas cartas e relíquias entram nas próximas runs.'**
  String get careerUnlocked;

  /// Missão: concluir o Ato 1. Libera o deck Projétil.
  ///
  /// In pt, this message translates to:
  /// **'Batida Policial'**
  String get commendationFirstActName;

  /// No description provided for @commendationFirstActTask.
  ///
  /// In pt, this message translates to:
  /// **'conclua o Ato 1'**
  String get commendationFirstActTask;

  /// No description provided for @commendationEliteHunterName.
  ///
  /// In pt, this message translates to:
  /// **'Caçadora de Elites'**
  String get commendationEliteHunterName;

  /// No description provided for @commendationEliteHunterTask.
  ///
  /// In pt, this message translates to:
  /// **'derrote {count} elites numa run'**
  String commendationEliteHunterTask(int count);

  /// No description provided for @commendationCloseQuartersName.
  ///
  /// In pt, this message translates to:
  /// **'Mão Pesada'**
  String get commendationCloseQuartersName;

  /// No description provided for @commendationCloseQuartersTask.
  ///
  /// In pt, this message translates to:
  /// **'vença uma batalha só no Corpo-a-corpo'**
  String get commendationCloseQuartersTask;

  /// No description provided for @commendationHighVoltageName.
  ///
  /// In pt, this message translates to:
  /// **'Alta Voltagem'**
  String get commendationHighVoltageName;

  /// No description provided for @commendationHighVoltageTask.
  ///
  /// In pt, this message translates to:
  /// **'use {count} cartas de Energia'**
  String commendationHighVoltageTask(int count);

  /// No lugar da descrição de um deck bloqueado: a Missão que o libera e o progresso.
  ///
  /// In pt, this message translates to:
  /// **'BLOQUEADO · Missão {name}: {task} ({done}/{goal})'**
  String deckSelectLocked(String name, String task, int done, int goal);

  /// Título da janela do fim de run quando só missões foram cumpridas, em maiúsculas.
  ///
  /// In pt, this message translates to:
  /// **'MISSÃO CUMPRIDA'**
  String get careerNewCommendation;

  /// Uma missão cumprida na run e o deck que ela liberou.
  ///
  /// In pt, this message translates to:
  /// **'Missão {name}: deck {deck} liberado!'**
  String careerDeckUnlocked(String name, String deck);

  /// Sobre uma carta ou relíquia bloqueada no Compêndio: a patente que a libera.
  ///
  /// In pt, this message translates to:
  /// **'Patente {rank}'**
  String compendiumLockedRank(String rank);

  /// Nível de Ameaça 1.
  ///
  /// In pt, this message translates to:
  /// **'inimigos com +10% de HP'**
  String get threatMod1;

  /// No description provided for @threatMod2.
  ///
  /// In pt, this message translates to:
  /// **'começa com 10 de HP máximo a menos'**
  String get threatMod2;

  /// No description provided for @threatMod3.
  ///
  /// In pt, this message translates to:
  /// **'batalhas dão 25% menos Créditos'**
  String get threatMod3;

  /// No description provided for @threatMod4.
  ///
  /// In pt, this message translates to:
  /// **'você sofre 15% mais dano'**
  String get threatMod4;

  /// No description provided for @threatMod5.
  ///
  /// In pt, this message translates to:
  /// **'chefes com +20% de HP'**
  String get threatMod5;

  /// No description provided for @threatMod6.
  ///
  /// In pt, this message translates to:
  /// **'novo ato cura só 40% do HP perdido'**
  String get threatMod6;

  /// Seletor do Nível de Ameaça na seleção de deck.
  ///
  /// In pt, this message translates to:
  /// **'AMEAÇA {level}'**
  String deckSelectThreatLabel(int level);

  /// O que o Nível de Ameaça 1 adiciona.
  ///
  /// In pt, this message translates to:
  /// **'Ameaça {level}: {modifier}.'**
  String deckSelectThreat(int level, String modifier);

  /// O que um Nível de Ameaça acima de 1 adiciona, somado aos anteriores.
  ///
  /// In pt, this message translates to:
  /// **'Ameaça {level}: {modifier}, e tudo dos níveis abaixo.'**
  String deckSelectThreatAndBelow(int level, String modifier);

  /// Título da janela do fim de run quando só um Nível de Ameaça foi liberado.
  ///
  /// In pt, this message translates to:
  /// **'NOVA AMEAÇA'**
  String get careerNewThreatTitle;

  /// Vencer a run liberou um Nível de Ameaça.
  ///
  /// In pt, this message translates to:
  /// **'Ameaça {level} liberada!'**
  String careerThreatUnlocked(int level);

  /// Sobre uma carta bloqueada no Compêndio: o número da patente que a libera (1 a 12).
  ///
  /// In pt, this message translates to:
  /// **'Patente\n{level}'**
  String compendiumLockedShort(int level);

  /// Faixa ao tocar numa carta bloqueada no Compêndio.
  ///
  /// In pt, this message translates to:
  /// **'Liberada na patente {rank} ({xp} XP de carreira)'**
  String compendiumLockedHint(String rank, int xp);

  /// Configurações: liga e desliga o filtro de TV antiga (CRT) sobre todas as telas.
  ///
  /// In pt, this message translates to:
  /// **'CRT'**
  String get settingsCrt;

  /// Configurações: ligado, a próxima run começa com o tutorial de combate.
  ///
  /// In pt, this message translates to:
  /// **'Tutorial'**
  String get settingsTutorial;

  /// No description provided for @settingsTutorialOff.
  ///
  /// In pt, this message translates to:
  /// **'Desligado'**
  String get settingsTutorialOff;

  /// Tutorial: quem fala na caixa (o rádio da delegacia).
  ///
  /// In pt, this message translates to:
  /// **'> CENTRAL'**
  String get tutorialCentral;

  /// No description provided for @tutorialMove.
  ///
  /// In pt, this message translates to:
  /// **'*Deslize o dedo* em qualquer lugar para andar até o painel piscando.'**
  String get tutorialMove;

  /// No description provided for @tutorialMoveDrag.
  ///
  /// In pt, this message translates to:
  /// **'Agora *continue arrastando* sem soltar para andar várias casas.'**
  String get tutorialMoveDrag;

  /// Tutorial, jogando com teclado e mouse: o mesmo que tutorialMove.
  ///
  /// In pt, this message translates to:
  /// **'Use as *setas* ou *WASD* para andar até o painel piscando.'**
  String get tutorialMoveKeys;

  /// No description provided for @tutorialMoveDragKeys.
  ///
  /// In pt, this message translates to:
  /// **'Agora *segure a tecla* para andar várias casas seguidas.'**
  String get tutorialMoveDragKeys;

  /// No description provided for @tutorialAimKeys.
  ///
  /// In pt, this message translates to:
  /// **'Você atira sempre para a direita. Fique na *linha do capanga* e *clique* em *{card}*.'**
  String tutorialAimKeys(String card);

  /// No description provided for @tutorialHoldKeys.
  ///
  /// In pt, this message translates to:
  /// **'*Passe o mouse* sobre {card} para ler a carta. *Clique e solte em cima* para usar; solte fora para cancelar.'**
  String tutorialHoldKeys(String card);

  /// No description provided for @tutorialAim.
  ///
  /// In pt, this message translates to:
  /// **'Você atira sempre para a direita. Fique na *linha do capanga* e use *{card}*.'**
  String tutorialAim(String card);

  /// No description provided for @tutorialAimMiss.
  ///
  /// In pt, this message translates to:
  /// **'Errou! Alinhe-se com ele *antes* de usar a carta.'**
  String get tutorialAimMiss;

  /// No description provided for @tutorialHold.
  ///
  /// In pt, this message translates to:
  /// **'*Segure* {card} para ler a carta: a luta para. *Solte em cima* para usar.'**
  String tutorialHold(String card);

  /// No description provided for @tutorialEnergy.
  ///
  /// In pt, this message translates to:
  /// **'Você começa o jogo com *3 de Energia Máxima* a cada turno. Azul: custo. Vermelho: dano. Gaste sua Energia!'**
  String get tutorialEnergy;

  /// No description provided for @tutorialEnergyShort.
  ///
  /// In pt, this message translates to:
  /// **'*Falta Energia* para essa carta. Escolha outra.'**
  String get tutorialEnergyShort;

  /// No description provided for @tutorialEnergyLeft.
  ///
  /// In pt, this message translates to:
  /// **'Sobrou Energia, mas ela *não acumula*: cada turno novo traz sua ENERGIA MÁXIMA.'**
  String get tutorialEnergyLeft;

  /// No description provided for @tutorialEnergyDone.
  ///
  /// In pt, this message translates to:
  /// **'Isso! A Energia volta *cheia* a cada mão nova.'**
  String get tutorialEnergyDone;

  /// No description provided for @tutorialDodge.
  ///
  /// In pt, this message translates to:
  /// **'Painéis marcados em *BRANCO* e o *sinal* piscando: o tiro vai passar ali. Saia da linha!'**
  String get tutorialDodge;

  /// No description provided for @tutorialDodgeHit.
  ///
  /// In pt, this message translates to:
  /// **'Atingida! Fuja dos painéis marcados em *BRANCO* antes do tiro.'**
  String get tutorialDodgeHit;

  /// No description provided for @tutorialTurn.
  ///
  /// In pt, this message translates to:
  /// **'A *CARGA* enche a cada 10 s: a mão vai para o descarte e você compra *5 cartas*.'**
  String get tutorialTurn;

  /// No description provided for @tutorialTurnFreeze.
  ///
  /// In pt, this message translates to:
  /// **'Novo turno: a luta *congela* até você agir. Planeje, depois mova ou use uma carta.'**
  String get tutorialTurnFreeze;

  /// No description provided for @tutorialChain.
  ///
  /// In pt, this message translates to:
  /// **'Cartas da *mesma família* com até *2 s* entre elas formam uma *corrente*. Use as 3!'**
  String get tutorialChain;

  /// No description provided for @tutorialChainBroken.
  ///
  /// In pt, this message translates to:
  /// **'A corrente quebrou: no máximo *2 s* entre uma carta e outra. De novo!'**
  String get tutorialChainBroken;

  /// No description provided for @tutorialChainDone.
  ///
  /// In pt, this message translates to:
  /// **'Corrente de 3: dano *×1,5* e o alvo fica *Marcado*.'**
  String get tutorialChainDone;

  /// No description provided for @tutorialHook.
  ///
  /// In pt, this message translates to:
  /// **'*{card}* puxa o inimigo para perto e o atordoa. Alinhe-se e use!'**
  String tutorialHook(String card);

  /// No description provided for @tutorialBaton.
  ///
  /// In pt, this message translates to:
  /// **'Agora fique *na frente dele* e use a carta *{card}*.'**
  String tutorialBaton(String card);

  /// No description provided for @tutorialComboMiss.
  ///
  /// In pt, this message translates to:
  /// **'Não deu. De novo: primeiro *puxe*, depois *golpeie* de perto.'**
  String get tutorialComboMiss;

  /// No description provided for @tutorialGood.
  ///
  /// In pt, this message translates to:
  /// **'Muito bem!'**
  String get tutorialGood;

  /// No description provided for @tutorialFree.
  ///
  /// In pt, this message translates to:
  /// **'Treino concluído. Agora é com você: *derrote os capangas*!'**
  String get tutorialFree;

  /// No description provided for @tutorialSkip.
  ///
  /// In pt, this message translates to:
  /// **'Pular tutorial'**
  String get tutorialSkip;

  /// No description provided for @tutorialSkipTitle.
  ///
  /// In pt, this message translates to:
  /// **'Pular tutorial?'**
  String get tutorialSkipTitle;

  /// No description provided for @tutorialSkipBody.
  ///
  /// In pt, this message translates to:
  /// **'O resto da luta fica normal. Dá para rever nas Configurações.'**
  String get tutorialSkipBody;

  /// No description provided for @tutorialSkipConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Pular'**
  String get tutorialSkipConfirm;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
