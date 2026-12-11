
#import <Foundation/Foundation.h>
#import <ShareSDKExtension/ShareSDK+Extension.h>
NS_ASSUME_NONNULL_BEGIN
@class QYCLA_ShareBaseModel;
@interface QYCLA_ShareManager : NSObject

+ (void)qyFunc_shareToThirdWithModel:(QYCLA_ShareBaseModel *)qyParm_baseModel qyParm_platform:(SSDKPlatformType)qyParm_platform;

+ (void)qyFunc_shareToThirdWithModel:(QYCLA_ShareBaseModel *)qyParm_baseModel qyParm_platform:(SSDKPlatformType)qyParm_platform qySucHandler:(void (^)(SSDKPlatformType qyParm_platform))qySucHandler;

+ (void)qyFunc_shareWeChatToThirdWithModel:(QYCLA_ShareBaseModel *)qyParm_baseModel;

@end

NS_ASSUME_NONNULL_END
