
# apl-source:1
# مثال 2061 — تثبيت وسيط في دالة
# apl-source:2
# Fix one argument of a function
# apl-source:3
# Demonstrates: partial، وسيط ثابت، دوال جاهزة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2061-partial-fixed-arg.apl
# apl-source:6

# apl-source:7
# partial بترجع دالة جديدة وفيها وسيط أو أكتر متثبت.
# apl-source:8
# مفيدة لما تعيد نفس الوسيط في كل نداء.
# apl-source:9

# apl-source:10
from functools import partial
# apl-source:11

# apl-source:12
def قوة(أساس, أس):
    # apl-source:13
    return أساس ** أس
# apl-source:14

# apl-source:15
مربع = partial(قوة, أس=2)
# apl-source:16
تكعيب = partial(قوة, أس=3)
# apl-source:17
print(مربع(7), تكعيب(3))
# apl-source:18

# apl-source:19
# تثبيت الوسيط الأول
# apl-source:20
من_عشرة = partial(قوة, 10)
# apl-source:21
print(من_عشرة(3), من_عشرة(0))
# apl-source:22

# apl-source:23
# تحويل نص لرقم بأساس معين
# apl-source:24
ثنائي = partial(int, base=2)
# apl-source:25
print(ثنائي("1011"))
# apl-source:26

# apl-source:27
# دالة جاهزة للترتيب بمفتاح
# apl-source:28
def ترتيب_طولي(كلمات):
    # apl-source:29
    return sorted(كلمات, key=partial(len))
# apl-source:30

# apl-source:31
print(ترتيب_طولي(["مدرسة", "بيت", "قلم"]))
# apl-source:32
