
# apl-source:1
# مثال 2069 — نص متعدد الأسطر
# apl-source:2
# Multi-line text
# apl-source:3
# Demonstrates: نص بثلاث علامات، تنسيق جواه، أسطر
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2069-multiline-string.apl
# apl-source:6

# apl-source:7
# النص بين ثلاث علامات بيحفظ الأسطر زي ما هي.
# apl-source:8
# والتنسيق {اسم} بيشتغل جواه عادي.
# apl-source:9

# apl-source:10
اسم = "سارة"
# apl-source:11
عدد = 3
# apl-source:12

# apl-source:13
رسالة = f"""أهلاً {اسم}،
عندك {عدد} رسائل جديدة.
آخر تسجيل دخول كان النهاردة."""
# apl-source:16

# apl-source:17
print(رسالة)
# apl-source:18
print("عدد الأسطر:", len(رسالة.split("\n")))
# apl-source:19

# apl-source:20
# كل سطر لوحده
# apl-source:21
for سطر in رسالة.split("\n"):
    # apl-source:22
    print("| " + سطر)
# apl-source:23

# apl-source:24
# تنظيف المسافات الزايدة في كل سطر
# apl-source:25
نظيف = "\n".join([س.strip() for س in رسالة.split("\n")])
# apl-source:26
print(نظيف)
# apl-source:27
