
# apl-source:1
# مثال 2067 — خاصية محسوبة
# apl-source:2
# A computed property
# apl-source:3
# Demonstrates: خاصية، قراءة فقط، تحويل
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2067-property-computed.apl
# apl-source:6

# apl-source:7
# خاصية بتخلي الدالة تتقرا زي الحقل، من غير قوسين.
# apl-source:8
# القيمة بتتحسب وقت القراءة، فمفيش نسختين تختلفوا.
# apl-source:9

# apl-source:10
class حرارة:
    # apl-source:11
    def __init__(ذات, سي):
        # apl-source:12
        ذات.سي = سي
# apl-source:13

    # apl-source:14
    @property
    # apl-source:15
    def فهرنهايت(ذات):
        # apl-source:16
        return ذات.سي * 9 / 5 + 32
# apl-source:17

    # apl-source:18
    @property
    # apl-source:19
    def وصف(ذات):
        # apl-source:20
        return str(ذات.سي) + "°س = " + str(ذات.فهرنهايت) + "°ف"
# apl-source:21

# apl-source:22
ح = حرارة(100)
# apl-source:23
print(ح.فهرنهايت)
# apl-source:24
print(ح.وصف)
# apl-source:25

# apl-source:26
# الخاصية بتتحدث لوحدها لما الحقل يتغير
# apl-source:27
ح.سي = 0
# apl-source:28
print(ح.فهرنهايت, ح.وصف)
# apl-source:29

# apl-source:30
# القراءة زي الحقل، ومفيش قوسين
# apl-source:31
print(type(ح.فهرنهايت))
# apl-source:32
