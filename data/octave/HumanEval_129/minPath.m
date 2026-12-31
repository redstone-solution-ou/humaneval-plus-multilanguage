function path = minPath(grid, k)
%MINPATH Lexicographically smallest path of length k in a grid.
%   path = minPath(grid, k) takes an N-by-N matrix grid (N >= 2) and a
%   positive integer k. Every integer in the range [1, N * N] inclusive
%   appears exactly once in the cells of the grid.
%
%   Find the minimum path of length k in the grid. You can start from any
%   cell, and in each step you can move to any of the neighbor cells, in
%   other words, you can go to cells which share an edge with your current
%   cell.
%   Please note that a path of length k means visiting exactly k cells (not
%   necessarily distinct).
%   You CANNOT go off the grid.
%   A path A (of length k) is considered less than a path B (of length k) if,
%   after making the ordered lists of the values on the cells that A and B go
%   through (let's call them lstA and lstB), lstA is lexicographically less
%   than lstB, in other words, there exists an integer index i (1 <= i <= k)
%   such that lstA(i) < lstB(i) and for any j (1 <= j < i) we have
%   lstA(j) == lstB(j).
%   It is guaranteed that the answer is unique.
%   Return a 1-by-k row vector of the values on the cells that the minimum
%   path goes through, in order.
%
%   Examples:
%
%       minPath([1, 2, 3; 4, 5, 6; 7, 8, 9], 3)   % returns [1, 2, 1]
%
%       minPath([5, 9, 3; 4, 1, 6; 7, 8, 2], 1)   % returns 1

    % The best path starts at 1 and alternates with its smallest neighbor.
    [row, col] = find(grid == 1);
    smallest = smallestNeighbor(grid, row, col);

    path = ones(1, k);
    path(2:2:end) = smallest;
end

function value = smallestNeighbor(grid, row, col)
%SMALLESTNEIGHBOR Minimum value among the cells that share an edge.
    [numRows, numCols] = size(grid);
    offsets = [-1, 0; 1, 0; 0, -1; 0, 1];
    value = Inf;
    for i = 1:size(offsets, 1)
        r = row + offsets(i, 1);
        c = col + offsets(i, 2);
        if r >= 1 && r <= numRows && c >= 1 && c <= numCols
            value = min(value, grid(r, c));
        end
    end
end
