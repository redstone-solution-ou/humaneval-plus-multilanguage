local M = {}

--- Parses a string of musical notes in a special ASCII format.
--
-- The notes are separated by spaces. The result is a sequence with the number
-- of beats that each note lasts, in order.
--
-- Here is the legend:
--   "o"  - whole note, lasts four beats
--   "o|" - half note, lasts two beats
--   ".|" - quarter note, lasts one beat
--
-- Example:
--   M.parse_music("o o| .| o| o| .| .| .| .| o o")
--   --> {4, 2, 1, 2, 2, 1, 1, 1, 1, 4, 4}
--
---@param music_string string the notes, separated by spaces
---@return integer[] beats the number of beats of each note
function M.parse_music(music_string)
  error("not implemented")
end

return M
