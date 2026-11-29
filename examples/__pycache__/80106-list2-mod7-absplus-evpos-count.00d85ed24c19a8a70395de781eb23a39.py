
# apl-source:1
# مثال 80106 — قائمة: نفلتر اللي باقي قسمتها على 7 أقل من 3، نحوّل بـالقيمة المطلقة زائد واحد، نفلتر الناتج الزوجية الموجبة، ونطلع العدد
# apl-source:2
# filter mod7, map absplus, filter result evpos, reduce count
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/80106-list2-mod7-absplus-evpos-count.apl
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
    if x % 7 < 3:
      # apl-source:22
      y = abs(x) + 1
      # apl-source:23
      if y % 2 == 0 and y > 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return len(r)
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([-2]), 0, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([12, 26, 30, 8, 9]), 1, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([8, 10, 25, -7, -9]), 1, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([13, -2, -2, 15, 5, 30, 26, 1, 22]), 2, "حالة 5")
# apl-source:31
