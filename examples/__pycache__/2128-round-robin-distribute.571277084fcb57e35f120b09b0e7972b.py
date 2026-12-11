
# apl-source:1
# مثال 2128 — توزيع بالتناوب على مجموعات
# apl-source:2
# Distribute items round-robin
# apl-source:3
# Demonstrates: باقي، قوايم جوه قوايم، توزيع عادل
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2128-round-robin-distribute.apl
# apl-source:6

# apl-source:7
# التوزيع بالتناوب بيدي كل عنصر لمجموعة بالدور، فالفرق بين
# apl-source:8
# أطوال المجموعات ما بيزيدش عن واحد.
# apl-source:9

# apl-source:10
def وزّع(عناصر, عدد):
    # apl-source:11
    مجموعات = [[] for _ in range(عدد)]
    # apl-source:12
    for i, ع in enumerate(عناصر):
        # apl-source:13
        مجموعات[i % عدد].append(ع)
    # apl-source:14
    return مجموعات
# apl-source:15

# apl-source:16
أسماء = ["سارة", "علي", "بدر", "منى", "خالد", "هالة", "يوسف"]
# apl-source:17
مجموعات = وزّع(أسماء, 3)
# apl-source:18
print(مجموعات)
# apl-source:19
print([len(م) for م in مجموعات])
# apl-source:20

# apl-source:21
# توزيع بالتتابع: أول نص للمجموعة الأولى، وبعدين التانية
# apl-source:22
def وزّع_بالتتابع(عناصر, عدد):
    # apl-source:23
    حجم = (len(عناصر) + عدد - 1) // عدد
    # apl-source:24
    return [عناصر[ب:ب + حجم] for ب in range(0, len(عناصر), حجم)]
# apl-source:25

# apl-source:26
print(وزّع_بالتتابع(أسماء, 3))
# apl-source:27

# apl-source:28
# الفرق بين أطول وأقصر مجموعة
# apl-source:29
أطوال = [len(م) for م in مجموعات]
# apl-source:30
print(max(أطوال) - min(أطوال))
# apl-source:31
