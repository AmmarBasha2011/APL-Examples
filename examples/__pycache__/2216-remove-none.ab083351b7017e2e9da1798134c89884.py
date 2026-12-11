
# apl-source:1
# مثال 2216 — شيل القيم الفاضية
# apl-source:2
# Removing empty values
# apl-source:3
# Demonstrates: فلترة، شروط، قوايم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2216-remove-none.apl
# apl-source:6

# apl-source:7
# None ونص فاضي وقايمة فاضية كلهم "مفيش قيمة".
# apl-source:8
# بنشيلهم قبل الحساب أو العرض.
# apl-source:9

# apl-source:10
def نظيف(عناصر):
    # apl-source:11
    ناتج = []
    # apl-source:12
    for ع in عناصر:
        # apl-source:13
        if ع is None:
            # apl-source:14
            استمر
        # apl-source:15
        if isinstance(ع, str) and len(ع.strip()) == 0:
            # apl-source:16
            استمر
        # apl-source:17
        if isinstance(ع, list) and len(ع) == 0:
            # apl-source:18
            استمر
        # apl-source:19
        ناتج.append(ع)
    # apl-source:20
    return ناتج
# apl-source:21

# apl-source:22
print(نظيف([1, None, "", "أحمد", [], 0, "سارة"]))
# apl-source:23
print(len(نظيف([None, "", []])), "باقي")
# apl-source:24
