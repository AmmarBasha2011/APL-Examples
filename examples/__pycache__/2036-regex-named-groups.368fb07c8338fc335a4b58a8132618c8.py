
# apl-source:1
# مثال 2036 — مجموعات مسماة في النمط
# apl-source:2
# Named groups in a pattern
# apl-source:3
# Demonstrates: re، ?P، groupdict
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2036-regex-named-groups.apl
# apl-source:6

# apl-source:7
# بدل ما تعد المجموعات بالأرقام، سمّيها في النمط واقراها بالاسم.
# apl-source:8
# groupdict بيرجع قاموس بالاسم والقيمة.
# apl-source:9

# apl-source:10
import re
# apl-source:11

# apl-source:12
نمط = r"(?P<سنة>\d{4})-(?P<شهر>\d{2})-(?P<يوم>\d{2})"
# apl-source:13
م = re.match(نمط, "2026-12-11")
# apl-source:14
print(م.group("سنة"), م.group("شهر"), م.group("يوم"))
# apl-source:15
print(م.groupdict())
# apl-source:16

# apl-source:17
# الأرقام برضه شغالة
# apl-source:18
print(م.group(0), م.group(1))
# apl-source:19

# apl-source:20
# نمط لسطر إعداد: مفتاح = قيمة
# apl-source:21
سطر = "الحد_الأقصى = 30"
# apl-source:22
م2 = re.match(r"(?P<مفتاح>\w+)\s*=\s*(?P<قيمة>\d+)", سطر)
# apl-source:23
print(m2 := م2.groupdict()["مفتاح"], م2.groupdict()["قيمة"])
# apl-source:24

# apl-source:25
# لو النص مش مطابق، المطابقة بترجع لا_شيء
# apl-source:26
print(re.match(نمط, "مش تاريخ"))
# apl-source:27
