
# apl-source:1
# مثال 2065 — دالة توليد بعدّ تنازلي
# apl-source:2
# A generator that counts down
# apl-source:3
# Demonstrates: ولد، توليد، حالة محفوظة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2065-generator-countdown-protocol.apl
# apl-source:6

# apl-source:7
# الدالة اللي فيها ولد بترجع مولداً، مش نتيجة.
# apl-source:8
# المولد بيفضل فاكر مكانه، وكل نداء بياخد القيمة اللي بعده.
# apl-source:9

# apl-source:10
def عد_تنازلي(من_):
    # apl-source:11
    while من_ > 0:
        # apl-source:12
        yield من_
        # apl-source:13
        من_ -= 1
# apl-source:14

# apl-source:15
print(list(عد_تنازلي(5)))
# apl-source:16

# apl-source:17
# الحلقة بتستهلك عنصر واحد كل دورة
# apl-source:18
ت = عد_تنازلي(3)
# apl-source:19
print(next(ت), next(ت), next(ت))
# apl-source:20

# apl-source:21
# لما يخلص، next بترفع StopIteration
# apl-source:22
try:
    # apl-source:23
    next(ت)
# apl-source:24
except StopIteration:
    # apl-source:25
    print("خلص")
# apl-source:26

# apl-source:27
# لكل بتشتغل على المولد عادي
# apl-source:28
for ن in عد_تنازلي(3):
    # apl-source:29
    print("ن =", ن)
# apl-source:30

# apl-source:31
# مولد بينتج أزواج
# apl-source:32
def أزواج(ق):
    # apl-source:33
    for ع in ق:
        # apl-source:34
        yield (ع, ع * ع)
# apl-source:35

# apl-source:36
print(list(أزواج([1, 2, 3])))
# apl-source:37
