
# apl-source:1
# مثال 2068 — دالة صنف تنشئ كائنات
# apl-source:2
# A class method that builds objects
# apl-source:3
# Demonstrates: classmethod، دالة_إنشاء بديلة، تحليل نص
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2068-classmethod-factory.apl
# apl-source:6

# apl-source:7
# classmethod بتاخد الصنف نفسه (cls) مش الكائن، فبتنفع تبني كائن
# apl-source:8
# من شكل تاني، زي نص أو قاموس.
# apl-source:9

# apl-source:10
class نقطة:
    # apl-source:11
    def __init__(ذات, س, ص):
        # apl-source:12
        ذات.س = س
        # apl-source:13
        ذات.ص = ص
# apl-source:14

    # apl-source:15
    @classmethod
    # apl-source:16
    def من_نص(صنف_, نص_):
        # apl-source:17
        س, ص = نص_.split(",")
        # apl-source:18
        return صنف_(int(س), int(ص))
# apl-source:19

    # apl-source:20
    @staticmethod
    # apl-source:21
    def مسافة(أ, ب):
        # apl-source:22
        return ((أ.س - ب.س) ** 2 + (أ.ص - ب.ص) ** 2) ** 0.5
# apl-source:23

    # apl-source:24
    def __repr__(ذات):
        # apl-source:25
        return "نقطة({}, {})".format(ذات.س, ذات.ص)
# apl-source:26

# apl-source:27
ن = نقطة.من_نص("3,4")
# apl-source:28
print(ن)
# apl-source:29
print(نقطة.مسافة(ن, نقطة(0, 0)))
# apl-source:30

# apl-source:31
# دالة الصنف بتشتغل من الكائن كمان
# apl-source:32
print(ن.من_نص("1,1"))
# apl-source:33

# apl-source:34
# الدالة الساكنة مش محتاجة كائن ولا صنف
# apl-source:35
print(نقطة.مسافة(نقطة(0, 0), نقطة(3, 4)))
# apl-source:36
