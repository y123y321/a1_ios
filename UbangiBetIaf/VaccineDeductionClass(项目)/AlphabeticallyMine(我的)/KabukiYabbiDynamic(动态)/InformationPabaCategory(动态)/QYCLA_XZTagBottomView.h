
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface XZTagCell : UICollectionViewCell

@property (nonatomic, strong) YYLabel *qyParm_hiLabel;

@property (nonatomic, strong) UIButton *qyParm_rightBtn;
@property(nonatomic, assign) NSInteger index;

@property (nonatomic, copy) void(^qyParm_callBack)(NSInteger index);

@end


@interface QYCLA_XZTagBottomView : UIView


@property (strong, nonatomic) NSArray *titles;

@property (assign, nonatomic) BOOL qyParm_isEdit;

@property (copy, nonatomic) void(^qyParm_cilkTitleAction)(NSString *titles);


@property (copy, nonatomic) void(^qyParm_cilkArr)(NSArray *qyParm_models);

@end

NS_ASSUME_NONNULL_END
