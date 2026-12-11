
# apl-source:1
# مثال 2083 — إغلاق بيحفظ متغيره
# apl-source:2
# A closure that keeps its variable
# apl-source:3
# Demonstrates: دالة جوه دالة، إغلاق، حالة محفوظة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2083-closure-counter.apl
# apl-source:6

# apl-source:7
# الدالة الداخلية بتشوف متغيرات الدالة الخارجية وتفضل فاكرة قيمته.
# apl-source:8
# كل نداء للخارجية بيعمل إغلاق جديد بحالته هو.
# apl-source:9

# apl-source:10
def عدّاد(بداية=0):
    # apl-source:11
    القيمة = [بداية]
# apl-source:12

    # apl-source:13
    def زوّد(خطوة=1):
        # apl-source:14
        القيمة[0] += خطوة
        # apl-source:15
        return القيمة[0]
# apl-source:16

    # apl-source:17
    return زوّد
# apl-source:18

# apl-source:19
عد1 = عدّاد()
# apl-source:20
print(عد1(), عد1(), عد1(5))
# apl-source:21

# apl-source:22
عد2 = عدّاد(100)
# apl-source:23
print(عد2(), عد1())
# apl-source:24

# apl-source:25
# الإغلاق بيفضل فاكر القيمة بعد ما الدالة الخارجية خلصت
# apl-source:26
def مضاعف(معامل):
    # apl-source:27
    return lambda س: س * معامل
# apl-source:28

# apl-source:29
ضرب3 = مضاعف(3)
# apl-source:30
print(ضرب3(7), مضاعف(10)(7))
# apl-source:31

# apl-source:32
# كل إغلاق مستقل عن التاني
# apl-source:33
print([مضاعف(ن)(2) for ن in [1, 2, 3]])
# apl-source:34
