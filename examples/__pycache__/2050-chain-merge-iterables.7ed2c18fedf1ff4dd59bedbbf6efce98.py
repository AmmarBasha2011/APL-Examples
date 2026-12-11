
# apl-source:1
# مثال 2050 — ضم تسلسلات متفرقة
# apl-source:2
# Chain separate sequences
# apl-source:3
# Demonstrates: chain، from_iterable، تفكيك
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2050-chain-merge-iterables.apl
# apl-source:6

# apl-source:7
# chain بتمشي على تسلسل ورا التاني من غير ما تبني قائمة وسطية.
# apl-source:8
# from_iterable بتاخد قائمة قوائم وتفكها مستوى واحد.
# apl-source:9

# apl-source:10
from itertools import chain
# apl-source:11

# apl-source:12
أ = [1, 2, 3]
# apl-source:13
ب = [4, 5]
# apl-source:14

# apl-source:15
print(list(chain(أ, ب)))
# apl-source:16
print(list(chain(أ, "سص", (9,))))
# apl-source:17

# apl-source:18
# مستوى واحد من قائمة قوائم
# apl-source:19
قوائم = [[1, 2], [3], [], [4, 5]]
# apl-source:20
print(list(chain.from_iterable(قوائم)))
# apl-source:21

# apl-source:22
# من غير مكتبة: + بين قائمتين بيعمل قائمة جديدة
# apl-source:23
print(أ + ب)
# apl-source:24

# apl-source:25
# بس chain مش بتبني قائمة، فبتنفع على تسلسلات طويلة
# apl-source:26
عدّاد = chain([1], [2], [3])
# apl-source:27
print(sum(عدّاد))
# apl-source:28

# apl-source:29
# تسطيح مستوى واحد بمجموع القوائم
# apl-source:30
print(sum(قوائم, []))
# apl-source:31
