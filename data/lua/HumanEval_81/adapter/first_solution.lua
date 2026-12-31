local M = {}

-- Letter grades with their exclusive lower bounds, from highest to lowest.
local SCALE = {
  { 3.7, "A" },
  { 3.3, "A-" },
  { 3.0, "B+" },
  { 2.7, "B" },
  { 2.3, "B-" },
  { 2.0, "C+" },
  { 1.7, "C" },
  { 1.3, "C-" },
  { 1.0, "D+" },
  { 0.7, "D" },
  { 0.0, "D-" },
}

local function letter_grade(gpa)
  if gpa == 4.0 then
    return "A+"
  end
  for _, entry in ipairs(SCALE) do
    if gpa > entry[1] then
      return entry[2]
    end
  end
  return "E"
end

--- It is the last week of the semester and the teacher has to give the grades
--- to students. The teacher has been making her own algorithm for grading.
--- The only problem is, she has lost the code she used for grading.
--- She has given you a list of GPAs for some students and you have to write
--- a function that returns a list of letter grades using the following table:
---
---          GPA       |    Letter grade
---           4.0                A+
---         > 3.7                A
---         > 3.3                A-
---         > 3.0                B+
---         > 2.7                B
---         > 2.3                B-
---         > 2.0                C+
---         > 1.7                C
---         > 1.3                C-
---         > 1.0                D+
---         > 0.7                D
---         > 0.0                D-
---           0.0                E
---
--- Example:
---   M.numerical_letter_grade({4.0, 3, 1.7, 2, 3.5}) --> {"A+", "B", "C-", "C", "A-"}
---
---@param grades number[] the GPAs of the students
---@return string[] letters the letter grades, in the same order
function M.numerical_letter_grade(grades)
  local letters = {}
  for i, gpa in ipairs(grades) do
    letters[i] = letter_grade(gpa)
  end
  return letters
end

return M
