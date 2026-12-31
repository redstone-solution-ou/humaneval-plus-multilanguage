function result = total_match(lst1, lst2)
%TOTAL_MATCH Return the list of strings with fewer characters in total.
%   RESULT = TOTAL_MATCH(LST1, LST2) accepts two row cell arrays of char
%   row vectors and returns the one whose strings have, all together, a
%   smaller total number of characters than those of the other one.
%
%   If the two cell arrays have the same number of characters, return the
%   first one, LST1.
%
%   An empty list is the empty cell array cell(1, 0). The strings can hold
%   non-ASCII text: a char array holds the UTF-8 bytes of the string, and a
%   character is a Unicode code point, not a byte or a UTF-16 unit. A code
%   point that takes several bytes counts as one character.
%
%   Examples:
%     total_match({}, {})
%       returns {}
%     total_match({'hi', 'admin'}, {'hI', 'Hi'})
%       returns {'hI', 'Hi'}
%     total_match({'hi', 'admin'}, {'hi', 'hi', 'admin', 'project'})
%       returns {'hi', 'admin'}
%     total_match({'hi', 'admin'}, {'hI', 'hi', 'hi'})
%       returns {'hI', 'hi', 'hi'}
%     total_match({'4'}, {'1', '2', '3', '4', '5'})
%       returns {'4'}
    error('not implemented');
end
