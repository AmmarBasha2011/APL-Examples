
# apl-source:1
# مثال 2082 — دالة تجمع أي وسائط
# apl-source:2
# A function that takes any arguments
# apl-source:3
# Demonstrates: *args، **kwargs، تمرير للداخل
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2082-flexible-function.apl
# apl-source:6

# apl-source:7
# *أعداد بتلم الوسائط الموضعية في مجموعة،
# apl-source:8
# و **خيارات بتلم المسمّاة في قاموس.
# apl-source:9

# apl-source:10
def سجل(رسالة, *أجزاء, **خيارات):
    # apl-source:11
    سطر = رسالة
    # apl-source:12
    for ج in أجزاء:
        # apl-source:13
        سطر += " " + str(ج)
    # apl-source:14
    if "مستوى" in خيارات:
        # apl-source:15
        سطر = "[" + خيارات["مستوى"] + "] " + سطر
    # apl-source:16
    return سطر
# apl-source:17

# apl-source:18
print(سجل("بدأ"))
# apl-source:19
print(سجل("تم", "حفظ", 3, "ملفات"))
# apl-source:20
print(سجل("تحذير", مستوى="تنبيه"))
# apl-source:21

# apl-source:22
# تمرير الوسائط لدالة تانية زي ما هي
# apl-source:23
def غلاف(*أ, **ك):
    # apl-source:24
    print("قبل")
    # apl-source:25
    نتيجة = سجل(*أ, **ك)
    # apl-source:26
    print("بعد")
    # apl-source:27
    return نتيجة
# apl-source:28

# apl-source:29
print(غلاف("رسالة", مستوى="معلومة"))
# apl-source:30

# apl-source:31
# عدد الوسائط المسمّاة
# apl-source:32
def عدد_الخيارات(**خيارات):
    # apl-source:33
    return len(خيارات)
# apl-source:34

# apl-source:35
print(عدد_الخيارات(أ=1, ب=2))
# apl-source:36
