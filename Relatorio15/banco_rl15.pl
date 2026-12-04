% pelo oq voces pediram achei melhor colocar tudo em um documento só apenas, aq vão os 4 exercicios junto ao bamco de dados
% ----------------------------------------------------------
% RELATÓRIO 15 - BANCO DE DADOS: ROTAS COMERCIAIS DE VALDORIA
% ---------------------------------------------------------

% fatos: reino de cada cidade aqui
reino(solaris, aurelia).
reino(vila_rio, aurelia).
reino(porto_azul, aurelia).
reino(pinhal, norvia).
reino(forte_cinza, norvia).
reino(gelo_alto, norvia).
reino(coral, sulmar).
reino(areia_dourada, sulmar).
reino(brasa, kragh).
reino(rocha_negra, kragh).

% fatos: alianças entre reinos. obs: valem nos dois sentidos aqui
alianca(aurelia, norvia).
alianca(sulmar, aurelia).

% fatos: rotas de mão única apenas
rota(solaris, vila_rio, estrada).
rota(solaris, pinhal, estrada).
rota(vila_rio, porto_azul, rio).
rota(vila_rio, pinhal, rio).
rota(pinhal, forte_cinza, estrada).
rota(pinhal, rocha_negra, estrada).
rota(forte_cinza, gelo_alto, estrada).
rota(porto_azul, coral, mar).
rota(porto_azul, areia_dourada, mar).
rota(coral, areia_dourada, mar).
rota(areia_dourada, brasa, estrada).
rota(brasa, rocha_negra, estrada).
rota(gelo_alto, rocha_negra, rio).

% fatos: cidades que ninguém entra nem passa por elas
sitiada(pinhal).
sitiada(coral).

% fatos: produção de cada cidade
produz(solaris, tecido).
produz(solaris, vinho).
produz(vila_rio, trigo).
produz(vila_rio, peixe).
produz(porto_azul, peixe).
produz(porto_azul, sal).
produz(pinhal, madeira).
produz(pinhal, ferro).
produz(forte_cinza, ferro).
produz(gelo_alto, pele).
produz(coral, perola).
produz(coral, peixe).
produz(areia_dourada, especiaria).
produz(areia_dourada, sal).
produz(brasa, carvao).
produz(rocha_negra, ferro).
produz(rocha_negra, carvao).

% fatos: cidade-base de cada mercador
base(lia, solaris).
base(oren, forte_cinza).
base(tavi, coral).
base(bruk, rocha_negra).
base(mira, porto_azul).
base(sael, areia_dourada).
base(ivo, gelo_alto).
base(dara, brasa).

% fatos: licenças de comércio
licenca(lia, aurelia).
licenca(oren, aurelia).
licenca(oren, norvia).
licenca(tavi, aurelia).
licenca(bruk, aurelia).
licenca(mira, sulmar).
licenca(sael, aurelia).
licenca(ivo, norvia).
licenca(dara, aurelia).

% fatos: mercadores banidos
banido(sael).

% regra 1: alianças valem nos dois sentidos
aliado(R1, R2) :- alianca(R1, R2).
aliado(R1, R2) :- alianca(R2, R1).

% regra 1 (cont.): mercador apto a negociar em um reino
mercador_apto(Mercador, Reino) :-
    licenca(Mercador, Reino),
    base(Mercador, Cidade),
    reino(Cidade, ReinoBase),
    ( ReinoBase = Reino ; aliado(ReinoBase, Reino) ),
    \+ banido(Mercador).

% query 1: quais mercadores estão aptos a negociar em aurelia?
% ?- mercador_apto(M, aurelia).


% regra 2: troca entre vizinhos
troca(C1, C2) :-
    ( rota(C1, C2, _) ; rota(C2, C1, _) ),
    reino(C1, R1),
    reino(C2, R2),
    R1 \= R2,
    produz(C1, Produto),
    \+ produz(C2, Produto).

% query 2: com quais cidades rocha_negra pode fazer troca?
% ?- troca(rocha_negra, C).


% regra 3: viagem por um só meio
por_meio(Origem, Destino, Meio) :-
    rota(Origem, Destino, Meio).
por_meio(Origem, Destino, Meio) :-
    rota(Origem, Z, Meio),
    por_meio(Z, Destino, Meio).

% query 3: aonde se chega saindo de solaris só por estrada?
% ?- por_meio(solaris, D, estrada).


% regra 4: rota segura, sem passar por cidades que ninguem entra ou passa
rota_segura(Origem, Destino) :-
    rota(Origem, Destino, _),
    \+ sitiada(Destino).
rota_segura(Origem, Destino) :-
    rota(Origem, Z, _),
    \+ sitiada(Z),
    rota_segura(Z, Destino).

% query 4: a quais cidades solaris chega com segurança? E até forte_cinza, dá?
% ?- rota_segura(solaris, D).
% ?- rota_segura(solaris, forte_cinza).
