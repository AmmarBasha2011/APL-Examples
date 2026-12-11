# مثال 2041 — جمع كسور بدقة
# Add fractions exactly
# Demonstrates: Fraction، اختزال، مقارنة
#
# Run:  python apl.py examples/2041-exact-fraction-vs-float.apl

# Fraction بتحفظ الكسر كبسط ومقام، فالنتيجة مظبوطة مش تقريبية.
# وهي بختزل لوحدها.

من fractions استورد Fraction

اطبع(Fraction(1, 3) + Fraction(1, 6))
اطبع(Fraction(1, 2) + Fraction(1, 2))
اطبع(Fraction(3, 4) * Fraction(4, 3))

# المقام والبسط
ك = Fraction(6, 8)
اطبع(ك, ك.numerator, ك.denominator)

# من عشري لكسر: 0.75 هي 3/4
اطبع(Fraction("0.75"), Fraction(0.5))

# المقارنة مظبوطة، و float بيغلط
اطبع(Fraction(1, 10) + Fraction(2, 10) == Fraction(3, 10))
اطبع(0.1 + 0.2 == 0.3)

# مجموع كسور متتابعة
مجموع = sum([Fraction(1, ن) لكل ن في نطاق(1, 5)])
اطبع(مجموع, float(مجموع))
