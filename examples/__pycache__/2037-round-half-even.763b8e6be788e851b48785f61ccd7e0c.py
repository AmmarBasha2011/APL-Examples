
# apl-source:1
# مثال 2037 — التقريب لنصف الزوجي
# apl-source:2
# Round to the even neighbour
# apl-source:3
# Demonstrates: round، تقريب البنوك، فرق عن التوقع
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2037-round-half-even.apl
# apl-source:6

# apl-source:7
# round في بايثون بتقرّب للنصف الزوجي لما تكون المسافة متساوية،
# apl-source:8
# مش للأعلى زي ما الناس متوقعة. ده مقصود، وبيقلل التراكم في الحسابات.
# apl-source:9

# apl-source:10
print(round(2.5), round(3.5), round(4.5), round(5.5))
# apl-source:11
print(round(-2.5), round(-3.5))
# apl-source:12

# apl-source:13
# اللي مش على النصف بيتقرّب عادي
# apl-source:14
print(round(2.4), round(2.6), round(2.51))
# apl-source:15

# apl-source:16
# عدد المنازل
# apl-source:17
print(round(3.14159, 2), round(1234.5678, -2))
# apl-source:18

# apl-source:19
# لو عايز تقريب نص فوق، استخدم Decimal مع ROUND_HALF_UP
# apl-source:20
import decimal
# apl-source:21
print(decimal.Decimal("2.5").quantize(decimal.Decimal("1"), rounding=decimal.ROUND_HALF_UP))
# apl-source:22
print(decimal.Decimal("3.5").quantize(decimal.Decimal("1"), rounding=decimal.ROUND_HALF_UP))
# apl-source:23
