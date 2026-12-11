
# apl-source:1
# مثال 2029 — سجل مسمى بحقول
# apl-source:2
# Namedtuple records
# apl-source:3
# Demonstrates: namedtuple، حقول، تفكيك
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2029-namedtuple-record.apl
# apl-source:6

# apl-source:7
# namedtuple بيدي سجل ثابت بحقول بأسماء، بيشتغل زي المجموعة
# apl-source:8
# بس بتقراه بالاسم بدل الموضع.
# apl-source:9

# apl-source:10
from collections import namedtuple
# apl-source:11

# apl-source:12
موظف = namedtuple("موظف", ["اسم", "قسم", "راتب"])
# apl-source:13

# apl-source:14
س = موظف("سارة", "الحسابات", 9000)
# apl-source:15
print(س)
# apl-source:16
print(س.اسم, س.قسم, س.راتب)
# apl-source:17
print(س[0], س[2])
# apl-source:18

# apl-source:19
# تفكيك زي المجموعة
# apl-source:20
اسم, قسم, راتب = س
# apl-source:21
print(اسم, راتب)
# apl-source:22

# apl-source:23
# المقارنة والتحويل
# apl-source:24
print(س == موظف("سارة", "الحسابات", 9000))
# apl-source:25
print(س._asdict())
# apl-source:26

# apl-source:27
# ترتيب بالسجل حسب حقل
# apl-source:28
فريق = [موظف("علي", "تقنية", 7000), موظف("بدر", "تقنية", 12000)]
# apl-source:29
print(sorted(فريق, key=lambda م: م.راتب))
# apl-source:30
