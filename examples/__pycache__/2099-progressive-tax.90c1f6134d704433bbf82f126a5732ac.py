
# apl-source:1
# مثال 2099 — ضريبة بشرائح متدرجة
# apl-source:2
# Progressive tax brackets
# apl-source:3
# Demonstrates: شرائح، حدود، حلقة على الفروق
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2099-progressive-tax.apl
# apl-source:6

# apl-source:7
import math
# apl-source:8

# apl-source:9
# كل شريحة بتاخد نسبة على الجزء اللي جواها بس، مش على الدخل كله.
# apl-source:10
# الفكرة: نمشي على الشرائح بالترتيب ونحسب كل جزء لوحده.
# apl-source:11

# apl-source:12
الشرائح = [
    # apl-source:13
    (40000, 0.0),
    # apl-source:14
    (60000, 0.10),
    # apl-source:15
    (100000, 0.20),
    # apl-source:16
    (math.inf, 0.25),
# apl-source:17
]
# apl-source:18

# apl-source:19
def ضريبة(دخل):
    # apl-source:20
    ضريبة_ = 0.0
    # apl-source:21
    السابق = 0
    # apl-source:22
    for حد, نسبة in الشرائح:
        # apl-source:23
        if دخل > السابق:
            # apl-source:24
            الجزء = min(دخل, حد) - السابق
            # apl-source:25
            ضريبة_ += الجزء * نسبة
            # apl-source:26
            السابق = حد
    # apl-source:27
    return ضريبة_
# apl-source:28

# apl-source:29
for دخل in [30000, 50000, 90000, 200000]:
    # apl-source:30
    print(دخل, round(ضريبة(دخل), 2), format(ضريبة(دخل) / دخل * 100, ".1f") + "%")
# apl-source:31

# apl-source:32
# المعدل الفعلي أقل من أعلى شريحة
# apl-source:33
print(round(ضريبة(200000) / 200000, 3))
# apl-source:34
