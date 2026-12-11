
# apl-source:1
# مثال 2116 — تحويل نص لعنوان
# apl-source:2
# Turn text into a title
# apl-source:3
# Demonstrates: تقسيم، ضم، أول حرف كبير
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2116-title-case-text.apl
# apl-source:6

# apl-source:7
# title() بيرفع أول حرف من كل كلمة، بس بيعمل حاجات غريبة مع الكلمات اللي فيها
# apl-source:8
# شرطة أو فاصلة عليا. الشكل اليدوي بيدي تحكم أكتر.
# apl-source:9

# apl-source:10
جملة = "مقدمة في لغة APL للبرمجة"
# apl-source:11
print(جملة.title())
# apl-source:12
print(جملة.upper())
# apl-source:13

# apl-source:14
# الشكل اليدوي: أول حرف كبير والباقي زي ما هو
# apl-source:15
def عنوان(نص):
    # apl-source:16
    return " ".join([ك[:1].upper() + ك[1:] for ك in نص.split()])
# apl-source:17

# apl-source:18
print(عنوان(جملة))
# apl-source:19

# apl-source:20
# الكلمات الصغيرة بتفضل صغيرة إلا الأولى
# apl-source:21
صغيرة = set(["في", "من", "على", "و", "إلى"])
# apl-source:22
def عنوان_صحفي(نص):
    # apl-source:23
    كلمات = نص.split()
    # apl-source:24
    نتيجة = []
    # apl-source:25
    for i, ك in enumerate(كلمات):
        # apl-source:26
        if i == 0 or ك not in صغيرة:
            # apl-source:27
            نتيجة.append(ك[:1].upper() + ك[1:])
        # apl-source:28
        else:
            # apl-source:29
            نتيجة.append(ك)
    # apl-source:30
    return " ".join(نتيجة)
# apl-source:31

# apl-source:32
print(عنوان_صحفي("مقدمة في لغة APL للبرمجة"))
# apl-source:33

# apl-source:34
# أول حرف بس من الجملة
# apl-source:35
print(جملة[:1].upper() + جملة[1:])
# apl-source:36
