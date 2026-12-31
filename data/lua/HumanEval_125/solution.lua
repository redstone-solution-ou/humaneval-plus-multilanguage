local M = {}

-- The white space that separates words: ASCII white space (with the
-- separators 0x1C-0x1F) and the Unicode spaces.
local SPACE = {
  [0x85] = true, [0xA0] = true, [0x1680] = true, [0x2028] = true, [0x2029] = true,
  [0x202F] = true, [0x205F] = true, [0x3000] = true,
}
for code = 0x09, 0x0D do SPACE[code] = true end
for code = 0x1C, 0x20 do SPACE[code] = true end
for code = 0x2000, 0x200A do SPACE[code] = true end

-- Returns the words of `txt` between runs of white space, without empty words.
local function split_whitespace(txt)
  local words, current = {}, {}
  for char in txt:gmatch("[\0-\x7F\xC2-\xFD][\x80-\xBF]*") do
    local ok, code = pcall(utf8.codepoint, char)
    if ok and SPACE[code] then
      if #current > 0 then
        words[#words + 1] = table.concat(current)
        current = {}
      end
    else
      current[#current + 1] = char
    end
  end
  if #current > 0 then
    words[#words + 1] = table.concat(current)
  end
  return words
end

-- Returns the words of `txt` between commas, without empty words.
local function split_commas(txt)
  local words = {}
  for word in txt:gmatch("[^,]+") do
    words[#words + 1] = word
  end
  return words
end

--- Given a string of words, return a list of words split on whitespace, if no whitespaces exists in the text you
--- should split on commas ',' if no commas exists you should return the number of lower-case letters with odd order in the
--- alphabet, ord('a') = 0, ord('b') = 1, ... ord('z') = 25
---
--- Examples
---
---     split_words("Hello world!")  --> {"Hello", "world!"}
---     split_words("Hello,world!")  --> {"Hello", "world!"}
---     split_words("abcdef")        --> 3
---
---@param txt string
---@return string[]|integer
function M.split_words(txt)
  if txt:find("[ \n\r\t]") then
    return split_whitespace(txt)
  end
  if txt:find(",", 1, true) then
    return split_commas(txt)
  end
  local _, count = txt:gsub("[bdfhjlnprtvxz]", "")
  return count
end

return M
