check(C, Numbers, Expected) ->
    case solution:solution(Numbers) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: solution(~w) returned ~p, expected ~p",
                [C, Numbers, Result, Expected]))})
    end.
