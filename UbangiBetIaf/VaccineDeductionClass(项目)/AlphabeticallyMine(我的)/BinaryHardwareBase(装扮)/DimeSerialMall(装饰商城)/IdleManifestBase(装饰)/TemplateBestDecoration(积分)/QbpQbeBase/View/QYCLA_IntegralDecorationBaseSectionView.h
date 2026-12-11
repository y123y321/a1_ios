
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_IntegralDecorationSectionModel;
@interface QYCLA_IntegralDecorationBaseSectionView : UICollectionReusableView

@property (nonatomic, copy) void (^qyParm_moreHandler)(QYCLA_IntegralDecorationSectionModel *model);

- (void)qyFunc_setTitleWithModel:(QYCLA_IntegralDecorationSectionModel *)model;

- (void)qyFunc_setTitle:(NSString *)title :(NSString*)qyParm_subTitle :(BOOL)hideMore;

@end

NS_ASSUME_NONNULL_END
