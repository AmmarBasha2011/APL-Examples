
# apl-source:1
# مثال 2094 — تقسيم نص لمقاطع بطول ثابت
# apl-source:2
# Split text into fixed-size chunks
# apl-source:3
# Demonstrates: نطاق بخطوة، تقطيع، مقاطع
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2094-chunk-text.apl
# apl-source:6

# apl-source:7
# التقطيع بخطوة بيعمل المقاطع في سطر واحد.
# apl-source:8
# ولو الطول مش من مضاعفات الحجم، آخر مقطع بيطلع أقصر.
# apl-source:9

# apl-source:10
نص = "abcdefghijklm"
# apl-source:11

# apl-source:12
def مقاطع(س, حجم):
    # apl-source:13
    return [س[ب:ب + حجم] for ب in range(0, len(س), حجم)]
# apl-source:14

# apl-source:15
print(مقاطع(نص, 4))
# apl-source:16
print(مقاطع("123456789", 3))
# apl-source:17

# apl-source:18
# نفس الحاجة بحلقة، لو عايز تتحكم في الأخير
# apl-source:19
نتيجة = []
# apl-source:20
for ب in range(0, len(نص), 5):
    # apl-source:21
    نتيجة.append(نص[ب:ب + 5])
# apl-source:22
print(نتيجة)
# apl-source:23

# apl-source:24
# عدد المقاطع = السقف(الطول / الحجم)
# apl-source:25
import math
# apl-source:26
print(math.ceil(len(نص) / 4))
# apl-source:27

# apl-source:28
# تقسيم نص طويل لأسطر بعرض معين من غير ما تقطع كلمة
# apl-source:29
import textwrap
# apl-source:30
print(textwrap.wrap("كلمات قصيرة في جملة طويلة شوية", 12))
# apl-source:31
