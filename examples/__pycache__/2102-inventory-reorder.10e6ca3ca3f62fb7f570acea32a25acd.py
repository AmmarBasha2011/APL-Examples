
# apl-source:1
# مثال 2102 — مخزون وحد إعادة الطلب
# apl-source:2
# Inventory and reorder points
# apl-source:3
# Demonstrates: قاموس، فلترة، مقارنة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2102-inventory-reorder.apl
# apl-source:6

# apl-source:7
# كل صنف له كمية وحد أدنى. اللي كميته أقل من الحد محتاج طلب،
# apl-source:8
# والكمية المطلوبة بتغطي لحد الحد الأدنى × 2.
# apl-source:9

# apl-source:10
المخزون = {
    # apl-source:11
    "كتاب": {"كمية": 12, "حد": 20},
    # apl-source:12
    "قلم": {"كمية": 80, "حد": 30},
    # apl-source:13
    "شنطة": {"كمية": 3, "حد": 10},
# apl-source:14
}
# apl-source:15

# apl-source:16
def محتاج_طلب(صنف):
    # apl-source:17
    return صنف["كمية"] < صنف["حد"]
# apl-source:18

# apl-source:19
الناقص = {اسم: ب for اسم, ب in المخزون.items() if محتاج_طلب(ب)}
# apl-source:20
print(sorted(الناقص))
# apl-source:21

# apl-source:22
# الكمية المطلوبة لكل صنف
# apl-source:23
for اسم, ب in الناقص.items():
    # apl-source:24
    print(اسم, "مطلوب", ب["حد"] * 2 - ب["كمية"])
# apl-source:25

# apl-source:26
# إجمالي الوحدات في المخزن
# apl-source:27
print(sum([ب["كمية"] for ب in المخزون.values()]))
# apl-source:28

# apl-source:29
# الأصناف المرتبة بالأقل نسبة للمخزون
# apl-source:30
print(sorted(المخزون, key=lambda ا: المخزون[ا]["كمية"] / المخزون[ا]["حد"]))
# apl-source:31
