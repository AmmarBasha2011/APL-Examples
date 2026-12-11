
# apl-source:1
# مثال 2090 — اسم اليوم بالعربي
# apl-source:2
# The weekday name in Arabic
# apl-source:3
# Demonstrates: datetime، weekday، قاموس أسماء
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2090-weekday-arabic-name.apl
# apl-source:6

# apl-source:7
# weekday() بيرجع رقم من 0 (الاتنين) لـ6 (الحد).
# apl-source:8
# الأسماء العربية بتتكتب بقاموس، والتحويل من الرقم لاسم بسيط.
# apl-source:9

# apl-source:10
from datetime import date
# apl-source:11

# apl-source:12
الأسماء = ["الاتنين", "التلات", "الأربع", "الخميس", "الجمعة", "السبت", "الحد"]
# apl-source:13

# apl-source:14
def اسم_اليوم(سنة, شهر, يوم):
    # apl-source:15
    return الأسماء[date(سنة, شهر, يوم).weekday()]
# apl-source:16

# apl-source:17
print(اسم_اليوم(2026, 12, 11))
# apl-source:18
print(اسم_اليوم(2026, 12, 12))
# apl-source:19
print(اسم_اليوم(2027, 1, 1))
# apl-source:20

# apl-source:21
# الأسماء الإنجليزية الجاهزة للمقارنة
# apl-source:22
print(date(2026, 12, 11).strftime("%A"))
# apl-source:23

# apl-source:24
# هل اليوم في آخر الأسبوع؟
# apl-source:25
def أجازة(سنة, شهر, يوم):
    # apl-source:26
    return date(سنة, شهر, يوم).weekday() >= 4
# apl-source:27

# apl-source:28
print(أجازة(2026, 12, 11), أجازة(2026, 12, 12))
# apl-source:29

# apl-source:30
# رقم اليوم في السنة
# apl-source:31
print(date(2026, 12, 11).timetuple().tm_yday)
# apl-source:32
