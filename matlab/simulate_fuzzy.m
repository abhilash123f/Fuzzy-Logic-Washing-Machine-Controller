fis = define_fis();

test_cases = [
    2, 3;
    5, 5;
    8, 7;
    3, 8;
    9, 9;
];

fprintf('Fuzzy Washing Machine Results:\n');
fprintf('--------------------------------\n');

results = zeros(size(test_cases, 1), 1);

for i = 1:size(test_cases, 1)
    dirt = test_cases(i, 1);
    load = test_cases(i, 2);
    wash_time = evalfis(fis, [dirt, load]);
    results(i) = wash_time;
    fprintf('Dirtiness: %.1f, LoadSize: %.1f -> WashTime: %.1f min\n', dirt, load, wash_time);
end

figure;
gensurf(fis);
title('Fuzzy Controller Surface');
xlabel('Dirtiness');
ylabel('LoadSize');
zlabel('WashTime (min)');
