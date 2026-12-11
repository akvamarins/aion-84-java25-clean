-- The active abyss_rank table is missing a field queried by MySQL5AbyssRankDAO.
-- Add it in place so existing characters and ranking rows remain intact.
ALTER TABLE `abyss_rank`
  ADD COLUMN IF NOT EXISTS `top_ranking` int(4) NOT NULL DEFAULT 0 AFTER `rank`;
