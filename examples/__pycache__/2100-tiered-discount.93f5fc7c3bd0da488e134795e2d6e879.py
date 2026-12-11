
# apl-source:1
# مثال 2100 — خصم متدرج بشرط
# apl-source:2
# A tiered discount
# apl-source:3
# Demonstrates: شروط متسلسلة، جداول، حساب
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2100-tiered-discount.apl
# apl-source:6

# apl-source:7
# الخصم بيعتمد على قيمة الطلب. الشروط مرتبة من الأعلى للأقل،
# apl-source:8
# وأول شرط يتحقق هو اللي بيتنفذ.
# apl-source:9

# apl-source:10
def نسبة_الخصم(قيمة):
    # apl-source:11
    if قيمة >= 1000:
        # apl-source:12
        return 0.15
    # apl-source:13
    if قيمة >= 500:
        # apl-source:14
        return 0.10
    # apl-source:15
    if قيمة >= 200:
        # apl-source:16
        return 0.05
    # apl-source:17
    return 0.0
# apl-source:18

# apl-source:19
def الإجمالي(قيمة):
    # apl-source:20
    خصم = قيمة * نسبة_الخصم(قيمة)
    # apl-source:21
    return round(قيمة - خصم, 2)
# apl-source:22

# apl-source:23
for قيمة in [100, 250, 600, 1200]:
    # apl-source:24
    print(قيمة, format(نسبة_الخصم(قيمة), ".0%"), الإجمالي(قيمة))
# apl-source:25

# apl-source:26
# نفس المنطق بجدول من غير شروط
# apl-source:27
الجدول = [(1000, 0.15), (500, 0.10), (200, 0.05), (0, 0.0)]
# apl-source:28
def نسبة_بجدول(قيمة):
    # apl-source:29
    for حد, نسبة in الجدول:
        # apl-source:30
        if قيمة >= حد:
            # apl-source:31
            return نسبة
# apl-source:32

# apl-source:33
print(نسبة_بجدول(600), نسبة_بجدول(50))
# apl-source:34

# apl-source:35
# الخصم بالجنيه مش بالنسبة
# apl-source:36
print(round(1200 * نسبة_الخصم(1200), 2))
# apl-source:37
