
# apl-source:1
# مثال 2045 — التوافيق والتباديل
# apl-source:2
# Combinations and permutations
# apl-source:3
# Demonstrates: comb، perm، factorial
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2045-math-comb-perm.apl
# apl-source:6

# apl-source:7
# التوافيق بتهمل الترتيب، والتباديل بتحسبه.
# apl-source:8
# math.comb و math.perm بيحسبوا العدد من غير ما يولّدوا القوائم.
# apl-source:9

# apl-source:10
import math
# apl-source:11

# apl-source:12
print(math.factorial(5))
# apl-source:13
print(math.comb(5, 2))
# apl-source:14
print(math.perm(5, 2))
# apl-source:15

# apl-source:16
# اختيار 3 من 10
# apl-source:17
print(math.comb(10, 3))
# apl-source:18

# apl-source:19
# اختيار كل الأعضاء = 1، واختيار صفر = 1
# apl-source:20
print(math.comb(7, 7), math.comb(7, 0))
# apl-source:21

# apl-source:22
# كلمة مرور من 3 حروف من 26، والترتيب مهم
# apl-source:23
print(math.perm(26, 3))
# apl-source:24

# apl-source:25
# الاحتمال: 2 صبي من 5 أطفال
# apl-source:26
print(math.comb(5, 2) / 2 ** 5)
# apl-source:27

# apl-source:28
# المعاملات الكبيرة بتفضل صحيحة، مش عشري
# apl-source:29
print(len(str(math.factorial(20))))
# apl-source:30
