
# apl-source:1
# مثال 6530 — عدد أرقام العدد في الأساس 10
# apl-source:2
# Number of digits in base 10
# apl-source:3
# Demonstrates: خوارزميات متنوعة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6530-digit-count-base-10.apl
# apl-source:6

# apl-source:7
# نقسم حتى يصبح العدد صفراً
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
def ف(ن):
  # apl-source:18
  if ن == 0:
    # apl-source:19
    return 1
  # apl-source:20
  ع = 0
  # apl-source:21
  while ن > 0:
    # apl-source:22
    ع = ع + 1
    # apl-source:23
    ن = ن // 10
  # apl-source:24
  return ع
# apl-source:25

# apl-source:26
تأكد_يساوي(ف(0), 1, "حالة 1")
# apl-source:27
تأكد_يساوي(ف(1), 1, "حالة 2")
# apl-source:28
تأكد_يساوي(ف(10), 2, "حالة 3")
# apl-source:29
تأكد_يساوي(ف(99), 2, "حالة 4")
# apl-source:30
تأكد_يساوي(ف(1000), 4, "حالة 5")
# apl-source:31
