
# apl-source:1
# مثال 2014 — استثناء مخصص بصنف
# apl-source:2
# A custom exception class
# apl-source:3
# Demonstrates: صنف، وراثة، ارفع، امسك
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2014-custom-exception-class.apl
# apl-source:6

# apl-source:7
# استثناء من عندك صنف عادي بيورث من Exception.
# apl-source:8
# بتحمّل معاه بيانات المشكلة، وبتمسكه بنوعه هو بس.
# apl-source:9

# apl-source:10
class رصيد_غير_كافي(Exception):
    # apl-source:11
    def __init__(ذات, المطلوب, المتاح):
        # apl-source:12
        Exception.__init__(ذات, "الرصيد مش كفاية")
        # apl-source:13
        ذات.المطلوب = المطلوب
        # apl-source:14
        ذات.المتاح = المتاح
# apl-source:15

# apl-source:16
def اسحب(رصيد, مبلغ):
    # apl-source:17
    if مبلغ > رصيد:
        # apl-source:18
        raise رصيد_غير_كافي(مبلغ, رصيد)
    # apl-source:19
    return رصيد - مبلغ
# apl-source:20

# apl-source:21
print(اسحب(100, 40))
# apl-source:22

# apl-source:23
try:
    # apl-source:24
    اسحب(100, 250)
# apl-source:25
except رصيد_غير_كافي as هـ:
    # apl-source:26
    print("مرفوض:", هـ)
    # apl-source:27
    print("ناقص:", هـ.المطلوب - هـ.المتاح)
# apl-source:28

# apl-source:29
# النوع التاني مش بيتمسك في نفس الفرع
# apl-source:30
try:
    # apl-source:31
    اسحب(100, 250)
# apl-source:32
except ValueError:
    # apl-source:33
    print("ده مش هيحصل")
# apl-source:34
except رصيد_غير_كافي:
    # apl-source:35
    print("النوع الصح اتمسك")
# apl-source:36
