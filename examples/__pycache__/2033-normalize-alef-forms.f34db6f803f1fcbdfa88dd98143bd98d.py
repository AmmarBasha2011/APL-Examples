
# apl-source:1
# مثال 2033 — توحيد صور الألف
# apl-source:2
# Normalize the shapes of alef
# apl-source:3
# Demonstrates: NFKC، توحيد النص، مقارنة عربية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2033-normalize-alef-forms.apl
# apl-source:6

# apl-source:7
# أ إ آ ا أربع صور لنفس الحرف. المقارنة المباشرة بتفشل بينهم،
# apl-source:8
# والتوحيد بيخلي البحث والمقارنة يشتغلوا.
# apl-source:9

# apl-source:10
import unicodedata
# apl-source:11

# apl-source:12
def وحّد(نص):
    # apl-source:13
    نص = unicodedata.normalize("NFKC", نص)
    # apl-source:14
    for من_, إلى in [("أ", "ا"), ("إ", "ا"), ("آ", "ا"), ("ى", "ي"), ("ة", "ه")]:
        # apl-source:15
        نص = نص.replace(من_, إلى)
    # apl-source:16
    return نص
# apl-source:17

# apl-source:18
print(وحّد("أحمد") == وحّد("احمد"))
# apl-source:19
print(وحّد("إبراهيم"), وحّد("آمنة"), وحّد("مصطفى"), وحّد("مدرسة"))
# apl-source:20

# apl-source:21
# بحث بسيط بيقارن بالشكل الموحّد
# apl-source:22
كلمات = ["أحمد", "إسلام", "آية", "اسامة"]
# apl-source:23
بحث = "احمد"
# apl-source:24
print([ك for ك in كلمات if وحّد(ك) == وحّد(بحث)])
# apl-source:25

# apl-source:26
# من غير توحيد، البحث بيرجع فاضي
# apl-source:27
print([ك for ك in كلمات if ك == بحث])
# apl-source:28
