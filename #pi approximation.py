#pi approximation
import math
import numpy as np
pi_sum = 0
i = 0
m = 1000 #set number of terms
while i <= m:
    partition = 4*(-1)**i/(2*i+1)
    pi_sum += partition
    i += 1

diff = abs(pi_sum - math.pi)

print(pi_sum)
print(math.pi)
print(diff)