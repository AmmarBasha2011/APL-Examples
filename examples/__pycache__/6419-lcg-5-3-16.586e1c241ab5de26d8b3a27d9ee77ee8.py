
# apl-source:1
# مثال 6419 — مولّد أرقام عشوائية خطي (5,3,16)
# apl-source:2
# LCG a=5 c=3 m=16
# apl-source:3
# Demonstrates: متتاليات ونظرية الأعداد
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6419-lcg-5-3-16.apl
# apl-source:6

# apl-source:7
# س = (أ × س + ج) % م
# apl-source:8
# النتيجة محتومة لأن البذرة ثابتة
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
def ف(س, ن):
  # apl-source:19
  ر = []
  # apl-source:20
  for ي in range(ن):
    # apl-source:21
    س = (5 * س + 3) % 16
    # apl-source:22
    ر = ر + [س]
  # apl-source:23
  return ر
# apl-source:24

# apl-source:25
تأكد_يساوي(ف(1, 5), [8, 11, 10, 5, 12], "حالة 1")
# apl-source:26
تأكد_يساوي(ف(0, 8), [3, 2, 13, 4, 7, 6, 1, 8], "حالة 2")
# apl-source:27
تأكد_يساوي(ف(7, 10), [6, 1, 8, 11, 10, 5, 12, 15, 14, 9], "حالة 3")
# apl-source:28
