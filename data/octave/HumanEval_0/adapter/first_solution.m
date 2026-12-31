function result = has_close_elements(numbers, threshold)
%HAS_CLOSE_ELEMENTS Check for two numbers closer than a given threshold.
%   RESULT = HAS_CLOSE_ELEMENTS(NUMBERS, THRESHOLD) returns true if any two
%   elements (at different positions) of the row vector NUMBERS are closer to
%   each other than THRESHOLD, and false otherwise. NUMBERS is a vector of
%   doubles and can be empty, THRESHOLD is a double scalar, and RESULT is a
%   logical scalar.
%
%   Examples:
%       has_close_elements([1.0, 2.0, 3.0], 0.5)
%       % returns false
%       has_close_elements([1.0, 2.8, 3.0, 4.0, 5.0, 2.0], 0.3)
%       % returns true

    % The closest pair is always adjacent in sorted order.
    gaps = diff(sort(numbers(:)));
    result = any(gaps(:) < threshold, 1);
end
