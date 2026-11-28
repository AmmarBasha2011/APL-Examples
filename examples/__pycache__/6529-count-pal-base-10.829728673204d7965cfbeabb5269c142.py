
# apl-source:1
# مثال 6529 — عدد المتناظرات في الأساس 10 حتى ن
# apl-source:2
# Count base-10 palindromes up to n
# apl-source:3
# Demonstrates: خوارزميات متنوعة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6529-count-pal-base-10.apl
# apl-source:6

# apl-source:7
# نفحص كل عدد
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
  for ي in range(ن + 1):
    # apl-source:20
    د = []
    # apl-source:21
    ت = ي
    # apl-source:22
    if ت == 0:
      # apl-source:23
      د = [0]
    # apl-source:24
    while ت > 0:
      # apl-source:25
      د = [ت % 10] + د
      # apl-source:26
      ت = ت // 10
    # apl-source:27
    if د == د[::-1]:
      # apl-source:28
      ع = ع + 1
  # apl-source:29
  return ع
# apl-source:30

# apl-source:31
تأكد_يساوي(ف(0), 1, "حالة 1")
# apl-source:32
تأكد_يساوي(ف(10), 10, "حالة 2")
# apl-source:33
تأكد_يساوي(ف(100), 19, "حالة 3")
# apl-source:34
تأكد_يساوي(ف(300), 39, "حالة 4")
# apl-source:35
