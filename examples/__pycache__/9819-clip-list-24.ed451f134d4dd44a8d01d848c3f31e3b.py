
# apl-source:1
# مثال 9819 — قص كل عنصر عند 24
# apl-source:2
# Clip every item at 24
# apl-source:3
# Demonstrates: إحصاء وبحث
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/9819-clip-list-24.apl
# apl-source:6

# apl-source:7
# نأخذ الأصغر بين العنصر والحد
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
  ر = []
  # apl-source:19
  for خ in ق:
    # apl-source:20
    ر = ر + [min(خ, 24)]
  # apl-source:21
  return ر
# apl-source:22

# apl-source:23
تأكد_يساوي(ف([0, 5, 10, 15, 20, 25, 30, 35]), [0, 5, 10, 15, 20, 24, 24, 24], "حالة 1")
# apl-source:24
تأكد_يساوي(ف([]), [], "حالة 2")
# apl-source:25
تأكد_يساوي(ف([24, 25, 23]), [24, 24, 23], "حالة 3")
# apl-source:26
