
# apl-source:1
# مثال 6252 — متتالية a(n) = 7·a(n-1) + 6·a(n-2) تبدأ بـ 1,2
# apl-source:2
# Linear recurrence p=7 q=6 start 1,2
# apl-source:3
# Demonstrates: متتاليات ونظرية الأعداد
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6252-recur-p7-q6-s12.apl
# apl-source:6

# apl-source:7
# كل حد يعتمد على الحدين السابقين
# apl-source:8
# نحدّث زوجاً من المتغيرات في كل خطوة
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
def ف(ن):
  # apl-source:19
  س = 1
  # apl-source:20
  ص = 2
  # apl-source:21
  for ي in range(ن):
    # apl-source:22
    ت = 7 * ص + 6 * س
    # apl-source:23
    س = ص
    # apl-source:24
    ص = ت
  # apl-source:25
  return س
# apl-source:26

# apl-source:27
تأكد_يساوي(ف(0), 1, "حالة 1")
# apl-source:28
تأكد_يساوي(ف(1), 2, "حالة 2")
# apl-source:29
تأكد_يساوي(ف(2), 20, "حالة 3")
# apl-source:30
تأكد_يساوي(ف(5), 9200, "حالة 4")
# apl-source:31
تأكد_يساوي(ف(8), 4319120, "حالة 5")
# apl-source:32
تأكد_يساوي(ف(12), 15758934416, "حالة 6")
# apl-source:33
