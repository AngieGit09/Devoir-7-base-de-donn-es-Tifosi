--REQUÊTE 9: Afficher la liste des ingrédients inutilisés.
SELECT ingredient.nom 
FROM ingredient 
LEFT JOIN foccacia_ingredient ON foccacia_ingredient.id_ingredient = ingredient.id_ingredient 
WHERE foccacia_ingredient.id_ingredient IS NULL;

--RESULTAT ATTENDU : Salami et tomate cerise

--RESULTAT OBTENU :
CREATE TABLE `ingredient` (
  `id_ingredient` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Déchargement des données de la table `ingredient`
INSERT INTO `ingredient` (`nom`) VALUES
('Salami'),
('Tomate cerie');

-- Index pour la table `ingredient`
ALTER TABLE `ingredient`
  ADD PRIMARY KEY (`id_ingredient`),
  ADD UNIQUE KEY `uq_ingredient_nom` (`nom`);

-- AUTO_INCREMENT pour la table `ingredient`
ALTER TABLE `ingredient`
  MODIFY `id_ingredient` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;
COMMIT;

