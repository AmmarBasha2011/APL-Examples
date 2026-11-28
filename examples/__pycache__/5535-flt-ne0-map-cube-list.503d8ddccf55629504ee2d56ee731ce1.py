
# apl-source:1
# مثال 5535 — القائمة نفسها بعد أخذ غير الصفر ثم تطبيق مكعب
# apl-source:2
# list after keeping ne0 then map cube
# apl-source:3
# Demonstrates: خطوط معالجة القوائم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/5535-flt-ne0-map-cube-list.apl
# apl-source:6

# apl-source:7
# نصفّي غير الصفر أولاً
# apl-source:8
# ثم نطبق (مكعب) على كل ما بقي
# apl-source:9
# وبعدها نحسب: القائمة نفسها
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
  return ر
# apl-source:25

# apl-source:26
تأكد_يساوي(ف([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]), [1, 8, 27, 64, 125, 216, 343, 512, 729, 1000, 1331, 1728, 2197, 2744], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([7, -3, 12, 0, 5, 9, -8, 21, 4]), [343, -27, 1728, 125, 729, -512, 9261, 64], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([2, 4, 6, 8, 10, 12]), [8, 64, 216, 512, 1000, 1728], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([1, 3, 5, 7, 9, 11, 13]), [1, 27, 125, 343, 729, 1331, 2197], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([30, 25, 20, 15, 10, 5]), [27000, 15625, 8000, 3375, 1000, 125], "حالة 5")
# apl-source:31
تأكد_يساوي(ف([]), [], "حالة 6")
# apl-source:32
