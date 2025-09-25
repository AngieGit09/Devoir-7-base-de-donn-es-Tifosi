--REQUÊTE 2: Afficher le nombre total d'ingrédients.
SELECT COUNT(*) FROM ingredient;

--RESULTAT ATTENDU : 25

--RESULTAT OBTENU 
CREATE TABLE `ingredient` (
  `id_ingredient` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Déchargement des données de la table `ingredient`
INSERT INTO `ingredient` (`COUNT(*)`) VALUES
(25);

-- Index pour la table `ingredient`
ALTER TABLE `ingredient`
  ADD PRIMARY KEY (`id_ingredient`),
  ADD UNIQUE KEY `uq_ingredient_nom` (`nom`);

-- AUTO_INCREMENT pour la table `ingredient`
ALTER TABLE `ingredient`
  MODIFY `id_ingredient` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;
COMMIT;
