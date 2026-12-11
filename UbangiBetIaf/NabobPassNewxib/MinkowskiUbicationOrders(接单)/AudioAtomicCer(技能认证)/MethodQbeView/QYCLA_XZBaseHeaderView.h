
#import <UIKit/UIKit.h>

typedef enum : NSUInteger {
    XZBaseHeaderViewTypeSkill,
    XZBaseHeaderViewTypeOrder,
    XZBaseHeaderViewTypeNewSkill,
} XZBaseHeaderViewType;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZBaseHeaderView : UIView

- (instancetype)initWithTitleArr:(NSArray *)qyParm_titleArr;

- (instancetype)initWithTitleArr:(NSArray *)qyParm_titleArr withType:(XZBaseHeaderViewType )type;


- (void)setIndex:(NSInteger)index;

@property (strong, nonatomic) NSString *qyParm_order_count_down_duration;

@property (strong, nonatomic) NSString *qyParm_order_count_down;

@end

NS_ASSUME_NONNULL_END
