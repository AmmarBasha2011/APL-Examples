
# apl-source:1
# مثال 6409 — الأعداد التي لها 4 قواسم بالضبط
# apl-source:2
# Numbers up to n with exactly 4 divisors
# apl-source:3
# Demonstrates: متتاليات ونظرية الأعداد
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6409-exact-divisors-4.apl
# apl-source:6

# apl-source:7
# نعد القواسم لكل عدد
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
  ر = []
  # apl-source:19
  for ي in range(1, ن + 1):
    # apl-source:20
    ع = 0
    # apl-source:21
    for د in range(1, ي + 1):
      # apl-source:22
      if ي % د == 0:
        # apl-source:23
        ع = ع + 1
    # apl-source:24
    if ع == 4:
      # apl-source:25
      ر = ر + [ي]
  # apl-source:26
  return ر
# apl-source:27

# apl-source:28
تأكد_يساوي(ف(10), [6, 8, 10], "حالة 1")
# apl-source:29
تأكد_يساوي(ف(30), [6, 8, 10, 14, 15, 21, 22, 26, 27], "حالة 2")
# apl-source:30
تأكد_يساوي(ف(60), [6, 8, 10, 14, 15, 21, 22, 26, 27, 33, 34, 35, 38, 39, 46, 51, 55, 57, 58], "حالة 3")
# apl-source:31
