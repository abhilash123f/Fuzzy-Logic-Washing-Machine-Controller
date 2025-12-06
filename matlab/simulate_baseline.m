function wash_time = simulate_baseline(dirtiness, load_size)

a = 3.5;
b = 2.0;
base = 10;

wash_time = base + a * dirtiness + b * load_size;

end
