
# apl-source:1
# مثال 6403 — القوة بالباقي على 38
# apl-source:2
# Modular power mod 38
# apl-source:3
# Demonstrates: متتاليات ونظرية الأعداد
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6403-modpow-38.apl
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
    ر = ر * ب % 38
  # apl-source:21
  return ر
# apl-source:22

# apl-source:23
تأكد_يساوي(ف(2, 0), 1, "حالة 1")
# apl-source:24
تأكد_يساوي(ف(2, 10), 36, "حالة 2")
# apl-source:25
تأكد_يساوي(ف(3, 7), 21, "حالة 3")
# apl-source:26
تأكد_يساوي(ف(7, 13), 7, "حالة 4")
# apl-source:27
تأكد_يساوي(ف(10, 20), 24, "حالة 5")
# apl-source:28
