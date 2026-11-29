
# apl-source:1
# مثال 95001 — قائمة: نفلتر الزوجية الموجبة، نحوّل بـتقييد من تحت عند 3، نفلتر الناتج اللي خارج المدى من -3 إلى 3، ونطلع المجموع المتناوب
# apl-source:2
# filter evpos, map floork, filter result outside, reduce alt
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95001-list2-evpos-floork-outside-alt.apl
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
      y = max(x, 3)
      # apl-source:23
      if y > 3 or y < -3:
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
تأكد_يساوي(ف([-7]), 0, "حالة 2")
# apl-source:34
تأكد_يساوي(ف([-2, 22, 16, 22]), 28, "حالة 3")
# apl-source:35
تأكد_يساوي(ف([-6, -5, 11, 30, 22, 4, 25, 20]), -8, "حالة 4")
# apl-source:36
تأكد_يساوي(ف([-2, -4, 8, 29, 3, 24]), -16, "حالة 5")
# apl-source:37
