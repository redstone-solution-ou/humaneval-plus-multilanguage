function result = odd_count(lst)
%ODD_COUNT Describe the number of odd digits in each string.
%   RESULT = ODD_COUNT(LST) takes a cell array LST of char row vectors, where
%   each one consists of only digits, and returns a row cell array of char row
%   vectors with one element for each element of LST.
%   Element i of RESULT is the text
%   'the number of odd elements in the string i of the input.'
%   where all the i's are replaced by the number of odd digits in the i'th
%   string of LST. If LST is empty, RESULT is an empty cell array.
%
%   Examples:
%     odd_count({'1234567'})
%     % returns {'the number of odd elements 4n the str4ng 4 of the 4nput.'}
%
%     odd_count({'3', '11111111'})
%     % returns {'the number of odd elements 1n the str1ng 1 of the 1nput.', ...
%     %          'the number of odd elements 8n the str8ng 8 of the 8nput.'}

    template = 'the number of odd elements in the string i of the input.';
    result = cell(1, numel(lst));
    for k = 1:numel(lst)
        n = sum(ismember(lst{k}, '13579'));
        result{k} = strrep(template, 'i', sprintf('%d', n));
    end
end
