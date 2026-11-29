
# apl-source:1
# مثال 56732 — قائمة: نفلتر اللي آخر رقمها أقل من 5، نحوّل بـناقص 9، نفلتر الناتج اللي باقي قسمتها على 7 أقل من 3، ونطلع أكبر ثلاثة
# apl-source:2
# filter smalldig, map minusk, filter result mod7, reduce top3
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/56732-list2-smalldig-minusk-mod7-top3.apl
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
    if abs(x) % 10 < 5:
      # apl-source:22
      y = x - 9
      # apl-source:23
      if y % 7 < 3:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sorted(r, reverse=True)[:3]
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([26]), [], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([10, 27, 23, 24, 14, 3, 27, -4]), [15, 14, 1], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([23, -9, -1, -7, 3, 6, 13]), [14, -6], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([9, 19, -2, 14, 4]), [-5], "حالة 5")
# apl-source:31
