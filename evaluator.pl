:- ensure_loaded(operators).

% =====================================================================
% EVALUADOR POSTFIJO (evaluar/2)
% =====================================================================
evaluar(Post, Result) :-
    evaluar_post(Post, [], Result).

evaluar_post([], [Result], Result) :- !.
evaluar_post([], _Stack, _) :-
    throw(error(invalid_expression, evaluar_post/3)).

evaluar_post([Op|Rest], [E1, E2|StackRest], Result) :-
    is_operator(Op),
    !,
    operate(Op, E2, E1, E3),
    evaluar_post(Rest, [E3|StackRest], Result).

evaluar_post([Op|_], Stack, _) :-
    is_operator(Op),
    throw(error(insufficient_operands(Op, Stack), evaluar_post/3)).

evaluar_post([NumStr|Rest], Stack, Result) :-
    (   number_string(Num, NumStr)
    ->  evaluar_post(Rest, [Num|Stack], Result)
    ;   throw(error(invalid_token(NumStr), evaluar_post/3))
    ).

% Operaciones aritmeticas basicas
operate("+", E2, E1, E3) :- E3 is E2 + E1.
operate("-", E2, E1, E3) :- E3 is E2 - E1.
operate("*", E2, E1, E3) :- E3 is E2 * E1.
operate("/", E2, E1, E3) :-
    (   E1 =:= 0
    ->  throw(error(division_by_zero, operate/4))
    ;   E3 is E2 / E1
    ).
