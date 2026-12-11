
# apl-source:1
# مثال 2013 — مطابقة زوج مرتب بحالة
# apl-source:2
# Match on a tuple
# apl-source:3
# Demonstrates: حالة، قيمة، مطابقة الشكل
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2013-match-tuple-case.apl
# apl-source:6

# apl-source:7
# حالة بتطابق شكل القيمة. الزوج المرتب بيتكتب بين قوسين في قيمة.
# apl-source:8
# أي شكل تاني بيروح على افتراضي.
# apl-source:9

# apl-source:10
def وصف(نقطة):
    # apl-source:11
    match نقطة:
        # apl-source:12
        case (0, 0):
            # apl-source:13
            return "الأصل"
        # apl-source:14
        case (0, _):
            # apl-source:15
            return "على محور الصادات"
        # apl-source:16
        case _:
            # apl-source:17
            return "بعيد"
# apl-source:18

# apl-source:19
print(وصف((0, 0)))
# apl-source:20
print(وصف((0, 7)))
# apl-source:21
print(وصف((3, 4)))
# apl-source:22

# apl-source:23
# حالة على نص
# apl-source:24
def نوع_الملف(امتداد):
    # apl-source:25
    match امتداد:
        # apl-source:26
        case ".apl":
            # apl-source:27
            return "كود APL"
        # apl-source:28
        case ".md":
            # apl-source:29
            return "توثيق"
        # apl-source:30
        case _:
            # apl-source:31
            return "مش معروف"
# apl-source:32

# apl-source:33
print(نوع_الملف(".apl"), نوع_الملف(".zip"))
# apl-source:34
