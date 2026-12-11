
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef enum : NSUInteger {
    KGoldShowResultUpdSuc = 1,
    KGoldShowResultUpdFail,
    KGoldShowResultSyn,
} KGoldShowResultType;

@class WNewGameGiftModel;
@interface QYCLA_WQWGoldShowResultView : UIView

- (instancetype)initType:(KGoldShowResultType)type withModel:(WNewGameGiftModel *)model;

- (void)showAnimByCount:(NSArray<WNewGameGiftModel *>              *) alchemy_gift_setting_content;

@end

NS_ASSUME_NONNULL_END
