EVGUENIPEDAL PHF — GUIDE UTILISATEUR
====================================

PRÉSENTATION
------------
EvgueniPedal PHF lit la télémétrie des jeux de course compatibles et envoie
des commandes haptiques à la MOZA Active Pedal. Le launcher permet de choisir
le jeu, le sous-profil du véhicule, la source de télémétrie et les alertes.
Le contrôleur PHF s'exécute séparément et charge la configuration au démarrage.

ORGANISATION DES FICHIERS
-------------------------
- Lanceur_EvgueniPedal.pyw : interface graphique de configuration.
- EPPHF_settings.json : paramètres créés et mis à jour par le launcher.
- modules/ : contrôleur, protocole PHF et lecteurs de télémétrie des jeux.
- requirement/ : aide à l'installation et liste des dépendances.
- README_FR.txt / README_EN.txt : documentation.

INSTALLATION
------------
1. Décompresser entièrement le ZIP en conservant l'arborescence.
2. Installer Python 64 bits (Python 3.11 recommandé).
3. Installer les dépendances depuis la racine du dossier :
      py -m pip install -r requirements.txt
4. Lancer Lanceur_EvgueniPedal.pyw par double-clic ou avec :
      pyw Lanceur_EvgueniPedal.pyw
5. Sélectionner le jeu et configurer les paramètres.
6. Cliquer sur « Enregistrer les paramètres », puis « Lancer le contrôleur PHF ».

Ne pas déplacer individuellement les fichiers hors de modules/. Le launcher
ajoute automatiquement modules/ au chemin de recherche Python et lance
modules/PHF_controller.py. Le contrôleur lit EPPHF_settings.json à la racine.

UTILISATION GÉNÉRALE
--------------------
1. Sélectionner le jeu dans l'onglet Général.
2. Choisir le sous-profil du véhicule ou conserver « Profil par défaut ».
3. Configurer le port série PHF et les paramètres de télémétrie.
4. Configurer les alertes de sous-virage et de freinage dans les onglets
   Accélérateur et Frein.
5. Cliquer sur « Enregistrer les paramètres ».
6. Lancer ou redémarrer le contrôleur PHF pour qu'il recharge les paramètres.

DÉTECTION DU SOUS-VIRAGE
-----------------------
L'onglet Accélérateur regroupe les réglages liés au sous-virage. Deux méthodes
distinctes sont proposées ; leur disponibilité dépend de la télémétrie fournie
par le jeu sélectionné.

A) Prévention basée sur le glissement des roues avant
   Pour les jeux compatibles, l'application exploite le glissement mesuré des
   roues avant dans la télémétrie. L'alerte vise à prévenir lorsque les pneus
   avant approchent de la plage de glissement configurée. Régler son activation,
   les seuils minimal et maximal de glissement, l'intensité et la fréquence de
   vibration. L'intensité augmente dans l'intervalle configuré et est plafonnée
   par l'intensité maximale sélectionnée.

B) Détection générique du sous-virage
   Pour les jeux ne fournissant pas de télémétrie exploitable du glissement
   avant, le détecteur générique utilise l'angle de braquage en fonction de la
   vitesse du véhicule. L'activer avec « Activer la détection générique pour
   les jeux sans glissement exploitable ». Ses paramètres de braquage/vitesse
   et ses réglages de vibration sont indépendants de l'alerte basée sur le
   glissement mesuré. Cette méthode est une estimation fondée sur la demande
   de braquage et la vitesse ; elle ne mesure pas directement le glissement
   des pneus.

Pour Forza Horizon 6, le détecteur de sous-virage basé sur le glissement utilise désormais la valeur absolue de TireSlipAngle des pneus avant (glissement latéral). TireSlipRatio, le glissement longitudinal, reste disponible pour la détection du blocage au freinage et le glissement arrière. Cette modification FH6 est expérimentale et destinée aux essais ; ajuster les seuils minimal et maximal si l'alerte est trop sensible ou ne se déclenche pas assez tôt.\n\nLes deux méthodes sont indépendantes. Activer celle qui correspond au jeu et
aux données de télémétrie disponibles. Ne pas activer les deux pour la même
situation de conduite, sauf si l'on souhaite volontairement cumuler les alertes.
Les paramètres sont enregistrés dans le profil du jeu ou le sous-profil actif.

AVERTISSEMENT PRÉDICTIF AU FREINAGE
----------------------------------
L'onglet Frein contient l'avertissement prédictif et les fonctions de détection
du blocage. L'avertissement prédictif utilise la courbe de demande de freinage
et la vitesse minimale configurées. Le coefficient d'adhérence peut corriger
la vitesse effective à partir des informations de glissement disponibles.
Le coefficient d'usure des pneus n'est appliqué que si la télémétrie du jeu
fournit une mesure exploitable pour chaque pneu. Une valeur nulle désactive
l'influence correspondante.

LMU dispose de réglages d'avertissement prédictif propres à chaque classe.
Lorsqu'une classe LMU reconnue est détectée, ses paramètres remplacent les
paramètres généraux. Une classe inconnue utilise les paramètres généraux.

La détection du blocage et sa prédiction sont distinctes de l'avertissement
prédictif au freinage. Leurs seuils, horizon de prédiction et réglages haptiques
sont configurés indépendamment lorsque l'interface les propose.

SOUS-PROFILS DE VÉHICULE
------------------------
Les sous-profils sont des préréglages manuels. L'application ne détecte pas
automatiquement le véhicule et ne dépend pas d'une détection propre à chaque jeu.

Pour créer un sous-profil :
1. Sélectionner le jeu (par exemple Le Mans Ultimate).
2. Choisir le profil courant et régler les paramètres en conduisant le véhicule.
3. Dans l'onglet Général, cliquer sur « Enregistrer sous… ».
4. Saisir un nom, par exemple « Ferrari 499P ».
5. Confirmer. Un fichier JSON indépendant est créé pour ce jeu.

Pour changer de voiture :
1. Sélectionner le même jeu.
2. Ouvrir le menu « Sous-profil du véhicule ».
3. Choisir le véhicule enregistré (par exemple « Porsche 963 »).
4. Les paramètres sauvegardés pour ce véhicule sont chargés dans le launcher.
5. Enregistrer les paramètres et redémarrer le contrôleur s'il est déjà lancé.

Pour mettre à jour le sous-profil sélectionné, modifier les paramètres puis
cliquer sur « Enregistrer les paramètres ». Pour créer une variante séparée,
utiliser « Enregistrer sous… » avec un autre nom. Le bouton « Gérer les
sous-profils… » permet de renommer ou supprimer un sous-profil personnalisé.
Le profil par défaut intégré n'est pas un sous-profil véhicule personnalisé.

Les sous-profils sont séparés par jeu. Un sous-profil créé pour LMU n'apparaît
pas dans Assetto Corsa, AMS2 ou un autre jeu. Chaque jeu conserve son profil
par défaut et ses propres sous-profils personnalisés. Les noms sont libres :
ils n'ont pas besoin de correspondre à un identifiant interne du jeu.

IMPORTANT
---------
- Le contrôleur lit les paramètres à son démarrage. Après une modification,
  enregistrer puis redémarrer le contrôleur.
- Ne pas lancer simultanément le test matériel du launcher et le contrôleur :
  ils tenteraient d'utiliser le même port COM PHF.
- Si le retour haptique est désactivé, la télémétrie peut continuer à être lue,
  mais aucune commande de vibration n'est envoyée.
- Conserver ensemble le dossier modules/ et le fichier de configuration racine.
- Le module de protocole PHF contient les trames capturées ; ne pas le supprimer.
- Le comportement réel dans les jeux et sur le matériel MOZA doit être validé
  sur le PC de l'utilisateur.

CONFIGURATION DE LA TÉLÉMÉTRIE DES JEUX
--------------------------------------
Forza Horizon 6 :
- Activer Data Out dans les paramètres HUD et Gameplay du jeu.
- Définir l'adresse IP Data Out sur 127.0.0.1.
- Utiliser le même port UDP que « Port UDP FH6 (Data Out) » dans le launcher
  (valeur par défaut : 20444).

F1 26 :
- Activer la télémétrie UDP, sélectionner le format de paquets 2026 et définir
  l'adresse IP sur 127.0.0.1.
- Utiliser le même port UDP que celui configuré dans le launcher
  (valeur par défaut : 20777).

Automobilista 2 :
- Ouvrir Options > System.
- Régler Shared Memory sur « Project CARS 2 ».
- Entrer dans une session, sélectionner Automobilista 2 dans le launcher,
  puis lancer le contrôleur.

iRacing :
- Installer les dépendances Python indiquées.
- Démarrer iRacing et entrer dans la voiture ; le contrôleur attend le SDK.

Les autres lecteurs utilisent l'interface de télémétrie ou de mémoire partagée
propre à leur jeu. Sélectionner le profil correspondant avant de lancer
le contrôleur.

DÉPANNAGE
---------
- En cas d'échec de connexion, vérifier le jeu sélectionné, les paramètres
  de télémétrie, le port COM et l'absence d'un autre programme utilisant ce port.
- Si les nouveaux paramètres ne sont pas pris en compte, cliquer sur
  « Enregistrer les paramètres » puis redémarrer le contrôleur.
- Si le comportement d'une voiture diffère nettement, créer un sous-profil
  dédié plutôt que de modifier les réglages par défaut de toutes les voitures.
