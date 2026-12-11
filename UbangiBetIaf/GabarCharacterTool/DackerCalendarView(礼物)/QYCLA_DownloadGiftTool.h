
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_DownloadGiftTool : NSObject

singtonInterface

- (void)qyFunc_downloadGift;

- (void)qyFunc_downloadGiftWithGiftData:(void (^)(id responseObject))giftData;

- (void)qyFunc_downloadGiftWithGiftData:(void (^)(id _Nonnull))giftData qyParm_isRoom:(BOOL)qyParm_isRoom isMuicRoom:(BOOL)isMuicRoom;

- (void)qyFunc_downloadGiftWithGiftDataGetDraw:(void (^)(id responseObject))giftData;


+ (NSURL *)qyFunc_getGiftSVGADataWithGift_id:(NSString *)qyParm_gift_id  qyParm_gift_name:(NSString *)qyParm_gift_name gift_source:(NSString *)gift_source;

@end

NS_ASSUME_NONNULL_END
