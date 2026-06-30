:- ensure_loaded(operators).

% =====================================================================
% ALGORITMO SHUNTING-YARD (toPostfix/2)
% =====================================================================
toPostfix(Q, Post) :-
    shunting_yard(Q, [], Post).

shunting_yard([], Stack, Out) :-
    pop_remaining(Stack, Out).

shunting_yard([Token|Rest], Stack, Out) :-
    Token = "(",
    !,
    shunting_yard(Rest, ["("|Stack], Out).

shunting_yard([Token|Rest], Stack, Out) :-
    Token = ")",
    !,
    pop_until_open(Stack, NewStack, Popped),
    append(Popped, OutTail, Out),
    shunting_yard(Rest, NewStack, OutTail).

shunting_yard([Op|Rest], Stack, Out) :-
    is_operator(Op),
    !,
    pop_higher_equal_prec(Stack, Op, NewStack, Popped),
    append(Popped, OutTail, Out),
    shunting_yard(Rest, [Op|NewStack], OutTail).

shunting_yard([Num|Rest], Stack, [Num|OutTail]) :-
    shunting_yard(Rest, Stack, OutTail).

% Funciones auxiliares de la pila de operadores
pop_remaining([], []).
pop_remaining(["("| _], _) :-
    throw(error(mismatched_parentheses, pop_remaining/2)).
pop_remaining([Op|Rest], [Op|Out]) :-
    pop_remaining(Rest, Out).

pop_until_open([], _, _) :-
    throw(error(mismatched_parentheses, pop_until_open/3)).
pop_until_open(["("|Rest], Rest, []) :- !.
pop_until_open([Op|Rest], NewStack, [Op|Popped]) :-
    pop_until_open(Rest, NewStack, Popped).

pop_higher_equal_prec([], _, [], []).
pop_higher_equal_prec([Top|Rest], _Op, [Top|Rest], []) :-
    Top = "(",
    !.
pop_higher_equal_prec([Top|Rest], Op, NewStack, [Top|Popped]) :-
    priority(Top, P1),
    priority(Op, P2),
    P1 >= P2,
    !,
    pop_higher_equal_prec(Rest, Op, NewStack, Popped).
pop_higher_equal_prec(Stack, _, Stack, []).
