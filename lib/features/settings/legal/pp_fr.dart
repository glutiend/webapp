// Copyright (c) 2026 Emanuele Ciotola. All Rights Reserved.
// PROJECT: GlutiEnd — See LICENSE file in root for terms.

const String ppFr = r'''
## Politique de Confidentialité de GlutiEnd

**Version :** 2.0
**Date d'entrée en vigueur :** 23 décembre 2026
**Date de dernière mise à jour :** 23 décembre 2026

---

La présente Politique de Confidentialité décrit les modalités de traitement des données à caractère personnel effectué par le biais de l'application mobile et web **GlutiEnd**, développée conformément au **Règlement (UE) 2016/679 (RGPD)**, au **Code italien en matière de protection des données personnelles (D.Lgs. 196/2003, tel que modifié par le D.Lgs. 101/2018)** ainsi qu'aux lignes directrices et décisions applicables de l'Autorité italienne de protection des données (*Garante*) et du Comité européen de la protection des données (CEPD/EDPB).

---

# Finalité de l'application

GlutiEnd est une application permettant aux utilisateurs de consulter des informations relatives aux produits alimentaires en scannant les codes-barres, avec une attention particulière aux besoins des personnes atteintes de maladie cœliaque ou d'intolérance au lactose.

L'application permet également aux utilisateurs de configurer des préférences alimentaires spécifiques, de recevoir des indications basées sur des filtres informatifs prédéfinis, de télécharger des catalogues locaux pour une utilisation hors ligne, de participer à la communauté interne par le partage de signalements sur les produits et, pour les utilisateurs authentifiés, de contribuer à la base de données publique collaborative **Open Food Facts** ([https://world.openfoodfacts.org](https://world.openfoodfacts.org)).

**Sources de données et licences d'Open Food Facts**

GlutiEnd consulte les données sur les produits alimentaires et permet l'envoi de nouvelles contributions au projet **Open Food Facts**, association française à but non lucratif (*Loi 1901*), qui met ses contenus à disposition sous trois licences ouvertes distinctes :

* **Open Database License (ODbL 1.0)** pour la base de données dans son ensemble (avec obligations d'attribution et de partage à l'identique, *Share-Alike*) ;
* **Database Contents License (DbCL 1.0)** pour les contenus textuels et structurés individuels de la base de données ;
* **Creative Commons Attribution-ShareAlike 3.0 (CC BY-SA 3.0)** pour les photographies de produits soumises par les contributeurs.

**Important – Limitation de responsabilité**

Les informations fournies par GlutiEnd ont exclusivement une finalité informative et d'assistance à l'utilisateur.

L'application **ne constitue pas un dispositif médical**, **ne fournit pas de conseils médicaux**, **n'a aucune valeur diagnostique ou thérapeutique** et **ne produit aucun effet ni évaluation ayant une valeur juridique**.

Les informations affichées ne remplacent en aucun cas :

* l'avis d'un médecin ou d'un autre professionnel de santé qualifié ;
* la consultation des étiquettes officielles des produits alimentaires ;
* les informations fournies directement par le fabricant.

Les évaluations générées par l'application reposent exclusivement sur les données disponibles dans la base de données (provenant d'Open Food Facts et des signalements de la communauté) et sur les paramètres configurés par l'utilisateur, et peuvent ne pas refléter les modifications de composition des produits, les mises à jour de recettes par les fabricants, les erreurs de saisie collaborative ou les informations indisponibles.

L'utilisateur est toujours tenu de vérifier de manière autonome la composition et l'étiquetage des produits avant consommation.

---

# 1. Responsable du Traitement

Le Responsable du Traitement des données à caractère personnel est :

**Emanuele Ciotola**

E-mail :
**supporto-glutiend@googlegroups.com**

Pour toute demande relative au traitement des données personnelles ou à l'exercice des droits prévus par le RGPD et la réglementation italienne en matière de protection des données, il est possible de contacter le Responsable à l'adresse susmentionnée.

---

# 2. Types de données traitées

L'application traite exclusivement les données nécessaires à son fonctionnement, à la sécurité technique et à la fourniture des fonctionnalités proposées, conformément au principe de minimisation des données (art. 5, par. 1, point c du RGPD).

## 2.1 Utilisateurs anonymes

Lorsque GlutiEnd est utilisée sans connexion, les données personnelles de l'utilisateur et les préférences configurées restent exclusivement sur l'appareil et sont stockées localement via **SharedPreferences** (ou *LocalStorage* sur le Web).

Celles-ci comprennent :

* l'historique des scans ;
* les paramètres de l'application et la préférence du catalogue hors ligne ;
* les préférences relatives aux fonctionnalités alimentaires et de santé sélectionnées par l'utilisateur.

Ces données personnelles **ne sont pas transmises aux serveurs du Responsable**.

Les utilisateurs anonymes **ne peuvent pas** soumettre de nouveaux produits ni téléverser de photographies vers Open Food Facts via l'application ; ils peuvent uniquement consulter les produits, utiliser les fonctions locales/hors ligne et consulter, envoyer ou voter sur des signalements textuels internes à la communauté (associés au seul `uid` technique de session anonyme sur Cloud Firestore et soumis à des mesures techniques de protection anti-spam).

Les signalements publiés dans la communauté peuvent contenir exclusivement :

* des informations relatives à l'aliment ou au produit signalé ;
* d'éventuelles notes saisies par l'utilisateur ;
* le motif du signalement.

L'identité de l'utilisateur effectuant le signalement, y compris **nom, prénom, adresse e-mail ou autres données identifiantes**, **n'est jamais rendue publique ni associée de manière visible au signalement en aucune circonstance**.

Les signalements effectués par d'autres utilisateurs peuvent également être consultés par les utilisateurs de l'application indépendamment de leur authentification.

---

## 2.2 Utilisateurs authentifiés

L'utilisateur peut s'authentifier via **Firebase Authentication** à l'aide d'un compte :

* Google ;
* Facebook.

À la suite de l'authentification, les données nécessaires à l'identification de l'utilisateur sont récupérées auprès du fournisseur, pouvant inclure :

* prénom ;
* nom ;
* adresse e-mail ;
* numéro de téléphone, lorsqu'il est disponible ou associé au profil utilisé pour l'authentification.

Un identifiant unique d'utilisateur (**User ID / `uid`**) est associé à ces informations.

GlutiEnd n'accède pas aux identifiants d'authentification de l'utilisateur, tels que les mots de passe ou outils équivalents, et ne traite pas ces informations.

Seuls les utilisateurs authentifiés peuvent bénéficier de la synchronisation cloud entre plusieurs appareils, de la gestion du compte et de la fonctionnalité de contribution de nouveaux produits et photographies vers Open Food Facts.

---

## 2.3 Données stockées dans la base de données cloud

Pour les utilisateurs authentifiés, les données suivantes sont stockées sur **Cloud Firestore**, associées à l'identifiant de l'utilisateur (`uid`) :

* historique des scans ;
* liste des signalements envoyés ;
* votes exprimés sur les signalements de la communauté et métadonnées techniques minimales nécessaires au fonctionnement des règles de sécurité et aux mesures anti-spam ;
* paramètres relatifs aux préférences alimentaires :
  * Avertissement Additifs ;
  * Filtre Strict de Contamination Croisée ;
  * Intolérance au Lactose ;
  * éventuels paramètres relatifs aux alertes sur les contaminations ;
* préférence relative au *tier* de la base de données hors ligne sélectionnée (lorsqu'elle est synchronisée sur le compte) ;
* langue sélectionnée ;
* thème graphique choisi ;
* références techniques relatives à l'acceptation de la version en vigueur des documents juridiques (Conditions d'Utilisation et Politique de Confidentialité).

Les données identifiantes obtenues via l'authentification (prénom, nom, adresse e-mail et, le cas échéant, numéro de téléphone disponible) sont utilisées exclusivement pour :

* permettre la gestion du compte ;
* associer correctement les données de l'utilisateur à son profil ;
* vérifier l'identité et les autorisations de l'utilisateur lors de l'accès aux services cloud et aux contributions ;
* fournir les fonctionnalités réservées aux utilisateurs authentifiés.

---

## 2.4 Cookies et Technologies de Stockage Local

GlutiEnd (tant dans sa version Web App qu'en tant qu'application Mobile) n'utilise pas de cookies de profilage, d'outils de suivi publicitaire ni de systèmes d'analyse tiers gérés par le Responsable.

L'application utilise exclusivement des technologies de stockage local strictement nécessaires (telles que *SharedPreferences* sur appareils mobiles et *LocalStorage / cookies techniques* sur navigateur) dans le seul but de :

* maintenir la session utilisateur active de manière sécurisée via Firebase Authentication ;
* mémoriser localement les préférences de l'utilisateur (p. ex. langue, thème graphique, tier hors ligne) et la confirmation d'acceptation de la version en vigueur des documents juridiques.

S'agissant exclusivement d'outils techniques indispensables à la fourniture du service demandé par l'utilisateur, conformément à la Directive ePrivacy, à l'art. 122 du D.Lgs. 196/2003 et aux décisions du Garante italien, le consentement préalable de l'utilisateur n'est pas requis pour leur utilisation. L'utilisateur est informé de leur présence par la présente Politique de Confidentialité, sans nécessité de bandeau cookies ni de documents séparés.

Les données stockées localement restent sur l'appareil de l'utilisateur jusqu'à leur suppression ou la désinstallation de l'application.

---

## 2.5 Base de données locale pour une utilisation hors ligne

GlutiEnd permet à l'utilisateur de télécharger sur son appareil une copie locale de données relatives aux produits alimentaires afin de permettre la consultation et le scan des produits même en l'absence de connexion Internet.

Les paquets de base de données hors ligne (**`gluten_free`**, **`euro_core`**, **`america_core`**, **`global_top`**) sont générés à partir des *dumps* publics d'**Open Food Facts** (distribués sous licence **ODbL 1.0**) et sont téléchargés via **GitHub Releases** (sur la version Web via le proxy **Cloudflare Workers** pour des raisons techniques de routage et de sécurité CORS).

La base de données hors ligne :

* contient exclusivement des informations relatives aux produits alimentaires et **ne contient aucune donnée personnelle de l'utilisateur** ;
* peut être mise à jour ou supprimée séparément depuis les Paramètres de l'application (tandis que la simple purge du cache préserve les produits enregistrés dans l'historique de l'utilisateur) ;
* constitue une copie statique mise à jour au moment de sa publication et peut donc ne pas refléter les modifications ou mises à jour ultérieures présentes en ligne ;
* n'associe pas automatiquement les produits consultés hors ligne au profil personnel de l'utilisateur et ne les utilise pas pour créer des profils comportementaux.

Lorsque la connexion Internet est rétablie (et dans le respect des préférences réseau de l'utilisateur), l'application peut effectuer une **vérification et synchronisation automatique en arrière-plan** des informations relatives aux produits scannés hors ligne, y compris la gestion d'éventuels marqueurs de suppression ou d'obsolescence (*« tombstones »*) pour les produits qui ne sont plus présents ou plus à jour.

---

## 2.6 Données traitées pour la contribution de produits via Cloudflare Workers et KV

Lorsqu'un utilisateur authentifié choisit volontairement de soumettre un nouveau produit ou ses photographies à **Open Food Facts** via la fonctionnalité dédiée de GlutiEnd, le flux de données s'effectue comme suit :

1. L'appareil de l'utilisateur transmet le **Firebase ID Token**, les données structurées du produit et les photographies compressées sélectionnées au proxy edge **Cloudflare Workers (`glutiend-off-proxy`)** ;
2. Le Worker vérifie cryptographiquement la validité du Firebase ID Token via Firebase et lit l'identifiant unique de l'utilisateur (**`uid`**) ;
3. **Pseudonymisation envers Open Food Facts :** aucune donnée identifiante en clair (`prénom`, `nom`, `e-mail`, numéro de téléphone ou `uid` Firebase) n'est transmise à Open Food Facts. Le Worker calcule un identifiant cryptographique salé (**`app_uuid = SHA256(uid + salt)`**) et envoie la contribution à Open Food Facts à l'aide du compte applicatif dédié de GlutiEnd (**`OFF_USER_ID`**) ;
4. **Stockage technique sur Cloudflare KV :** afin de garantir la sécurité du service et prévenir les abus, les clés techniques suivantes associées à l'`uid` de l'utilisateur sont stockées sur **Cloudflare KV** :
   * clé **`rl:<uid>:<date>`**, utilisée pour appliquer la limite quotidienne maximale de **10 envois/jour** par utilisateur ;
   * clé **`ban:<uid>`**, le cas échéant, enregistrée uniquement si l'utilisateur est suspendu de la fonction de contribution pour abus, spam ou violation des Conditions d'Utilisation.

**Qualification juridique du hachage salé (`SHA256(uid + salt)`)**

L'identifiant `app_uuid = SHA256(uid + salt)` constitue une **donnée à caractère personnel pseudonymisée au sens de l'art. 4, point 5, du RGPD du côté du Responsable** — et **non** une donnée strictement anonyme — puisque le Responsable connaît la clé/*salt* utilisée et peut potentiellement réassocier cet identifiant à l'`uid` d'origine et donc au profil de l'utilisateur authentifié. Le recours au hachage salé est adopté comme mesure de minimisation et de sécurité afin d'éviter que les données identifiantes réelles de l'utilisateur soient communiquées à Open Food Facts ou exposées publiquement.

---

## 2.7 Distinction entre traitement local sur l'appareil et transmissions vers des tiers

Afin de garantir une transparence maximale sur les flux d'informations, une distinction rigoureuse est opérée entre les opérations exécutées exclusivement sur l'appareil et les transmissions vers des infrastructures ou entités tierces :

* **Traitement exclusivement local (sur l'appareil) :**
  * capture et décodage des codes-barres via la caméra ;
  * recadrage en perspective, redimensionnement et compression JPEG des photographies avant tout envoi confirmé ;
  * reconnaissance optique de caractères (**OCR local / on-device**) sur les textes des étiquettes via `google_mlkit_text_recognition` sur Android et iOS (fonction désactivée sur le Web), avec suppression immédiate du fichier temporaire traité et sans aucun envoi de l'image ou du texte vers des services OCR cloud ;
  * stockage local via *SharedPreferences* / *LocalStorage* pour les utilisateurs anonymes et cache/préférences techniques ;
  * interrogation de la base de données SQLite hors ligne déjà téléchargée sur l'appareil ;
  * lecture du thème système et détection initiale de la langue de l'appareil.
* **Transmissions vers des fournisseurs et des tiers :**
  * **Google Ireland Limited (Firebase Authentication et Cloud Firestore) :** gestion du compte, de la session et de la synchronisation cloud pour les utilisateurs authentifiés, signalements internes, votes et mesures anti-spam ;
  * **Meta Platforms Ireland Limited / Google Ireland Limited (Social Login) :** vérification des identifiants d'authentification en qualité de Responsables autonomes (uniquement lors de la connexion choisie par l'utilisateur) ;
  * **Cloudflare, Inc. (Cloudflare Workers et KV) :** vérification cryptographique du token, routage technique vers Open Food Facts et GitHub Releases (sur le Web), application des limites d'envoi (`rl:<uid>:<date>`) et d'éventuelles suspensions (`ban:<uid>`), transmission en transit des contributions de produits et photographies confirmées par l'utilisateur ;
  * **GitHub, Inc. (GitHub Pages et GitHub Releases) :** diffusion statique de la Web App et des paquets SQLite des bases de données hors ligne (avec collecte des seules métadonnées techniques de connexion) ;
  * **Open Food Facts :** consultation des données produits et réception volontaire des nouveaux produits et photographies compressées publiés par l'utilisateur authentifié (avec `app_uuid` pseudonymisé et compte applicatif `OFF_USER_ID`, sans PII en clair) ;
  * **Google ML Kit SDK (Android/iOS) :** aucune transmission d'images ni de texte OCR ; le SDK peut transmettre à Google uniquement des métriques techniques de diagnostic et d'erreur comme précisé aux §§ 8 et 14.7.

---

# 3. Catégories particulières de données personnelles (Art. 9 RGPD)

GlutiEnd permet à l'utilisateur de configurer des préférences personnelles spécifiques destinées à la consultation d'informations sur les produits alimentaires. Ces paramètres peuvent refléter l'état de santé ou des besoins alimentaires particuliers de l'utilisateur et peuvent donc constituer des **catégories particulières de données à caractère personnel** au sens de l'**art. 9 du Règlement (UE) 2016/679 (RGPD)**.

Les paramètres disponibles dans l'application sont les suivants :

* **Avertissement Additifs** : génère un avertissement en présence d'ingrédients tels que des amidons modifiés ou des arômes dont l'origine n'est pas précisée, afin que l'utilisateur puisse effectuer des vérifications supplémentaires.
* **Filtre Strict de Contamination Croisée** : considère comme **« Interdit »** tout aliment dont l'étiquette mentionne **« peut contenir des traces de gluten »** ou toute formulation équivalente relative à une possible contamination par le gluten.
* **Intolérance au Lactose** : vérifie la présence d'ingrédients tels que le lactose, le beurre, le lait en poudre ou le lactosérum, en signalant leur présence éventuelle selon les fonctionnalités de l'application.

Lors du **premier lancement de l'application**, seules les options de précaution génériques suivantes sont activées par défaut :

* Avertissement Additifs ;
* Filtre Strict de Contamination Croisée.

L'option **Intolérance au Lactose** est initialement désactivée et peut être activée par l'utilisateur à tout moment.

Le traitement de ces informations en tant que préférence personnalisée liée à l'état de santé intervient **exclusivement avec le consentement explicite de l'utilisateur**, conformément à l'**art. 9, paragraphe 2, point a) du RGPD**.

L'utilisateur est libre de modifier, activer ou désactiver à tout moment ces paramètres selon ses besoins personnels.

Ces choix sont effectués sous la responsabilité de l'utilisateur, qui reconnaît que GlutiEnd constitue exclusivement un **outil d'assistance informative** et ne remplace pas :

* la vérification des étiquettes des produits ;
* les informations fournies par le fabricant ;
* l'avis d'un médecin ou d'un autre professionnel de santé qualifié.

Toute modification des paramètres et toute utilisation des informations fournies par l'application s'effectuent donc **aux risques et périls exclusifs de l'utilisateur**.

L'utilisateur peut à tout moment modifier ses préférences ou retirer le consentement précédemment donné, sans porter atteinte à la licéité du traitement fondé sur le consentement effectué avant le retrait.

---

# 4. Finalités du traitement

Les données personnelles collectées via GlutiEnd sont traitées pour les finalités suivantes :

* permettre le scan des codes-barres et la consultation d'informations relatives aux produits alimentaires ;
* permettre la consultation d'informations sur les produits même sans connexion Internet via la base de données locale téléchargée par l'utilisateur, ainsi que synchroniser et vérifier automatiquement en arrière-plan les informations des produits scannés hors ligne lors du rétablissement de la connexion ;
* permettre la personnalisation de l'expérience utilisateur par la configuration des préférences alimentaires et des paramètres de l'application ;
* permettre aux utilisateurs authentifiés de synchroniser leurs données entre plusieurs appareils ;
* permettre la participation à la communauté interne par l'envoi, la gestion, le vote et la consultation de signalements relatifs aux produits ;
* permettre aux utilisateurs authentifiés de contribuer à la base de données publique collaborative **Open Food Facts**, y compris l'assistance à la saisie via **OCR exécuté localement sur l'appareil** ;
* gérer l'authentification via des fournisseurs externes tels que Google et Facebook ;
* garantir le bon fonctionnement technique de l'application, la sécurité de l'infrastructure et la protection des données traitées ;
* prévenir les abus, le spam, la manipulation des votes ou signalements, les écrasements inappropriés de produits (p. ex. contrôles de conflit HTTP `409`) et les violations des Conditions d'Utilisation grâce à la vérification cryptographique des tokens, au *rate limiting* et aux mécanismes de suspension temporaire/révocation.

---

# 5. Base juridique du traitement

Chaque flux de traitement repose sur une base juridique spécifique prévue par le RGPD :

* **Catégories particulières de données personnelles (préférences alimentaires/de santé, § 3) :** consentement explicite de la personne concernée (**art. 9, par. 2, point a du RGPD**), librement révocable à tout moment.
* **Fourniture du service principal (scan de codes-barres, consultation en ligne/hors ligne, vérification en arrière-plan, stockage local, authentification, synchronisation cloud sur Firestore, signalements internes) :** exécution du service demandé par l'utilisateur et mesures liées aux Conditions d'Utilisation (**art. 6, par. 1, point b du RGPD**).
* **Contribution volontaire de nouveaux produits et photographies vers Open Food Facts :** exécution du service spécifiquement demandé par l'utilisateur (**art. 6, par. 1, point b du RGPD**) ainsi qu'action volontaire et consentement explicite de l'utilisateur exprimé avant la transmission pour la publication publique des contenus et photographies sous licences libres (**art. 6, par. 1, point a du RGPD**).
* **Sécurité de l'infrastructure, prévention des abus et pseudonymisation :** intérêt légitime du Responsable (**art. 6, par. 1, point f du RGPD**), après évaluation de proportionnalité et de minimisation, s'agissant notamment :
  * de la vérification cryptographique du Firebase ID Token et de la protection anti-spam sur les signalements et les votes ;
  * du *rate limiting* quotidien (clé `rl:<uid>:<date>` sur Cloudflare KV), de la prévention des écrasements inappropriés (`409`) et de la gestion d'éventuelles suspensions de la fonction de contribution (clé `ban:<uid>` sur Cloudflare KV) ;
  * de la pseudonymisation de l'identifiant utilisateur par hachage cryptographique salé (`SHA256(uid + salt)`) afin de protéger l'identité réelle de l'utilisateur vis-à-vis d'Open Food Facts.
* **Obligations légales :** respect d'obligations prévues par la législation européenne ou nationale applicable (**art. 6, par. 1, point c du RGPD**), le cas échéant.
* **Technologies de stockage local strictement nécessaires (*SharedPreferences*, *LocalStorage*, cookies techniques) :** exemption de consentement en vertu de la Directive ePrivacy et de l'**art. 122, alinéa 1, du D.Lgs. 196/2003**, car strictement nécessaires à la fourniture du service demandé.

---

# 6. Mineurs

L'utilisation de GlutiEnd est interdite aux mineurs de moins de **14 ans**.

Conformément à l'**art. 8 du RGPD** et à l'**art. 2-quinquies du Code italien de la vie privée (D.Lgs. 196/2003, tel que modifié par le D.Lgs. 101/2018)** relatif au consentement numérique des mineurs, l'application n'est pas destinée aux utilisateurs de moins de 14 ans et ne collecte pas sciemment de données personnelles les concernant.

Si le Responsable a connaissance de la présence de données appartenant à un mineur de moins de 14 ans, il procédera à leur suppression rapide.

---

# 7. Accès aux fonctionnalités et informations de l'appareil

Pour assurer le bon fonctionnement des fonctionnalités proposées, GlutiEnd peut accéder à certaines fonctionnalités et informations de l'appareil de l'utilisateur.

## Caméra et sélection d'images

La caméra (et la sélection éventuelle d'images depuis la galerie, lorsque l'utilisateur y a recours) est utilisée pour **deux finalités rigoureusement distinctes** :

* **1. Scan de codes-barres (traitement exclusivement local) :**
  * La caméra est utilisée uniquement pour détecter et décoder les codes-barres des produits.
  * Les images capturées lors du scan de codes-barres **ne sont ni enregistrées, ni transmises, ni utilisées à d'autres fins que le décodage local**.

* **2. Ajout d'un nouveau produit sur Open Food Facts (utilisateurs authentifiés uniquement) :**
  * L'utilisateur peut prendre ou sélectionner des photographies du produit et de son étiquette afin d'en proposer l'ajout à la base de données publique **Open Food Facts**.
  * Le recadrage en perspective, la compression au format JPEG et la reconnaissance optique de caractères (**OCR local / on-device**, effectué via `google_mlkit_text_recognition` sur Android et iOS ; désactivé sur la version Web) s'effectuent **exclusivement en local sur l'appareil de l'utilisateur**.
  * Le fichier temporaire généré sur l'appareil pour l'exécution de l'OCR est **supprimé immédiatement** à l'issue du traitement ; **aucune photographie ni aucun texte extrait n'est envoyé à des services OCR dans le cloud**.
  * **Uniquement après révision et confirmation explicite de la part de l'utilisateur**, les images compressées sélectionnées et les données textuelles confirmées sont transmises via le proxy **Cloudflare Workers** à **Open Food Facts** en vue de leur publication publique sous licence **CC BY-SA 3.0**.
  * **Avertissement important pour la vie privée :** les images envoyées devenant publiques et librement accessibles sur Open Food Facts, l'utilisateur est expressément invité à **ne pas cadrer de visages, mains, personnes, tickets de caisse, documents, plaques d'immatriculation, étiquettes personnelles ou autres données à caractère personnel** sur les photographies prises ou sélectionnées.

---

## Connexion Internet

Le cas échéant, l'application vérifie **l'état et le type de connexion Internet** (par exemple **Wi-Fi par rapport aux données mobiles**) afin de déterminer si les fonctionnalités en ligne peuvent être utilisées et de respecter la préférence **Wi-Fi uniquement** (sous Android) ou la protection contre la consommation de données mobiles (sur le Web) avant de télécharger les catalogues hors ligne ou d'effectuer la synchronisation et la vérification en arrière-plan des produits scannés hors ligne.

Une connexion Internet est notamment nécessaire pour :

* s'authentifier via les fournisseurs pris en charge ;
* synchroniser les données des utilisateurs authentifiés ;
* accéder aux services cloud utilisés par l'application ;
* récupérer, vérifier et mettre à jour les informations sur les produits et les catalogues hors ligne ;
* permettre la consultation et l'envoi de signalements de la communauté et de nouveaux produits vers Open Food Facts.

L'état et le type de connexion sont utilisés exclusivement pour la gestion technique des fonctionnalités et la maîtrise de la consommation de données de l'utilisateur, et ne sont ni conservés ni utilisés à des fins de profilage ou de suivi.

---

## Thème du système

L'autorisation relative au thème du système est utilisée exclusivement pour adapter automatiquement l'interface graphique de l'application au mode clair ou sombre configuré sur l'appareil de l'utilisateur.

---

## Langue de l'appareil et langue de l'interface

Lors du premier lancement, l'application peut lire la langue configurée sur l'appareil afin de déterminer automatiquement la langue de l'interface.

La langue ainsi déterminée est utilisée pour configurer l'interface et, pour les utilisateurs authentifiés, peut être enregistrée dans la base de données associée au compte afin de conserver et synchroniser cette préférence entre appareils.

La langue de l'interface n'est pas utilisée à des fins de profilage, de suivi ou de publicité.

---

# 8. Absence de publicité, de suivi et de profilage

GlutiEnd adopte une politique stricte de protection de la vie privée des utilisateurs.

L'application :

* est entièrement gratuite ;
* ne contient aucune publicité ;
* n'utilise aucun outil d'analyse commerciale ou comportementale ;
* n'utilise pas Google Analytics ;
* n'utilise pas Firebase Crashlytics ;
* n'effectue aucun profilage des utilisateurs ;
* ne réalise aucun suivi inter-applications ou inter-sites ;
* ne vend pas de données personnelles ;
* ne communique ni ne cède de données personnelles à des tiers à des fins commerciales ou marketing.

**Précisions sur les composants techniques tiers**

* **Google ML Kit (`google_mlkit_text_recognition`) :** l'OCR s'exécute **entièrement en local (on-device)**, sans transmission de photographies ou de textes extraits vers des serveurs Google Cloud OCR ni utilisation à des fins publicitaires ou de profilage. Comme documenté par le fournisseur pour les SDK ML Kit sous Android, la bibliothèque peut toutefois transmettre de façon autonome à Google (via une connexion HTTPS chiffrée et sans cession à des tiers) des informations techniques limitées de diagnostic et d'utilisation relatives au SDK (p. ex. modèle d'appareil, version de l'app/OS, identifiants par installation non destinés à identifier de manière univoque l'utilisateur, types d'événements et codes d'erreur), exclusivement aux fins du diagnostic technique du SDK lui-même.
* **Cloudflare Workers (`glutiend-off-proxy`) :** le proxy edge est utilisé exclusivement comme intermédiaire technique de réseau, de sécurité, de gestion CORS / `User-Agent`, de vérification cryptographique de token et de *rate limiting*, sans aucun objectif d'analytique, de suivi comportemental ou de profilage commercial.

---

# 9. Durée de conservation des données

## 9.1 Utilisateurs anonymes

Lorsque l'utilisateur utilise GlutiEnd sans authentification, les données personnelles et les préférences configurées restent stockées exclusivement en local sur l'appareil via **SharedPreferences** (ou *LocalStorage* sur le Web).

Ces données sont conservées jusqu'à ce que :

* l'utilisateur les supprime via les fonctionnalités disponibles dans l'application ;
* l'application soit désinstallée ;
* l'appareil soit réinitialisé ou les données locales soient effacées.

Les signalements relatifs aux produits envoyés à la communauté constituent un traitement distinct et sont conservés dans la base de données cloud de l'application tant qu'ils restent utiles pour la consultation par d'autres utilisateurs ou jusqu'à leur suppression pour obsolescence ou modération.

---

## 9.2 Base de données locale pour une utilisation hors ligne

Les données relatives aux produits contenues dans la base de données hors ligne sont conservées localement sur l'appareil jusqu'à ce que l'utilisateur :

* supprime la base de données via les fonctionnalités disponibles dans l'application ;
* remplace la base de données par une autre configuration ou *tier* ;
* désinstalle l'application ;
* supprime les données locales correspondantes, lorsque le système d'exploitation le prévoit.

---

## 9.3 Utilisateurs authentifiés

Pour les utilisateurs authentifiés, les données sont conservées selon un mode de **double stockage** :

* localement sur l'appareil de l'utilisateur, pour permettre une utilisation rapide de l'application ;
* dans la base de données cloud Cloud Firestore, pour permettre la synchronisation des informations entre différents appareils et le maintien des fonctionnalités associées au compte.

Les données associées au compte demeurent conservées jusqu'à leur suppression selon les modalités décrites au § 10.

---

## 9.4 Données techniques sur Cloudflare KV

Les clés techniques stockées sur **Cloudflare KV** pour la fonctionnalité de contribution de produits sont soumises aux durées de conservation suivantes :

* **Clé de rate limiting (`rl:<uid>:<date>`) :** conservée automatiquement avec une expiration **TTL de 24 heures**, au terme desquelles elle est supprimée automatiquement par les systèmes Cloudflare KV.
* **Clé de suspension/ban (`ban:<uid>`) :** conservée pendant la durée strictement nécessaire à la protection de la sécurité du service, de l'intégrité de la base de données collaborative et à la prévention de la réitération d'abus, et en tout état de cause jusqu'à la levée de la suspension ou au maximum pendant **24 mois** à compter de la date d'application ou du dernier constat motivé d'infraction, sauf obligation légale contraire ou nécessité de constatation, d'exercice ou de défense d'un droit en justice. La mesure fait l'objet d'un réexamen périodique ou sur demande motivée de la personne concernée ; la conservation de l'identifiant technique pendant la durée de la suspension vise à empêcher les tentatives frauduleuses de contournement ou de réutilisation abusive du service de contribution.

---

## 9.5 Données publiées sur Open Food Facts

Les données alimentaires, les photographies et l'identifiant pseudonymisé (`app_uuid`) transmis volontairement à **Open Food Facts** sont conservés par cette dernière en qualité de Responsable autonome du traitement selon ses propres politiques de conservation ([https://world.openfoodfacts.org/privacy](https://world.openfoodfacts.org/privacy)) et conformément à la nature publique et collaborative de la base de données sous licences ouvertes (ODbL 1.0, DbCL 1.0 et CC BY-SA 3.0).

---

## 9.6 Journaux techniques de réseau et de diffusion

Les métadonnées techniques de connexion et journaux d'infrastructure traités accessoirement par les fournisseurs de réseau et d'hébergement (**Cloudflare, Inc.** et **GitHub, Inc. / GitHub B.V.**) pour garantir la sécurité, la disponibilité et la fourniture des services sont conservés pendant les durées techniques limitées prévues par les DPA et politiques de sécurité respectifs.

---

# 10. Droit à l'effacement et gestion du compte (Art. 17 RGPD)

L'utilisateur dispose de deux modalités distinctes pour gérer la suppression de ses données détenues par le Responsable, sans préjudice des limites relatives aux contenus déjà publiés sur Open Food Facts.

## 10.1 Suppression du compte via la fonction interne de l'application

Si l'utilisateur utilise la fonction interne dédiée de suppression de compte disponible dans GlutiEnd (sous réserve de vérification d'une session récente), l'application procède successivement à :

* la suppression des documents associés à l'`uid` sur **Cloud Firestore** (paramètres, préférences alimentaires et historique des scans) ainsi qu'à l'anonymisation des éventuels signalements internes envoyés à la communauté (suppression du lien avec l'`uid`) ;
* la suppression du **profil d'authentification Firebase Authentication** correspondant, supprimant définitivement l'association avec l'e-mail, le prénom, le nom et les éventuelles données du fournisseur ;
* l'effacement des données locales stockées sur l'appareil pour ce compte.

La suppression via la fonction interne **ne supprime pas automatiquement** les éventuelles clés techniques sur **Cloudflare KV** (`rl:<uid>:<date>`, qui expire automatiquement au bout de 24 heures, ou d'éventuelles clés `ban:<uid>` soumises au § 9.4) ni les contributions (données et photographies) déjà publiées sur **Open Food Facts** (§ 10.3). Si, en raison d'erreurs réseau ou d'interruptions partielles lors de la procédure, un enregistrement venait à subsister sur Cloud Firestore, l'utilisateur peut demander la vérification et la suppression complète conformément au § 10.2.

---

## 10.2 Suppression complète et définitive des données (Data Wipe)

Si l'utilisateur souhaite la suppression physique complète et définitive de tous les enregistrements associés à son identifiant présents dans les systèmes cloud contrôlés par le Responsable, il doit adresser une demande explicite à :

**supporto-glutiend@googlegroups.com**

La demande doit être envoyée **avant de procéder à la suppression du profil via l'application**, en utilisant la même adresse e-mail que celle associée au compte utilisé pour la connexion, afin que le Responsable puisse vérifier l'identité du demandeur et localiser correctement l'`uid` lié.

Si l'utilisateur supprime préalablement son profil depuis l'application sans avoir envoyé la demande de *Data Wipe*, il pourrait ne plus être possible de vérifier l'identité du demandeur ni de localiser les données précédemment associées au compte supprimé.

Après vérification de l'identité (et sans retard injustifié, en tout état de cause dans un délai d'**1 mois** à compter de la réception conformément à l'art. 12, par. 3, du RGPD), le Responsable procédera à la suppression définitive :

* des documents associés à l'`uid` sur Cloud Firestore ;
* des éventuelles clés techniques résiduelles liées à l'`uid` sur **Cloudflare KV** (y compris toute clé `rl:<uid>:<date>` encore active avant son expiration automatique de 24 heures), **sous réserve de la conservation temporaire éventuelle d'une clé `ban:<uid>` active** lorsque cela s'avère strictement nécessaire et proportionné pour assurer la sécurité anti-abus ou pour la constatation, l'exercice ou la défense d'un droit en justice, conformément à l'**art. 17, par. 3, point e)** et à l'**art. 6, par. 1, point f) du RGPD**, dans le respect du principe de minimisation.

---

## 10.3 Limite fondamentale au droit à l'effacement vis-à-vis d'Open Food Facts

**L'utilisateur est expressément informé qu'une fois les données du produit et les photographies confirmées, envoyées et publiées sur Open Food Facts, ces contenus sortent du contrôle technique et juridique du Responsable** et intègrent une base de données publique gérée par **Open Food Facts** (en qualité de **Responsable autonome du traitement**) sous licences libres et irrévocables (**ODbL 1.0 / DbCL 1.0 / CC BY-SA 3.0**).

Par conséquent :

* **ni la suppression du compte dans l'application ni la demande de *Data Wipe* adressée au Responsable n'entraînent la suppression des produits ou photographies déjà publiés sur Open Food Facts**, ni celle d'éventuelles copies déjà licitement extraites ou redistribuées par des tiers en vertu de ces licences ouvertes ;
* pour toute demande d'accès, de rectification ou d'effacement (art. 15–17 RGPD) concernant des contenus présents sur Open Food Facts, l'utilisateur devra s'adresser directement à **Open Food Facts** à l'adresse **`privacy@openfoodfacts.org`**, dans les limites prévues par la réglementation applicable, la Politique de Confidentialité d'Open Food Facts et les caractéristiques des licences ouvertes applicables.

---

# 11. Droits de la personne concernée

Conformément aux articles 15 à 22 du RGPD, la personne concernée peut exercer à tout moment le droit :

* d'obtenir confirmation de l'existence de ses données personnelles et d'y accéder (art. 15 RGPD) ;
* de demander la rectification des données inexactes ou le complément des données incomplètes (art. 16 RGPD) ;
* de demander l'effacement des données dans les cas prévus par la loi et sous réserve des limites énoncées au § 10.3 (art. 17 RGPD) ;
* d'obtenir la limitation du traitement (art. 18 RGPD) ;
* de recevoir ses données dans un format structuré, couramment utilisé et lisible par machine, le cas échéant (art. 20 RGPD) ;
* de s'opposer au traitement fondé sur l'intérêt légitime du Responsable pour des raisons tenant à sa situation particulière (art. 21 RGPD) ;
* de retirer à tout moment le consentement précédemment donné, sans porter atteinte à la licéité du traitement fondé sur le consentement effectué avant le retrait (art. 7, par. 3 RGPD) ;
* d'introduire une réclamation auprès du **Garante italien per la Protezione dei Dati Personali** ([https://www.garanteprivacy.it](https://www.garanteprivacy.it)) ou auprès de l'autorité de contrôle compétente de l'État membre de sa résidence habituelle ou de son lieu de travail (art. 77 RGPD).

Pour exercer vos droits, vous pouvez contacter le Responsable à l'adresse :

**supporto-glutiend@googlegroups.com**

Le Responsable répond aux demandes sans retard injustifié et, en tout état de cause, dans un délai d'**1 mois** à compter de la réception (prolongeable de 2 mois supplémentaires en cas de complexité particulière, après notification à la personne concernée conformément à l'art. 12, par. 3 RGPD).

---

# 12. Sécurité des données

Les données personnelles sont traitées à l'aide d'outils informatiques et de mesures techniques et organisationnelles appropriées afin d'en garantir la confidentialité, l'intégrité, la disponibilité et la résilience, conformément à l'**art. 32 RGPD**.

Parmi les principales mesures adoptées figurent :

* **le chiffrement en transit** via les protocoles HTTPS/TLS pour l'ensemble des communications entre l'application, le proxy edge et les services cloud ;
* **la pseudonymisation** de l'identifiant utilisateur par hachage cryptographique salé (`SHA256(uid + salt)`) avant la transmission des contributions à Open Food Facts ;
* **la vérification cryptographique côté edge/serveur du Firebase ID Token** par Cloudflare Workers avant le traitement de toute demande de contribution ;
* **la suppression immédiate des fichiers temporaires OCR** sur l'appareil au terme du traitement local ;
* **le renforcement des Firestore Security Rules**, avec contrôles d'autorisation granulaires, validation structurelle et limites anti-spam sur les signalements et les votes ;
* **le rate limiting quotidien** et les mécanismes de contrôle de conflits et de suspension afin de prévenir les écrasements ou abus ;
* la restriction de l'accès aux données cloud aux seules personnes autorisées grâce aux mesures de sécurité mises à disposition par Firebase et Cloudflare.

---

# 13. Modifications de la présente Politique de Confidentialité

Le Responsable se réserve le droit de modifier ou de mettre à jour la présente Politique de Confidentialité afin de l'adapter à :

* des évolutions législatives ou des décisions des autorités de contrôle ;
* des évolutions techniques de l'application ou des fournisseurs utilisés ;
* des modifications des modalités ou des finalités du traitement des données personnelles.

La version mise à jour sera mise à disposition au sein de l'application et sur le site officiel de GlutiEnd, avec indication du nouveau numéro de version et de la date de dernière mise à jour. En cas de modifications substantielles affectant les traitements ou les destinataires des données, l'application demandera à nouveau la prise de connaissance et, le cas échéant, le renouvellement de l'acceptation et du consentement explicite de l'utilisateur.

---

# 14. Prestataires de Services et Transfert des Données

Pour fournir les fonctionnalités offertes par GlutiEnd, le Responsable fait appel à des prestataires technologiques qualifiés qui traitent les données personnelles dans les limites strictement nécessaires à l'exécution des services décrits.

## 14.1 Infrastructure Cloud (Google Firebase)

Pour les fonctionnalités d'authentification et de stockage des données, GlutiEnd utilise la plateforme **Google Firebase**, fournie par **Google Ireland Limited**, sise Gordon House, Barrow Street, Dublin 4, Irlande.

En particulier, l'application utilise :

* **Firebase Authentication**, pour la gestion de l'authentification des utilisateurs ;
* **Cloud Firestore**, pour le stockage et la synchronisation des données des utilisateurs authentifiés et des signalements de la communauté.

Pour les traitements effectués pour le compte du Responsable dans le cadre des services Firebase, **Google Ireland Limited agit en qualité de Sous-traitant conformément à l'art. 28 RGPD**, sans préjudice des éventuelles activités de traitement pour lesquelles Google agit en qualité de Responsable autonome selon la documentation officielle de confidentialité de Firebase.

---

## 14.2 Localisation des données et transferts vers des pays tiers (Firebase)

La base de données **Cloud Firestore** utilisée par GlutiEnd est configurée dans la multi-région européenne :

**`eur3` – Europe (`europe-west1` Belgique et `europe-west4` Pays-Bas, avec région *witness* `europe-north1` Finlande)**

correspondant à des infrastructures situées intégralement au sein de l'Union européenne.

Si Google venait à effectuer des transferts techniques de données personnelles vers des pays situés hors de l'Espace économique européen (EEE), ces transferts seraient effectués dans le respect des articles 44 et suivants du RGPD et encadrés par des instruments reconnus, notamment :

* le **Cadre de protection des données UE-États-Unis (DPF)**, le cas échéant ;
* les **Clauses Contractuelles Types (CCT / SCC)** approuvées par la Commission européenne.

---

## 14.3 Services d'authentification via des fournisseurs externes (Social Login)

L'utilisateur peut choisir de s'authentifier via :

* Google ;
* Facebook.

Durant la procédure d'authentification :

* **Google Ireland Limited** ;
* **Meta Platforms Ireland Limited**

agissent en qualité de **Responsables Autonomes du Traitement**, dans la limite des activités nécessaires à la vérification des identifiants, à la gestion de l'identité numérique et à la fourniture du service d'authentification.

GlutiEnd reçoit exclusivement les données nécessaires à la création et à la gestion du compte (prénom, nom, adresse e-mail et éventuel numéro de téléphone disponible). Pour tout autre traitement effectué directement par les fournisseurs externes, il est renvoyé à leurs politiques de confidentialité officielles respectives (Google Privacy Policy et Meta Privacy Policy).

---

## 14.4 Cloudflare, Inc. (Infrastructure Proxy Edge et Rate Limiting – Workers et KV)

Pour le routage sécurisé des requêtes Web (vers Open Food Facts et GitHub Releases), la gestion des contributions de produits (Mobile et Web), la vérification des tokens Firebase et le *rate limiting* / la gestion des suspensions via KV, GlutiEnd utilise les services **Cloudflare Workers** et **Cloudflare KV** fournis par **Cloudflare, Inc.** (établie aux États-Unis).

* **Rôle en matière de confidentialité :** pour le traitement de données personnelles effectué pour le compte du Responsable via les services Workers et KV, **Cloudflare, Inc. agit en qualité de Sous-traitant conformément à l'art. 28 RGPD**, sur la base du **Cloudflare Customer Data Processing Addendum (DPA)**. Pour ses propres activités d'infrastructure (telles que la gestion administrative du compte client ou la protection générale de son réseau mondial), Cloudflare peut agir en qualité de Responsable autonome dans les limites de sa propre Politique de Confidentialité.
* **Données traitées :** métadonnées techniques de connexion (p. ex. adresse IP), Firebase ID Token (pour vérification uniquement), `uid` (pour la gestion des clés techniques `rl:<uid>:<date>` et `ban:<uid>` sur KV), charge utile du produit et photographies compressées en transit vers Open Food Facts.
* **Transferts hors EEE :** compte tenu de la nature distribuée du réseau mondial de Cloudflare, les données peuvent également être traitées en dehors de l'EEE (y compris aux États-Unis). Ces transferts sont encadrés conformément aux art. 44 et suiv. RGPD par la certification au **Cadre de protection des données UE-États-Unis (DPF)** (le cas échéant) et les **Clauses Contractuelles Types (SCC – Module 2 : Responsable vers Sous-traitant)** approuvées par la Commission européenne, conjointement avec les mesures techniques et organisationnelles complémentaires prévues par le DPA de Cloudflare.

---

## 14.5 GitHub, Inc. et GitHub B.V. (Hébergement de la Web App et Téléchargement des Bases de Données Hors Ligne – GitHub Pages et GitHub Releases)

Pour la mise à disposition de la version Web de GlutiEnd (**GitHub Pages**) et la distribution des fichiers SQLite des catalogues hors ligne (**GitHub Releases**), le Responsable utilise l'infrastructure fournie par **GitHub, Inc.** (88 Colin P. Kelly Jr. St., San Francisco, CA, États-Unis) et, pour les utilisateurs situés dans l'Espace économique européen (EEE), par **GitHub B.V.** (Prins Bernhardplein 200, 1097JB Amsterdam, Pays-Bas).

* **Rôle en matière de confidentialité :** GitHub traite les données techniques liées à la diffusion statique de la page et des paquets téléchargés ainsi qu'à la sécurité de sa plateforme conformément à la *GitHub General Privacy Statement* (agissant en qualité de Responsable autonome pour les journaux d'infrastructure et de sécurité de sa plateforme).
* **Données traitées :** exclusivement des métadonnées techniques de connexion (p. ex. adresse IP, *user-agent* et journaux techniques de téléchargement) nécessaires à la délivrance des fichiers statiques demandés par le navigateur ou l'application (filtrées sur le Web via le proxy Cloudflare Workers). Aucune donnée de santé ni donnée de compte GlutiEnd n'est transmise à GitHub.
* **Transferts hors EEE :** garantis conformément aux art. 44 et suiv. RGPD par la certification de GitHub au **Cadre de protection des données UE-États-Unis (DPF)** et/ou les **Clauses Contractuelles Types (SCC)** prévues par les conditions officielles de GitHub.

---

## 14.6 Open Food Facts (Base de Données Collaborative Destinataire des Contributions)

Pour la consultation des produits alimentaires et la publication volontaire des nouveaux produits et photographies confirmés par l'utilisateur authentifié, GlutiEnd interagit avec **Open Food Facts**, association à but non lucratif régie par la loi française du 1er juillet 1901 (*association « Loi 1901 »*), ayant son siège au **21 rue des Iles, 94100 Saint-Maur-des-Fossés, France (UE/EEE)** ([https://world.openfoodfacts.org](https://world.openfoodfacts.org)).

* **Rôle en matière de confidentialité :** **Responsable autonome du traitement** pour l'ensemble des contributions (données produit et photographies) et métadonnées techniques reçues sur son service.
* **Données reçues :** données structurées du produit alimentaire, photographies compressées sélectionnées par l'utilisateur (publiées sous licence **CC BY-SA 3.0**), identifiant du compte applicatif de GlutiEnd (`OFF_USER_ID`) et identifiant pseudonymisé **`app_uuid` (`SHA256(uid + salt)`)**. **Aucune PII en clair** (prénom, nom, e-mail, téléphone ou `uid` Firebase) n'est transmise à Open Food Facts.
* **Transferts hors EEE :** les serveurs principaux de l'association sont situés en France (UE/EEE). Pour tout détail sur le traitement autonome, les droits des personnes concernées et les sous-traitants d'Open Food Facts, il est renvoyé à sa Politique de Confidentialité officielle ([https://world.openfoodfacts.org/privacy](https://world.openfoodfacts.org/privacy), contact **`privacy@openfoodfacts.org`**) et à ses Conditions d'Utilisation ([https://world.openfoodfacts.org/terms-of-use](https://world.openfoodfacts.org/terms-of-use)).

---

## 14.7 Google ML Kit (Reconnaissance Optique de Caractères Locale / On-Device)

La fonctionnalité de lecture assistée des étiquettes par OCR sur appareils Android et iOS utilise la bibliothèque **Google ML Kit (`google_mlkit_text_recognition`)**. Le traitement de l'image et l'extraction du texte s'effectuent **exclusivement en local sur l'appareil**, sans transmission des photographies ni du texte reconnu vers des serveurs Google Cloud OCR. L'envoi éventuel par le SDK de métriques techniques de diagnostic et d'erreur vers Google intervient uniquement à des fins techniques propres au SDK conformément à la documentation officielle destinée aux développeurs Google ML Kit, sans finalité publicitaire ni cession à des tiers.

---

# 15. Absence de décision automatisée (Art. 22 RGPD)

GlutiEnd utilise des filtres et des critères informatifs configurés par l'application afin de fournir des indications relatives aux produits alimentaires.

Les classifications générées par l'application, telles que **« Interdit »**, **« Autorisé »**, **« Prudence »** ou indications équivalentes, constituent exclusivement des informations d'aide fondées sur les données disponibles et les paramètres sélectionnés par l'utilisateur.

**L'application ne met pas en œuvre de prise de décision automatisée produisant des effets juridiques ou affectant l'utilisateur de manière significative similaire au sens de l'art. 22 RGPD.**

---

# 16. Langue des Politiques et des Conditions

La présente Politique de Confidentialité, ainsi que les Conditions Générales d'Utilisation et tous autres documents juridiques relatifs à l'Application, sont rédigés à l'origine en **langue italienne**. Les éventuelles traductions dans d'autres langues sont fournies uniquement par courtoisie et pour faciliter la compréhension de l'Utilisateur. En cas de divergences, d'incohérences ou de conflits d'interprétation entre la version en langue italienne et toute version traduite, la version en langue italienne prévaudra dans la mesure maximale permise par la loi applicable.

---

# Contact du Responsable du Traitement

**Emanuele Ciotola**

**E-mail :**
**supporto-glutiend@googlegroups.com**
''';
