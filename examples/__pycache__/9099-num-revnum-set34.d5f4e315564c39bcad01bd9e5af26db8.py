
# apl-source:1
# مثال 9099 — عكس الأرقام (مجموعة اختبار 34)
# apl-source:2
# revnum (test set 34)
# apl-source:3
# Demonstrates: دوال أساسية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/9099-num-revnum-set34.apl
# apl-source:6

# apl-source:7
# دالة على عدد واحد
# apl-source:8
# نختبرها على خمس قيم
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
def ف(ن):
  # apl-source:19
  ر = 0
  # apl-source:20
  while ن > 0:
    # apl-source:21
    ر = ر * 10 + ن % 10
    # apl-source:22
    ن = ن // 10
  # apl-source:23
  return ر
# apl-source:24

# apl-source:25
تأكد_يساوي(ف(25269), 96252, "حالة 1")
# apl-source:26
تأكد_يساوي(ف(67696), 69676, "حالة 2")
# apl-source:27
تأكد_يساوي(ف(63746), 64736, "حالة 3")
# apl-source:28
تأكد_يساوي(ف(40740), 4704, "حالة 4")
# apl-source:29
تأكد_يساوي(ف(6818), 8186, "حالة 5")
# apl-source:30
