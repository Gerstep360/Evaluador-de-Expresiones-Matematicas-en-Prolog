:- ensure_loaded(operators).

% =====================================================================
% MAQUINA DE ESTADOS PARA VALIDACION SINTACTICA (valid_infix/1)
% =====================================================================
valid_infix(Tokens) :-
    valid_infix_state(Tokens, start, 0).

% Estados de aceptacion al llegar al fin de la expresion
valid_infix_state([], State, 0) :-
    member(State, [num, close_p]),
    !.
valid_infix_state([], State, _) :-
    member(State, [start, op, open_p]),
    !,
    throw(error(incomplete_expression, valid_infix_state/3)).
valid_infix_state([], _, _) :-
    throw(error(mismatched_parentheses, valid_infix_state/3)).

% Transiciones generales
valid_infix_state([Token|Rest], State, ParenCount) :-
    (   next_state(State, Token, NextState, ParenDiff)
    ->  NewParenCount is ParenCount + ParenDiff,
        (   NewParenCount < 0
        ->  throw(error(mismatched_parentheses, valid_infix_state/3))
        ;   valid_infix_state(Rest, NextState, NewParenCount)
        )
    ;   throw(error(syntax_error(State, Token), valid_infix_state/3))
    ).

% Transiciones detalladas de la maquina de estados: next_state(EstadoActual, Token, SiguienteEstado, DifParentesis)
next_state(start, "(", open_p, 1) :- !.
next_state(start, Token, num, 0) :-
    \+ is_operator(Token), Token \= ")", !.

next_state(num, ")", close_p, -1) :- !.
next_state(num, Op, op, 0) :-
    is_operator(Op), !.

next_state(op, "(", open_p, 1) :- !.
next_state(op, Token, num, 0) :-
    \+ is_operator(Token), Token \= ")", !.

next_state(open_p, "(", open_p, 1) :- !.
next_state(open_p, Token, num, 0) :-
    \+ is_operator(Token), Token \= ")", !.

next_state(close_p, ")", close_p, -1) :- !.
next_state(close_p, Op, op, 0) :-
    is_operator(Op), !.
