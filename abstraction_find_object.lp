%---------------------------------------
% domain
%---------------------------------------

% utils
boolean(true).
boolean(false).

% types
type(type("sgobject")).
inherits(type("sgobject"), type("object")).
type(type("place")).
inherits(type("place"), type("object")).
type(type("object")).
type(type("box")).
inherits(type("box"), type("sgobject")).

type(type("frontier")).
inherits(type("frontier"), type("object")).

type(type("predicted_place")).
inherits(type("predicted_place"), type("place")).

has(X, type(T2)) :- has(X, type(T1)), inherits(type(T1), type(T2)).

% variables
variable(variable(("at", X1))) :- has(X1, type("place")).
variable(variable(("connected", X1, X2))) :- has(X1, type("place")), has(X2, type("place")).
variable(variable(("obj-at", X1, X2))) :- has(X1, type("sgobject")), has(X2, type("place")).
variable(variable("hand-free")).
variable(variable(("holding", X1))) :- has(X1, type("sgobject")).
variable(variable(("visited", X1))) :- has(X1, type("place")).
variable(variable(("observed", X1))) :- has(X1, type("sgobject")).

contains(X, value(X, B)) :- variable(X), boolean(B).

% actions
action(action(("move", X1, X2))) :- has(X1, type("place")), has(X2, type("place")).
precondition(action(("move", X1, X2)), variable(("at", X1)), value(variable(("at", X1)), true)) :- action(action(("move", X1, X2))).
precondition(action(("move", X1, X2)), variable(("connected", X1, X2)), value(variable(("connected", X1, X2)), true)) :- action(action(("move", X1, X2))).
postcondition(action(("move", X1, X2)), effect(unconditional), variable(("at", X1)), value(variable(("at", X1)), false)) :- action(action(("move", X1, X2))).
postcondition(action(("move", X1, X2)), effect(unconditional), variable(("at", X2)), value(variable(("at", X2)), true)) :- action(action(("move", X1, X2))).
postcondition(action(("move", X1, X2)), effect(unconditional), variable(("visited", X2)), value(variable(("visited", X2)), true)) :- action(action(("move", X1, X2))).

action(action(("pick", X1, X2))) :- has(X1, type("sgobject")), has(X2, type("place")).
precondition(action(("pick", X1, X2)), variable(("at", X2)), value(variable(("at", X2)), true)) :- action(action(("pick", X1, X2))).
precondition(action(("pick", X1, X2)), variable(("obj-at", X1, X2)), value(variable(("obj-at", X1, X2)), true)) :- action(action(("pick", X1, X2))).
precondition(action(("pick", X1, X2)), variable(("observed", X1)), value(variable(("observed", X1)), true)) :- action(action(("pick", X1, X2))).
precondition(action(("pick", X1, X2)), variable("hand-free"), value(variable("hand-free"), true)) :- action(action(("pick", X1, X2))).
postcondition(action(("pick", X1, X2)), effect(unconditional), variable(("obj-at", X1, X2)), value(variable(("obj-at", X1, X2)), false)) :- action(action(("pick", X1, X2))).
postcondition(action(("pick", X1, X2)), effect(unconditional), variable("hand-free"), value(variable("hand-free"), false)) :- action(action(("pick", X1, X2))).
postcondition(action(("pick", X1, X2)), effect(unconditional), variable(("holding", X1)), value(variable(("holding", X1)), true)) :- action(action(("pick", X1, X2))).

action(action(("place-obj", X1, X2))) :- has(X1, type("sgobject")), has(X2, type("place")).
precondition(action(("place-obj", X1, X2)), variable(("at", X2)), value(variable(("at", X2)), true)) :- action(action(("place-obj", X1, X2))).
precondition(action(("place-obj", X1, X2)), variable(("holding", X1)), value(variable(("holding", X1)), true)) :- action(action(("place-obj", X1, X2))).
postcondition(action(("place-obj", X1, X2)), effect(unconditional), variable(("obj-at", X1, X2)), value(variable(("obj-at", X1, X2)), true)) :- action(action(("place-obj", X1, X2))).
postcondition(action(("place-obj", X1, X2)), effect(unconditional), variable("hand-free"), value(variable("hand-free"), true)) :- action(action(("place-obj", X1, X2))).
postcondition(action(("place-obj", X1, X2)), effect(unconditional), variable(("holding", X1)), value(variable(("holding", X1)), false)) :- action(action(("place-obj", X1, X2))).

% observe-all action
connected(A, B) :- connected(B, A).
connected(A, C) :- connected(A, B), connected(B, C).
in_cc(P, CC) :- cc(CC), connected(P, CC).

cc(Pi) :- has(Pi, type("place")).

% action(action(("abstract-observe-all", Ps, Places, Pt))) :- has(Ps, type("place")), has(Pt, type("place")), in_cc(Ps, Places), in_cc(Pt, Places), cc(Places).
% precondition(action(("abstract-observe-all", Ps, Places, Pt)), variable(("at", Ps)), value(variable(("at", Ps)), true)) :- action(action(("abstract-observe-all", Ps, Places, Pt))).
%
% postcondition(action(("abstract-observe-all", Ps, Places, Pt)), effect(unconditional), variable(("at", Ps)), value(variable(("at", Ps)), false)) :- action(action(("abstract-observe-all", Ps, Places, Pt))).
% postcondition(action(("abstract-observe-all", Ps, Places, Pt)), effect(unconditional), variable(("at", Pt)), value(variable(("at", Pt)), true)) :- action(action(("abstract-observe-all", Ps, Places, Pt))).
% postcondition(action(("abstract-observe-all", Ps, Places, Pt)), effect(unconditional), variable(("visited", Pi)), value(variable(("visited", Pi)), true)) :- action(action(("abstract-observe-all", Ps, Places, Pt))), in_cc(Pi, Places).

% object-search action
action(action(("object-search", Ps, O, Pt))) :- has(Ps, type("place")), has(O, type("sgobject")), stream2_generated(O, Pt), connected(Ps, Pt).
precondition(action(("object-search", Ps, O, Pt)), variable(("at", Ps)), value(variable(("at", Ps)), true)) :- action(action(("object-search", Ps, O, Pt))).
postcondition(action(("object-search", Ps, O, Pt)), effect(unconditional), variable(("at", Ps)), value(variable(("at", Ps)), false)) :- action(action(("object-search", Ps, O, Pt))).
postcondition(action(("object-search", Ps, O, Pt)), effect(unconditional), variable(("at", Pt)), value(variable(("at", Pt)), true)) :- action(action(("object-search", Ps, O, Pt))).
postcondition(action(("object-search", Ps, O, Pt)), effect(unconditional), variable(("observed", O)), value(variable(("observed", O)), true)) :- action(action(("object-search", Ps, O, Pt))).

% better version: precondition -- there are no places where the object might be generated that are unobserved

%---------------------------------------
% problem
%---------------------------------------

% objects
constant(constant("p1")).
has(constant("p1"), type("place")).

constant(constant("p2")).
has(constant("p2"), type("place")).

constant(constant("p3")).
has(constant("p3"), type("place")).

constant(constant("p4")).
has(constant("p4"), type("place")).

constant(constant("p5")).
has(constant("p5"), type("place")).

constant(constant("p6")).
has(constant("p6"), type("place")).

constant(constant("box1")).
has(constant("box1"), type("box")).

constant(constant("pbox1")).
has(constant("pbox1"), type("box")).
fromstream(constant("pbox1")).

constant(constant("f4")).
has(constant("f4"), type("frontier")).

constant(constant("f5")).
has(constant("f5"), type("frontier")).

constant(constant("f6")).
has(constant("f6"), type("frontier")).

constant(constant("pp1")).
has(constant("pp1"), type("place")).
fromstream(constant("pp1")).

constant(constant("pp2")).
has(constant("pp2"), type("place")).
fromstream(constant("pp2")).

constant(constant("pp3")).
has(constant("pp3"), type("place")).
fromstream(constant("pp3")).

inworld(X) :- not fromstream(X), has(X, type("object")).

{stream1_generated(P, F) : has(P, type("place")), fromstream(P)} <= 1 :- has(F, type("frontier")).
:- stream1_generated(P, F1), stream1_generated(P, F2), F1 != F2.

inworld(P) :- stream1_generated(P, F).
initialState(variable(("connected", PP, PR)), value(variable(("connected", PP, PR)), true)) :- stream1_generated(PP, F), initialState(variable(("connected", F, PR)), value(variable(("connected", F, PR)), true)), not fromstream(PR).
initialState(variable(("connected", PR, PP)), value(variable(("connected", PR, PP)), true)) :- stream1_generated(PP, F), initialState(variable(("connected", F, PR)), value(variable(("connected", F, PR)), true)), not fromstream(PR).
connected(PP, PR) :- stream1_generated(PP, F), initialState(variable(("connected", F, PR)), value(variable(("connected", F, PR)), true)), not fromstream(PR).

{stream2_generated(O, P) : has(O, type("sgobject")), fromstream(O)} <= 1 :- has(P, type("place")), fromstream(P). % Ideally this is any unobserved place, but then need to deal with fluents vs. static facts...
:- stream2_generated(O, P1), stream2_generated(O, P2), P1 != P2.
inworld(O) :- stream2_generated(O, P).
initialState(variable(("obj-at", O, P)), value(variable(("obj-at", O, P)), true)) :- stream2_generated(O, P).

%#maximize {1, X : inworld(X), has(P, type("place"))}.

%
connected(constant("p1"), constant("p2")).
connected(constant("p2"), constant("p3")).
connected(constant("p1"), constant("p4")).
connected(constant("p2"), constant("p5")).
connected(constant("p3"), constant("p6")).
connected(constant("p4"), constant("p5")).
connected(constant("p5"), constant("p6")).
%

% initial state
initialState(variable(("at", constant("p1"))), value(variable(("at", constant("p1"))), true)).
initialState(variable(("visited", constant("p1"))), value(variable(("visited", constant("p1"))), true)).
% initialState(variable(("obj-at", constant("box1"), constant("p2"))), value(variable(("obj-at", constant("box1"), constant("p2"))), true)).
initialState(variable("hand-free"), value(variable("hand-free"), true)).
initialState(variable(("connected", constant("p1"), constant("p2"))), value(variable(("connected", constant("p1"), constant("p2"))), true)).
initialState(variable(("connected", constant("p2"), constant("p1"))), value(variable(("connected", constant("p2"), constant("p1"))), true)).
initialState(variable(("connected", constant("p2"), constant("p3"))), value(variable(("connected", constant("p2"), constant("p3"))), true)).
initialState(variable(("connected", constant("p3"), constant("p2"))), value(variable(("connected", constant("p3"), constant("p2"))), true)).
initialState(variable(("connected", constant("p4"), constant("p5"))), value(variable(("connected", constant("p4"), constant("p5"))), true)).
initialState(variable(("connected", constant("p5"), constant("p4"))), value(variable(("connected", constant("p5"), constant("p4"))), true)).
initialState(variable(("connected", constant("p5"), constant("p6"))), value(variable(("connected", constant("p5"), constant("p6"))), true)).
initialState(variable(("connected", constant("p6"), constant("p5"))), value(variable(("connected", constant("p6"), constant("p5"))), true)).
initialState(variable(("connected", constant("p1"), constant("p4"))), value(variable(("connected", constant("p1"), constant("p4"))), true)).
initialState(variable(("connected", constant("p4"), constant("p1"))), value(variable(("connected", constant("p4"), constant("p1"))), true)).
initialState(variable(("connected", constant("p2"), constant("p5"))), value(variable(("connected", constant("p2"), constant("p5"))), true)).
initialState(variable(("connected", constant("p5"), constant("p2"))), value(variable(("connected", constant("p5"), constant("p2"))), true)).
initialState(variable(("connected", constant("p3"), constant("p6"))), value(variable(("connected", constant("p3"), constant("p6"))), true)).
initialState(variable(("connected", constant("p6"), constant("p3"))), value(variable(("connected", constant("p6"), constant("p3"))), true)).

initialState(variable(("connected", constant("p6"), constant("f6"))), value(variable(("connected", constant("p6"), constant("f6"))), true)).
initialState(variable(("connected", constant("f6"), constant("p6"))), value(variable(("connected", constant("f6"), constant("p6"))), true)).

initialState(variable(("connected", constant("p5"), constant("f5"))), value(variable(("connected", constant("p5"), constant("f5"))), true)).
initialState(variable(("connected", constant("f5"), constant("p5"))), value(variable(("connected", constant("f5"), constant("p5"))), true)).

initialState(variable(("connected", constant("p4"), constant("f4"))), value(variable(("connected", constant("p4"), constant("f4"))), true)).
initialState(variable(("connected", constant("f4"), constant("p4"))), value(variable(("connected", constant("f4"), constant("p4"))), true)).


initialState(X, value(X, false)) :- variable(X), not initialState(X, value(X, true)).

% derived predicates
derivedVariable(derivedVariable("derived-predicate-1")).

contains(X, value(X, B)) :- derivedVariable(X), boolean(B).

%derivedPredicate(derivedPredicate(("derived-predicate-1", X1)), type(and)) :- has(X1, type("place")), inworld(X1), fromstream(X1).
derivedPredicate(derivedPredicate(("derived-predicate-1", X1)), type(and)) :- has(X1, type("place")), inworld(X1).

precondition(derivedPredicate(("derived-predicate-1", X1)), type(and), variable(("visited", X1)), value(variable(("visited", X1)), false)) :- derivedPredicate(derivedPredicate(("derived-predicate-1", X1)), type(and)).
postcondition(derivedPredicate(("derived-predicate-1", X1)), type(and), effect(unconditional), derivedVariable("derived-predicate-1"), value(derivedVariable("derived-predicate-1"), true)) :- derivedPredicate(derivedPredicate(("derived-predicate-1", X1)), type(and)).

% goal
% visit all places
% goal(derivedVariable("derived-predicate-1"), value(derivedVariable("derived-predicate-1"), false)).

% pick up a box
derivedVariable(derivedVariable("derived-predicate-2")).
derivedPredicate(derivedPredicate(("derived-predicate-2", X1)), type(and)) :- has(X1, type("box")).
precondition(derivedPredicate(("derived-predicate-2", X1)), type(and), variable(("holding", X1)), value(variable(("holding", X1)), true)) :- derivedPredicate(derivedPredicate(("derived-predicate-2", X1)), type(and)).
postcondition(derivedPredicate(("derived-predicate-2", X1)), type(and), effect(unconditional), derivedVariable("derived-predicate-2"), value(derivedVariable("derived-predicate-2"), true)) :- derivedPredicate(derivedPredicate(("derived-predicate-2", X1)), type(and)).

goal(derivedVariable("derived-predicate-2"), value(derivedVariable("derived-predicate-2"), true)).
%goal(variable(("at", constant("pp1"))), value(variable(("at", constant("pp1"))), true)).
%goal(variable(("holding", constant("pbox1"))), value(variable(("holding", constant("pbox1"))), true)).

% visit specific place
%goal(variable(("visited", constant("pp1"))), value(variable(("visited", constant("pp1"))), true)).
%goal(variable(("visited", constant("pp2"))), value(variable(("visited", constant("pp2"))), true)).
% goal(variable(("visited", constant("p6"))), value(variable(("visited", constant("p6"))), true)).

trueInitState(Var) :- initialState(Var, value(Var, true)).

% Debugging
% :- not inworld(constant("pbox1")).
% :- not initialState(variable(("obj-at", constant("pbox1"), constant("pp1"))), value(variable(("obj-at", constant("pbox1"), constant("pp1"))), true)).
% :- not initialState(variable(("connected", constant("pp1"), C)), value(variable(("connected", constant("pp1"), C)), true)), constant(C).
%:- not initialState(variable(("connected", constant("pp1"), constant("p6"))), value(variable(("connected", constant("pp1"), constant("p6"))), true)).

toprint(Var, Val) :- precondition(action(("move", constant("pp2"), P)), Var, Val).

%#show toprint/2.
%precondition(action(("move",constant("pp2"),constant("p1"))),variable(("at",constant("pp2"))),value(variable(("at",constant("pp2"))),true))
%#show stream1_generated/2.

%#show inworld/1.
