function result = remove_duplicates(numbers)
%REMOVE_DUPLICATES Remove all elements that occur more than once.
%   RESULT = REMOVE_DUPLICATES(NUMBERS) takes a row vector of integers and
%   returns a row vector of the elements that occur exactly once in NUMBERS.
%   The order of the elements left is the same as in the input. When no
%   element is left, RESULT is empty (zeros(1, 0)).
%
%   Example:
%       remove_duplicates([1, 2, 3, 2, 4])
%       % returns [1, 3, 4]

    keep = false(1, numel(numbers));
    for i = 1:numel(numbers)
        keep(i) = sum(numbers == numbers(i)) == 1;
    end
    result = reshape(numbers(keep), 1, []);
end
