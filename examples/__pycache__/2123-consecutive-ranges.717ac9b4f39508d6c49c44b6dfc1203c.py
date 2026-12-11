
# apl-source:1
# مثال 2123 — تجميع الأرقام المتتالية في نطاقات
# apl-source:2
# Turn consecutive numbers into ranges
# apl-source:3
# Demonstrates: حلقة، بداية ونهاية، تنسيق
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2123-consecutive-ranges.apl
# apl-source:6

# apl-source:7
# بنمشي على القائمة المرتبة، وبنفتح نطاق جديد لما الرقم ميكملش اللي قبله.
# apl-source:8
# النتيجة نص زي "1-3، 5، 7-9".
# apl-source:9

# apl-source:10
def نطاقات(أرقام):
    # apl-source:11
    if len(أرقام) == 0:
        # apl-source:12
        return ""
    # apl-source:13
    مرتبة = sorted(أرقام)
    # apl-source:14
    أجزاء = []
    # apl-source:15
    بداية = مرتبة[0]
    # apl-source:16
    السابق = مرتبة[0]
    # apl-source:17
    for ن in مرتبة[1:]:
        # apl-source:18
        if ن == السابق + 1:
            # apl-source:19
            السابق = ن
            # apl-source:20
            continue
        # apl-source:21
        أجزاء.append(str(بداية) if بداية == السابق else str(بداية) + "-" + str(السابق))
        # apl-source:22
        بداية = ن
        # apl-source:23
        السابق = ن
    # apl-source:24
    أجزاء.append(str(بداية) if بداية == السابق else str(بداية) + "-" + str(السابق))
    # apl-source:25
    return "، ".join(أجزاء)
# apl-source:26

# apl-source:27
print(نطاقات([1, 2, 3, 5, 7, 8, 9]))
# apl-source:28
print(نطاقات([4]))
# apl-source:29
print(نطاقات([1, 3, 5]))
# apl-source:30
print(نطاقات([2, 1, 3]))
# apl-source:31

# apl-source:32
# عدّ النطاقات
# apl-source:33
print(len(نطاقات([1, 2, 3, 5, 7, 8, 9]).split("، ")))
# apl-source:34
