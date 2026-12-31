function count = max_fill(grid, capacity)
%MAX_FILL Number of times the buckets must be lowered to empty all the wells.
%   count = MAX_FILL(grid, capacity) takes a rectangular grid of wells, given
%   as a numeric matrix of zeros and ones. Each row of the matrix represents
%   a single well, and each 1 in a row represents a single unit of water.
%   Each well has a corresponding bucket that can be used to extract water
%   from it, and all buckets have the same capacity (a positive integer).
%   Your task is to use the buckets to empty the wells.
%   Return the number of times you need to lower the buckets, as a double.
%
%   Example 1:
%       max_fill([0 0 1 0; 0 1 0 0; 1 1 1 1], 1)
%       % returns 6
%
%   Example 2:
%       max_fill([0 0 1 1; 0 0 0 0; 1 1 1 1; 0 1 1 1], 2)
%       % returns 5
%
%   Example 3:
%       max_fill([0 0 0; 0 0 0], 5)
%       % returns 0
%
%   Constraints:
%       * all wells have the same length
%       * 1 <= size(grid, 1) <= 10^2
%       * 1 <= size(grid, 2) <= 10^2
%       * grid(i, j) is 0 or 1
%       * 1 <= capacity <= 10
    count = sum(ceil(sum(grid, 2) / capacity));
end
