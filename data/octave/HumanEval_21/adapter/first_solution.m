function scaled = rescale_to_unit(numbers)
%RESCALE_TO_UNIT Rescale a vector linearly to the interval [0, 1].
%   scaled = RESCALE_TO_UNIT(numbers) takes a row vector of doubles (with at
%   least two elements) and applies a linear transform to it, such that the
%   smallest number becomes 0 and the largest becomes 1. The result is a row
%   vector of the same size as numbers.
%
%   Example:
%       rescale_to_unit([1.0, 2.0, 3.0, 4.0, 5.0])
%       % returns [0, 0.25, 0.5, 0.75, 1]

    lowest = min(numbers);
    highest = max(numbers);
    scaled = (numbers - lowest) / (highest - lowest);
end
