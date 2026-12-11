
# apl-source:1
# مثال 2092 — عدد أيام الشهر
# apl-source:2
# How many days in a month
# apl-source:3
# Demonstrates: calendar.monthrange، isleap، شهور
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2092-days-in-month.apl
# apl-source:6

# apl-source:7
# monthrange بيرجع (رقم أول يوم في الشهر، عدد أيام الشهر).
# apl-source:8
# بناخد التاني، والباقي بيتحسب لوحده.
# apl-source:9

# apl-source:10
import calendar
# apl-source:11

# apl-source:12
for شهر in range(1, 13):
    # apl-source:13
    _, أيام = calendar.monthrange(2026, شهر)
    # apl-source:14
    print(شهر, أيام)
# apl-source:15

# apl-source:16
# فبراير في سنة كبيسة
# apl-source:17
print(calendar.monthrange(2024, 2)[1], calendar.monthrange(2025, 2)[1])
# apl-source:18
print(calendar.isleap(2024), calendar.isleap(2026))
# apl-source:19

# apl-source:20
# عدد أيام السنة
# apl-source:21
print(sum([calendar.monthrange(2026, ش)[1] for ش in range(1, 13)]))
# apl-source:22

# apl-source:23
# أول يوم في الشهر، بالأسماء
# apl-source:24
الأسماء = ["الاتنين", "التلات", "الأربع", "الخميس", "الجمعة", "السبت", "الحد"]
# apl-source:25
print(الأسماء[calendar.monthrange(2026, 12)[0]])
# apl-source:26

# apl-source:27
# شبكة الشهر: أسابيع من الأيام
# apl-source:28
print(calendar.monthcalendar(2026, 12))
# apl-source:29
