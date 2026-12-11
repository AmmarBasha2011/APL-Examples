
# apl-source:1
# مثال 2041 — جمع كسور بدقة
# apl-source:2
# Add fractions exactly
# apl-source:3
# Demonstrates: Fraction، اختزال، مقارنة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2041-exact-fraction-vs-float.apl
# apl-source:6

# apl-source:7
# Fraction بتحفظ الكسر كبسط ومقام، فالنتيجة مظبوطة مش تقريبية.
# apl-source:8
# وهي بختزل لوحدها.
# apl-source:9

# apl-source:10
from fractions import Fraction
# apl-source:11

# apl-source:12
print(Fraction(1, 3) + Fraction(1, 6))
# apl-source:13
print(Fraction(1, 2) + Fraction(1, 2))
# apl-source:14
print(Fraction(3, 4) * Fraction(4, 3))
# apl-source:15

# apl-source:16
# المقام والبسط
# apl-source:17
ك = Fraction(6, 8)
# apl-source:18
print(ك, ك.numerator, ك.denominator)
# apl-source:19

# apl-source:20
# من عشري لكسر: 0.75 هي 3/4
# apl-source:21
print(Fraction("0.75"), Fraction(0.5))
# apl-source:22

# apl-source:23
# المقارنة مظبوطة، و float بيغلط
# apl-source:24
print(Fraction(1, 10) + Fraction(2, 10) == Fraction(3, 10))
# apl-source:25
print(0.30000000000000004 == 0.3)
# apl-source:26

# apl-source:27
# مجموع كسور متتابعة
# apl-source:28
مجموع = sum([Fraction(1, ن) for ن in range(1, 5)])
# apl-source:29
print(مجموع, float(مجموع))
# apl-source:30
