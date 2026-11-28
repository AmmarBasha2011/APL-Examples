
# apl-source:1
# مثال 5536 — القائمة معكوسة بعد أخذ غير الصفر ثم تطبيق مكعب
# apl-source:2
# rev after keeping ne0 then map cube
# apl-source:3
# Demonstrates: خطوط معالجة القوائم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/5536-flt-ne0-map-cube-rev.apl
# apl-source:6

# apl-source:7
# نصفّي غير الصفر أولاً
# apl-source:8
# ثم نطبق (مكعب) على كل ما بقي
# apl-source:9
# وبعدها نحسب: القائمة معكوسة
# apl-source:10

# apl-source:11
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:12
  if فعلي != متوقع:
    # apl-source:13
    print("فشل:", اسم)
    # apl-source:14
    print("  متوقع:", متوقع)
    # apl-source:15
    print("  فعلي:", فعلي)
    # apl-source:16
    قياسي_نظام_اخرج(1)
  # apl-source:17
  print("ناجح:", اسم)
# apl-source:18

# apl-source:19
def ف(ق):
  # apl-source:20
  ر = []
  # apl-source:21
  for خ in ق:
    # apl-source:22
    if خ != 0:
      # apl-source:23
      ر = ر + [خ * خ * خ]
  # apl-source:24
  return ر[::-1]
# apl-source:25

# apl-source:26
تأكد_يساوي(ف([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]), [2744, 2197, 1728, 1331, 1000, 729, 512, 343, 216, 125, 64, 27, 8, 1], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([7, -3, 12, 0, 5, 9, -8, 21, 4]), [64, 9261, -512, 729, 125, 1728, -27, 343], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([2, 4, 6, 8, 10, 12]), [1728, 1000, 512, 216, 64, 8], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([1, 3, 5, 7, 9, 11, 13]), [2197, 1331, 729, 343, 125, 27, 1], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([30, 25, 20, 15, 10, 5]), [125, 1000, 3375, 8000, 15625, 27000], "حالة 5")
# apl-source:31
تأكد_يساوي(ف([]), [], "حالة 6")
# apl-source:32
