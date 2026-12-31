function letters = numerical_letter_grade(grades)
%NUMERICAL_LETTER_GRADE Convert a list of GPAs to letter grades.
%   letters = NUMERICAL_LETTER_GRADE(grades)
%
%   It is the last week of the semester and the teacher has to give the
%   grades to students. The teacher has been making her own algorithm for
%   grading. The only problem is, she has lost the code she used for grading.
%   She has given you a row vector of GPAs for some students and you have to
%   write a function that returns a row cell array of letter grades (char
%   vectors), one for each GPA, using the following table:
%
%            GPA       |    Letter grade
%             4.0                A+
%           > 3.7                A
%           > 3.3                A-
%           > 3.0                B+
%           > 2.7                B
%           > 2.3                B-
%           > 2.0                C+
%           > 1.7                C
%           > 1.3                C-
%           > 1.0                D+
%           > 0.7                D
%           > 0.0                D-
%             0.0                E
%
%   When grades is empty, the result is an empty cell array.
%
%   Example:
%     numerical_letter_grade([4.0, 3, 1.7, 2, 3.5])
%     % returns {'A+', 'B', 'C-', 'C', 'A-'}

    letters = cell(1, numel(grades));
    for k = 1:numel(grades)
        letters{k} = letter_for(grades(k));
    end
end

function letter = letter_for(gpa)
    limits = [3.7, 3.3, 3.0, 2.7, 2.3, 2.0, 1.7, 1.3, 1.0, 0.7, 0.0];
    names = {'A', 'A-', 'B+', 'B', 'B-', 'C+', 'C', 'C-', 'D+', 'D', 'D-'};
    if gpa == 4.0
        letter = 'A+';
        return;
    end
    idx = find(gpa > limits, 1);
    if isempty(idx)
        letter = 'E';
    else
        letter = names{idx};
    end
end
