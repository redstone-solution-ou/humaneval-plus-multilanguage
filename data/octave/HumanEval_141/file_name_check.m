function result = file_name_check(file_name)
%FILE_NAME_CHECK Check whether a string is a valid file name.
%   RESULT = FILE_NAME_CHECK(FILE_NAME) takes a char row vector that
%   represents a file's name, and returns the char row vector 'Yes' if the
%   file's name is valid, and 'No' otherwise.
%
%   A file's name is considered to be valid if and only if all the
%   following conditions are met:
%   - There should not be more than three digits ('0'-'9') in the file's
%     name.
%   - The file's name contains exactly one dot '.'.
%   - The substring before the dot should not be empty, and it starts with
%     a letter from the Latin alphabet ('a'-'z' and 'A'-'Z').
%   - The substring after the dot should be one of these: 'txt', 'exe',
%     'dll'.
%
%   FILE_NAME may contain non-ASCII text. It is stored as UTF-8 bytes, and
%   a character of the problem is a Unicode code point, not a byte or a
%   UTF-16 unit.
%
%   Examples:
%     file_name_check('example.txt')   % => 'Yes'
%     file_name_check('1example.dll')  % => 'No' (the name should start
%                                      %    with a Latin alphabet letter)

    result = 'No';

    % All the characters that matter are ASCII, and the bytes of a
    % non-ASCII code point in UTF-8 are never ASCII bytes.
    if sum(file_name >= '0' & file_name <= '9') > 3
        return;
    end

    dot = find(file_name == '.');
    if numel(dot) ~= 1 || dot == 1
        return;
    end

    % Only the ASCII letters 'a'-'z' and 'A'-'Z' are letters of the name.
    first = file_name(1);
    if ~((first >= 'a' && first <= 'z') || (first >= 'A' && first <= 'Z'))
        return;
    end

    extension = file_name(dot + 1:end);
    if any(strcmp(extension, {'txt', 'exe', 'dll'}))
        result = 'Yes';
    end
end
