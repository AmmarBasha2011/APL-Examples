
# apl-source:1
# مثال 2031 — محاذاة نص في أعمدة
# apl-source:2
# Padding text into columns
# apl-source:3
# Demonstrates: محاذاة، عرض ثابت، جدول نصي
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2031-text-padding-columns.apl
# apl-source:6

# apl-source:7
# محاذاة النص في عمود ثابت بتخلي الجدول النصي مقروء.
# apl-source:8
# كل دالة بتاخد العرض الكلي، وبتضيف مسافات على الجانب اللي انت عايزه.
# apl-source:9

# apl-source:10
صفوف = [("كتاب", 40), ("قلم رصاص", 5), ("شنطة", 120)]
# apl-source:11
for اسم, سعر in صفوف:
    # apl-source:12
    print(اسم.ljust(10) + "|" + str(سعر).rjust(5))
# apl-source:13

# apl-source:14
print("-----")
# apl-source:15

# apl-source:16
# التوسيط للعناوين
# apl-source:17
print("قائمة الأسعار".center(20, "="))
# apl-source:18

# apl-source:19
# المسافات بدل الحشو
# apl-source:20
print("[" + "أ".ljust(4) + "]")
# apl-source:21
print("[" + "أ".rjust(4) + "]")
# apl-source:22

# apl-source:23
# الأرقام بحشو أصفار: zfill بيحط الأصفار في الأول
# apl-source:24
for رقم in [7, 42, 1234]:
    # apl-source:25
    print(str(رقم).zfill(5))
# apl-source:26

# apl-source:27
# عمود بعرض ثابت مهما كان طول النص
# apl-source:28
for اسم, سعر in صفوف:
    # apl-source:29
    print("{:<10}{:>6}".format(اسم, سعر))
# apl-source:30
