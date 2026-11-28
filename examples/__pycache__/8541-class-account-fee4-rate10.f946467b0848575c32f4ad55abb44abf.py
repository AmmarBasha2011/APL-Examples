
# apl-source:1
# مثال 8541 — حساب بنكي برسم سحب 4 وفائدة 10%
# apl-source:2
# Bank account, withdraw fee 4, interest 10%
# apl-source:3
# Demonstrates: البرمجة الكائنية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/8541-class-account-fee4-rate10.apl
# apl-source:6

# apl-source:7
# إيداع وسحب برسم ثابت
# apl-source:8
# وفائدة بالقسمة الصحيحة
# apl-source:9

# apl-source:10
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:11
  if فعلي != متوقع:
    # apl-source:12
    print("فشل:", اسم)
    # apl-source:13
    print("  متوقع:", متوقع)
    # apl-source:14
    print("  فعلي:", فعلي)
    # apl-source:15
    قياسي_نظام_اخرج(1)
  # apl-source:16
  print("ناجح:", اسم)
# apl-source:17

# apl-source:18
class حساب:
    # apl-source:19
    def __init__(ذات, رصيد):
        # apl-source:20
        ذات.رصيد = رصيد
# apl-source:21

    # apl-source:22
    def ايداع(ذات, م):
        # apl-source:23
        ذات.رصيد = ذات.رصيد + م
        # apl-source:24
        return ذات.رصيد
# apl-source:25

    # apl-source:26
    def سحب(ذات, م):
        # apl-source:27
        ذات.رصيد = ذات.رصيد - م - 4
        # apl-source:28
        return ذات.رصيد
# apl-source:29

    # apl-source:30
    def فائدة(ذات):
        # apl-source:31
        ذات.رصيد = ذات.رصيد + ذات.رصيد * 10 // 100
        # apl-source:32
        return ذات.رصيد
# apl-source:33

# apl-source:34
ح = حساب(1000)
# apl-source:35
تأكد_يساوي(ح.ايداع(200), 1200, "عملية 1")
# apl-source:36
تأكد_يساوي(ح.سحب(100), 1096, "عملية 2")
# apl-source:37
تأكد_يساوي(ح.ايداع(50), 1146, "عملية 3")
# apl-source:38
تأكد_يساوي(ح.سحب(500), 642, "عملية 4")
# apl-source:39
تأكد_يساوي(ح.فائدة(), 706, "عملية 5")
# apl-source:40
