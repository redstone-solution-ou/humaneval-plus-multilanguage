check(C, A, B, Expected) ->
    Result = solution:compare_one(A, B),
    case matches(Result, Expected) of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: compare_one(~0tp, ~0tp) returned ~0tp, expected ~0tp",
                              [C, A, B, Result, Expected]))})
    end.

matches(Result, Expected) when is_float(Result), is_float(Expected) ->
    Result == Expected orelse
        abs(Result - Expected) =< 1.0e-6 + 1.0e-7 * abs(Expected);
matches(Result, Expected) ->
    Result =:= Expected.
