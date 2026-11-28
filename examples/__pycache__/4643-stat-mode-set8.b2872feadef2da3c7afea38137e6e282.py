
# apl-source:1
# مثال 4643 — المنوال (الأصغر عند التساوي) (مجموعة 8)
# apl-source:2
# mode (data set 8)
# apl-source:3
# Demonstrates: إحصاء وبحث
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/4643-stat-mode-set8.apl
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
تأكد_يساوي(ف([34, -9, 42, 15]), -9, "حالة 1")
# apl-source:28
تأكد_يساوي(ف([9, 25, 50, 37, 56, -12, -16]), -16, "حالة 2")
# apl-source:29
تأكد_يساوي(ف([14, 60, -10, 12, 60, 2, 33, 43, 11]), 60, "حالة 3")
# apl-source:30
تأكد_يساوي(ف([24, -7, 14]), -7, "حالة 4")
# apl-source:31
