
# apl-source:1
# مثال 98359 — قائمة: نفلتر الزوجية الموجبة، نحوّل بـمربع ناقص العدد، نفلتر الناتج غير الصفرية، ونطلع العدد
# apl-source:2
# filter evpos, map sqminus, filter result nonzero, reduce count
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/98359-list2-evpos-sqminus-nonzero-count.apl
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
      y = x * x - x
      # apl-source:23
      if y != 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return len(r)
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([3, 16]), 1, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([22, 0, 8, 3, 27]), 2, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([-3, 25, 21, 12, 5, 14, 21]), 2, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([25, 13, 14, -5, 1]), 1, "حالة 5")
# apl-source:31
