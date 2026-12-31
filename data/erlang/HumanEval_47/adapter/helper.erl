check(C, Numbers, Expected) ->
    Result = solution:median(Numbers),
    case matches(Result, Expected) of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: median returned ~p, expected ~p",
                              [C, Result, Expected]))})
    end.

matches(Result, Expected) when is_float(Expected) ->
    is_number(Result) andalso
        abs(Result - Expected) =< 1.0e-6 + 1.0e-7 * abs(Expected);
matches(Result, Expected) ->
    Result =:= Expected.
