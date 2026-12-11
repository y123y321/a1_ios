

#define OTHER_HEIGHT kScaleWidth(70)

#import <UIKit/UIKit.h>
NS_ASSUME_NONNULL_BEGIN
@class QYCLA_MyShareModel, YZEMyShareRuleModel;
@interface YZEMyShareJoinLayout :NSObject

@property (nonatomic, assign, readonly) CGRect qyParm_indexLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_detailLayout;

@property (nonatomic, assign, readonly) CGFloat cellHeight;

@property (nonatomic, strong) YZEMyShareRuleModel *qyParm_ruleModel;

- (void)qyFunc_layoutWithModel:(YZEMyShareRuleModel *)model;

@end


@interface QYCLA_MyShareJoinController : UIView

- (void)qyFunc_updateViewWithArray:(NSArray <YZEMyShareJoinLayout *>*)array;
@end

NS_ASSUME_NONNULL_END
