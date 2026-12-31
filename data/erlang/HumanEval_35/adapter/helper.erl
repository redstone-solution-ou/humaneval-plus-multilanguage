check(C, List, Expected) ->
    Result = solution:max_element(List),
    case matches(Result, Expected) of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~0p, expected ~0p", [C, Result, Expected]))})
    end.

matches(Result, Expected) when is_float(Result), is_float(Expected) ->
    abs(Result - Expected) =< 1.0e-6 + 1.0e-7 * abs(Expected);
matches(Result, Expected) ->
    Result =:= Expected.
