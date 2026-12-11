from dataclasses import dataclass, field, asdict, astuple, replace
from dataclasses import dataclass, field, asdict, astuple, replace

# apl-source:1
# مثال 2024 — داتا كلاس بترتيب
# apl-source:2
# Dataclass with ordering
# apl-source:3
# Demonstrates: dataclass، order، ترتيب كائنات
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2024-dataclass-order-sort.apl
# apl-source:6

# apl-source:7
# @dataclass بتولّد دالة_إنشاء و __repr__ و __eq__ من الحقول.
# apl-source:8
# و order=True بيولّد المقارنات، فالكائنات بتترتب زي الأرقام.
# apl-source:9

# apl-source:10
from dataclasses import dataclass
# apl-source:11

# apl-source:12
@dataclass(order=True)
# apl-source:13
class لاعب:
    # apl-source:14
    نقاط: int
    # apl-source:15
    اسم: str
# apl-source:16

# apl-source:17
فريق = [لاعب(12, "سارة"), لاعب(30, "علي"), لاعب(12, "بدر")]
# apl-source:18
print(فريق)
# apl-source:19

# apl-source:20
# الترتيب بيقارن الحقل الأول، وبعدين اللي بعده
# apl-source:21
print(sorted(فريق))
# apl-source:22

# apl-source:23
# الأكبر في النقاط
# apl-source:24
print(max(فريق))
# apl-source:25

# apl-source:26
# المقارنة بين كائنين
# apl-source:27
print(لاعب(5, "أ") < لاعب(6, "ب"), لاعب(5, "أ") == لاعب(5, "أ"))
# apl-source:28
