function coords = get_row(lst, x)
%GET_ROW Find the coordinates of all occurrences of a value in ragged data.
%   COORDS = GET_ROW(LST, X) searches 2-dimensional data that is similar to
%   a matrix, except that each row may contain a different number of columns.
%   LST is a cell array in which each cell holds one row, as a numeric row
%   vector (possibly empty). X is an integer.
%
%   COORDS is an N-by-2 matrix with one line [row, column] for each element
%   of LST that is equal to X. Rows and columns are counted starting with 0
%   (not 1). When X does not occur in LST, COORDS is zeros(0, 2).
%
%   The coordinates are sorted by row in ascending order, and the coordinates
%   of the same row are sorted by column in descending order.
%
%   Examples:
%     get_row({[1, 2, 3, 4, 5, 6], ...
%              [1, 2, 3, 4, 1, 6], ...
%              [1, 2, 3, 4, 5, 1]}, 1)
%       returns [0, 0; 1, 4; 1, 0; 2, 5; 2, 0]
%     get_row({}, 1)
%       returns zeros(0, 2)
%     get_row({[], [1], [1, 2, 3]}, 3)
%       returns [2, 2]

    coords = zeros(0, 2);
    for i = 1:numel(lst)
        cols = find(lst{i} == x);
        cols = sort(cols(:), 'descend');
        rows = repmat(i - 1, numel(cols), 1);
        coords = [coords; rows, cols - 1];
    end
end
