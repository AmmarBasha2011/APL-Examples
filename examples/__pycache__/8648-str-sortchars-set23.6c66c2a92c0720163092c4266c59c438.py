
# apl-source:1
# مثال 8648 — حروف الكلمة مرتبة (مجموعة اختبار 23)
# apl-source:2
# sortchars (test set 23)
# apl-source:3
# Demonstrates: دوال أساسية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/8648-str-sortchars-set23.apl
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
  return "".join(sorted(ن))
# apl-source:20

# apl-source:21
تأكد_يساوي(ف("earth"), "aehrt", "حالة 1")
# apl-source:22
تأكد_يساوي(ف("galaxy"), "aaglxy", "حالة 2")
# apl-source:23
تأكد_يساوي(ف("array"), "aarry", "حالة 3")
# apl-source:24
تأكد_يساوي(ف("rocket"), "cekort", "حالة 4")
# apl-source:25
تأكد_يساوي(ف("silent"), "eilnst", "حالة 5")
# apl-source:26
