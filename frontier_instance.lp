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

{connected(Pi, Pj) : predicted_place(Pj)} <= 1 :- frontier(F), place(Pi), connected(Pi, F).

variable(variable(0)).
contains(variable(0), value(at(Pi), true)) :- place(Pi).


% actions
action(action(move(Pi, Pj))) :- connected(Pi, Pj), place(Pi), place(Pj).
precondition(action(move(Pi, Pj)), variable(0), value(at(Pi), true)) :- connected(Pi, Pj), place(Pi), place(Pj).
postcondition(action(move(Pi, Pj)), effect(unconditional), variable(0), value(at(Pj), true)) :- connected(Pi, Pj), place(Pi), place(Pj).
costs(action(move(Pi, Pj)), 1) :- connected(Pi, Pj), place(Pi), place(Pj).

% initial state
initialState(variable(0), value(at(p(1)), true)).

% goal
% goal(variable(0), value(at(p(3)), true)).
goal(variable(0), value(at(p(4)), true)).

#show connected/2.
