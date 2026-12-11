
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_UserCertificationController, QYCLA_UserCertificationModel, QYCLA_FillInCertificationInfoView;


@protocol YZEFillInCertificationInfoViewDelegate <NSObject>

- (void)qyParm_fillInfoView:(QYCLA_FillInCertificationInfoView *)qyParm_fillInfoView didSubmitSuccessWithModel:(QYCLA_UserCertificationModel *)qyParm_certificationModel;

@end

@interface QYCLA_FillInCertificationInfoView : UIView

@property (nonatomic, assign) BOOL qyParm_isPlay;

@property (nonatomic, strong) QYCLA_UserCertificationController *qyParm_parentVc;
@property (nonatomic, copy) void (^qyParm_submitSuccessHandler)(void);
@property (nonatomic, weak) id<YZEFillInCertificationInfoViewDelegate> delegate;
@end

NS_ASSUME_NONNULL_END
