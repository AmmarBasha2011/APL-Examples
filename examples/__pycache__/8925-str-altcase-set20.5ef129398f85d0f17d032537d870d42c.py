
# apl-source:1
# مثال 8925 — أحرف كبيرة في المواضع الزوجية (مجموعة اختبار 20)
# apl-source:2
# altcase (test set 20)
# apl-source:3
# Demonstrates: دوال أساسية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/8925-str-altcase-set20.apl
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
  for ي in range(len(ن)):
    # apl-source:21
    if ي % 2 == 0:
      # apl-source:22
      ر = ر + ن[ي].upper()
    # apl-source:23
    else:
      # apl-source:24
      ر = ر + ن[ي]
  # apl-source:25
  return ر
# apl-source:26

# apl-source:27
تأكد_يساوي(ف("python"), "PyThOn", "حالة 1")
# apl-source:28
تأكد_يساوي(ف("apple"), "ApPlE", "حالة 2")
# apl-source:29
تأكد_يساوي(ف("listen"), "LiStEn", "حالة 3")
# apl-source:30
تأكد_يساوي(ف("earth"), "EaRtH", "حالة 4")
# apl-source:31
تأكد_يساوي(ف("banana"), "BaNaNa", "حالة 5")
# apl-source:32
