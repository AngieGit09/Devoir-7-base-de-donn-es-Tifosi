-- REQUÊTE 6:Afficher le nom et le nombre d'ingrédients pour chaque foccacia.
SELECT f.nom AS foccacia, COUNT(fi.id_ingredient) 
AS nb_ingredients FROM foccacia f
LEFT JOIN foccacia_ingredient fi ON fi.id_foccacia = f.id_foccacia 
GROUP BY f.id_foccacia, f.nom;

-- RESULTAT ATTENDU : Mozaccia : 10
--Gorgonzollacia : 8
--Raclaccia : 7
--Emmentalaccia : 7
--Tradizione : 8
--Hawaienne : 9
--Américaine : 8
--Paysanne : 12

-- RESULTAT OBTENU :
CREATE TABLE `f` (
  `id_foccacia` int(11) NOT NULL,
  `foccacia` varchar(50) NOT NULL,
  `prix` decimal(5,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Déchargement des données de la table `f`
INSERT INTO `f` (`foccacia`, `nb_ingredients`) VALUES
('Mozaccia', 10),
('Gorgonzollacia', 8),
('Raclaccia', 7),
('Emmentalaccia', 7),
('Tradizione', 8),
('Hawaienne', 9),
('Américaine', 8),
('Paysanne', 12);

-- Index pour la table `f`
ALTER TABLE `f`
  ADD PRIMARY KEY (`id_foccacia`),
  ADD UNIQUE KEY `uq_foccacia_nom` (`foccacia`);

-- AUTO_INCREMENT pour la table `f`
ALTER TABLE `f`
  MODIFY `id_foccacia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

