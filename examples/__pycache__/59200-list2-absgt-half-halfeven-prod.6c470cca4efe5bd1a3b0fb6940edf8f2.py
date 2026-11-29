
# apl-source:1
# مثال 59200 — قائمة: نفلتر اللي قيمتها المطلقة أكبر من 9، نحوّل بـنصف القيمة (قسمة صحيحة)، نفلتر الناتج اللي نصفها زوجي، ونطلع حاصل الضرب باقي 1009
# apl-source:2
# filter absgt, map half, filter result halfeven, reduce prod
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/59200-list2-absgt-half-halfeven-prod.apl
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
    if abs(x) > 9:
      # apl-source:22
      y = x // 2
      # apl-source:23
      if y // 2 % 2 == 0:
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
تأكد_يساوي(ف([0, 6]), 1, "حالة 2")
# apl-source:31
تأكد_يساوي(ف([20, -6, 29, 5, 5, 29, 30]), 1, "حالة 3")
# apl-source:32
تأكد_يساوي(ف([5, -9, 23, 3, -8, 11, 7]), 5, "حالة 4")
# apl-source:33
تأكد_يساوي(ف([21, 26, 24, 10, 16, 5]), 186, "حالة 5")
# apl-source:34
