
# apl-source:1
# مثال 2097 — فائدة مركبة سنوياً
# apl-source:2
# Yearly compound interest
# apl-source:3
# Demonstrates: حلقة، أس، تقريب
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2097-compound-interest.apl
# apl-source:6

# apl-source:7
# الفائدة المركبة = الأصل × (1 + النسبة) ^ السنوات.
# apl-source:8
# الحلقة بتوريك الرصيد سنة بسنة، والأس بيوصلك لنفس النتيجة مرة واحدة.
# apl-source:9

# apl-source:10
def رصيد(أصل, نسبة, سنوات):
    # apl-source:11
    ر = أصل
    # apl-source:12
    for _ in range(سنوات):
        # apl-source:13
        ر = ر * (1 + نسبة)
    # apl-source:14
    return ر
# apl-source:15

# apl-source:16
print(round(رصيد(10000, 0.15, 5), 2))
# apl-source:17
print(round(10000 * (1.15) ** 5, 2))
# apl-source:18

# apl-source:19
# الرصيد كل سنة
# apl-source:20
for سنة in range(6):
    # apl-source:21
    print(سنة, round(رصيد(10000, 0.15, سنة), 2))
# apl-source:22

# apl-source:23
# كم سنة لحد ما يتضاعف المبلغ
# apl-source:24
def سنوات_التضعيف(نسبة):
    # apl-source:25
    عداد = 0
    # apl-source:26
    ر = 1
    # apl-source:27
    while ر < 2:
        # apl-source:28
        ر = ر * (1 + نسبة)
        # apl-source:29
        عداد += 1
    # apl-source:30
    return عداد
# apl-source:31

# apl-source:32
print(سنوات_التضعيف(0.15))
# apl-source:33
