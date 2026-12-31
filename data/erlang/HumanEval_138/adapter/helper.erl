check(C, N, Expected) ->
    case solution:is_equal_to_sum_even(N) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: is_equal_to_sum_even(~p) returned ~p, expected ~p",
                [C, N, Result, Expected]))})
    end.
