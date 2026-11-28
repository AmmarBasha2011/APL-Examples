
# apl-source:1
# مثال 9158 — هل العدد تام (مجموعة اختبار 13)
# apl-source:2
# perfect (test set 13)
# apl-source:3
# Demonstrates: دوال أساسية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/9158-num-perfect-set13.apl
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
  م = 0
  # apl-source:20
  for ي in range(1, ن):
    # apl-source:21
    if ن % ي == 0:
      # apl-source:22
      م = م + ي
  # apl-source:23
  return م == ن and ن > 1
# apl-source:24

# apl-source:25
تأكد_يساوي(ف(278), False, "حالة 1")
# apl-source:26
تأكد_يساوي(ف(319), False, "حالة 2")
# apl-source:27
تأكد_يساوي(ف(235), False, "حالة 3")
# apl-source:28
تأكد_يساوي(ف(465), False, "حالة 4")
# apl-source:29
تأكد_يساوي(ف(300), False, "حالة 5")
# apl-source:30
