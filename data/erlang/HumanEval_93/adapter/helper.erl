check(C, Message, Expected) ->
    case solution:encode(Message) of
        Expected ->
            ok;
        Result ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: encode(~tp) returned ~tp, expected ~tp",
                [C, Message, Result, Expected]))})
    end.
