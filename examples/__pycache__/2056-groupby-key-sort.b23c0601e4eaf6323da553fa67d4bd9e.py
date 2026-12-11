
# apl-source:1
# مثال 2056 — تجميع سجلات بمفتاح
# apl-source:2
# Group records by a key
# apl-source:3
# Demonstrates: groupby، ترتيب قبل التجميع، سجلات
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2056-groupby-key-sort.apl
# apl-source:6

# apl-source:7
# groupby بتجمّع المتتالي بس، فلازم ترتب بالمفتاح الأول.
# apl-source:8
# من غير ترتيب، نفس المفتاح ممكن يطلع في أكتر من مجموعة.
# apl-source:9

# apl-source:10
from itertools import groupby
# apl-source:11

# apl-source:12
مبيعات = [
    # apl-source:13
    ("قاهرة", 120),
    # apl-source:14
    ("جيزة", 80),
    # apl-source:15
    ("قاهرة", 60),
    # apl-source:16
    ("جيزة", 40),
    # apl-source:17
    ("أسكندرية", 30),
# apl-source:18
]
# apl-source:19

# apl-source:20
مفتاح_المدينة = lambda س: س[0]
# apl-source:21
مرتب = sorted(مبيعات, key=مفتاح_المدينة)
# apl-source:22
for مدينة, سجلات in groupby(مرتب, key=مفتاح_المدينة):
    # apl-source:23
    صفوف = list(سجلات)
    # apl-source:24
    print(مدينة, ":", sum(صف[1] for صف in صفوف), "من", len(صفوف), "عملية")
# apl-source:25

# apl-source:26
# من غير ترتيب، القاهرة بتطلع مرتين
# apl-source:27
for مدينة, سجلات in groupby(مبيعات, key=مفتاح_المدينة):
    # apl-source:28
    print(مدينة, len(list(سجلات)))
# apl-source:29
