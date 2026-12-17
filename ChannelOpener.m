#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

static void __attribute__((constructor)) initializeChannelOpener(void) {
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidBecomeActiveNotification
                                                      object:nil
                                                       queue:[NSOperationQueue mainQueue]
                                                  usingBlock:^(NSNotification * _Nonnull note) {
        static dispatch_once_t onceToken;
        dispatch_once(&onceToken, ^{
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                NSURL *channelURL = [NSURL URLWithString:@"https://t.me/+oM_WXvmVFX4zMmY1"];
                UIApplication *app = [UIApplication sharedApplication];
                if ([app canOpenURL:channelURL]) {
                    [app openURL:channelURL options:@{} completionHandler:nil];
                }
            });
        });
    }];
}
