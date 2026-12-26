-- ============================================================================
-- Amoya PCD — profils maison pour la stack arr
--  * Movies/Cartoons VF & VO : scoring Dictionarry v2 (2160p Balanced) + deltas
--  * Animes VO : échelle 2160p > 1080p > 720p, sans gate langue, bonus MULTI
-- Dépend de https://github.com/Dictionarry-Hub/database (custom formats, qualités)
-- ============================================================================

-- Custom formats maison : bonus piste FR (MULTI = FR + langue originale, Multi-Audio = titre)
INSERT INTO custom_formats (name, description) VALUES ('MULTI', 'Piste audio française présente avec la langue originale (fichier multi-pistes)');
INSERT INTO custom_formats (name, description) VALUES ('Multi-Audio', 'Le titre de release annonce plusieurs pistes audio');
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required)
SELECT cf.name, 'French', 'language', 'all', 0, 1 FROM custom_formats cf WHERE cf.name = 'MULTI';
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required)
SELECT cf.name, 'Original', 'language', 'all', 0, 0 FROM custom_formats cf WHERE cf.name = 'MULTI';
INSERT INTO condition_languages (custom_format_name, condition_name, language_name, except_language)
SELECT 'MULTI', 'French', l.name, 0 FROM languages l WHERE l.name = 'French';
INSERT INTO condition_languages (custom_format_name, condition_name, language_name, except_language)
SELECT 'MULTI', 'Original', l.name, 0 FROM languages l WHERE l.name = 'Original';
INSERT INTO regular_expressions (name, pattern, description) VALUES ('Multi Audio', '([Mm]ulti(?:ple)?.*[ ._-]?[Aa]udio?)', 'Multi / Multiple Audio dans le titre');
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required)
SELECT cf.name, 'Multi Audio', 'release_title', 'all', 0, 1 FROM custom_formats cf WHERE cf.name = 'Multi-Audio';
INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name)
SELECT 'Multi-Audio', 'Multi Audio', re.name FROM regular_expressions re WHERE re.name = 'Multi Audio';

-- ---------------------------------------------------------------------------
-- Movies VF : base Dictionarry '2160p Balanced' (radarr), langue French
-- ---------------------------------------------------------------------------
INSERT INTO quality_profiles (name, description, upgrades_allowed, minimum_custom_format_score, upgrade_until_score, upgrade_score_increment) VALUES
('Movies VF', 'Profil maison Movies VF : scoring 2160p Balanced Dictionarry, langue French obligatoire, bonus +5000 si la release porte une piste FR (MULTI/Multi-Audio).', 1, 200000, 1000000, 1);
INSERT INTO quality_groups (quality_profile_name, name) VALUES ('Movies VF', '2160p Balanced');
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VF', '2160p Balanced', 'Bluray-2160p', 0);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VF', '2160p Balanced', 'WEBDL-2160p', 1);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VF', '2160p Balanced', 'Bluray-1080p', 2);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VF', '2160p Balanced', 'WEBDL-1080p', 3);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VF', '2160p Balanced', 'WEBRip-1080p', 4);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VF', '2160p Balanced', 'Bluray-720p', 5);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VF', '2160p Balanced', 'WEBDL-720p', 6);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VF', '2160p Balanced', 'WEBRip-720p', 7);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VF', '2160p Balanced', 'Bluray-576p', 8);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VF', '2160p Balanced', 'Bluray-480p', 9);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VF', '2160p Balanced', 'WEBDL-480p', 10);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VF', '2160p Balanced', 'DVD', 11);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VF', '2160p Balanced', 'HDTV-1080p', 12);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VF', '2160p Balanced', 'HDTV-720p', 13);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VF', '2160p Balanced', 'SDTV', 14);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Movies VF', '2160p Balanced', 0, 1, 1);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VF', 'Remux-2160p', 1, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VF', 'WEBRip-2160p', 2, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VF', 'HDTV-2160p', 3, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VF', 'Remux-1080p', 4, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VF', 'WEBRip-480p', 5, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VF', 'HDTV-480p', 6, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VF', 'BR-DISK', 7, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VF', 'CAM', 8, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VF', 'DVD-R', 9, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VF', 'DVDSCR', 10, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VF', 'Raw-HD', 11, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VF', 'REGIONAL', 12, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VF', 'TELECINE', 13, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VF', 'TELESYNC', 14, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VF', 'WORKPRINT', 15, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VF', 'Unknown', 16, 0, 0);
INSERT INTO quality_profile_languages (quality_profile_name, language_name, type) SELECT 'Movies VF', l.name, 'must' FROM languages l WHERE l.name = 'French';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 922000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 922000 FROM custom_formats cf WHERE cf.name = 'HONE Blurays';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 921000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 920000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 920000 FROM custom_formats cf WHERE cf.name = '2160p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 886000 FROM custom_formats cf WHERE cf.name = '1080p ProRes Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 860000 FROM custom_formats cf WHERE cf.name = '1080p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 720000 FROM custom_formats cf WHERE cf.name = 'UHD Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 720000 FROM custom_formats cf WHERE cf.name = 'UHD Bluray (Missing)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 720000 FROM custom_formats cf WHERE cf.name = 'UHD WEBRip';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 702000 FROM custom_formats cf WHERE cf.name = '1080p WEBRip';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 700000 FROM custom_formats cf WHERE cf.name = '1080p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 686000 FROM custom_formats cf WHERE cf.name = '720p ProRes Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 660000 FROM custom_formats cf WHERE cf.name = '720p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 542000 FROM custom_formats cf WHERE cf.name = '720p WEBRip';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 540000 FROM custom_formats cf WHERE cf.name = '720p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 420000 FROM custom_formats cf WHERE cf.name = '576p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 320000 FROM custom_formats cf WHERE cf.name = '480p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 300000 FROM custom_formats cf WHERE cf.name = '576p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 280000 FROM custom_formats cf WHERE cf.name = '480p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 220000 FROM custom_formats cf WHERE cf.name = 'DVD Remux';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 200000 FROM custom_formats cf WHERE cf.name = 'DVD';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 185000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 184000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 183000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 182000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 181000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 5';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 180000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 6';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 161000 FROM custom_formats cf WHERE cf.name = '1080p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 160000 FROM custom_formats cf WHERE cf.name = '1080p Balanced Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 145000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 144000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 143000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 142000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 141000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 5';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 140000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 6';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 120000 FROM custom_formats cf WHERE cf.name = '720p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 103000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 102000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 101000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 100000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 83000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 82000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 81000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 80000 FROM custom_formats cf WHERE cf.name = '1080p HDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 80000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 61000 FROM custom_formats cf WHERE cf.name = 'DVD Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 60000 FROM custom_formats cf WHERE cf.name = 'DVD Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 42000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 41000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 40000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 40000 FROM custom_formats cf WHERE cf.name = '720p HDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 22000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 21000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 20000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 20000 FROM custom_formats cf WHERE cf.name = 'SDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 10000 FROM custom_formats cf WHERE cf.name = 'SDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 7000 FROM custom_formats cf WHERE cf.name = 'MA';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 5000 FROM custom_formats cf WHERE cf.name = 'MULTI';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 5000 FROM custom_formats cf WHERE cf.name = 'Multi-Audio';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 3000 FROM custom_formats cf WHERE cf.name = 'iT';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'ATV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'ATVP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'Amazon Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'DSNP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'HMAX';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'MAX';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'AMZN';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'Extended Edition';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'IMAX Enhanced';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'NF';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'Special Edition';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 100 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 80 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 60 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 40 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 20 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 5';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'CRIT';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'DSCP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'HBO';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'IMF';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'Not Original or English';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'SDR';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'SKST';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -2000 FROM custom_formats cf WHERE cf.name = 'iTunes Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -3000 FROM custom_formats cf WHERE cf.name = 'Movies Anywhere Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = '3D';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'B&W';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'BCORE';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Dual Audio Groups';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Groups (Regular)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Groups (Release Title)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Language Groups';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'CAM';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Extras';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Full Disc (Quality Match)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'German DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'HEVC';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'HEVC (UHD Bluray)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Release Group (Missing)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Sing Along';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Upscale';

-- ---------------------------------------------------------------------------
-- Movies VO : base Dictionarry '2160p Balanced' (radarr), langue Original
-- ---------------------------------------------------------------------------
INSERT INTO quality_profiles (name, description, upgrades_allowed, minimum_custom_format_score, upgrade_until_score, upgrade_score_increment) VALUES
('Movies VO', 'Profil maison Movies VO : scoring 2160p Balanced Dictionarry, langue Original obligatoire, bonus +5000 si la release porte une piste FR (MULTI/Multi-Audio).', 1, 200000, 1000000, 1);
INSERT INTO quality_groups (quality_profile_name, name) VALUES ('Movies VO', '2160p Balanced');
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VO', '2160p Balanced', 'Bluray-2160p', 0);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VO', '2160p Balanced', 'WEBDL-2160p', 1);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VO', '2160p Balanced', 'Bluray-1080p', 2);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VO', '2160p Balanced', 'WEBDL-1080p', 3);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VO', '2160p Balanced', 'WEBRip-1080p', 4);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VO', '2160p Balanced', 'Bluray-720p', 5);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VO', '2160p Balanced', 'WEBDL-720p', 6);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VO', '2160p Balanced', 'WEBRip-720p', 7);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VO', '2160p Balanced', 'Bluray-576p', 8);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VO', '2160p Balanced', 'Bluray-480p', 9);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VO', '2160p Balanced', 'WEBDL-480p', 10);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VO', '2160p Balanced', 'DVD', 11);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VO', '2160p Balanced', 'HDTV-1080p', 12);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VO', '2160p Balanced', 'HDTV-720p', 13);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Movies VO', '2160p Balanced', 'SDTV', 14);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Movies VO', '2160p Balanced', 0, 1, 1);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VO', 'Remux-2160p', 1, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VO', 'WEBRip-2160p', 2, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VO', 'HDTV-2160p', 3, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VO', 'Remux-1080p', 4, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VO', 'WEBRip-480p', 5, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VO', 'HDTV-480p', 6, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VO', 'BR-DISK', 7, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VO', 'CAM', 8, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VO', 'DVD-R', 9, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VO', 'DVDSCR', 10, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VO', 'Raw-HD', 11, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VO', 'REGIONAL', 12, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VO', 'TELECINE', 13, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VO', 'TELESYNC', 14, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VO', 'WORKPRINT', 15, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Movies VO', 'Unknown', 16, 0, 0);
INSERT INTO quality_profile_languages (quality_profile_name, language_name, type) SELECT 'Movies VO', l.name, 'must' FROM languages l WHERE l.name = 'Original';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 922000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 922000 FROM custom_formats cf WHERE cf.name = 'HONE Blurays';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 921000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 920000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 920000 FROM custom_formats cf WHERE cf.name = '2160p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 886000 FROM custom_formats cf WHERE cf.name = '1080p ProRes Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 860000 FROM custom_formats cf WHERE cf.name = '1080p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 720000 FROM custom_formats cf WHERE cf.name = 'UHD Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 720000 FROM custom_formats cf WHERE cf.name = 'UHD Bluray (Missing)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 720000 FROM custom_formats cf WHERE cf.name = 'UHD WEBRip';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 702000 FROM custom_formats cf WHERE cf.name = '1080p WEBRip';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 700000 FROM custom_formats cf WHERE cf.name = '1080p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 686000 FROM custom_formats cf WHERE cf.name = '720p ProRes Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 660000 FROM custom_formats cf WHERE cf.name = '720p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 542000 FROM custom_formats cf WHERE cf.name = '720p WEBRip';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 540000 FROM custom_formats cf WHERE cf.name = '720p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 420000 FROM custom_formats cf WHERE cf.name = '576p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 320000 FROM custom_formats cf WHERE cf.name = '480p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 300000 FROM custom_formats cf WHERE cf.name = '576p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 280000 FROM custom_formats cf WHERE cf.name = '480p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 220000 FROM custom_formats cf WHERE cf.name = 'DVD Remux';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 200000 FROM custom_formats cf WHERE cf.name = 'DVD';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 185000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 184000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 183000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 182000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 181000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 5';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 180000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 6';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 161000 FROM custom_formats cf WHERE cf.name = '1080p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 160000 FROM custom_formats cf WHERE cf.name = '1080p Balanced Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 145000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 144000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 143000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 142000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 141000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 5';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 140000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 6';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 120000 FROM custom_formats cf WHERE cf.name = '720p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 103000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 102000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 101000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 100000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 83000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 82000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 81000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 80000 FROM custom_formats cf WHERE cf.name = '1080p HDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 80000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 61000 FROM custom_formats cf WHERE cf.name = 'DVD Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 60000 FROM custom_formats cf WHERE cf.name = 'DVD Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 42000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 41000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 40000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 40000 FROM custom_formats cf WHERE cf.name = '720p HDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 22000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 21000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 20000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 20000 FROM custom_formats cf WHERE cf.name = 'SDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 10000 FROM custom_formats cf WHERE cf.name = 'SDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 7000 FROM custom_formats cf WHERE cf.name = 'MA';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 5000 FROM custom_formats cf WHERE cf.name = 'MULTI';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 5000 FROM custom_formats cf WHERE cf.name = 'Multi-Audio';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 3000 FROM custom_formats cf WHERE cf.name = 'iT';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'ATV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'ATVP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'Amazon Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'DSNP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'HMAX';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'MAX';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'AMZN';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'Extended Edition';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'IMAX Enhanced';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'NF';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'Special Edition';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 100 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 80 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 60 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 40 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 20 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 5';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'CRIT';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'DSCP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'HBO';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'IMF';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'SDR';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'SKST';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -2000 FROM custom_formats cf WHERE cf.name = 'iTunes Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -3000 FROM custom_formats cf WHERE cf.name = 'Movies Anywhere Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = '3D';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'B&W';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'BCORE';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Dual Audio Groups';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Groups (Regular)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Groups (Release Title)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Language Groups';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'CAM';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Extras';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Full Disc (Quality Match)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'German DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'HEVC';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'HEVC (UHD Bluray)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Not Original or English';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Release Group (Missing)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Sing Along';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Upscale';

-- ---------------------------------------------------------------------------
-- Cartoons VF : base Dictionarry '2160p Balanced' (radarr), langue French
-- ---------------------------------------------------------------------------
INSERT INTO quality_profiles (name, description, upgrades_allowed, minimum_custom_format_score, upgrade_until_score, upgrade_score_increment) VALUES
('Cartoons VF', 'Profil maison Cartoons VF : scoring 2160p Balanced Dictionarry, langue French obligatoire, bonus +5000 si la release porte une piste FR (MULTI/Multi-Audio).', 1, 200000, 1000000, 1);
INSERT INTO quality_groups (quality_profile_name, name) VALUES ('Cartoons VF', '2160p Balanced');
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VF', '2160p Balanced', 'Bluray-2160p', 0);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VF', '2160p Balanced', 'WEBDL-2160p', 1);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VF', '2160p Balanced', 'Bluray-1080p', 2);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VF', '2160p Balanced', 'WEBDL-1080p', 3);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VF', '2160p Balanced', 'WEBRip-1080p', 4);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VF', '2160p Balanced', 'Bluray-720p', 5);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VF', '2160p Balanced', 'WEBDL-720p', 6);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VF', '2160p Balanced', 'WEBRip-720p', 7);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VF', '2160p Balanced', 'Bluray-576p', 8);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VF', '2160p Balanced', 'Bluray-480p', 9);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VF', '2160p Balanced', 'WEBDL-480p', 10);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VF', '2160p Balanced', 'DVD', 11);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VF', '2160p Balanced', 'HDTV-1080p', 12);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VF', '2160p Balanced', 'HDTV-720p', 13);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VF', '2160p Balanced', 'SDTV', 14);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', '2160p Balanced', 0, 1, 1);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', 'Remux-2160p', 1, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', 'WEBRip-2160p', 2, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', 'HDTV-2160p', 3, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', 'Remux-1080p', 4, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', 'WEBRip-480p', 5, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', 'HDTV-480p', 6, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', 'BR-DISK', 7, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', 'CAM', 8, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', 'DVD-R', 9, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', 'DVDSCR', 10, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', 'Raw-HD', 11, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', 'REGIONAL', 12, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', 'TELECINE', 13, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', 'TELESYNC', 14, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', 'WORKPRINT', 15, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VF', 'Unknown', 16, 0, 0);
INSERT INTO quality_profile_languages (quality_profile_name, language_name, type) SELECT 'Cartoons VF', l.name, 'must' FROM languages l WHERE l.name = 'French';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 922000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 922000 FROM custom_formats cf WHERE cf.name = 'HONE Blurays';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 921000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 920000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 920000 FROM custom_formats cf WHERE cf.name = '2160p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 886000 FROM custom_formats cf WHERE cf.name = '1080p ProRes Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 860000 FROM custom_formats cf WHERE cf.name = '1080p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 720000 FROM custom_formats cf WHERE cf.name = 'UHD Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 720000 FROM custom_formats cf WHERE cf.name = 'UHD Bluray (Missing)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 720000 FROM custom_formats cf WHERE cf.name = 'UHD WEBRip';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 702000 FROM custom_formats cf WHERE cf.name = '1080p WEBRip';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 700000 FROM custom_formats cf WHERE cf.name = '1080p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 686000 FROM custom_formats cf WHERE cf.name = '720p ProRes Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 660000 FROM custom_formats cf WHERE cf.name = '720p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 542000 FROM custom_formats cf WHERE cf.name = '720p WEBRip';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 540000 FROM custom_formats cf WHERE cf.name = '720p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 420000 FROM custom_formats cf WHERE cf.name = '576p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 320000 FROM custom_formats cf WHERE cf.name = '480p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 300000 FROM custom_formats cf WHERE cf.name = '576p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 280000 FROM custom_formats cf WHERE cf.name = '480p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 220000 FROM custom_formats cf WHERE cf.name = 'DVD Remux';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 200000 FROM custom_formats cf WHERE cf.name = 'DVD';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 185000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 184000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 183000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 182000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 181000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 5';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 180000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 6';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 161000 FROM custom_formats cf WHERE cf.name = '1080p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 160000 FROM custom_formats cf WHERE cf.name = '1080p Balanced Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 145000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 144000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 143000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 142000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 141000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 5';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 140000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 6';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 120000 FROM custom_formats cf WHERE cf.name = '720p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 103000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 102000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 101000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 100000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 83000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 82000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 81000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 80000 FROM custom_formats cf WHERE cf.name = '1080p HDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 80000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 61000 FROM custom_formats cf WHERE cf.name = 'DVD Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 60000 FROM custom_formats cf WHERE cf.name = 'DVD Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 42000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 41000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 40000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 40000 FROM custom_formats cf WHERE cf.name = '720p HDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 22000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 21000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 20000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 20000 FROM custom_formats cf WHERE cf.name = 'SDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 10000 FROM custom_formats cf WHERE cf.name = 'SDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 7000 FROM custom_formats cf WHERE cf.name = 'MA';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 5000 FROM custom_formats cf WHERE cf.name = 'MULTI';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 5000 FROM custom_formats cf WHERE cf.name = 'Multi-Audio';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 3000 FROM custom_formats cf WHERE cf.name = 'iT';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'ATV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'ATVP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'Amazon Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'DSNP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'HMAX';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'MAX';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'AMZN';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'Extended Edition';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'IMAX Enhanced';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'NF';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'Special Edition';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 100 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 80 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 60 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 40 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 20 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 5';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'CRIT';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'DSCP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'HBO';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'IMF';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'Not Original or English';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'SDR';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'SKST';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -2000 FROM custom_formats cf WHERE cf.name = 'iTunes Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -3000 FROM custom_formats cf WHERE cf.name = 'Movies Anywhere Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = '3D';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'B&W';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'BCORE';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Dual Audio Groups';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Groups (Regular)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Groups (Release Title)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Language Groups';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'CAM';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Extras';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Full Disc (Quality Match)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'German DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'HEVC';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'HEVC (UHD Bluray)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Release Group (Missing)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Sing Along';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VF', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Upscale';

-- ---------------------------------------------------------------------------
-- Cartoons VO : base Dictionarry '2160p Balanced' (radarr), langue Original
-- ---------------------------------------------------------------------------
INSERT INTO quality_profiles (name, description, upgrades_allowed, minimum_custom_format_score, upgrade_until_score, upgrade_score_increment) VALUES
('Cartoons VO', 'Profil maison Cartoons VO : scoring 2160p Balanced Dictionarry, langue Original obligatoire, bonus +5000 si la release porte une piste FR (MULTI/Multi-Audio).', 1, 200000, 1000000, 1);
INSERT INTO quality_groups (quality_profile_name, name) VALUES ('Cartoons VO', '2160p Balanced');
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VO', '2160p Balanced', 'Bluray-2160p', 0);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VO', '2160p Balanced', 'WEBDL-2160p', 1);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VO', '2160p Balanced', 'Bluray-1080p', 2);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VO', '2160p Balanced', 'WEBDL-1080p', 3);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VO', '2160p Balanced', 'WEBRip-1080p', 4);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VO', '2160p Balanced', 'Bluray-720p', 5);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VO', '2160p Balanced', 'WEBDL-720p', 6);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VO', '2160p Balanced', 'WEBRip-720p', 7);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VO', '2160p Balanced', 'Bluray-576p', 8);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VO', '2160p Balanced', 'Bluray-480p', 9);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VO', '2160p Balanced', 'WEBDL-480p', 10);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VO', '2160p Balanced', 'DVD', 11);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VO', '2160p Balanced', 'HDTV-1080p', 12);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VO', '2160p Balanced', 'HDTV-720p', 13);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Cartoons VO', '2160p Balanced', 'SDTV', 14);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', '2160p Balanced', 0, 1, 1);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', 'Remux-2160p', 1, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', 'WEBRip-2160p', 2, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', 'HDTV-2160p', 3, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', 'Remux-1080p', 4, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', 'WEBRip-480p', 5, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', 'HDTV-480p', 6, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', 'BR-DISK', 7, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', 'CAM', 8, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', 'DVD-R', 9, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', 'DVDSCR', 10, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', 'Raw-HD', 11, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', 'REGIONAL', 12, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', 'TELECINE', 13, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', 'TELESYNC', 14, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', 'WORKPRINT', 15, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Cartoons VO', 'Unknown', 16, 0, 0);
INSERT INTO quality_profile_languages (quality_profile_name, language_name, type) SELECT 'Cartoons VO', l.name, 'must' FROM languages l WHERE l.name = 'Original';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 922000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 922000 FROM custom_formats cf WHERE cf.name = 'HONE Blurays';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 921000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 920000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 920000 FROM custom_formats cf WHERE cf.name = '2160p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 886000 FROM custom_formats cf WHERE cf.name = '1080p ProRes Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 860000 FROM custom_formats cf WHERE cf.name = '1080p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 720000 FROM custom_formats cf WHERE cf.name = 'UHD Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 720000 FROM custom_formats cf WHERE cf.name = 'UHD Bluray (Missing)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 720000 FROM custom_formats cf WHERE cf.name = 'UHD WEBRip';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 702000 FROM custom_formats cf WHERE cf.name = '1080p WEBRip';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 700000 FROM custom_formats cf WHERE cf.name = '1080p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 686000 FROM custom_formats cf WHERE cf.name = '720p ProRes Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 660000 FROM custom_formats cf WHERE cf.name = '720p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 542000 FROM custom_formats cf WHERE cf.name = '720p WEBRip';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 540000 FROM custom_formats cf WHERE cf.name = '720p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 420000 FROM custom_formats cf WHERE cf.name = '576p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 320000 FROM custom_formats cf WHERE cf.name = '480p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 300000 FROM custom_formats cf WHERE cf.name = '576p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 280000 FROM custom_formats cf WHERE cf.name = '480p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 220000 FROM custom_formats cf WHERE cf.name = 'DVD Remux';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 200000 FROM custom_formats cf WHERE cf.name = 'DVD';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 185000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 184000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 183000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 182000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 181000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 5';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 180000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 6';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 161000 FROM custom_formats cf WHERE cf.name = '1080p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 160000 FROM custom_formats cf WHERE cf.name = '1080p Balanced Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 145000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 144000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 143000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 142000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 141000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 5';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 140000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 6';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 120000 FROM custom_formats cf WHERE cf.name = '720p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 103000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 102000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 101000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 100000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 83000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 82000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 81000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 80000 FROM custom_formats cf WHERE cf.name = '1080p HDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 80000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 61000 FROM custom_formats cf WHERE cf.name = 'DVD Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 60000 FROM custom_formats cf WHERE cf.name = 'DVD Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 42000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 41000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 40000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 40000 FROM custom_formats cf WHERE cf.name = '720p HDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 22000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 21000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 20000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 20000 FROM custom_formats cf WHERE cf.name = 'SDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 10000 FROM custom_formats cf WHERE cf.name = 'SDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 7000 FROM custom_formats cf WHERE cf.name = 'MA';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 5000 FROM custom_formats cf WHERE cf.name = 'MULTI';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 5000 FROM custom_formats cf WHERE cf.name = 'Multi-Audio';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 3000 FROM custom_formats cf WHERE cf.name = 'iT';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'ATV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'ATVP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'Amazon Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'DSNP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'HMAX';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 2000 FROM custom_formats cf WHERE cf.name = 'MAX';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'AMZN';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'Extended Edition';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'IMAX Enhanced';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'NF';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 1000 FROM custom_formats cf WHERE cf.name = 'Special Edition';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 100 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 80 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 60 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 40 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 20 FROM custom_formats cf WHERE cf.name = 'WEB-DL MoVie Tier 5';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'CRIT';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'DSCP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'HBO';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'IMF';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'SDR';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', 0 FROM custom_formats cf WHERE cf.name = 'SKST';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -2000 FROM custom_formats cf WHERE cf.name = 'iTunes Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -3000 FROM custom_formats cf WHERE cf.name = 'Movies Anywhere Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = '3D';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'B&W';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'BCORE';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Dual Audio Groups';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Groups (Regular)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Groups (Release Title)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Language Groups';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'CAM';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Extras';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Full Disc (Quality Match)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'German DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'HEVC';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'HEVC (UHD Bluray)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Not Original or English';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Release Group (Missing)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Sing Along';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Cartoons VO', cf.name, 'radarr', -999999 FROM custom_formats cf WHERE cf.name = 'Upscale';

-- ---------------------------------------------------------------------------
-- Animes VO : échelle 2160p > 1080p > 720p (480p/HDTV coupés), aucune gate langue
-- ---------------------------------------------------------------------------
INSERT INTO quality_profiles (name, description, upgrades_allowed, minimum_custom_format_score, upgrade_until_score, upgrade_score_increment) VALUES
('Animes VO', 'Profil maison Sonarr animes : VO par défaut (aucune gate langue), 2160p puis 1080p puis 720p, bonus +1000 si la release annonce une piste FR (MULTI/Multi-Audio).', 1, 0, 0, 1);
INSERT INTO quality_groups (quality_profile_name, name) VALUES ('Animes VO', 'WEB 480p');
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Animes VO', 'WEB 480p', 'WEBRip-480p', 0);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Animes VO', 'WEB 480p', 'WEBDL-480p', 1);
INSERT INTO quality_groups (quality_profile_name, name) VALUES ('Animes VO', 'WEB 720p');
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Animes VO', 'WEB 720p', 'WEBRip-720p', 0);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Animes VO', 'WEB 720p', 'WEBDL-720p', 1);
INSERT INTO quality_groups (quality_profile_name, name) VALUES ('Animes VO', 'WEB 1080p');
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Animes VO', 'WEB 1080p', 'WEBRip-1080p', 0);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Animes VO', 'WEB 1080p', 'WEBDL-1080p', 1);
INSERT INTO quality_groups (quality_profile_name, name) VALUES ('Animes VO', 'WEB 2160p');
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Animes VO', 'WEB 2160p', 'WEBRip-2160p', 0);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Animes VO', 'WEB 2160p', 'WEBDL-2160p', 1);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'Remux-2160p', 0, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'Bluray-2160p', 1, 1, 1);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'WEB 2160p', 2, 1, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'HDTV-2160p', 3, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'Remux-1080p', 4, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'Bluray-1080p', 5, 1, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'WEB 1080p', 6, 1, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'Bluray-720p', 7, 1, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'WEB 720p', 8, 1, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'Raw-HD', 9, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'HDTV-1080p', 10, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'HDTV-720p', 11, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'Bluray-576p', 12, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'Bluray-480p', 13, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'DVD', 14, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'WEB 480p', 15, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'SDTV', 16, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Animes VO', 'Unknown', 17, 0, 0);
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Animes VO', cf.name, 'sonarr', 1000 FROM custom_formats cf WHERE cf.name = 'MULTI';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Animes VO', cf.name, 'sonarr', 1000 FROM custom_formats cf WHERE cf.name = 'Multi-Audio';

