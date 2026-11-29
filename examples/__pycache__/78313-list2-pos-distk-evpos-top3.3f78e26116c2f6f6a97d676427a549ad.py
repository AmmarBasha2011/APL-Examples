
# apl-source:1
# مثال 78313 — قائمة: نفلتر الموجبة، نحوّل بـالبعد عن 6، نفلتر الناتج الزوجية الموجبة، ونطلع أكبر ثلاثة
# apl-source:2
# filter pos, map distk, filter result evpos, reduce top3
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/78313-list2-pos-distk-evpos-top3.apl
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
      y = abs(x - 6)
      # apl-source:23
      if y % 2 == 0 and y > 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sorted(r, reverse=True)[:3]
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([1, 26]), [20], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([15, -8, 6, 22, 19]), [16], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([-1, 24, 19, 8, 17, 28, 7]), [22, 18, 2], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([13, 9, -8, 18, 29, 26, -4, -7]), [20, 12], "حالة 5")
# apl-source:31
