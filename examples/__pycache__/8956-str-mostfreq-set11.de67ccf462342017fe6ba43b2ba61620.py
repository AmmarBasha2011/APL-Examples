
# apl-source:1
# مثال 8956 — الحرف الأكثر تكراراً (الأول عند التساوي) (مجموعة اختبار 11)
# apl-source:2
# mostfreq (test set 11)
# apl-source:3
# Demonstrates: دوال أساسية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/8956-str-mostfreq-set11.apl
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
  د = {}
  # apl-source:20
  for ح in ن:
    # apl-source:21
    د[ح] = د.get(ح, 0) + 1
  # apl-source:22
  ب = ن[0]
  # apl-source:23
  for ح in ن:
    # apl-source:24
    if د[ح] > د[ب]:
      # apl-source:25
      ب = ح
  # apl-source:26
  return ب
# apl-source:27

# apl-source:28
تأكد_يساوي(ف("river"), "r", "حالة 1")
# apl-source:29
تأكد_يساوي(ف("python"), "p", "حالة 2")
# apl-source:30
تأكد_يساوي(ف("enlist"), "e", "حالة 3")
# apl-source:31
تأكد_يساوي(ف("racecar"), "r", "حالة 4")
# apl-source:32
تأكد_يساوي(ف("planet"), "p", "حالة 5")
# apl-source:33
