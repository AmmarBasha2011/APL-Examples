
# apl-source:1
# مثال 5505 — المجموع بعد أخذ الأصغر من 20 ثم تطبيق مكعب
# apl-source:2
# sum after keeping lt20 then map cube
# apl-source:3
# Demonstrates: خطوط معالجة القوائم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/5505-flt-lt20-map-cube-sum.apl
# apl-source:6

# apl-source:7
# نصفّي الأصغر من 20 أولاً
# apl-source:8
# ثم نطبق (مكعب) على كل ما بقي
# apl-source:9
# وبعدها نحسب: المجموع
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
    if خ < 20:
      # apl-source:23
      ر = ر + [خ * خ * خ]
  # apl-source:24
  م = 0
  # apl-source:25
  for ع in ر:
    # apl-source:26
    م = م + ع
  # apl-source:27
  return م
# apl-source:28

# apl-source:29
تأكد_يساوي(ف([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]), 11025, "حالة 1")
# apl-source:30
تأكد_يساوي(ف([7, -3, 12, 0, 5, 9, -8, 21, 4]), 2450, "حالة 2")
# apl-source:31
تأكد_يساوي(ف([2, 4, 6, 8, 10, 12]), 3528, "حالة 3")
# apl-source:32
تأكد_يساوي(ف([1, 3, 5, 7, 9, 11, 13]), 4753, "حالة 4")
# apl-source:33
تأكد_يساوي(ف([30, 25, 20, 15, 10, 5]), 4500, "حالة 5")
# apl-source:34
تأكد_يساوي(ف([]), 0, "حالة 6")
# apl-source:35
