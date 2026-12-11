
# apl-source:1
# مثال 2109 — إخفاء جزء من بيانات
# apl-source:2
# Mask part of a value
# apl-source:3
# Demonstrates: تقطيع، تكرار، حجب
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2109-mask-data.apl
# apl-source:6

# apl-source:7
# الحجب بيحفظ أول وآخر جزء ويستبدل الوسط بنجوم،
# apl-source:8
# عشان تعرض بيانات من غير ما تكشفها.
# apl-source:9

# apl-source:10
def حجب(قيمة, ظاهر=2):
    # apl-source:11
    if len(قيمة) <= ظاهر * 2:
        # apl-source:12
        return "*" * len(قيمة)
    # apl-source:13
    return قيمة[:ظاهر] + "*" * (len(قيمة) - ظاهر * 2) + قيمة[-ظاهر:]
# apl-source:14

# apl-source:15
print(حجب("0123456789"))
# apl-source:16
print(حجب("0123456789", 4))
# apl-source:17
print(حجب("abc"))
# apl-source:18

# apl-source:19
# إخفاء الجزء الأول من البريد
# apl-source:20
def حجب_بريد(بريد):
    # apl-source:21
    اسم, نطاق = بريد.split("@")
    # apl-source:22
    return اسم[0] + "*" * (len(اسم) - 1) + "@" + نطاق
# apl-source:23

# apl-source:24
print(حجب_بريد("sara.ali@example.com"))
# apl-source:25

# apl-source:26
# رقم هاتف: آخر 4 أرقام بس
# apl-source:27
print("*" * (len("01096730619") - 4) + "01096730619"[-4:])
# apl-source:28

# apl-source:29
# عدد النجوم = عدد الحروف المخفية
# apl-source:30
print(len(حجب("secretvalue")), len("secretvalue"))
# apl-source:31
