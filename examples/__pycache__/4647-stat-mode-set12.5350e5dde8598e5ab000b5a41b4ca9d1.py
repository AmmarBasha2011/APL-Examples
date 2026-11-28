
# apl-source:1
# مثال 4647 — المنوال (الأصغر عند التساوي) (مجموعة 12)
# apl-source:2
# mode (data set 12)
# apl-source:3
# Demonstrates: إحصاء وبحث
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/4647-stat-mode-set12.apl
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
  د = {}
  # apl-source:19
  for خ in ق:
    # apl-source:20
    د[خ] = د.get(خ, 0) + 1
  # apl-source:21
  ب = ق[0]
  # apl-source:22
  for خ in sorted(ق):
    # apl-source:23
    if د[خ] > د[ب] or (د[خ] == د[ب] and خ < ب):
      # apl-source:24
      ب = خ
  # apl-source:25
  return ب
# apl-source:26

# apl-source:27
تأكد_يساوي(ف([16, -20, 1, 32, -7, 4, 27, -1, 16]), 16, "حالة 1")
# apl-source:28
تأكد_يساوي(ف([17, -14, 23, -2, -9, 58]), -14, "حالة 2")
# apl-source:29
تأكد_يساوي(ف([-20, 23, -2, 18, 42]), -20, "حالة 3")
# apl-source:30
تأكد_يساوي(ف([36, -4, 2, 55, 13, 60, 14, 37, 10]), -4, "حالة 4")
# apl-source:31
