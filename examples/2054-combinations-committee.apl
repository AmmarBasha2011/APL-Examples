# مثال 2054 — اختيار لجنة بالتوافيق
# Choose a committee with combinations
# Demonstrates: combinations، اختيار، ترتيب مش مهم
#
# Run:  python apl.py examples/2054-combinations-committee.apl

# combinations بترجع كل الاختيارات الممكنة، والترتيب جواها مش مهم.
# (أ, ب) و (ب, أ) اختيار واحد.

من itertools استورد combinations
استورد math

أعضاء = ["سارة", "علي", "بدر", "منى"]
لجان = list(combinations(أعضاء, 2))
اطبع(لجان)
اطبع(طول(لجان), math.comb(4, 2))

# مع نفسها: اختيار 3 من 3
اطبع(list(combinations(أعضاء, 3)))

# أزواج من الأرقام مجموعها 5
أرقام = [1, 2, 3, 4]
اطبع([ز لكل ز في combinations(أرقام, 2) لو sum(ز) == 5])

# مع التكرار: مسموح نفس العضو مرتين
من itertools استورد combinations_with_replacement
اطبع(list(combinations_with_replacement([1, 2], 2)))
