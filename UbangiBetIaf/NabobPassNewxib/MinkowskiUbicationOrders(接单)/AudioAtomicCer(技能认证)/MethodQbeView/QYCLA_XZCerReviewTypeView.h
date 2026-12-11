
#import <UIKit/UIKit.h>
@class XZSkillDetailModel;
@class QYCLA_GradientButton;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZCerReviewTypeView : UIView

lgf_XibViewForH;

@property(strong, nonatomic) XZSkillDetailModel *qyParm_skillModel;

@property (weak, nonatomic) IBOutlet QYCLA_GradientButton *qyParm_cilkSender;

@property (strong, nonatomic) void(^qyParm_callBack)(void);

@end

NS_ASSUME_NONNULL_END
