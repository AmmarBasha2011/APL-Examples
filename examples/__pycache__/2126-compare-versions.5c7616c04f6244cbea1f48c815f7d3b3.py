
# apl-source:1
# مثال 2126 — مقارنة أرقام الإصدارات
# apl-source:2
# Compare version strings
# apl-source:3
# Demonstrates: تقسيم، تحويل، مقارنة أجزاء
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2126-compare-versions.apl
# apl-source:6

# apl-source:7
# المقارنة النصية بتغلط: "1.10" أصغر من "1.9" كنص.
# apl-source:8
# الحل: قسّم على النقاط، حوّل كل جزء لرقم، وقارن القوايم.
# apl-source:9

# apl-source:10
def أجزاء(إصدار):
    # apl-source:11
    return [int(ج) for ج in إصدار.split(".")]
# apl-source:12

# apl-source:13
def قارن(أ, ب):
    # apl-source:14
    أجزاء_أ = أجزاء(أ)
    # apl-source:15
    أجزاء_ب = أجزاء(ب)
    # apl-source:16
    حجم = max(len(أجزاء_أ), len(أجزاء_ب))
    # apl-source:17
    for i in range(حجم):
        # apl-source:18
        س = أجزاء_أ[i] if i < len(أجزاء_أ) else 0
        # apl-source:19
        ص = أجزاء_ب[i] if i < len(أجزاء_ب) else 0
        # apl-source:20
        if س < ص:
            # apl-source:21
            return -1
        # apl-source:22
        if س > ص:
            # apl-source:23
            return 1
    # apl-source:24
    return 0
# apl-source:25

# apl-source:26
print(قارن("1.10", "1.9"))
# apl-source:27
print(قارن("2.0", "2.0.0"))
# apl-source:28
print(قارن("1.2.3", "1.2.4"))
# apl-source:29

# apl-source:30
# أحدث إصدار في قائمة
# apl-source:31
إصدارات = ["1.9.3", "1.10.0", "1.2.11"]
# apl-source:32
print(max(إصدارات, key=أجزاء))
# apl-source:33

# apl-source:34
# المقارنة النصية الغلط، للمقارنة
# apl-source:35
print(sorted(إصدارات))
# apl-source:36
