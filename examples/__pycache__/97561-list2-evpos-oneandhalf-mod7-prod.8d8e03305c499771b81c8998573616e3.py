
# apl-source:1
# مثال 97561 — قائمة: نفلتر الزوجية الموجبة، نحوّل بـالعدد ونصفه، نفلتر الناتج اللي باقي قسمتها على 7 أقل من 3، ونطلع حاصل الضرب باقي 1009
# apl-source:2
# filter evpos, map oneandhalf, filter result mod7, reduce prod
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/97561-list2-evpos-oneandhalf-mod7-prod.apl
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
      y = x + x // 2
      # apl-source:23
      if y % 7 < 3:
        # apl-source:24
        r.append(y)
  # apl-source:25
  p = 1
  # apl-source:26
  for y in r:
    # apl-source:27
    p = p * y % 1009
  # apl-source:28
  return p
# apl-source:29
تأكد_يساوي(ف([]), 1, "حالة 1")
# apl-source:30
تأكد_يساوي(ف([30]), 1, "حالة 2")
# apl-source:31
تأكد_يساوي(ف([30, 5, 20, 26, 4, 28, -8, 0]), 251, "حالة 3")
# apl-source:32
تأكد_يساوي(ف([18, 7, 15, 2, 27, 5, 16]), 1, "حالة 4")
# apl-source:33
تأكد_يساوي(ف([5, 14, -3, 14, 9, 0, 22, 0]), 441, "حالة 5")
# apl-source:34
