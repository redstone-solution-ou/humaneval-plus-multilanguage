function sorted = sort_numbers(numbers)
%SORT_NUMBERS Sort number words from smallest to largest.
%   SORTED = SORT_NUMBERS(NUMBERS) takes a char row vector NUMBERS, a
%   space-delimited list of number words from 'zero' to 'nine'.
%   Valid words are 'zero', 'one', 'two', 'three', 'four', 'five', 'six',
%   'seven', 'eight' and 'nine'.
%   Return a char row vector with the words sorted from smallest to largest,
%   separated by single spaces. If NUMBERS is empty, return an empty char
%   array.
%
%   Example:
%       sort_numbers('three one five')
%       % ans = 'one three five'

    names = {'zero', 'one', 'two', 'three', 'four', ...
             'five', 'six', 'seven', 'eight', 'nine'};
    sorted = '';
    if isempty(numbers)
        return;
    end
    words = regexp(numbers, '\S+', 'match');
    if isempty(words)
        return;
    end
    [~, idx] = ismember(words, names);
    sorted = strjoin(names(sort(idx)), ' ');
end
