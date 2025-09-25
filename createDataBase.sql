-- Crétion de la base de données tifosi
CREATE DATABASE IF NOT EXISTS `tifosi`;

-- Création de l'utilisateur et du mot de passe 
CREATE USER IF NOT EXISTS 'cef_eleve'@'localhost' IDENTIFIED BY 'Devoir7.';

-- Droits sur toutes les tables de la base
GRANT ALL PRIVILEGES ON `tifosi`.* TO 'cef_eleve'@'localhost';



-- Création des tables pour ma base de données

-- Création de la table `marque`
CREATE TABLE `marque` (
  `id_marque` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Création de la table `ingredient`
CREATE TABLE `ingredient` (
  `id_ingredient` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Création de la table `foccacia`
CREATE TABLE `foccacia` (
  `id_foccacia` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prix` decimal(5,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Crétion de la table `boisson`
CREATE TABLE `boisson` (
  `id_boisson` int(11) NOT NULL,
  `id_marque` int(11) DEFAULT NULL,
  `nom` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Création de la table `foccacia_ingredient`
CREATE TABLE `foccacia_ingredient` (
  `id_foccacia` int(11) NOT NULL,
  `id_ingredient` int(11) NOT NULL,
  `quantite` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Création de la table `menu`
CREATE TABLE `menu` (
  `id_menu` int(11) NOT NULL,
  `id_foccacia` int(11) DEFAULT NULL,
  `nom` varchar(50) NOT NULL,
  `prix` decimal(5,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Création de la table `menu_boisson`
CREATE TABLE `menu_boisson` (
  `id_menu` int(11) NOT NULL,
  `id_boisson` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Création de la table `client`
CREATE TABLE `client` (
  `id_client` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `code_postal` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Création de la table `achat`
CREATE TABLE `achat` (
  `id_client` int(11) NOT NULL,
  `id_menu` int(11) NOT NULL,
  `date_achat` datetime NOT NULL DEFAULT current_timestamp(),
  `quantite` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;



-- Index pour la table `marque`
ALTER TABLE `marque`
  ADD PRIMARY KEY (`id_marque`);

-- Index pour la table `ingredient`
ALTER TABLE `ingredient`
  ADD PRIMARY KEY (`id_ingredient`);

-- Index pour la table `foccacia`
ALTER TABLE `foccacia`
  ADD PRIMARY KEY (`id_foccacia`);

-- Index pour la table `boisson`
ALTER TABLE `boisson`
  ADD PRIMARY KEY (`id_boisson`),
  ADD KEY `fk_boisson_marque` (`id_marque`);

-- Index pour la table `foccacia_ingredient`
ALTER TABLE `foccacia_ingredient`
  ADD PRIMARY KEY (`id_foccacia`,`id_ingredient`),
  ADD KEY `fk_fi_ingredient` (`id_ingredient`);

-- Index pour la table `menu`
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id_menu`),
  ADD KEY `fk_menu_foccacia` (`id_foccacia`);

-- Index pour la table `menu_boisson`
ALTER TABLE `menu_boisson`
  ADD PRIMARY KEY (`id_menu`,`id_boisson`),
  ADD KEY `fk_mb_boisson` (`id_boisson`);

-- Index pour la table `client`
ALTER TABLE `client`
  ADD PRIMARY KEY (`id_client`);

-- Index pour la table `achat`
ALTER TABLE `achat`
  ADD PRIMARY KEY (`id_client`,`id_menu`,`date_achat`),
  ADD KEY `fk_achat_menu` (`id_menu`);


-- AUTO_INCREMENT pour les tables déchargées

-- AUTO_INCREMENT pour la table `marque`
ALTER TABLE `marque`
  MODIFY `id_marque` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

-- AUTO_INCREMENT pour la table `ingredient`
ALTER TABLE `ingredient`
  MODIFY `id_ingredient` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

-- AUTO_INCREMENT pour la table `foccacia`
ALTER TABLE `foccacia`
  MODIFY `id_foccacia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;


-- AUTO_INCREMENT pour la table `boisson`
ALTER TABLE `boisson`
  MODIFY `id_boisson` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

-- AUTO_INCREMENT pour la table `menu`
ALTER TABLE `menu`
  MODIFY `id_menu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

-- AUTO_INCREMENT pour la table `client`
ALTER TABLE `client`
  MODIFY `id_client` int(11) NOT NULL AUTO_INCREMENT;



-- Contraintes pour les tables déchargées

-- Contraintes pour la table `boisson`
ALTER TABLE `boisson`
  ADD CONSTRAINT `fk_boisson_marque` FOREIGN KEY (`id_marque`) REFERENCES `marque` (`id_marque`) ON UPDATE CASCADE;

-- Contraintes pour la table `foccacia_ingredient`
ALTER TABLE `foccacia_ingredient`
  ADD CONSTRAINT `fk_fi_foccacia` FOREIGN KEY (`id_foccacia`) REFERENCES `foccacia` (`id_foccacia`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fi_ingredient` FOREIGN KEY (`id_ingredient`) REFERENCES `ingredient` (`id_ingredient`) ON UPDATE CASCADE;

-- Contraintes pour la table `menu`
ALTER TABLE `menu`
  ADD CONSTRAINT `fk_menu_foccacia` FOREIGN KEY (`id_foccacia`) REFERENCES `foccacia` (`id_foccacia`) ON UPDATE CASCADE;

-- Contraintes pour la table `menu_boisson`
ALTER TABLE `menu_boisson`
  ADD CONSTRAINT `fk_mb_boisson` FOREIGN KEY (`id_boisson`) REFERENCES `boisson` (`id_boisson`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_mb_menu` FOREIGN KEY (`id_menu`) REFERENCES `menu` (`id_menu`) ON DELETE CASCADE ON UPDATE CASCADE;

-- Contraintes pour la table `achat`
ALTER TABLE `achat`
  ADD CONSTRAINT `fk_achat_client` FOREIGN KEY (`id_client`) REFERENCES `client` (`id_client`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_achat_menu` FOREIGN KEY (`id_menu`) REFERENCES `menu` (`id_menu`) ON UPDATE CASCADE;


-- Vérification qu'il n'y a pas de doublon avant la crétion des champs à valeur unique.
SELECT nom, COUNT(*) c FROM marque GROUP BY nom HAVING c > 1;
SELECT nom, COUNT(*) c FROM ingredient GROUP BY nom HAVING c > 1;
SELECT nom, COUNT(*) c FROM foccacia GROUP BY nom HAVING c > 1;
SELECT nom, COUNT(*) c FROM boisson GROUP BY nom HAVING c > 1;
SELECT nom, COUNT(*) c FROM menu GROUP BY nom HAVING c > 1;
SELECT email, COUNT(*) c FROM client GROUP BY email HAVING c > 1;

-- Ajouter la contrainte champ valeur unique
ALTER TABLE marque ADD CONSTRAINT uq_marque_nom UNIQUE (nom);
ALTER TABLE ingredient ADD CONSTRAINT uq_ingredient_nom UNIQUE (nom);
ALTER TABLE foccacia ADD CONSTRAINT uq_foccacia_nom UNIQUE (nom);
ALTER TABLE boisson ADD UNIQUE uq_boisson_nom (nom);
ALTER TABLE menu ADD CONSTRAINT uq_menu_nom UNIQUE (nom);
ALTER TABLE client ADD CONSTRAINT uq_client_email UNIQUE (email);