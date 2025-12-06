# Fuzzy Logic Washing Machine Controller

A simple fuzzy logic system that determines washing time based on how dirty the clothes are and how much laundry you have.

## What it does

Takes two inputs:
- **Dirtiness** (0-10): how dirty the clothes are
- **LoadSize** (0-10): how much laundry there is

Outputs:
- **WashTime** (10-60 minutes): recommended wash duration

## Fuzzy vs Baseline

The fuzzy controller uses membership functions and rules to make decisions that feel more natural. The baseline method just uses a simple linear formula. Fuzzy logic handles edge cases better and mimics human reasoning.

## How to run

1. Open MATLAB and navigate to the `matlab/` folder
2. Run `simulate_fuzzy.m` to see the fuzzy controller in action
3. Run `compare_performance.m` to compare fuzzy vs baseline approaches

The fuzzy rules are documented in `docs/fuzzy_rules.txt`.

## Files

- `define_fis.m` - builds the fuzzy inference system
- `simulate_fuzzy.m` - tests the fuzzy controller
- `simulate_baseline.m` - simple non-fuzzy approach
- `compare_performance.m` - compares both methods
