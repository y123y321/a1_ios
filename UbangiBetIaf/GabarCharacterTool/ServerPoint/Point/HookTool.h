
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface HookTool : NSObject
+(void)swizzingForClass:(Class)cls originalSel:(SEL)originalSelector swizzingSel:(SEL)swizzingSelector;
@end

NS_ASSUME_NONNULL_END
