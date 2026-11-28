
# apl-source:1
# مثال 6262 — عدد الأعداد التي مجموع أرقامها 10
# apl-source:2
# Count numbers below n with digit sum 10
# apl-source:3
# Demonstrates: متتاليات ونظرية الأعداد
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6262-count-digitsum-10.apl
# apl-source:6

# apl-source:7
# نجمع أرقام كل عدد ونقارن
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
  ع = 0
  # apl-source:19
  for ي in range(ن):
    # apl-source:20
    م = 0
    # apl-source:21
    ت = ي
    # apl-source:22
    while ت > 0:
      # apl-source:23
      م = م + ت % 10
      # apl-source:24
      ت = ت // 10
    # apl-source:25
    if م == 10:
      # apl-source:26
      ع = ع + 1
  # apl-source:27
  return ع
# apl-source:28

# apl-source:29
تأكد_يساوي(ف(10), 0, "حالة 1")
# apl-source:30
تأكد_يساوي(ف(100), 9, "حالة 2")
# apl-source:31
تأكد_يساوي(ف(300), 28, "حالة 3")
# apl-source:32
تأكد_يساوي(ف(500), 43, "حالة 4")
# apl-source:33
