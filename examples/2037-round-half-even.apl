# مثال 2037 — التقريب لنصف الزوجي
# Round to the even neighbour
# Demonstrates: round، تقريب البنوك، فرق عن التوقع
#
# Run:  python apl.py examples/2037-round-half-even.apl

# round في بايثون بتقرّب للنصف الزوجي لما تكون المسافة متساوية،
# مش للأعلى زي ما الناس متوقعة. ده مقصود، وبيقلل التراكم في الحسابات.

اطبع(round(2.5), round(3.5), round(4.5), round(5.5))
اطبع(round(-2.5), round(-3.5))

# اللي مش على النصف بيتقرّب عادي
اطبع(round(2.4), round(2.6), round(2.51))

# عدد المنازل
اطبع(round(3.14159, 2), round(1234.5678, -2))

# لو عايز تقريب نص فوق، استخدم Decimal مع ROUND_HALF_UP
استورد decimal
اطبع(decimal.Decimal("2.5").quantize(decimal.Decimal("1"), rounding=decimal.ROUND_HALF_UP))
اطبع(decimal.Decimal("3.5").quantize(decimal.Decimal("1"), rounding=decimal.ROUND_HALF_UP))
