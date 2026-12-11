
# apl-source:1
# مثال 2098 — قسط قرض شهري
# apl-source:2
# A monthly loan payment
# apl-source:3
# Demonstrates: قسط، نسبة شهرية، تقريب
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2098-loan-installment.apl
# apl-source:6

# apl-source:7
# القسط = المبلغ × النسبة الشهرية ÷ (1 - (1 + النسبة) ^ -عدد الشهور).
# apl-source:8
# النسبة السنوية بتتقسم على 12، والنتيجة بتتقرب للقرش.
# apl-source:9

# apl-source:10
def قسط(مبلغ, نسبة_سنوية, شهور):
    # apl-source:11
    ر = نسبة_سنوية / 12
    # apl-source:12
    if ر == 0:
        # apl-source:13
        return مبلغ / شهور
    # apl-source:14
    return مبلغ * ر / (1 - (1 + ر) ** (-شهور))
# apl-source:15

# apl-source:16
ق = قسط(100000, 0.18, 24)
# apl-source:17
print(round(ق, 2))
# apl-source:18
print(round(ق * 24, 2))
# apl-source:19
print(round(ق * 24 - 100000, 2))
# apl-source:20

# apl-source:21
# نفس القرض على 60 شهر
# apl-source:22
ق60 = قسط(100000, 0.18, 60)
# apl-source:23
print(round(ق60, 2), round(ق60 * 60, 2))
# apl-source:24

# apl-source:25
# جدول أول 3 شهور: الفائدة والرصيد
# apl-source:26
رصيد = 100000
# apl-source:27
for شهر in range(1, 4):
    # apl-source:28
    فائدة = رصيد * 0.18 / 12
    # apl-source:29
    اصل = ق - فائدة
    # apl-source:30
    رصيد = رصيد - اصل
    # apl-source:31
    print(شهر, round(فائدة, 2), round(اصل, 2), round(رصيد, 2))
# apl-source:32
