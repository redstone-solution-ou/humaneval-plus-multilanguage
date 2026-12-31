local M = {}

--- You'll be given a string of words, and your task is to count the number
--- of boredoms. A boredom is a sentence that starts with the word "I".
--- Sentences are delimited by '.', '?' or '!'.
---
--- For example:
---
---     is_bored("Hello world") --> 0
---     is_bored("The sky is blue. The sun is shining. I love this weather") --> 1
---
---@param s string
---@return integer
function M.is_bored(s)
  -- The white space around a sentence: ASCII white space (with the
  -- separators 0x1C-0x1F) and the Unicode spaces.
  local space = {
    [0x85] = true, [0xA0] = true, [0x1680] = true, [0x2028] = true, [0x2029] = true,
    [0x202F] = true, [0x205F] = true, [0x3000] = true,
  }
  for code = 0x09, 0x0D do space[code] = true end
  for code = 0x1C, 0x20 do space[code] = true end
  for code = 0x2000, 0x200A do space[code] = true end

  -- Removes the white space at both ends of a sentence.
  local function trim(sentence)
    local chars = {}
    for char in sentence:gmatch("[\0-\x7F\xC2-\xFD][\x80-\xBF]*") do
      chars[#chars + 1] = char
    end
    local function is_space(char)
      local ok, code = pcall(utf8.codepoint, char)
      return ok and space[code] == true
    end
    local first, last = 1, #chars
    while first <= last and is_space(chars[first]) do first = first + 1 end
    while last >= first and is_space(chars[last]) do last = last - 1 end
    return table.concat(chars, "", first, last)
  end

  local count = 0
  -- Each sentence, also an empty one, ends at a delimiter or at the end.
  for sentence in (s .. "."):gmatch("([^.?!]*)[.?!]") do
    -- The word "I" is followed by a space, inside the trimmed sentence.
    if trim(sentence):sub(1, 2) == "I " then
      count = count + 1
    end
  end
  return count
end

return M
