
# apl-source:1
# مثال 9639 — التباين الصحيح (مجموعة 16)
# apl-source:2
# variance (data set 16)
# apl-source:3
# Demonstrates: إحصاء وبحث
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/9639-stat-variance-set16.apl
# apl-source:6

# apl-source:7
# إحصاء بسيط على قائمة أعداد صحيحة
# apl-source:8

# apl-source:9
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:10
  if فعلي != متوقع:
    # apl-source:11
    print("فشل:", اسم)
    # apl-source:12
    print("  متوقع:", متوقع)
    # apl-source:13
    print("  فعلي:", فعلي)
    # apl-source:14
    قياسي_نظام_اخرج(1)
  # apl-source:15
  print("ناجح:", اسم)
# apl-source:16

# apl-source:17
def ف(ق):
  # apl-source:18
  م = 0
  # apl-source:19
  for خ in ق:
    # apl-source:20
    م = م + خ
  # apl-source:21
  م = م // len(ق)
  # apl-source:22
  ت = 0
  # apl-source:23
  for خ in ق:
    # apl-source:24
    ت = ت + (خ - م) * (خ - م)
  # apl-source:25
  return ت // len(ق)
# apl-source:26

# apl-source:27
تأكد_يساوي(ف([23, -14, -20, 27, -6]), 374, "حالة 1")
# apl-source:28
تأكد_يساوي(ف([18, 16, -1, 55, 38, -20, 2, 20]), 475, "حالة 2")
# apl-source:29
تأكد_يساوي(ف([38, 14, 40, 53, 43, 27]), 154, "حالة 3")
# apl-source:30
تأكد_يساوي(ف([-1, -6, -12, -3, 16]), 88, "حالة 4")
# apl-source:31
