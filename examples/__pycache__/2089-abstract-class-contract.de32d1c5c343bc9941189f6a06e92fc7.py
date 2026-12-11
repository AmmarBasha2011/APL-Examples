
# apl-source:1
# مثال 2089 — صنف مجرد بفرض دوال
# apl-source:2
# An abstract class that enforces methods
# apl-source:3
# Demonstrates: ABC، abstractmethod، فرض العقد
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2089-abstract-class-contract.apl
# apl-source:6

# apl-source:7
# الصنف المجرد مش بيتعمل منه كائن، وبيفرض على الأبناء تعريف دوال معينة.
# apl-source:8
# الابن اللي بينسى دالة، الإنشاء بيفشل على طول بدل ما يقع بعدين.
# apl-source:9

# apl-source:10
from abc import ABC, abstractmethod
# apl-source:11

# apl-source:12
class مخزن(ABC):
    # apl-source:13
    @abstractmethod
    # apl-source:14
    def اقرأ(ذات, مفتاح):
        # apl-source:15
        ...
# apl-source:16

    # apl-source:17
    @abstractmethod
    # apl-source:18
    def اكتب(ذات, مفتاح, قيمة):
        # apl-source:19
        ...
# apl-source:20

    # apl-source:21
    def اذكر(ذات, مفتاح):
        # apl-source:22
        return "القيمة: " + str(ذات.اقرأ(مفتاح))
# apl-source:23

# apl-source:24
class ذاكرة(مخزن):
    # apl-source:25
    def __init__(ذات):
        # apl-source:26
        ذات.بيانات = {}
# apl-source:27

    # apl-source:28
    def اقرأ(ذات, مفتاح):
        # apl-source:29
        return ذات.بيانات.get(مفتاح)
# apl-source:30

    # apl-source:31
    def اكتب(ذات, مفتاح, قيمة):
        # apl-source:32
        ذات.بيانات[مفتاح] = قيمة
# apl-source:33

# apl-source:34
م = ذاكرة()
# apl-source:35
م.اكتب("اسم", "سارة")
# apl-source:36
print(م.اذكر("اسم"))
# apl-source:37

# apl-source:38
# الابن الناقص بيفشل عند الإنشاء
# apl-source:39
class ناقص(مخزن):
    # apl-source:40
    def اقرأ(ذات, مفتاح):
        # apl-source:41
        return None
# apl-source:42

# apl-source:43
try:
    # apl-source:44
    ناقص()
# apl-source:45
except TypeError as هـ:
    # apl-source:46
    print("مرفوض:", type(هـ).__name__)
# apl-source:47
