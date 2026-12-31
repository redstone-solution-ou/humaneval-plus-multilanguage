check(C, Numbers, Expected) ->
    case solution:sum_squares(Numbers) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: sum_squares(~w) returned ~p, expected ~p",
                              [C, Numbers, Result, Expected]))})
    end.
