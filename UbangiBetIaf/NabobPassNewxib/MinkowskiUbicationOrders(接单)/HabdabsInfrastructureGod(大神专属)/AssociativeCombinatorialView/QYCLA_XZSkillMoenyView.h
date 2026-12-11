
#import <UIKit/UIKit.h>
#import "QYCLA_XZBasePanGestureView.h"
@class XZSkillMangerModel;


NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZSkillMoenyView : QYCLA_XZBasePanGestureView

@property (strong, nonatomic) XZSkillMangerModel *model;
@property (copy, nonatomic) void(^qyParm_seletedAction)(NSInteger index,NSString *qyParm_moeny);

@end

NS_ASSUME_NONNULL_END
