
# apl-source:1
# مثال 8517 — صنف عداد يزيد 10 من 10
# apl-source:2
# Counter class step 10 from 10
# apl-source:3
# Demonstrates: البرمجة الكائنية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/8517-class-counter-10-10.apl
# apl-source:6

# apl-source:7
# صنف بحالة داخلية
# apl-source:8
# دالة تزيد القيمة وأخرى تصفّرها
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
class عداد:
    # apl-source:19
    def __init__(ذات, بداية):
        # apl-source:20
        ذات.قيمة = بداية
# apl-source:21

    # apl-source:22
    def زد(ذات):
        # apl-source:23
        ذات.قيمة = ذات.قيمة + 10
        # apl-source:24
        return ذات.قيمة
# apl-source:25

    # apl-source:26
    def صفر(ذات):
        # apl-source:27
        ذات.قيمة = 10
# apl-source:28

# apl-source:29
ع = عداد(10)
# apl-source:30
تأكد_يساوي(ع.قيمة, 10, "البداية")
# apl-source:31
تأكد_يساوي(ع.زد(), 20, "خطوة 1")
# apl-source:32
تأكد_يساوي(ع.زد(), 30, "خطوة 2")
# apl-source:33
تأكد_يساوي(ع.زد(), 40, "خطوة 3")
# apl-source:34
تأكد_يساوي(ع.زد(), 50, "خطوة 4")
# apl-source:35
تأكد_يساوي(ع.زد(), 60, "خطوة 5")
# apl-source:36
ع.صفر()
# apl-source:37
تأكد_يساوي(ع.قيمة, 10, "بعد التصفير")
# apl-source:38
