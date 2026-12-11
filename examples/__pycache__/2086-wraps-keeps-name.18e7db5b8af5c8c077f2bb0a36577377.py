
# apl-source:1
# مثال 2086 — ديكوريتور بيحفظ اسم الدالة
# apl-source:2
# A decorator that keeps the function's name
# apl-source:3
# Demonstrates: functools.wraps، اسم الدالة، التوثيق
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2086-wraps-keeps-name.apl
# apl-source:6

# apl-source:7
# الغلاف بياخد اسم الدالة اللي جواه لو استخدمت wraps،
# apl-source:8
# من غيرها كل الدوال المتديكورة بتطلع باسم "غلاف".
# apl-source:9

# apl-source:10
from functools import wraps
# apl-source:11

# apl-source:12
def بسيط(دالة_):
    # apl-source:13
    def غلاف(*وسائط, **خيارات):
        # apl-source:14
        return دالة_(*وسائط, **خيارات)
    # apl-source:15
    return غلاف
# apl-source:16

# apl-source:17
def صح(دالة_):
    # apl-source:18
    @wraps(دالة_)
    # apl-source:19
    def غلاف(*وسائط, **خيارات):
        # apl-source:20
        return دالة_(*وسائط, **خيارات)
    # apl-source:21
    return غلاف
# apl-source:22

# apl-source:23
@بسيط
# apl-source:24
def مربع(ن):
    # apl-source:25
    """بيرجع مربع الرقم."""
    # apl-source:26
    return ن * ن
# apl-source:27

# apl-source:28
@صح
# apl-source:29
def تكعيب(ن):
    # apl-source:30
    """بيرجع تكعيب الرقم."""
    # apl-source:31
    return ن ** 3
# apl-source:32

# apl-source:33
print(مربع.__name__, تكعيب.__name__)
# apl-source:34
print(تكعيب.__doc__)
# apl-source:35
print(تكعيب(2))
# apl-source:36
