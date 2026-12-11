
# apl-source:1
# مثال 2124 — تقسيم قائمة لدفعات
# apl-source:2
# Split a list into batches
# apl-source:3
# Demonstrates: تقطيع، نطاق بخطوة، باقي
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2124-batch-list.apl
# apl-source:6

# apl-source:7
# التقطيع بخطوة بيعمل الدفعات في سطر واحد.
# apl-source:8
# ولو العدد مش من مضاعفات حجم الدفعة، آخر دفعة بتطلع أصغر.
# apl-source:9

# apl-source:10
def دفعات(ق, حجم):
    # apl-source:11
    return [ق[ب:ب + حجم] for ب in range(0, len(ق), حجم)]
# apl-source:12

# apl-source:13
print(دفعات([1, 2, 3, 4, 5, 6, 7], 3))
# apl-source:14
print(دفعات([1, 2, 3], 3))
# apl-source:15
print(دفعات([], 2))
# apl-source:16

# apl-source:17
# عدد الدفعات = السقف(الطول / الحجم)
# apl-source:18
def عدد_الدفعات(ن, حجم):
    # apl-source:19
    return (ن + حجم - 1) // حجم
# apl-source:20

# apl-source:21
print(عدد_الدفعات(7, 3), عدد_الدفعات(9, 3))
# apl-source:22

# apl-source:23
# توزيع بالتناوب: عنصر لكل دفعة بالترتيب
# apl-source:24
def بالتناوب(ق, عدد):
    # apl-source:25
    دفعات_ = [[] for _ in range(عدد)]
    # apl-source:26
    for i, ع in enumerate(ق):
        # apl-source:27
        دفعات_[i % عدد].append(ع)
    # apl-source:28
    return دفعات_
# apl-source:29

# apl-source:30
print(بالتناوب(list(range(1, 8)), 3))
# apl-source:31

# apl-source:32
# أطوال الدفعات
# apl-source:33
print([len(د) for د in دفعات([1, 2, 3, 4, 5, 6, 7], 3)])
# apl-source:34
