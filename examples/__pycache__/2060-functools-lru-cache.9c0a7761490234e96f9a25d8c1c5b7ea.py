
# apl-source:1
# مثال 2060 — تخزين نتيجة الدالة
# apl-source:2
# Cache a function's result
# apl-source:3
# Demonstrates: lru_cache، نداءات متكررة، عدّاد
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2060-functools-lru-cache.apl
# apl-source:6

# apl-source:7
# lru_cache بتحفظ نتيجة كل وسيط، فالنداء التاني بيرجع على طول.
# apl-source:8
# أسهل طريقة تشوف الفرق: عدّاد جوه الدالة.
# apl-source:9

# apl-source:10
from functools import lru_cache
# apl-source:11

# apl-source:12
@lru_cache(maxsize=None)
# apl-source:13
def فيبو(ن):
    # apl-source:14
    return ن if ن < 2 else فيبو(ن - 1) + فيبو(ن - 2)
# apl-source:15

# apl-source:16
print(فيبو(30))
# apl-source:17
print(فيبو.cache_info().hits, فيبو.cache_info().misses)
# apl-source:18

# apl-source:19
# من غير تخزين، نفس الحساب بياخد وقت أطول بكتير
# apl-source:20
def فيبو_بطيء(ن):
    # apl-source:21
    return ن if ن < 2 else فيبو_بطيء(ن - 1) + فيبو_بطيء(ن - 2)
# apl-source:22

# apl-source:23
print(فيبو_بطيء(12))
# apl-source:24

# apl-source:25
# مسح التخزين
# apl-source:26
فيبو.cache_clear()
# apl-source:27
print(فيبو.cache_info().currsize)
# apl-source:28

# apl-source:29
# نفس الفكرة بقاموس بإيدك
# apl-source:30
مذكرة = {}
# apl-source:31
def فيبو_يدوي(ن):
    # apl-source:32
    if ن in مذكرة:
        # apl-source:33
        return مذكرة[ن]
    # apl-source:34
    نتيجة = ن if ن < 2 else فيبو_يدوي(ن - 1) + فيبو_يدوي(ن - 2)
    # apl-source:35
    مذكرة[ن] = نتيجة
    # apl-source:36
    return نتيجة
# apl-source:37

# apl-source:38
print(فيبو_يدوي(20), len(مذكرة))
# apl-source:39
