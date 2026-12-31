function valid = valid_date(date)
%VALID_DATE Validate a date string.
%   valid = VALID_DATE(date) returns true if the char row vector date is a
%   valid date, and false otherwise.
%
%   The date is valid if all of the following rules are satisfied:
%   1. The date string is not empty.
%   2. The number of days is not less than 1 or higher than 31 for months
%      1, 3, 5, 7, 8, 10, 12. The number of days is not less than 1 or
%      higher than 30 for months 4, 6, 9, 11. The number of days is not
%      less than 1 or higher than 29 for month 2.
%   3. The month is not less than 1 or higher than 12.
%   4. The date is in the format: mm-dd-yyyy
%
%   Examples:
%       valid_date('03-11-2000')  % returns true
%       valid_date('15-01-2012')  % returns false
%       valid_date('04-0-2040')   % returns false
%       valid_date('06-04-2020')  % returns true
%       valid_date('06/04/2020')  % returns false

    valid = false;

    % The length check also rejects the empty string and a trailing newline.
    if numel(date) ~= 10
        return;
    end
    if isempty(regexp(date, '^[0-9]{2}-[0-9]{2}-[0-9]{4}$', 'once'))
        return;
    end

    month = str2double(date(1:2));
    day = str2double(date(4:5));
    if month < 1 || month > 12
        return;
    end

    max_days = [31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
    valid = day >= 1 && day <= max_days(month);
end
