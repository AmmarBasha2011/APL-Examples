
# apl-source:1
# مثال 2096 — نسبة مئوية من الإجمالي
# apl-source:2
# A percentage of a total
# apl-source:3
# Demonstrates: قسمة، تنسيق نسبة، تدوير
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2096-percentage-share.apl
# apl-source:6

# apl-source:7
# النسبة = الجزء ÷ الكل × 100. خد بالك من القسمة على صفر.
# apl-source:8
# والتنسيق بيقرب لعدد المنازل اللي انت عايزه.
# apl-source:9

# apl-source:10
def نسبة(جزء, كل):
    # apl-source:11
    if كل == 0:
        # apl-source:12
        return 0.0
    # apl-source:13
    return جزء / كل * 100
# apl-source:14

# apl-source:15
أصوات = {"سارة": 30, "علي": 45, "بدر": 25}
# apl-source:16
الإجمالي = sum(أصوات.values())
# apl-source:17

# apl-source:18
for اسم, عدد in أصوات.items():
    # apl-source:19
    print(اسم, format(نسبة(عدد, الإجمالي), ".1f") + "%")
# apl-source:20

# apl-source:21
# مجموع النسب المفروض 100، والتقريب ممكن يخليه 99.9
# apl-source:22
print(sum([نسبة(ع, الإجمالي) for ع in أصوات.values()]))
# apl-source:23

# apl-source:24
# النسبة ككسر من واحد، للتنسيق المئوي
# apl-source:25
print(format(نسبة(30, 100) / 100, ".1%"))
# apl-source:26

# apl-source:27
# الزيادة بين قيمتين
# apl-source:28
def نمو(قديم, جديد):
    # apl-source:29
    return (جديد - قديم) / قديم * 100
# apl-source:30

# apl-source:31
print(format(نمو(200, 250), "+.1f") + "%")
# apl-source:32
