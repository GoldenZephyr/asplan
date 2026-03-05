% variables

% Real places
p(1..3).
place(p(1..3)).
connected(p(1), p(2)).
connected(p(2), p(3)).

p(4).
place(p(4)).
predicted_place(p(4)).

f(1).
frontier(f(1)).

connected(p(3), f(1)).

o(1..2).
object(o(1..2)).

{connected(Pi, Pj) : predicted_place(Pj)} <= 1 :- frontier(F), place(Pi), connected(Pi, F).


variable(variable(0)).
contains(variable(0), value(at(Pi), true)) :- place(Pi).

variable(variable(1)).
contains(variable(1), value("hand-free", true)).
contains(variable(1), value("hand-free", false)).


variable(variable(2)).
contains(variable(2), value(holding(o(1)))).
contains(variable(2), value(object_at(o(1), P))) :- place(P).



variable(variable(3)).
contains(variable(3), value(holding(o(2)))).
contains(variable(3), value(object_at(o(2), P))) :- place(P).

variable_has(variable(2), o(1)).
variable_has(variable(3), o(2)).

% actions
% Move
action(action(move(Pi, Pj))) :- connected(Pi, Pj), place(Pi), place(Pj).
precondition(action(move(Pi, Pj)), variable(0), value(at(Pi), true)) :- connected(Pi, Pj), place(Pi), place(Pj).
postcondition(action(move(Pi, Pj)), effect(unconditional), variable(0), value(at(Pj), true)) :- connected(Pi, Pj), place(Pi), place(Pj).
costs(action(move(Pi, Pj)), 1) :- connected(Pi, Pj), place(Pi), place(Pj).

% Pick
action(action(pick(Obj, P))) :- place(P), object(Obj).
precondition(action(pick(Obj, P)), variable(0), value(at(P), true)) :- place(P), object(Obj).
precondition(action(pick(Obj, P)), variable(1), value("hand-free", true)) :- place(P), object(Obj).
precondition(action(pick(Obj, P)), Var, value(object_at(Obj, P))) :- place(P), object(Obj), variable_has(Var, Obj).

postcondition(action(pick(Obj, P)), effect(unconditional), variable(1), value("hand-free", false)) :- place(P), object(Obj).
postcondition(action(pick(Obj, P)), effect(unconditional), Var, value(holding(Obj))) :- place(P), object(Obj), variable_has(Var, Obj).
costs(action(pick(Obj, P)), 1) :- place(P), object(Obj).

% Place


% initial state
initialState(variable(0), value(at(p(1)), true)).
initialState(variable(1), value("hand-free", true)).
initialState(variable(2), value(object_at(o(1), p(1)))).
% initialState(variable(2), value(holding(o(1)))).

{initialState(variable(3), value(object_at(o(2), P))) : predicted_place(P)} <= 1.

% goal
% goal(variable(0), value(at(p(3)), true)).
% goal(variable(2), value(holding(o(1)))).
goal(variable(3), value(holding(o(2)))).

% #show precondition/3.
