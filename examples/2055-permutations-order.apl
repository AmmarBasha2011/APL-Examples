# مثال 2055 — ترتيب مهم في التباديل
# Order matters in permutations
# Demonstrates: permutations، ترتيب، عدد النواتج
#
# Run:  python apl.py examples/2055-permutations-order.apl

# permutations بترجع كل الترتيبات الممكنة، فـ (أ, ب) غير (ب, أ).
# العدد = ن! / (ن-ر)!، وmath.perm بتحسبه على طول.

من itertools استورد permutations
استورد math

اطبع(list(permutations("abc")))
اطبع(طول(list(permutations("abc"))), math.perm(3))

# ترتيب جزئي: اختيار وترتيب 2 من 3
اطبع(list(permutations("abc", 2)))

# كل ترتيبات 3 أرقام
اطبع(list(permutations([1, 2, 3])))

# لو فيه عناصر مكررة، التباديل هتتكرر
اطبع(طول(list(permutations("aab"))))
اطبع(len(set(permutations("aab"))))
