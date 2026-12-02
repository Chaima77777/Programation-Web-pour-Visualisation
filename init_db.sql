-- Suppression des tables si existantes (et cascade pour les dépendances)
DROP TABLE IF EXISTS ACTIVITE_PEDAGOGIQUE CASCADE; -- Complet
DROP TABLE IF EXISTS APPRENTISSAGE_CRITIQUE CASCADE; -- Complet
DROP TABLE IF EXISTS COMPETENCE CASCADE; -- Complet
DROP TABLE IF EXISTS ANNEE CASCADE; -- Complet
DROP TABLE IF EXISTS PREUVES CASCADE;
DROP TABLE IF EXISTS SAE CASCADE;
DROP TABLE IF EXISTS PROJET CASCADE;
DROP TABLE IF EXISTS TECHNOLOGIE CASCADE;
DROP TABLE IF EXISTS PARCOURS CASCADE;
DROP TABLE IF EXISTS EXPERIENCE CASCADE;
DROP TABLE IF EXISTS STAGE CASCADE;
DROP TABLE IF EXISTS PROFIL CASCADE;
DROP TABLE IF EXISTS CONTACT CASCADE; -- Complet
-- ============================================================
-- TABLE DES COMPÉTENCES DU BUT SCIENCES DES DONNÉES
-- ============================================================
CREATE TABLE IF NOT EXISTS COMPETENCE (
    id_competence CHAR(2) PRIMARY KEY,
    intitule TEXT NOT NULL,
    description TEXT NOT NULL
);

INSERT INTO COMPETENCE (id_competence, intitule, description) VALUES
('C1', 'Traiter des données à des fins décisionnelles', $$
En intervenant à toutes les étapes du cycle de vie de la donnée (insertion, modification, extraction, suppression)
En utilisant le modèle de données adapté aux besoins
En s’inscrivant dans une démarche de documentation des réalisations adaptée au public visé
En traduisant correctement les demandes métier en programmes, avec le respect du cahier des charges s'il existe
En écrivant un programme correctement structuré et documenté, respectant les bonnes pratiques
En identifiant les librairies et langages dédiés
$$),
('C2', 'Analyser statistiquement les données', $$
En tenant compte du contexte de l’étude (économique, socio-démographique, commerciale, clinique...)
En mettant en évidence les grandes tendances et les informations principales
En identifiant et en mettant en œuvre les techniques adaptées aux attentes du client ou de l’instance décisionnaire
En identifiant et en mettant en œuvre les techniques adaptées aux données complexes (données massives, données mal structurées, flux de données…)
En tenant compte du contexte inférentiel (variabilité de l’échantillon)
$$),
('C3', 'Valoriser une production dans un contexte professionnel', $$
En s’adaptant au niveau d’expertise, à la culture et au statut du destinataire
En s’exprimant correctement, aussi bien en français qu’en anglais, à l'oral comme à l'écrit
En veillant aux aspects éthiques, déontologiques et réglementaires d’utilisation et de diffusion des données
En interprétant et contextualisant les résultats (citations, vérification des sources, esprit critique)
En utilisant la forme de restitution adaptée
En tenant compte des réalités économiques et managériales des entreprises
$$),
('C4', 'Développer un outil décisionnel', $$
En mettant en œuvre une structuration des données adaptée à leurs caractéristiques (type, volume...)
En assurant la qualité des données et minimisant les biais liés à l’incertitude et l’imprécision dans les sources
En étant sensible aux aspects éthiques, déontologiques et juridiques d’utilisation et de diffusion des données
En réalisant des solutions de visualisation spécifiques aux données métier
En intervenant à différents niveaux de la chaîne décisionnelle
En utilisant des méthodes de développement logiciel
$$)
ON CONFLICT DO NOTHING;


-- ============================================================
-- TABLE DES ANNÉES
-- ============================================================
CREATE TABLE IF NOT EXISTS ANNEE (
    id_annee CHAR(4) PRIMARY KEY,  -- ex: BUT1, BUT2, BUT3
    intitule TEXT NOT NULL,
);

INSERT INTO ANNEE (id_annee, intitule) VALUES
('BUT1', 'Traiter des données structurées / Mettre en œuvre une analyse descriptive / Contextualiser et présenter les données'),
('BUT2', 'Automatiser le traitement de données multidimensionnelles / Mettre en œuvre une analyse exploratoire / Restituer et argumenter ses résultats / Développer un composant d’une solution décisionnelle'),
('BUT3', 'Intégrer le traitement de données complexes / Mettre en œuvre l''analyse exploratoire de données complexes / Intégrer et valoriser sa production dans l''écosystème de l''entreprise / Participer au déploiement d''une solution décisionnelle')
ON CONFLICT DO NOTHING;



-- ============================================================
-- TABLE DES ACTIVITÉS PÉDAGOGIQUES
-- ============================================================
CREATE TABLE IF NOT EXISTS ACTIVITE_PEDAGOGIQUE (
    num INT PRIMARY KEY,
    semestre INT NOT NULL,
    heure INT NOT NULL,
    skill TEXT NOT NULL,
    id_competence CHAR(2) NOT NULL,
    FOREIGN KEY (id_competence) REFERENCES COMPETENCE(id_competence)
);

INSERT INTO ACTIVITE_PEDAGOGIQUE (semestre, heure, skill, id_competence) VALUES
-- SEMESTRE 1
(1, 15, 'Etude données envt ent & éco (intro marketing)', 'C3'),
(1, 22, 'Base de données relationnelles 1', 'C1'),
(1, 40, 'Statistique descriptive 1', 'C2'),
(1, 19, 'Bases de la programmation 2', 'C4'),
(1, 4, 's1 Analyse des données d''une enquete', 'C2'),
(1, 15, 'Bases de l''algèbre', 'C2'),
(1, 22, 'Probabilités 1', 'C2'),
(1, 15, 'Bases de la programmation 1', 'C4'),
(1, 38, 'Découverte données entrepreunarial et économique', 'C3'),
(1, 6, 'Statistique descriptive 1 (TP)', 'C2'),
(1, 7, 'PPP - tutorat 1P', 'C3'),
(1, 4, 'Projet Personnel et Professionnel 1', 'C3'),
(1, 1, 'Bases de l''algèbre', 'C2'),
(1, 3, 'Probabilités 1 (machine)', 'C2'),
(1, 5, 'Bases de la programmation 1', 'C4'),
(1, 4, 'Statistique descriptive 1', 'C2'),
(1, 10, 'Bases de la programmation 1 (TP)', 'C4'),
(1, 8, 'Base de données relationnelles 1 (TP)', 'C1'),
(1, 4, 'Probabilités 1', 'C2'),
(1, 6, 's1 Communication de l''information : l''enquête', 'C3'),
(1, 2, 'Découverte données entrepreunarial et économique', 'C3'),
(1, 7, 'Projet Personnel et Professionnel 1 (autonomie)', 'C3'),
(1, 8, 's1 Communication de l''information et recherche documentaire', 'C3'),
(1, 6, 'Bases de la programmation 2 (TP)', 'C4'),
(1, 2, 'Projet Personnel et Professionnel 1 : fiches métiers', 'C3'),
(1, 2, 'Bases de la programmation 2', 'C4'),
(1, 6, 'Découverte données entrepreunarial et économique (autonomie)', 'C3'),
(1, 2, 'Bases de la programmation 1 (CJ)', 'C4'),
(1, 12, 'Tableur et reporting', 'C3'),
(1, 4, 'Analyse des données d''une enquete (projet)', 'C2'),
(1, 26, 'Mathématiques - Analyse (CJ)', 'C2'),
(1, 28, 'Statistique inférentielle', 'C2'),
(1, 7, 'Régression sur données réelles', 'C2'),
(1, 5, 'Ecriture et lecture de fichiers de données', 'C1'),
(1, 8, 'Reporting et datavisualisation CF', 'C3'),
(1, 2, 'dataviz rentrée', 'C3'),
(1, 8, 'Estimation par échantillonnage', 'C2'),
(1, 8, 'Communication et sémiologie - Suite office', 'C3'),
(1, 2, 'dataviz rentrée restit', 'C3'),
(1, 9, 'Analyse des données d''une enquete', 'C2'),
(1, 6, 'Ecriture et lecture de fichiers de données (non encadré)', 'C1'),
(1, 3, 'Reporting données stockées dans SGBD relationnel (projet)', 'C3'),
(1, 7, 'Mathématiques - Analyse (CF)', 'C2'),
(1, 12, 'Mathématiques - Analyse (DC)', 'C2'),
(1, 4, 'Mathématiques - Analyse (TP)', 'C2'),
(1, 16, 'Communication et sémiologie', 'C3'),
(1, 10, 'Tableur et reporting (TP)', 'C3'),
(1, 3, 'Analyse de données reporting et datavisualisation (restitution)', 'C3'),
(1, 9, 'Conception et implémentation d''une base de données (non encadré)', 'C1'),
(1, 9, 'Datavisualisation', 'C3'),
(1, 2, 'Préparation et synthèse tableau de données pour analyse (lancemen t)', 'C1'),
(1, 20, 'Apprendre en situation la prod°de données en entreprise', 'C3'),
(1, 6, 'Energie - environnement (POL)', 'C3'),
(1, 19, 'Communication de l''information et recherche documentaire (A.Morea ux)', 'C3'),
(1, 6, 'Programmation statistique (VBA)', 'C4'),
(1, 3, 'Apprendre en situation la prod°de données en entreprise (autonomi e)', 'C3'),
(1, 1, 'Méthodologie du travail universitaire', 'C3'),
(1, 3, 'Conférence métier (INSEE stat)', 'C3'),
(1, 2, 'PPP2 : Le métier d''Enseigant-Chercheur', 'C3'),
(1, 1, 'Présentation alternance (par mme Joly)', 'C3'),
(1, 3, 'Présentation en anglais territoire economique culturel', 'C3'),
(1, 3, 'Reporting et datavisualisation CJ', 'C3'),
(1, 2, 'rentrée PEC SD', 'C3'),
(1, 3, 'Présentation en anglais territoire économique culturel', 'C3'),

-- SEMESTRE 2
(2, 4, 'Projet Personnel et Professionnel 2 (autonomie)', 'C3'),
(2, 8, 'Statistique descriptive 2', 'C2'),
(2, 21, 'Probabilités 2', 'C2'),
(2, 2, 'Statistique descriptive 2', 'C2'),
(2, 22, 'Approfondissement de l''anglais de spécialité', 'C3'),
(2, 2, 'Ecriture et lecture de fichiers de données (soutenances)', 'C1'),
(2, 2, 'Projet Personnel et Professionnel 2', 'C3'),
(2, 16, 'Base de données relationnelles 2', 'C1'),
(2, 6, 'Portfolio (soutenance)', 'C3'),
(2, 6, 'Soutenances PPP S2', 'C3'),
(2, 6, 'Probabilités 2 - simulation', 'C2'),
(2, 6, 'Base de données relationnelles 2 (TP)', 'C1'),
(2, 8, 'Participation aux soutenances', 'C3'),
(2, 2, 'Base de données relationnelles 2', 'C1'),
(2, 1, 'PPP - tutorat 2P', 'C3'),
(2, 3, 'Analyse de données reporting et datavisualisation (soutenance mét ier)', 'C3'),
(2, 4, 'Analyse de données reporting et datavisualisation (soutenance tec hnique)', 'C3'),
(2, 2, 'Probabilités 2', 'C2'),
(2, 93, 'Analyse de données reporting et datavisualisation (Non encadré)', 'C3'),
(2, 7, 'Portfolio (autonomie)', 'C3'),
(2, 32, 'Etude données environnement entrepreunarial & écononique', 'C3'),
(2, 12, 'Analyse de données reporting et datavisualisation (CdP)', 'C3'),
(2, 3, 'Energie - environnement', 'C3'),
(2, 10, 'Conception et implémentation d''une base de données', 'C1'),
(2, 8, 'enquête - administration terrain', 'C3'),
(2, 9, 'Reporting données stockées dans SGBD relationnel (projet)', 'C3'),
(2, 8, 'Analyse de données reporting et datavisualisation (tutorat CJ)', 'C3'),
(2, 14, 'Mise en oeuvre d''une enquête - projet non encadré', 'C2'),
(2, 6, 'Préparation et synthèse tableau de données pour analyse', 'C1'),
(2, 5, 'Programmation statistique (R TD)', 'C4'),
(2, 25, 'Anglais de spécialité', 'C3'),
(2, 10, 'Portfolio (non encadré)', 'C3'),
(2, 6, 'Programmation statistique (QGIS)', 'C4'),
(2, 8, 'Reporting et datavisualisation CJ TP', 'C3'),
(2, 12, 'Analyse des données d''une enquete (non encadré)', 'C2'),
(2, 4, 'PPP1 Presentation', 'C3'),
(2, 10, 'Mise en oeuvre d''une enquête', 'C2'),
(2, 7, 'Mise en oeuvre d''une enquête - projet', 'C2'),
(2, 2, 'Cours Moodle : Être étudiant\, ça s''apprend', 'C3'),
(2, 1, 'Estimation par échantillonnage (projet)', 'C2'),
(2, 10, 'Journées portes ouvertes Dole', 'C3'),
(2, 12, 'Analyse de données reporting et datavisualisation (tutorat)', 'C3'),
(2, 3, 'Présentation en anglais territoire economique culturel', 'C3'),
(2, 12, 'Construction et présentation d''indicateurs de performance', 'C3'),
(2, 2, 'Ecriture et lecture de fichiers de données (projet)', 'C1'),
(2, 4, 'Conférence métier (BD issus de capteurs)', 'C3'),
(2, 5, 'Alternance dating', 'C3'),
(2, 8, 'Communication et sémiologie - image de marque', 'C3'),
(2, 4, 'Communication et sémiologie TP', 'C3'),
(2, 5, 'Portfolio', 'C3'),
(2, 5, 'Reporting données stockées dans SGBD relationnel', 'C3'),
(2, 4, 'Programmation statistique (VBA)', 'C4'),
(2, 4, 'Analyse de données reporting et datavisualisation (rapport)', 'C3'),
(2, 1, 'Préparation et synthèse tableau de données pour analyse (projet)', 'C1'),
(2, 1, 'Mathématiques - Analyse (CJ)', 'C2'),
(2, 3, 'Fresque du climat', 'C3'),
(2, 1, 'Reporting et datavisualisation CF', 'C3'),
(2, 3, 'Conception et implémentation d''une base de données (projet)', 'C1'),
(2, 4, 'Programmation statistique (R TP)', 'C4'),
(2, 1, 'Conseil de département', 'C3'),
(2, 1, 'Prog - bonnes pratiques', 'C4'),
(2, 3, 'Préparation et synthèse tableau de données pour analyse', 'C1'),
(2, 2, 'Energie - environnement (POL)', 'C3'),
(2, 2, 'Apprendre en situation la prod°de données en entreprise (projet)', 'C3'),
(2, 2, 'Estimation par échantillonnage (non encadré)', 'C2'),
(2, 3, 'Communication de l''information et recherche documentaire', 'C3'),
(2, 2, 'retard ouverture gymnase', 'C3'),
(2, 2, 'Préparation et synthèse tableau de données pour analyse', 'C1'),
(2, 5, 'Dolesup', 'C3'),
(2, 2, 'dataviz rentrée (avec S3)', 'C3'),
(2, 2, 'Statistique inférentielle', 'C2'),
(2, 2, 'Mathématiques - Analyse (CF)', 'C2'),
(2, 2, 'Tableur et reporting', 'C3'),

-- SEMESTRE 3
(3, 24, 'SAÉ 3.03 - Description et prévision de données temporelles', 'C2'),
(3, 28, 's3 Communication organisationnelle et professionnelle', 'C3'),
(3, 12, 'SAÉ 3.01 - Collecte automatisée de données web (Autonomie)', 'C4'),
(3, 6, 'SAÉ 3.02 - Intégration de données dans un Datawarehouse (projet)', 'C1'),
(3, 3, 'SAÉ 3.01 - Collecte automatisée de données web (projet CJ)', 'C4'),
(3, 12, 'SAÉ 3.01 - Collecte automatisée de données web (CJ)', 'C4'),
(3, 3, 'SAÉ 3.01 - Collecte automatisée de données web (projet DT)', 'C4'),
(3, 12, 'SAÉ 3.01 - Collecte automatisée de données web (DT)', 'C4'),
(3, 20, 'SAÉ 3.02 - Intégration de données dans un Datawarehouse', 'C1'),
(3, 6, 'Introduction aux techniques de sondage', 'C2'),
(3, 18, 'SAÉ 3.02 - Intégration de données dans un Datawarehouse (autonomi e)', 'C1'),
(3, 2, 'dataviz rentrée (avec S3)', 'C3'),
(3, 12, 'Introduction à la cybersécurité des données', 'C1'),
(3, 12, 'Introduction aux données textuelles', 'C2'),
(3, 17, 'SAÉ 3.04 - Conformité réglementaire pour traiter des données', 'C1'),
(3, 1, 'Introduction aux techniques de sondage - test', 'C2'),
(3, 2, 'Technologie web', 'C4'),
(3, 10, 'Anglais scientifique et argumentation', 'C3'),
(3, 28, 'Sport', 'C3'),
(3, 10, 'Technologie web', 'C4'),
(3, 20, 'Algèbre linéaire', 'C2'),
(3, 12, 'Exploration et valorisation de la donnée cadre juridique/éco', 'C3'),
(3, 13, 'Automatisation et test', 'C4'),
(3, 12, 'Classification automatique', 'C2'),
(3, 2, 'Données de l''environnement (autonomie)', 'C3'),
(3, 6, 'Programmation objet (projet autonomie)', 'C4'),
(3, 22, 'Test d''hypothèses pour analyse bi-variée', 'C2'),
(3, 4, 'Projet personnel et professionnel : PE', 'C3'),
(3, 3, 'Projet personnel et professionnel : connaissance de soi', 'C3'),
(3, 2, 'dataviz rentrée restit', 'C3'),
(3, 8, 'Projet personnel et professionnel : Posture professionnelle', 'C3'),
(3, 8, 'Explor. et valor. cadre juridique/éco - partie RSE', 'C3'),
(3, 10, 'Journées portes ouvertes Dole', 'C3'),
(3, 1, 'rentrée PEC SD', 'C3'),
(3, 6, 'Projet personnel et professionnel', 'C3'),
(3, 2, 'Méthodes factorielles', 'C2'),
(3, 6, 'Automatisation et test (projet)', 'C4'),
(3, 13, 'Système d''information géographique', 'C3'),

-- SEMESTRE 4
(4, 10, 'SAÉ 4.02 - Reporting d''une analyse multivariée (autonomie)', 'C3'),
(4, 7, 'SAÉ 4.01 - Développement composant solution décisionnelle (projet )', 'C4'),
(4, 4, 'Programmation statistique avancée (projet autonomie)', 'C4'),
(4, 18, 'Utilisation d''outils de reporting 2', 'C3'),
(4, 16, 'Utilisation avancée d''outils de reporting', 'C3'),
(4, 11, 'SAÉ 4.02 - Reporting d''une analyse multivariée (ACM)', 'C3'),
(4, 9, 'SAÉ 4.02 - Reporting d''une analyse multivariée (RShiny)', 'C3'),
(4, 2, 'Programmation statistique avancée (projet)', 'C4'),
(4, 2, 'SAÉ 4.02 - Reporting d''une analyse multivariée (ACM)', 'C3'),
(4, 18, 'Programmation statistique avancée', 'C4'),
(4, 3, 'Projet personnel et professionnel : soutenance', 'C3'),
(4, 3, 'SAÉ 4.02 - Reporting d''une analyse multivariée (projet CJ)', 'C3'),
(4, 3, 'soutenances PPP s4', 'C3'),
(4, 27, 'SAÉ 4.01 - Développement composant solution décisionnelle (autono mie)', 'C4'),
(4, 8, 'soutenances alternance', 'C3'),
(4, 6, 'SAÉ 4.01 - Développement composant solution décisionnelle', 'C4'),
(4, 4, 'Portfolio s4', 'C3'),
(4, 4, 'soutenances Portfolio s4', 'C3'),
(4, 2, 'SAÉ 4.01 - Développement composant solution décisionnelle (souten ance)', 'C4'),
(4, 20, 'Programmation objet', 'C4'),
(4, 4, 'Portfolio', 'C3'),
(4, 31, 'Données de l''environnement entreprena et éco pour aide décis', 'C1'),
(4, 24, 'Anglais professionnel', 'C3'),
(4, 20, 'Systèmes d''information décisionnels', 'C4'),
(4, 3, 'Portfolio (autonomie)', 'C3'),
(4, 16, 'Méthodes factorielles', 'C2'),
(4, 16, 'Préparation / Intégration de données', 'C1'),
(4, 8, 'Communication scientifique et argumentation', 'C3'),
(4, 4, 'Projet personnel et professionnel : IA génératives', 'C2'),
(4, 6, 'Classification automatique (compléments)', 'C2'),
(4, 10, 'Droit', 'C3'),
(4, 12, 'Programmation web', 'C4'),
(4, 2, 'Programmation objet (projet)', 'C4'),
(4, 2, 'Présentation règles de l''alternance', 'C3'),
(4, 2, 'Test d''hypothèses pour analyse bi-variée', 'C2'),
(4, 4, 'Mon alternance en anglais', 'C3'),
(4, 1, 'Conseil de département', 'C3'),
(4, 2, 'Test d''hypothèses pour analyse bi-variée', 'C2'),

-- SEMESTRE 5
(5, 12, 'SAÉ 5.01 - Analyse et conception d''un outil décisionnel', 'C4'),
(5, 7, 'SAÉ 5.01 - Analyse et conception d''un outil décisionnel (projet)', 'C4'),
(5, 14, 'SAÉ 5.01 - Analyse et conception d''un outil décisionnel JA', 'C4'),
(5, 12, 'SAÉ 5.02 - Migration NoSQL', 'C1'),
(5, 21, 'SAÉ 5.01 - Analyse et conception d''un outil décisionnel (projet a utonomie)', 'C4'),
(5, 12, 'SAÉ 5.03 - Datamining', 'C2'),
(5, 15, 's5 Communication des données', 'C3'),
(5, 18, 'Traitement des données textuelles', 'C2'),
(5, 20, 'Méthodes statistiques pour le big data', 'C2'),
(5, 10, 'Anglais pour la communication d''entreprise', 'C3'),
(5, 20, 'Big Data : enjeux\, stockage et extraction', 'C1'),
(5, 24, 'Développement logiciel', 'C4'),
(5, 15, 'base de données NoSQL DT', 'C1'),
(5, 6, 'Classification de données textuelles', 'C2'),
(5, 2, 'base de données NoSQL CJ', 'C1'),
(5, 12, 'Apprentissage automatique pour l''IA', 'C2'),
(5, 8, 'Projet personnel et professionnel', 'C3'),
(5, 3, 'Data Mining', 'C2'),
(5, 3, 'Portfolio (autonomie)', 'C3'),
(5, 10, 'Communication pour le management', 'C3'),
(5, 1, 'Conseil de département', 'C3'),
(5, 6, 'Data Mining (MS)', 'C2'),

-- SEMESTRE 6
(6, 28, 'SAÉ 6.01 - Développement et test d''un outil décisionnel', 'C4'),
(6, 8, 'SAÉ 6.01 - Développement et test d''un outil décisionnel (projet)', 'C4'),
(6, 12, 'Applications en économie et gestion 2', 'C3'),
(6, 22, 'SAÉ 6.01 - Développement et test d''un outil décisionnel (projet a utonomie))', 'C4'),
(6, 30, 'Approfondissement en Big Data', 'C1'),
(6, 8, 'soutenances alternance', 'C3'),
(6, 8, 'soutenances stage BUT2 / ALT BUT3', 'C3'),
(6, 1, 'soutenances Portfolio s6 FI', 'C3'),
(6, 12, 'Anglais de spécialité (MC)', 'C3'),
(6, 16, 'Data Mining', 'C2'),
(6, 2, 'rentrée PEC SD', 'C3'),
(6, 30, 'Programmation web pour la visualisation', 'C4'),
(6, 10, 'Classification automatique (Réseaux de neurones)', 'C2'),
(6, 13, 'base de données NoSQL CJ', 'C1'),
(6, 6, 'Classification de données textuelles', 'C2'),
(6, 18, 'Applications en économie et gestion (A. Delachaux)', 'C3'),
(6, 4, 'Portfolio', 'C3'),
(6, 5, 'Dolesup', 'C3'),
(6, 7, 'Classification automatique (renforcements)', 'C2');

-- ============================================================
-- TABLE DES APPRENTISSAGES CRITIQUES
-- ============================================================
CREATE TABLE IF NOT EXISTS APPRENTISSAGE_CRITIQUE (
    id_ac VARCHAR(12) PRIMARY KEY,      -- ex: AC11.01, AC24.02VCOD
    intitule TEXT NOT NULL,             -- description complète
    id_annee CHAR(4) NOT NULL,         -- référence au BUT
    niveau INT,                         -- optionnel, 1 à 3
    FOREIGN KEY (id_annee) REFERENCES ANNEE(id_annee)
);

    
-- BUT1 : Traiter des données structurées
INSERT INTO APPRENTISSAGE_CRITIQUE (id_ac, intitule, id_annee) VALUES
('AC11.01', 'Correctement interpréter et prendre en compte le besoin du commanditaire ou du client', 'BUT1'),
('AC11.02', 'Respecter les formalismes de notation', 'BUT1'),
('AC11.03', 'Connaître la syntaxe des langages et savoir l’utiliser', 'BUT1'),
('AC11.04', 'Mesurer l’importance de maîtriser la structure des données à exploiter', 'BUT1'),
('AC11.05', 'Comprendre les structures algorithmiques de base et leur contexte d’usage', 'BUT1'),
('AC11.06', 'Prendre conscience de l’intérêt de la programmation', 'BUT1'),
('AC12.01', 'Réaliser que les sources de données ont des caractéristiques propres à considérer (variation, précision, mise à jour...)', 'BUT1'),
('AC12.02', 'Comprendre qu’une analyse correcte ne peut émaner que de données propres et préparées', 'BUT1'),
('AC12.03', 'Comprendre l’intérêt des synthèses numériques et graphiques pour décrire une variable statistique', 'BUT1'),
('AC12.04', 'Comprendre l’intérêt des synthèses numériques et graphiques pour mettre en évidence des liaisons entre variables.', 'BUT1'),
('AC12.05', 'Comprendre l''intérêt de l’utilisation d’un modèle probabiliste', 'BUT1'),
('AC12.06', 'Appréhender la notion de fluctuation d''échantillonnage, notamment à l’aide de simulations probabilistes', 'BUT1'),
('AC13.01', 'Prendre connaissance des biais rencontrés dans la mise en place d’une enquête', 'BUT1'),
('AC13.02', 'Identifier l’importance de contextualiser ses données', 'BUT1'),
('AC13.03', 'Mesurer l’importance de mettre en évidence des résultats clés par l’utilisation d’indicateurs pertinents', 'BUT1'),
('AC13.04', 'Lors de la restitution des résultats, mesurer l’importance d’expliciter également la démarche suivie', 'BUT1'),
('AC13.05', 'Comprendre les intérêts de la data visualisation et de l’infographie', 'BUT1'),
('AC13.06', 'Mesurer l’importance d’une expression précise et nuancée dans la communication en français et dans une langue étrangère des résultats', 'BUT1')
ON CONFLICT DO NOTHING;

-- BUT2 : Automatiser le traitement de données multidimensionnelles
INSERT INTO APPRENTISSAGE_CRITIQUE (id_ac, intitule, id_annee) VALUES
('AC21.01', 'Comprendre l''organisation des données de l''entreprise', 'BUT2'),
('AC21.02', 'Réaliser le rôle central et spécifique de l''entrepôt de données dans la chaine décisionnelle', 'BUT2'),
('AC21.03', 'Identifier et résoudre les problèmes d’intégration de sources complémentaires et hétérogènes', 'BUT2'),
('AC21.04', 'Comprendre la nécessité de tester, corriger et documenter un programme', 'BUT2'),
('AC21.05', 'Apprécier l’intérêt de briques logicielles existantes et savoir les utiliser', 'BUT2')
ON CONFLICT DO NOTHING;

INSERT INTO APPRENTISSAGE_CRITIQUE (id_ac, intitule, id_annee) VALUES
('AC22.01', 'Prendre conscience de la différence entre modélisation statistique et analyse exploratoire', 'BUT2'),
('AC22.02', 'Saisir la spécificité de l’analyse des données temporelles', 'BUT2'),
('AC22.03', 'Comprendre l’intérêt des analyses multivariées pour synthétiser et résumer l’information portée par plusieurs variables', 'BUT2'),
('AC22.04', 'Appréhender l’idée de confronter une hypothèse avec la réalité pour prendre une décision', 'BUT2'),
('AC22.05', 'Apprécier les limites de validité et les conditions d’application d’une analyse', 'BUT2')
ON CONFLICT DO NOTHING;

INSERT INTO APPRENTISSAGE_CRITIQUE (id_ac, intitule, id_annee) VALUES
('AC23.01', 'Saisir l’intérêt de mobiliser de manière proactive des ressources métiers liées à l''environnement (y compris économique, international…)', 'BUT2'),
('AC23.02', 'Savoir défendre ses choix d’analyses', 'BUT2'),
('AC23.03', 'Saisir la nécessité de choisir des indicateurs pertinents pour communiquer sur les résultats', 'BUT2'),
('AC23.04', 'Prendre conscience de la rigueur requise dans ses productions et dans la communication à leur propos', 'BUT2'),
('AC23.05', 'Comprendre les enjeux des relations en milieu professionnel adaptées à l’interlocuteur et à sa culture', 'BUT2')
ON CONFLICT DO NOTHING;

INSERT INTO APPRENTISSAGE_CRITIQUE (id_ac, intitule, id_annee) VALUES
('AC24.01VCOD', 'Comprendre le rôle fondamental de l’analyse des besoins et de l’existant dans un projet décisionnel (architecture, visualisation...)', 'BUT2'),
('AC24.02VCOD', 'Percevoir les enjeux de l’automatisation et de l''interopérabilité d’un ensemble de tâches', 'BUT2'),
('AC24.03VCOD', 'Prendre conscience des différences entre outils (logiciels, langages) pour choisir le plus adapté', 'BUT2'),
('AC24.04VCOD', 'Comprendre le cycle de vie d’un projet informatique', 'BUT2')
ON CONFLICT DO NOTHING;

-- BUT3 : Intégrer le traitement de données complexes
INSERT INTO APPRENTISSAGE_CRITIQUE (id_ac, intitule, id_annee) VALUES
('AC31.01', 'Identifier les solutions technologiques permettant la collecte et la diffusion de données', 'BUT3'),
('AC31.02', 'Comprendre les spécificités des données complexes et de leur exploitation', 'BUT3'),
('AC31.03', 'Savoir mener une veille technologique', 'BUT3')
ON CONFLICT DO NOTHING;

INSERT INTO APPRENTISSAGE_CRITIQUE (id_ac, intitule, id_annee) VALUES
('AC32.01', 'Prendre conscience des différences entre des outils statistiques pour choisir le plus adapté', 'BUT3'),
('AC32.02', 'Saisir l’importance de la mise en œuvre de méthodes adaptées à des domaines et des données spécifiques (Marketing, Biostatistique, Statistique spatiale, Gestion …)', 'BUT3'),
('AC32.03', 'Prendre conscience des limites des méthodes classiques pour l’analyse des données complexes (données massives, données mal structurées…)', 'BUT3'),
('AC32.04', 'Comprendre les mécanismes de bases de l’intelligence artificielle (apprentissage statistique supervisé, échantillons d''apprentissage et échantillons de test…)', 'BUT3')
ON CONFLICT DO NOTHING;

INSERT INTO APPRENTISSAGE_CRITIQUE (id_ac, intitule, id_annee) VALUES
('AC33.01', 'Savoir transformer la donnée pour la mettre en conformité avec des normes (anonymisation, normalisation)', 'BUT3'),
('AC33.02', 'Mesurer l''impact d''un respect de la législation en terme de droit des données.', 'BUT3'),
('AC33.03', 'Identifier les clés d''une bonne communication (procédures et techniques utilisées)', 'BUT3'),
('AC33.04', 'Mesurer l’importance de comprendre et de répondre à l''ensemble des problématiques posées', 'BUT3'),
('AC33.05', 'Être force de proposition', 'BUT3'),
('AC33.06', 'Prendre conscience de la nécessité d’intégrer la vision de l’interlocuteur (transversalité, international, multiculture, niveau d’expertise…)', 'BUT3')
ON CONFLICT DO NOTHING;

INSERT INTO APPRENTISSAGE_CRITIQUE (id_ac, intitule, id_annee) VALUES
('AC34.01VCOD', 'Prendre conscience de la nécessité d’utiliser des moyens spécifiques pour exploiter les Big Data ou les flux de données', 'BUT3'),
('AC34.02VCOD', 'Défendre ses choix de solution par un argumentaire éclairé', 'BUT3'),
('AC34.03VCOD', 'Réaliser l’intérêt d’appliquer les méthodes de développement dans la réalisation d’un projet informatique', 'BUT3'),
('AC34.04VCOD', 'Apprécier l’intérêt de l’utilisation d’un gestionnaire de versions de code', 'BUT3')
ON CONFLICT DO NOTHING;

-- ============================================================
-- TABLE DES PREUVES
-- ============================================================
CREATE TABLE IF NOT EXISTS PREUVES (
    id_preuve VARCHAR(10) PRIMARY KEY,
    intitule TEXT,
    document TEXT,
    id_competence CHAR(2)[],
    id_ac VARCHAR(12)[]
);

INSERT INTO PREUVES (id_preuve, intitule, document, idcompetence, id_ac) VALUES
-- SAE1.01
('P1', 'Datavisualisation', 'test0.jpg','C1','AC11.01'),
('P2', 'Capture d''écran d''une requête SQL', 'test4.jpg','C1',ARRAY['AC11.02', 'AC11.03']),
('P3', 'Schéma relationnel', 'test22.jpg','C1','AC11.04'),
-- SAE1.02
('P4', 'README pour les étudiants', 'A completer', ARRAY['C1'], ARRAY['AC11.01','AC11.02','AC11.03']),
('P5', 'Extrait du dossier final', 'A completer', ARRAY['C1'], ARRAY['AC11.04','AC11.05','AC11.06']),
('P6', 'Extrait de code', 'A completer', ARRAY['C1'], ARRAY['AC11.03']),
-- SAE1.03
('P7', 'Capture d''écran d''une réponse du logiciel R', 'A completer', ARRAY['C2'], ARRAY['AC12.02']),
('P8', 'Graphique issu du dossier final', 'A completer', ARRAY['C2'], ARRAY['AC12.03']),
('P9', 'Extrait de la partie analyse bivariée du dossier final', 'A completer', ARRAY['C2'], ARRAY['AC12.04']),
-- SAE1.06
('P10', 'Synthèse des retours sur les tests du questionnaire', 'A completer', ARRAY['C3'], ARRAY['AC13.01']),
('P11', 'Première version du questionnaire', 'A completer', ARRAY['C3'], ARRAY['AC13.02']),
('P12', 'Compte rendu des tests du questionnaire', 'A completer', ARRAY['C3'], ARRAY['AC13.04']),
('P13', 'Version finale du questionnaire', 'A completer', ARRAY['C3'], ARRAY['AC13.02']),
('P14', 'Saisie de réponses à un questionnaire sur Google Forms', 'A completer', ARRAY['C3'], ARRAY['AC13.01']),
('P15', 'Extrait de la conversation WhatsApp de l''équipe', 'A completer', ARRAY['C3'], ARRAY['AC13.04']),
('P16', 'Note de synthèse en anglais', 'A completer', ARRAY['C3'], ARRAY['AC13.06']),
('P17', 'Extrait du diaporama de la restitution orale', 'A completer', ARRAY['C3'], ARRAY['AC13.04','AC13.06']),    
-- SAE2.01
('P18', 'Extrait des visualisations', 'A completer', ARRAY['C1'], ARRAY['AC11.01']),
('P19', 'Schéma relationnel', 'A completer', ARRAY['C1'], ARRAY['AC11.02']),
('P20', 'Extrait d''Access avec les types de données', 'A completer', ARRAY['C1'], ARRAY['AC11.04']),
('P21', 'Extrait de l''algorithme de calcul de la fermeture X⁺', 'A completer', ARRAY['C1'], ARRAY['AC11.03','AC11.05']),
('P22', 'Extrait des requêtes SQL', 'A completer', ARRAY['C1'], ARRAY['AC11.06']),
-- SAE2.02
('P23', 'Capture d''écran des données sur les communes', 'A completer', ARRAY['C2'], ARRAY['AC12.01']),
('P24', 'Capture d''écran de l''échantillon', 'A completer', ARRAY['C2'], ARRAY['AC12.02']),
('P25', 'Capture d''écran d''un extrait de petites villes', 'A completer', ARRAY['C2'], ARRAY['AC12.05']),
('P26', 'Capture d''écran de l''intervalle de confiance', 'A completer', ARRAY['C2'], ARRAY['AC12.06']),
-- SAE2.03
('P27', 'Capture d''écran d''une variable', 'A completer', ARRAY['C2'], ARRAY['AC12.03']),
('P28', 'Capture d''écran d''une droite de régression', 'A completer', ARRAY['C2'], ARRAY['AC12.04']),
('P29', 'Extrait du rapport', 'A completer', ARRAY['C2'], ARRAY['AC12.04']),
-- SAE2.04
('P30', 'Extrait de l''infographie (qualité de l''expression)', 'A completer', ARRAY['C3'], ARRAY['AC13.06']),
('P31', 'Extrait de l''infographie (adaptation au public)', 'A completer', ARRAY['C3'], ARRAY['AC13.05']),
('P32', 'Extrait de l''infographie (liens entre les données)', 'A completer', ARRAY['C2'], ARRAY['AC12.04']),
('P33', 'Capture d''écran des données propres fournies par l''INSEE', 'A completer', ARRAY['C2'], ARRAY['AC12.02']),
('P34', 'Capture d''écran des consignes', 'A completer', ARRAY['C1'], ARRAY['AC11.01']),
-- SAE2.05
('P35', 'Extraits de la présentation', 'A completer', ARRAY['C3'], ARRAY['AC13.03']),
('P36', 'Capture d''écran de la présentation', 'A completer', ARRAY['C3'], ARRAY['AC13.05']),
('P37', 'Capture d''écran de la première page de la présentation', 'A completer', ARRAY['C3'], ARRAY['AC13.02']),
-- SAE2.06
('P38', 'Questionnaire', 'A completer', ARRAY['C1'], ARRAY['AC11.01']),
('P39', 'Extrait du script Python', 'A completer', ARRAY['C1'], ARRAY['AC11.02']),
('P40', 'README des scripts (intérêt de la programmation)', 'A completer', ARRAY['C1'], ARRAY['AC11.06']),
('P41', 'Graphique réalisé', 'A completer', ARRAY['C2'], ARRAY['AC12.03']),
('P42', 'Résultat d''une quantification d''une relation entre variables', 'A completer', ARRAY['C2'], ARRAY['AC12.04']),
('P43', 'Introduction du rapport statistique', 'A completer', ARRAY['C3'], ARRAY['AC13.02']),
('P44', 'README des scripts (démarche détaillée)', 'A completer', ARRAY['C3'], ARRAY['AC13.04']),
('P45', 'Poster', 'A completer', ARRAY['C3'], ARRAY['AC13.05','AC13.04'])
ON CONFLICT DO NOTHING;

    


-- ============================================================
-- TABLE DES SAES
-- ============================================================
CREATE TABLE IF NOT EXISTS SAE (
    id_sae CHAR(7) PRIMARY KEY,
    intitule TEXT NOT NULL,
    id_annee CHAR(4) NOT NULL,
    description TEXT NOT NULL,
    livrable TEXT[],
    id_tech CHAR (12)[],
    id_competence CHAR (2)[],
    id_preuve VARCHAR(10)[],
    
);

INSERT INTO SAE (id_sae, intitule, id_annee, description, livrable, id_tech, id_competence, id_preuve) VALUES
-- BUT1 - Semestre 1
('SAE1.01', 'Reporting à partir de données stockées dans un SGBD relationnel', 'BUT1', $$Dans le cadre de cette SAÉ réalisée en binôme, nous avons analysé des données d''accidentologie fournies par l'entreprise Stardust, sous forme de fichiers Excel.
Nous avons d''abord créé les tables à l''aide de requêtes SQL, puis inséré les données grâce au code fourni par notre professeur. Nous avons ensuite rédigé nos propres requêtes pour approfondir l''analyse et répondre aux questions que nous nous sommes posées sur les accidents, en illustrant nos résultats par des datavisualisations.
Le rendu final comprenait les scripts SQL des deux parties (aviation.sql et aviation2.sql) ainsi qu''un rapport écrit présentant le schéma relationnel, les choix de conception des tables, les requêtes réalisées et les visualisations.$$,
 ARRAY['Deux fichiers SQL contenant des requêtes','Rapport avec une partie théorique, une partie technique (les requêtes SQL) et une partie datavisualisation'],
 ARRAY['T1','T2','A completer'], ARRAY['C1'], ARRAY['P1','P2','P3']),

('SAE1.02', 'Écriture et lecture de fichiers de données', 'BUT1', $$Dans le cadre de cette SAÉ réalisée en binôme, nous devions développer des programmes Python pour traiter les rapports d'erreurs des étudiants, afin d'aider à la fois les enseignants et les étudiants. Ces données étant dispersées et peu structurées, il fallait les extraire, les organiser et les rendre exploitables.
Nous avons d''abord créé un programme qui récupère les adresses e-mail des étudiants et les compile dans un fichier CSV, puis un second qui extrait les informations utiles et produit des visualisations des erreurs dans un fichier XLSX, pour permettre aux enseignants de donner des conseils de débogage.
Nous avons enfin conçu des outils permettant aux étudiants de comparer leurs erreurs à celles des autres et d''obtenir un guide de débogage avec des suggestions de correction.$$,
 ARRAY['Rapport détaillant le travail réalisé, les formats utilisés et les choix effectués','Lot 1 : programmes Python mailingList.py et infoEtudiant.py, avec un fichier README','Lot 2 : programmes Python d''analyse et guide de débogage pour les étudiants, avec leurs fichiers README','Le tout réuni dans une archive ZIP'],
 ARRAY['A completer'], ARRAY['C1'], ARRAY['P4','P5','P6']),

('SAE1.03', 'Préparation et synthèse d''un tableau de données en vue d'une analyse exploratoire simple', 'BUT1', $$Dans le cadre de cette SAÉ réalisée en binôme, nous avons analysé les résultats d''un questionnaire sur l''éco-anxiété, passé par des lycéens de Dole entre janvier et février 2024 en collaboration avec DoleSup. Nous avons formulé une problématique, puis sélectionné 6 à 8 questions du questionnaire pour y répondre.
Après avoir nettoyé les données sur Excel, nous avons analysé chaque question séparément à l''aide de tableaux et de graphiques adaptés au type de réponses, puis croisé certaines questions sur R pour vérifier s''il existait un lien entre elles.
Nous avons terminé par une conclusion répondant à la problématique, et par un dictionnaire de données en annexe expliquant les modifications apportées aux données.$$,
 ARRAY['Rapport écrit : page de garde, sommaire, introduction, analyse univariée, analyse bivariée et conclusion','Annexes : dictionnaire de données, modifications apportées aux données, création des scores, détail des croisements et logiciels utilisés'],
 ARRAY['A completer'], ARRAY['C2'], ARRAY['P7','P8','P9']),

('SAE1.04', 'Apprendre en situation la production de données en entreprise', 'BUT1', $$Dans le cadre de cette SAÉ réalisée en équipe de quatre, nous avons joué le rôle de consultants pour une entreprise de recherche contractuelle du secteur pharmaceutique, spécialisée dans la recherche clinique. Notre mission était de déterminer si la région Bourgogne-Franche-Comté est favorable à l'implantation d'une nouvelle filiale.
Pour y répondre, nous avons étudié plusieurs critères : l'emploi et la main-d'œuvre disponible, les possibilités foncières et immobilières, le dynamisme économique de la région, ainsi que des indicateurs statistiques comme le chômage, le niveau de formation et la démographie.
Chacun a pris en charge une partie de l'analyse, puis nous avons rassemblé le tout dans un rapport argumenté.$$,
 ARRAY['Rapport argumenté en français de 10 à 15 pages'],
 ARRAY['A completer'], ARRAY['C3'], ARRAY['A completer']),

('SAE1.05', 'Présentation en anglais d''un territoire économique et culturel', 'BUT1', $$Dans le cadre de cette SAÉ réalisée en équipe de quatre, et en lien avec la SAÉ 1.04, nous avons présenté en anglais les résultats de notre étude sur l'attractivité de la Bourgogne-Franche-Comté pour l'implantation d'une filiale d'une entreprise britannique de recherche clinique.
Nous avons d'abord rédigé une note de synthèse en anglais mettant en avant les principales opportunités de la région : chacun a synthétisé sa partie, puis nous avons tout rassemblé.
Nous avons ensuite préparé ensemble un diaporama et réalisé une restitution orale en anglais, en utilisant un vocabulaire précis et adapté à notre auditoire.$$,
 ARRAY['Note de synthèse de 2 à 3 pages rédigée en anglais','Restitution orale en anglais de 10 à 15 minutes pour l''équipe, accompagnée d''un diaporama'],
 ARRAY['A completer'], ARRAY['C3'], ARRAY['P16','P17']),

('SAE1.06', 'Mise en oeuvre d''une enquête', 'BUT1', $$Dans le cadre de cette SAÉ réalisée en équipe de cinq, nous avons conçu un questionnaire destiné aux lycéens de filière technologique, pour savoir comment ils perçoivent les IUT et ce qu'ils en connaissent. Le questionnaire est organisé autour de cinq thèmes : l'image des IUT, les facteurs qui influencent le choix de formation, les méthodes d'apprentissage préférées, les débouchés professionnels et le profil des répondants.
Nous avons d'abord construit une arborescence pour structurer les thèmes et les questions, puis rédigé une première version du questionnaire, que nous avons fait tester par des personnes de profils variés.
Leurs retours nous ont permis de repérer les questions ambiguës et de les corriger, pour aboutir à la version finale.$$,
 ARRAY['Arborescence des thèmes et sous-thèmes du questionnaire','Première version du questionnaire','Compte rendu des tests effectués','Version finale du questionnaire'],
 ARRAY['A completer'], ARRAY['C3'], ARRAY['P10','P11','P12','P13','P14','P15']),

-- BUT1 - Semestre 2
('SAE2.01', 'Conception et implémentation d''une base de données', 'BUT1', $$Dans le cadre de cette SAÉ réalisée en binôme, nous avons créé de A à Z une base de données relationnelle pour une association, à partir d'un fichier Excel (CSV) et d'un cahier des charges portant notamment sur le suivi des dons et des adhésions sur plusieurs années.
Nous avons d'abord nettoyé les données (erreurs, formats, doublons), puis analysé les dépendances fonctionnelles et normalisé jusqu'à la forme normale de Boyce-Codd. Nous avons ensuite construit le modèle conceptuel (MCD) et le schéma relationnel, créé la base dans Access, importé les données et rédigé des requêtes SQL pour produire des datavisualisations.
Toute la démarche a été documentée dans un rapport.$$,
 ARRAY['Rapport écrit documentant la démarche','Base de données implémentée dans Access'],
 ARRAY['A completer'], ARRAY['C1'], ARRAY['P18','P19','P20','P21','P22']),

('SAE2.02', 'Estimation par échantillonnage', 'BUT1', $$Dans le cadre de cette SAÉ réalisée individuellement, l'objectif était de comprendre les limites de l'échantillonnage. J'ai constitué un échantillon de 30 communes de Bourgogne-Franche-Comté, sans doublons, en relevant pour chacune son département, son nombre d'habitants et le genre du maire, afin d'estimer la part moyenne de femmes maires dans la région.
Le résultat s'est révélé peu représentatif : l'échantillon contenait surtout de petites communes, ce qui a conduit à sous-estimer la moyenne réelle.
Nous avons ainsi compris l'intérêt de tenir compte de la taille des communes (la stratification) et qu'un échantillon de 30 communes peut être insuffisant pour une estimation fiable.$$,
 ARRAY['3 contrôles'],
 ARRAY['A completer'], ARRAY['C2'], ARRAY['P23','P24','P25','P26']),

('SAE2.03', 'Régression sur données réelles', 'BUT1', $$Dans le cadre de cette SAÉ réalisée individuellement, nous avons étudié les facteurs qui influencent le bonheur à partir des données du Rapport mondial sur le bonheur (World Happiness Report, édition 2024 et années antérieures). J'ai choisi la problématique « Le climat influence-t-il notre bonheur ? » et complété les données par les températures des pays et leur classement en pays développés ou en développement.
Pour bien distinguer les deux climats, je me suis concentrée sur les 10 pays les plus chauds et les 10 pays les plus froids, en retirant ceux pour lesquels le rapport avait trop peu de données.
J'ai utilisé la droite de régression pour déterminer si une variable en influence une autre, puis rédigé une note de synthèse présentant mes résultats.$$,
 ARRAY['Note de synthèse de 2 pages (4 au maximum) avec encadrés techniques','Annexe : détails non inclus dans la synthèse, modifications des données et sources'],
 ARRAY['A completer'], ARRAY['C2'], ARRAY['P27','P28','P29']),

('SAE2.04', 'Datavisualisation', 'BUT1', $$Dans le cadre de cette SAÉ réalisée en binôme, nous devions créer en une seule journée une infographie à partir de données de l'INSEE sur la scolarité des jeunes de 15 à 29 ans (départements de provenance et d'études, genre, situation d'emploi).
Nous avons choisi comme problématique les inégalités éducatives, sélectionné et traité les données, calculé les indicateurs, puis réalisé les graphiques de l'infographie.
Le travail s'est terminé par une présentation devant un jury composé de représentants de l'INSEE et de l'enseignant encadrant.$$,
 ARRAY['Une infographie','Les fichiers utilisés pour le traitement des données','Une trame résumant le travail réalisé'],
 ARRAY['A completer'], ARRAY['C1','C2','C3'], ARRAY['P30','P31','P32','P33','P34']),

('SAE2.05', 'Construction et présentation d''indicateurs de performance', 'BUT1', $$Dans le cadre de cette SAÉ réalisée en groupe de trois, nous devions présenter des indicateurs de performance de l'université de Bourgogne-Franche-Comté à partir de données fournies par l'enseignante. Nous avions le choix entre deux axes : les ressources humaines ou les étudiants.
Après avoir choisi notre axe (les ressources humaines) en groupe et fait valider nos souhaits, nous avons proposé des indicateurs et des graphiques en lien avec notre problématique, traité les données ensemble, puis construit une présentation associant indicateurs, datavisualisations et explications.$$,
 ARRAY['Une présentation dans le format de notre choix (Power BI, Canva, PowerPoint...)'],
 ARRAY['A completer'], ARRAY['C3'], ARRAY['P35','P36','P37']),

('SAE2.06', 'Analyse de données, reporting et datavisualisation', 'BUT1', $$Dans le cadre de cette SAÉ réalisée en équipe de six, nous devions analyser les réponses au questionnaire que nous avions conçu au premier semestre. Ces réponses étant collectées en fin de semestre, il fallait préparer à l'avance tout le traitement afin qu'il s'exécute automatiquement dès la réception des données.
Nous avons donc développé des scripts Python et R capables de traiter et d'analyser rapidement les réponses avec un minimum de manipulations manuelles, et nous les avons testés avec des réponses que chacun de nous a simulées. L'analyse statistique devait ensuite faire ressortir des tendances et aider à comprendre les enjeux du questionnaire.
Nous avons aussi organisé le projet (diagramme de Gantt, suivi des temps de travail) et présenté notre travail lors de deux soutenances.$$,
 ARRAY['Diagramme de Gantt','Fichiers Python et R (avec ReadMe associé)','Fichier Excel des temps de travail','Rapport informatique','Rapport statistique','Soutenance technique','Soutenance métier (statistique)','Poster sur l''organisation du projet'],
 ARRAY['A completer'], ARRAY['C1','C2','C3'], ARRAY['P38','P39','P40','P41','P42','P43','P44','P45']),

-- BUT2 - Semestre 3
('SAE3.01', 'Collecte automatisée de données web', 'BUT2', 'à completer', ARRAY['A completer'], NULL, ARRAY['A completer']),
('SAE3.02', 'Intégration de données dans un datawarehouse', 'BUT2', 'à completer', ARRAY['A completer'], NULL, ARRAY['A completer']),
('SAE3.03', 'Description et prévision de données temporelles', 'BUT2', 'à completer', ARRAY['A completer'], NULL, ARRAY['A completer']),
('SAE3.04', 'Conformité réglementaire pour traiter des données', 'BUT2', 'à completer', ARRAY['A completer'], NULL, ARRAY['A completer']),

-- BUT2 - Semestre 4 (parcours VCOD)
('SAE4.01', 'Développement d''un composant d''une solution décisionnelle', 'BUT2', 'à completer', ARRAY['A completer'], NULL, ARRAY['A completer']),
('SAE4.02', 'Reporting d''une analyse multivariée', 'BUT2', 'à completer', ARRAY['A completer'], NULL, ARRAY['A completer']),

-- BUT3 - Semestre 5 (parcours VCOD)
('SAE5.01', 'Analyse et conception d''un outil décisionnel', 'BUT3', 'à completer', ARRAY['A completer'], NULL, ARRAY['A completer']),
('SAE5.02', 'Migration de données vers ou depuis un environnement NoSQL', 'BUT3', 'à completer', ARRAY['A completer'], NULL, ARRAY['A completer']),
('SAE5.03', 'Mise en oeuvre d''un processus de Datamining', 'BUT3', 'à completer', ARRAY['A completer'], NULL, ARRAY['A completer']),

-- BUT3 - Semestre 6 (parcours VCOD)
('SAE6.01', 'Développement et test d''un outil décisionnel', 'BUT3', 'à completer', ARRAY['A completer'], NULL, ARRAY['A completer'])
ON CONFLICT DO NOTHING;

-- ============================================================
-- PARCOURS
-- ============================================================
CREATE TABLE IF NOT EXISTS PARCOURS (
    id_parcours PRIMARY KEY,
    type_parcours VARCHAR(20) NOT NULL,   -- brevet, bac, certification, snu
    intitule TEXT NOT NULL,
    organisme TEXT,                       -- établissement ou organisme
    periode TEXT,                         -- ex: '2020' ou 'Juin 2022'
    description TEXT,
    details TEXT[],                       -- spécialités, options, niveau obtenu...
    ordre INT NOT NULL                    -- ordre d'affichage
);

INSERT INTO PARCOURS (id_parcours, type_parcours, intitule, organisme, periode, description, details, ordre) VALUES
('PA.1','brevet', 'Diplôme national du brevet', 'A completer', 'A completer', 'A completer', NULL, 1),
('PA.2', 'snu', 'Service national universel (SNU)', 'Ministère de l''Éducation nationale', '06/2021 - 06/2022', 'Le SNU (Service National Universel) est un dispositif proposé par l''Etat français aux jeunes de 15 à 17 ans. Son objectif est de faire découvrir la vie en collectivité, développer l''esprit citoyen, encourager l''engagement et favoriser la cohésion entre les jeunes. J''ai donc d''abord réalisé un séjour de 12 jours avec des activités de cohésion, des modules de sensibilisation sur des thèmes comme la citoyenneté, la défense et la sécurité, le développement durable, la culture et le patrimoine ou encore l''accès aux droits et aux services publics. Suite à cela nil y a  J''ai ensuite effectué un total de 84h de mission d''intérêt général par le biais de plusieurs missions. J''ai été faire du bénévolat au sein d''Emmaüs dans la partie commerciale ou encore logistique, et également des activités ainsi que les pauses déjeuners avec les personnes âgées résidantes. Ensuite j'ai pu passer une semaine au sein de la préfecture du Rhône afin de réaliser une affiche pour une campagne  Le dispositif propose aussi une phase d''engagement volontaire de 3 mois à 1 an, non obligatoire. Lancé en 2019, le SNU a été mis en extinction à partir du 1er janvier 2026.', 'certificat_SNU.pdf', 2);
('PA.3', 'certification', 'Certification Cambridge', 'A completer', 'A completer', 'A completer', ARRAY['A completer (niveau)'], 3),
('PA.4', 'bac', 'Baccalauréat général', 'LPO Jacques Brel', '09/2020 - 07/2023', ARRAY['Spécialités : - Sciences économiques et sociales (SES), - Anglais monde contemporain (AMC)','Options : - Section Européenne Anglais (Mathématiques), - Mathématiques complémentaires'],'Baccalauréat_Chaïma.pdf' , 4),

-- ============================================================
-- TABLE CONTACT
-- ============================================================
CREATE TABLE IF NOT EXISTS CONTACT (
    type_contact VARCHAR(20) PRIMARY KEY,
    libelle TEXT NOT NULL,
    lien TEXT,
    ordre INT NOT NULL
);

INSERT INTO CONTACT (type_contact, libelle, lien, ordre) VALUES
('email', 'M''envoyer un email', 'mailto:chaima.asca@gmail.com', 1),
('cv', 'Télécharger mon CV', 'CV MADI.pdf', 2),
('linkedin', 'LinkedIn', 'https://www.linkedin.com/in/chaïma-ahamada-madi/', 3),
('github', 'GitHub', 'https://github.com/Chaima77777/', 4),
('localisation', '📍Lyon', NULL, 5)
ON CONFLICT DO NOTHING;
