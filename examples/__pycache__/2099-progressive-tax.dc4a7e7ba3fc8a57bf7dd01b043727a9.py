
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
# كل شريحة بتاخد نسبة على الجزء اللي جواها بس، مش على الدخل كله.
# apl-source:8
# الفكرة: نمشي على الشرائح بالترتيب ونحسب كل جزء لوحده.
# apl-source:9

# apl-source:10
الشرائح = [
    # apl-source:11
    (40000, 0.0),
    # apl-source:12
    (60000, 0.10),
    # apl-source:13
    (100000, 0.20),
    # apl-source:14
    (math.inf, 0.25),
# apl-source:15
]
# apl-source:16

# apl-source:17
def ضريبة(دخل):
    # apl-source:18
    ضريبة_ = 0.0
    # apl-source:19
    السابق = 0
    # apl-source:20
    for حد, نسبة in الشرائح:
        # apl-source:21
        if دخل > السابق:
            # apl-source:22
            الجزء = min(دخل, حد) - السابق
            # apl-source:23
            ضريبة_ += الجزء * نسبة
            # apl-source:24
            السابق = حد
    # apl-source:25
    return ضريبة_
# apl-source:26

# apl-source:27
for دخل in [30000, 50000, 90000, 200000]:
    # apl-source:28
    print(دخل, round(ضريبة(دخل), 2), format(ضريبة(دخل) / دخل * 100, ".1f") + "%")
# apl-source:29

# apl-source:30
# المعدل الفعلي أقل من أعلى شريحة
# apl-source:31
print(round(ضريبة(200000) / 200000, 3))
# apl-source:32
