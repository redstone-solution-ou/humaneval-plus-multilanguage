check(C, Interval1, Interval2, Expected) ->
    case solution:intersection(Interval1, Interval2) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(
                io_lib:format("case ~p: intersection(~p, ~p) returned ~p, expected ~p",
                              [C, Interval1, Interval2, Result, Expected]))})
    end.
