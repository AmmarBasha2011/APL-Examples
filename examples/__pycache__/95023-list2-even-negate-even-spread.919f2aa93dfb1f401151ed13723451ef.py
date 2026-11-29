
# apl-source:1
# مثال 95023 — قائمة: نفلتر الزوجية، نحوّل بـعكس الإشارة، نفلتر الناتج الزوجية، ونطلع الفرق بين الأكبر والأصغر
# apl-source:2
# filter even, map negate, filter result even, reduce spread
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95023-list2-even-negate-even-spread.apl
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
      y = -x
      # apl-source:23
      if y % 2 == 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return 0
  # apl-source:27
  return max(r) - min(r)
# apl-source:28
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([19, 13, 8]), 0, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([2, 2, 8, 10]), 8, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([17, 11, 8, 13, 18, 9, 21, 29]), 10, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([8, 23, 9, 20, 17, 3, -1, 7]), 12, "حالة 5")
# apl-source:33
