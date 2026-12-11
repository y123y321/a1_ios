
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_YZEKeyChain : NSObject

+ (void)qyParm_storeWithIdentifier:(NSString *)identifier data:(id)data;

+ (id)qyParm_loadWithIdentifier:(NSString *)identifier;

+ (void)qyParm_deleteKeyDataWithIdentifier:(NSString *)identifier;


@end

NS_ASSUME_NONNULL_END
