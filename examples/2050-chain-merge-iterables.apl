# مثال 2050 — ضم تسلسلات متفرقة
# Chain separate sequences
# Demonstrates: chain، from_iterable، تفكيك
#
# Run:  python apl.py examples/2050-chain-merge-iterables.apl

# chain بتمشي على تسلسل ورا التاني من غير ما تبني قائمة وسطية.
# from_iterable بتاخد قائمة قوائم وتفكها مستوى واحد.

من itertools استورد chain

أ = [1, 2, 3]
ب = [4, 5]

اطبع(list(chain(أ, ب)))
اطبع(list(chain(أ, "سص", (9,))))

# مستوى واحد من قائمة قوائم
قوائم = [[1, 2], [3], [], [4, 5]]
اطبع(list(chain.from_iterable(قوائم)))

# من غير مكتبة: + بين قائمتين بيعمل قائمة جديدة
اطبع(أ + ب)

# بس chain مش بتبني قائمة، فبتنفع على تسلسلات طويلة
عدّاد = chain([1], [2], [3])
اطبع(sum(عدّاد))

# تسطيح مستوى واحد بمجموع القوائم
اطبع(sum(قوائم, []))
