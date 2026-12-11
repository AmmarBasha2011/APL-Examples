# مثال 2045 — التوافيق والتباديل
# Combinations and permutations
# Demonstrates: comb، perm، factorial
#
# Run:  python apl.py examples/2045-math-comb-perm.apl

# التوافيق بتهمل الترتيب، والتباديل بتحسبه.
# math.comb و math.perm بيحسبوا العدد من غير ما يولّدوا القوائم.

استورد math

اطبع(math.factorial(5))
اطبع(math.comb(5, 2))
اطبع(math.perm(5, 2))

# اختيار 3 من 10
اطبع(math.comb(10, 3))

# اختيار كل الأعضاء = 1، واختيار صفر = 1
اطبع(math.comb(7, 7), math.comb(7, 0))

# كلمة مرور من 3 حروف من 26، والترتيب مهم
اطبع(math.perm(26, 3))

# الاحتمال: 2 صبي من 5 أطفال
اطبع(math.comb(5, 2) / 2 ** 5)

# المعاملات الكبيرة بتفضل صحيحة، مش عشري
اطبع(طول(نص(math.factorial(20))))
