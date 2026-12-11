
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class XZTechnicianUserLevelModel,QYCLA_LevelBaseModel;

@interface QYCLA_BaseGradeHeaderView : UIView

@property (strong, nonatomic) XZTechnicianUserLevelModel *model;

@property (strong, nonatomic) NSArray<XZTechnicianUserLevelModel *> *data;

- (void)qyFunc_setViewDataWithModel:(QYCLA_LevelBaseModel *)levelModel type:(XZGradeLevelType)type;

@property (copy, nonatomic) void(^cilkAction)();

@end

NS_ASSUME_NONNULL_END
