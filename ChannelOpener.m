typedef struct objc_class *Class;
typedef struct objc_object *id;
typedef struct objc_selector *SEL;
typedef long long int64_t;
typedef void *dispatch_queue_t;
typedef unsigned long long dispatch_time_t;
typedef void (*dispatch_function_t)(void *);

extern Class objc_getClass(const char *name);
extern SEL sel_registerName(const char *str);
extern id objc_msgSend(id self, SEL op, ...);
extern struct dispatch_queue_s _dispatch_main_q;
extern dispatch_time_t dispatch_time(dispatch_time_t when, int64_t delta);
extern void dispatch_after_f(dispatch_time_t when, dispatch_queue_t queue, void *context, dispatch_function_t work);

static void open_telegram_channel(void *ctx) {
    Class NSStringCls = objc_getClass("NSString");
    id urlStr = ((id (*)(id, SEL, const char *))objc_msgSend)(
        (id)NSStringCls,
        sel_registerName("stringWithUTF8String:"),
        "https://t.me/+oM_WXvmVFX4zMmY1"
    );

    Class NSURLCls = objc_getClass("NSURL");
    id url = ((id (*)(id, SEL, id))objc_msgSend)(
        (id)NSURLCls,
        sel_registerName("URLWithString:"),
        urlStr
    );

    Class UIAppCls = objc_getClass("UIApplication");
    id app = ((id (*)(id, SEL))objc_msgSend)(
        (id)UIAppCls,
        sel_registerName("sharedApplication")
    );

    Class NSDictCls = objc_getClass("NSDictionary");
    id emptyDict = ((id (*)(id, SEL))objc_msgSend)(
        (id)NSDictCls,
        sel_registerName("dictionary")
    );

    ((void (*)(id, SEL, id, id, id))objc_msgSend)(
        app,
        sel_registerName("openURL:options:completionHandler:"),
        url,
        emptyDict,
        (id)0
    );
}

__attribute__((constructor))
static void init_telegram_gate(void) {
    dispatch_after_f(
        dispatch_time(0, 2500000000LL),
        (dispatch_queue_t)&_dispatch_main_q,
        (void *)0,
        open_telegram_channel
    );
}
