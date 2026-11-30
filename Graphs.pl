edge('Madinah','Makkah').
edge('Madinah','Taif').
edge('Madinah','Tabuk').


edge('Makkah','Madinah').
edge('Makkah','Riyadh').

edge('Riyadh','Dammam').

edge('Dammam','Riyadh').
edge('Dammam','Qatif').

edge('Qatif','Dammam').
edge('Qatif','Madinah').

edge('Taif','Dammam').
edge('Taif','Tabuk').

edge('Tabuk','Taif').


travel(From, To, Path):-
    path(From, To, [From], P),
    reverse(P, Path).


path(X,X,P,P).
path(X,Y,V,P):-
    edge(X,Z),
    not(member(Z,V)),
    path(Z,Y,[Z|V],P).


