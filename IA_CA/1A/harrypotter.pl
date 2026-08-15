% Wizards
wizard(harry).
wizard(hermione).
wizard(ron).
wizard(draco).
wizard(luna).

% Houses
house(harry, gryffindor).
house(hermione, gryffindor).
house(ron, gryffindor).
house(draco, slytherin).
house(luna, ravenclaw).

% Skills
skill(harry, defence).
skill(harry, patronus).
skill(hermione, spells).
skill(hermione, potions).
skill(ron, defence).
skill(draco, curses).
skill(luna, creatures).

% Things they have
owns(harry, wand).
owns(harry, cloak).
owns(hermione, wand).
owns(hermione, time_turner).
owns(ron, wand).

% Current problem
situation(harry, dark_creature).
situation(hermione, potion_problem).
situation(ron, locked_door).
situation(draco, duel).
situation(luna, magical_creature).

% Harry uses Patronus for dark creatures
recommended_spell(Wizard, patronus) :-
    situation(Wizard, dark_creature),
    skill(Wizard, patronus).

% Luna can study magical creatures
recommended_action(Wizard, study_creature) :-
    situation(Wizard, magical_creature),
    skill(Wizard, creatures).

% Ron can open a locked door with his wand
recommended_spell(Wizard, alohomora) :-
    situation(Wizard, locked_door),
    owns(Wizard, wand).

% Gryffindor wizards are brave
brave(Wizard) :-
    house(Wizard, gryffindor).
