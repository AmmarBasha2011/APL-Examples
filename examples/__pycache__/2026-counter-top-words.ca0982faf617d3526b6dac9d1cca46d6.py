
# apl-source:1
# مثال 2026 — عدّاد الكلمات الأكثر تكرارًا
# apl-source:2
# Counter: the most repeated words
# apl-source:3
# Demonstrates: Counter، most_common، عناصر
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2026-counter-top-words.apl
# apl-source:6

# apl-source:7
# Counter بيعد أي عنصر بيتكرر، وبيرتب النتيجة بالتكرار.
# apl-source:8
# most_common(ن) بيرجع أعلى ن عناصر.
# apl-source:9

# apl-source:10
from collections import Counter
# apl-source:11

# apl-source:12
نص = "كتاب قلم كتاب شنطة قلم كتاب"
# apl-source:13
عدّاد = Counter(نص.split(" "))
# apl-source:14
print(عدّاد)
# apl-source:15
print(عدّاد.most_common(2))
# apl-source:16

# apl-source:17
# الوصول المباشر لعدد كلمة، وصفر لو مش موجودة
# apl-source:18
print(عدّاد["كتاب"], عدّاد["كرسي"])
# apl-source:19

# apl-source:20
# عدّ الحروف
# apl-source:21
حروف = Counter("مدرسة")
# apl-source:22
print(sorted(حروف.items()))
# apl-source:23

# apl-source:24
# طرح عدّادين: الفرق بين نصين
# apl-source:25
أ = Counter("aab")
# apl-source:26
ب = Counter("ab")
# apl-source:27
print(أ - ب)
# apl-source:28

# apl-source:29
# أكتر حرف
# apl-source:30
print(حروف.most_common(1)[0])
# apl-source:31
