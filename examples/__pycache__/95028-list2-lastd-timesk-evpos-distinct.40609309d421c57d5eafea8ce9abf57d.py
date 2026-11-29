
# apl-source:1
# مثال 95028 — قائمة: نفلتر اللي آخر رقمها 2، نحوّل بـالضرب في 2، نفلتر الناتج الزوجية الموجبة، ونطلع عدد القيم المختلفة
# apl-source:2
# filter lastd, map timesk, filter result evpos, reduce distinct
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95028-list2-lastd-timesk-evpos-distinct.apl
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
    if abs(x) % 10 == 2:
      # apl-source:22
      y = x * 2
      # apl-source:23
      if y % 2 == 0 and y > 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return len(set(r))
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([30, 26, 22]), 1, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([8, -1, -5, 18, 15]), 0, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([9, 23, 30, 24]), 0, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([-2, 29, 5, 2, 24, 27, 22]), 2, "حالة 5")
# apl-source:31
