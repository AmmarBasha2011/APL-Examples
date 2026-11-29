
# apl-source:1
# مثال 93679 — قائمة: نفلتر الزوجية الموجبة، نحوّل بـالضعف، نفلتر الناتج الزوجية، ونطلع المجاميع التراكمية
# apl-source:2
# filter evpos, map double, filter result even, reduce running
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/93679-list2-evpos-double-even-running.apl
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
      y = x * 2
      # apl-source:23
      if y % 2 == 0:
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
تأكد_يساوي(ف([-7, 20]), [40], "حالة 2")
# apl-source:33
تأكد_يساوي(ف([18, 11, 8, 9, 18, -2, 18]), [36, 52, 88, 124], "حالة 3")
# apl-source:34
تأكد_يساوي(ف([-3, -7, 11, 25]), [], "حالة 4")
# apl-source:35
تأكد_يساوي(ف([13, -7, -5, 18, 3, -5]), [36], "حالة 5")
# apl-source:36
