
# apl-source:1
# مثال 9699 — الفرق بين أكبر قيمتين متتاليتين (مجموعة 1)
# apl-source:2
# spread (data set 1)
# apl-source:3
# Demonstrates: إحصاء وبحث
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/9699-stat-spread-set1.apl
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
  س = sorted(ق)
  # apl-source:19
  م = 0
  # apl-source:20
  for ي in range(1, len(س)):
    # apl-source:21
    م = max(م, س[ي] - س[ي - 1])
  # apl-source:22
  return م
# apl-source:23

# apl-source:24
تأكد_يساوي(ف([53, -10, 42, 13, -16, -20, -2, 55, 40]), 27, "حالة 1")
# apl-source:25
تأكد_يساوي(ف([27, 20, -18, 14, 42, 5, 32, 48, 49]), 23, "حالة 2")
# apl-source:26
تأكد_يساوي(ف([-8, 4, 52, 50, 13, 58, -9, 34]), 21, "حالة 3")
# apl-source:27
تأكد_يساوي(ف([-9, 26, 32, 12, 36]), 21, "حالة 4")
# apl-source:28
