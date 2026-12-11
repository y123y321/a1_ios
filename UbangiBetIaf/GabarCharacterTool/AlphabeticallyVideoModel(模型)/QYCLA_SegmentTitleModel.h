



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SegmentTitleModel : NSObject

@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *location;
@property (nonatomic, strong) NSString *className;


+ (instancetype)qyFunc_modelWithTitle:(NSString *)title className:(NSString *)className;

@end

NS_ASSUME_NONNULL_END
