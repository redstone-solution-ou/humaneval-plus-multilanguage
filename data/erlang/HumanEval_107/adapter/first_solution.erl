-module(solution).
-export([even_odd_palindrome/1]).

%% @doc Given a positive integer N, return a tuple `{Even, Odd}' with the
%% number of even and odd integer palindromes that fall within the range
%% 1..N, inclusive.
%%
%% Example 1:
%%
%%   1> solution:even_odd_palindrome(3).
%%   {1,2}
%%
%%   Explanation: the integer palindromes are 1, 2, 3. One of them is even,
%%   and two of them are odd.
%%
%% Example 2:
%%
%%   1> solution:even_odd_palindrome(12).
%%   {4,6}
%%
%%   Explanation: the integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11.
%%   Four of them are even, and 6 of them are odd.
%%
%% Note:
%%   1. 1 =< N =< 1000
%%   2. The returned tuple has the number of even and odd integer
%%      palindromes respectively.
-spec even_odd_palindrome(N :: pos_integer()) -> {non_neg_integer(), non_neg_integer()}.
even_odd_palindrome(N) ->
    Palindromes = [X || X <- lists:seq(1, N), is_palindrome(X)],
    {Even, Odd} = lists:partition(fun(X) -> X rem 2 =:= 0 end, Palindromes),
    {length(Even), length(Odd)}.

-spec is_palindrome(pos_integer()) -> boolean().
is_palindrome(X) ->
    Digits = integer_to_list(X),
    Digits =:= lists:reverse(Digits).
