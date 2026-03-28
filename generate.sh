#!/bin/bash
set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$REPO_DIR"

# Init repo if needed
if [ ! -d ".git" ]; then
    git init
    git checkout -b main
fi

git add -A
git commit -m "init: book metadata"

# === MAIN BRANCH ===

git commit --allow-empty -m "$(cat <<'EOF'
Le mail du CEO arrive un vendredi à 17h58 — le timing préféré des annonces qui vont changer ta vie. « Salut ! Suite au départ de Thomas, on aimerait te proposer le poste de CTO. T'es le plus senior de l'équipe, tu connais le produit par cœur, et tout le monde te respecte. On en parle lundi ? »

Tu relis le mail six fois. CTO. Chief Technology Officer. Trois lettres qui transforment un développeur qui code bien en un développeur qui ne codera plus jamais. Mais ça, tu ne le sais pas encore. Tu réponds « Avec plaisir, on en parle lundi ! » avec un point d'exclamation que tu regrettes immédiatement — trop enthousiaste, pas assez CTO.

Le week-end, tu lis « The Manager's Path » de Camille Fournier. Tu en retiens une phrase sur dix. Les neuf autres, tu les remplaces par tes propres opinions.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Lundi matin. Le CEO te serre la main. « Bienvenue dans le COMEX. » Le COMEX, c'est lui, la directrice marketing Clara, et maintenant toi. Vous vous réunissez dans une salle qui s'appelle « Disruption Room » (c'est écrit sur la porte en vinyle doré).

Le CEO t'explique la situation : l'équipe tech fait 8 personnes, le produit est un SaaS B2B de gestion de plannings pour les PME, la stack est un monolithe Rails avec un front jQuery, et les clients se plaignent que « c'est lent ». Ta mission : « Moderniser la tech et scaler l'équipe. »

Tu regardes le code pour la première fois avec des yeux de CTO. Avant, tu voyais du code legacy. Maintenant, tu vois du code legacy dont tu es responsable. La nuance est existentielle.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Première semaine. Tu fais le tour de l'équipe en 1-on-1. Huit développeurs, huit personnalités, huit frustrations différentes. Sarah veut plus de tests. Kévin veut moins de réunions. Fatou veut un MacBook Pro au lieu de son ThinkPad de 2019. Lucas veut « qu'on arrête de livrer des features cassées ». Adrien veut migrer sur Rust. Depuis deux ans.

Tu prends des notes dans un Notion tout neuf intitulé « CTO — Plan de transformation ». Page 1 : « Écouter l'équipe ». Page 2 : « Prioriser ». Page 3 : « Architecture cible ». La page 3 est déjà la plus longue. Tu y as dessiné un schéma avec 14 micro-services, un event bus, trois bases de données, et un data lake. Pour une app de plannings.

Tu refermes le Notion. Tu le rouvriras 47 fois cette semaine.

Mais la vraie question se pose déjà, insidieuse, entre deux gorgées de café froid : est-ce que tu vas plonger dans le code, redesigner l'architecture, tracer des schémas et écrire des ADR — le terrain que tu maîtrises — ou est-ce que tu vas jouer un autre jeu, celui de la visibilité, des talks, du personal branding, celui qui transforme un CTO inconnu en « thought leader » que les recruteurs harcèlent sur LinkedIn ? Le Notion est ouvert. La page 3 t'appelle. Mais l'invitation au DevFest dans ta boîte mail aussi.
EOF
)"

# Divergence point: 1-on-1 team review — branches: architecture-astronaut, conference-driven
DIVERGE_FIRST_WEEK=$(git rev-parse HEAD)

git commit --allow-empty -m "$(cat <<'EOF'
Semaine 3. Le CEO veut un « plan technique sur 12 mois ». Tu présentes ta vision au COMEX : « Phase 1 — Stabilisation. Phase 2 — Modernisation. Phase 3 — Scale. » C'est propre, c'est structuré, c'est complètement irréaliste.

Clara, la directrice marketing, lève la main. « C'est bien la modernisation, mais les clients veulent une fonctionnalité de planning collaboratif en temps réel pour septembre. C'est dans 4 mois. » Tu réponds : « On ne peut pas ajouter de features sur une base de code instable. Il faut d'abord consolider les fondations. » Clara te regarde comme si tu venais de lui dire que le marketing était optionnel.

Le CEO tranche : « Faites les deux. » Tu ne sais pas encore que « faites les deux » est la phrase la plus destructrice du vocabulaire managérial. Tu hoches la tête.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Tu décides de commencer par ce que tu connais le mieux : le code. Tu ouvres le monolithe Rails. 847 fichiers, 120 000 lignes, 14% de couverture de tests. Le fichier `application_controller.rb` fait 2 300 lignes. Il y a un commentaire daté de 2019 qui dit « TODO: refactor this ». Personne ne l'a refactoré.

Tu trouves un fichier nommé `utils.rb` qui contient 4 700 lignes de fonctions utilitaires. Certaines sont appelées une seule fois. D'autres ne sont appelées nulle part. L'une d'entre elles s'appelle `fix_thomas_bug()` et le commentaire dit « NE PAS SUPPRIMER — on ne sait pas pourquoi mais ça casse tout sans ». Thomas, c'est l'ancien CTO. Celui qui est parti. Tu commences à comprendre pourquoi.

Tu ouvres le `docker-compose.yml`. Il fait 340 lignes. Il y a 12 services. Trois d'entre eux s'appellent `app`, `app2`, et `app_backup_do_not_use`.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 2. Tu as passé trois semaines à « auditer le code » au lieu de manager l'équipe. Pendant ce temps, Sarah a livré 4 features toute seule, Kévin a introduit un bug en prod qui a fait perdre les plannings de 200 clients pendant 6 heures, et Adrien a ouvert une PR pour migrer le système de logs sur Rust « comme proof of concept ».

Lucas vient te voir. « Je peux te parler ? » Il ferme la porte. « Les devs se demandent ce que tu fais. T'es en 1-on-1 avec le code au lieu d'être en 1-on-1 avec nous. On avait un CTO qui codait tout seul, il est parti. On espérait que le suivant serait différent. »

Tu réalises avec un temps de retard que « être CTO » et « être le meilleur développeur avec un meilleur titre » ne sont pas la même chose. La révélation est douloureuse, comme un `git rebase` sur 47 commits en conflit.

Le monolithe Rails te nargue depuis son terminal. 120 000 lignes de legacy, une équipe qui doute, et toi au milieu avec un titre neuf et des idées plein la tête. Tu pourrais tout reconstruire from scratch — table rase, stack moderne, on recommence à zéro. Tu pourrais recruter une armée de seniors pour écraser le problème par la force. Tu pourrais open-sourcer le code et miser sur la communauté. Tu pourrais choisir la stack la plus hype du moment — celle qui brille sur un CV et dans les confs. Ou tu pourrais remplacer chaque brique externe par du fait maison, parce qu'un vrai CTO ne dépend de personne. Cinq directions, zéro certitude, et Lucas qui te regarde depuis la machine à café en attendant de voir lequel de ces CTO tu vas devenir.
EOF
)"

# Divergence point: audit code vs team — branches: build-vs-buy, hire-seniors-only, open-source-obsession, resume-driven-dev, rewrite-from-scratch
DIVERGE_AUDIT=$(git rev-parse HEAD)

git commit --allow-empty -m "$(cat <<'EOF'
Mois 3. Tu prends LA grande décision : la nouvelle stack. C'est le moment que tu attends depuis que tu es devenu CTO. Le monolithe Rails doit mourir. La question est : par quoi le remplacer ?

Tu organises une réunion technique de 3 heures. L'équipe est divisée. Sarah veut rester sur Rails et moderniser progressivement. Kévin propose Next.js « parce que c'est ce que tout le monde utilise ». Adrien milite toujours pour Rust. Fatou suggère Go. Lucas veut « n'importe quoi du moment que ça marche ». Tu écoutes tout le monde poliment.

Puis tu annonces que tu as déjà choisi : TypeScript fullstack, NestJS backend, React frontend, PostgreSQL, déployé sur Kubernetes. Tu as pris la décision ce week-end en lisant des articles sur Hacker News. L'équipe apprend simultanément que la démocratie technique était une illusion.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Pourquoi TypeScript ? Tu as une réponse prête : « Un seul langage frontend et backend, recrutement simplifié, typage statique. » La vraie raison : tu as envie d'apprendre TypeScript et c'est la première fois de ta carrière que tu peux imposer une stack. Le pouvoir corrompt, et le pouvoir technique corrompt techniquement.

L'annonce provoque trois réactions. Sarah, dev Rails depuis 8 ans, demande discrètement à Lucas si l'entreprise propose des formations TypeScript. Adrien ouvre un PR intitulé « [POC] Migration auth module vers Rust via FFI bridge from NestJS ». Kévin est content — il fait déjà du React, c'est son heure de gloire.

Le CEO demande : « Ça va prendre combien de temps, la migration ? » Tu réponds : « 6 mois ». Tu penses secrètement 9. Ce sera 18.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 5. La migration est un chantier. Tu as deux bases de code en parallèle : le monolithe Rails qui tourne en prod et sert les vrais clients, et le nouveau projet NestJS qui existe dans un repo séparé et ne sert personne. L'équipe est coupée en deux : quatre devs maintiennent le legacy, quatre construisent le futur.

Ceux du legacy se sentent punis. « On corrige les bugs de l'ancien monde pendant que les autres s'amusent avec des nouvelles technos. » Ceux du nouveau projet se sentent frustrés. « On reconstruit des trucs qui existent déjà, mais en TypeScript. » Personne n'est content. Tu as réussi l'exploit managérial de doubler le travail tout en divisant la motivation.

Le planning collaboratif en temps réel que Clara voulait pour septembre ? On est en août. Il n'existe dans aucune des deux bases de code.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 7. Clara vient te voir. Elle ne sourit pas. « Le client Deloitte menace de partir si on n'a pas le planning collaboratif d'ici novembre. C'est 40% de notre ARR. » Tu fais le calcul mentalement. 40% de l'ARR. Le CEO va te tuer.

Tu convoques l'équipe. « On met la migration en pause. Toute l'équipe sur le planning collaboratif. On le construit dans le monolithe Rails. » Adrien lève la main : « Mais tu as dit qu'on ne pouvait plus ajouter de features sur le legacy. » Tu lui dis que « les circonstances ont évolué ». C'est la phrase que les CTO utilisent quand ils ont eu tort mais qu'ils ne veulent pas le dire.

Sarah sourit. Elle avait un prototype de planning collaboratif en Rails depuis 4 mois. Elle l'avait proposé en mai. Tu avais dit « on ne met plus de features dans le legacy ». Elle ne dit rien. Elle n'a pas besoin de le dire.

La pression monte de partout. Le monolithe Rails accumule les rustines et personne ne sait combien de temps il tiendra avant de craquer sous la charge. Clara pousse pour un Head of Product qui va « structurer la roadmap » — ce qui veut dire quelqu'un d'autre qui aura un avis sur tes priorités. Et le code livré en urgence, sans tests, sans review, sent la catastrophe à plein nez. Tu as l'impression d'être assis sur trois bombes à retardement : la dette technique qui s'accumule silencieusement, la guerre politique qui se prépare, et la prod qui pourrait exploser à tout moment. La question n'est pas si ça va péter — c'est laquelle va péter en premier.
EOF
)"

# Divergence point: Clara/Deloitte crisis — branches: dette-technique, guerre-product, prod-en-feu
DIVERGE_DELOITTE=$(git rev-parse HEAD)

git commit --allow-empty -m "$(cat <<'EOF'
Le planning collaboratif est livré en urgence, en 3 semaines, dans le monolithe Rails, avec le prototype de Sarah comme base. C'est fonctionnel, c'est moche, et c'est en prod. Deloitte est content. Clara est contente. Le CEO te tape sur l'épaule.

Puis le lundi suivant, la base de données tombe. 14h23. L'app ne répond plus. Les clients appellent. Le canal Slack #incidents s'allume comme un sapin de Noël.

Tu regardes les métriques. Le CPU de la base PostgreSQL est à 100%. Les connexions sont saturées. La feature de planning collaboratif fait un `SELECT *` sur la table des événements à chaque rafraîchissement. Toutes les 5 secondes. Pour chaque utilisateur connecté. Sans cache. Deloitte a 200 utilisateurs connectés simultanément. Ça fait 2 400 requêtes par minute sur une table de 8 millions de lignes.

Tu as livré une feature qui fonctionne comme un DDoS interne.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Le post-mortem a lieu le mercredi. Toute l'équipe est dans la Disruption Room. L'ambiance est celle d'un enterrement où le mort est la confiance en toi.

Tu affiches la timeline de l'incident. 14h23 : première alerte. 14h28 : PagerDuty sonne. 14h35 : tu réponds (tu étais en COMEX). 14h47 : tu identifies la requête problématique. 15h12 : hotfix déployé. 15h18 : service restauré. Temps d'indisponibilité : 55 minutes.

Lucas prend la parole : « Le hotfix c'est un cache Redis de 30 secondes. C'est 6 lignes de code. Si on avait eu une code review correcte, quelqu'un l'aurait vu avant le merge. » Il ne te regarde pas en disant ça. Il n'a pas besoin. Tout le monde sait que tu as mergé la PR toi-même, vendredi soir, sans review, pour tenir le délai.

Ta crédibilité est en miettes. Le merge sauvage du vendredi soir, l'incident de 55 minutes, les regards de l'équipe au post-mortem — tout ça te poursuit. Tu as besoin de reprendre le contrôle, de prouver que tu sers à quelque chose. Deux réflexes se disputent dans ta tête de CTO blessé : le réflexe de fuite en avant — balancer de l'innovation, de l'IA, du « regardez comme on est modernes » pour faire oublier le fiasco — et le réflexe inverse, celui du contrôle total, verrouiller chaque PR, chaque deploy, chaque virgule, pour que plus rien ne t'échappe. Les deux sont des réponses à la même peur. Aucune des deux n'est saine.
EOF
)"

# Divergence point: post-mortem — branches: ia-everywhere, micromanagement
DIVERGE_POSTMORTEM=$(git rev-parse HEAD)

git commit --allow-empty -m "$(cat <<'EOF'
Mois 8. Tu réalises que tu n'as fait aucun 1-on-1 depuis un mois. Ton calendrier est rempli de : COMEX (2h lundi), Roadmap Review (1h mardi), Sprint Planning (1h30 mercredi), Architecture Meeting (2h mercredi), Stakeholder Sync (1h jeudi), Sprint Review (1h vendredi), Retro (1h30 vendredi). Il reste environ 4 heures par semaine pour faire ton vrai travail. Sauf que tu ne sais plus ce qu'est ton vrai travail.

Tu codes le soir et le week-end. Tu te dis que c'est temporaire. Ça fait 5 mois que c'est temporaire. Tu push des commits à 23h avec des messages comme « fix stuff » et « wip do not review ». Le matin, l'équipe découvre 400 lignes de code non testé dans la branche principale. Personne n'ose rien dire — t'es le CTO.

Kévin marmonne à la machine à café : « Le plus gros générateur de dette technique de la boîte, c'est le mec qui est censé l'éliminer. »
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 9. Les 1-on-1 reprennent. Enfin, tu les reprends parce que RH t'a envoyé un mail intitulé « Rappel : obligation légale d'entretien professionnel ». C'est romantique.

Le 1-on-1 avec Sarah est révélateur. Elle pose son laptop sur la table et dit : « Je vais être directe. Depuis que t'es CTO, la qualité technique a baissé, pas monté. On a deux bases de code, zéro documentation, les deploys sont manuels, et la seule personne qui push du code sans review c'est toi. » Tu ouvres la bouche. « Attends, dit-elle. Je n'ai pas fini. En plus de ça, Kévin, Fatou et Adrien cherchent ailleurs. Je le sais parce qu'ils m'en parlent à moi, pas à toi. »

Le silence qui suit dure 12 secondes. C'est long, 12 secondes de silence quand quelqu'un vient de te dire que ton équipe s'effondre.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 10. Fatou démissionne. Son mail de départ est poli, professionnel, et dévastateur dans sa retenue. « Je remercie l'équipe pour ces deux ans. J'ai beaucoup appris. Je pars pour relever de nouveaux défis. » Traduction : « Je pars parce que le CTO ne sait pas manager et que je n'ai pas eu de promotion en deux ans malgré trois demandes. »

Tu la remplaces. Il te faut 4 mois pour recruter. Pendant ces 4 mois, l'équipe est à 7 au lieu de 8, le workload ne baisse pas, et les 7 restants absorbent le travail de Fatou en plus du leur. Le burnout silencieux s'installe comme une dette technique invisible — tu ne le vois pas dans les métriques, mais il est là dans chaque stand-up où personne ne sourit.

Le nouveau dev arrive en janvier. Il regarde la base de code et dit : « C'est normal qu'il y ait deux projets complètement séparés qui font la même chose ? » Tu changes de sujet.

Le soir, dans le RER, tu fixes ton reflet dans la vitre noire. Dix mois de CTO et le bilan est brutal : une dev partie, une équipe épuisée, deux codebases en guerre, et toi qui ne sais plus si tu es un manager qui code ou un développeur qui joue au chef. La question existentielle te rattrape enfin — celle que tu repoussais depuis le mail du vendredi 17h58. Tu pourrais tout plaquer, partir en freelance et vendre tes cicatrices comme expertise. Tu pourrais ravaler ton ego, admettre que le management s'apprend, et vraiment essayer de devenir le leader que l'équipe mérite. Tu pourrais redescendre dans le code, là où tu es bon, là où les choses ont du sens. Ou tu pourrais ne rien faire et regarder l'équipe se désintégrer sous tes yeux, un départ à la fois.
EOF
)"

# Divergence point: Fatou leaves — branches: freelance-cto, revelation-management, retour-dev, demission-collective
DIVERGE_FATOU=$(git rev-parse HEAD)

git commit --allow-empty -m "$(cat <<'EOF'
Mois 12. Le CEO te convoque. Pas dans la Disruption Room — dans son bureau. La porte est fermée. Mauvais signe. « Les chiffres tech m'inquiètent, dit-il. Le Time-to-Market a doublé, on a eu 4 incidents majeurs en 6 mois, et l'équipe a un turnover de 25%. Clara dit que Product n'arrive plus à livrer ce que les clients demandent. »

Tu commences à expliquer. La dette technique, la migration, la complexité croissante, le recrutement difficile. Il t'interrompt : « Thomas me disait exactement la même chose. Et je l'ai cru pendant deux ans. Puis les clients sont partis. »

Le message est clair sans être dit : tu as 3 mois pour redresser la barre. Sinon, tu seras le prochain Thomas. L'ironie c'est que Thomas, lui, est parti de son plein gré. Toi, tu pourrais ne pas avoir ce luxe.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 13. Tu décides de tout changer. Tu annules la migration NestJS — 7 mois de travail à la poubelle. Tu réinvestis dans le monolithe Rails. Tu mets en place des code reviews obligatoires (pour toi aussi). Tu arrêtes de coder le soir. Tu fais des vrais 1-on-1 chaque semaine.

C'est dur. Chaque commit que tu ne fais pas toi-même te démange. Chaque décision technique prise par quelqu'un d'autre te donne envie d'intervenir. Tu découvres que le plus difficile dans le management, ce n'est pas de prendre des décisions — c'est de laisser les autres en prendre.

Lucas résume la situation avec la brutalité bienveillante qui le caractérise : « Tu as mis un an à comprendre que ton job c'est pas d'écrire du code, c'est d'écrire le contexte dans lequel les autres écrivent du code. » Tu l'encadres mentalement.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 18. Bilan. L'équipe est à 9 personnes — une de plus qu'au début. Le monolithe Rails est toujours là, mais il est plus propre, mieux testé, et il tient la charge. La migration NestJS est un repo archivé sur GitHub avec le tag « lessons-learned ». Le planning collaboratif fonctionne sans faire tomber la prod.

Tu n'es pas un bon CTO. Tu es un CTO passable. Tu fais des erreurs toutes les semaines, mais elles sont plus petites qu'avant. Tu ne codes plus, sauf quand l'équipe te demande un pair-programming — et tu découvres que coder avec quelqu'un est plus gratifiant que coder seul à 23h.

Ton titre LinkedIn dit toujours « CTO ». Mais maintenant, quand quelqu'un te demande « tu fais quoi ? », tu ne réponds plus « je gère la stack technique ». Tu réponds « j'essaie de créer un environnement où les devs peuvent faire leur meilleur travail ». C'est plus long. C'est plus vague. C'est aussi plus honnête.

Le `TODO: refactor this` de 2019 est toujours dans le code. Tu as appris à vivre avec.
EOF
)"

# === BRANCH: feature/architecture-astronaut ===
# Diverges from main at "Première semaine" commit
git checkout -b feature/architecture-astronaut $DIVERGE_FIRST_WEEK

git commit --allow-empty -m "$(cat <<'EOF'
Avant même de regarder le code, tu dessines l'architecture cible. Pas sur un tableau blanc — dans un outil de diagramme professionnel. Excalidraw d'abord, puis Miro quand Excalidraw n'est « pas assez structuré ». Le diagramme fait 3 mètres de large quand tu l'imprimes (tu l'imprimes).

L'architecture cible comprend : un API Gateway, un service mesh, 15 micro-services « domain-driven », un event store, un CQRS layer, un BFF (Backend For Frontend), un service de saga orchestration, et un « data fabric » dont tu ne connais pas la définition exacte mais qui sonne bien dans les ADR (Architecture Decision Records, un format de documentation que tu viens de découvrir et que tu appliques à tout).

L'équipe regarde le diagramme épinglé au mur. Lucas dit : « On dirait le plan du métro de Tokyo. » Adrien dit : « C'est magnifique. » Ce sont les deux réactions les plus honnêtes de la salle.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Tu rédiges des ADR pour tout. ADR-001 : « Pourquoi NestJS plutôt que Express » (14 pages). ADR-002 : « Event Sourcing vs CRUD » (22 pages). ADR-003 : « Monorepo vs Polyrepo » (18 pages, conclusion : monorepo, puis changée en polyrepo deux semaines plus tard, puis rechangée en monorepo). ADR-004 : « Stratégie de branching Git » (11 pages pour choisir entre GitFlow et Trunk-Based, résultat : un hybride custom que personne ne comprend).

Au bout d'un mois, tu as produit 127 pages de documentation d'architecture et zéro ligne de code en production. Le ratio pages/lignes de code est techniquement infini — tu ne peux pas diviser par zéro.

Sarah vient te voir : « Les ADR c'est bien, mais les clients s'en foutent. Ils veulent que le bouton "exporter en PDF" marche. Il est cassé depuis 3 semaines. » Tu notes dans ton carnet : « TODO: fixer bouton PDF ». Puis tu retournes à ADR-005 : « Stratégie de caching multi-niveaux ».
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 3. Tu découvres le Domain-Driven Design. Pas juste le concept — la religion. Tu achètes le livre bleu d'Eric Evans (850 pages), le livre rouge de Vaughn Vernon (650 pages), et tu t'abonnes à trois newsletters DDD. Tu veux modéliser le domaine « plannings » avec des Bounded Contexts, des Aggregates, des Value Objects, et des Domain Events.

Tu organises un « Event Storming » de 2 jours. Toute l'équipe dans une salle avec des post-it orange (commands), bleus (events), jaunes (aggregates), et roses (policies). Au bout de 2 jours, le mur est couvert de 340 post-it. Tu prends une photo. C'est ton post LinkedIn le plus liké : « Incredible Event Storming session with the team! 🧡💙💛 #DDD #EventStorming #TechLeadership ».

Le résultat concret de l'Event Storming : la découverte que le domaine « plannings pour PME » est en fait assez simple et qu'un monolithe bien structuré suffirait. Tu ignores cette conclusion et tu continues vers les micro-services.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 6. L'architecture est devenue un organisme vivant que personne ne maîtrise. Le service de plannings appelle le service d'utilisateurs qui émet un événement capté par le service de notifications qui appelle le service de préférences qui requête le service d'organisations. Pour afficher un planning, 5 services sont sollicités. Si l'un d'eux est lent, toute la chaîne est lente. C'est le distributed monolith — le pire des deux mondes.

Un bug apparaît : certains plannings s'affichent avec les mauvais noms d'utilisateurs. Le debug commence. Le problème traverse 4 services, 3 files de messages, et 2 bases de données. Il faut 3 développeurs et 2 jours pour trouver la cause : un event handler dans le service de notifications consomme des événements dans le désordre parce que Kafka a 3 partitions et pas de clé de partitionnement sur le user ID.

Le fix fait 2 lignes. Le diagnostic a coûté 4 jours-hommes. Dans le monolithe, le même bug aurait été un `User.find(id)` qui retourne le bon résultat par construction.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 9. Tu reçois un mail du CTO d'une boîte concurrente. Il a vu ton talk à Paris.js — « De Rails à la micro-services : retour d'expérience d'une migration ambitieuse ». Il veut te recruter. « On est impressionné par votre expertise en architecture distribuée. On vous offre 120K€ + equity. »

Tu hésites. Pas longtemps. L'offre est 40% au-dessus de ton salaire actuel, et surtout, c'est une chance de recommencer ailleurs sans les conséquences de tes décisions architecturales. Tu pars. L'équipe apprend la nouvelle un lundi matin. Lucas résume la situation : « Il a construit un avion en vol, et il saute en parachute avant l'atterrissage. »

Ta dernière contribution au repo : un fichier `ARCHITECTURE.md` de 45 pages que personne ne lira jamais. Le nouveau CTO arrivera dans 3 mois. Son premier commit : `chore: delete ARCHITECTURE.md`.
EOF
)"

git checkout main

# === BRANCH: feature/conference-driven ===
# Diverges from main at "Première semaine" commit
git checkout -b feature/conference-driven $DIVERGE_FIRST_WEEK

git commit --allow-empty -m "$(cat <<'EOF'
Tu reçois un mail de DevFest Paris. Ils cherchent des speakers. Le sujet proposé : « Du legacy au moderne — comment on a migré un monolithe Rails vers des micro-services ». Tu n'as pas encore commencé la migration. Mais le DevFest est dans 4 mois. D'ici là, tu auras sûrement avancé. Tu soumets le talk. Il est accepté.

C'est le début d'une double vie. Au bureau, tu es un CTO qui galère avec un legacy codebase et une équipe qui doute. Sur scène, tu es un « technology leader » qui partage sa « vision » et son « journey ». Les slides sont magnifiques. Les graphiques sont inspirants. Les citations de Martin Fowler sont bien placées.

Le talk au DevFest se passe bien. 200 personnes, 4.2/5 de rating. Tu reçois 3 demandes d'interview et 2 invitations à d'autres conférences. Le dopamine hit est immédiat. Tu comprends pourquoi les CTO font des confs : c'est plus gratifiant qu'un sprint planning.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Les conférences s'enchaînent. Paris.js en mars, Devoxx en avril, MiXiT à Lyon en mai, Web2Day à Nantes en juin. Tu voyages, tu parles, tu réseautes. Ton profil Twitter passe de 340 à 3 200 followers. Tu es invité sur un podcast tech. Tu écris un article sur Medium qui fait 8 000 vues.

Le problème : tu es absent du bureau 4 jours par mois. Plus les jours de préparation des talks — parce qu'un talk de 45 minutes, c'est 20 heures de préparation. Plus les déplacements. Au total, tu passes environ 30% de ton temps sur les conférences.

L'équipe ne dit rien pendant 3 mois. Puis Sarah dit quelque chose : « C'est cool les confs, mais tu parles de notre migration devant 200 personnes alors qu'ici on n'a même pas un ADR à jour. Tu nous vends à l'extérieur mieux que tu nous gères à l'intérieur. » Le silence après cette phrase est le genre de silence qu'on n'oublie pas.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Tu continues les confs. Pas par vanité (enfin, un peu par vanité), mais parce que tu as découvert un effet secondaire utile : le recrutement. Chaque talk génère 2-3 candidatures spontanées. Des devs qui t'ont vu parler et qui veulent rejoindre « l'équipe qui fait la migration moderne ».

L'ironie : ils rejoignent une équipe dont le CTO est absent 30% du temps, dont la migration n'avance pas, et dont la stack réelle est un monolithe Rails que tu ne montres jamais dans tes slides. Tu recrutes des gens sur une promesse technologique qui n'existe que dans tes présentations Keynote.

Le jour où un nouveau recruté découvre la base de code réelle et dit « C'est ça le code ? Je pensais que vous étiez en micro-services NestJS », tu bafouilles une explication sur les « phases de transition ». Son visage passe par les mêmes étapes du deuil que Théo — le rockstar recruté par la startup.

Il démissionne au bout de 3 mois. Période d'essai non renouvelée. Il avait été recruté sur un mensonge — pas un mensonge intentionnel, mais un mensonge quand même. La dette technique la plus insidieuse est celle que tu crées dans la confiance.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 10. Un tweet circule : « Marrant de voir le CTO de [ta boîte] faire des talks sur la migration micro-services alors que leur app crash régulièrement et que le Whois montre un serveur Rails unique chez Scaleway 😂 ». Le tweet fait 480 likes. Un thread se développe. Des gens qui vérifient, qui creusent, qui comparent tes slides avec la réalité.

C'est ton « moment Potemkine ». La façade s'effondre en public. Ton CEO voit le thread (Clara le lui a envoyé avec un emoji « 👀 »). Il te convoque. « Tu pars en conf parler d'une migration qu'on ne fait pas, avec un code qu'on n'a pas, et maintenant on est ridicules sur Twitter. »

Tu annules tes 3 prochains talks. Tu supprimes le lien Twitter de ta bio LinkedIn. Tu retournes au bureau et tu fais des 1-on-1. Lucas dit : « Content de te revoir. » Ce n'est pas sarcastique. Ou peut-être un peu.
EOF
)"

git checkout main

# === BRANCH: feature/build-vs-buy ===
# Diverges from main at "Mois 2" audit commit
git checkout -b feature/build-vs-buy $DIVERGE_AUDIT

git commit --allow-empty -m "$(cat <<'EOF'
Tu n'aimes pas les dépendances. Les services tiers, les SaaS, les librairies externes — tout ça, c'est du code que tu ne contrôles pas. Et un CTO contrôle tout. Ou devrait.

Premier acte de souveraineté technique : remplacer Sentry par un système de monitoring custom. « Sentry coûte 89 €/mois. On peut faire la même chose nous-mêmes. » Tu assignes Kévin dessus. Il passe 3 semaines à construire un collecteur d'erreurs, un dashboard, et un système d'alertes. Le résultat fonctionne — pour les 20 cas d'usage couverts sur les 200 que Sentry gère.

Coût de Sentry : 89 €/mois = 1 068 €/an. Coût de la solution maison : 3 semaines de Kévin à 50K/an = ~2 900 €. Plus la maintenance future. Tu as dépensé 3x le prix de Sentry pour obtenir 10% de ses fonctionnalités. Mais c'est TON 10%.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
L'appétit vient en mangeant. Après Sentry, tu remplaces Datadog par un Grafana/Prometheus custom (4 semaines). Puis SendGrid par un serveur SMTP interne (2 semaines, les mails tombent dans les spams 40% du temps). Puis Stripe par un système de facturation maison (« Stripe prend 1.4% + 0.25€ par transaction, c'est du vol »).

Le système de facturation maison est le chef-d'œuvre. Tu y consacres Adrien pendant 6 semaines. Le résultat gère les paiements par carte, les abonnements, les factures PDF, et le prélèvement SEPA. Il ne gère pas : le 3D Secure (obligation légale), les remboursements partiels, la TVA multi-pays, les webhooks de retry, et la conformité PCI-DSS.

Le jour où un client conteste un paiement et que la banque te demande ton certificat PCI-DSS que tu n'as pas, tu réactives Stripe en urgence. Adrien te regarde avec l'expression d'un homme dont le travail vient de finir à la poubelle. Il ne dit rien. Il n'a pas besoin.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Le point culminant du NIH syndrome (Not Invented Here) arrive quand tu décides de remplacer GitHub par un Gitea auto-hébergé. « On paie 21 $ par mois par utilisateur pour GitHub Enterprise. Gitea est gratuit. »

L'installation de Gitea prend une journée. La migration des repos prend 3 jours. La migration des CI/CD de GitHub Actions vers un Jenkins auto-hébergé prend 3 semaines. Le résultat : un serveur Gitea qui crash tous les mardis (le cron de backup et le CI tournent en même temps et saturent le CPU), un Jenkins avec 47 plugins dont 12 sont deprecated, et une équipe qui a perdu Copilot, les GitHub Code Spaces, les Security Alerts, et les PR reviews intégrées.

Au bout de 2 mois, Sarah pose la question fatale : « On a économisé combien au total ? » Tu fais le calcul. Le coût GitHub : 168 $/mois. Le coût du serveur Gitea + Jenkins + le temps passé à maintenir : environ 600 €/mois en infra + 2 jours par mois de maintenance. Tu ne partages pas le calcul. Tu remigres vers GitHub le mois suivant. Personne ne commente. La dignité, parfois, c'est le silence collectif.
EOF
)"

git checkout main

# === BRANCH: feature/hire-seniors-only ===
# Diverges from main at "Mois 2" audit commit
git checkout -b feature/hire-seniors-only $DIVERGE_AUDIT

git commit --allow-empty -m "$(cat <<'EOF'
Tu as une politique de recrutement simple : que des seniors. Minimum 5 ans d'expérience. Minimum 3 langages maîtrisés. Minimum 2 scale-ups au CV. Pas de juniors — « on n'a pas le temps de former ».

Le recrutement commence. Tu reçois 50 candidatures pour 2 postes. Tu en élimines 40 parce qu'ils n'ont « que » 4 ans d'expérience. Tu fais passer 10 entretiens techniques de 4 heures chacun. Le format : un coding challenge en live, un system design, un code review, et un entretien « culture fit » (où tu poses des questions comme « Quel est ton avis sur les tabs vs spaces ? » et tu élimines ceux qui disent tabs).

Résultat après 2 mois de recrutement : 2 offres envoyées. 1 refusée (le candidat a choisi Google). 1 acceptée. Tu as recruté une seule personne en 2 mois. Le coût du processus — ton temps + celui de l'équipe — est d'environ 15 000 € en jours-homme.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Le senior recruté s'appelle Marc. 12 ans d'expérience. Ex-Google, ex-Criteo, ex-startup licorne. CV parfait. Son premier jour, il demande un MacBook Pro M3 Max, un écran 5K, un clavier mécanique custom, et un bureau debout. Tu dis oui à tout — les seniors ont des standards.

Semaine 1 : Marc audite le code. Il produit un document de 30 pages intitulé « Architecture Review & Strategic Recommendations ». C'est brillant. C'est pertinent. C'est exactement ce que tu aurais pu écrire toi-même si tu avais eu le temps. Mais Marc est payé 78K pour l'écrire, et toi tu es payé 85K pour le lire.

Semaine 3 : Marc n'a toujours pas commit de code. Il est en « phase de compréhension ». Il lit, il questionne, il documente. Les autres devs commencent à murmurer : « Il fait quoi, Marc, concrètement ? »

Semaine 5 : Marc ouvre sa première PR. 47 lignes. Parfaites. Testées. Documentées. Une par jour. Son rythme de croisière est de 47 lignes parfaites par jour. Ton besoin est de 200 lignes fonctionnelles par jour. Il y a un gap. Tu ne sais pas comment en parler sans avoir l'air de critiquer un type plus expérimenté que toi.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 4. L'équipe est composée de 6 seniors et 0 juniors. Chaque meeting technique est un débat d'architectes. Le stand-up dure 40 minutes parce que chaque ticket génère une discussion de design. Les PR reviews sont des dissertations. Le code est impeccable et le delivery est catastrophique.

Tu réalises le paradoxe des seniors : chaque senior a des opinions fortes, informées, et souvent contradictoires. Marc veut du DDD. Sarah veut du pragmatisme. Adrien veut du Rust. Lucas veut la paix. Quand tu mets 6 experts dans une salle, tu n'obtiens pas 6x plus de productivité — tu obtiens 6x plus de débats.

Un jour, une tâche simple — ajouter un champ « téléphone » dans le formulaire d'inscription — prend 3 jours. Pas parce que c'est compliqué, mais parce que Marc veut valider le numéro avec une librairie de parsing E.164, Sarah veut un composant React custom avec masque de saisie, Adrien veut stocker le numéro dans un format normalisé, et Lucas veut juste un `<input type="tel">`.

Un junior aurait ajouté un input et une colonne en 2 heures. Mais tu n'as pas de junior. Tu as 6 architectes pour un champ de formulaire.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 6. Tu recrutes un junior. Pas par choix — par nécessité. Le marché des seniors est sec et tu ne peux plus attendre. Emma sort d'un bootcamp de 6 mois. Son CV tient sur une page. Son portfolio contient un clone de Twitter, une to-do app, et un jeu en JavaScript. Tes seniors la regardent avec perplexité.

En 3 mois, Emma a livré plus de features que Marc. Pas parce qu'elle est meilleure — parce qu'elle n'a pas d'opinions. Elle ne débat pas du pattern idéal. Elle ne propose pas de réécrire le module. Elle prend le ticket, elle code, elle push, elle prend le ticket suivant. Son code n'est pas parfait — Sarah corrige souvent le naming, Lucas refactore parfois la structure — mais il est fonctionnel et il est là.

Marc, pendant ce temps, a passé 2 semaines à écrire un RFC (Request For Comments) pour standardiser les conventions de nommage des variables dans le projet. Le document fait 12 pages. Emma ne l'a pas lu. Son code est quand même cohérent.

Tu aurais pu recruter 3 Emma pour le prix d'un Marc. L'aurais-tu dû ? La réponse est compliquée. Mais tu commences à comprendre qu'une équipe, c'est un orchestre — pas un groupe de solistes.
EOF
)"

git checkout main

# === BRANCH: feature/open-source-obsession ===
# Diverges from main at "Mois 2" audit commit
git checkout -b feature/open-source-obsession $DIVERGE_AUDIT

git commit --allow-empty -m "$(cat <<'EOF'
Tu as une révélation un dimanche soir en lisant le blog de Gitlab : et si on open-sourçait notre code ? Les avantages sont évidents : transparence, contributions externes, recrutement facilité, crédibilité technique. Les inconvénients sont listés dans un paragraphe que tu ne lis pas.

Tu proposes l'idée au CEO. Il est enthousiaste — « open source, c'est moderne, non ? ». Le juridique (un avocat externe facturé 200 €/h) est moins enthousiaste. « Votre avantage concurrentiel, c'est votre code. Si vous l'open-sourcez, n'importe qui peut le copier. — Mais on aura la communauté ! » L'avocat soupire. C'est le soupir universel des avocats face aux CTO idéalistes.

Tu publies le repo principal en AGPL-3.0 un mardi à 14h. Tu tweetes : « Excited to announce that [produit] is now open source! 🎉 #opensource #transparency ». 89 likes. 3 retweets. Zéro star sur GitHub.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Semaine 2 du projet open source. Tu reçois ta première issue GitHub. Elle dit : « L'installation ne marche pas. La doc dit de lancer `docker-compose up` mais il y a 12 services et 47 variables d'environnement non documentées. Aussi, le fichier `.env.example` référence une API key Stripe en prod. »

L'API key Stripe en prod. Dans le repo public. Tu te jettes sur le dashboard Stripe pour la révoquer. Elle est toujours active. Tu la révoques en 30 secondes. Puis tu vérifies le reste du code. Tu trouves : 3 mots de passe en dur dans les fichiers de config, une clé API SendGrid dans un test unitaire, et le secret JWT hardcodé en tant que `"supersecret123"`.

Le nettoyage prend une semaine. Tu fais un `git filter-branch` pour supprimer l'historique sensible, ce qui casse tous les forks existants (il y en a 2 : un bot et un étudiant indien).

Sarah te regarde avec l'expression de quelqu'un qui avait prévenu. Elle avait prévenu. Par mail. Le 14 mars. Tu ne l'avais pas lu.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 3 du projet open source. Les contributions arrivent. Pas celles que tu espérais. Tu reçois : 4 PR qui corrigent des typos dans le README, 1 PR qui ajoute un traducteur chinois (il traduit le mot « Login » et rien d'autre), 2 issues qui demandent si le projet est encore maintenu (il a 3 semaines), et 1 PR de 2 000 lignes par un inconnu qui « migre tout sur Deno ».

La PR Deno est fascinante dans son ambition. Le contributeur a réécrit le système d'authentification, changé tous les imports, remplacé Express par Oak, et ajouté un fichier `deno.json`. Rien ne compile. Les tests ne passent pas. Mais le message de PR dit « This is the future ».

Tu passes 2 heures à rédiger un commentaire diplomatique pour refuser la PR. Le contributeur répond : « Typical corporate mentality. This is why open source is dying. » Puis il ouvre 4 issues en 10 minutes pour signaler des « critical security vulnerabilities » (ce sont des warnings ESLint).

Tu comprends pourquoi les mainteneurs open source font des burnouts.
EOF
)"

git checkout main

# === BRANCH: feature/resume-driven-dev ===
# Diverges from main at "Mois 2" audit commit
git checkout -b feature/resume-driven-dev $DIVERGE_AUDIT

git commit --allow-empty -m "$(cat <<'EOF'
Tu ne l'admettras jamais à voix haute, mais le choix de la stack n'est pas guidé par les besoins du produit. Il est guidé par ce que tu veux apprendre et mettre sur ton CV. Tu es CTO, mais tu penses déjà au poste d'après. Et le poste d'après, il demande Kubernetes, Kafka, et Rust.

Tu ajoutes Kafka à l'architecture. L'équipe a besoin d'un message broker simple — Redis Pub/Sub suffirait. Mais Kafka, ça sonne mieux en conférence. Et en entretien. Tu as même un argument technique prêt : « On va avoir besoin de replay des événements pour l'audit. » Personne n'a jamais demandé de replay. Personne ne demandera jamais.

Adrien est aux anges. Il peut enfin écrire du Rust — le service de parsing des fichiers CSV importés sera « le composant le plus performant de l'architecture ». Les fichiers CSV font en moyenne 200 lignes. La performance n'est pas un problème. Mais le PR d'Adrien fait 3 000 lignes de Rust magnifiquement inutile.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Tu introduces aussi GraphQL. Le frontend consomme 5 endpoints REST simples. Mais GraphQL, c'est « flexible » et « moderne ». Tu passes deux semaines à configurer Apollo Server, à écrire les resolvers, à gérer le N+1 problem avec DataLoader, et à mettre en place le caching.

Le résultat : les 5 endpoints REST sont maintenant 1 endpoint GraphQL qui fait la même chose mais avec 4x plus de code, un temps de réponse 30% plus lent (le resolver fait du batching suboptimal), et une complexité de débogage qui a triplé parce que toutes les erreurs passent par le même endpoint.

Kévin, le dev React, est le seul qui interagit avec l'API. Son feedback : « Avant, je faisais `fetch('/api/plannings')`. Maintenant, je dois écrire une query GraphQL de 15 lignes, la passer dans un hook Apollo, gérer le cache normalisé, et parser les types générés par codegen. Pour la même donnée. » Tu lui dis que c'est « un investissement pour le futur ». Le futur ne répond pas.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Six mois plus tard, le stack ressemble au CV idéal d'un architecte cloud senior : Kubernetes, Kafka, GraphQL, Rust (un micro-service), Terraform, ArgoCD, Istio, Prometheus, Grafana, Jaeger, PagerDuty. C'est impressionnant sur un schéma d'architecture. C'est un cauchemar à maintenir pour une équipe de 8 personnes.

Chaque technologie nécessite quelqu'un qui la comprend. Kubernetes, c'est Kévin (qui a lu la doc). Kafka, c'est toi (qui as suivi un tuto Confluent). Rust, c'est Adrien (qui refuse de toucher à autre chose). Terraform, c'est Fatou (qui est partie, donc personne). Le bus factor de chaque composant est de 1. Si une personne tombe malade, un pan entier de l'infrastructure devient une boîte noire.

Un candidat en entretien te demande : « Pourquoi cette stack pour une app de plannings de 2 000 utilisateurs ? » Tu réponds « anticipation de la croissance ». Il hoche la tête. Il sera recruté. Il démissionnera dans 6 mois quand il comprendra que la croissance anticipée n'arrivera jamais.
EOF
)"

git checkout main

# === BRANCH: feature/rewrite-from-scratch ===
# Diverges from main at "Mois 2" audit commit
git checkout -b feature/rewrite-from-scratch $DIVERGE_AUDIT

git commit --allow-empty -m "$(cat <<'EOF'
Tu as lu l'article de Joel Spolsky « Things You Should Never Do, Part I » — celui qui explique pourquoi réécrire un logiciel from scratch est la pire décision stratégique qu'une boîte puisse prendre. Tu l'as lu, tu l'as compris, et tu vas quand même le faire. Parce que « notre cas est différent ».

Tu présentes le plan à l'équipe : 6 mois de réécriture complète. Nouveau repo, nouvelle stack, nouvelle architecture. Le monolithe Rails sera remplacé par un ensemble de micro-services NestJS communicant par événements via RabbitMQ, avec un frontend React, le tout orchestré par Kubernetes.

Adrien lève la main : « Combien de micro-services ? » Tu affiches le diagramme d'architecture. Il y a 23 boîtes sur le schéma, reliées par 47 flèches. Adrien sourit pour la première fois depuis ton arrivée. Le reste de l'équipe ne sourit pas.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 1 de la réécriture. L'équipe configure l'infrastructure. Kubernetes sur AWS EKS, Terraform pour le provisioning, ArgoCD pour le déploiement continu, Istio pour le service mesh, Prometheus + Grafana pour le monitoring. C'est une cathédrale d'outils. Le premier micro-service (un service d'authentification de 200 lignes de code métier) est déployé au bout de 3 semaines.

Le coût AWS du premier mois : 3 400 €. Le monolithe Rails coûtait 180 € par mois sur un VPS Scaleway. C'est une multiplication par 19 de l'infrastructure, pour un service qui fait la même chose, mais de manière « scalable ».

Sarah calcule : « Au rythme actuel, si chaque micro-service prend 3 semaines, les 23 services seront prêts dans 69 semaines. Soit 16 mois. Pas 6. » Tu lui expliques que les premiers services sont toujours les plus longs, que ça va accélérer. C'est ce que disent tous les CTO. C'est toujours faux.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 3. Le premier vrai problème arrive. Les micro-services doivent partager des données. Le service « utilisateurs » a besoin d'informations du service « organisations » qui a besoin d'informations du service « plannings ». Tu as trois options : API synchrone (couplage fort), événements asynchrones (complexité massive), ou base de données partagée (ce qui revient à un monolithe distribué).

Tu choisis les événements. L'équipe passe un mois à implémenter un système d'event sourcing avec CQRS. Personne dans l'équipe n'a jamais fait d'event sourcing. Toi non plus, mais tu as lu un livre de Martin Fowler. La moitié d'un livre, en fait. Le début.

Le résultat : un système où chaque action utilisateur déclenche une cascade de 14 événements à travers 7 services, avec une latence totale de 3 secondes pour créer un planning. Dans le monolithe Rails, ça prenait 200 millisecondes. Tu appelles ça « le coût de la scalabilité ». Lucas l'appelle « une régression de performance de 1500% ».
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 5. La réécriture a atteint 40% des fonctionnalités du monolithe. Mais le monolithe, lui, a continué d'évoluer — les clients demandent des features, et on ne peut pas leur dire « attendez 6 mois qu'on finisse de réécrire ». Les 40% reconstruits sont déjà en retard sur la réalité.

C'est le paradoxe de Zénon de la réécriture : à chaque pas que tu fais vers la cible, la cible avance d'un demi-pas. Tu ne rattrapes jamais le monolithe parce que le monolithe ne t'attend pas.

Kévin propose « d'arrêter toutes les features sur le legacy ». Clara répond par un mail de 4 paragraphes dont le résumé est : « Allez-vous foutre. Les clients paient maintenant, pas dans 6 mois. » Tu transfères le mail à l'équipe avec le commentaire « On va trouver un compromis ». Le compromis, c'est que rien ne change et tout le monde est mécontent.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 8. Le CEO demande une démo de la nouvelle plateforme. Tu fais un run-through la veille. Le service d'auth marche. Le service de plannings marche. Le service de notifications ne marche pas (le broker RabbitMQ a un bug de reconnexion qui fait perdre les messages un cas sur vingt). Le service de facturation est un stub qui retourne des données en dur.

La démo se passe bien — parce que tu suis un script précis qui évite les parties cassées. Le CEO est impressionné : « C'est rapide et moderne ! » Il ne voit pas que derrière l'interface React flambant neuve, 60% des appels API tombent dans un fallback qui redirige silencieusement vers... le monolithe Rails.

Tu as construit un SPA React qui sert de façade à un monolithe Rails qu'on était censé remplacer. C'est le Potemkine du logiciel. Si le CEO cliquait à un mauvais endroit, tout s'effondrerait. Il ne clique pas. Ce jour-là, Dieu existe et il protège les CTO menteurs.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 12. La réécriture est officiellement abandonnée. Pas annoncée comme abandonnée — « mise en pause pour se concentrer sur les priorités business ». La nuance est purement politique. Le repo « konnekt-v2 » est archivé. Le message de commit final, poussé par toi à 2h du matin, dit : « chore: archive project ».

Bilan : 12 mois de travail, 4 développeurs à temps plein, environ 280 000 € en salaires, 41 000 € en infrastructure AWS, un turnover de 2 personnes qui sont parties « pour des raisons personnelles » (la raison personnelle étant qu'elles ne supportaient plus de réécrire des choses qui marchaient déjà).

Le monolithe Rails est toujours là. Il tourne toujours. Il est toujours moche. Mais il fait le taf, comme un vieux diesel qui refuse de mourir. Tu le regardes avec un respect nouveau — le respect qu'on accorde aux choses qu'on a essayé de tuer et qui ont survécu.
EOF
)"

git checkout main

# === BRANCH: feature/dette-technique ===
# Diverges from main at "Mois 7. Clara/Deloitte" commit
git checkout -b feature/dette-technique $DIVERGE_DELOITTE

git commit --allow-empty -m "$(cat <<'EOF'
Tu découvres le concept de « dette technique » en lisant un article de Ward Cunningham. C'est une révélation. Tout ce qui ne va pas dans le code a un nom. Et comme toute dette, elle a des intérêts. Tu décides de quantifier la dette technique de la boîte. Tu crées un spreadsheet avec 147 lignes de « dette identifiée ». Chaque ligne a une estimation en jours de travail et une « charge d'intérêt » mensuelle.

Total : 847 jours de travail pour rembourser la dette technique. Soit 3,5 ans pour un développeur seul. Ou 5 mois pour toute l'équipe si elle ne faisait rien d'autre. Ce qui, bien sûr, est impossible parce que les clients veulent des features et pas un code plus propre.

Tu présentes le spreadsheet au CEO. Il le regarde, regarde la dernière ligne — « Coût estimé de non-résolution : 120K€/an en productivité perdue » — et dit : « C'est beaucoup. Fais un plan. » Tu fais un plan. Il est ajouté au backlog. Priorité : basse.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Tu négocies le « 20% tech ». Un jour par semaine, l'équipe peut travailler sur la dette technique au lieu des features. Clara est contre (« les clients attendent »), Vincent est contre (« la roadmap n'a pas de marge »), le CEO est pour (parce que tu as mis dans le plan que ça « réduirait les incidents de 40% »).

Le premier vendredi tech, l'équipe est enthousiaste. Sarah migre les tests de Minitest vers RSpec. Lucas refactore le controller monstrueux de 2 300 lignes. Adrien réécrit le parser CSV en Rust (encore). Kévin met à jour 47 dépendances npm dont 12 ont des vulnérabilités critiques.

Le deuxième vendredi, l'enthousiasme baisse. Le CEO envoie un mail à 14h : « Un client important a un bug urgent, est-ce que quelqu'un peut regarder ? » Le vendredi tech se transforme en vendredi bug-fix. Le troisième vendredi est annulé pour un « sprint spécial ». Le quatrième aussi. Le 20% tech devient du 5% tech, puis du 0%, avec la promesse permanente qu'on « reprendra la semaine prochaine ».

La dette technique continue de s'accumuler. Les intérêts sont composés. Et contrairement à la dette financière, personne ne t'envoie de relance.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 10. La dette technique a atteint le point critique. Le déploiement prend 55 minutes. La suite de tests (les 14% qui existent) met 25 minutes à passer. La base de données a 47 migrations dont 3 sont marquées « skip in production — manually applied ». Il y a un fichier `.env.production.old.backup.v2.final` dans le repo qui contient des credentials actifs.

Le symptôme le plus visible : chaque feature prend 3x plus de temps qu'estimé. Pas parce que les devs sont lents — parce que chaque modification touche 6 fichiers non testés, casse 2 trucs inattendus, et nécessite un déploiement de 55 minutes pour vérifier que ça marche. Le feedback loop est si long que les devs codent à l'aveugle.

Vincent vient te voir : « Pourquoi tout prend si longtemps ? » Tu lui montres le spreadsheet de la dette. Il fait 247 lignes maintenant. Il le regarde. Il soupire. Pour la première fois, il comprend. Pas parce que tu as bien expliqué — parce que la douleur est devenue visible même pour quelqu'un qui ne lit pas le code.

Vous êtes enfin d'accord sur quelque chose : il faut payer la dette. Il vous faudra 6 mois pour convaincre le CEO que c'est plus important que la prochaine feature.
EOF
)"

git checkout main

# === BRANCH: hotfix/guerre-product ===
# Diverges from main at "Mois 7. Clara/Deloitte" commit
git checkout -b hotfix/guerre-product $DIVERGE_DELOITTE

git commit --allow-empty -m "$(cat <<'EOF'
Clara embauche un Head of Product : Vincent. Il arrive un lundi avec un Moleskine, un stylo Mont Blanc, et des opinions. Beaucoup d'opinions. Sur le produit, sur l'UX, sur la roadmap, et surtout — sur la tech.

Premier meeting à trois (toi, Clara, Vincent). Vincent ouvre son Moleskine : « J'ai interviewé 15 clients. Ils veulent trois choses : l'intégration Google Calendar, l'app mobile, et les notifications en temps réel. Je propose qu'on livre les trois d'ici 2 mois. »

Tu ouvres ton laptop : « L'intégration Google Calendar, c'est 3 semaines si on a une API propre, ce qui n'est pas le cas. L'app mobile, c'est 4 mois minimum si on part de zéro. Les notifications temps réel, c'est faisable en WebSocket mais ça implique de revoir l'architecture. Deux mois pour les trois, c'est non. »

Vincent te regarde : « Le client s'en fiche de l'architecture. Il veut que ça marche. » Et c'est ainsi que commence la guerre.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
La guerre Tech vs Product est un classique. Tu l'as lue dans les livres. Tu ne pensais pas que c'était aussi vicieux en vrai. Les batailles se jouent dans les meetings, les Slack, et les mails au CEO.

Vincent veut livrer vite. Tu veux livrer propre. Vincent propose des estimations « business » (2 semaines pour un feature). Tu proposes des estimations « tech » (6 semaines pour la même feature). La réalité est entre les deux, mais personne ne cherche le milieu — chacun défend son extrême.

Le CEO tranche toujours du côté de Vincent. Normal : Vincent parle de clients, de churn, de revenue. Tu parles de dette technique, de scalabilité, de tests. En COMEX, « nos tests de non-régression sont à 60% » pèse moins que « Deloitte menace de partir ».

Tu réalises que dans une startup, la tech est un centre de coûts. Le produit est un centre de revenus. Et les centres de coûts ne gagnent jamais les arbitrages.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 6 de la guerre. Tu as perdu toutes les batailles stratégiques. L'intégration Google Calendar a été livrée en 2 semaines (hacky, buggy, mais fonctionnelle). L'app mobile est un wrapper WebView autour du site responsive (Vincent appelle ça « une app native », tu appelles ça un mensonge). Les notifications utilisent du polling toutes les 30 secondes (pas du WebSocket, pas du temps réel, mais « assez temps réel pour les clients »).

Le code est un champ de bataille. Des `// TODO: refactor when we have time` jonchent les fichiers comme des obus non explosés. Les tests ont été « temporairement désactivés » pour livrer plus vite — c'était il y a 4 mois. Le deploy prend 45 minutes parce que personne n'a le temps d'optimiser le CI.

Mais les métriques business sont bonnes. Le churn a baissé de 15%. Le NPS est monté à 42. Le MRR augmente de 8% par mois. Vincent a raison sur les résultats. Tu as raison sur les conséquences. Le problème, c'est que les résultats sont visibles aujourd'hui et les conséquences ne le seront que dans 6 mois.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Les conséquences arrivent. Mois 10. Le code livré à la va-vite commence à craquer. L'intégration Google Calendar perd des événements 1 fois sur 50 — ça fait 200 événements perdus par mois sur la base client. Le wrapper WebView crash sur les Samsung Galaxy A bas de gamme (30% du parc Android en France). Les « notifications temps réel » arrivent parfois avec 5 minutes de retard, ce qui, pour un outil de planning, est un problème existentiel.

Le support client explose. Les tickets passent de 40 à 180 par semaine. Vincent blâme la tech : « Le code n'est pas fiable. » Tu blâmes le product : « Tu nous as forcé à livrer sans qualité. » Le CEO vous convoque ensemble : « Je m'en fous de qui a raison. Réglez ça. »

Vous passez un week-end entier à trier les bugs par priorité. Pour la première fois, vous êtes d'accord sur quelque chose : c'est la merde. C'est le début d'une alliance improbable — les meilleures collaborations naissent parfois des pires conflits.
EOF
)"

git checkout main

# === BRANCH: hotfix/prod-en-feu ===
# Diverges from main at "Mois 7. Clara/Deloitte" commit
git checkout -b hotfix/prod-en-feu $DIVERGE_DELOITTE

git commit --allow-empty -m "$(cat <<'EOF'
Vendredi 17h42. Tu as un pied dans l'ascenseur quand ton téléphone vibre. PagerDuty. Puis Slack. Puis un SMS du CEO : « L'APP MARCHE PLUS ». Avec les majuscules. Le CEO ne met jamais de majuscules. C'est grave.

Tu retournes à ton bureau. Le dashboard Grafana est rouge. Pas orange, pas jaune — rouge. Le service principal ne répond plus. Le load balancer renvoie des 502 en boucle. Les healthchecks échouent. Les pods Kubernetes sont dans un cycle de CrashLoopBackOff.

Tu rejoins le canal #incident. Kévin est déjà là. « Le déploiement de 17h30 a tout pété. » Tu vérifies : le déploiement de 17h30, c'était une PR de 3 lignes qui changeait la couleur d'un bouton. Comment 3 lignes de CSS peuvent-elles faire tomber la prod ? C'est la question qui résume toute l'ingénierie logicielle.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
L'enquête commence. Les 3 lignes de CSS sont innocentes. Mais le pipeline de déploiement a aussi déclenché une migration de base de données en attente depuis 3 jours — un `ALTER TABLE` sur la table principale de 12 millions de lignes. L'ALTER a posé un lock exclusif sur la table. Pendant que la migration tournait, aucune requête ne passait. PostgreSQL a accumulé 4 000 connexions en attente, puis a explosé.

La migration était dans le code depuis mercredi. Personne ne l'avait remarquée parce que les migrations ne s'exécutent qu'au déploiement, et personne n'avait déployé depuis mercredi. C'est Kévin qui l'avait ajoutée. « Je pensais que ça serait instantané, dit-il. C'est juste un `ADD COLUMN`. » Sur une table de 12 millions de lignes. Sans `CONCURRENTLY`.

Le fix : rollback de la migration, redémarrage des pods, puis prière silencieuse. Il est 19h23 quand la prod revient. Les clients du fuseau US n'ont rien vu. Les clients français ont perdu 2 heures de planning un vendredi soir. Ils appellent lundi. Tous.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Le post-mortem révèle des choses que tu aurais préféré ne pas savoir. Il n'y a pas de process de review des migrations. Il n'y a pas de déploiement canary. Le rollback a été fait manuellement par Kévin qui a tapé `kubectl rollout undo` à la main. Le monitoring alertait sur le CPU mais pas sur le nombre de connexions PostgreSQL. Les backups automatiques sont configurés mais n'ont jamais été testés — quand tu les testes, tu découvres qu'elles sont corrompues depuis octobre.

Tu rédiges un plan d'action de 15 points. Tu crées un canal #incident-response. Tu mets en place un on-call rotatif (qui va faire démissionner Fatou deux mois plus tard parce qu'être d'astreinte à 45K€ sans prime, c'est du bénévolat). Tu imposes les migrations `CONCURRENTLY`. Tu configures PagerDuty correctement.

La prod ne retombera pas — pendant 3 semaines. Puis un mardi à 11h, le certificat SSL expire. Personne ne l'avait renouvelé. Le monitoring ne le surveillait pas. Tu n'avais pas de point 16 dans ton plan d'action.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Le troisième incident en deux mois est le plus humiliant. Un stagiaire en test push un commit sur la branche `main` au lieu de sa branche feature. Le CI/CD déploie automatiquement. En prod. Le commit contient un `console.log("bite")` dans le header du site, visible par tous les clients.

Le temps de détection : 47 minutes. Le temps de correction : 3 minutes. Le temps pour récupérer la confiance de Deloitte : 3 réunions, 2 mails d'excuses officiels, et un credit note de 5 000 €.

Le CEO te demande : « Comment un stagiaire peut-il déployer n'importe quoi en prod tout seul ? » La réponse est : parce que tu as configuré le CI/CD pour que chaque merge sur `main` déclenche un déploiement automatique, sans gate, sans approval, sans environnement de staging. Tu appelais ça du « continuous deployment ». C'est effectivement continu — y compris les catastrophes.
EOF
)"

git checkout main

# === BRANCH: feature/ia-everywhere ===
# Diverges from main at post-mortem commit
git checkout -b feature/ia-everywhere $DIVERGE_POSTMORTEM

git commit --allow-empty -m "$(cat <<'EOF'
Le CEO revient d'un dîner avec d'autres CEOs. « Tout le monde fait de l'IA. Il faut qu'on en fasse aussi. » Tu lui demandes quel problème l'IA résoudrait pour les clients. Il te regarde comme si tu avais posé une question piège. « L'IA, c'est pas pour résoudre un problème. C'est pour être dans le marché. »

Tu crées un ticket JIRA : « Ajouter de l'IA au produit ». La description : « À définir ». La priorité : « Haute ». L'estimation : « ? ». C'est le ticket le plus honnête de tout le backlog.

Brainstorm avec l'équipe. Les idées fusent : IA pour prédire les absences (on n'a pas les données), IA pour optimiser les plannings (c'est un problème NP-complet), IA pour résumer les notes de réunion (les clients n'ont pas de notes de réunion), IA pour générer des excuses de retard (la seule idée réellement utile, mais on ne peut pas la vendre).

Tu optes pour le classique : un chatbot.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Le chatbot s'appelle « PlanBot ». Son job : répondre aux questions des utilisateurs sur la plateforme. En pratique, c'est un wrapper autour de GPT-4 avec un prompt système de 200 mots et un accès à la documentation produit via un RAG (Retrieval-Augmented Generation) configuré en 2 jours.

Le premier test interne est prometteur. Tu demandes à PlanBot : « Comment créer un planning ? » Il répond avec une procédure claire et précise de 5 étapes. Tu es content. Le CEO est content. Clara veut le mettre dans la landing page.

Le deuxième test est moins prometteur. Un client demande : « Pourquoi mon planning a disparu ? » PlanBot répond : « Les plannings peuvent disparaître pour plusieurs raisons. Voici comment en créer un nouveau ! 😊 » Le client voulait récupérer ses données, pas un tutoriel. PlanBot a répondu comme un FAQ bot des années 2010, mais avec plus de tokens et 4 000 fois le coût.

Le troisième test est catastrophique. Un client demande : « Combien coûte l'abonnement Pro ? » PlanBot invente un prix : « L'abonnement Pro coûte 29,99 € par mois. » Le vrai prix est 49 €. Tu viens de créer un vendeur qui fait des remises non autorisées.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Tu ajoutes des garde-fous. Beaucoup de garde-fous. Le prompt système fait maintenant 2 000 mots et contient 47 instructions dont « Ne jamais mentionner un prix », « Ne jamais promettre une fonctionnalité qui n'existe pas », « Ne jamais dire que c'est un bug », et « En cas de doute, dire "Je vous transfère vers un humain" ».

Le résultat : PlanBot répond à 80% des questions par « Je vous transfère vers un humain ». Le support n'a pas diminué — il a augmenté, parce que les clients essaient d'abord le bot (30 secondes perdues), n'obtiennent pas de réponse, et contactent le support (encore plus frustrés qu'avant).

La facture OpenAI du premier mois : 1 200 €. Le nombre de questions résolues sans intervention humaine : 11%. Le coût par question résolue par l'IA : 14 €. Le coût par question résolue par un humain : 3 €. L'IA est 4,7 fois plus chère que l'humain. Tu ne mets pas ce chiffre dans le rapport au CEO.

Mais la landing page dit fièrement « Propulsé par l'IA ». Et c'est ça qui compte, apparemment.
EOF
)"

git checkout main

# === BRANCH: fix/micromanagement ===
# Diverges from main at post-mortem commit
git checkout -b fix/micromanagement $DIVERGE_POSTMORTEM

git commit --allow-empty -m "$(cat <<'EOF'
Après la crise de prod et le feedback de Sarah, tu décides de reprendre le contrôle. Pas un peu — totalement. Tu vas revoir chaque PR, chaque commit, chaque choix technique. Plus personne ne mergera une ligne sans ton approbation.

Tu configures GitHub : toutes les PR nécessitent ta review. Le branch protection est maximal. Tu es le goulot d'étranglement et tu appelles ça de la « quality assurance ».

Le premier jour, tu reviews 14 PR. Tu laisses en moyenne 12 commentaires par PR. Des commentaires comme « Renomme cette variable en camelCase » (elle est déjà en camelCase, mais pas le bon camelCase selon toi), « Pourquoi pas un reduce au lieu d'un forEach ? » (parce que le forEach est plus lisible, Sarah), et « Il manque un commentaire explicatif ici » (le code est une addition de deux variables).

Sarah te répond sur Slack : « Tu as laissé 47 commentaires sur ma PR de 80 lignes. L'un d'eux dit "espace en trop ligne 34". J'ai VSCode. Il me le dit aussi. »
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Semaine 2 du régime micro-management. Le velocity de l'équipe chute de 40%. Les devs passent plus de temps à attendre tes reviews qu'à coder. Tu reviews les PR le soir, entre 21h et minuit. Les commentaires arrivent le matin, les devs corrigent, tu re-reviews le soir suivant. Le cycle dure en moyenne 3 jours par PR. Avant, c'était 4 heures.

Adrien ouvre une PR un lundi. Tu la reviews mardi soir : 23 commentaires. Il corrige mercredi. Tu re-reviews jeudi soir : 8 nouveaux commentaires (tu as changé d'avis sur un pattern pendant la nuit). Il corrige vendredi. Tu approuves vendredi soir. La PR est mergée lundi — une semaine pour 120 lignes de code.

Le plus absurde : tu mergeras ta propre PR de 400 lignes le même lundi, sans review, en 5 minutes. L'ironie est visible par tout le monde sauf toi.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 2. Les effets secondaires du micro-management apparaissent. L'équipe a arrêté de prendre des initiatives. Pourquoi proposer une solution si le CTO va la réécrire en review ? Pourquoi explorer un pattern si le CTO impose le sien ? L'autonomie technique est morte. Ce qui reste, c'est une équipe d'exécutants qui attend tes instructions.

Lucas te demande un 1-on-1. Il est direct : « Tu sais pourquoi Thomas est parti ? — Non. — Parce qu'il micro-managait tout le monde et que l'équipe a menacé de partir en bloc. Toi, t'es pas encore au stade de la menace. Mais t'en es pas loin. »

Le soir, tu fais un truc que tu n'as jamais fait : tu regardes les données. Le nombre de commentaires par PR : x4 depuis ton arrivée. Le temps moyen de merge : x5. Le nombre de commits par semaine par dev : /2. Ton engagement du NPS d'équipe : passé de 42 à 18. Chaque métrique raconte la même histoire — tu es le problème, pas la solution.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Tu arrêtes le micro-management. Pas progressivement — brutalement, comme un sevrage à froid. Tu retires ta review obligatoire de toutes les PR. Tu configures le CODEOWNERS pour que les devs se reviewent entre eux. Tu ne laisses plus de commentaires sur le style, le naming, ou les espaces.

Le premier jour, c'est physiquement difficile. Tu vois une PR avec un `var` au lieu d'un `const` et tes doigts démangent. Tu vois un `any` dans du TypeScript et tu sens ta pression monter. Tu vois un test manquant et tu dois te lever de ta chaise pour ne pas commenter.

Semaine 2. L'équipe se réveille. Sarah merge une PR avec un pattern que tu n'aurais pas choisi. C'est correct, c'est fonctionnel, c'est juste pas ton style. Et ça marche. Adrien propose une refacto que tu trouves over-engineered. Il l'implémente. Ça marche aussi. Tu commences à comprendre que « différent de ce que j'aurais fait » n'est pas synonyme de « mauvais ».
EOF
)"

git checkout main

# === BRANCH: feature/freelance-cto ===
# Diverges from main at "Mois 10. Fatou" commit
git checkout -b feature/freelance-cto $DIVERGE_FATOU

git commit --allow-empty -m "$(cat <<'EOF'
Tu quittes la boîte. Pas avec fracas — avec un mail poli et un pot de départ au champagne (le CEO paie). Le vendredi soir, tu rentres chez toi avec un carton contenant : un mug « World's Okayest CTO » (cadeau de Lucas), un câble HDMI, et le syndrome de l'imposteur.

Le lundi suivant, tu ouvres ton laptop. Il est 9h. Personne ne t'attend. Pas de stand-up. Pas de Slack qui ping. Pas de COMEX. Le silence est assourdissant.

Tu crées un profil Malt : « CTO freelance / Conseil en architecture technique / Accompagnement de startups early-stage ». Tu factures 900 €/jour. C'est le tarif que tu as vu sur un blog. C'est probablement trop. Ou pas assez. Tu n'en sais rien. Le pricing, ironiquement, c'est le truc que tu n'as jamais appris en étant CTO.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Ta première mission tombe au bout de 3 semaines. Une startup pré-seed de 3 personnes veut « un audit technique et un plan d'architecture ». Tu débarques dans leur bureau — un appart reconverti dans le 10ème — et tu découvres un codebase qui ressemble exactement au tien il y a un an : un monolithe mal structuré, zéro test, des mots de passe en dur.

La fondatrice te demande : « Qu'est-ce que vous recommandez ? » Tu ouvres la bouche pour dire « micro-services, Kubernetes, event sourcing » — et tu te ravises. Tu penses à ta propre histoire. Aux 280K€ brûlés en réécriture. Au monitoring custom plus cher que Sentry. Au Kafka pour 200 utilisateurs.

Tu dis : « Gardez le monolithe. Ajoutez des tests. Utilisez des services managés. Concentrez-vous sur les clients. » La fondatrice est déçue. Elle voulait un schéma d'architecture impressionnant, pas du bon sens. Mais dans 6 mois, quand sa boîte aura 500 utilisateurs et que tout marchera, elle comprendra. Peut-être.

Tu factures 2 jours. C'est ta mission la plus rentable et la plus utile. Parce que les meilleures leçons sont celles qu'on transmet aux autres pour ne pas qu'ils les apprennent à la dure.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Les missions s'enchaînent. Tu deviens le « CTO de crise » — celui qu'on appelle quand ça va mal. La startup dont la prod tombe tous les vendredis. Celle dont le CTO est parti en emportant les clés SSH. Celle qui a 47 micro-services pour 3 développeurs. Celle qui a mis sa trésorerie en NFT.

Chaque mission est un miroir déformé de ta propre histoire. Tu reconnais les patterns : le CEO qui veut de l'IA, le dev qui veut réécrire, le product qui veut livrer sans tests, le CTO qui code à 23h en pensant que c'est normal.

Tu ne juges personne. Tu as fait toutes ces erreurs. Tu es le pompier qui a lui-même mis le feu — et c'est ce qui te rend bon. Tu sais exactement quelles flammes sont dangereuses et lesquelles il suffit de laisser s'éteindre.

Ton site web dit : « Je vous aide à ne pas faire les erreurs que j'ai faites. La liste est longue. Le tarif aussi. »
EOF
)"

git checkout main

# === BRANCH: feature/revelation-management ===
# Diverges from main at "Mois 10. Fatou" commit
git checkout -b feature/revelation-management $DIVERGE_FATOU

git commit --allow-empty -m "$(cat <<'EOF'
Tu fais un truc radical : tu prends une semaine de vacances. C'est la première en 14 mois. Pendant cette semaine, tu ne regardes pas Slack. Tu ne checks pas GitHub. Tu lis un livre — pas un livre technique, un roman. Tu redécouvres que les pages peuvent contenir des histoires et pas des patterns de design.

Le lundi du retour, tu ouvres Slack avec appréhension. Qu'est-ce qui a brûlé ? Quel incident ? Quelle démission ? Tu scrolles les channels. Rien. Tout va bien. L'équipe a livré un sprint complet. Lucas a résolu un bug de prod en 20 minutes. Sarah a onboardé le nouveau dev. Kévin a déployé sans incident.

La réalisation te frappe comme un `rm -rf /` : l'équipe fonctionne mieux sans toi. Pas parce qu'ils sont bons malgré toi — parce que ton absence leur a donné l'espace pour être bons.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Tu changes. Pas du jour au lendemain — mais tu changes. Tu commences par lire. Pas du Hacker News — des vrais livres de management. « An Elegant Puzzle » de Will Larson. « The Manager's Path » (tu le relis, et cette fois tu comprends les 9 phrases sur 10 que tu avais ignorées). « Radical Candor ». « Turn the Ship Around! ».

Tu mets en place des vrais 1-on-1 structurés. Pas des « ça va ? ok cool, bon sprint ». Des conversations sur les carrières, les frustrations, les ambitions. Tu découvres que Lucas veut devenir Engineering Manager. Que Sarah veut faire du Staff Engineering. Que Kévin veut prendre un sabbatique de 3 mois pour voyager. Tu ne le savais pas parce que tu n'avais jamais demandé.

Tu crées des career ladders. Tu définis des attentes claires par niveau. Tu fais des feedback réguliers — pas juste les évaluations annuelles, des feedbacks hebdomadaires de 5 minutes. Tu dis « merci » — un mot que les CTO techniques oublient souvent parce qu'ils pensent que le code se remercie lui-même.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 18. L'équipe a un NPS interne de 67 (c'était 18 il y a un an). Le turnover est à zéro. Le delivery a augmenté de 40%. Le nombre d'incidents en prod a été divisé par 3. Et tu n'as pas écrit une seule ligne de code depuis 6 mois.

C'est le paradoxe final : tu as plus d'impact sur la tech en ne codant pas qu'en codant. Chaque heure que tu passes à débloquer un dev, à aligner les priorités avec Product, à négocier un budget formation, ou à recadrer un process cassé — chaque heure « non-technique » génère plus de valeur technique que 10 heures de code solo à 23h.

Ton titre LinkedIn dit toujours « CTO ». Mais si quelqu'un te demandait de résumer ton job en une phrase, tu dirais : « Je protège le temps et l'énergie des gens qui font le vrai travail. » C'est pas sexy. C'est pas sur Hacker News. Mais c'est le job.

Le `TODO: refactor this` de 2019 est toujours dans le code. Sarah l'a mis dans le backlog. Il sera traité au sprint 47. Peut-être. Et c'est ok.
EOF
)"

git checkout main

# === BRANCH: fix/retour-dev ===
# Diverges from main at "Mois 10. Fatou" commit
git checkout -b fix/retour-dev $DIVERGE_FATOU

git commit --allow-empty -m "$(cat <<'EOF'
Tu prends une décision que très peu de CTO osent prendre : tu descends. Pas vers le bas dans le sens hiérarchique — vers le code dans le sens fonctionnel. Tu vas au CEO et tu lui dis : « Je ne suis pas un bon CTO. Je suis un bon développeur qui a été promu à un poste qui ne lui correspond pas. Je veux redevenir développeur. »

Le CEO te regarde longtemps. « Tu en es sûr ? Le titre, le salaire... — Le titre ne me rend pas meilleur. Et le salaire n'achète pas le sommeil que j'ai perdu en 12 mois. » Il hoche la tête. Il comprend, ou il fait semblant. Dans les deux cas, il accepte.

Tu rédiges un mail à l'équipe. Pas un mail corporate — un mail honnête. « Je me suis planté. Pas sur la tech — sur le management. Être le meilleur dev ne fait pas de toi un bon leader. Je reviens dans l'équipe comme Staff Engineer. Je vais faire ce que je sais faire : coder. »

Les réponses arrivent. Lucas : « Bienvenue. Tu prendras le bureau près de la fenêtre. » Sarah : « 🙏 ». Kévin : « GG ». Adrien : « Est-ce que ça veut dire qu'on peut faire du Rust ? »
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Le nouveau CTO arrive deux mois plus tard. Elle s'appelle Nadia. Elle ne code pas. Elle ne veut pas coder. Son expérience c'est : 4 ans de management technique, 2 ans de coaching, un MBA. Tu la regardes avec méfiance au début — comment peut-on diriger la tech sans coder ?

Puis tu la vois en action. En 1-on-1, elle pose des questions que tu n'as jamais posées : « Qu'est-ce qui te bloque aujourd'hui ? », « De quoi tu aurais besoin pour aller deux fois plus vite ? », « Est-ce que tu te sens reconnu pour ton travail ? ». Les devs lui parlent. Vraiment. Pas les réponses formatées du stand-up — des vraies conversations.

En un mois, elle a débloqué 3 problèmes chroniques que tu avais ignorés pendant un an : le process de déploiement (automatisé), les estimations (passées en story points avec consensus d'équipe), et les interruptions (un système de « focus time » 2h chaque matin). L'equipe produit 30% de plus. Pas parce que Nadia code — parce qu'elle a enlevé les obstacles.

Tu codes à côté d'elle. Tu livres des features. Tu fais des code reviews techniques poussées. Tu mentores les juniors. Tu es heureux. Pour la première fois en un an, tu ne regardes pas tes mails à 23h. Tu écris du code au lieu d'écrire des ADR que personne ne lit.
EOF
)"

git checkout main

# === BRANCH: hotfix/demission-collective ===
# Diverges from main at "Mois 10. Fatou" commit
git checkout -b hotfix/demission-collective $DIVERGE_FATOU

git commit --allow-empty -m "$(cat <<'EOF'
C'est un lundi matin. Tu ouvres Slack. Trois messages privés t'attendent. Kévin : « Est-ce qu'on peut se voir aujourd'hui ? » Adrien : « J'ai besoin de te parler, c'est important. » Sarah : « Rendez-vous 1-on-1 urgent stp. »

Tu sais. Avant même d'ouvrir les messages, tu sais. C'est le pattern. Le « est-ce qu'on peut se voir », le « c'est important », le « urgent ». Personne ne demande un 1-on-1 urgent pour annoncer une bonne nouvelle. Personne ne dit « c'est important » pour parler de la rétro.

Tu les vois l'un après l'autre. Kévin part chez Datadog (70K + equity). Adrien part chez une startup Rust (65K + 100% Rust). Sarah part chez Alan (75K + management). Trois démissions en une journée. Sur une équipe de 8, c'est 37,5% de l'effectif. En un lundi.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Les préavis sont de 3 mois. Trois mois pendant lesquels tu as trois devs qui comptent les jours et quatre devs qui se demandent s'ils devraient faire pareil. Le moral est au sous-sol. Les stand-ups sont funèbres. Le baby-foot de la salle de pause n'a pas été touché depuis une semaine — c'est le canari dans la mine de la culture tech.

Tu essaies la rétention. Tu proposes des augmentations. Kévin : « C'est pas une question d'argent. C'est une question de direction technique. On construit des choses qu'on détruit 6 mois après. » Adrien : « J'ai passé 2 ans à demander d'utiliser Rust. La réponse a toujours été non. Sauf pour un micro-service de parsing CSV que tu m'as laissé faire par pitié. » Sarah : « Je veux manager une équipe. Ici, il y a déjà un manager — toi. Et tu ne me laisses pas d'espace. »

Chaque réponse est un miroir. Tu n'aimes pas ce que tu vois.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Le CEO est furieux. « Trois départs en un jour, c'est pas un hasard. C'est un problème de management. » Il n'a pas tort. Tu te retrouves dans une situation que tout les livres de management décrivent mais que personne ne t'a appris à gérer : la spirale de départ. Quand les bons partent, les moyens restent. Quand les moyens voient que les bons sont partis, les moyens partent aussi. Et à la fin, il ne reste que ceux qui ne trouvent pas mieux ailleurs.

Tu publies 3 offres d'emploi en urgence. Le marché tech est tendu. Les candidats qualifiés ont le choix. Quand tu leur décris le poste — « rejoindre une équipe de 5 devs sur un monolithe Rails en cours de modernisation » — leur enthousiasme est mesuré. Quand tu ajoutes « le CTO précédent du projet est parti et 3 devs viennent de démissionner », l'enthousiasme descend sous zéro.

Après 6 semaines de recrutement, tu as reçu 47 candidatures. 40 sont des juniors qui ne correspondent pas au poste. 5 ont refusé après le premier entretien. 2 ont accepté. L'un d'eux ghostera avant le premier jour.
EOF
)"

git commit --allow-empty -m "$(cat <<'EOF'
Mois 15. L'équipe est à 6 personnes. Deux nouveaux, quatre anciens (dont Lucas, le seul qui ne part jamais, probablement par masochisme bienveillant). La vélocité a chuté de 50%. Les features sont en retard. Les clients se plaignent.

Le CEO te convoque. « On va recruter un VP Engineering au-dessus de toi. Tu resteras CTO mais avec un focus sur l'architecture et la stratégie tech. Le VP gèrera les gens. » C'est formulé comme une opportunité. C'est une rétrogradation. Tu le sais. Il le sait. Mais vous maintenez la fiction parce que c'est plus confortable pour tout le monde.

Le VP Engineering arrive en mars. Elle s'appelle Nadia. En deux semaines, elle fait ce que tu n'as pas fait en un an : elle écoute, elle structure, elle délègue, et elle ne code pas la nuit. L'équipe respire. Tu réalises avec un mélange de soulagement et d'amertume que le problème, c'était toi. Et que la solution, c'est elle.
EOF
)"

git checkout main

echo "Done! Book generated with $(git log --all --oneline | wc -l) commits across $(git branch | wc -l) branches."
