
# apl-source:1
# مثال 2054 — اختيار لجنة بالتوافيق
# apl-source:2
# Choose a committee with combinations
# apl-source:3
# Demonstrates: combinations، اختيار، ترتيب مش مهم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2054-combinations-committee.apl
# apl-source:6

# apl-source:7
# combinations بترجع كل الاختيارات الممكنة، والترتيب جواها مش مهم.
# apl-source:8
# (أ, ب) و (ب, أ) اختيار واحد.
# apl-source:9

# apl-source:10
from itertools import combinations
# apl-source:11
import math
# apl-source:12

# apl-source:13
أعضاء = ["سارة", "علي", "بدر", "منى"]
# apl-source:14
لجان = list(combinations(أعضاء, 2))
# apl-source:15
print(لجان)
# apl-source:16
print(len(لجان), math.comb(4, 2))
# apl-source:17

# apl-source:18
# مع نفسها: اختيار 3 من 3
# apl-source:19
print(list(combinations(أعضاء, 3)))
# apl-source:20

# apl-source:21
# أزواج من الأرقام مجموعها 5
# apl-source:22
أرقام = [1, 2, 3, 4]
# apl-source:23
print([ز for ز in combinations(أرقام, 2) if sum(ز) == 5])
# apl-source:24

# apl-source:25
# مع التكرار: مسموح نفس العضو مرتين
# apl-source:26
from itertools import combinations_with_replacement
# apl-source:27
print(list(combinations_with_replacement([1, 2], 2)))
# apl-source:28
