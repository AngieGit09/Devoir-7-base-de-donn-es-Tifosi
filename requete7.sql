--REQUÊTE 7: Afficher le nom de la focaccia qui a le plus d ingrédients.
SELECT foccacia.nom 
FROM foccacia AS foccacia 
JOIN foccacia_ingredient AS foccacia_ingredient 
ON foccacia_ingredient.id_foccacia = foccacia.id_foccacia 
GROUP BY foccacia.id_foccacia, foccacia.nom 
ORDER BY COUNT(foccacia_ingredient.id_ingredient) DESC;

--RESULTAT ATTENDU : Paysanne

--RESULTAT OBTENU :
CREATE TABLE `foccacia` (
  `id_foccacia` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prix` decimal(5,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Déchargement des données de la table `foccacia`
INSERT INTO `foccacia` (`nom`) VALUES
('Paysanne');

-- Index pour la table `foccacia`
ALTER TABLE `foccacia`
  ADD PRIMARY KEY (`id_foccacia`),
  ADD UNIQUE KEY `uq_foccacia_nom` (`nom`);

-- AUTO_INCREMENT pour la table `foccacia`
ALTER TABLE `foccacia`
  MODIFY `id_foccacia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;