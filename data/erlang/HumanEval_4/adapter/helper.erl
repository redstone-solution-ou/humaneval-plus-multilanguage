check(C, Numbers, Expected) ->
    Result = solution:mean_absolute_deviation(Numbers),
    case is_close(Result, Expected) of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~p, expected ~p", [C, Result, Expected]))})
    end.

is_close(Result, Expected) when is_number(Result) ->
    abs(Result - Expected) =< 1.0e-6 + 1.0e-7 * abs(Expected);
is_close(_Result, _Expected) ->
    false.
