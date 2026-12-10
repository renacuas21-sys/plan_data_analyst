from math import sqrt
from statistics import mean, stdev

before = [6, 5, 4, 8, 3, 7, 5, 4]
after = [4, 4, 4, 5, 4, 5, 4, 4]

changes = [end - start for start, end in zip(before, after)]
average = mean(changes)
standard_error = stdev(changes) / sqrt(len(changes))
t_critical = 2.364624  # Two-sided 95% interval, 7 degrees of freedom.
margin = t_critical * standard_error

print(f"Mean change (after - before): {average:+.2f} days")
print(f"95% CI: [{average - margin:+.2f}, {average + margin:+.2f}] days")
