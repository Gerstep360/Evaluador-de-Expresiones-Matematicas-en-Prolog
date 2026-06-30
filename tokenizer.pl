% =====================================================================
% TOKENIZADOR (toQueue/2)
% =====================================================================
toQueue(Expr, Q) :-
    (   string(Expr) -> string_chars(Expr, Chars)
    ;   atom(Expr) -> atom_chars(Expr, Chars)
    ;   is_list(Expr), Expr = [Head|_], integer(Head) -> string_codes(Str, Expr), string_chars(Str, Chars)
    ;   is_list(Expr) -> Chars = Expr
    ;   throw(error(invalid_input_type, toQueue/2))
    ),
    tokenize(Chars, Q).

tokenize([], []).
tokenize([C|Cs], Tokens) :-
    char_type(C, space),
    !,
    tokenize(Cs, Tokens).
tokenize([C|Cs], [Token|Tokens]) :-
    char_type(C, digit),
    !,
    span_digits(Cs, Digits, Rest),
    atom_chars(Atom, [C|Digits]),
    atom_string(Atom, Token),
    tokenize(Rest, Tokens).
tokenize([C|Cs], [Token|Tokens]) :-
    member(C, ['+', '-', '*', '/', '(', ')']),
    !,
    atom_chars(Atom, [C]),
    atom_string(Atom, Token),
    tokenize(Cs, Tokens).
tokenize([C|_], _) :-
    throw(error(invalid_character(C), tokenize/2)).

span_digits([C|Cs], [C|Digits], Rest) :-
    char_type(C, digit),
    !,
    span_digits(Cs, Digits, Rest).
span_digits(Cs, [], Cs).
