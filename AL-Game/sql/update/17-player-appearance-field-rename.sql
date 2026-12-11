-- Align the legacy player_appearance names with the fields read and written by
-- MySQL5PlayerAppearanceDAO. CHANGE COLUMN preserves all existing values.
-- Apply once to schemas that still contain chin_height and cheek_bones.
ALTER TABLE `player_appearance`
  CHANGE COLUMN `chin_height` `jaw_height` int(11) NOT NULL,
  CHANGE COLUMN `cheek_bones` `chin_jut` int(11) NOT NULL;
