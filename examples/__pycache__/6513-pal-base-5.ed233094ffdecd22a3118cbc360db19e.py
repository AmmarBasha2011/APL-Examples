
# apl-source:1
# مثال 6513 — هل العدد متناظر في الأساس 5؟
# apl-source:2
# Palindrome in base 5
# apl-source:3
# Demonstrates: خوارزميات متنوعة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6513-pal-base-5.apl
# apl-source:6

# apl-source:7
# نستخرج أرقام العدد في الأساس
# apl-source:8
# ونقارنها بمعكوسها
# apl-source:9

# apl-source:10
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:11
  if فعلي != متوقع:
    # apl-source:12
    print("فشل:", اسم)
    # apl-source:13
    print("  متوقع:", متوقع)
    # apl-source:14
    print("  فعلي:", فعلي)
    # apl-source:15
    قياسي_نظام_اخرج(1)
  # apl-source:16
  print("ناجح:", اسم)
# apl-source:17

# apl-source:18
def ف(ن):
  # apl-source:19
  د = []
  # apl-source:20
  if ن == 0:
    # apl-source:21
    د = [0]
  # apl-source:22
  while ن > 0:
    # apl-source:23
    د = [ن % 5] + د
    # apl-source:24
    ن = ن // 5
  # apl-source:25
  return د == د[::-1]
# apl-source:26

# apl-source:27
تأكد_يساوي(ف(0), True, "حالة 1")
# apl-source:28
تأكد_يساوي(ف(1), True, "حالة 2")
# apl-source:29
تأكد_يساوي(ف(5), False, "حالة 3")
# apl-source:30
تأكد_يساوي(ف(9), False, "حالة 4")
# apl-source:31
تأكد_يساوي(ف(33), False, "حالة 5")
# apl-source:32
تأكد_يساوي(ف(121), False, "حالة 6")
# apl-source:33
تأكد_يساوي(ف(585), False, "حالة 7")
# apl-source:34
تأكد_يساوي(ف(100), False, "حالة 8")
# apl-source:35
