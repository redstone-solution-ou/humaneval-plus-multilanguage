function result = filter_integers(values)
%FILTER_INTEGERS Keep only the integers of a cell array of arbitrary values.
%   RESULT = FILTER_INTEGERS(VALUES) takes a row cell array VALUES, whose
%   elements can have any type, and returns an int64 row vector with the
%   integers of VALUES, in their original order.
%
%   The integers of VALUES are the scalars of class int64. A value of class
%   double is a floating-point number, even when it is whole (such as 5.0),
%   and a logical is not an integer: neither is kept. The other elements can
%   be char arrays, [], containers.Map objects or nested cell arrays.
%   Integers inside a nested cell array or a map are not kept.
%
%   When VALUES holds no integer, RESULT is empty (1-by-0).
%
%   Examples:
%     filter_integers({'a', 3.14, int64(5)})
%     % returns int64(5)
%
%     filter_integers({int64(1), int64(2), int64(3), 'abc', containers.Map(), {}})
%     % returns int64([1, 2, 3])

    keep = false(1, numel(values));
    for k = 1:numel(values)
        keep(k) = isa(values{k}, 'int64') && isscalar(values{k});
    end
    result = [zeros(1, 0, 'int64'), values{keep}];
end
