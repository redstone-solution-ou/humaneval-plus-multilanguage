function result = move_one_ball(arr)
%MOVE_ONE_BALL True if right shifts can sort the array.
%   RESULT = MOVE_ONE_BALL(ARR) takes a row vector ARR of N integers
%   arr(1), arr(2), ..., arr(N). The numbers in the array are randomly
%   ordered. Determine if it is possible to get an array sorted in
%   non-decreasing order by performing the following operation on the given
%   array:
%       You are allowed to perform the right shift operation any number of
%       times.
%
%   One right shift operation means shifting all elements of the array by
%   one position in the right direction. The last element of the array is
%   moved to the starting position in the array, i.e. index 1.
%
%   If it is possible to obtain the sorted array by performing the above
%   operation, RESULT is the logical value true, otherwise it is false.
%   If the given array is empty, RESULT is true.
%
%   Note: The given array is guaranteed to have unique elements.
%
%   Examples:
%
%   move_one_ball([3, 4, 5, 1, 2])   % returns true
%   Explanation: By performing 2 right shift operations, non-decreasing
%                order can be achieved for the given array.
%
%   move_one_ball([3, 5, 4, 1, 2])   % returns false
%   Explanation: It is not possible to get non-decreasing order for the
%                given array by performing any number of right shift
%                operations.
    if isempty(arr)
        result = true;
        return;
    end
    % A rotation of a sorted array has at most one descent, cyclically.
    descents = sum(diff([arr, arr(1)]) < 0);
    result = descents <= 1;
end
