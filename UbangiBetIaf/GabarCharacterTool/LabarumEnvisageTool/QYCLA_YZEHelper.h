
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef void (^TAsyncImageComplete)(NSString *path, UIImage *image);
@interface QYCLA_YZEHelper : NSObject
+ (void)qyParm_asyncDecodeImage:(NSString *)path queue:(dispatch_queue_t)queue complete:(TAsyncImageComplete)complete;
@end

NS_ASSUME_NONNULL_END
