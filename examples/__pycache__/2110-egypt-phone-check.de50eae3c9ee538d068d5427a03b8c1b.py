
# apl-source:1
# مثال 2110 — تحقق من رقم هاتف مصري
# apl-source:2
# Validate an Egyptian phone number
# apl-source:3
# Demonstrates: re، بادئات، طول
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2110-egypt-phone-check.apl
# apl-source:6

# apl-source:7
# أرقام المحمول المصرية 11 رقم، بتبدأ بـ 010 أو 011 أو 012 أو 015.
# apl-source:8
# الأرضي أقصر وفيه رمز محافظة.
# apl-source:9

# apl-source:10
import re
# apl-source:11

# apl-source:12
المحمول = re.compile(r"^01[0125]\d{8}$")
# apl-source:13

# apl-source:14
def محمول_صحيح(رقم):
    # apl-source:15
    return المحمول.match(رقم) is not None
# apl-source:16

# apl-source:17
for رقم in ["01096730619", "0112345678", "0201234567", "010967306190", "٠١٠٩٦٧٣٠٦١٩"]:
    # apl-source:18
    print(رقم, محمول_صحيح(رقم))
# apl-source:19

# apl-source:20
# توحيد الشكل: شيل المسافات والشرطات
# apl-source:21
def وحّد(رقم):
    # apl-source:22
    return re.sub(r"[\s\-\(\)]", "", رقم)
# apl-source:23

# apl-source:24
print(محمول_صحيح(وحّد("010 9673 0619")))
# apl-source:25
print(محمول_صحيح(وحّد("010-9673-0619")))
# apl-source:26

# apl-source:27
# نوع الخط من البادئة
# apl-source:28
def الشركة(رقم):
    # apl-source:29
    البادئة = رقم[:3]
    # apl-source:30
    return {"010": "فودافون", "011": "اتصالات", "012": "أورنج", "015": "وي"}.get(البادئة, "مش معروف")
# apl-source:31

# apl-source:32
print(الشركة("01096730619"), الشركة("01212345678"))
# apl-source:33
