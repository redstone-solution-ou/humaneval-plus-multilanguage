local M = {}

--- Splits a string into its top-level groups of balanced parentheses.
--
-- The input contains multiple groups of nested parentheses. Each group is
-- balanced (every open parenthesis is properly closed), and the groups are not
-- nested within each other. Return the groups as separate strings, in order.
-- Ignore any spaces in the input string.
--
-- Example:
--   separate_paren_groups("( ) (( )) (( )( ))")
--   --> {"()", "(())", "(()())"}
--
-- @param paren_string string: the groups of parentheses
-- @return table: a sequence of strings, one for each group
function M.separate_paren_groups(paren_string)
  error("not implemented")
end

return M
