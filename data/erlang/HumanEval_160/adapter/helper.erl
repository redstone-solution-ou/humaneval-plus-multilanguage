check(C, Operators, Operands, Expected) ->
    case solution:do_algebra(Operators, Operands) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: do_algebra returned ~0p, expected ~0p",
                [C, Result, Expected]))})
    end.
