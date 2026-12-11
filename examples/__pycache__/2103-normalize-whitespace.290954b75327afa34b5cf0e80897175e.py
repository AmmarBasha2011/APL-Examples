
# apl-source:1
# مثال 2103 — تنظيف المسافات الزايدة
# apl-source:2
# Normalize extra whitespace
# apl-source:3
# Demonstrates: تقسيم، ضم، مسافات
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2103-normalize-whitespace.apl
# apl-source:6

# apl-source:7
# التقسيم من غير وسيط بيشيل كل المسافات المتكررة والأسطر الجديدة،
# apl-source:8
# والضم بمسافة واحدة بيرجع الجملة نظيفة.
# apl-source:9

# apl-source:10
فوضى = "  APL   لغة\tعربية\n\nبتترجم   لبايثون  "
# apl-source:11

# apl-source:12
def نظّف(نص):
    # apl-source:13
    return " ".join(نص.split())
# apl-source:14

# apl-source:15
print("[" + نظّف(فوضى) + "]")
# apl-source:16

# apl-source:17
# المسافات في أول وآخر النص بس
# apl-source:18
print("[" + فوضى.strip() + "]")
# apl-source:19

# apl-source:20
# عدّ المسافات الحقيقية
# apl-source:21
print(فوضى.count(" "))
# apl-source:22

# apl-source:23
# نفس التنظيف بسطر سطر، مع الحفاظ على الأسطر
# apl-source:24
for سطر in فوضى.split("\n"):
    # apl-source:25
    print("[" + " ".join(سطر.split()) + "]")
# apl-source:26

# apl-source:27
# المسافات على اليمين أو الشمال بس
# apl-source:28
print("[" + "  س  ".lstrip() + "]", "[" + "  س  ".rstrip() + "]")
# apl-source:29
