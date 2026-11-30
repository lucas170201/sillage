# Sillage sur iPhone — guide débutant absolu (Mac mini)

Ce guide suppose que tu n’as **jamais** utilisé Terminal, Xcode ou Flutter.
Tu as : **Mac mini M2 8 Go**, **iPhone 16**, comptes **Apple Developer** et **Google Play** déjà payés.

On fait **d’abord l’iPhone (TestFlight)**. Android ensuite.

---

## Vocabulaire ultra simple

| Mot | Signification |
| --- | --- |
| **Terminal** | Une app Mac où tu tapes des commandes (comme un chat avec l’ordinateur) |
| **Flutter** | L’outil qui fabrique l’app Sillage |
| **Xcode** | L’outil Apple obligatoire pour les apps iPhone |
| **Build** | Fabrication du fichier installable |
| **IPA** | Le fichier de l’app iPhone (comme un .exe, mais pour iOS) |
| **TestFlight** | L’app Apple pour installer des versions de test |
| **Bundle ID** | L’identifiant unique de l’app : `app.sillage.sillage` |
| **Signing** | Signature numérique : prouve que c’est bien toi qui publies |

---

## Avant de commencer (checklist)

- [ ] Mac mini allumé, connecté à Internet
- [ ] Tu connais le mot de passe administrateur du Mac
- [ ] Apple Developer **actif** (mail de confirmation reçu)
- [ ] iPhone 16 à côté (câble USB-C utile plus tard)
- [ ] **Ferme** Chrome, Slack, Discord, etc. (8 Go de RAM = serré)

---

# PARTIE A — Installer les outils sur le Mac (une seule fois)

## A1. Installer Xcode

1. Ouvre l’**App Store** (icône bleue)
2. Cherche **Xcode**
3. Clique **Obtenir** / **Installer**
4. Attends (c’est **gros**, souvent plusieurs Go — peut prendre longtemps)
5. Quand c’est fini, ouvre **Xcode** une fois
6. Accepte la licence si demandé
7. Laisse installer les composants supplémentaires
8. Quand Xcode affiche la fenêtre d’accueil, tu peux le quitter

## A2. Préparer Xcode en ligne de commande

1. Ouvre **Spotlight** : touche `Cmd + Espace`
2. Tape `Terminal` → Entrée
3. Une fenêtre noire/blanche s’ouvre = le Terminal
4. Copie-colle **une commande à la fois**, puis Entrée :

```bash
sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
```

- Il demande ton **mot de passe Mac**
- Quand tu tapes le mot de passe, **rien ne s’affiche** (normal)
- Entrée

Puis :

```bash
sudo xcodebuild -license accept
```

Puis :

```bash
xcodebuild -runFirstLaunch
```

Attends la fin sans fermer le Terminal.

## A3. Installer Flutter

1. Sur ton Mac, ouvre Safari
2. Va sur : https://docs.flutter.dev/get-started/install/macos/mobile-ios
3. Suis la section d’installation officielle **macOS → iOS**
   - En pratique : télécharger le SDK Flutter, le dézipper, l’ajouter au PATH

### Méthode simple recommandée (si tu es perdu)

Dans le Terminal :

```bash
git --version
```

Si Git n’est pas installé, le Mac te proposera les **Command Line Tools** → Accepte → Installe.

Puis :

```bash
cd ~
git clone https://github.com/flutter/flutter.git -b stable --depth 1
```

Ajoute Flutter au PATH (pour zsh, le shell par défaut sur Mac récent) :

```bash
echo 'export PATH="$HOME/flutter/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

Vérifie :

```bash
flutter --version
flutter doctor
```

### Comprendre `flutter doctor`

Tu verras des coches :
- **Xcode** doit être OK (ou presque)
- S’il dit d’installer CocoaPods :

```bash
sudo gem install cocoapods
```

Puis reteste :

```bash
flutter doctor
```

Tu n’as **pas** besoin que tout soit parfait (Chrome/Android peuvent être en warning).  
Pour TestFlight, le plus important = **Xcode OK**.

---

# PARTIE B — Télécharger le code Sillage

Dans le Terminal :

```bash
cd ~
mkdir -p Dev
cd Dev
git clone https://github.com/lucas170201/sillage.git
cd sillage
git checkout cursor/pw-catalogue-1146
flutter pub get
```

### Que font ces commandes ?

- `mkdir -p Dev` : crée un dossier `Dev` dans ton dossier utilisateur
- `git clone ...` : télécharge le projet depuis GitHub
- `git checkout ...` : prend la branche qui contient le catalogue + docs TestFlight
- `flutter pub get` : télécharge les dépendances du projet

Puis installe les libs iOS :

```bash
cd ios
pod install
cd ..
```

Si `pod` est introuvable :

```bash
sudo gem install cocoapods
cd ~/Dev/sillage/ios
pod install
cd ..
```

---

# PARTIE C — Créer l’app côté Apple (site web)

Fais ça dans Safari (pas dans le Terminal).

## C1. Créer le Bundle ID

1. Va sur : https://developer.apple.com/account/resources/identifiers/list
2. Connecte-toi avec le même Apple ID que Developer
3. Clique le bouton **+**
4. Choisis **App IDs** → Continue
5. Choisis **App** → Continue
6. **Description** : `Sillage`
7. **Bundle ID** : choisis **Explicit**
8. Écris exactement : `app.sillage.sillage`
9. Pas besoin de cocher des Capabilities spéciales pour le MVP
10. Continue → Register

## C2. Créer l’app dans App Store Connect

1. Va sur : https://appstoreconnect.apple.com
2. Clique **My Apps** / **Mes apps**
3. Clique **+** → **New App**
4. Remplis :
   - Platforms : **iOS**
   - Name : `Sillage` (si pris : `Sillage Journal`)
   - Primary Language : French (ou English)
   - Bundle ID : sélectionne `app.sillage.sillage`
   - SKU : `sillage-ios` (interne, libre)
5. Crée

Tu as maintenant une “fiche” vide qui attend un build.

---

# PARTIE D — Signature dans Xcode (relier ton compte au projet)

1. Dans le Terminal :

```bash
cd ~/Dev/sillage
open ios/Runner.xcworkspace
```

> Important : ouvre bien **`Runner.xcworkspace`**, pas `Runner.xcodeproj`.

2. Xcode s’ouvre
3. À gauche, clique sur l’icône bleue **Runner** (tout en haut de la liste des fichiers)
4. Au milieu, sous **TARGETS**, clique **Runner**
5. Onglet **Signing & Capabilities**
6. Coche **Automatically manage signing**
7. **Team** : choisis ton équipe Apple Developer (ton nom)
8. Vérifie **Bundle Identifier** = `app.sillage.sillage`
9. S’il y a une erreur rouge : clique dessus, souvent “Try Again” / “Revoke and request” suffit

Laisse Xcode ouvert ou ferme-le : ce n’est plus nécessaire pour lancer le script de build.

---

# PARTIE E — Construire l’app (fabriquer le fichier IPA)

1. **Ferme Chrome et les apps lourdes**
2. Terminal :

```bash
cd ~/Dev/sillage
chmod +x tool/build_ios_testflight.sh
./tool/build_ios_testflight.sh
```

3. Attends (peut prendre **10–30+ minutes** la première fois)
4. Si succès, un fichier `.ipa` apparaît dans :

```text
~/Dev/sillage/build/ios/ipa/
```

Pour le voir dans le Finder :

```bash
open ~/Dev/sillage/build/ios/ipa/
```

### Si ça plante

- Redémarre le Mac, ne rouvre que Terminal, relance le script
- Erreur de signature → refais la Partie D
- Erreur CocoaPods → `cd ~/Dev/sillage/ios && pod install && cd ..`

Copie le message d’erreur complet et envoie-le (on le lira ensemble).

---

# PARTIE F — Envoyer le build à Apple (Transporter)

1. App Store → installe **Transporter**
2. Ouvre Transporter
3. Connecte-toi avec ton Apple ID Developer
4. Glisse le fichier `.ipa` dans Transporter
5. Clique **Deliver**
6. Attends “Uploaded” / succès

Ensuite, sur App Store Connect, le build passe en **Processing** (5–30 min, parfois plus).

---

# PARTIE G — Activer TestFlight (test interne)

1. https://appstoreconnect.apple.com → ton app **Sillage**
2. Onglet **TestFlight**
3. Attends que le build apparaisse (status Ready to Submit / Ready to Test)
4. Réponds à la question **Export Compliance** si demandée  
   → en général : chiffrement exempté / seulement HTTPS (déjà préparé dans le projet)
5. À gauche : **Internal Testing**
6. Crée un groupe (ex. `Moi`)
7. Ajoute ton Apple ID comme testeur
8. Ajoute le build au groupe

---

# PARTIE H — Installer sur l’iPhone 16

1. Sur l’iPhone : App Store → installe **TestFlight**
2. Connecte-toi avec le **même Apple ID**
3. Ouvre TestFlight
4. Tu dois voir **Sillage**
5. Tape **Installer**
6. Ouvre Sillage
7. Coche 18+ → Continuer
8. Explore Journal / Substances / Réglages

---

## Où tu en es — coche au fur et à mesure

- [ ] A — Xcode installé
- [ ] A — Flutter installé (`flutter doctor` OK pour Xcode)
- [ ] B — Projet cloné (`~/Dev/sillage`)
- [ ] C — Bundle ID + app App Store Connect créés
- [ ] D — Signing Xcode OK (plus d’erreur rouge)
- [ ] E — Script de build réussi (fichier `.ipa` visible)
- [ ] F — Upload Transporter OK
- [ ] G — Build visible dans TestFlight Internal
- [ ] H — App installée sur iPhone 16

---

## Après iPhone : Android (rappel court)

Google Play (compte perso) demande souvent un **closed test** avant la prod publique.  
Pour toi d’abord : **Internal testing** suffit pour tester sur un Android.  
On fera un guide aussi détaillé dès que TestFlight marche.

---

## En cas de blocage

Envoie **exactement** :
1. La lettre de l’étape (A–H)
2. La capture d’écran
3. Ou le texte d’erreur du Terminal (copier-coller)

On débloquera point par point.
