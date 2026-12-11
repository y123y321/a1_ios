
#import <UIKit/UIKit.h>
#import "QYCLA_DecorationBaseModel.h"
#import "QYCLA_GradientButton.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PreviewBaseView : UIView
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_operationButton;
@property (nonatomic, copy) void (^qyParm_oprationHandler)(void);
@property (nonatomic, copy) void (^qyParm_hideHandler)(void);

@property (nonatomic, copy) void (^qyParm_pushHandler)(void);

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *qyParm_previewLabel;
@property (nonatomic, strong) QYCLA_DecorationBaseModel *model;
@property (nonatomic, assign) BOOL qyParm_isIntegral;


- (void)qyFunc_previewWithModel:(QYCLA_DecorationBaseModel *)model;

- (void)qyFunc_setUpView;

- (void)qyFunc_hideView;

- (void)qyFunc_operation;

@end

NS_ASSUME_NONNULL_END
