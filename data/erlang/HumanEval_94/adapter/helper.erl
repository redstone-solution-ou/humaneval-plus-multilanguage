check(C, List, Expected) ->
    case solution:skjkasdkd(List) of
        Expected ->
            ok;
        Actual ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: got ~0p, expected ~0p", [C, Actual, Expected]))})
    end.
