
# apl-source:1
# مثال 2121 — عكس ترتيب الكلمات
# apl-source:2
# Reverse the order of words
# apl-source:3
# Demonstrates: تقسيم، تقطيع سالب، ضم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2121-reverse-word-order.apl
# apl-source:6

# apl-source:7
# عكس الكلمات مش عكس الحروف: الجملة بتتقرا من الآخر للأول،
# apl-source:8
# وكل كلمة بتفضل زي ما هي.
# apl-source:9

# apl-source:10
جملة = "APL لغة برمجة عربية"
# apl-source:11
print(جملة[::-1])
# apl-source:12
print(" ".join(جملة.split()[::-1]))
# apl-source:13

# apl-source:14
# مع الحفاظ على المسافات المتعددة
# apl-source:15
import re
# apl-source:16
print(" ".join(re.split(r"(\s+)", جملة)[::-1]))
# apl-source:17

# apl-source:18
# كل سطر لوحده
# apl-source:19
أسطر = "سطر أول\nسطر تاني\nسطر تالت"
# apl-source:20
print("\n".join([س[::-1] for س in أسطر.split("\n")]))
# apl-source:21

# apl-source:22
# عكس كل كلمة مع عكس الترتيب
# apl-source:23
print(" ".join([ك[::-1] for ك in جملة.split()[::-1]]))
# apl-source:24

# apl-source:25
# المقارنة: عكس الحروف بس
# apl-source:26
print(" ".join([ك[::-1] for ك in جملة.split()]))
# apl-source:27
