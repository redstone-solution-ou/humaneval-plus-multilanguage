check(C, A, Expected) ->
    Result = solution:is_multiply_prime(A),
    case Result =:= Expected of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: is_multiply_prime(~p) returned ~p, expected ~p",
                [C, A, Result, Expected]))})
    end.
