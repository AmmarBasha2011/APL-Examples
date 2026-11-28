
# apl-source:1
# مثال 8849 — عكس حالة الأحرف (مجموعة اختبار 24)
# apl-source:2
# swapcase (test set 24)
# apl-source:3
# Demonstrates: دوال أساسية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/8849-str-swapcase-set24.apl
# apl-source:6

# apl-source:7
# دالة على نص واحد
# apl-source:8
# نختبرها على خمس كلمات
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
  ر = ""
  # apl-source:20
  for ح in ن:
    # apl-source:21
    if ح == ح.upper():
      # apl-source:22
      ر = ر + ح.lower()
    # apl-source:23
    else:
      # apl-source:24
      ر = ر + ح.upper()
  # apl-source:25
  return ر
# apl-source:26

# apl-source:27
تأكد_يساوي(ف("racecar"), "RACECAR", "حالة 1")
# apl-source:28
تأكد_يساوي(ف("venus"), "VENUS", "حالة 2")
# apl-source:29
تأكد_يساوي(ف("array"), "ARRAY", "حالة 3")
# apl-source:30
تأكد_يساوي(ف("saturn"), "SATURN", "حالة 4")
# apl-source:31
تأكد_يساوي(ف("mars"), "MARS", "حالة 5")
# apl-source:32
