check(C, A, H, Expected) ->
    Result = solution:triangle_area(A, H),
    case close(Result, Expected) of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: got ~p, expected ~p",
                              [C, Result, Expected]))})
    end.

close(Result, Expected) when is_number(Result) ->
    abs(Result - Expected) =< 1.0e-6 + 1.0e-7 * abs(Expected);
close(_Result, _Expected) ->
    false.
