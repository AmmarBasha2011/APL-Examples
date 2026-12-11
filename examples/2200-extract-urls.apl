# مثال 2200 — استخراج الروابط من نص
# Extracting links from text
# Demonstrates: تقسيم، شروط، نصوص
#
# Run:  python apl.py examples/2200-extract-urls.apl

# الرابط بيبدأ بـ http أو www. بنشيل علامات الترقيم
# اللي بتلزق في آخره.

دالة روابط(نص):
    ناتج = []
    لكل كلمة في نص.split():
        نظيف = كلمة.strip(".,;:()[]<>\"'")
        لو نظيف.startswith("http") أو نظيف.startswith("www."):
            ناتج.append(نظيف)
    ارجع ناتج

اطبع(روابط("شوف https://example.com/a، وكمان www.test.org."))
اطبع(len(روابط("زور https://a.com و https://b.com")), "رابط")
