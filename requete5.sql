-- REQUÊTE 5: Afficher la liste des ingrédients pour une Raclaccia.
SELECT `ingredient`.`nom` AS `ingredient` 
FROM `tifosi`.`foccacia` JOIN `tifosi`.`foccacia_ingredient`
ON `tifosi`.`foccacia_ingredient`.`id_foccacia` = `tifosi`.`foccacia`.`id_foccacia` 
JOIN `tifosi`.`ingredient`
ON `tifosi`.`ingredient`.`id_ingredient` = `tifosi`.`foccacia_ingredient`.`id_ingredient` 
WHERE `tifosi`.`foccacia`.`id_foccacia` = 3;

-- RESULTAT ATTENDU : Base tomate, raclette, cresson, ail, champignon, parmesan, poivre

-- RESULTAT OBTENU :
CREATE TABLE `ingredient` (
  `id_ingredient` int(11) NOT NULL,
  `ingredient` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Déchargement des données de la table `ingredient`
INSERT INTO `ingredient` (`ingredient`) VALUES
('Ail'),
('Base tomate'),
('Champignon'),
('Cresson'),
('Parmesan'),
('Poivre'),
('Raclette');

-- Index pour la table `ingredient`
ALTER TABLE `ingredient`
  ADD PRIMARY KEY (`id_ingredient`),
  ADD UNIQUE KEY `uq_ingredient_nom` (`ingredient`);

-- AUTO_INCREMENT pour la table `ingredient`
ALTER TABLE `ingredient`
  MODIFY `id_ingredient` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;
COMMIT;

-- Le résultat obtenu est rangé par ordre alphabétique.