--REQUÊTE 3: Afficher le prix moyen des focaccias.
SELECT CONCAT(ROUND(AVG(prix), 2), ' €') 
AS moyenne_2e_dec FROM foccacia;

--RESULTAT ATTENDU : 10,375

--RESULTAT OBTENU : 
CREATE TABLE `foccacia` (
  `id_foccacia` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prix` decimal(5,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Déchargement des données de la table `foccacia`
INSERT INTO `foccacia` (`moyenne_2e_dec`) VALUES
('10.38 €');

-- Index pour la table `foccacia`
ALTER TABLE `foccacia`
  ADD PRIMARY KEY (`id_foccacia`),
  ADD UNIQUE KEY `uq_foccacia_nom` (`nom`);

-- AUTO_INCREMENT pour la table `foccacia`
ALTER TABLE `foccacia`
  MODIFY `id_foccacia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

--Le résultat obtenu est arrondi à l unité supérieur. 