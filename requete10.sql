
--REQUÊTE 10: Afficher la liste des focaccia qui n'ont pas de champignons.
SELECT foccacia.nom 
FROM foccacia 
WHERE NOT EXISTS ( SELECT * FROM foccacia_ingredient 
JOIN ingredient ON ingredient.id_ingredient = foccacia_ingredient.id_ingredient 
WHERE foccacia_ingredient.id_foccacia = foccacia.id_foccacia 
AND ingredient.nom = 'champignon' );

--RESULTAT ATTENDU : Hawaienne et Américaine

--RESULTAT OBTENU :
CREATE TABLE `foccacia` (
  `id_foccacia` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prix` decimal(5,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Déchargement des données de la table `foccacia`
INSERT INTO `foccacia` (`nom`) VALUES
('Américaine'),
('Hawaienne');

-- Index pour la table `foccacia`
ALTER TABLE `foccacia`
  ADD PRIMARY KEY (`id_foccacia`),
  ADD UNIQUE KEY `uq_foccacia_nom` (`nom`);

-- AUTO_INCREMENT pour la table `foccacia`
ALTER TABLE `foccacia`
  MODIFY `id_foccacia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

-- Le résultat sort les foccacias par ordre alphabétique