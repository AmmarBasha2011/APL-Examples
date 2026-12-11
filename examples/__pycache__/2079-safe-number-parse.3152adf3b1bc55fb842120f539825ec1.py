
# apl-source:1
# مثال 2079 — تحويل آمن من نص لرقم
# apl-source:2
# Safe conversion from text to number
# apl-source:3
# Demonstrates: حاول، امسك، قيم افتراضية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2079-safe-number-parse.apl
# apl-source:6

# apl-source:7
# المدخلات بتيجي نصوص، والتحويل ممكن يفشل.
# apl-source:8
# الغلاف ده بيرجع قيمة افتراضية بدل ما البرنامج يقع.
# apl-source:9

# apl-source:10
def رقم(نص_, افتراضي=0):
    # apl-source:11
    try:
        # apl-source:12
        return int(نص_)
    # apl-source:13
    except (ValueError, TypeError):
        # apl-source:14
        return افتراضي
# apl-source:15

# apl-source:16
for نص_ in ["42", " 7 ", "abc", "", None]:
    # apl-source:17
    print(repr(نص_), "->", رقم(نص_))
# apl-source:18

# apl-source:19
# مع افتراضي مختلف
# apl-source:20
print(رقم("abc", -1))
# apl-source:21

# apl-source:22
# عشري
# apl-source:23
def عشري_(نص_, افتراضي=0.0):
    # apl-source:24
    try:
        # apl-source:25
        return float(نص_)
    # apl-source:26
    except ValueError:
        # apl-source:27
        return افتراضي
# apl-source:28

# apl-source:29
print(عشري_("3.5"), عشري_("x", 1.5))
# apl-source:30

# apl-source:31
# جمع مدخلات فيها الغلط
# apl-source:32
مدخلات = ["10", "غير رقم", "5"]
# apl-source:33
print(sum([رقم(م) for م in مدخلات]))
# apl-source:34
