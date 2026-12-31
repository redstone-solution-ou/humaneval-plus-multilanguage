function mad = mean_absolute_deviation(numbers)
%MEAN_ABSOLUTE_DEVIATION Mean absolute deviation around the mean.
%   MAD = MEAN_ABSOLUTE_DEVIATION(NUMBERS) returns the Mean Absolute
%   Deviation of the row vector of doubles NUMBERS around the mean of this
%   dataset.
%
%   Mean Absolute Deviation is the average absolute difference between each
%   element and a centerpoint (the mean in this case):
%
%       MAD = average | x - x_mean |
%
%   Example:
%       mean_absolute_deviation([1.0, 2.0, 3.0, 4.0])   % returns 1.0

    n = numel(numbers);
    center = sum(numbers) / n;
    mad = sum(abs(numbers - center)) / n;
end
