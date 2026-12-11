
# apl-source:1
# مثال 2113 — إزالة كلمات الوقف
# apl-source:2
# Remove stop words
# apl-source:3
# Demonstrates: مصفوفة، فلترة، كلمات شائعة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2113-remove-stopwords.apl
# apl-source:6

# apl-source:7
# كلمات الوقف هي الكلمات الشائعة اللي مش بتضيف معنى للبحث:
# apl-source:8
# في، من، على، ال...
# apl-source:9
# بنشيلها قبل التحليل عشان الكلمات المهمة تبان.
# apl-source:10

# apl-source:11
كلمات_الوقف = set(["في", "من", "على", "عن", "إلى", "ال", "و", "ثم", "هو", "هي"])
# apl-source:12

# apl-source:13
نص = "الكتاب في المكتبة على الرف من غير غلاف"
# apl-source:14
كلمات = نص.split()
# apl-source:15

# apl-source:16
المهمة = [ك for ك in كلمات if ك not in كلمات_الوقف]
# apl-source:17
print(المهمة)
# apl-source:18
print("قبل:", len(كلمات), "بعد:", len(المهمة))
# apl-source:19

# apl-source:20
# الكلمات اللي اتشالت
# apl-source:21
print([ك for ك in كلمات if ك in كلمات_الوقف])
# apl-source:22

# apl-source:23
# بجذع بسيط: شيل "ال" من البداية
# apl-source:24
def بجذع(كلمة):
    # apl-source:25
    return كلمة[2:] if كلمة.startswith("ال") else كلمة
# apl-source:26

# apl-source:27
print([بجذع(ك) for ك in المهمة])
# apl-source:28

# apl-source:29
# تكرار كل كلمة مهمة
# apl-source:30
عدّ = {}
# apl-source:31
for ك in المهمة:
    # apl-source:32
    عدّ[ك] = عدّ.get(ك, 0) + 1
# apl-source:33
print(عدّ)
# apl-source:34
