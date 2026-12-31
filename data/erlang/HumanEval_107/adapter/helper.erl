check(C, N, Expected) ->
    case solution:even_odd_palindrome(N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: even_odd_palindrome(~p) returned ~p, expected ~p",
                [C, N, Result, Expected]))})
    end.
