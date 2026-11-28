
# apl-source:1
# مثال 6396 — القوة بالباقي على 31
# apl-source:2
# Modular power mod 31
# apl-source:3
# Demonstrates: متتاليات ونظرية الأعداد
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6396-modpow-31.apl
# apl-source:6

# apl-source:7
# نضرب ونأخذ الباقي في كل خطوة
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
def ف(ب, أ):
  # apl-source:18
  ر = 1
  # apl-source:19
  for ي in range(أ):
    # apl-source:20
    ر = ر * ب % 31
  # apl-source:21
  return ر
# apl-source:22

# apl-source:23
تأكد_يساوي(ف(2, 0), 1, "حالة 1")
# apl-source:24
تأكد_يساوي(ف(2, 10), 1, "حالة 2")
# apl-source:25
تأكد_يساوي(ف(3, 7), 17, "حالة 3")
# apl-source:26
تأكد_يساوي(ف(7, 13), 19, "حالة 4")
# apl-source:27
تأكد_يساوي(ف(10, 20), 25, "حالة 5")
# apl-source:28
