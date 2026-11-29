
# apl-source:1
# مثال 73706 — قائمة: نفلتر اللي باقي قسمتها على 7 أقل من 3، نحوّل بـثلاثة أمثال ناقص واحد، نفلتر الناتج اللي باقي قسمتها على 7 أقل من 3، ونطلع المجاميع التراكمية
# apl-source:2
# filter mod7, map t3m1, filter result mod7, reduce running
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/73706-list2-mod7-t3m1-mod7-running.apl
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
    if x % 7 < 3:
      # apl-source:22
      y = 3 * x - 1
      # apl-source:23
      if y % 7 < 3:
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
تأكد_يساوي(ف([20, 3]), [], "حالة 2")
# apl-source:33
تأكد_يساوي(ف([16, 5, -7, 26, 13, 11]), [], "حالة 3")
# apl-source:34
تأكد_يساوي(ف([-3, 11, 6, 15, -6, 30, 0]), [44, 25], "حالة 4")
# apl-source:35
تأكد_يساوي(ف([30, 15, 15, 10, 0, 4, 13]), [44, 88], "حالة 5")
# apl-source:36
