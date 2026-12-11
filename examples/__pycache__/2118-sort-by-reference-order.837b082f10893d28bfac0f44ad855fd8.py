
# apl-source:1
# مثال 2118 — ترتيب حسب قائمة مرجعية
# apl-source:2
# Sort by a reference order
# apl-source:3
# Demonstrates: قاموس المواضع، مفتاح، ترتيب مخصص
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2118-sort-by-reference-order.apl
# apl-source:6

# apl-source:7
# لو عندك ترتيب مفضل (أيام الأسبوع، أحجام الملابس)، حوّله لقاموس
# apl-source:8
# مواضع ورتّب بيه. العناصر اللي مش في القائمة بتروح الآخر.
# apl-source:9

# apl-source:10
الترتيب = ["S", "M", "L", "XL"]
# apl-source:11
المواضع = {قيمة: i for i, قيمة in enumerate(الترتيب)}
# apl-source:12

# apl-source:13
مقاسات = ["XL", "S", "L", "M", "XXL"]
# apl-source:14

# apl-source:15
print(sorted(مقاسات))
# apl-source:16
print(sorted(مقاسات, key=lambda م: المواضع.get(م, 99)))
# apl-source:17

# apl-source:18
# أيام الأسبوع بترتيب عربي
# apl-source:19
أيام = {"السبت": 0, "الحد": 1, "الاتنين": 2, "التلات": 3}
# apl-source:20
مبعثرة = ["التلات", "السبت", "الحد"]
# apl-source:21
print(sorted(مبعثرة, key=lambda ي: أيام[ي]))
# apl-source:22

# apl-source:23
# الأصناف اللي مش في الترتيب بترجع الآخر
# apl-source:24
print(sorted(مقاسات, key=lambda م: المواضع.get(م, 99)))
# apl-source:25

# apl-source:26
# أعلى قيمة في القائمة المرجعية
# apl-source:27
print(max(الترتيب, key=lambda ق: المواضع[ق]))
# apl-source:28
