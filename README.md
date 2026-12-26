# Amoya Database (PCD)

Profils maison pour la stack arr, en dépendance de la base Dictionarry :

| Profil | Instance | Langue | Échelle | Deltas |
|---|---|---|---|---|
| `Movies VF` | Radarr films | French (must) | 2160p Balanced (4K → 1080p → 720p) | `Not Original or English` = 0, MULTI/Multi-Audio +5000 |
| `Movies VO` | Radarr films | Original (must) | idem | MULTI/Multi-Audio +5000 |
| `Cartoons VF` | Radarr cartoons | French (must) | idem | idem Movies VF |
| `Cartoons VO` | Radarr cartoons | Original (must) | idem | idem Movies VO |
| `Animes VO` | Sonarr animes | aucune | 2160p > 1080p > 720p (480p/HDTV off) | MULTI/Multi-Audio +1000 |
