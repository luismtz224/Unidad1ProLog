:- encoding(utf8).
% rbac.pl - quien puede hacer que en la app de perritos.

% niveles: hereda(R, S) dice que el rol R esta justo arriba del rol S
hereda(usuario, visitante).
hereda(moderador, usuario).
hereda(admin, moderador).

% permiso directo de cada rol
directo(visitante, ver).
directo(usuario, registrar).
directo(moderador, editar).
directo(moderador, rescatar).   % pestana Rescate de nuestra app
directo(admin, borrar).

% usuarios de ejemplo: uno por rol
usuario(pedro).
usuario(luis).
usuario(ana).
usuario(dora).

rol(pedro, visitante).
rol(luis, usuario).
rol(ana, moderador).
rol(dora, admin).

% reglas del Ejercicio 12
tiene(R, P) :- directo(R, P).
tiene(R, P) :- hereda(R, S), tiene(S, P).

puede(U, P) :- rol(U, R), tiene(R, P).

% lo que se le contesta a quien pregunta
decision(Usuario, Permiso, Decision) :-
    (   puede(Usuario, Permiso) -> Decision = permitido
    ;   usuario(Usuario)        -> Decision = prohibido
    ;   Decision = no_identificado
    ).
