
# apl-source:1
# مثال 84797 — قائمة: نفلتر السالبة، نحوّل بـالبعد عن 6، نفلتر الناتج غير الصفرية، ونطلع عدد الموجب
# apl-source:2
# filter neg, map distk, filter result nonzero, reduce countpos
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/84797-list2-neg-distk-nonzero-countpos.apl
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
    if x < 0:
      # apl-source:22
      y = abs(x - 6)
      # apl-source:23
      if y != 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return len([y for y in r if y > 0])
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([4, -2]), 1, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([30, 26, 4, -5, 4, 25, 28]), 1, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([14, 8, -8, 20, -5, 20, 29]), 2, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([12, 22, 27, 8, 27, -6, 25, 14, 29]), 1, "حالة 5")
# apl-source:31
