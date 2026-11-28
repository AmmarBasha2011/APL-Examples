
# apl-source:1
# مثال 9218 — خطوات كولاتز (مجموعة اختبار 33)
# apl-source:2
# collatz (test set 33)
# apl-source:3
# Demonstrates: دوال أساسية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/9218-num-collatz-set33.apl
# apl-source:6

# apl-source:7
# دالة على عدد واحد
# apl-source:8
# نختبرها على خمس قيم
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
  ع = 0
  # apl-source:20
  while ن != 1:
    # apl-source:21
    if ن % 2 == 0:
      # apl-source:22
      ن = ن // 2
    # apl-source:23
    else:
      # apl-source:24
      ن = 3 * ن + 1
    # apl-source:25
    ع = ع + 1
  # apl-source:26
  return ع
# apl-source:27

# apl-source:28
تأكد_يساوي(ف(83), 110, "حالة 1")
# apl-source:29
تأكد_يساوي(ف(42), 8, "حالة 2")
# apl-source:30
تأكد_يساوي(ف(139), 41, "حالة 3")
# apl-source:31
تأكد_يساوي(ف(164), 111, "حالة 4")
# apl-source:32
تأكد_يساوي(ف(196), 26, "حالة 5")
# apl-source:33
