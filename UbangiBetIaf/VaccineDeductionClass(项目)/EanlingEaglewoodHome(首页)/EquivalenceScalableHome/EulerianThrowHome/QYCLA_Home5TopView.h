
#import <UIKit/UIKit.h>
#import "WSkillHomeModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_Home5TopView : UIView

@property(nonatomic, weak) UILabel *topLab;
@property(nonatomic, weak) UIButton *rightBtn;

@property (nonatomic, strong) NSArray *qyParm_bannerArray;
@property(nonatomic, copy) void (^clickBanner)(NSInteger index);

@property(nonatomic, copy) void (^clickHead)(kHomeHeadClickType type);
@property(nonatomic, copy) void (^clickHead2)(kHomeHeadClickType type , NSString *target_id);


- (void)headSetArray1:(NSArray *)array;

- (void)headSetArray2:(NSArray *)array withType:(NSString *)type;


@end

NS_ASSUME_NONNULL_END
