
# apl-source:1
# مثال 95020 — قائمة: نفلتر الفردية الأكبر من 4، نحوّل بـمربع ناقص العدد، نفلتر الناتج اللي نصفها زوجي، ونطلع القائمة نفسها
# apl-source:2
# filter oddgt, map sqminus, filter result halfeven, reduce list
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95020-list2-oddgt-sqminus-halfeven-list.apl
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
    if x % 2 == 1 and x > 4:
      # apl-source:22
      y = x * x - x
      # apl-source:23
      if y // 2 % 2 == 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return r
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([-8, 8]), [], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([-4, -4, 21, 25, -2, 11]), [420, 600], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([10, -8, -7, -3, 27, 18, 17]), [272], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([3, 13, 26, 4, 2, -9, 30, 14, 5]), [156, 20], "حالة 5")
# apl-source:31
