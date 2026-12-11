
# apl-source:1
# مثال 2104 — قص نص طويل بثلاث نقاط
# apl-source:2
# Shorten a long text with an ellipsis
# apl-source:3
# Demonstrates: تقطيع، طول، حد أقصى
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2104-shorten-text.apl
# apl-source:6

# apl-source:7
# لو النص أطول من الحد، بناخد منه لحد الحد ناقص مكان النقاط،
# apl-source:8
# وبعدين نحط النقاط. النتيجة عمرها ما بتعدي الحد.
# apl-source:9

# apl-source:10
def قص(نص, حد=20):
    # apl-source:11
    if len(نص) <= حد:
        # apl-source:12
        return نص
    # apl-source:13
    return نص[:حد - 3].rstrip() + "..."
# apl-source:14

# apl-source:15
print(قص("جملة قصيرة"))
# apl-source:16
print(قص("جملة طويلة أوي عشان تتقص في الآخر"))
# apl-source:17
print(len(قص("جملة طويلة أوي عشان تتقص في الآخر")))
# apl-source:18

# apl-source:19
# من غير ما تقطع كلمة: ارجع لآخر مسافة
# apl-source:20
def قص_بكلمة(نص, حد=20):
    # apl-source:21
    if len(نص) <= حد:
        # apl-source:22
        return نص
    # apl-source:23
    جزء = نص[:حد - 3]
    # apl-source:24
    مسافة = جزء.rfind(" ")
    # apl-source:25
    if مسافة > 0:
        # apl-source:26
        جزء = جزء[:مسافة]
    # apl-source:27
    return جزء + "..."
# apl-source:28

# apl-source:29
print(قص_بكلمة("كلمات كتير عايزة تتقص عند حد معين"))
# apl-source:30
print(قص_بكلمة("مدرسة"))
# apl-source:31

# apl-source:32
# الجدول بيستخدم القص في عمود
# apl-source:33
for عنوان in ["قصير", "عنوان طويل جداً محتاج قص"]:
    # apl-source:34
    print("[" + قص(عنوان, 12) + "]")
# apl-source:35
