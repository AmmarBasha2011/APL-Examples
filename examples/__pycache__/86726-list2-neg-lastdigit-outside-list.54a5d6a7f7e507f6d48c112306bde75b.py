
# apl-source:1
# مثال 86726 — قائمة: نفلتر السالبة، نحوّل بـآخر رقم، نفلتر الناتج اللي خارج المدى من -2 إلى 2، ونطلع القائمة نفسها
# apl-source:2
# filter neg, map lastdigit, filter result outside, reduce list
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/86726-list2-neg-lastdigit-outside-list.apl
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
      y = abs(x) % 10
      # apl-source:23
      if y > 2 or y < -2:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return r
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([29]), [], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([-3, 27, -3, 19, 8, 25]), [3, 3], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([-9, 18, 8, 3]), [9], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([2, 5, 18, 23, -9, 12, 3]), [9], "حالة 5")
# apl-source:31
