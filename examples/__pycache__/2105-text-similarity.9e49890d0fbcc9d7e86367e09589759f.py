
# apl-source:1
# مثال 2105 — نسبة التشابه بين نصين
# apl-source:2
# Similarity ratio between two texts
# apl-source:3
# Demonstrates: difflib، نسبة، مقارنة تقريبية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2105-text-similarity.apl
# apl-source:6

# apl-source:7
# SequenceMatcher بتحسب نسبة التشابه من 0 لـ1 بناء على أطول أجزاء مشتركة.
# apl-source:8
# مفيدة في تصحيح الأخطاء المطبعية وفي البحث التقريبي.
# apl-source:9

# apl-source:10
import difflib
# apl-source:11

# apl-source:12
def تشابه(أ, ب):
    # apl-source:13
    return round(difflib.SequenceMatcher(None, أ, ب).ratio(), 2)
# apl-source:14

# apl-source:15
print(تشابه("كتاب", "كتاب"))
# apl-source:16
print(تشابه("كتاب", "كتب"))
# apl-source:17
print(تشابه("مدرسة", "مدرسه"))
# apl-source:18
print(تشابه("قلم", "شنطة"))
# apl-source:19

# apl-source:20
# أقرب كلمة في قائمة
# apl-source:21
كلمات = ["كتاب", "كاتب", "مكتبة", "حاسوب"]
# apl-source:22
استعلام = "كتتب"
# apl-source:23
الأقرب = max(كلمات, key=lambda ك: تشابه(ك, استعلام))
# apl-source:24
print(الأقرب, تشابه(الأقرب, استعلام))
# apl-source:25

# apl-source:26
# كل الكلمات اللي فوق حد معين
# apl-source:27
print([ك for ك in كلمات if تشابه(ك, استعلام) > 0.5])
# apl-source:28
