
# apl-source:1
# مثال 2119 — دمج قائمتين مرتبتين
# apl-source:2
# Merge two sorted lists
# apl-source:3
# Demonstrates: مؤشرين، حلقة، ترتيب
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2119-merge-sorted-lists.apl
# apl-source:6

# apl-source:7
# بنمشي على القائمتين بمؤشرين، وكل خطوة بناخد الأصغر.
# apl-source:8
# النتيجة مرتبة في خطوة واحدة، من غير ترتيب كامل.
# apl-source:9

# apl-source:10
def دمج(أ, ب):
    # apl-source:11
    نتيجة = []
    # apl-source:12
    i = 0
    # apl-source:13
    j = 0
    # apl-source:14
    while i < len(أ) and j < len(ب):
        # apl-source:15
        if أ[i] <= ب[j]:
            # apl-source:16
            نتيجة.append(أ[i])
            # apl-source:17
            i += 1
        # apl-source:18
        else:
            # apl-source:19
            نتيجة.append(ب[j])
            # apl-source:20
            j += 1
    # apl-source:21
    return نتيجة + أ[i:] + ب[j:]
# apl-source:22

# apl-source:23
print(دمج([1, 4, 7], [2, 3, 9]))
# apl-source:24
print(دمج([], [1, 2]))
# apl-source:25
print(دمج([5], []))
# apl-source:26

# apl-source:27
# المقارنة مع الترتيب العادي
# apl-source:28
print(دمج([1, 4, 7], [2, 3, 9]) == sorted([1, 4, 7, 2, 3, 9]))
# apl-source:29

# apl-source:30
# دمج أكتر من قائمتين
# apl-source:31
قوائم = [[1, 5], [2, 6], [3, 4]]
# apl-source:32
نتيجة = []
# apl-source:33
for ق in قوائم:
    # apl-source:34
    نتيجة = دمج(نتيجة, ق)
# apl-source:35
print(نتيجة)
# apl-source:36
