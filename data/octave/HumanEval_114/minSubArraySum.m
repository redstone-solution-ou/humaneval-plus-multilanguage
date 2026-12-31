function minSum = minSubArraySum(nums)
%MINSUBARRAYSUM Minimum sum of any non-empty contiguous subarray.
%   minSum = minSubArraySum(nums) returns the minimum sum of any non-empty
%   subarray (consecutive elements) of nums, a row vector of integers
%   stored as doubles.
%
%   Examples:
%       minSubArraySum([2, 3, 4, 1, 2, 4])   % returns 1
%       minSubArraySum([-1, -2, -3])         % returns -6

    minSum = nums(1);
    current = nums(1);
    for k = 2:numel(nums)
        % Smallest sum of a subarray that ends at position k
        current = min(current + nums(k), nums(k));
        minSum = min(minSum, current);
    end
end
