
# apl-source:1
# مثال 5717 — آخر عنصر بعد أخذ الأكبر من أو يساوي 3 ثم تطبيق ثلاثة أضعاف
# apl-source:2
# last after keeping ge3 then map triple
# apl-source:3
# Demonstrates: خطوط معالجة القوائم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/5717-flt-ge3-map-triple-last.apl
# apl-source:6

# apl-source:7
# نصفّي الأكبر من أو يساوي 3 أولاً
# apl-source:8
# ثم نطبق (ثلاثة أضعاف) على كل ما بقي
# apl-source:9
# وبعدها نحسب: آخر عنصر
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
      ر = ر + [خ * 3]
  # apl-source:24
  if len(ر) == 0:
    # apl-source:25
    return -1
  # apl-source:26
  return ر[len(ر) - 1]
# apl-source:27

# apl-source:28
تأكد_يساوي(ف([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]), 42, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([7, -3, 12, 0, 5, 9, -8, 21, 4]), 12, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([2, 4, 6, 8, 10, 12]), 36, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([1, 3, 5, 7, 9, 11, 13]), 39, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([30, 25, 20, 15, 10, 5]), 15, "حالة 5")
# apl-source:33
تأكد_يساوي(ف([]), -1, "حالة 6")
# apl-source:34
