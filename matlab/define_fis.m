function fis = define_fis()

fis = mamfis('Name', 'WashingMachine');

fis = addInput(fis, [0 10], 'Name', 'Dirtiness');
fis = addMF(fis, 'Dirtiness', 'trimf', [0 0 5], 'Name', 'Low');
fis = addMF(fis, 'Dirtiness', 'trimf', [2 5 8], 'Name', 'Medium');
fis = addMF(fis, 'Dirtiness', 'trimf', [5 10 10], 'Name', 'High');

fis = addInput(fis, [0 10], 'Name', 'LoadSize');
fis = addMF(fis, 'LoadSize', 'trimf', [0 0 4], 'Name', 'Small');
fis = addMF(fis, 'LoadSize', 'trimf', [2 5 8], 'Name', 'Medium');
fis = addMF(fis, 'LoadSize', 'trimf', [6 10 10], 'Name', 'Large');

fis = addOutput(fis, [10 60], 'Name', 'WashTime');
fis = addMF(fis, 'WashTime', 'trimf', [10 10 25], 'Name', 'Short');
fis = addMF(fis, 'WashTime', 'trimf', [15 25 35], 'Name', 'Normal');
fis = addMF(fis, 'WashTime', 'trimf', [30 40 50], 'Name', 'Long');
fis = addMF(fis, 'WashTime', 'trimf', [45 60 60], 'Name', 'VeryLong');

rules = [
    1 1 1 1 1;
    1 2 2 1 1;
    2 1 2 1 1;
    2 2 2 1 1;
    2 3 3 1 1;
    3 2 3 1 1;
    3 3 4 1 1;
];

fis = addRule(fis, rules);

end
