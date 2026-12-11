
# apl-source:1
# مثال 2046 — الجذر الصحيح والمربع الكامل
# apl-source:2
# Integer square root and perfect squares
# apl-source:3
# Demonstrates: isqrt، مربع كامل، مقارنة دقيقة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2046-isqrt-vs-float-root.apl
# apl-source:6

# apl-source:7
# isqrt بترجع الجزء الصحيح من الجذر من غير كسور ولا أخطاء تقريب.
# apl-source:8
# ** 0.5 بترجع عشري، وممكن تغلط في الأرقام الكبيرة.
# apl-source:9

# apl-source:10
import math
# apl-source:11

# apl-source:12
print(math.isqrt(16), math.isqrt(17), math.isqrt(0))
# apl-source:13
print(4.0, 4.123105625617661)
# apl-source:14

# apl-source:15
def مربع_كامل(ن):
    # apl-source:16
    ج = math.isqrt(ن)
    # apl-source:17
    return ج * ج == ن
# apl-source:18

# apl-source:19
for ن in [0, 1, 15, 16, 17, 1000000000000]:
    # apl-source:20
    print(ن, مربع_كامل(ن))
# apl-source:21

# apl-source:22
# مقارنة مع float على رقم كبير
# apl-source:23
كبير = 100000000000000000000
# apl-source:24
print(math.isqrt(كبير) ** 2 == كبير)
# apl-source:25
print(int(كبير ** 0.5) ** 2 == كبير)
# apl-source:26

# apl-source:27
# أقرب مربع كامل أقل من رقم
# apl-source:28
def أقرب_مربع(ن):
    # apl-source:29
    ج = math.isqrt(ن)
    # apl-source:30
    return ج * ج
# apl-source:31

# apl-source:32
print(أقرب_مربع(50), أقرب_مربع(49))
# apl-source:33
