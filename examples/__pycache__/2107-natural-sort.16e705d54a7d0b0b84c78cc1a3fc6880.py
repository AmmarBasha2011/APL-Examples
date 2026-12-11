
# apl-source:1
# مثال 2107 — ترتيب طبيعي بالنصوص والأرقام
# apl-source:2
# Natural sort with numbers inside text
# apl-source:3
# Demonstrates: re، مفتاح ترتيب، تقسيم لأجزاء
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2107-natural-sort.apl
# apl-source:6

# apl-source:7
# الترتيب العادي بيقارن حرف حرف، فـ "10" بييجي قبل "9".
# apl-source:8
# الترتيب الطبيعي بيقارن الأرقام كأرقام، فبيرجع الترتيب اللي الناس متوقعاه.
# apl-source:9

# apl-source:10
import re
# apl-source:11

# apl-source:12
ملفات = ["ملف10", "ملف9", "ملف1", "ملف20"]
# apl-source:13

# apl-source:14
print(sorted(ملفات))
# apl-source:15

# apl-source:16
def مفتاح(اسم):
    # apl-source:17
    أجزاء = re.split(r"(\d+)", اسم)
    # apl-source:18
    return [int(ج) if ج.isdigit() else ج for ج in أجزاء]
# apl-source:19

# apl-source:20
print(sorted(ملفات, key=مفتاح))
# apl-source:21

# apl-source:22
# نسخ برقم إصدار
# apl-source:23
إصدارات = ["1.10.0", "1.9.3", "1.2.11", "2.0.0"]
# apl-source:24
print(sorted(إصدارات, key=مفتاح))
# apl-source:25

# apl-source:26
# استخراج الرقم من الاسم
# apl-source:27
print([int(re.search(r"\d+", اسم).group()) for اسم in ملفات])
# apl-source:28

# apl-source:29
# ترتيب تنازلي طبيعي
# apl-source:30
print(sorted(ملفات, key=مفتاح, reverse=True))
# apl-source:31
