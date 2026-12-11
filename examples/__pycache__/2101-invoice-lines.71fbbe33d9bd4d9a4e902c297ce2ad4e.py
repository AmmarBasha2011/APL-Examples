
# apl-source:1
# مثال 2101 — فاتورة ببنودها
# apl-source:2
# An invoice with line items
# apl-source:3
# Demonstrates: قوايم سجلات، مجموع، تنسيق جدول
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2101-invoice-lines.apl
# apl-source:6

# apl-source:7
# كل بند اسم وكمية وسعر. المجموع لكل بند، وبعدين مجموع الفاتورة.
# apl-source:8
# التنسيق بيخلي الأعمدة تصطف.
# apl-source:9

# apl-source:10
بنود = [
    # apl-source:11
    {"اسم": "كتاب", "كمية": 2, "سعر": 45.5},
    # apl-source:12
    {"اسم": "قلم", "كمية": 10, "سعر": 3.25},
    # apl-source:13
    {"اسم": "شنطة", "كمية": 1, "سعر": 120},
# apl-source:14
]
# apl-source:15

# apl-source:16
print("{:<10}{:>6}{:>8}{:>10}".format("الصنف", "الكمية", "السعر", "الإجمالي"))
# apl-source:17
for بند in بنود:
    # apl-source:18
    إجمالي = بند["كمية"] * بند["سعر"]
    # apl-source:19
    print("{:<10}{:>6}{:>8.2f}{:>10.2f}".format(بند["اسم"], بند["كمية"], بند["سعر"], إجمالي))
# apl-source:20

# apl-source:21
المجموع = sum([ب["كمية"] * ب["سعر"] for ب in بنود])
# apl-source:22
print("المجموع:", round(المجموع, 2))
# apl-source:23

# apl-source:24
# أغلى بند
# apl-source:25
print(max(بنود, key=lambda ب: ب["كمية"] * ب["سعر"])["اسم"])
# apl-source:26

# apl-source:27
# عدد القطع
# apl-source:28
print(sum([ب["كمية"] for ب in بنود]))
# apl-source:29
