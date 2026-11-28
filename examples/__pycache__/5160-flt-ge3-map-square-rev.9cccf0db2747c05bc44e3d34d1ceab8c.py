
# apl-source:1
# مثال 5160 — القائمة معكوسة بعد أخذ الأكبر من أو يساوي 3 ثم تطبيق مربع
# apl-source:2
# rev after keeping ge3 then map square
# apl-source:3
# Demonstrates: خطوط معالجة القوائم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/5160-flt-ge3-map-square-rev.apl
# apl-source:6

# apl-source:7
# نصفّي الأكبر من أو يساوي 3 أولاً
# apl-source:8
# ثم نطبق (مربع) على كل ما بقي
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
    if خ >= 3:
      # apl-source:23
      ر = ر + [خ * خ]
  # apl-source:24
  return ر[::-1]
# apl-source:25

# apl-source:26
تأكد_يساوي(ف([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]), [196, 169, 144, 121, 100, 81, 64, 49, 36, 25, 16, 9], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([7, -3, 12, 0, 5, 9, -8, 21, 4]), [16, 441, 81, 25, 144, 49], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([2, 4, 6, 8, 10, 12]), [144, 100, 64, 36, 16], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([1, 3, 5, 7, 9, 11, 13]), [169, 121, 81, 49, 25, 9], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([30, 25, 20, 15, 10, 5]), [25, 100, 225, 400, 625, 900], "حالة 5")
# apl-source:31
تأكد_يساوي(ف([]), [], "حالة 6")
# apl-source:32
