
# apl-source:1
# مثال 95003 — قائمة: نفلتر اللي مش من مضاعفات 3، نحوّل بـزائد 9، نفلتر الناتج اللي بين 9 و21، ونطلع عدد القيم المختلفة
# apl-source:2
# filter not3, map plusk, filter result between, reduce distinct
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95003-list2-not3-plusk-between-distinct.apl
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
    if x % 3 != 0:
      # apl-source:22
      y = x + 9
      # apl-source:23
      if 9 <= y <= 21:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return len(set(r))
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([12, 20, 21]), 0, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([22, -6, 5, 13, -9, 12, 25]), 1, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([-3, 12, -4, -1, 1, 3, 13]), 1, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([26, -1, 8, 2, -7, 0]), 2, "حالة 5")
# apl-source:31
