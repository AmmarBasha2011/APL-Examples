
# apl-source:1
# مثال 95027 — قائمة: نفلتر اللي بين 9 و20، نحوّل بـنصف القيمة (قسمة صحيحة)، نفلتر الناتج غير السالبة، ونطلع عدد الزوجي
# apl-source:2
# filter between, map half, filter result nonneg, reduce evens
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95027-list2-between-half-nonneg-evens.apl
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
    if 9 <= x <= 20:
      # apl-source:22
      y = x // 2
      # apl-source:23
      if y >= 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return len([y for y in r if y % 2 == 0])
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([16, 14, 9]), 2, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([7, 22, 11, 15]), 0, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([28, -9, 15, -6, -8]), 0, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([0, 3, 12, 19, -5, 15, 24]), 1, "حالة 5")
# apl-source:31
