
# apl-source:1
# مثال 95030 — قائمة: نفلتر غير الصفرية، نحوّل بـالعدد ونصفه، نفلتر الناتج الزوجية، ونطلع المجموع المتناوب
# apl-source:2
# filter nonzero, map oneandhalf, filter result even, reduce alt
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95030-list2-nonzero-oneandhalf-even-alt.apl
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
    if x != 0:
      # apl-source:22
      y = x + x // 2
      # apl-source:23
      if y % 2 == 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  t = 0
  # apl-source:26
  for i in range(len(r)):
    # apl-source:27
    if i % 2 == 0:
      # apl-source:28
      t = t + r[i]
    # apl-source:29
    else:
      # apl-source:30
      t = t - r[i]
  # apl-source:31
  return t
# apl-source:32
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:33
تأكد_يساوي(ف([10, 9]), 0, "حالة 2")
# apl-source:34
تأكد_يساوي(ف([6, -6, 11, 12, 12, 1]), 16, "حالة 3")
# apl-source:35
تأكد_يساوي(ف([-7, 21, 20, 11]), 14, "حالة 4")
# apl-source:36
تأكد_يساوي(ف([-8, -2, 16, 5, 27, 21, 19, 16, 19]), -28, "حالة 5")
# apl-source:37
