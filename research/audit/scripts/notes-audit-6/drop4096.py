# every odd x in [3,4095] reaches a value < x under the shortened map
for x in range(3, 4096, 2):
    y = x
    while y >= x:
        y = y//2 if y % 2 == 0 else (3*y+1)//2
print('all odd 3..4095 drop strictly: ok')
