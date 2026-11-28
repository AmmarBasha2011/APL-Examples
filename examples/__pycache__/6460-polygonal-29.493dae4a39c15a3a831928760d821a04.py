
# apl-source:1
# مثال 6460 — العدد المضلّع ذو 29 أضلاع
# apl-source:2
# 29-gonal number
# apl-source:3
# Demonstrates: متتاليات ونظرية الأعداد
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6460-polygonal-29.apl
# apl-source:6

# apl-source:7
# ((ك-2)ن² - (ك-4)ن) / 2
# apl-source:8

# apl-source:9
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:10
  if فعلي != متوقع:
    # apl-source:11
    print("فشل:", اسم)
    # apl-source:12
    print("  متوقع:", متوقع)
    # apl-source:13
    print("  فعلي:", فعلي)
    # apl-source:14
    قياسي_نظام_اخرج(1)
  # apl-source:15
  print("ناجح:", اسم)
# apl-source:16

# apl-source:17
def ف(ن):
  # apl-source:18
  return ((27) * ن * ن - (25) * ن) // 2
# apl-source:19

# apl-source:20
تأكد_يساوي(ف(1), 1, "حالة 1")
# apl-source:21
تأكد_يساوي(ف(2), 29, "حالة 2")
# apl-source:22
تأكد_يساوي(ف(5), 275, "حالة 3")
# apl-source:23
تأكد_يساوي(ف(10), 1225, "حالة 4")
# apl-source:24
