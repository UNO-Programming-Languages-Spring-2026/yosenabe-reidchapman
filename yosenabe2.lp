% Define reachable: same row or same column, and target is an area cell
reachable(X,Y,XX,YY) :- number(X,Y,_), area(XX,YY,_), XX == X.
reachable(X,Y,XX,YY) :- number(X,Y,_), area(XX,YY,_), YY == Y.

%From reachable, choose one reachable area for each number
{ target(X,Y, XX, YY) : reachable(X, Y, XX,YY) } = 1 :- number(X,Y,_).

%For each area, if there is not at least 1 target in that area, then remove the set.
:- area(_,_,A), not 1 { target(_,_, XX, YY) : area(XX,YY,A) }.

#show target/4.