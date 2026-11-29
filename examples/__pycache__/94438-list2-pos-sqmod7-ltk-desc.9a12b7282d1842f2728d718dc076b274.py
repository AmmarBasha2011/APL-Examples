
# apl-source:1
# مثال 94438 — قائمة: نفلتر الموجبة، نحوّل بـمربع باقي 7، نفلتر الناتج الأصغر من 6، ونطلع الترتيب التنازلي
# apl-source:2
# filter pos, map sqmod7, filter result ltk, reduce desc
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/94438-list2-pos-sqmod7-ltk-desc.apl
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
    if x > 0:
      # apl-source:22
      y = x * x % 7
      # apl-source:23
      if y < 6:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sorted(r, reverse=True)
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([24]), [2], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([28, 25, 22, 8, 9]), [4, 2, 1, 1, 0], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([16, -9, 12, 23, -7]), [4, 4, 4], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([27, 2, 29, 20, 27, -2, -6]), [4, 1, 1, 1, 1], "حالة 5")
# apl-source:31
