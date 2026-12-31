function u = unique(v)
%UNIQUE Return the sorted unique elements of a vector.
%   u = UNIQUE(v) returns a row vector with the distinct elements of the
%   row vector of doubles v, in ascending order. If v is empty, u is empty.
%
%   This file shadows the standard function of the same name, so a call to
%   unique in the body calls this function again.
%
%   Example:
%       unique([5, 3, 5, 2, 3, 3, 9, 0, 123])
%       % returns [0, 2, 3, 5, 9, 123]

    if isempty(v)
        u = zeros(1, 0);
        return;
    end
    s = sort(v(:).');
    keep = [true, s(2:end) ~= s(1:end-1)];
    u = s(keep);
end
