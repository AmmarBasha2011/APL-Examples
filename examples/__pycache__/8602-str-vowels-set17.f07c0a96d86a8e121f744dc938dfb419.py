
# apl-source:1
# مثال 8602 — عدد حروف العلة (مجموعة اختبار 17)
# apl-source:2
# vowels (test set 17)
# apl-source:3
# Demonstrates: دوال أساسية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/8602-str-vowels-set17.apl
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
  ع = 0
  # apl-source:20
  for ح in ن:
    # apl-source:21
    if ح in "aeiou":
      # apl-source:22
      ع = ع + 1
  # apl-source:23
  return ع
# apl-source:24

# apl-source:25
تأكد_يساوي(ف("array"), 2, "حالة 1")
# apl-source:26
تأكد_يساوي(ف("enlist"), 2, "حالة 2")
# apl-source:27
تأكد_يساوي(ف("python"), 1, "حالة 3")
# apl-source:28
تأكد_يساوي(ف("refer"), 2, "حالة 4")
# apl-source:29
تأكد_يساوي(ف("silent"), 2, "حالة 5")
# apl-source:30
