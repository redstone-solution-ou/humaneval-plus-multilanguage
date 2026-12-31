function result = exchange(lst1, lst2)
%EXCHANGE Decide whether swapping elements can make lst1 all even.
%   RESULT = EXCHANGE(LST1, LST2) takes two row vectors of integers and
%   determines whether it is possible to perform an exchange of elements
%   between them to make LST1 a vector of only even numbers.
%   There is no limit on the number of exchanged elements between LST1
%   and LST2.
%   If it is possible to exchange elements between LST1 and LST2 to make
%   all the elements of LST1 even, RESULT is the char row 'YES'.
%   Otherwise, RESULT is the char row 'NO'.
%
%   For example:
%     exchange([1, 2, 3, 4], [1, 2, 3, 4])   % returns 'YES'
%     exchange([1, 2, 3, 4], [1, 5, 3, 4])   % returns 'NO'
%
%   It is assumed that the input vectors are non-empty.
    oddCount = sum(mod(lst1, 2) ~= 0);
    evenCount = sum(mod(lst2, 2) == 0);
    if evenCount >= oddCount
        result = 'YES';
    else
        result = 'NO';
    end
end
