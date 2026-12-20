# Changelog

All notable changes to this project will be documented in this file. See [standard-version](https://github.com/conventional-changelog/standard-version) for commit guidelines.

### [1.45.1](https://github.com/vegito-app/local/compare/v1.45.0...v1.45.1) (2026-12-20)


### Bug Fixes

* **android:** preserve prefixed tags for manual subtree builds ([03702f9](https://github.com/vegito-app/local/commit/03702f93c463eca0a496c8517e8e8e47f21e153c))
* **emulator:** mettre à jour le contexte du constructeur de l'émulateur Android avec la version dynamique ([32155e6](https://github.com/vegito-app/local/commit/32155e66747a46bb72f1a30ad489b616e767a3fb))

## [1.45.0](https://github.com/vegito-app/local/compare/v1.44.0...v1.45.0) (2026-12-16)


### Features

* **ci:** publish Docker release documentation artifact ([8616109](https://github.com/vegito-app/local/commit/8616109947fea6f355d62f21b6ee571bdce99120))
* **docker:** ajouter le fichier AGENTS.md et mettre à jour les cibles Docker dans le Makefile et docker.mk ([f693a17](https://github.com/vegito-app/local/commit/f693a1777051ebf23b6477896fd4ac4734106ffc))
* **docker:** generate Bake dependency graphs in release documentation ([ccc0014](https://github.com/vegito-app/local/commit/ccc00147a05652abfb87eea1c573a0881a601f85))
* **docker:** mettre à jour les cibles Docker et ajouter des fichiers de configuration pour Buildx ([e181fdd](https://github.com/vegito-app/local/commit/e181fdd29586e33f3b1dc7826bbf62e6d23b870a))
* **dotenv.sh:** ajouter la configuration des services gcloud et des volumes associés ([9e8b6bd](https://github.com/vegito-app/local/commit/9e8b6bd6af9aff4870e44f8da2280ae01e9c1c1c))


### Bug Fixes

* **ci:** consolidate Docker documentation from artifact or GCS ([1d6f117](https://github.com/vegito-app/local/commit/1d6f1171cce6a089ef2a0eec3c8b9ad625aa627b))
* **ci:** share Android signing paths across image build and Bake documentation ([bfeffef](https://github.com/vegito-app/local/commit/bfeffefb3b12c59bcc56c002088a80a47f33f3a8))
* **dependencies:** mettre à jour les versions des dépendances dans go.mod ([0a8711a](https://github.com/vegito-app/local/commit/0a8711adc00e2290f86c21e4c225cd87a552703f))
* **docker:** corriger la configuration DNS en supprimant le suffixe de masque de sous-réseau ([6e2ccea](https://github.com/vegito-app/local/commit/6e2ccea7a3530b6b37b600fd41f230d6d99886a9))
* **docker:** mettre à jour la version des images Docker à v0.0.56 et ajuster les variables d'environnement pour la construction ([2f3d814](https://github.com/vegito-app/local/commit/2f3d814d450b43dddcc7b1c29afda3b0fc66c86a))
* **docker:** mettre à jour les références de version des images Docker pour utiliser VEGITO_DOCKER_VERSION ([99ef2b8](https://github.com/vegito-app/local/commit/99ef2b8c741047d0e950eea556f64ede81ae2d54))
* **trivy:** mettre à jour la version de Trivy à 0.77.0 et corriger une erreur de variable dans docker-compose ([3ec9d20](https://github.com/vegito-app/local/commit/3ec9d202268b9c1ef3a6cd7c720d8fc16b4e1b02))

## [1.44.0](https://github.com/vegito-app/local/compare/v1.43.0...v1.44.0) (2026-12-12)


### Features

* **gcloud:** activer le compte de service local et ajouter les comptes de service pour le projet ([82d2ab4](https://github.com/vegito-app/local/commit/82d2ab4d6552f8e1111ec0caba6d1d39593204f3))


### Bug Fixes

* **docker-bake.hcl:** corriger les cibles des groupes local-dev et local-dev-ci ([5a4f0aa](https://github.com/vegito-app/local/commit/5a4f0aad7b667aa8da1493955fed00715e9421ee))
* **iam.mk, compute.mk:** corriger des erreurs de syntaxe et simplifier les règles de gestion des comptes de service ([c07c2d5](https://github.com/vegito-app/local/commit/c07c2d5ba5b40050ddffefa9b62baac3e29eac8a))

## [1.43.0](https://github.com/vegito-app/local/compare/v1.42.5...v1.43.0) (2026-12-11)


### Features

* **dev:** ajouter des scripts et fichiers de configuration pour l'environnement de développement ([8765308](https://github.com/vegito-app/local/commit/87653086b8925a2d844e11f31b42cc41967b0c78))
* **docker:** ajouter des scripts et fichiers de configuration pour la gestion des profils Docker ([0b48f4e](https://github.com/vegito-app/local/commit/0b48f4ee4de8ddd9159321c04d6967a8a071ce39))
* **firebase-emulators:** réorganiser et améliorer les scripts d'installation et d'entrée des émulateurs Firebase ([a2bfb1d](https://github.com/vegito-app/local/commit/a2bfb1d19fdfadb65af079f83d5d1b2b6f5e5d1f))


### Bug Fixes

* **build-images.yml:** désactiver l'option has_mobile par défaut et supprimer l'ancienne variable application_release_bucket_prefix ([374518b](https://github.com/vegito-app/local/commit/374518b83203720c2945a5c1efd7b3d03f7acd28))
* **build-images:** supprimer le mode de registre Docker et utiliser la variable d'environnement pour les registres Docker ([4737b59](https://github.com/vegito-app/local/commit/4737b596d6399eaa25e08ef38f13a7f1fbf63fa0))
* **container-scripts:** corriger la définition de LOCAL_ANDROID_STUDIO_DIR et ajuster les ports dans container-up.sh ([e0093e1](https://github.com/vegito-app/local/commit/e0093e1f8fcf4c8c5add6fbcf42ee466fbbb40b3))
* **docker-compose:** commenter les options de privilège et de cap_add pour une meilleure sécurité ([4a45100](https://github.com/vegito-app/local/commit/4a45100cf97f604992c15a314e6e3ada05d6bd24))
* **docker-compose:** mettre à jour les chemins des fichiers docker-compose et supprimer le service android-studio ([78a8870](https://github.com/vegito-app/local/commit/78a887006e7f630f334b201198ca2cd66efcb680))
* **docker-compose:** supprimer les privilèges et les groupes inutiles pour android-studio et example-application ([a7b55e9](https://github.com/vegito-app/local/commit/a7b55e956345111de4fad3db384fd061e6996a44))
* **docker.mk:** corriger la configuration de buildx pour l'architecture ARM ([e791cda](https://github.com/vegito-app/local/commit/e791cda2c0bee0e7be66fde6479178bdde8e82d3))
* **docker.mk:** mettre à jour la version des images Docker publiques à v0.0.32 ([c6a6d7b](https://github.com/vegito-app/local/commit/c6a6d7b3df9caa34c637eca06ea2652de65ac7ed))
* **docker.mk:** mettre à jour la version des images Docker publiques à v0.0.41 ([26777c2](https://github.com/vegito-app/local/commit/26777c2c0de3c32d4492d593253d1282b4850f62))
* **docker.mk:** mettre à jour la version des images Docker publiques à v0.0.42 ([5238d43](https://github.com/vegito-app/local/commit/5238d4358e3ca40cbba85ea7486b620b1c4d7021))
* **docker.mk:** mettre à jour la version des images Docker publiques à v0.0.43 ([9d8621b](https://github.com/vegito-app/local/commit/9d8621b9b392993cff5826c2fcc149646bac6f11))
* **docker.mk:** mettre à jour la version des images Docker publiques à v0.0.44 ([f3d4d4a](https://github.com/vegito-app/local/commit/f3d4d4ad6ba980dfc378056d6fa3d6a166b8c46b))
* **docker:** mettre à jour les chemins d'accès pour le répertoire utilisateur non root ([a205676](https://github.com/vegito-app/local/commit/a20567652dd91196bcc76b974d9791946e8e2fe0))
* **docker:** refactor Dockerfile and docker-bake.hcl for improved caching and versioning ([c2d5eaf](https://github.com/vegito-app/local/commit/c2d5eafa6bada3bc51aef1259e33b8616fe484b8))
* **docker:** renommer la variable d'utilisateur non root pour une meilleure cohérence ([16a15ee](https://github.com/vegito-app/local/commit/16a15eebc6e702f3788c4fb0e5eff2942b520375))
* **dotenv.sh, kvm-gpu-nvidia.yml, kvm.yml:** ajouter la détection automatique des GID pour KVM, RENDER et VIDEO ([04d1924](https://github.com/vegito-app/local/commit/04d192495dca9d0dcb099db8bdd2e67600e8a03b))
* **dotenv.sh:** corriger la syntaxe de la variable LOCAL_ANDROID_EMULATOR_DATA ([e71fe34](https://github.com/vegito-app/local/commit/e71fe34f1e1ff63ca0ef768a16cdaacc7ca5e4e1))
* **gitignore, docker-compose, docker.mk:** nettoyer les fichiers .gitignore et docker-compose, supprimer des lignes inutiles dans docker.mk ([078dc18](https://github.com/vegito-app/local/commit/078dc185da37ddfaac2fc9b3cb3443e144007433))
* **Makefile:** corriger le chemin du fichier docker-compose pour le service Android ([7b558a9](https://github.com/vegito-app/local/commit/7b558a9ecfb9caa43dd2b649724f267df58270e2))
* **workflows:** ajouter la vérification de la variable GOOGLE_CLOUD_PROJECT_ID avant de configurer le projet GCP ([d52774a](https://github.com/vegito-app/local/commit/d52774a252db843912117e108d804cfd21d02ee4))
* **workflows:** supprimer les références au dépôt Docker dans les fichiers de workflow ([ab3d732](https://github.com/vegito-app/local/commit/ab3d732176ec102bc37b361632f5ce1d9670580e))

### [1.42.5](https://github.com/vegito-app/local/compare/v1.42.4...v1.42.5) (2026-12-01)


### Bug Fixes

* **makefile:** simplifier la cible docker-tags-md-ci et ajouter local-release-docker-build-tags-list-ci-md ([574f5cf](https://github.com/vegito-app/local/commit/574f5cf76b4a98292c8f7bd762836e09930d05d4))

### [1.42.4](https://github.com/vegito-app/local/compare/v1.42.3...v1.42.4) (2026-12-01)


### Bug Fixes

* **docker-compose:** désactiver la commande d'exécution du conteneur de développement ([df8de1e](https://github.com/vegito-app/local/commit/df8de1e8dbfad93669136fdcdc4baec7114910c5))
* **makefile:** rétablir la variable VEGITO_DOCKER_BUILDX_BAKE dans docker.mk ([4032631](https://github.com/vegito-app/local/commit/4032631711bfc09808bd34dfded02733dda34f50))

### [1.42.3](https://github.com/vegito-app/local/compare/v1.42.2...v1.42.3) (2026-11-30)


### Bug Fixes

* **application-pipeline:** corriger les dépendances du job de création des notes de version ([c19bf68](https://github.com/vegito-app/local/commit/c19bf681bed2762fbb63108ea1c3506d72b24985))

### [1.42.2](https://github.com/vegito-app/local/compare/v1.42.1...v1.42.2) (2026-11-30)


### Bug Fixes

* **docker-bake:** remplacer LOCAL_BUILDER_IMAGE_LATEST par LOCAL_BUILDER_IMAGE_VERSION dans les tags du builder local ([13745ff](https://github.com/vegito-app/local/commit/13745ff2dced7b85e7e421d3f49558d95aa8d5e8))
* **docker:** corriger le chemin d'accès au cache pip et à la variable HOME pour les utilisateurs non root ([23da233](https://github.com/vegito-app/local/commit/23da23320109bb0bc1c3ed36cb2c2a5cf0d659f0))
* **go.mk:** mettre à jour la version de Go de 1.27.3 à 1.27.4 ([2e52106](https://github.com/vegito-app/local/commit/2e52106a5c0b4f84cd182ef09a961e07ea3c9d1c))
* **pubsub.mk:** corriger la dépendance des souscriptions aux sujets dans l'initialisation de l'émulateur Pub/Sub ([aced0cd](https://github.com/vegito-app/local/commit/aced0cd3eaa961f3b36bcbcf6c53cddf99bf067d))

### [1.42.1](https://github.com/vegito-app/local/compare/v1.42.0...v1.42.1) (2026-11-29)


### Bug Fixes

* **docker:** corriger la configuration de buildkitd pour ARM en utilisant la variable d'environnement appropriée ([574d90b](https://github.com/vegito-app/local/commit/574d90bdd21326fd2f1553979499e6b765e324d4))
* **docker:** corriger le nom de la variable d'environnement VEGITO_DOCKER_BUILDX_ARM_ENABLE_BUILDER ([5e11c70](https://github.com/vegito-app/local/commit/5e11c70f59421ee247a671245ade8097eceba91f))
* **docker:** mettre à jour la version des images publiques Docker à v0.0.29 ([a44a5df](https://github.com/vegito-app/local/commit/a44a5dfc5fdb906dee4ef27f6d71c41fb17390d8))
* **docker:** mettre à jour la version des images publiques Docker à v0.0.30 ([406df83](https://github.com/vegito-app/local/commit/406df8330bd231880e04edb68710231142f011f1))

## [1.42.0](https://github.com/vegito-app/local/compare/v1.41.0...v1.42.0) (2026-11-26)


### Features

* **docker:** ajouter la configuration pour buildkitd ARM64 et mettre à jour les options de buildx ([b2c8a4e](https://github.com/vegito-app/local/commit/b2c8a4ec4beb5c2ec2b76d1901f08aedbede35e3))

## [1.41.0](https://github.com/vegito-app/local/compare/v1.40.0...v1.41.0) (2026-11-26)


### Features

* **hardware:** ajouter des fichiers de configuration pour les services KVM et GPU ([31d3415](https://github.com/vegito-app/local/commit/31d34152e612e9b047648cd8dec9f04388fa6221))


### Bug Fixes

* **docker:** mettre à jour la version des images publiques Docker à v0.0.27 ([a368159](https://github.com/vegito-app/local/commit/a36815900a9e187ce99b4c42795347efe8153654))
* **docker:** mettre à jour les variables d'environnement pour le constructeur ARM ([81e851d](https://github.com/vegito-app/local/commit/81e851dd6cc8f3cf479ac14f83661f4ae7de9521))
* **docker:** supprimer les variables d'environnement inutilisées dans le fichier docker-compose ([1400191](https://github.com/vegito-app/local/commit/1400191b45c9b94c84a9928a0bed579016abdb23))
* **emulator:** corriger le mode GPU par défaut à swiftshader ([85b5460](https://github.com/vegito-app/local/commit/85b54601a4e5c53af253bb93c55c816c20211e80))

## [1.40.0](https://github.com/vegito-app/local/compare/v1.39.0...v1.40.0) (2026-11-22)


### Features

* **pipeline:** réorganiser les jobs et ajouter des dépendances pour le traitement des artefacts Android ([0fd52a5](https://github.com/vegito-app/local/commit/0fd52a50ae116f854c8bb315878fff36e5c151dc))

## [1.39.0](https://github.com/vegito-app/local/compare/v1.38.7...v1.39.0) (2026-11-22)


### Features

* **docker:** ajouter des cibles pour la gestion des connexions aux registres Docker du laboratoire ([76020a7](https://github.com/vegito-app/local/commit/76020a740f26e29e13feb9d85acd1213a748c0c9))
* **docker:** ajouter une cible de version pour les images Docker lors des releases ([dcc127e](https://github.com/vegito-app/local/commit/dcc127e5486aeeb432c646bf0b00e20db5d623c7))


### Bug Fixes

* **docker:** mettre à jour la version des images publiques Docker à v0.0.24 ([662b7fd](https://github.com/vegito-app/local/commit/662b7fd82090c392bd6ea94aa2a2d4c2839df6ff))

### [1.38.7](https://github.com/vegito-app/local/compare/v1.38.6...v1.38.7) (2026-11-22)

### [1.38.6](https://github.com/vegito-app/local/compare/v1.38.5...v1.38.6) (2026-11-22)


### Bug Fixes

* **docker:** mettre à jour la version des images publiques Docker à v0.0.22 ([17e7eba](https://github.com/vegito-app/local/commit/17e7ebafb1bcf4cbfb57d467a5332b27c8929e2b))

### [1.38.5](https://github.com/vegito-app/local/compare/v1.38.4...v1.38.5) (2026-11-18)


### Bug Fixes

* **functional-tests:** ajouter la clé de débogage Stripe aux tests d'application ([eda0b13](https://github.com/vegito-app/local/commit/eda0b139d2120bc9999689b7cf21a751a72f56ea))

### [1.38.4](https://github.com/vegito-app/local/compare/v1.38.3...v1.38.4) (2026-11-18)


### Bug Fixes

* **makefile:** supprimer la dépendance à docker-login pour la cible images-ci ([e85662d](https://github.com/vegito-app/local/commit/e85662d43d301e715bcb7447c95f83c3ccc15ead))
* **workflows:** réorganiser les variables d'environnement pour les tests et la construction d'images ([e1e772e](https://github.com/vegito-app/local/commit/e1e772efa906613bcfc51bf7997ec7abecf349f8))

### [1.38.3](https://github.com/vegito-app/local/compare/v1.38.2...v1.38.3) (2026-11-18)


### Bug Fixes

* **stripe:** ajouter la surveillance des journaux Stripe en arrière-plan ([3934217](https://github.com/vegito-app/local/commit/39342177567f00a11f8b484efd74eb0c8bbd476a))

### [1.38.2](https://github.com/vegito-app/local/compare/v1.38.1...v1.38.2) (2026-11-18)


### Bug Fixes

* **docker:** corriger l'ordre d'installation de binfmt dans la configuration buildx ([50515c9](https://github.com/vegito-app/local/commit/50515c9841c7b9cd4e1690fdf87c6b71828a8970))

### [1.38.1](https://github.com/vegito-app/local/compare/v1.38.0...v1.38.1) (2026-11-17)


### Bug Fixes

* **tests:** ajouter la clé de débogage Stripe aux variables d'environnement ([23a0780](https://github.com/vegito-app/local/commit/23a07801787febb504f3ef7f89c848eb4088395b))

## [1.38.0](https://github.com/vegito-app/local/compare/v1.37.0...v1.38.0) (2026-11-17)


### Features

* **firebase-emulators:** ajouter la possibilité de spécifier un fichier de configuration pour le démarrage des émulateurs ([4c1a4bd](https://github.com/vegito-app/local/commit/4c1a4bd737d66e440bf037e9bc6eab335c241ea8))


### Bug Fixes

* **docker:** exporter la variable LOCAL_DOCKER_COMPOSE pour l'utilisation dans les services ([7328e40](https://github.com/vegito-app/local/commit/7328e403aef9a283ed3f2b3ff1ba2046e5ccbc9c))
* **docker:** mettre à jour la version des images publiques à v0.0.19 ([a541b05](https://github.com/vegito-app/local/commit/a541b05d519fc0b2704a5a7b60a1b637ce1c6cb4))
* **docker:** mettre à jour la version des images publiques à v0.0.20 ([4a57b3a](https://github.com/vegito-app/local/commit/4a57b3a9915dd858e0a572d5d9b3b863fad0392f))
* **tests:** ajouter les variables d'environnement pour Docker Hub dans le job de tests ([219854a](https://github.com/vegito-app/local/commit/219854a01c9dbe16108bbb74c1e323c9510e4983))

## [1.37.0](https://github.com/vegito-app/local/compare/v1.36.0...v1.37.0) (2026-11-17)


### Features

* **build, groups:** ajuster les groupes de construction pour les tags Docker dans le Makefile ([61c7598](https://github.com/vegito-app/local/commit/61c75987e4fe8b8378b61bed0cef3aae381a1209))


### Bug Fixes

* **docker:** mettre à jour la version des images publiques à v0.0.18 ([b7932a9](https://github.com/vegito-app/local/commit/b7932a9487aebb6eaa4aefe710cc02d0edb3d8b6))
* **firebase-emulators:** corriger l'échappement de EOF dans le script d'installation ([c8106b2](https://github.com/vegito-app/local/commit/c8106b2c561bfabf63a559d2ce221bec6ef593dc))

## [1.36.0](https://github.com/vegito-app/local/compare/v1.35.0...v1.36.0) (2026-11-16)


### Features

* ajouter clarinet-devnet et firebase-emulators aux répertoires de sous-arbre ([460158b](https://github.com/vegito-app/local/commit/460158b58a28616c49802adba734002b33ea4320))

## [1.35.0](https://github.com/vegito-app/local/compare/v1.34.0...v1.35.0) (2026-11-16)


### Features

* update image release targets and groups in CI configuration ([d56e785](https://github.com/vegito-app/local/commit/d56e7857a675b3f1939f0560a965f1ef75554049))

## [1.34.0](https://github.com/vegito-app/local/compare/v1.33.0...v1.34.0) (2026-11-16)


### Features

* **docker:** ajouter les variables VEGITO_DOCKERHUB_PAT et VEGITO_DOCKERHUB_USERNAME dans le fichier docker-compose ([e67dfa3](https://github.com/vegito-app/local/commit/e67dfa398d384fb30c1d193519e0de9f248a5afd))
* **git-subtree, clarinet-devnet:** prepare extracted subtree repository import ([aaf927f](https://github.com/vegito-app/local/commit/aaf927f4e3cbf7fcfd2a5f1388ca198bd3861ebe))
* **git-subtree, firebase-emulators:** prepare extracted subtree repository import ([f89d8b4](https://github.com/vegito-app/local/commit/f89d8b430b1bd861a85f00f905308b5e1ab7c559))
* **git-subtree:** prepare extracted subtree repository import ([546fc82](https://github.com/vegito-app/local/commit/546fc82aa005487febd4bb69ad4c8ab0598b3233))
* **git:** ajouter les opérations de pull et push pour le sous-arbre android ([2dc7b4c](https://github.com/vegito-app/local/commit/2dc7b4c25eaa2b9cacb3b8511e369432d0254f22))


### Bug Fixes

* **emulators:** corriger l'utilisation de socat pour le transfert de port ([847429b](https://github.com/vegito-app/local/commit/847429b75267391265143efc5c4cffc67d5457e8))

## [1.33.0](https://github.com/vegito-app/local/compare/v1.32.3...v1.33.0) (2026-11-16)


### Features

* **docker:** ajouter la variable LOCAL_DOCKER_COMPOSE aux opérations CI des conteneurs locaux ([5ef9b29](https://github.com/vegito-app/local/commit/5ef9b29cabfaa0e65d51470b7b93da79b614258e))


### Bug Fixes

* **docker:** mettre à jour la version des images publiques à v0.0.16 ([ffee892](https://github.com/vegito-app/local/commit/ffee892a926680358428eba11f84cf923a2f4b96))

### [1.32.3](https://github.com/vegito-app/local/compare/v1.32.2...v1.32.3) (2026-11-16)


### Bug Fixes

* **release:** ajouter la dépendance upload-android-artifacts pour la création des notes de version consolidées ([020820b](https://github.com/vegito-app/local/commit/020820b68b917ce979934ca3712441a427700eba))

### [1.32.2](https://github.com/vegito-app/local/compare/v1.32.1...v1.32.2) (2026-11-15)

### [1.32.1](https://github.com/vegito-app/local/compare/v1.32.0...v1.32.1) (2026-11-15)

## [1.32.0](https://github.com/vegito-app/local/compare/v1.31.2...v1.32.0) (2026-11-15)


### Features

* **ci:** ajouter l'option --all-snapshot lors du démarrage de l'écouteur Stripe ([42b5d3e](https://github.com/vegito-app/local/commit/42b5d3e2c1926f31ed61130c21d7045a9258c3bf))

### [1.31.2](https://github.com/vegito-app/local/compare/v1.31.1...v1.31.2) (2026-11-14)


### Bug Fixes

* **ci, trivy:** corriger la condition d'exécution pour le téléchargement des artefacts Android et supprimer une variable d'image Trivy inutile ([b60a35d](https://github.com/vegito-app/local/commit/b60a35d6d9bbebcceec492c34fe46da59a92edc3))

### [1.31.1](https://github.com/vegito-app/local/compare/v1.31.0...v1.31.1) (2026-11-14)

## [1.31.0](https://github.com/vegito-app/local/compare/v1.30.0...v1.31.0) (2026-11-14)


### Features

* exporter les variables LOCAL_STRIPE_DIR, LOCAL_STRIPE_IMAGE_VERSION et LOCAL_STRIPE_IMAGE_LATEST ([99f66d2](https://github.com/vegito-app/local/commit/99f66d20bf1ecf1b6ab82bcd129e370367b25aa0))

## [1.30.0](https://github.com/vegito-app/local/compare/v1.29.5...v1.30.0) (2026-11-14)


### Features

* ajouter le groupe local-stripe aux configurations de développement ([2c99cc2](https://github.com/vegito-app/local/commit/2c99cc26cad93b037091caff8d70a40a3e3c1f16))

### [1.29.5](https://github.com/vegito-app/local/compare/v1.29.4...v1.29.5) (2026-11-14)


### Bug Fixes

* restaurer le keystore de release Android si l'application mobile est présente ([8ddd1e1](https://github.com/vegito-app/local/commit/8ddd1e11e9fba63a3f35b6c2f237f242e9041673))

### [1.29.4](https://github.com/vegito-app/local/compare/v1.29.3...v1.29.4) (2026-11-13)


### Bug Fixes

* ajouter la variable d'environnement GOOGLE_CLOUD_PROJECT_ID dans le workflow de scan Trivy ([7512523](https://github.com/vegito-app/local/commit/751252398cb0f4cb1d5cae985dfe34fa74871811))

### [1.29.3](https://github.com/vegito-app/local/compare/v1.29.2...v1.29.3) (2026-11-13)


### Bug Fixes

* supprimer les secrets Google Cloud non nécessaires dans le workflow de déploiement ([3a68f1c](https://github.com/vegito-app/local/commit/3a68f1c909192590d7a1bf30da04d53fcf9b718b))

### [1.29.2](https://github.com/vegito-app/local/compare/v1.29.1...v1.29.2) (2026-11-13)


### Bug Fixes

* ajouter la variable d'environnement VEGITO_DOCKER_PUBLIC_REPOSITORY pour le scan Trivy ([8f8fb97](https://github.com/vegito-app/local/commit/8f8fb9761339027deb604399ba40579ad8b9a43a))
* corriger le nom de l'image Docker pour le projet Debian ([836e2eb](https://github.com/vegito-app/local/commit/836e2eb489f566b2efa1867715398d1ba80e722d))
* mettre à jour la version de Trivy à 0.76.2 ([38fa6fb](https://github.com/vegito-app/local/commit/38fa6fb10b64e0f7069f2ea93e240223e9a8c01e))
* mettre à jour le dépôt Docker public pour l'application exemple ([9d5889a](https://github.com/vegito-app/local/commit/9d5889acaeaab49417452f58d2e02c64d1148652))
* supprimer les secrets Google Cloud non nécessaires dans les workflows ([944277d](https://github.com/vegito-app/local/commit/944277da32767fc1ff870defc402a8ca506c534a))

### [1.29.1](https://github.com/vegito-app/local/compare/v1.29.0...v1.29.1) (2026-11-08)

## [1.29.0](https://github.com/vegito-app/local/compare/v1.28.1...v1.29.0) (2026-11-07)


### Features

* **workflows:** ajouter le support de has_mobile dans les workflows d'application ([a41a10d](https://github.com/vegito-app/local/commit/a41a10d3dbe3206216d15238bc7fad608076866a))


### Bug Fixes

* **local.mk:** mettre à jour la version des images Docker publiques à v0.0.16 ([db61a3e](https://github.com/vegito-app/local/commit/db61a3e729395be94c3b6c692dda4d1e1e75be5f))

### [1.28.1](https://github.com/vegito-app/local/compare/v1.28.0...v1.28.1) (2026-11-06)

## [1.28.0](https://github.com/vegito-app/local/compare/v1.27.5...v1.28.0) (2026-11-06)


### Features

* **workflows:** ajouter le workflow d'application backend pour la gestion des versions et des déploiements ([8996678](https://github.com/vegito-app/local/commit/899667818e94839b52716e593fe32ec0e70876d3))
* **workflows:** ajouter un job pour télécharger les artefacts Android et réorganiser les workflows ([690fc90](https://github.com/vegito-app/local/commit/690fc905d12a0f09f3743c3d1340eb4728bd36b9))


### Bug Fixes

* **docker-compose:** corriger la syntaxe de la variable WAYLAND_DISPLAY_NAME ([9e12862](https://github.com/vegito-app/local/commit/9e1286214fd1a76be641730790beb5c57dcdf2d0))
* **workflows:** mettre à jour les références des workflows vers la version v1.27.5 ([4f6c93a](https://github.com/vegito-app/local/commit/4f6c93aacf19e13144128fa5144be90c7344d883))

### [1.27.5](https://github.com/vegito-app/local/compare/v1.27.4...v1.27.5) (2026-11-04)

### [1.27.4](https://github.com/vegito-app/local/compare/v1.27.3...v1.27.4) (2026-11-04)


### Bug Fixes

* **workflow:** supprimer la variable docker_public_repository de la configuration de release ([0dea848](https://github.com/vegito-app/local/commit/0dea8480b42af1869761ed927ad53a0ff91cb02f))

### [1.27.3](https://github.com/vegito-app/local/compare/v1.27.2...v1.27.3) (2026-11-04)


### Bug Fixes

* **pipeline:** rendre le dépôt Docker public non requis et ajuster les paramètres par défaut ([8c3ee07](https://github.com/vegito-app/local/commit/8c3ee07c240a82b9be0bdaf3665d5cf0036f17cd))

### [1.27.2](https://github.com/vegito-app/local/compare/v1.27.1...v1.27.2) (2026-11-04)


### Bug Fixes

* **trivy:** ajuster la référence d'image pour inclure la version et simplifier le scan ([491b24e](https://github.com/vegito-app/local/commit/491b24ecf9130c80fd64e141c4aca49893a585c9))

### [1.27.1](https://github.com/vegito-app/local/compare/v1.27.0...v1.27.1) (2026-11-03)


### Bug Fixes

* **docker-compose:** corriger la variable d'image pour trivy dans docker-compose.yml ([cb5bb86](https://github.com/vegito-app/local/commit/cb5bb865118ac4753d3530dc3c942bd8d2df4c08))
* **docker:** ajouter des variables d'image pour l'application exemple mobile et corriger les références d'image ([0324249](https://github.com/vegito-app/local/commit/03242490268476a38c390248dcb5104251ca32fd))
* **docker:** ajouter des variables par défaut pour les dépôts d'images Docker ([7fa75d2](https://github.com/vegito-app/local/commit/7fa75d2e47e0629475226d18539b0c61938d2e46))
* **docker:** ajouter la variable VEGITO_DOCKER_BUILDX_ENABLE_ARM_BUILDER et supprimer les variables DockerHub inutilisées ([c2a849b](https://github.com/vegito-app/local/commit/c2a849b3c3aae6c3af0aeea95eb32c9453f7792b))
* **docker:** corriger la syntaxe de la variable d'image pour le service Trivy ([0b5722b](https://github.com/vegito-app/local/commit/0b5722bbd76ad4ab79b4fbf777d631f27e602f8c))
* **docker:** mettre à jour la version des images publiques Docker à v0.0.11 ([cd9372f](https://github.com/vegito-app/local/commit/cd9372f7d29e328bb1bdf3d060400bb71beca456))
* **docker:** mettre à jour la version du driver uiautomator2 à 5.0.0 ([93a906b](https://github.com/vegito-app/local/commit/93a906be83b12fb6301daef2b4b49ed6fdbde22a))
* **docker:** mettre à jour le référentiel d'image Docker pour les services Android Studio, Trivy et l'application exemple ([50409d0](https://github.com/vegito-app/local/commit/50409d04c854764614fe37a0ed345243eb3c54e2))
* **example-application:** supprimer les variables d'image Docker obsolètes ([26494e1](https://github.com/vegito-app/local/commit/26494e185360f318aea8492d72250a5875823f21))
* **makefiles:** harmoniser les définitions des variables d'image Docker ([82a7ba9](https://github.com/vegito-app/local/commit/82a7ba9e5714c631cbaeb9318c0306b68edf95c0))
* **trivy:** mettre à jour la version de Trivy à 0.76.1 ([65075c5](https://github.com/vegito-app/local/commit/65075c5e412265adc60b9effc3d33fae0389f499))

## [1.27.0](https://github.com/vegito-app/local/compare/v1.26.0...v1.27.0) (2026-10-28)


### Features

* **docker-bake:** ajouter des groupes pour l'application vegito et mettre à jour les variables d'image du robotframework ([2419c10](https://github.com/vegito-app/local/commit/2419c103edc2e1fcdf03f88ae6a9ad2f6ec1634c))
* **docker:** ajouter des groupes de construction pour la gestion des tags d'images Docker ([a4558d1](https://github.com/vegito-app/local/commit/a4558d16124c8e2cfe1ce6fdc5f9574e788725d1))
* **docker:** ajouter des variables pour la gestion des images de construction et mettre à jour les références d'image ([ea3e78c](https://github.com/vegito-app/local/commit/ea3e78cc84008ab1730256be7b65df7caffa99e4))
* **docker:** ajouter des variables pour la gestion des images Docker Hub et corriger la duplication de contexte ([f861aee](https://github.com/vegito-app/local/commit/f861aeed2c3e3143b7c166407fedbc978eabe9a9))
* **docker:** ajouter la configuration locale pour Docker Compose ([1f640e0](https://github.com/vegito-app/local/commit/1f640e0c3f0fa73fc391f42bc23fb0dacab82354))
* **docker:** configurer le DNS natif pour le démon BuildKit et ajuster la commande de bootstrap ([c82bebe](https://github.com/vegito-app/local/commit/c82bebe89abb470f8af48e05e580653011d3243b))
* **docker:** mettre à jour la configuration des images publiques et corriger le chemin de l'image locale ([7add3a3](https://github.com/vegito-app/local/commit/7add3a32fac6647942baace0b37c01981b96cd72))
* **docker:** mettre à jour les configurations des dépôts Docker et des images ([ff3c5c9](https://github.com/vegito-app/local/commit/ff3c5c9649103888fdd2f2187511f6ecb7ec4625))
* **docker:** mettre à jour les configurations des dépôts et des images pour le cache local ([8bcb9a6](https://github.com/vegito-app/local/commit/8bcb9a6736738029fd49e00e27cf8c65771aae9b))
* **docker:** refactor les contextes de construction et d'exécution pour les applications et les tests ([607a4f1](https://github.com/vegito-app/local/commit/607a4f11c9af013c1265a6a9e57cd35bea16c908))
* **functional-tests:** ajouter la variable VEGITO_DOCKER_PUBLIC_REPOSITORY pour la configuration Docker ([11e42dd](https://github.com/vegito-app/local/commit/11e42ddde3505c9a5ed2c2801f89689185d3d7d4))


### Bug Fixes

* **docker-compose:** corriger la version de l'image du robotframework et ajuster la configuration de l'application exemple ([b21e601](https://github.com/vegito-app/local/commit/b21e6011d2486681381566d709ac1ea1007272c5))
* **docker:** ajouter la variable platforms au target local-android-emulator-flutter-version-ci ([de5a54f](https://github.com/vegito-app/local/commit/de5a54fba257b6f00f67bf291fe6aa4371941d80))
* **docker:** corriger l'adresse DNS par défaut pour le service GitHub Actions ([0934d2e](https://github.com/vegito-app/local/commit/0934d2ee2da6ee227955cffa8fb9a0ac89c73291))
* **docker:** corriger la référence de la variable d'image pour trivy ([9d89f2d](https://github.com/vegito-app/local/commit/9d89f2d3340ee0237dfeca06f68fc2bc2d5d7d0e))
* **docker:** corriger les références d'image pour le builder et exporter la variable d'images publiques ([6b759b9](https://github.com/vegito-app/local/commit/6b759b9a49f85d3561c17d1f34b8de478b14bea4))
* **docker:** mettre à jour la version par défaut des images publiques à "latest" et ajuster les variables pour le support ARM ([b6d7e49](https://github.com/vegito-app/local/commit/b6d7e49855160de9ec396478ba1ba382a4e774b6))
* **emulator:** supprimer la variable obsolète pour le cache d'image Flutter ([2ea0a24](https://github.com/vegito-app/local/commit/2ea0a24e65c7c44100c58bfab67b373649699696))
* **trivy:** mettre à jour les variables d'image pour utiliser la base d'image locale ([06a92f1](https://github.com/vegito-app/local/commit/06a92f11663a6dbe0d9408ccf818fac7cc022af3))

## [1.26.0](https://github.com/vegito-app/local/compare/v1.25.0...v1.26.0) (2026-10-18)


### Features

* **android:** add local-android-appium to local-android-runners group ([39d4604](https://github.com/vegito-app/local/commit/39d460427d9952251bc1aa62eba3dc7ef5a106ee))
* **android:** ajouter la synchronisation du répertoire racine Flutter dans container-install.sh ([eaaa681](https://github.com/vegito-app/local/commit/eaaa6811cf85f32ca7dfdbe609a1f697afa59e25))
* **docker:** ajouter des variables d'environnement pour le support ARM dans le runner GitHub Actions ([590d05b](https://github.com/vegito-app/local/commit/590d05be0a81656bc9e6bc6c6d5fbaabbe38d32b))
* **docker:** enable support for linux/arm64 platform in docker-bake.hcl ([2ae0fa2](https://github.com/vegito-app/local/commit/2ae0fa2f79449575e0cf4c8fa1ca8687ab2baa8c))
* **docker:** mettre à jour les versions des images Docker et ajuster les cibles des groupes de services ([d2934ca](https://github.com/vegito-app/local/commit/d2934ca5bf396b951e9726bedd5fcbcda02bda03))
* **robotframework:** ajouter le contexte Docker pour l'image Debian Robot Framework ([2173a18](https://github.com/vegito-app/local/commit/2173a18d5ee1c2da7f84b2111934a818e2bd5ef1))


### Bug Fixes

* **docker:** corriger le chemin de l'image Docker pour le contexte Alpine Rust ([0ae2d19](https://github.com/vegito-app/local/commit/0ae2d198d01ed5f0182a6b9c503f2b56b446392a))
* **docker:** corriger les cibles des groupes local-android et local-android-ci dans docker-bake.hcl ([ca957c4](https://github.com/vegito-app/local/commit/ca957c4076cc6e83159313c4ce375422cbee9b39))
* **docker:** renommer LOCAL_DOCKER_BUILDX_NAME en VEGITO_DOCKER_BUILDX_NAME pour la cohérence ([09b73c1](https://github.com/vegito-app/local/commit/09b73c1dca045723a9093c5d1e08feb51e356979))
* **makefile:** supprimer la variable VEGITO_DOCKER_PUBLIC_REPOSITORY pour éviter les conflits ([420e974](https://github.com/vegito-app/local/commit/420e974e7ab1fb3661242f80a09e03ade6b67eee))

## [1.26.0](https://github.com/vegito-app/local/compare/v1.25.0...v1.26.0) (2026-10-17)


### Features

* **android:** add local-android-appium to local-android-runners group ([39d4604](https://github.com/vegito-app/local/commit/39d460427d9952251bc1aa62eba3dc7ef5a106ee))
* **android:** ajouter la synchronisation du répertoire racine Flutter dans container-install.sh ([eaaa681](https://github.com/vegito-app/local/commit/eaaa6811cf85f32ca7dfdbe609a1f697afa59e25))
* **docker:** enable support for linux/arm64 platform in docker-bake.hcl ([2ae0fa2](https://github.com/vegito-app/local/commit/2ae0fa2f79449575e0cf4c8fa1ca8687ab2baa8c))
* **docker:** mettre à jour les versions des images Docker et ajuster les cibles des groupes de services ([d2934ca](https://github.com/vegito-app/local/commit/d2934ca5bf396b951e9726bedd5fcbcda02bda03))
* **robotframework:** ajouter le contexte Docker pour l'image Debian Robot Framework ([2173a18](https://github.com/vegito-app/local/commit/2173a18d5ee1c2da7f84b2111934a818e2bd5ef1))


### Bug Fixes

* **docker:** corriger le chemin de l'image Docker pour le contexte Alpine Rust ([0ae2d19](https://github.com/vegito-app/local/commit/0ae2d198d01ed5f0182a6b9c503f2b56b446392a))
* **docker:** corriger les cibles des groupes local-android et local-android-ci dans docker-bake.hcl ([ca957c4](https://github.com/vegito-app/local/commit/ca957c4076cc6e83159313c4ce375422cbee9b39))

## [1.25.0](https://github.com/vegito-app/local/compare/v1.24.0...v1.25.0) (2026-10-16)


### Features

* **ci:** add local-android-runners-ci to local-services-ci group ([cbd2fb0](https://github.com/vegito-app/local/commit/cbd2fb0ee5c5da6fd1ec8a5de74b5a91bf730569))

## [1.24.0](https://github.com/vegito-app/local/compare/v1.23.0...v1.24.0) (2026-10-16)


### Features

* **android:** add emulator readiness checks and cleanup for APK full start ([54fbc17](https://github.com/vegito-app/local/commit/54fbc17e68fc0e49c143161de5e4f171ab86d7d8))
* **docker-compose:** add vscode-store volume configuration for GitHub Actions runner ([2673d6f](https://github.com/vegito-app/local/commit/2673d6f423f7778711bd44d02795d141d3e84692))
* **firebase-emulators:** enhance port forwarding and subscription handling ([6485a01](https://github.com/vegito-app/local/commit/6485a01b3305066211f8c23cb3d34bc243513730))
* **github-actions:** add GCLOUD environment variable to GitHub Actions runner configuration ([867560c](https://github.com/vegito-app/local/commit/867560cf59a0946e3cc2222f5759af0eec85e15d))
* **github-actions:** update Docker login command and add Docker Hub credentials to compose ([c099d97](https://github.com/vegito-app/local/commit/c099d97fb9c8527f5f3b30e129365b567cb89a6c))
* **local-services:** add Stripe service to local services group ([c0bb2d0](https://github.com/vegito-app/local/commit/c0bb2d0935b41d3789316a8b52a8247773609aa7))
* **nestor:** drop local git subtree ([6da2985](https://github.com/vegito-app/local/commit/6da29858ede6006848a0f116a7e326f34b4af95a))
* **stripe:** refactor Stripe container scripts and update webhook secret handling ([91ac194](https://github.com/vegito-app/local/commit/91ac1948e3c71fa72d81fa5d401e2baa052cce36))
* **trivy:** add Trivy HTML report template and update Makefile reference ([bbbd489](https://github.com/vegito-app/local/commit/bbbd4891bb1f475da84b05e40e318fa59908498a))
* **workflows:** add Docker Hub credentials as optional inputs in pipeline ([0809ada](https://github.com/vegito-app/local/commit/0809ada0e864185776c38cf01d118b5305392725))
* **workflows:** add docker_registry_mode input to pipeline and update workflows to use Docker Hub ([104fb1a](https://github.com/vegito-app/local/commit/104fb1a557847afd3f5dc5d601ecd301b6addd03))


### Bug Fixes

* **devcontainer:** correct script names in entrypoint and update Docker Compose for service restarts ([dcfb3ed](https://github.com/vegito-app/local/commit/dcfb3ed1459c7862de357aea9813bbd78369419c))
* **devcontainer:** update Docker Compose file for VSCode setup and correct Golang context reference ([df118d0](https://github.com/vegito-app/local/commit/df118d08f209eee9224002180753dc15cc324a25))
* **docker-bake.hcl:** add local-trivy to local services groups ([fcff847](https://github.com/vegito-app/local/commit/fcff84738b37d6476cebb14eb406d5f9ba9ddc74))
* **docker-bake.hcl:** update Golang project context image tag without desktop-x ([b8e472a](https://github.com/vegito-app/local/commit/b8e472aa8d37cddf5f7fe34c6e007344340d5ed5))
* **docker-bake:** comment out linux/arm64 platform in platforms variable ([7f66e6f](https://github.com/vegito-app/local/commit/7f66e6ffb573fb02ebf7e66dc401ad81ca5f69f1))
* **docker-bake:** remove unused registry cache reference for Trixie Debian image ([981ca41](https://github.com/vegito-app/local/commit/981ca410d429b083929b74cd413dca1689bebe3e))
* **docker-bake:** update context targets and image tags for local project builds ([b826596](https://github.com/vegito-app/local/commit/b8265968a40624e5b3e85b6c4d02c2291db22e6b))
* **docker-compose.yml, container-up.sh:** update Android emulator headless args and remove unused port ([150f9ac](https://github.com/vegito-app/local/commit/150f9ac7e0365746eb547e25b8498ec444785071))
* **docker-compose.yml, tests.mk:** standardize image versioning and export test directory variables ([393e129](https://github.com/vegito-app/local/commit/393e129e82159511b1ff90db2f4c589589a49872))
* **docker-compose.yml:** remove restart policy from example-application-tests service ([23de93d](https://github.com/vegito-app/local/commit/23de93d7e19b6331270ceaec86313423b67a0a2f))
* **docker-io.mk:** update Docker Hub login to use local variables for credentials ([69ce374](https://github.com/vegito-app/local/commit/69ce374f883876cecd93f07c25f2528f569c9088))
* **docker.mk:** update VEGITO_DOCKER_REGISTRIES default value to remove gcr ([8f369ee](https://github.com/vegito-app/local/commit/8f369ee4e62f5bdc0217cda3badca2e4bb923bae))
* **Dockerfile, docker-bake.hcl:** update NodeJS dependencies and increment runner version ([4ed7d9b](https://github.com/vegito-app/local/commit/4ed7d9be5088497b5ddcab750bffa474888513db))
* **Dockerfile, entrypoint.sh:** refactor user setup and simplify entrypoint script ([022d504](https://github.com/vegito-app/local/commit/022d504fbf410be6a8a552d1e89571cce85fc6f1))
* **Dockerfile:** add CMD instruction for starting Android Appium ([287f384](https://github.com/vegito-app/local/commit/287f384f5dad0e0abedfe74c739e8b95cdf29043))
* **Dockerfile:** remove non-root user argument and home environment variable ([d1394e3](https://github.com/vegito-app/local/commit/d1394e306ce8a632897665bfddfa24607375543a))
* **docker:** update Docker Compose commands and permissions for local builder startup ([56e5ff7](https://github.com/vegito-app/local/commit/56e5ff7bb495997bfb13506d4ff8b8b8b77a24a2))
* **dotenv:** remove unused dev service configuration and fix shm_size syntax ([a2d3f69](https://github.com/vegito-app/local/commit/a2d3f69b824a07974728df192a6d197a1ecb85d3))
* **emulators:** improve background job handling and enhance port forwarding logic ([6223287](https://github.com/vegito-app/local/commit/62232875571ad1a06d156437291a4da5ddb58daa))
* **emulators:** remove redundant Pub/Sub subscription creation rules and streamline initialization ([a6960de](https://github.com/vegito-app/local/commit/a6960dee3eca864894f291b2af2eb3d5465abd29))
* **emulators:** simplify entrypoint command handling and ensure proper waiting for background jobs ([5b6e484](https://github.com/vegito-app/local/commit/5b6e484b1311a8d41f6c7197744f69d00be4dc28))
* **emulator:** streamline emulator restart process and enhance cleanup commands ([4ef00c5](https://github.com/vegito-app/local/commit/4ef00c526481de37bb3adcf4b6c7cb10938dc04d))
* **go.mod:** update Go version to 1.27.2 and upgrade dependencies across multiple modules ([bb83ab6](https://github.com/vegito-app/local/commit/bb83ab669e575252d3e9963a42ef1e744c474831))
* **Makefile, Dockerfile:** export LOCAL_VERSION and update WORKDIR path ([0b07c0e](https://github.com/vegito-app/local/commit/0b07c0ec0483b6f973b41c2e6e872636727d5113))
* **Makefile:** remove unused image version variables for clarity ([6618d26](https://github.com/vegito-app/local/commit/6618d2662ff4b1bc2b4ea7b4dd7265465969c1a6))
* **makefiles:** update docker-tags-md-ci target to use vegito-docker-build-tags-list-ci-md ([917a411](https://github.com/vegito-app/local/commit/917a411275b022c478cb96d847d11b3254094a92))
* **Makefile:** update image pull targets to use local naming conventions ([af53e0c](https://github.com/vegito-app/local/commit/af53e0c8bc7471b1457b714c4be76d8c9785facb))
* **trivy:** add container installation script and update entrypoint to call it ([3365f6b](https://github.com/vegito-app/local/commit/3365f6b2135c5d3fc161fe1f5caee3cd296f3c6f))
* **trivy:** update image versioning in docker-compose and makefile ([cd35724](https://github.com/vegito-app/local/commit/cd35724c0c7ae66921277265d48e9dbc73d87670))
* **trivy:** update Trivy version to 0.75.0 in Dockerfile and docker-bake.hcl ([90790cf](https://github.com/vegito-app/local/commit/90790cf5a467ee0dc9b190320ffea224ab582d9c))
* update image names and export variables in build configurations ([a40b0b8](https://github.com/vegito-app/local/commit/a40b0b8acb53fbb0217a2d74a2d195fbc8f1cec4))
* **workflows:** refactor Trivy scan workflow to include project and registry inputs ([b8d6f47](https://github.com/vegito-app/local/commit/b8d6f47e39464ff469e5c25c3b07a9854e35e421))
* **workflows:** remove unused build-prod job from application-main-release.yml ([5581f76](https://github.com/vegito-app/local/commit/5581f762f354c4e15710f4c2d035f291b878a495))
* **workflows:** rename Docker login and buildx setup targets in Makefile and workflows ([6d50a6b](https://github.com/vegito-app/local/commit/6d50a6bf6f353ed813c838f65628e3d554881869))
* **workflows:** update build job to use environment variable for registry cache and adjust environments ([3f119ca](https://github.com/vegito-app/local/commit/3f119ca0d792a509ffe97f5776842b5c61147b6a))
* **workflows:** update version-metadata job to use input environment instead of matrix ([a5b2a78](https://github.com/vegito-app/local/commit/a5b2a7847b90e73b518a180d34f373332fbfae6b))

## [1.22.0](https://github.com/vegito-app/local/compare/v1.21.0...v1.22.0) (2026-04-14)


### Features

* **docker-bake:** separate cache variables for version and latest builds ([a24df04](https://github.com/vegito-app/local/commit/a24df04bd8e6774936e268aba918dd93f95c08b3))
* **docker:** comment out 'dockerhub' from CI build groups ([d7ea04f](https://github.com/vegito-app/local/commit/d7ea04f175e1a9bc2e72fe0cb59af237f783ef40))
* **docker:** enhance docker cache configuration and simplify image versioning ([46f2efd](https://github.com/vegito-app/local/commit/46f2efd40c5ae8e6113874eef59797d99f0433a0))
* **docker:** introduce non-root user for Docker backend build ([0fd21b3](https://github.com/vegito-app/local/commit/0fd21b3a9f06f21dd209d25c3037e3cce861675b))
* **firebase-emulators:** enhance setup and initialization process ([0194e2c](https://github.com/vegito-app/local/commit/0194e2c3c317ae4fb1a3c581fdd335dd91364f41))
* **github-actions:** add local cache enable option in docker-compose ([1a39557](https://github.com/vegito-app/local/commit/1a395574bbc8b2429f50b800003f254085611ac2))


### Bug Fixes

* **docker:** align local caching in docker bake config files ([95b3103](https://github.com/vegito-app/local/commit/95b3103b1c8b73130d3c431eda40797530e6315e))
* **dockerfile:** ensure non-root user owns go cache directories ([4c065e8](https://github.com/vegito-app/local/commit/4c065e8b318d72dc1263dfc71a60e99a2c9a387c))
* **security:** patch CVE-2026-32282 in go ([d9fa045](https://github.com/vegito-app/local/commit/d9fa045d381b1e02f1fda35827742fb01de80d33))

## [1.21.0](https://github.com/vegito-app/local/compare/v1.20.2...v1.21.0) (2026-04-08)


### Features

* **workflows:** add option for public release details in version-finalize.yml ([e8ab099](https://github.com/vegito-app/local/commit/e8ab099ab7f8e848c6b597a1d9ce37d931561d63))

### [1.20.2](https://github.com/vegito-app/local/compare/v1.20.1...v1.20.2) (2026-04-07)

### [1.20.1](https://github.com/vegito-app/local/compare/v1.20.0...v1.20.1) (2026-04-07)

## [1.20.0](https://github.com/vegito-app/local/compare/v1.19.1...v1.20.0) (2026-04-07)


### Features

* **devops:** improve customization and consistency in container setups ([c1cd4f1](https://github.com/vegito-app/local/commit/c1cd4f161d81b149e841d67454c0df3478c6a26d))
* **Dockerfile:** enhance permissions management and directory creation for non-root user ([e3c6b06](https://github.com/vegito-app/local/commit/e3c6b06f8e577d20b3b4fc5439048aac972202ad))
* **github-actions:** add conditional mobile workflows ([f30ed68](https://github.com/vegito-app/local/commit/f30ed68c61f9723d7a137ec10ac3764b9f3eab3e))


### Bug Fixes

* **docker:** update docker context command in buildx setup ([3ce7624](https://github.com/vegito-app/local/commit/3ce7624e536f81d84dce9a3b2456be731752aab3))
* **security:** patch CVE-2026-34986 in go-jose (DoS via JWE panic) ([e7861c1](https://github.com/vegito-app/local/commit/e7861c1c7e22610b0c197e647fafe7150b0356ca))

### [1.19.1](https://github.com/vegito-app/local/compare/v1.19.0...v1.19.1) (2026-04-03)

## [1.19.0](https://github.com/vegito-app/local/compare/v1.18.0...v1.19.0) (2026-04-03)


### Features

* **docker:** add new targets to local-release-ci group ([10ab452](https://github.com/vegito-app/local/commit/10ab4525ea30dd871771a0ba56a3cc770a952e52))
* **github-actions:** integrate application-pipeline locally ([cfa0d1e](https://github.com/vegito-app/local/commit/cfa0d1ec85cf491b3d23b7d630e39516789cfeea))

## [1.18.0](https://github.com/vegito-app/local/compare/v1.17.0...v1.18.0) (2026-04-03)


### Features

* **build-context:** use dynamic context for Dockerfile build ([31dd964](https://github.com/vegito-app/local/commit/31dd9644f43ee7b79484ec513042537f50677d96))
* **ci/cd:** add environment and release bucket mapping to GitHub application pipeline ([d43cc49](https://github.com/vegito-app/local/commit/d43cc4936a4726cc22425f60930dae98a8137111))
* **ci:** add staging and prod environments to Github Actions workflow ([7761672](https://github.com/vegito-app/local/commit/7761672f7ed19cadff5285cad39275e9ddc1a5bf))
* **docker:** add option to enable RAM builder in Docker buildx ([6c9ede0](https://github.com/vegito-app/local/commit/6c9ede0e1cc688a1ac22d1af2c90662f200e7266))
* **docker:** add vegito-example-application-services-ci to local-services-ci group ([159ff53](https://github.com/vegito-app/local/commit/159ff5344cbcaeba7d48b209bcd0e91261b78b08))
* **docker:** enable local-android-flutter-ci target in bake file ([99dae0c](https://github.com/vegito-app/local/commit/99dae0ca0a2ba7bcf1988363d619c7e258c14062))
* **docker:** streamline CI Docker images build process ([5ae43bf](https://github.com/vegito-app/local/commit/5ae43bf821b03ca16a73a8e64e6c434bd69f3994))
* **frontend-build:** migrate to server-side rendering (SSR) ([4640d6c](https://github.com/vegito-app/local/commit/4640d6c65990a64f31a0cdbd2c801137dffd780f))
* **github-actions:** change 'echo' to 'printf' for new changelogs in version-changelog.yml ([dbaefbf](https://github.com/vegito-app/local/commit/dbaefbfa4f83f312af15194e042fbd3be23731a5))
* **github-actions:** configure git user for standard-version in version-changelog.yml ([c9b2cfb](https://github.com/vegito-app/local/commit/c9b2cfb71e0fb0b636f017cd2d1df68e2dbe6f59))
* **github-workflows:** enhance versioning process with accurate commit SHA ([b24972c](https://github.com/vegito-app/local/commit/b24972c64b115021bb82a5b3164c2950c901493c))
* **release-workflow:** enhance release note generation with security metadata ([dd0b780](https://github.com/vegito-app/local/commit/dd0b7803a109160ee259d4e75c33f7f37dd1aaca))


### Bug Fixes

* **docker:** rename 'example-applications' to 'vegito-example-application-applications' ([aeb07e8](https://github.com/vegito-app/local/commit/aeb07e870541f368657f79073303fb65ec417106))

## [1.17.0](https://github.com/vegito-app/local/compare/v1.16.0...v1.17.0) (2026-04-01)


### Features

* **backend:** add target to delete backend image in GCloud ([ce80df3](https://github.com/vegito-app/local/commit/ce80df3fb9c31046c42ee08325aa0a92b6a51b59))
* **build-config:** Enhance Android and Docker configurations ([21a12e6](https://github.com/vegito-app/local/commit/21a12e6e96db1794004a274228797658d544514b))
* **build:** improve caching and retry logic for Go module downloads ([6d61ecd](https://github.com/vegito-app/local/commit/6d61ecdcfd75ff3c2b2a35253b3656d3cb2c0c61))
* **CI/CD:** add Google Cloud Project ID to GitHub functional tests workflow ([7e0713a](https://github.com/vegito-app/local/commit/7e0713a9023776ee9cfc7c56e736c14e09857965))
* **ci:** adjust dependencies and metadata extraction ([fb7a1f8](https://github.com/vegito-app/local/commit/fb7a1f86bdd69b290ddff75c0bba2abf4e25fd10))
* **CI:** update GitHub actions workflow with environment-specific artifact buckets ([10d3d6d](https://github.com/vegito-app/local/commit/10d3d6d22c02ea1571f276afd5fadd20a221d538))
* **CI:** use separate make target for running commands in CI ([ad8fde0](https://github.com/vegito-app/local/commit/ad8fde0b0ce950326b8cb79362ce8f6185721ed1))
* **dependencies:** update multiple Go dependencies ([b523c5c](https://github.com/vegito-app/local/commit/b523c5c74804540142704500f33e5c560347a731))
* **docker-bake:** replace debian_image argument with context in Docker targets ([f3b2225](https://github.com/vegito-app/local/commit/f3b2225247398fff434a885b2d3d90021d9a6dd1))
* **docker-bake:** split local-firebase-emulators-ci into version and latest targets ([daadc04](https://github.com/vegito-app/local/commit/daadc045da14c90aba0f8e55409b0e91fd20fde2))
* **docker:** add local-vault-dev-ci to local-services-ci group ([363d0a7](https://github.com/vegito-app/local/commit/363d0a72bed244fd4ee8ce4d4b4fb0ff06196c50))
* **docker:** introduce Dockerfile and update build configurations ([524752b](https://github.com/vegito-app/local/commit/524752b1aebf829983bd4a7a045462862490a0c4))
* **docker:** refactor target groups for CI in Appium, Flutter and Studio ([c683550](https://github.com/vegito-app/local/commit/c683550387b14db7b8f39d7cb8ebb046e256fcde))
* **docker:** update default Go version in docker-bake.hcl ([0f6194c](https://github.com/vegito-app/local/commit/0f6194cef8673015298de97ff31a81d79f34d126))
* **github-actions:** add new required env variable for workflows ([416858a](https://github.com/vegito-app/local/commit/416858a3ee13514c84e9eecfcd0fb79b1d78ad20))
* **trivy:** add image pull step before scan ([ed34235](https://github.com/vegito-app/local/commit/ed34235bae357fb186a3ba152171d59f6b0bc0db))
* **trivy:** add Trivy vulnerability scanner integration ([a7301e6](https://github.com/vegito-app/local/commit/a7301e6dbcdb68c7d3239d289e8cea09c81680c7))
* **workflow:** improve release metadata fetching in version-finalize ([0e46802](https://github.com/vegito-app/local/commit/0e468025be590107b9e5b94392d83ec32180b719))
* **workflows:** enhance release notes with GCloud metadata ([9d76ad9](https://github.com/vegito-app/local/commit/9d76ad9c585d5d16331efaa34b15e7dd0ca0771d))
* **workflows:** introduce use_registry_cache variable in workflows ([5b5b56d](https://github.com/vegito-app/local/commit/5b5b56dc704b9388785e3dad416bd8f298b984cc))


### Bug Fixes

* **config:** fix environment redundant name prefix ([a8d3fcf](https://github.com/vegito-app/local/commit/a8d3fcf16de9a39460e1eae5dc7d164cabe36073))
* **docker:** correct target name in local-applications-ci group ([2019d1b](https://github.com/vegito-app/local/commit/2019d1bbefdc0d50f5524ab07cdda0bd484f68ac))

## [1.16.0](https://github.com/vegito-app/local/compare/v1.15.4...v1.16.0) (2026-03-16)


### Features

* **android:** add optional Facebook app ID and client token configurations ([ebcb015](https://github.com/vegito-app/local/commit/ebcb0158634b05048cc6f4e3b4ee16e03aed3207))
* **build:** introduce separate targets for latest CI images ([764dbf8](https://github.com/vegito-app/local/commit/764dbf81956b3edf24bd59f2c93b0513bfed8a96))
* **ci:** add alias name for Android release keystore in build workflow ([8a59e8c](https://github.com/vegito-app/local/commit/8a59e8c766ed11197312abdcadef1a27d01b23e5))
* **dotenv:** add android package name environment variable ([034a7a3](https://github.com/vegito-app/local/commit/034a7a3bfb6ae14f49888267829e64a4d5ad998c))
* **emulators:** update export metadata and add storage export ([02f5f44](https://github.com/vegito-app/local/commit/02f5f44fc6402e4c11e96778a4f7d2d319518a00))
* **makefile:** add dynamic compose project name configuration ([86fad2f](https://github.com/vegito-app/local/commit/86fad2f7ec0dc7321eeb07ff1b430873a266137a))
* **workflow:** add android keystore path to CI configurations ([338e2cc](https://github.com/vegito-app/local/commit/338e2cc9f57ae75cf341ba0426a12a1869efeebd))
* **workflow:** add INFRA_ENV variable and update Trivy version ([4747925](https://github.com/vegito-app/local/commit/474792537af0aedf2eaf7155033e1a5385efb1b3))


### Bug Fixes

* **android-studio:** update Android Studio download URL for Canary version ([202128a](https://github.com/vegito-app/local/commit/202128a7b4a5f9367407dc19b3bbb1d2011541b1))

### [1.15.4](https://github.com/vegito-app/local/compare/v1.15.3...v1.15.4) (2026-02-24)

### [1.15.3](https://github.com/vegito-app/local/compare/v1.15.2...v1.15.3) (2026-02-18)

### [1.15.2](https://github.com/vegito-app/local/compare/v1.15.1...v1.15.2) (2026-02-17)


### Bug Fixes

* **workflow:** correct path for release notes in version-finalize ([f599fcb](https://github.com/vegito-app/local/commit/f599fcb5004130b42b6c60d92aafc6cc1d325a47))

### [1.15.1](https://github.com/vegito-app/local/compare/v1.15.0...v1.15.1) (2026-02-16)

## [1.15.0](https://github.com/vegito-app/local/compare/v1.14.0...v1.15.0) (2026-02-14)


### Features

* **ci:** add Google Cloud authentication to version-finalize workflow ([b2c4d67](https://github.com/vegito-app/local/commit/b2c4d679ae3443a5f5c96e7fa304cd6f167abb66))

## [1.14.0](https://github.com/vegito-app/local/compare/v1.13.0...v1.14.0) (2026-02-14)


### Features

* **ci:** enhance workflow with configurable release bucket options ([f7c5582](https://github.com/vegito-app/local/commit/f7c55827f348bb984b42ec0b6da242a0a6ed2da1))
* **robotframework:** add output directory and CI execution target ([87bdda1](https://github.com/vegito-app/local/commit/87bdda1e64daab33b2af15618a63391f50c95d4c))

## [1.13.0](https://github.com/vegito-app/local/compare/v1.12.0...v1.13.0) (2026-02-12)


### Features

* **devcontainer:** enhance vscode integration and update environment settings ([e364dc5](https://github.com/vegito-app/local/commit/e364dc52b36fef02e73a44f05bc3e188ccad0bdf))
* **devcontainers:** add support for VS Code Codespaces and enhance GitHub Actions setup ([5539a07](https://github.com/vegito-app/local/commit/5539a07b50d1dd20b369dc85196efbf2bd3755b3))
* **workflow:** add configurable bucket naming for GCS uploads ([a3b0077](https://github.com/vegito-app/local/commit/a3b0077a5a9122c708371a2d99010c5bfcd46aa9))

## [1.12.0](https://github.com/vegito-app/local/compare/v1.11.0...v1.12.0) (2026-02-09)


### Features

* **devcontainer:** improve KVM group handling ([f88429e](https://github.com/vegito-app/local/commit/f88429edd307525a714f5aa6ecbbb4d50d6595d9))
* **devcontainers:** add support for VS Code Codespaces and enhance GitHub Actions setup ([ee9a018](https://github.com/vegito-app/local/commit/ee9a018d37ef2e3b8dddd4647fa984f7530c022b))

## [1.11.0](https://github.com/vegito-app/local/compare/v1.10.0...v1.11.0) (2026-01-31)


### Features

* **android:** integrate android.mk in build process and enhance AVD script ([241a489](https://github.com/vegito-app/local/commit/241a48958151bf37fae9c28e4a16887fc34fc743))
* **devcontainer:** improve cache management and script execution ([80ee258](https://github.com/vegito-app/local/commit/80ee258436dd5ad9691c73423e49fcdcee97a9fc))


### Bug Fixes

* **entrypoint:** create symlink for containers directory in workspace ([3912662](https://github.com/vegito-app/local/commit/3912662c09f65a925111fcbf6133f6a5cc3afe8d))

## [1.10.0](https://github.com/vegito-app/local/compare/v1.9.1...v1.10.0) (2026-01-22)


### Features

* **docker, mobile:** add Docker image tags CI target and fix mobile makefile typo ([50ec4be](https://github.com/vegito-app/local/commit/50ec4befc8fd47e380744fb51778069ce27f0ab2))
* **workflow:** enhance GCS upload with environment-specific artifact handling ([4ba487d](https://github.com/vegito-app/local/commit/4ba487d5739e5be3daff3154e7cb0b7206e6cb73))
* **workflows:** enhance backend release and Trivy scan workflows with GCS integration ([9c04626](https://github.com/vegito-app/local/commit/9c04626e21a28f969204e477042cc91b6245315b))


### Bug Fixes

* **workflow:** replace 'gcloud-auth-docker' with 'docker-login' ([a9bf794](https://github.com/vegito-app/local/commit/a9bf794d4c9bb42b40ffa68e340a8f5bd05090ac))

### [1.9.1](https://github.com/vegito-app/local/compare/v1.9.0...v1.9.1) (2025-12-31)

## [1.9.0](https://github.com/vegito-app/local/compare/v1.8.6...v1.9.0) (2025-12-28)


### Features

* **trivy:** add HTML report template and workflow for Docker image scanning ([23c1fee](https://github.com/vegito-app/local/commit/23c1fee6357f34f9193014f11c13e56dddbc8314))
* **workflows:** add version calculation and finalization GitHub Actions ([6e881a9](https://github.com/vegito-app/local/commit/6e881a99b8a22da56e823099068e3656c8509ec2))

### [1.8.6](https://github.com/vegito-app/local/compare/v1.8.5...v1.8.6) (2025-11-18)

### [1.8.5](https://github.com/vegito-app/local/compare/v1.8.4...v1.8.5) (2025-11-11)

### [1.8.4](https://github.com/vegito-app/local/compare/v1.8.3...v1.8.4) (2025-11-01)

### [1.8.3](https://github.com/vegito-app/local/compare/v1.8.2...v1.8.3) (2025-10-31)

### [1.8.2](https://github.com/vegito-app/local/compare/v1.8.1...v1.8.2) (2025-10-31)


### Bug Fixes

* **docker:** remove suppressed error output during tag listing ([98830dd](https://github.com/vegito-app/local/commit/98830ddc69994ba4cffbc84eef75711b4a88e604))

### [1.8.1](https://github.com/vegito-app/local/compare/v1.8.0...v1.8.1) (2025-10-31)

### [1.8.1](https://github.com/vegito-app/local/compare/v1.8.0...v1.8.1) (2025-10-31)

## [1.8.0](https://github.com/vegito-app/local/compare/v1.7.2...v1.8.0) (2025-10-31)


### Features

* **build:** update docker build group naming and add tag listings ([c05d0bb](https://github.com/vegito-app/local/commit/c05d0bbba177b2733b2f4e9e0e7b916c2658b3f8))

### [1.7.2](https://github.com/vegito-app/local/compare/v1.7.1...v1.7.2) (2025-10-31)


### Bug Fixes

* **entrypoint:** ensure symlink creation does not fail if it exists ([ce71d2c](https://github.com/vegito-app/local/commit/ce71d2cc8dccc06616753bbd2e5f5a1f82e536fb))

### [1.7.1](https://github.com/vegito-app/local/compare/v1.7.0...v1.7.1) (2025-10-30)

## [1.7.0](https://github.com/vegito-app/local/compare/v1.6.9...v1.7.0) (2025-10-30)


### Features

* **workflows:** enhance release and test logging ([59754d1](https://github.com/vegito-app/local/commit/59754d1424d2f58b81b44167367f80b6a6dc9c15))

### [1.6.9](https://github.com/vegito-app/local/compare/v1.6.8...v1.6.9) (2025-10-29)


### Bug Fixes

* **release-script:** correct image path for android preview ([b8ee522](https://github.com/vegito-app/local/commit/b8ee522347b7ccf23e5db207b3a3fdc229be5102))

### [1.6.8](https://github.com/vegito-app/local/compare/v1.6.7...v1.6.8) (2025-10-29)

### [1.6.7](https://github.com/vegito-app/local/compare/v1.6.6...v1.6.7) (2025-10-29)

### [1.6.6](https://github.com/vegito-app/local/compare/v1.6.5...v1.6.6) (2025-10-28)

### [1.6.5](https://github.com/vegito-app/local/compare/v1.6.4...v1.6.5) (2025-10-27)

### [1.6.3](https://github.com/vegito-app/local/compare/v1.6.2...v1.6.3) (2025-10-25)

### [1.6.2](https://github.com/vegito-app/local/compare/v1.6.1...v1.6.2) (2025-10-25)

### [1.6.1](https://github.com/vegito-app/local/compare/v1.6.0...v1.6.1) (2025-10-25)

## [1.6.0](https://github.com/vegito-app/local/compare/v1.5.3...v1.6.0) (2025-10-21)


### Features

* **docs:** add French README and rename release workflow ([b1e1394](https://github.com/vegito-app/local/commit/b1e13946e999e781e82dad56191364d97b9fccc8))
* **github-actions:** enhance Docker build process and add README for self-hosted runners ([39b34be](https://github.com/vegito-app/local/commit/39b34be04216b1bf2ecd9ab140df98711d5edea2))

### [1.5.3](https://github.com/vegito-app/local/compare/v1.5.2...v1.5.3) (2025-10-10)


### Bug Fixes

* **docker-compose:** increase replicas and parallelism for GitHub Actions runner ([49dfcc3](https://github.com/vegito-app/local/commit/49dfcc3591c768328e240a103e871e665fce3620))

### [1.5.2](https://github.com/vegito-app/local/compare/v1.5.1...v1.5.2) (2025-10-10)

### [1.5.1](https://github.com/vegito-app/local/compare/v1.5.0...v1.5.1) (2025-10-10)


### Bug Fixes

* **workflow:** correct formatting in docker image tag generation output ([9945781](https://github.com/vegito-app/local/commit/994578170307dbfe4a82f95c0211a960770b8679))

## [1.5.0](https://github.com/vegito-app/local/compare/v1.4.0...v1.5.0) (2025-10-10)


### Features

* **ci:** improve changelog and storage path structure ([fe1854e](https://github.com/vegito-app/local/commit/fe1854e3d43cc3e3f43a3c245e5d2a01097addfb))

## [1.4.0](https://github.com/vegito-app/local/compare/v1.3.0...v1.4.0) (2025-10-10)


### Features

* **android:** improve docker and CI workflow for Android development ([9e40479](https://github.com/vegito-app/local/commit/9e404798fb6ac681780d5c8f1a2e736693a0369c))

## [1.3.0](https://github.com/vegito-app/local/compare/v1.2.0...v1.3.0) (2025-10-08)


### Features

* **ci:** add step to download Android artifacts in workflow ([eb9faf2](https://github.com/vegito-app/local/commit/eb9faf29f2aa028afd45a9563cd84a607ac278cc))

## [1.2.0](https://github.com/vegito-app/local/compare/v1.1.0...v1.2.0) (2025-10-08)


### Features

* **android:** improve docker and CI workflow for Android development ([7f0310f](https://github.com/vegito-app/local/commit/7f0310f819fc7d323d61b3f001a14dc8532486c9))
* **containers:** integrate swiftshader for GPU emulation, update scripts ([be30394](https://github.com/vegito-app/local/commit/be3039412b7fcd087fdd3dae67212e347767990f))
* **devcontainer:** add .envrc initialization and improve directory structure ([663c144](https://github.com/vegito-app/local/commit/663c14465450693b8312b6884342fb0a42e279fc))
* **devcontainer:** improve container persistence and environment variables ([094aa80](https://github.com/vegito-app/local/commit/094aa809dcc4353cf3a2f3950f8674b165f828fc))
* **docker:** activate docker buildx for arm64 platforms ([c42666d](https://github.com/vegito-app/local/commit/c42666d0ed4d97836563a9142209453cae287f13))
* **github-actions:** enhance release and cleanup workflows ([094250f](https://github.com/vegito-app/local/commit/094250f0c2519dafe076bbb83e526ae89623604f))
* **github-actions:** update workflows and docker makefile for CI/CD improvements ([1dd61b7](https://github.com/vegito-app/local/commit/1dd61b7e44564c5e9fa0609a92bed979df87eed4))
* **security:** integrate Gitleaks for secret scanning ([edbf34c](https://github.com/vegito-app/local/commit/edbf34c29010d5c2fd5f962f8856fbebc0ace7f5))
* **workflow, dockerfile:** enhance changelog and keystore handling ([4808571](https://github.com/vegito-app/local/commit/4808571967d5c755afc0faf7a8a3f73959c37998))

### [0.0.3](https://github.com/vegito-app/local/compare/v0.0.2...v0.0.3) (2025-09-07)

### [0.0.2](https://github.com/vegito-app/local/compare/v0.0.1...v0.0.2) (2025-09-06)


### Features

* **docker:** refine CI/CD build scripts and docker composition ([91b7eca](https://github.com/vegito-app/local/commit/91b7eca792eb2aa85d50ea019d43896070dd53ec))

### [0.0.1](https://github.com/vegito-app/local/compare/v0.0.0...v0.0.1) (2025-09-06)
