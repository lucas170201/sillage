# Mettre Sillage sur TestFlight (iPhone) — guide débutant

Objectif : installer **Sillage** sur ton **iPhone 16** via TestFlight, le plus vite possible, avec ton **Mac mini M2 8 Go**.

> Tu ne peux pas faire TestFlight depuis Windows/Linux. Le Mac est obligatoire pour builder iOS.

---

## Vue d’ensemble (ordre réel)

1. S’inscrire au **Apple Developer Program** (payant) ← souvent le plus long
2. Créer l’app dans **App Store Connect**
3. Sur le Mac : installer outils + builder l’IPA
4. Uploader le build
5. Activer **TestFlight Internal Testing**
6. Installer TestFlight sur l’iPhone et ouvrir Sillage

---

## Étape 0 — Compte Apple Developer (bloquant)

1. Va sur https://developer.apple.com/programs/enroll/
2. Connecte-toi avec ton Apple ID
3. Paie l’abonnement (**99 USD / an**)
4. Attends l’activation (parfois immédiat, parfois **24–48 h**)

Sans ça, TestFlight est impossible.

Pendant l’attente, tu peux déjà préparer le Mac (étape 2).

---

## Étape 1 — App Store Connect (créer la fiche app)

Quand le compte Developer est actif :

1. Ouvre https://appstoreconnect.apple.com
2. **My Apps** → **+** → **New App**
3. Remplis :
   - **Platforms** : iOS
   - **Name** : `Sillage` (si pris, `Sillage Journal`)
   - **Primary Language** : French ou English
   - **Bundle ID** : crée `app.sillage.sillage` (même valeur que le projet)
   - **SKU** : `sillage-ios` (interne, libre)
4. Crée l’app

### Bundle ID (si pas encore créé)

1. https://developer.apple.com/account/resources/identifiers/list
2. **+** → **App IDs** → **App**
3. Description : `Sillage`
4. Bundle ID : **Explicit** → `app.sillage.sillage`
5. Capabilities : rien de spécial pour le MVP (pas de Push, pas de Sign in with Apple)
6. Register

---

## Étape 2 — Préparer le Mac mini (une seule fois)

### 2.1 Installer les outils

1. App Store → installe **Xcode** (gros téléchargement)
2. Ouvre Xcode une fois → accepte la licence → laisse installer les composants
3. Terminal :

```bash
sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -license accept
xcodebuild -runFirstLaunch
```

4. Installe Flutter : https://docs.flutter.dev/get-started/install/macos  
   Puis :

```bash
flutter doctor
```

Tu veux au minimum : **Xcode ✓** et **CocoaPods** OK.

Si CocoaPods manque :

```bash
sudo gem install cocoapods
```

### 2.2 Astuce RAM 8 Go (important)

Pendant le build, **ferme** :
- Chrome (beaucoup d’onglets)
- Slack / Discord
- Simulateur iOS
- Autres apps lourdes

Sinon Xcode/Flutter peuvent swapper et devenir très lents.

### 2.3 Récupérer le code

```bash
git clone https://github.com/lucas170201/sillage.git
cd sillage
git checkout cursor/pw-catalogue-1146   # ou main après merge
flutter pub get
cd ios && pod install && cd ..
```

### 2.4 Signing dans Xcode (1re fois)

```bash
open ios/Runner.xcworkspace
```

Dans Xcode :
1. Sélectionne **Runner** (projet à gauche)
2. Cible **Runner** → onglet **Signing & Capabilities**
3. Coche **Automatically manage signing**
4. **Team** = ton équipe Apple Developer
5. Vérifie Bundle Identifier = `app.sillage.sillage`

Branche ton iPhone une fois en USB et laisse Xcode enregistrer l’appareil (utile aussi hors TestFlight).

---

## Étape 3 — Builder pour TestFlight

Dans le dossier du projet, sur le Mac :

```bash
chmod +x tool/build_ios_testflight.sh
./tool/build_ios_testflight.sh
```

Ou à la main :

```bash
flutter build ipa --release --build-name=0.1.0 --build-number=1
```

Le fichier `.ipa` sera dans `build/ios/ipa/`.

Si le build échoue par manque de mémoire : redémarre le Mac, ne garde que Terminal + le build, réessaie.

---

## Étape 4 — Uploader le build

### Option A — Transporter (la plus simple)

1. Mac App Store → installe **Transporter**
2. Glisse le fichier `.ipa` dedans
3. Deliver / Deliver All
4. Attends “Uploaded”

### Option B — Xcode Organizer

1. Xcode → **Window** → **Organizer**
2. **Distribute App** → App Store Connect → Upload

Après upload, App Store Connect met souvent **5–30 minutes** (parfois plus) pour “Processing”.

---

## Étape 5 — Activer TestFlight (test interne = le plus rapide)

1. App Store Connect → ton app **Sillage** → onglet **TestFlight**
2. Quand le build apparaît (après Processing) :
   - Réponds aux questions d’export compliance si demandé  
     (avec `ITSAppUsesNonExemptEncryption=false` dans le projet, souvent déjà OK)
3. **Internal Testing**
   - Crée un groupe (ex. `Core`)
   - Ajoute-toi comme testeur (même Apple ID)
   - Ajoute le build au groupe

**Internal Testing** : disponible dès que tu es dans l’équipe Developer, **sans review externe**. C’est la voie la plus rapide.

**External Testing** : review Apple (plus long) — inutile pour ton premier test perso.

---

## Étape 6 — Sur l’iPhone 16

1. App Store → installe **TestFlight**
2. Connecte-toi avec le **même Apple ID** que le compte Developer / testeur
3. Ouvre TestFlight → **Sillage** → **Install**
4. Ouvre Sillage, valide 18+, teste Substances / Journal

---

## Checklist “au plus vite”

| Étape | Toi | Bloquant ? |
| --- | --- | --- |
| Payer Apple Developer | Oui | Oui |
| Attendre activation | Oui | Oui |
| Créer Bundle ID + app ASC | Oui | Oui |
| Installer Xcode + Flutter | Oui | Oui |
| `./tool/build_ios_testflight.sh` | Oui | Oui |
| Upload Transporter | Oui | Oui |
| Internal Testing | Oui | Non (rapide) |
| Installer via TestFlight | Oui | Non |

---

## Privacy / App Store (réponses utiles)

Pour Sillage MVP :

- **Données collectées** : Non (journal local)
- **Tracking** : Non
- **Compte utilisateur** : Non
- Contenu : harm reduction / journal — **pas** d’encouragement à consommer
- Âge : 18+

Prépare une courte **Privacy Policy** URL (page GitHub Pages ou Notion publique) — App Store Connect la demandera avant une publication store ; pour **Internal TestFlight** ce n’est souvent pas bloquant tout de suite, mais autant l’avoir.

---

## Si quelque chose casse

- **Signing error** : rouvre Xcode, re-sélectionne la Team, Clean Build Folder
- **Pod error** : `cd ios && pod repo update && pod install`
- **Processing forever** : attends 1 h, vérifie l’email Apple ; parfois il faut un nouveau build number
- **Pas de build dans TestFlight** : le numéro de build (`CFBundleVersion`) doit être **plus grand** à chaque upload

---

## Ce que l’agent Cursor a déjà préparé dans le repo

- Bundle ID : `app.sillage.sillage`
- Nom affiché : `Sillage`
- `ITSAppUsesNonExemptEncryption=false` (Info.plist)
- `ios/ExportOptions.plist` pour upload App Store Connect
- Script `tool/build_ios_testflight.sh`
