check(C, SideA, SideB, SideC, Expected) ->
    Result = solution:triangle_area(SideA, SideB, SideC),
    case matches(Result, Expected) of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: triangle_area(~p, ~p, ~p) returned ~p, expected ~p",
                [C, SideA, SideB, SideC, Result, Expected]))})
    end.

matches(Result, Expected) when is_float(Expected), is_number(Result) ->
    abs(Result - Expected) =< 1.0e-6 + 1.0e-7 * abs(Expected);
matches(Result, Expected) ->
    Result =:= Expected.
