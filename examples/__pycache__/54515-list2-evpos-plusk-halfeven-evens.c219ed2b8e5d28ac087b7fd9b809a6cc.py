
# apl-source:1
# مثال 54515 — قائمة: نفلتر الزوجية الموجبة، نحوّل بـزائد 2، نفلتر الناتج اللي نصفها زوجي، ونطلع عدد الزوجي
# apl-source:2
# filter evpos, map plusk, filter result halfeven, reduce evens
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/54515-list2-evpos-plusk-halfeven-evens.apl
# apl-source:6

# apl-source:7
# نفلتر العنصر ونحوّله
# apl-source:8
# نفلتر الناتج ونجمعه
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
def ف(a):
  # apl-source:19
  r = []
  # apl-source:20
  for x in a:
    # apl-source:21
    if x % 2 == 0 and x > 0:
      # apl-source:22
      y = x + 2
      # apl-source:23
      if y // 2 % 2 == 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return len([y for y in r if y % 2 == 0])
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([-6, 26]), 1, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([17, 15, 20, -5, 14]), 1, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([23, 11, 11, 28, 9, -8, 1]), 0, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([21, 18, -4, 22, 22, 25, 13]), 3, "حالة 5")
# apl-source:31
