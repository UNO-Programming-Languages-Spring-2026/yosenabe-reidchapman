%Define reachable: same row or same column, and target is an area cell
reachable(X,Y,XX,YY) :- number(X,Y,_), area(XX,YY,_), XX == X.
reachable(X,Y,XX,YY) :- number(X,Y,_), area(XX,YY,_), YY == Y.

%From reachable, choose one reachable area for each number
{ target(X,Y, XX, YY) : reachable(X, Y, XX,YY) } = 1 :- number(X,Y,_).

%For each area, if there is not at least 1 target in that area, then remove the set
:- area(_,_,A), not 1 { target(_,_, XX, YY) : area(XX,YY,A) }.

%Two seperate numbers cannot meet at the same cell
:- target(X1,Y1,XX,YY), target(X2,Y2,XX,YY), (X1,Y1) != (X2,Y2).

% Horizontal Paths
path(X,Y,XX,YY,Xp,Y) :-
    target(X,Y,XX,YY),
    Y == YY,
    Xp = X..XX.

path(X,Y,XX,YY,Xp,Y) :-
    target(X,Y,XX,YY),
    Y == YY,
    Xp = XX..X.

% Vertical Paths
path(X,Y,XX,YY,X,Yp) :-
    target(X,Y,XX,YY),
    X == XX,
    Yp = Y..YY.

path(X,Y,XX,YY,X,Yp) :-
    target(X,Y,XX,YY),
    X == XX,
    Yp = YY..Y.

%Check if there exists two paths with the same X and Y points but not the same starting points 
:- path(X1, Y1, XX1, YY1, X, Y), path(X2, Y2, XX2, YY2, X, Y), (X1, Y1) != (X2, Y2).

:- goal(A,V), V != #sum{ P,X,Y : area(XX,YY,A), target(X, Y, XX, YY), number(X, Y, P)}.

#show target/4.