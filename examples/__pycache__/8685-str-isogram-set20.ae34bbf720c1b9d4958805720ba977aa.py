
# apl-source:1
# مثال 8685 — هل لا يتكرر أي حرف (مجموعة اختبار 20)
# apl-source:2
# isogram (test set 20)
# apl-source:3
# Demonstrates: دوال أساسية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/8685-str-isogram-set20.apl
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
  ر = {}
  # apl-source:20
  for ح in ن:
    # apl-source:21
    if ح in ر:
      # apl-source:22
      return False
    # apl-source:23
    ر[ح] = 1
  # apl-source:24
  return True
# apl-source:25

# apl-source:26
تأكد_يساوي(ف("python"), True, "حالة 1")
# apl-source:27
تأكد_يساوي(ف("apple"), False, "حالة 2")
# apl-source:28
تأكد_يساوي(ف("listen"), True, "حالة 3")
# apl-source:29
تأكد_يساوي(ف("earth"), True, "حالة 4")
# apl-source:30
تأكد_يساوي(ف("banana"), False, "حالة 5")
# apl-source:31
