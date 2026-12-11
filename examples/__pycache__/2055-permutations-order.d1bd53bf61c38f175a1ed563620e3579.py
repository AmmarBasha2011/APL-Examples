
# apl-source:1
# مثال 2055 — ترتيب مهم في التباديل
# apl-source:2
# Order matters in permutations
# apl-source:3
# Demonstrates: permutations، ترتيب، عدد النواتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2055-permutations-order.apl
# apl-source:6

# apl-source:7
# permutations بترجع كل الترتيبات الممكنة، فـ (أ, ب) غير (ب, أ).
# apl-source:8
# العدد = ن! / (ن-ر)!، وmath.perm بتحسبه على طول.
# apl-source:9

# apl-source:10
from itertools import permutations
# apl-source:11
import math
# apl-source:12

# apl-source:13
print(list(permutations("abc")))
# apl-source:14
print(len(list(permutations("abc"))), math.perm(3))
# apl-source:15

# apl-source:16
# ترتيب جزئي: اختيار وترتيب 2 من 3
# apl-source:17
print(list(permutations("abc", 2)))
# apl-source:18

# apl-source:19
# كل ترتيبات 3 أرقام
# apl-source:20
print(list(permutations([1, 2, 3])))
# apl-source:21

# apl-source:22
# لو فيه عناصر مكررة، التباديل هتتكرر
# apl-source:23
print(len(list(permutations("aab"))))
# apl-source:24
print(len(set(permutations("aab"))))
# apl-source:25
