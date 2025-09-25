-- REQUÊTE 1: Afficher la liste des noms des focaccias par ordre alphabétique croissant.
SELECT nom FROM foccacia ORDER BY "ASC";

--RESULTAT ATTENDU :
--Américaine
--Emmentalaccia
--Gorgonzollacia
--Hawaienne
--Mozaccia
--Paysanne
--Raclaccia
--Tradizione

--RESULTAT OBTENU :
CREATE TABLE `foccacia` (
  `id_foccacia` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prix` decimal(5,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Déchargement des données de la table `foccacia`

INSERT INTO `foccacia` (`nom`) VALUES
('Américaine'),
('Emmentalaccia'),
('Gorgonzollacia'),
('Hawaienne'),
('Mozaccia'),
('Paysanne'),
('Raclaccia'),
('Tradizione');

-- Index pour les tables déchargées

-- Index pour la table `foccacia`

ALTER TABLE `foccacia`
  ADD PRIMARY KEY (`id_foccacia`),
  ADD UNIQUE KEY `uq_foccacia_nom` (`nom`);

-- AUTO_INCREMENT pour les tables déchargées

-- AUTO_INCREMENT pour la table `foccacia`
--
ALTER TABLE `foccacia`
  MODIFY `id_foccacia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;




