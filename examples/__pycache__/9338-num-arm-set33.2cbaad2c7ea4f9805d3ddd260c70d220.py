
# apl-source:1
# مثال 9338 — هل العدد أرمسترونغ (مجموعة اختبار 33)
# apl-source:2
# arm (test set 33)
# apl-source:3
# Demonstrates: دوال أساسية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/9338-num-arm-set33.apl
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
  س = str(ن)
  # apl-source:20
  م = 0
  # apl-source:21
  for ح in س:
    # apl-source:22
    م = م + int(ح) ** len(س)
  # apl-source:23
  return م == ن
# apl-source:24

# apl-source:25
تأكد_يساوي(ف(640), False, "حالة 1")
# apl-source:26
تأكد_يساوي(ف(699), False, "حالة 2")
# apl-source:27
تأكد_يساوي(ف(740), False, "حالة 3")
# apl-source:28
تأكد_يساوي(ف(130), False, "حالة 4")
# apl-source:29
تأكد_يساوي(ف(133), False, "حالة 5")
# apl-source:30
