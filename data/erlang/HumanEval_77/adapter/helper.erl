check(C, A, Expected) ->
    case solution:is_cube(A) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: is_cube(~p) returned ~p, expected ~p",
                              [C, A, Result, Expected]))})
    end.
