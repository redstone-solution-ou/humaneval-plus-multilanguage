check(C, Brackets, Expected) ->
    case solution:correct_bracketing(Brackets) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: correct_bracketing(~p) returned ~p, expected ~p",
                [C, Brackets, Result, Expected]))})
    end.
