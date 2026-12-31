local M = {}

--- Returns the MD5 hash of the string `text` (of its bytes), as a string of
--- 32 lowercase hexadecimal digits.
--- If `text` is an empty string, returns nil.
---
--- Example:
---   M.string_to_md5("Hello world") == "3e25960a79dbc69b674cd4ec67a72c62"
---
---@param text string
---@return string|nil
function M.string_to_md5(text)
  error("not implemented")
end

return M
