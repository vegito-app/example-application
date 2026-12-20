# Changelog

All notable changes to this project will be documented in this file. See [standard-version](https://github.com/conventional-changelog/standard-version) for commit guidelines.

## [1.13.0](https://github.com/vegito-app/example-application/compare/v1.12.12...v1.13.0) (2026-12-20)


### Features

* **release:** render Bake graphs for the application release group ([9f53eda](https://github.com/vegito-app/example-application/commit/9f53eda03110c195b6f960f01f54ebb99a618e97))


### Bug Fixes

* **ci:** align dev-latest Android jobs with local v1.45.0 ([736d26c](https://github.com/vegito-app/example-application/commit/736d26c17dcdd5d15ba1f3af76f19414dd3649b9))
* **ci:** include the selected Docker override in Compose commands ([30023e1](https://github.com/vegito-app/example-application/commit/30023e19bc5ddf4e2463000fbabf531fddd81696))
* **ci:** resolve hardware profiles from the standalone application root ([f23aa77](https://github.com/vegito-app/example-application/commit/f23aa7724c107b291e5a9fd8d1cd7f98b4a13967))
* **devcontainer:** load the same Docker profile as Make ([7c97d79](https://github.com/vegito-app/example-application/commit/7c97d79aee3052aee2c8f2fb38ffb123c8d7987d))
* **dev:** select both local profiles and populate missing Docker socket settings ([2cc4ba1](https://github.com/vegito-app/example-application/commit/2cc4ba1144e7c614d49d88cd6e951957f25d7ccb))
* **docker:** corriger les chemins d'accès dans les Dockerfiles pour assurer la cohérence ([e49a713](https://github.com/vegito-app/example-application/commit/e49a713fe947052d1b519fc8fa597164dbd50dfe))
* **make:** resolve the bundled hardware profiles through LOCAL_DIR ([43b1c3b](https://github.com/vegito-app/example-application/commit/43b1c3b7154e49d44c521c670108caf808738eba))
* mettre à jour la version des images Docker publiques à v0.0.60 ([b34613a](https://github.com/vegito-app/example-application/commit/b34613a0f5b80e356d0aa4aae14f050505a2474d))
* mettre à jour les versions des workflows et des images de développement à v1.45.1 ([07dbd61](https://github.com/vegito-app/example-application/commit/07dbd610ff009203cbce0ef2e34518e2883b8c24))
* **mobile:** version Android Studio and Appium independently of local ([63723b3](https://github.com/vegito-app/example-application/commit/63723b37897433753c30d11788b74212a51a3171))
* **security:** upgrade golang.org/x/net to v0.64.0 for the backend ([02ba034](https://github.com/vegito-app/example-application/commit/02ba03455e2d172bb1b8ba4533907aeb3cdd8db2))

### [1.12.12](https://github.com/vegito-app/example-application/compare/v1.12.11...v1.12.12) (2026-11-30)

### [1.12.11](https://github.com/vegito-app/example-application/compare/v1.12.10...v1.12.11) (2026-11-30)

### [1.12.10](https://github.com/vegito-app/example-application/compare/v1.12.9...v1.12.10) (2026-11-29)

### [1.12.9](https://github.com/vegito-app/example-application/compare/v1.12.8...v1.12.9) (2026-11-26)

### [1.12.8](https://github.com/vegito-app/example-application/compare/v1.12.7...v1.12.8) (2026-11-18)

### [1.12.7](https://github.com/vegito-app/example-application/compare/v1.12.6...v1.12.7) (2026-11-18)

### [1.12.6](https://github.com/vegito-app/example-application/compare/v1.12.5...v1.12.6) (2026-11-18)

### [1.12.5](https://github.com/vegito-app/example-application/compare/v1.12.4...v1.12.5) (2026-11-18)

### [1.12.4](https://github.com/vegito-app/example-application/compare/v1.12.3...v1.12.4) (2026-11-15)

### [1.12.3](https://github.com/vegito-app/example-application/compare/v1.12.2...v1.12.3) (2026-11-15)

### [1.12.2](https://github.com/vegito-app/example-application/compare/v1.12.1...v1.12.2) (2026-11-14)


### Bug Fixes

* ajouter une condition pour l'upload des artefacts Android ([625125d](https://github.com/vegito-app/example-application/commit/625125d1668cae5282159042e644281e9f55c999))

### [1.12.1](https://github.com/vegito-app/example-application/compare/v1.12.0...v1.12.1) (2026-11-14)


### Bug Fixes

* mettre à jour les workflows et la version des images Docker à v1.31.1 ([f0cb004](https://github.com/vegito-app/example-application/commit/f0cb0047d1144d7fb51b6d990a5b18b19c39a13f))

## [1.12.0](https://github.com/vegito-app/example-application/compare/v1.11.2...v1.12.0) (2026-11-14)


### Features

* **github:** mettre à jour les workflows vegito-app/local vers la version v1.30.0 ([a421c4a](https://github.com/vegito-app/example-application/commit/a421c4a9ab92113237170ce8f7a3e004ff8af599))

### [1.11.2](https://github.com/vegito-app/example-application/compare/v1.11.1...v1.11.2) (2026-11-14)

### Bug Fixes

- mettre à jour les versions des workflows et des images Docker à v1.29.5 ([6f240bf](https://github.com/vegito-app/example-application/commit/6f240bf67d255e222c4969940c2ce1a35026aff8))

### [1.11.1](https://github.com/vegito-app/example-application/compare/v1.11.0...v1.11.1) (2026-11-13)

### Bug Fixes

- ajuster le filtrage des messages d'erreur dans la génération des balises Docker markdown pour CI ([3d5cc12](https://github.com/vegito-app/example-application/commit/3d5cc124d92db73a267dcc98824b2d45a8c4d11b))
- corriger l'espacement dans le filtre grep pour la génération de la liste des tags Docker ([1b0ccef](https://github.com/vegito-app/example-application/commit/1b0ccefe011d3aa7c412de90f4eba7fac7cf7eb2))
- renommer les variables d'image mobile pour inclure la version ([83dd317](https://github.com/vegito-app/example-application/commit/83dd31788e47ddd6419b5cd7ec04f031fe7771e4))

## [1.11.0](https://github.com/vegito-app/example-application/compare/v1.10.3...v1.11.0) (2026-11-13)

### Features

- ajouter une cible pour générer des balises Docker markdown pour CI ([0484a91](https://github.com/vegito-app/example-application/commit/0484a91838ba5f4ae44b1cb66d888da0af034fc5))

### [1.10.3](https://github.com/vegito-app/example-application/compare/v1.10.2...v1.10.3) (2026-11-13)

### Bug Fixes

- réorganiser les paramètres d'entrée pour les workflows de version et de construction ([4f19db2](https://github.com/vegito-app/example-application/commit/4f19db2b51804f05d6095578c9e85e242d728e1b))

### [1.10.2](https://github.com/vegito-app/example-application/compare/v1.10.1...v1.10.2) (2026-11-13)

### [1.10.1](https://github.com/vegito-app/example-application/compare/v1.10.0...v1.10.1) (2026-11-11)

## [1.10.0](https://github.com/vegito-app/example-application/compare/v1.9.2...v1.10.0) (2026-11-08)

### Features

- **pipeline:** mettre à jour les versions des workflows et ajouter le job d'upload des artefacts Android ([0412146](https://github.com/vegito-app/example-application/commit/0412146804b662736f52c1014408d5fab6d13c14))
- **pipeline:** mettre à jour les workflows vers la version 1.29.0 ([ee2fe6b](https://github.com/vegito-app/example-application/commit/ee2fe6b8752420f2ce15e202dca7cb2d234a2368))

### Bug Fixes

- **Makefile:** corriger une faute de frappe dans la déclaration de la cible .PHONY pour application-mobile-dump ([82ee41a](https://github.com/vegito-app/example-application/commit/82ee41ae5e3a7a4ef8eec0d7add8abab559cd5f6))

### [1.9.2](https://github.com/vegito-app/example-application/compare/v1.9.1...v1.9.2) (2026-11-05)

### Bug Fixes

- **pipeline:** mettre à jour la version des images Docker publiques à v0.0.13 ([a71f161](https://github.com/vegito-app/example-application/commit/a71f16119d33991ea12e0f04cc35c4e39797a030))
- **pipeline:** mettre à jour les versions des workflows et de l'environnement local à 1.27.5 ([74e8e3a](https://github.com/vegito-app/example-application/commit/74e8e3af766497a88057be3dfe9eb7d95d489321))

### [1.9.1](https://github.com/vegito-app/example-application/compare/v1.9.0...v1.9.1) (2026-11-04)

### Bug Fixes

- **pipeline:** mettre à jour les versions des workflows et la version locale à 1.27.4 ([d427c9b](https://github.com/vegito-app/example-application/commit/d427c9b5ac01d458a2effa5de175d4082fb13512))

## [1.9.0](https://github.com/vegito-app/example-application/compare/v1.8.0...v1.9.0) (2026-11-04)

### Features

- **pipeline:** ajouter le support du dépôt Docker public dans le pipeline ([36fc7a8](https://github.com/vegito-app/example-application/commit/36fc7a852cd3f60b92fba63425a2524a0f2e98a6))

### Bug Fixes

- **local.mk:** mettre à jour la version des images Docker publiques à v0.0.12 ([1cfc666](https://github.com/vegito-app/example-application/commit/1cfc666dc3e8fd5ed27b24c2b0be777482fb028f))
- **local.mk:** supprimer l'inclusion de docker-io.mk ([200303c](https://github.com/vegito-app/example-application/commit/200303c2aa9006fc810a69bb53048f02e1704cc3))
- **Makefile:** corriger le nom de l'image Docker locale pour correspondre au projet ([2be10e5](https://github.com/vegito-app/example-application/commit/2be10e5b295639a982b5771e04335a2eb1ee8e97))
- **pipeline:** mettre à jour les versions des workflows et de l'environnement à v1.27.1 ([7c05d69](https://github.com/vegito-app/example-application/commit/7c05d69501d82dc04798b4d97536d3bba1379329))
- **pipeline:** mettre à jour les versions des workflows et de l'environnement local à v1.27.2 ([2569c4d](https://github.com/vegito-app/example-application/commit/2569c4d8d78e1a2d7717963ca59d69d024495b45))
- **workflow:** corriger le chemin de l'image à scanner dans le pipeline de publication ([a5023bc](https://github.com/vegito-app/example-application/commit/a5023bc52c097d3210e304a1109b1dece519b2f4))
- **workflow:** mettre à jour le chemin de l'image à scanner dans le pipeline de publication ([776dd0b](https://github.com/vegito-app/example-application/commit/776dd0b784f52d09db4c3388fef94d28e65e23e6))

## [1.8.0](https://github.com/vegito-app/example-application/compare/v1.7.2...v1.8.0) (2026-10-29)

### Features

- **makefiles:** add docker-login and docker-buildx-setup targets ([b440574](https://github.com/vegito-app/example-application/commit/b440574df30ba354c1b9d1ee66cd1997208108ed))
- **trivy:** ajouter la version de l'image Trivy à la configuration ([edecf42](https://github.com/vegito-app/example-application/commit/edecf42946aa1b49e9701ab9ccdd588080baeb85))

### Bug Fixes

- **application-main-release:** corriger le dépôt Docker du projet en le remplaçant par example-application ([47f6ff1](https://github.com/vegito-app/example-application/commit/47f6ff1a3c9ef38cdb5336610aa1dfc558b6ecda))
- **application-pipeline:** ajouter le mode de registre Docker aux paramètres de construction ([ebb5729](https://github.com/vegito-app/example-application/commit/ebb5729be4e9ceb29e6a6fa471f8206b01fbaf03))
- **application-pipeline:** corriger la stratégie des tests fonctionnels en utilisant les entrées directement ([efc7366](https://github.com/vegito-app/example-application/commit/efc73664a3488181fd65d013f46d5175aba42d49))
- **build:** correct image naming and set default env values ([8a19514](https://github.com/vegito-app/example-application/commit/8a195145affb6dcabfa7f5bc0e23de55d3f91844))
- **build:** mettre à jour les variables d'image Docker pour la cohérence et la clarté ([7e3fa21](https://github.com/vegito-app/example-application/commit/7e3fa21576301af599df6b34d357d37f1358b433))
- **devcontainer:** corriger les variables d'environnement pour l'installation des conteneurs Android Studio et Clarinet ([a97dbe8](https://github.com/vegito-app/example-application/commit/a97dbe8baae809056136c08e85cb76cbe898cac0))
- **docker-bake, local.mk, local/docker-bake.hcl:** mettre à jour la version des images Docker à v0.0.3 et ajuster les contextes d'image ([a540fd8](https://github.com/vegito-app/example-application/commit/a540fd8ec1836210de6b6515f335e37184f29339))
- **docker-bake.hcl:** améliorer la gestion des images Docker et des contextes pour les applications mobile et tests ([e8073c9](https://github.com/vegito-app/example-application/commit/e8073c95a5d3428a909717ebab1ba519b035e4ce))
- **docker-bake:** mettre à jour la version par défaut des images Docker à "latest" ([122e13a](https://github.com/vegito-app/example-application/commit/122e13a764272dab045712cd7ef3dba151b93af4))
- **docker-bake:** supprimer la référence au cache d'image Flutter dans la cible locale Android Studio ([193a2a3](https://github.com/vegito-app/example-application/commit/193a2a37b2c9cd5dd8507fb3bdadf604d33cacec))
- **docker:** corriger les variables d'image et améliorer la gestion des conteneurs dans docker-compose ([f84e347](https://github.com/vegito-app/example-application/commit/f84e347d5bd43ef85b485d9b7409567148abb3d8))
- **docker:** refactor Dockerfile and docker-bake.hcl for improved cache management and variable consistency ([a07011d](https://github.com/vegito-app/example-application/commit/a07011d788d856f81e2908899f743b897e14fd15))
- **docker:** update image base references to use VEGITO_DOCKER_PUBLIC_REPOSITORY ([45a1382](https://github.com/vegito-app/example-application/commit/45a1382a3c405cecd8c964924a19715b17d84d97))
- **docker:** update user configuration and context references in Dockerfiles ([6f372da](https://github.com/vegito-app/example-application/commit/6f372da87d251d52870e963a96c3874af63982e2))
- **dotenv:** améliorer la configuration des services Docker pour la gestion GPU ([c56430d](https://github.com/vegito-app/example-application/commit/c56430d2aba6c92a87920c0ecd8787522856f305))
- **dotenv:** corriger la création du fichier docker-compose-gpu-override en supprimant la ligne de service inutile ([375160e](https://github.com/vegito-app/example-application/commit/375160e42595daacb031740347a51034277b14c9))
- **dotenv:** remplacer VEGITO_LOCAL_PUBLIC_IMAGES_BASE_NAME par LOCAL_DOCKER_PUBLIC_IMAGES_BASE_NAME dans les images Docker ([16422c7](https://github.com/vegito-app/example-application/commit/16422c76f9016a12c3910a3c69327ab85d2e6bf4))
- **example-application.mk:** remplacer la commande --push par --load pour la configuration des images Docker ([27581c4](https://github.com/vegito-app/example-application/commit/27581c4180efc1fad4b7af874d287402aa2a7acc))
- **go.mod, go.mk:** mettre à jour la version de Go et les dépendances ([add8eda](https://github.com/vegito-app/example-application/commit/add8eda04cb3fd44415507ddb0cd7551b4ab2ed6))
- **go:** mettre à jour les versions de Go et des dépendances dans go.mod et go.mk ([4113c3c](https://github.com/vegito-app/example-application/commit/4113c3c740129f162281742ecaef49c2ffb36dee))
- **local.mk, robotframework.mk:** mettre à jour la version locale à v1.25.0 et corriger la référence de l'image robotframework ([565ec29](https://github.com/vegito-app/example-application/commit/565ec29424bb21c27cc4ea715474fe75314395e6))
- **local.mk:** ajouter la version de l'image Trivy pour l'environnement de développement local ([0f46b42](https://github.com/vegito-app/example-application/commit/0f46b42d270e360d9e81019964a09c249b6b2a2c))
- **local.mk:** corriger la version de l'image robotframework pour la cohérence ([6dc1ed3](https://github.com/vegito-app/example-application/commit/6dc1ed3fa5422325ce9e9c041eae64fb7b7ead29))
- **local.mk:** mettre à jour la version locale à v1.24.0 ([f075dde](https://github.com/vegito-app/example-application/commit/f075dde5676095df55c0234256ab53d9c6bc633a))
- **local.mk:** supprimer la version de l'image robotframework pour la cohérence ([dfc4ce7](https://github.com/vegito-app/example-application/commit/dfc4ce7234773d1f70c352908d7192ddcc0ea3f1))
- **Makefile:** corriger l'assignation de GIT_HEAD_VERSION pour une meilleure cohérence ([dce3259](https://github.com/vegito-app/example-application/commit/dce3259df3a88786e279285dca08c986d5b1d33e))
- **makefiles:** adjust include directives for local.mk and docker.mk ([f1e2481](https://github.com/vegito-app/example-application/commit/f1e2481050da6a4b3fb22be40425d7b6a904459b))
- **makefiles:** exporter les variables d'environnement pour une meilleure intégration et mise à jour des dépendances ([d5aba51](https://github.com/vegito-app/example-application/commit/d5aba515bdf7fdc5570aed2813bd4e523ea4e7bb))
- **makefiles:** update image base name to use VEGITO_LOCAL_PUBLIC_IMAGES_BASE_NAME ([ca90ff9](https://github.com/vegito-app/example-application/commit/ca90ff986c25e710946b9d79e6b707c074197ceb))
- **pipeline:** mettre à jour les workflows vers la version 1.27.0 pour la cohérence ([00a28e0](https://github.com/vegito-app/example-application/commit/00a28e0844ccf5f04c89fb56fb747c190cd90da8))
- **pubspec:** mettre à jour les versions des dépendances et les checksums dans pubspec.lock ([443944b](https://github.com/vegito-app/example-application/commit/443944ba7870f3d2ad1528e5224a263e15f0b745))
- **robotframework.mk:** corriger la version de l'image robotframework pour utiliser LOCAL_VERSION ([9b6ae3c](https://github.com/vegito-app/example-application/commit/9b6ae3cf1c603291a6d272cccc7b4cc4557858b6))
- **workflows, local.mk:** mettre à jour les versions des workflows et de l'environnement local à v1.26.0 et v0.0.3 respectivement ([8ab9c3b](https://github.com/vegito-app/example-application/commit/8ab9c3bca975f7fbebfb646326a2c67426a142c0))
- **workflows:** mettre à jour les références des workflows à la version v1.24.0 ([04ee2f4](https://github.com/vegito-app/example-application/commit/04ee2f492e66db21effd2c81fabbed59b7bc6d3d))
- **workflows:** mettre à jour les versions des workflows à v1.24.0 ([f544652](https://github.com/vegito-app/example-application/commit/f5446525dbfbc5a40d62276d66c521d6d1ccbaba))
- **workflows:** remove build-staging-prod job and add Docker Hub credentials ([fe0dbf7](https://github.com/vegito-app/example-application/commit/fe0dbf7c31d028827b4b03d878434b24c4e04fa3))

### [1.7.2](https://github.com/vegito-app/example-application/compare/v1.7.1...v1.7.2) (2026-04-07)

### Bug Fixes

- **docker:** ensure permissions and directory creation for Go cache ([f49ec7b](https://github.com/vegito-app/example-application/commit/f49ec7bb86cd690012c5816a47a0ca80d5112260))
- **security:** patch CVE-2026-34986 in go-jose (DoS via JWE panic) ([08927e5](https://github.com/vegito-app/example-application/commit/08927e5296617b37f1d3c61120a3d429810cb446))

### [1.7.1](https://github.com/vegito-app/example-application/compare/v1.7.0...v1.7.1) (2026-04-03)

## [1.7.0](https://github.com/vegito-app/example-application/compare/v1.6.1...v1.7.0) (2026-04-03)

### Features

- **build-system:** support server-side rendering with updated build path ([a39aa3f](https://github.com/vegito-app/example-application/commit/a39aa3f6411c886857bf44cd62152704e059d830))

### Bug Fixes

- **tests-build:** update Robot Framework context variable names ([a8fe8fc](https://github.com/vegito-app/example-application/commit/a8fe8fc5bd1c87623bb3eaf105f74434da41d9bf))

### [1.6.1](https://github.com/vegito-app/example-application/compare/v1.6.0...v1.6.1) (2026-03-31)

## [1.6.0](https://github.com/vegito-app/example-application/compare/v1.5.0...v1.6.0) (2026-03-31)

### Features

- **docker-bake:** add CI target group and rename groups for clarity ([f9f6a92](https://github.com/vegito-app/example-application/commit/f9f6a92433383ed9a8ab9c16aae4204ac4dfb65f))

## [1.5.0](https://github.com/vegito-app/example-application/compare/v1.4.2...v1.5.0) (2026-03-28)

### Features

- **build:** introduce Docker configuration for example-application ([1f9e12f](https://github.com/vegito-app/example-application/commit/1f9e12f99c60309fc961529cef9254592989ab3c))
- **devcontainer:** enhance dev setup with new Docker and environment configs ([f421401](https://github.com/vegito-app/example-application/commit/f4214019812ab5f450bada34d0eea519e7b5037e))
- **dotenv:** add KVM group ID environment variable ([d85fbd7](https://github.com/vegito-app/example-application/commit/d85fbd7bf39fd5c22717d84a0d728495b195dc84))

### Bug Fixes

- **ci:** correct use_registry_cache condition in release workflow ([88f6779](https://github.com/vegito-app/example-application/commit/88f6779a7aca760a719578700e6e77eed58c7942))
- **docker:** remove redundant DBus volume from docker-compose ([a56d491](https://github.com/vegito-app/example-application/commit/a56d491488a774b4fefb0ff34de198bed2766b02))
- **workflow:** correct secrets reference for release reader ([7f06f70](https://github.com/vegito-app/example-application/commit/7f06f70ff3fd41f1a49bec2a647c99958aaed4e7))
- **workflow:** update paths for functional_tests_dir and android_release_keystore_path ([ce253ed](https://github.com/vegito-app/example-application/commit/ce253ed98f046c451e61d98353bbf318dfe6e199))

## [1.4.0](https://github.com/vegito-app/example-application/compare/v1.3.0...v1.4.0) (2025-11-03)

### Features

- **ci:** add target list printout for docker images ([b14baf4](https://github.com/vegito-app/example-application/commit/b14baf43a1016ef26db8d493ec56ec6c132abd7d))

## [1.2.0](https://github.com/vegito-app/example-application/compare/v1.1.2...v1.2.0) (2025-10-31)

### Features

- **ci/docker:** enhance documentation and add Makefile targets for Docker tag listing ([bf1e030](https://github.com/vegito-app/example-application/commit/bf1e03052a8fa91f18c0187b9fb0c80660fc1d68))

### [1.1.1](https://github.com/vegito-app/example-application/compare/v1.1.0...v1.1.1) (2025-10-31)

## 1.1.0 (2025-10-30)

### Features

- **devcontainer:** add comprehensive devcontainer setup ([de22259](https://github.com/vegito-app/example-application/commit/de22259dff954cbd2f80e839c1ce5f5104b8d948))
- **makefiles:** enhance container management and introduce timeouts ([0a1665c](https://github.com/vegito-app/example-application/commit/0a1665c29f55ced3e99bac89734ccb19bd36fe60))
- **tests:** establish end-to-end testing infrastructure ([313be8c](https://github.com/vegito-app/example-application/commit/313be8c4a42cd869aa883a712e3576b5f62843ad))
- **workflows:** add GitHub Actions for dev, feature, and release processes ([fe5f3d8](https://github.com/vegito-app/example-application/commit/fe5f3d86d58e84241c0f607904ef78e999e0d033))
