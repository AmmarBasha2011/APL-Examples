
# apl-source:1
# مثال 8762 — أطول تتابع لحرف واحد (مجموعة اختبار 17)
# apl-source:2
# maxrun (test set 17)
# apl-source:3
# Demonstrates: دوال أساسية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/8762-str-maxrun-set17.apl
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
  م = 0
  # apl-source:20
  ع = 0
  # apl-source:21
  س = ""
  # apl-source:22
  for ح in ن:
    # apl-source:23
    if ح == س:
      # apl-source:24
      ع = ع + 1
    # apl-source:25
    else:
      # apl-source:26
      ع = 1
      # apl-source:27
      س = ح
    # apl-source:28
    م = max(م, ع)
  # apl-source:29
  return م
# apl-source:30

# apl-source:31
تأكد_يساوي(ف("array"), 2, "حالة 1")
# apl-source:32
تأكد_يساوي(ف("enlist"), 1, "حالة 2")
# apl-source:33
تأكد_يساوي(ف("python"), 1, "حالة 3")
# apl-source:34
تأكد_يساوي(ف("refer"), 1, "حالة 4")
# apl-source:35
تأكد_يساوي(ف("silent"), 1, "حالة 5")
# apl-source:36
