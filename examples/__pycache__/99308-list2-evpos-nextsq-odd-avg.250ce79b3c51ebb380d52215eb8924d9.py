
# apl-source:1
# مثال 99308 — قائمة: نفلتر الزوجية الموجبة، نحوّل بـمربع التالي، نفلتر الناتج الفردية، ونطلع المتوسط (قسمة صحيحة)
# apl-source:2
# filter evpos, map nextsq, filter result odd, reduce avg
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/99308-list2-evpos-nextsq-odd-avg.apl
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
      y = (x + 1) * (x + 1)
      # apl-source:23
      if y % 2 == 1:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return 0
  # apl-source:27
  return sum(r) // len(r)
# apl-source:28
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([14, 9, 21]), 225, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([19, 22, 24, 29, 10]), 425, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([26, 11, 9, 19, 0, 4]), 377, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([0, -4, 25, 8, -3, 23, 21]), 81, "حالة 5")
# apl-source:33
