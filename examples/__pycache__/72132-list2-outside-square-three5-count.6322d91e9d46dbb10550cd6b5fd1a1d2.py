
# apl-source:1
# مثال 72132 — قائمة: نفلتر اللي خارج المدى من -2 إلى 2، نحوّل بـالتربيع، نفلتر الناتج من مضاعفات 3 أو 5، ونطلع العدد
# apl-source:2
# filter outside, map square, filter result three5, reduce count
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/72132-list2-outside-square-three5-count.apl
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
    if x > 2 or x < -2:
      # apl-source:22
      y = x * x
      # apl-source:23
      if y % 3 == 0 or y % 5 == 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return len(r)
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([1, 29, 13]), 0, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([11, 25, 2, 27, 0, -1]), 2, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([-5, 15, -2, 1, 15, 12]), 4, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([-1, 28, 4, 7, 1, 5, 3, 2]), 2, "حالة 5")
# apl-source:31
