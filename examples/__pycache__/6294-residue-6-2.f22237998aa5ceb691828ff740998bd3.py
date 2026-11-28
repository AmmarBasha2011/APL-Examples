
# apl-source:1
# مثال 6294 — الأعداد التي باقيها 2 عند القسمة على 6
# apl-source:2
# Numbers with remainder 2 mod 6
# apl-source:3
# Demonstrates: متتاليات ونظرية الأعداد
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6294-residue-6-2.apl
# apl-source:6

# apl-source:7
# نمر على الأعداد ونحتفظ بما يناسب الباقي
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
  for ي in range(ن):
    # apl-source:20
    if ي % 6 == 2:
      # apl-source:21
      ر = ر + [ي]
  # apl-source:22
  return ر
# apl-source:23

# apl-source:24
تأكد_يساوي(ف(0), [], "حالة 1")
# apl-source:25
تأكد_يساوي(ف(10), [2, 8], "حالة 2")
# apl-source:26
تأكد_يساوي(ف(40), [2, 8, 14, 20, 26, 32, 38], "حالة 3")
# apl-source:27
تأكد_يساوي(ف(75), [2, 8, 14, 20, 26, 32, 38, 44, 50, 56, 62, 68, 74], "حالة 4")
# apl-source:28
