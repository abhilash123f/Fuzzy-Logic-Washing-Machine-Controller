fis = define_fis();

test_cases = [
    2, 3;
    5, 5;
    8, 7;
    3, 8;
    9, 9;
];

fuzzy_results = zeros(size(test_cases, 1), 1);
baseline_results = zeros(size(test_cases, 1), 1);

for i = 1:size(test_cases, 1)
    dirt = test_cases(i, 1);
    load = test_cases(i, 2);
    fuzzy_results(i) = evalfis(fis, [dirt, load]);
    baseline_results(i) = simulate_baseline(dirt, load);
end

fprintf('Comparison: Fuzzy vs Baseline\n');
fprintf('==============================\n');
for i = 1:size(test_cases, 1)
    fprintf('Test %d (D=%.1f, L=%.1f): Fuzzy=%.1f min, Baseline=%.1f min\n', ...
        i, test_cases(i,1), test_cases(i,2), fuzzy_results(i), baseline_results(i));
end

figure;
x = 1:size(test_cases, 1);
bar(x, [fuzzy_results, baseline_results]);
legend('Fuzzy', 'Baseline');
xlabel('Test Case');
ylabel('Wash Time (min)');
title('Fuzzy vs Baseline Comparison');
grid on;
