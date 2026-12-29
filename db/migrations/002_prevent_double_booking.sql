-- Prevent two active or confirmed holds for the same slot.
CREATE UNIQUE INDEX holds_one_live_hold_per_slot
ON holds (slot_id)
WHERE status IN ('active', 'confirmed');
