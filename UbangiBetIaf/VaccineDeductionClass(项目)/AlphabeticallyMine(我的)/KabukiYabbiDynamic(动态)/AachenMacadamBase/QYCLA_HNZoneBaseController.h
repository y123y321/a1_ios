
#import "QYCLA_DefaultPageController.h"

NS_ASSUME_NONNULL_BEGIN

@interface HNZoneBaseModel : NSObject
@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *position;

+ (instancetype)qyFunc_modelWithName:(NSString *)name position:(NSString *)position ;
@end


@interface QYCLA_HNZoneBaseController : QYCLA_DefaultPageController

- (void)qyFunc_publishSuccess;

@end

NS_ASSUME_NONNULL_END
