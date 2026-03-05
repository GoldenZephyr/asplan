% variables
variable(variable(0)).
contains(variable(0), value("at(p1)", true)).
contains(variable(0), value("at(p2)", true)).
contains(variable(0), value("at(p3)", true)).
contains(variable(0), value("at(p4)", true)).
contains(variable(0), value("at(p5)", true)).
contains(variable(0), value("at(p6)", true)).

variable(variable(1)).
contains(variable(1), value("hand-free", true)).
contains(variable(1), value("hand-free", false)).

variable(variable(2)).
contains(variable(2), value("holding(box1)", true)).
contains(variable(2), value("obj-at(box1, p1)", true)).
contains(variable(2), value("obj-at(box1, p2)", true)).
contains(variable(2), value("obj-at(box1, p3)", true)).
contains(variable(2), value("obj-at(box1, p4)", true)).
contains(variable(2), value("obj-at(box1, p5)", true)).
contains(variable(2), value("obj-at(box1, p6)", true)).

% actions
action(action(("move", "p1", "p2"))).
precondition(action(("move", "p1", "p2")), variable(0), value("at(p1)", true)).
postcondition(action(("move", "p1", "p2")), effect(unconditional), variable(0), value("at(p2)", true)).
costs(action(("move", "p1", "p2")), 1).

action(action(("move", "p1", "p4"))).
precondition(action(("move", "p1", "p4")), variable(0), value("at(p1)", true)).
postcondition(action(("move", "p1", "p4")), effect(unconditional), variable(0), value("at(p4)", true)).
costs(action(("move", "p1", "p4")), 1).

action(action(("move", "p2", "p1"))).
precondition(action(("move", "p2", "p1")), variable(0), value("at(p2)", true)).
postcondition(action(("move", "p2", "p1")), effect(unconditional), variable(0), value("at(p1)", true)).
costs(action(("move", "p2", "p1")), 1).

action(action(("move", "p2", "p3"))).
precondition(action(("move", "p2", "p3")), variable(0), value("at(p2)", true)).
postcondition(action(("move", "p2", "p3")), effect(unconditional), variable(0), value("at(p3)", true)).
costs(action(("move", "p2", "p3")), 1).

action(action(("move", "p2", "p5"))).
precondition(action(("move", "p2", "p5")), variable(0), value("at(p2)", true)).
postcondition(action(("move", "p2", "p5")), effect(unconditional), variable(0), value("at(p5)", true)).
costs(action(("move", "p2", "p5")), 1).

action(action(("move", "p3", "p2"))).
precondition(action(("move", "p3", "p2")), variable(0), value("at(p3)", true)).
postcondition(action(("move", "p3", "p2")), effect(unconditional), variable(0), value("at(p2)", true)).
costs(action(("move", "p3", "p2")), 1).

action(action(("move", "p3", "p6"))).
precondition(action(("move", "p3", "p6")), variable(0), value("at(p3)", true)).
postcondition(action(("move", "p3", "p6")), effect(unconditional), variable(0), value("at(p6)", true)).
costs(action(("move", "p3", "p6")), 1).

action(action(("move", "p4", "p1"))).
precondition(action(("move", "p4", "p1")), variable(0), value("at(p4)", true)).
postcondition(action(("move", "p4", "p1")), effect(unconditional), variable(0), value("at(p1)", true)).
costs(action(("move", "p4", "p1")), 1).

action(action(("move", "p4", "p5"))).
precondition(action(("move", "p4", "p5")), variable(0), value("at(p4)", true)).
postcondition(action(("move", "p4", "p5")), effect(unconditional), variable(0), value("at(p5)", true)).
costs(action(("move", "p4", "p5")), 1).

action(action(("move", "p5", "p2"))).
precondition(action(("move", "p5", "p2")), variable(0), value("at(p5)", true)).
postcondition(action(("move", "p5", "p2")), effect(unconditional), variable(0), value("at(p2)", true)).
costs(action(("move", "p5", "p2")), 1).

action(action(("move", "p5", "p4"))).
precondition(action(("move", "p5", "p4")), variable(0), value("at(p5)", true)).
postcondition(action(("move", "p5", "p4")), effect(unconditional), variable(0), value("at(p4)", true)).
costs(action(("move", "p5", "p4")), 1).

action(action(("move", "p5", "p6"))).
precondition(action(("move", "p5", "p6")), variable(0), value("at(p5)", true)).
postcondition(action(("move", "p5", "p6")), effect(unconditional), variable(0), value("at(p6)", true)).
costs(action(("move", "p5", "p6")), 1).

action(action(("move", "p6", "p3"))).
precondition(action(("move", "p6", "p3")), variable(0), value("at(p6)", true)).
postcondition(action(("move", "p6", "p3")), effect(unconditional), variable(0), value("at(p3)", true)).
costs(action(("move", "p6", "p3")), 1).

action(action(("move", "p6", "p5"))).
precondition(action(("move", "p6", "p5")), variable(0), value("at(p6)", true)).
postcondition(action(("move", "p6", "p5")), effect(unconditional), variable(0), value("at(p5)", true)).
costs(action(("move", "p6", "p5")), 1).

action(action(("pick", "box1", "p1"))).
precondition(action(("pick", "box1", "p1")), variable(0), value("at(p1)", true)).
precondition(action(("pick", "box1", "p1")), variable(1), value("hand-free", true)).
precondition(action(("pick", "box1", "p1")), variable(2), value("obj-at(box1, p1)", true)).
postcondition(action(("pick", "box1", "p1")), effect(unconditional), variable(1), value("hand-free", false)).
postcondition(action(("pick", "box1", "p1")), effect(unconditional), variable(2), value("holding(box1)", true)).
costs(action(("pick", "box1", "p1")), 1).

action(action(("pick", "box1", "p2"))).
precondition(action(("pick", "box1", "p2")), variable(0), value("at(p2)", true)).
precondition(action(("pick", "box1", "p2")), variable(1), value("hand-free", true)).
precondition(action(("pick", "box1", "p2")), variable(2), value("obj-at(box1, p2)", true)).
postcondition(action(("pick", "box1", "p2")), effect(unconditional), variable(1), value("hand-free", false)).
postcondition(action(("pick", "box1", "p2")), effect(unconditional), variable(2), value("holding(box1)", true)).
costs(action(("pick", "box1", "p2")), 1).

action(action(("pick", "box1", "p3"))).
precondition(action(("pick", "box1", "p3")), variable(0), value("at(p3)", true)).
precondition(action(("pick", "box1", "p3")), variable(1), value("hand-free", true)).
precondition(action(("pick", "box1", "p3")), variable(2), value("obj-at(box1, p3)", true)).
postcondition(action(("pick", "box1", "p3")), effect(unconditional), variable(1), value("hand-free", false)).
postcondition(action(("pick", "box1", "p3")), effect(unconditional), variable(2), value("holding(box1)", true)).
costs(action(("pick", "box1", "p3")), 1).

action(action(("pick", "box1", "p4"))).
precondition(action(("pick", "box1", "p4")), variable(0), value("at(p4)", true)).
precondition(action(("pick", "box1", "p4")), variable(1), value("hand-free", true)).
precondition(action(("pick", "box1", "p4")), variable(2), value("obj-at(box1, p4)", true)).
postcondition(action(("pick", "box1", "p4")), effect(unconditional), variable(1), value("hand-free", false)).
postcondition(action(("pick", "box1", "p4")), effect(unconditional), variable(2), value("holding(box1)", true)).
costs(action(("pick", "box1", "p4")), 1).

action(action(("pick", "box1", "p5"))).
precondition(action(("pick", "box1", "p5")), variable(0), value("at(p5)", true)).
precondition(action(("pick", "box1", "p5")), variable(1), value("hand-free", true)).
precondition(action(("pick", "box1", "p5")), variable(2), value("obj-at(box1, p5)", true)).
postcondition(action(("pick", "box1", "p5")), effect(unconditional), variable(1), value("hand-free", false)).
postcondition(action(("pick", "box1", "p5")), effect(unconditional), variable(2), value("holding(box1)", true)).
costs(action(("pick", "box1", "p5")), 1).

action(action(("pick", "box1", "p6"))).
precondition(action(("pick", "box1", "p6")), variable(0), value("at(p6)", true)).
precondition(action(("pick", "box1", "p6")), variable(1), value("hand-free", true)).
precondition(action(("pick", "box1", "p6")), variable(2), value("obj-at(box1, p6)", true)).
postcondition(action(("pick", "box1", "p6")), effect(unconditional), variable(1), value("hand-free", false)).
postcondition(action(("pick", "box1", "p6")), effect(unconditional), variable(2), value("holding(box1)", true)).
costs(action(("pick", "box1", "p6")), 1).

action(action(("place-obj", "box1", "p1"))).
precondition(action(("place-obj", "box1", "p1")), variable(0), value("at(p1)", true)).
precondition(action(("place-obj", "box1", "p1")), variable(2), value("holding(box1)", true)).
postcondition(action(("place-obj", "box1", "p1")), effect(unconditional), variable(1), value("hand-free", true)).
postcondition(action(("place-obj", "box1", "p1")), effect(unconditional), variable(2), value("obj-at(box1, p1)", true)).
costs(action(("place-obj", "box1", "p1")), 1).

action(action(("place-obj", "box1", "p2"))).
precondition(action(("place-obj", "box1", "p2")), variable(0), value("at(p2)", true)).
precondition(action(("place-obj", "box1", "p2")), variable(2), value("holding(box1)", true)).
postcondition(action(("place-obj", "box1", "p2")), effect(unconditional), variable(1), value("hand-free", true)).
postcondition(action(("place-obj", "box1", "p2")), effect(unconditional), variable(2), value("obj-at(box1, p2)", true)).
costs(action(("place-obj", "box1", "p2")), 1).

action(action(("place-obj", "box1", "p3"))).
precondition(action(("place-obj", "box1", "p3")), variable(0), value("at(p3)", true)).
precondition(action(("place-obj", "box1", "p3")), variable(2), value("holding(box1)", true)).
postcondition(action(("place-obj", "box1", "p3")), effect(unconditional), variable(1), value("hand-free", true)).
postcondition(action(("place-obj", "box1", "p3")), effect(unconditional), variable(2), value("obj-at(box1, p3)", true)).
costs(action(("place-obj", "box1", "p3")), 1).

action(action(("place-obj", "box1", "p4"))).
precondition(action(("place-obj", "box1", "p4")), variable(0), value("at(p4)", true)).
precondition(action(("place-obj", "box1", "p4")), variable(2), value("holding(box1)", true)).
postcondition(action(("place-obj", "box1", "p4")), effect(unconditional), variable(1), value("hand-free", true)).
postcondition(action(("place-obj", "box1", "p4")), effect(unconditional), variable(2), value("obj-at(box1, p4)", true)).
costs(action(("place-obj", "box1", "p4")), 1).

action(action(("place-obj", "box1", "p5"))).
precondition(action(("place-obj", "box1", "p5")), variable(0), value("at(p5)", true)).
precondition(action(("place-obj", "box1", "p5")), variable(2), value("holding(box1)", true)).
postcondition(action(("place-obj", "box1", "p5")), effect(unconditional), variable(1), value("hand-free", true)).
postcondition(action(("place-obj", "box1", "p5")), effect(unconditional), variable(2), value("obj-at(box1, p5)", true)).
costs(action(("place-obj", "box1", "p5")), 1).

action(action(("place-obj", "box1", "p6"))).
precondition(action(("place-obj", "box1", "p6")), variable(0), value("at(p6)", true)).
precondition(action(("place-obj", "box1", "p6")), variable(2), value("holding(box1)", true)).
postcondition(action(("place-obj", "box1", "p6")), effect(unconditional), variable(1), value("hand-free", true)).
postcondition(action(("place-obj", "box1", "p6")), effect(unconditional), variable(2), value("obj-at(box1, p6)", true)).
costs(action(("place-obj", "box1", "p6")), 1).

% mutex groups
mutexGroup(mutexGroup(0)).
contains(mutexGroup(0), variable(1), value("hand-free", true)).
contains(mutexGroup(0), variable(2), value("holding(box1)", true)).

% initial state
initialState(variable(0), value("at(p1)", true)).
initialState(variable(1), value("hand-free", true)).
initialState(variable(2), value("obj-at(box1, p6)", true)).

% goal
goal(variable(2), value("obj-at(box1, p1)", true)).
