
# apl-source:1
# مثال 2080 — وسائط افتراضية ومسمّاة
# apl-source:2
# Default and keyword arguments
# apl-source:3
# Demonstrates: وسائط افتراضية، مسمّاة، إلزامية بعد نجمة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2080-default-keyword-args.apl
# apl-source:6

# apl-source:7
# الوسيط اللي ليه قيمة افتراضية ممكن تسيبه.
# apl-source:8
# والوسائط بعد * لازم تتمرر بالاسم، فمفيش لبس في الترتيب.
# apl-source:9

# apl-source:10
def فاتورة(بند, كمية=1, سعر=100, *, خصم=0):
    # apl-source:11
    مجموع = كمية * سعر
    # apl-source:12
    return مجموع - خصم
# apl-source:13

# apl-source:14
print(فاتورة("كتاب"))
# apl-source:15
print(فاتورة("كتاب", 3))
# apl-source:16
print(فاتورة("كتاب", سعر=50))
# apl-source:17
print(فاتورة("كتاب", 2, 40, خصم=10))
# apl-source:18

# apl-source:19
# الوسائط بالاسم مش لازم بنفس الترتيب
# apl-source:20
print(فاتورة("قلم", سعر=5, كمية=10))
# apl-source:21

# apl-source:22
# تمرير قاموس كوسائط مسمّاة
# apl-source:23
خيارات = {"كمية": 2, "سعر": 30, "خصم": 5}
# apl-source:24
print(فاتورة("شنطة", **خيارات))
# apl-source:25

# apl-source:26
# قيمة افتراضية متغيرة: لازم None مش قائمة
# apl-source:27
def أضف(عنصر, قائمة_=لا_شيء):
    # apl-source:28
    if قائمة_ is None:
        # apl-source:29
        قائمة_ = []
    # apl-source:30
    قائمة_.append(عنصر)
    # apl-source:31
    return قائمة_
# apl-source:32

# apl-source:33
print(أضف(1), أضف(2))
# apl-source:34
