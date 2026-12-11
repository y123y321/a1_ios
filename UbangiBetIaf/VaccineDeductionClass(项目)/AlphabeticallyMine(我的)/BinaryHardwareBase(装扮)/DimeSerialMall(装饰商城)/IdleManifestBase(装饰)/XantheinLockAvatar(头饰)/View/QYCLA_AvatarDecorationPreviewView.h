
#import "QYCLA_AvatarPreviewBaseView.h"
#import "QYCLA_NobilityAvatarDecorationController.h"

NS_ASSUME_NONNULL_BEGIN
@interface QYCLA_AvatarDecorationPreviewView : QYCLA_AvatarPreviewBaseView

- (void)qyFunc_previewWithModel:(QYCLA_DecorationBaseModel *)model :(NSString *)category;
- (void)qyFunc_previewWithModel:(QYCLA_DecorationBaseModel *)model;
- (void)qyFunc_qpPreviewWithModel:(QYCLA_DecorationBaseModel *)model;
- (void)qyFunc_previewWithModel:(QYCLA_DecorationBaseModel *)model;

@property (nonatomic, assign) YZENobilityCategory category;
@end

NS_ASSUME_NONNULL_END
