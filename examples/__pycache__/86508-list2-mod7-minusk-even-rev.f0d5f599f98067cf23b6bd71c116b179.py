
# apl-source:1
# مثال 86508 — قائمة: نفلتر اللي باقي قسمتها على 7 أقل من 3، نحوّل بـناقص 7، نفلتر الناتج الزوجية، ونطلع القائمة معكوسة
# apl-source:2
# filter mod7, map minusk, filter result even, reduce rev
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/86508-list2-mod7-minusk-even-rev.apl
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
      y = x - 7
      # apl-source:23
      if y % 2 == 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return r[::-1]
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([4, 9, -1]), [2], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([25, 0, -9, 4]), [], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([1, 24, 8, -3, 28]), [-6], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([1, 9, -2, -2, -7, 19, 7]), [0, -14, 2, -6], "حالة 5")
# apl-source:31
