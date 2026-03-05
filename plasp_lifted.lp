%---------------------------------------
% domain
%---------------------------------------

% utils
boolean(true).
boolean(false).

% types
type(type("object")).

% variables
variable(variable(("place", X1))) :- has(X1, type("object")).
variable(variable(("at", X1))) :- has(X1, type("object")).
variable(variable(("connected", X1, X2))) :- has(X1, type("object")), has(X2, type("object")).
variable(variable(("obj", X1))) :- has(X1, type("object")).
variable(variable(("obj-at", X1, X2))) :- has(X1, type("object")), has(X2, type("object")).
variable(variable("hand-free")).
variable(variable(("holding", X1))) :- has(X1, type("object")).
variable(variable(("visited", X1))) :- has(X1, type("object")).

contains(X, value(X, B)) :- variable(X), boolean(B).

% actions
action(action(("move", X1, X2))) :- has(X1, type("object")), has(X2, type("object")).
precondition(action(("move", X1, X2)), variable(("at", X1)), value(variable(("at", X1)), true)) :- action(action(("move", X1, X2))).
precondition(action(("move", X1, X2)), variable(("connected", X1, X2)), value(variable(("connected", X1, X2)), true)) :- action(action(("move", X1, X2))).
postcondition(action(("move", X1, X2)), effect(unconditional), variable(("at", X1)), value(variable(("at", X1)), false)) :- action(action(("move", X1, X2))).
postcondition(action(("move", X1, X2)), effect(unconditional), variable(("at", X2)), value(variable(("at", X2)), true)) :- action(action(("move", X1, X2))).
postcondition(action(("move", X1, X2)), effect(unconditional), variable(("visited", X2)), value(variable(("visited", X2)), true)) :- action(action(("move", X1, X2))).

action(action(("pick", X1, X2))) :- has(X1, type("object")), has(X2, type("object")).
precondition(action(("pick", X1, X2)), variable(("at", X2)), value(variable(("at", X2)), true)) :- action(action(("pick", X1, X2))).
precondition(action(("pick", X1, X2)), variable(("obj-at", X1, X2)), value(variable(("obj-at", X1, X2)), true)) :- action(action(("pick", X1, X2))).
precondition(action(("pick", X1, X2)), variable("hand-free"), value(variable("hand-free"), true)) :- action(action(("pick", X1, X2))).
postcondition(action(("pick", X1, X2)), effect(unconditional), variable(("obj-at", X1, X2)), value(variable(("obj-at", X1, X2)), false)) :- action(action(("pick", X1, X2))).
postcondition(action(("pick", X1, X2)), effect(unconditional), variable("hand-free"), value(variable("hand-free"), false)) :- action(action(("pick", X1, X2))).
postcondition(action(("pick", X1, X2)), effect(unconditional), variable(("holding", X1)), value(variable(("holding", X1)), true)) :- action(action(("pick", X1, X2))).

action(action(("place-obj", X1, X2))) :- has(X1, type("object")), has(X2, type("object")).
precondition(action(("place-obj", X1, X2)), variable(("at", X2)), value(variable(("at", X2)), true)) :- action(action(("place-obj", X1, X2))).
precondition(action(("place-obj", X1, X2)), variable(("holding", X1)), value(variable(("holding", X1)), true)) :- action(action(("place-obj", X1, X2))).
postcondition(action(("place-obj", X1, X2)), effect(unconditional), variable(("obj-at", X1, X2)), value(variable(("obj-at", X1, X2)), true)) :- action(action(("place-obj", X1, X2))).
postcondition(action(("place-obj", X1, X2)), effect(unconditional), variable("hand-free"), value(variable("hand-free"), true)) :- action(action(("place-obj", X1, X2))).
postcondition(action(("place-obj", X1, X2)), effect(unconditional), variable(("holding", X1)), value(variable(("holding", X1)), false)) :- action(action(("place-obj", X1, X2))).

%---------------------------------------
% problem
%---------------------------------------

% objects
constant(constant("p1")).
has(constant("p1"), type("object")).

constant(constant("p2")).
has(constant("p2"), type("object")).

constant(constant("p3")).
has(constant("p3"), type("object")).

constant(constant("p4")).
has(constant("p4"), type("object")).

constant(constant("p5")).
has(constant("p5"), type("object")).

constant(constant("p6")).
has(constant("p6"), type("object")).

constant(constant("box1")).
has(constant("box1"), type("object")).

constant(constant("box2")).
has(constant("box2"), type("object")).

% initial state
initialState(variable(("place", constant("p1"))), value(variable(("place", constant("p1"))), true)).
initialState(variable(("place", constant("p2"))), value(variable(("place", constant("p2"))), true)).
initialState(variable(("place", constant("p3"))), value(variable(("place", constant("p3"))), true)).
initialState(variable(("place", constant("p4"))), value(variable(("place", constant("p4"))), true)).
initialState(variable(("place", constant("p5"))), value(variable(("place", constant("p5"))), true)).
initialState(variable(("place", constant("p6"))), value(variable(("place", constant("p6"))), true)).
initialState(variable(("obj", constant("box1"))), value(variable(("obj", constant("box1"))), true)).
initialState(variable(("obj", constant("box2"))), value(variable(("obj", constant("box2"))), true)).
initialState(variable(("at", constant("p1"))), value(variable(("at", constant("p1"))), true)).
initialState(variable(("obj-at", constant("box1"), constant("p6"))), value(variable(("obj-at", constant("box1"), constant("p6"))), true)).
initialState(variable(("obj-at", constant("box2"), constant("p3"))), value(variable(("obj-at", constant("box2"), constant("p3"))), true)).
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

initialState(X, value(X, false)) :- variable(X), not initialState(X, value(X, true)).

% goal
goal(variable(("obj-at", constant("box1"), constant("p1"))), value(variable(("obj-at", constant("box1"), constant("p1"))), true)).
