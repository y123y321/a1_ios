
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_SayHiModel;
@interface QYCLA_EditSayHiCell : UITableViewCell

- (void)fnsetdataModel:(QYCLA_SayHiModel *)model;

@property(nonatomic, copy) void (^leftBlock)(void);
@property(nonatomic, copy) void (^centerBlock)(void);
@property(nonatomic, strong) YYAnimatedImageView *voiceImg;

@property(nonatomic, assign) BOOL isLast;
@end

NS_ASSUME_NONNULL_END
