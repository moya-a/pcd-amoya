-- ---------------------------------------------------------------------------
-- Series VF / Series VO : profils maison pour sonarr/series (26/12/2026)
-- Base = scoring Dictionarry '2160p Balanced' (côté sonarr), plancher 720p, aucune gate langue
-- (Sonarr 4.0.20 n'expose pas de champ language sur les profils qualité).
-- Bonus +5000 MULTI / Multi-Audio ; VF : 'Not Original or English' remis à 0.
-- ---------------------------------------------------------------------------
-- Series VF
INSERT INTO quality_profiles (name, description, upgrades_allowed, minimum_custom_format_score, upgrade_until_score, upgrade_score_increment) VALUES
('Series VF', 'Profil maison Series VF : scoring 2160p Balanced côté Sonarr, plancher 720p, bonus +5000 si la release annonce une piste FR. Aucune gate langue possible sur Sonarr : c''est une préférence, pas une obligation.', 1, 200000, 1000000, 1);
INSERT INTO quality_groups (quality_profile_name, name) VALUES ('Series VF', '2160p Balanced');
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Series VF', '2160p Balanced', 'Bluray-2160p', 0);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Series VF', '2160p Balanced', 'WEBDL-2160p', 1);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Series VF', '2160p Balanced', 'Bluray-1080p', 2);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Series VF', '2160p Balanced', 'WEBDL-1080p', 3);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Series VF', '2160p Balanced', 'WEBRip-1080p', 4);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Series VF', '2160p Balanced', 'Bluray-720p', 5);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Series VF', '2160p Balanced', 'WEBDL-720p', 6);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Series VF', '2160p Balanced', 'WEBRip-720p', 7);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Series VF', '2160p Balanced', 0, 1, 1);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'Bluray-576p', 1, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'Bluray-480p', 2, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'WEBDL-480p', 3, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'DVD', 4, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'HDTV-1080p', 5, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'HDTV-720p', 6, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'SDTV', 7, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'Remux-2160p', 8, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'WEBRip-2160p', 9, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'HDTV-2160p', 10, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'Remux-1080p', 11, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'WEBRip-480p', 12, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'HDTV-480p', 13, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'BR-DISK', 14, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'CAM', 15, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'DVD-R', 16, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'DVDSCR', 17, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'Raw-HD', 18, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'REGIONAL', 19, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'TELECINE', 20, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'TELESYNC', 21, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'WORKPRINT', 22, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VF', 'Unknown', 23, 0, 0);
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 924000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 924000 FROM custom_formats cf WHERE cf.name = 'HONE Blurays';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 921000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 920000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 920000 FROM custom_formats cf WHERE cf.name = '2160p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 860000 FROM custom_formats cf WHERE cf.name = '1080p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 720000 FROM custom_formats cf WHERE cf.name = 'UHD Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 720000 FROM custom_formats cf WHERE cf.name = 'UHD Bluray (Missing)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 700000 FROM custom_formats cf WHERE cf.name = '1080p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 660000 FROM custom_formats cf WHERE cf.name = '720p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 540000 FROM custom_formats cf WHERE cf.name = '720p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 420000 FROM custom_formats cf WHERE cf.name = '576p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 320000 FROM custom_formats cf WHERE cf.name = '480p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 300000 FROM custom_formats cf WHERE cf.name = '576p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 280000 FROM custom_formats cf WHERE cf.name = '480p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 220000 FROM custom_formats cf WHERE cf.name = 'DVD Remux';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 200000 FROM custom_formats cf WHERE cf.name = 'DVD';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 185000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 184000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 183000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 182000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 181000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 5';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 180000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 6';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 161000 FROM custom_formats cf WHERE cf.name = '1080p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 160000 FROM custom_formats cf WHERE cf.name = '1080p Balanced Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 145000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 144000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 143000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 142000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 141000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 5';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 140000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 6';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 120000 FROM custom_formats cf WHERE cf.name = '720p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 103000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 102000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 101000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 100000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 83000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 82000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 81000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 80000 FROM custom_formats cf WHERE cf.name = '1080p HDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 80000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 61000 FROM custom_formats cf WHERE cf.name = 'DVD Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 60000 FROM custom_formats cf WHERE cf.name = 'DVD Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 42000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 41000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 40000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 40000 FROM custom_formats cf WHERE cf.name = '720p HDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 22000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 21000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 20000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 20000 FROM custom_formats cf WHERE cf.name = 'SDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 10000 FROM custom_formats cf WHERE cf.name = 'SDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 5000 FROM custom_formats cf WHERE cf.name = 'MULTI';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 5000 FROM custom_formats cf WHERE cf.name = 'Multi-Audio';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 3000 FROM custom_formats cf WHERE cf.name = 'ATVP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 3000 FROM custom_formats cf WHERE cf.name = 'NF';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 2000 FROM custom_formats cf WHERE cf.name = 'AMZN';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 2000 FROM custom_formats cf WHERE cf.name = 'ATV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 2000 FROM custom_formats cf WHERE cf.name = 'DSNP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 2000 FROM custom_formats cf WHERE cf.name = 'HMAX';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 2000 FROM custom_formats cf WHERE cf.name = 'MAX';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 1000 FROM custom_formats cf WHERE cf.name = 'Amazon Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 1000 FROM custom_formats cf WHERE cf.name = 'iT';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 100 FROM custom_formats cf WHERE cf.name = 'WEB-DL TV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 80 FROM custom_formats cf WHERE cf.name = 'WEB-DL TV Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 60 FROM custom_formats cf WHERE cf.name = 'WEB-DL TV Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 40 FROM custom_formats cf WHERE cf.name = 'WEB-DL TV Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 10 FROM custom_formats cf WHERE cf.name = 'Season Pack';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 0 FROM custom_formats cf WHERE cf.name = 'DSCP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 0 FROM custom_formats cf WHERE cf.name = 'HBO';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 0 FROM custom_formats cf WHERE cf.name = 'Not Original or English';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', 0 FROM custom_formats cf WHERE cf.name = 'SKST';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', -2000 FROM custom_formats cf WHERE cf.name = 'Netflix Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', -3000 FROM custom_formats cf WHERE cf.name = 'Amazon Channel Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Dual Audio Groups';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Groups (Regular)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Groups (Release Title)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Language Groups';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'Extras';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'German DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'HEVC';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'HEVC (UHD Bluray)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'Release Group (Missing)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VF', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'Upscale';

-- Series VO
INSERT INTO quality_profiles (name, description, upgrades_allowed, minimum_custom_format_score, upgrade_until_score, upgrade_score_increment) VALUES
('Series VO', 'Profil maison Series VO : scoring 2160p Balanced côté Sonarr, plancher 720p, penalise les releases sans langue originale (''Not Original or English'' -999999), bonus +5000 si piste FR présente.', 1, 200000, 1000000, 1);
INSERT INTO quality_groups (quality_profile_name, name) VALUES ('Series VO', '2160p Balanced');
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Series VO', '2160p Balanced', 'Bluray-2160p', 0);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Series VO', '2160p Balanced', 'WEBDL-2160p', 1);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Series VO', '2160p Balanced', 'Bluray-1080p', 2);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Series VO', '2160p Balanced', 'WEBDL-1080p', 3);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Series VO', '2160p Balanced', 'WEBRip-1080p', 4);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Series VO', '2160p Balanced', 'Bluray-720p', 5);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Series VO', '2160p Balanced', 'WEBDL-720p', 6);
INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position) VALUES ('Series VO', '2160p Balanced', 'WEBRip-720p', 7);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_group_name, position, enabled, upgrade_until) VALUES ('Series VO', '2160p Balanced', 0, 1, 1);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'Bluray-576p', 1, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'Bluray-480p', 2, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'WEBDL-480p', 3, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'DVD', 4, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'HDTV-1080p', 5, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'HDTV-720p', 6, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'SDTV', 7, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'Remux-2160p', 8, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'WEBRip-2160p', 9, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'HDTV-2160p', 10, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'Remux-1080p', 11, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'WEBRip-480p', 12, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'HDTV-480p', 13, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'BR-DISK', 14, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'CAM', 15, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'DVD-R', 16, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'DVDSCR', 17, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'Raw-HD', 18, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'REGIONAL', 19, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'TELECINE', 20, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'TELESYNC', 21, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'WORKPRINT', 22, 0, 0);
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, position, enabled, upgrade_until) VALUES ('Series VO', 'Unknown', 23, 0, 0);
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 924000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 924000 FROM custom_formats cf WHERE cf.name = 'HONE Blurays';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 921000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 920000 FROM custom_formats cf WHERE cf.name = '2160p Balanced Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 920000 FROM custom_formats cf WHERE cf.name = '2160p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 860000 FROM custom_formats cf WHERE cf.name = '1080p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 720000 FROM custom_formats cf WHERE cf.name = 'UHD Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 720000 FROM custom_formats cf WHERE cf.name = 'UHD Bluray (Missing)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 700000 FROM custom_formats cf WHERE cf.name = '1080p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 660000 FROM custom_formats cf WHERE cf.name = '720p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 540000 FROM custom_formats cf WHERE cf.name = '720p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 420000 FROM custom_formats cf WHERE cf.name = '576p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 320000 FROM custom_formats cf WHERE cf.name = '480p Bluray';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 300000 FROM custom_formats cf WHERE cf.name = '576p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 280000 FROM custom_formats cf WHERE cf.name = '480p WEB-DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 220000 FROM custom_formats cf WHERE cf.name = 'DVD Remux';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 200000 FROM custom_formats cf WHERE cf.name = 'DVD';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 185000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 184000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 183000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 182000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 181000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 5';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 180000 FROM custom_formats cf WHERE cf.name = '1080p Quality Tier 6';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 161000 FROM custom_formats cf WHERE cf.name = '1080p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 160000 FROM custom_formats cf WHERE cf.name = '1080p Balanced Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 145000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 144000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 143000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 142000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 141000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 5';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 140000 FROM custom_formats cf WHERE cf.name = '720p Quality Tier 6';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 120000 FROM custom_formats cf WHERE cf.name = '720p Balanced Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 103000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 102000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 101000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 100000 FROM custom_formats cf WHERE cf.name = '576p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 83000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 82000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 81000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 80000 FROM custom_formats cf WHERE cf.name = '1080p HDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 80000 FROM custom_formats cf WHERE cf.name = '480p Quality Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 61000 FROM custom_formats cf WHERE cf.name = 'DVD Quality Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 60000 FROM custom_formats cf WHERE cf.name = 'DVD Quality Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 42000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 41000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 40000 FROM custom_formats cf WHERE cf.name = '1080p HDTV Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 40000 FROM custom_formats cf WHERE cf.name = '720p HDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 22000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 21000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 20000 FROM custom_formats cf WHERE cf.name = '720p HDTV Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 20000 FROM custom_formats cf WHERE cf.name = 'SDTV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 10000 FROM custom_formats cf WHERE cf.name = 'SDTV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 5000 FROM custom_formats cf WHERE cf.name = 'MULTI';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 5000 FROM custom_formats cf WHERE cf.name = 'Multi-Audio';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 3000 FROM custom_formats cf WHERE cf.name = 'ATVP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 3000 FROM custom_formats cf WHERE cf.name = 'NF';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 2000 FROM custom_formats cf WHERE cf.name = 'AMZN';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 2000 FROM custom_formats cf WHERE cf.name = 'ATV';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 2000 FROM custom_formats cf WHERE cf.name = 'DSNP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 2000 FROM custom_formats cf WHERE cf.name = 'HMAX';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 2000 FROM custom_formats cf WHERE cf.name = 'MAX';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 1000 FROM custom_formats cf WHERE cf.name = 'Amazon Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 1000 FROM custom_formats cf WHERE cf.name = 'iT';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 100 FROM custom_formats cf WHERE cf.name = 'WEB-DL TV Tier 1';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 80 FROM custom_formats cf WHERE cf.name = 'WEB-DL TV Tier 2';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 60 FROM custom_formats cf WHERE cf.name = 'WEB-DL TV Tier 3';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 40 FROM custom_formats cf WHERE cf.name = 'WEB-DL TV Tier 4';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 10 FROM custom_formats cf WHERE cf.name = 'Season Pack';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 0 FROM custom_formats cf WHERE cf.name = 'DSCP';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 0 FROM custom_formats cf WHERE cf.name = 'HBO';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', 0 FROM custom_formats cf WHERE cf.name = 'SKST';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', -2000 FROM custom_formats cf WHERE cf.name = 'Netflix Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', -3000 FROM custom_formats cf WHERE cf.name = 'Amazon Channel Enhancement';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Dual Audio Groups';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Groups (Regular)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Groups (Release Title)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'Banned Language Groups';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'Extras';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'German DL';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'HEVC';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'HEVC (UHD Bluray)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'Not Original or English';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'Release Group (Missing)';
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Series VO', cf.name, 'sonarr', -999999 FROM custom_formats cf WHERE cf.name = 'Upscale';

