
#import <UIKit/UIKit.h>

#define XZSayHiView_Height (0)

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZSayHiView : UIView

@property (strong, nonatomic) NSArray *titles;

@property (copy, nonatomic) void(^qyParm_cilkTitleAction)(NSString *titles);

@end


@interface XZSayCell : UICollectionViewCell

@property (nonatomic, strong) UILabel *qyParm_hiLabel;

@property (nonatomic, strong) UIImageView *qyParm_imgView;

@end

NS_ASSUME_NONNULL_END
