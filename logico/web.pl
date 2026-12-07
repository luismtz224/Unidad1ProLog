:- encoding(utf8).
% web.pl - el RBAC contestando por HTTP, en el puerto 8000.
:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_parameters)).
:- use_module(library(http/http_json)).
:- consult(rbac).

:- http_handler(root(rbac/usuarios), http_usuarios, []).
:- http_handler(root(rbac/permisos), http_permisos, []).
:- http_handler(root(rbac/puede), http_puede, []).

:- initialization(http_server(http_dispatch, [port(8000)])).

% lista de usuarios con su rol
http_usuarios(_Peticion) :-
    findall(_{usuario: U, rol: R}, rol(U, R), Usuarios),
    reply_json_dict(Usuarios).

% todo lo que puede hacer un usuario
http_permisos(Peticion) :-
    http_parameters(Peticion, [usuario(U, [atom])]),
    findall(P, puede(U, P), Todos),
    sort(Todos, Permisos),
    reply_json_dict(_{usuario: U, permisos: Permisos}).

% puede este usuario hacer esto?
http_puede(Peticion) :-
    http_parameters(Peticion, [usuario(U, [atom, default('')]), permiso(P, [atom])]),
    decision(U, P, Decision),
    codigo(Decision, Codigo),
    reply_json_dict(_{decision: Decision}, [status(Codigo)]).

codigo(permitido, 200).
codigo(prohibido, 403).
codigo(no_identificado, 401).
