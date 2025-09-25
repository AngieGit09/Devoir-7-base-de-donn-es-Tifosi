-- REQUÊTE 4: Afficher la liste des boissons avec leur marque, triée par nom de boisson.
SELECT b.nom AS boisson, 
COALESCE(m.nom, '(sans marque)') 
AS marque FROM boisson b 
LEFT JOIN marque m ON m.id_marque = b.id_marque
 ORDER BY b.nom ASC;

-- RESULTAT ATTENDU :
--Capri-sun: Coca-cola
--Coca-cola original: Coca-cola
--Coca-cola zéro: Coca-cola
--Eau de source: Cristalline
--Fanta citron: Coca-cola
--Fanta orange: Coca-cola
--Lipton peach: Pepsico
--Lipton zéro citron: Pepsico
--Monster energy ultra gold: Monster
--Monstre energy ultra blue: Monster
--Pepsi: Pepsico
--pepsi Max: Pepsico

--RESULTAT OBTENU :
CREATE TABLE `b` (
  `id_boisson` int(11) NOT NULL,
  `id_marque` int(11) DEFAULT NULL,
  `boisson` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Déchargement des données de la table `b`
INSERT INTO `b` (`boisson`, `marque`) VALUES
('Capri-sun', 'Coca-Cola'),
('Coca-cola original', 'Coca-Cola'),
('Coca-Cola zéro', 'Coca-Cola'),
('Eau de source', 'Cristalline'),
('Fanta citron', 'Coca-Cola'),
('Fanta orange', 'Coca-Cola'),
('Lipton peach', 'Pepsico'),
('Lipton zéro citron', 'Pepsico'),
('Monster energy ultra gold', 'Monster'),
('Monter energy ultra blue', 'Monster'),
('Pepsi', 'Pepsico'),
('Pepsi Max zéro', 'Pepsico');

-- Index pour la table `b`
ALTER TABLE `b`
  ADD PRIMARY KEY (`id_boisson`),
  ADD UNIQUE KEY `uq_boisson_nom` (`boisson`),
  ADD KEY `fk_boisson_marque` (`id_marque`);

-- AUTO_INCREMENT pour la table `b`
ALTER TABLE `b`
  MODIFY `id_boisson` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

-- Contraintes pour la table `b`
ALTER TABLE `b`
  ADD CONSTRAINT `fk_boisson_marque` FOREIGN KEY (`id_marque`) REFERENCES `m` (`id_marque`) ON UPDATE CASCADE;
COMMIT;