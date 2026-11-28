
# apl-source:1
# مثال 8585 — هل الكلمة متناظرة (مجموعة اختبار 40)
# apl-source:2
# palin (test set 40)
# apl-source:3
# Demonstrates: دوال أساسية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/8585-str-palin-set40.apl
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
  return ن == ن[::-1]
# apl-source:20

# apl-source:21
تأكد_يساوي(ف("silent"), False, "حالة 1")
# apl-source:22
تأكد_يساوي(ف("rocket"), False, "حالة 2")
# apl-source:23
تأكد_يساوي(ف("listen"), False, "حالة 3")
# apl-source:24
تأكد_يساوي(ف("noon"), True, "حالة 4")
# apl-source:25
تأكد_يساوي(ف("comet"), False, "حالة 5")
# apl-source:26
