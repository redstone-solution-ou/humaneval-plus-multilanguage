check(C, Number, Expected) ->
    Result = solution:truncate_number(Number),
    case is_close(Result, Expected) of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: truncate_number(~p) returned ~p, expected ~p",
                [C, Number, Result, Expected]))})
    end.

is_close(Result, Expected) when is_number(Result) ->
    abs(Result - Expected) =< 1.0e-6 + 1.0e-7 * abs(Expected);
is_close(_Result, _Expected) ->
    false.
