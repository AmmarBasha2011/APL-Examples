
# apl-source:1
# مثال 2057 — أكبر وأصغر عدد عناصر
# apl-source:2
# Largest and smallest items
# apl-source:3
# Demonstrates: nlargest، nsmallest، كومة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2057-heapq-nlargest.apl
# apl-source:6

# apl-source:7
# nlargest و nsmallest بيرجعوا أعلى ن عناصر مرتبة،
# apl-source:8
# وده أسرع من ترتيب القائمة كلها لما ن صغير.
# apl-source:9

# apl-source:10
from heapq import nlargest, nsmallest, heapify, heappop
# apl-source:11

# apl-source:12
درجات = [72, 95, 60, 88, 91, 70, 99]
# apl-source:13
print(nlargest(3, درجات))
# apl-source:14
print(nsmallest(2, درجات))
# apl-source:15

# apl-source:16
# بمفتاح: أطول 3 كلمات
# apl-source:17
كلمات = ["بيت", "مدرسة", "قلم", "جامعة", "شمس"]
# apl-source:18
print(nlargest(3, كلمات, key=lambda ك: len(ك)))
# apl-source:19

# apl-source:20
# كومة صغرى: الأصغر دايماً في المقدمة
# apl-source:21
ق = [5, 1, 9, 3]
# apl-source:22
heapify(ق)
# apl-source:23
print(ق[0])
# apl-source:24
print(heappop(ق), heappop(ق))
# apl-source:25

# apl-source:26
# ترتيب كامل من كومة
# apl-source:27
print([heappop(ق) for _ in range(len(ق))])
# apl-source:28
