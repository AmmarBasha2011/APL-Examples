
# apl-source:1
# مثال 2034 — فحص بريد بتعبير نمطي
# apl-source:2
# Validate an email with a pattern
# apl-source:3
# Demonstrates: re، fullmatch، حدود النمط
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2034-regex-email-check.apl
# apl-source:6

# apl-source:7
# fullmatch معناها النص كله لازم يطابق النمط، مش جزء منه.
# apl-source:8
# النمط هنا مبسّط: حاجة قبل @، وحاجة بعدها، ونقطة وامتداد.
# apl-source:9

# apl-source:10
import re
# apl-source:11

# apl-source:12
النمط = r"[^@\s]+@[^@\s]+\.[a-zA-Z]{2,}"
# apl-source:13

# apl-source:14
def بريد_صحيح(نص):
    # apl-source:15
    return re.fullmatch(النمط, نص) is not None
# apl-source:16

# apl-source:17
for عنوان in ["sara@example.com", "bad@", "a@b.c", "x y@z.com", "ali@mail.co"]:
    # apl-source:18
    print(عنوان, "->", بريد_صحيح(عنوان))
# apl-source:19

# apl-source:20
# استخراج كل العناوين من نص طويل
# apl-source:21
نص = "راسل sara@example.com أو ali@mail.co قبل يوم ٥"
# apl-source:22
print(re.findall(r"[^@\s]+@[^@\s]+\.[a-zA-Z]{2,}", نص))
# apl-source:23

# apl-source:24
# استبدال كل عنوان بكلمة مخفية
# apl-source:25
print(re.sub(r"[^@\s]+@[^@\s]+", "[بريد]", نص))
# apl-source:26
