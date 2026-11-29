
# apl-source:1
# مثال 85377 — قائمة: نفلتر الزوجية، نحوّل بـالتربيع، نفلتر الناتج الزوجية الموجبة، ونطلع المجاميع التراكمية
# apl-source:2
# filter even, map square, filter result evpos, reduce running
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/85377-list2-even-square-evpos-running.apl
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
    if x % 2 == 0:
      # apl-source:22
      y = x * x
      # apl-source:23
      if y % 2 == 0 and y > 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  out = []
  # apl-source:26
  t = 0
  # apl-source:27
  for y in r:
    # apl-source:28
    t = t + y
    # apl-source:29
    out.append(t)
  # apl-source:30
  return out
# apl-source:31
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:32
تأكد_يساوي(ف([18, -6]), [324, 360], "حالة 2")
# apl-source:33
تأكد_يساوي(ف([23, -1, 10, 25, 21, 16, 7, 8]), [100, 356, 420], "حالة 3")
# apl-source:34
تأكد_يساوي(ف([23, 13, 30, 22, 7, 6, 6]), [900, 1384, 1420, 1456], "حالة 4")
# apl-source:35
تأكد_يساوي(ف([21, 15, -6, -4, 24, 24, 8]), [36, 52, 628, 1204, 1268], "حالة 5")
# apl-source:36
