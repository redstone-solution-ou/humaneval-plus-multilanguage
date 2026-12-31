function result = prod_signs(arr)
%PROD_SIGNS Sum of magnitudes multiplied by the product of all signs.
%   RESULT = PROD_SIGNS(ARR) takes a row vector ARR of integers and returns
%   the sum of the magnitudes of the integers, multiplied by the product of
%   the signs of all the numbers in the vector, where each sign is
%   represented by 1, -1 or 0.
%
%   Note: return [] when ARR is empty.
%
%   Examples:
%     prod_signs([1, 2, 2, -4])   % returns -9
%     prod_signs([0, 1])          % returns 0
%     prod_signs([])              % returns []

    if isempty(arr)
        result = [];
        return;
    end
    result = sum(abs(arr)) * prod(sign(arr));
end
