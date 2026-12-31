local M = {}

--- You are given a list of two strings; both strings consist of open
--- parentheses '(' or close parentheses ')' only.
--- Your job is to check if it is possible to concatenate the two strings in
--- some order so that the resulting string is good.
--- A string s is considered to be good if and only if all parentheses in s
--- are balanced. For example, the string "(())()" is good, while the string
--- "())" is not.
--- Return "Yes" if there is a way to make a good string, and "No" otherwise.
---
--- Examples:
---   match_parens({"()(", ")"}) == "Yes"
---   match_parens({")", ")"}) == "No"
---
--- @param lst string[] a list of two strings of parentheses
--- @return string # "Yes" or "No"
function M.match_parens(lst)
  error("not implemented")
end

return M
