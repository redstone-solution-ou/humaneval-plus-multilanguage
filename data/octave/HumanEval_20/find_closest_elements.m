function pair = find_closest_elements(numbers)
%FIND_CLOSEST_ELEMENTS Find the two numbers that are closest to each other.
%   PAIR = FIND_CLOSEST_ELEMENTS(NUMBERS) selects, from the row vector
%   NUMBERS (of length at least two), the two elements that are the closest
%   to each other, and returns them in order as the 1-by-2 row vector
%   [smaller, larger].
%
%   Examples:
%       find_closest_elements([1.0, 2.0, 3.0, 4.0, 5.0, 2.2])
%       % returns [2.0, 2.2]
%
%       find_closest_elements([1.0, 2.0, 3.0, 4.0, 5.0, 2.0])
%       % returns [2.0, 2.0]

    n = numel(numbers);
    first = 1;
    second = 2;
    best = abs(numbers(1) - numbers(2));
    for i = 1:n-1
        for j = i+1:n
            distance = abs(numbers(i) - numbers(j));
            if distance < best
                best = distance;
                first = i;
                second = j;
            end
        end
    end
    pair = sort([numbers(first), numbers(second)]);
end
