%% Adds the terms Coeff * X^I left to right, in doubles.
eval_sum(Xs, X) ->
    {_, Sum} = lists:foldl(
        fun(Coeff, {I, Acc}) -> {I + 1, Acc + Coeff * math:pow(X, I)} end,
        {0, 0.0}, Xs),
    Sum.

%% X is accepted when the sum is within 1.0e-4 of 0, or when the sum changes
%% sign (or is 0) between X - D and X + D, with D = 1.0e-6 * max(1, |X|).
is_zero(Xs, X) when is_number(X) ->
    try
        case abs(eval_sum(Xs, X)) =< 1.0e-4 of
            true ->
                true;
            false ->
                D = 1.0e-6 * max(1.0, abs(X)),
                Lo = eval_sum(Xs, X - D),
                Hi = eval_sum(Xs, X + D),
                Lo == 0 orelse Hi == 0 orelse (Lo < 0) =/= (Hi < 0)
        end
    catch error:badarith -> false
    end;
is_zero(_Xs, _X) ->
    false.

check(C, Xs, Expected) ->
    Actual = solution:find_zero(Xs),
    case is_zero(Xs, Actual) of
        true ->
            ok;
        false ->
            erlang:error({failed, lists:flatten(io_lib:format(
                "case ~p: find_zero(~w) returned ~p, which is not a zero of the function; expected a zero such as ~p",
                [C, Xs, Actual, Expected]))})
    end.
