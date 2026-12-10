# Project 12 | Statistical Business Analysis

Can a new purchasing follow-up process reduce delivery lead times?
This simulated pilot pairs before and after measurements for eight SKUs.

## Reproduce the analysis

1. Run [the pilot summary](01_pilot_summary.sql) in PostgreSQL.
2. Run \`python3 02_paired_confidence_interval.py\` from this folder.
   The script uses the Python standard library.

## Results

Mean lead time fell from 5.25 to 4.25 days. Five SKUs improved,
two stayed the same, and one worsened. The mean paired change
(after minus before) was -1.00 day, with a 95% t-based confidence
interval of [-2.09, +0.09] days.

The interval assumes independent SKU-level differences and uses a
t approximation with seven degrees of freedom. It includes zero.
The small simulated sample and the before-and-after design without a
control group limit causal interpretation. A larger controlled pilot
would provide better evidence for a rollout decision.
