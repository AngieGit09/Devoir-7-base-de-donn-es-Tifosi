--REQUÊTE 8: Afficher la liste des focaccia qui contiennent de l'ail.
SELECT DISTINCT f.nom 
FROM foccacia f 
JOIN foccacia_ingredient fi ON fi.id_foccacia = f.id_foccacia 
JOIN ingredient i ON i.id_ingredient = fi.id_ingredient 
WHERE i.nom = 'ail';

--RESULTAT ATTENDU : Mozaccia
--Gorgonzollacia
--Raclaccia
--Paysanne

--RESULTAT OBTENU :
CREATE TABLE `f` (
  `id_foccacia` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prix` decimal(5,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Déchargement des données de la table `f`
INSERT INTO `f` (`nom`) VALUES
('Mozaccia'),
('Gorgonzollacia'),
('Raclaccia'),
('Paysanne');

-- Index pour la table `f`
ALTER TABLE `f`
  ADD PRIMARY KEY (`id_foccacia`),
  ADD UNIQUE KEY `uq_foccacia_nom` (`nom`);

-- AUTO_INCREMENT pour la table `f`
ALTER TABLE `f`
  MODIFY `id_foccacia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;