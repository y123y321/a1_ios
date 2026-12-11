
#import <UIKit/UIKit.h>
#import "QYCLA_PlaceholderTextView.h"
#import "QYCLA_GradientButton.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_BaseSheetTextView : UIView

@property (nonatomic, weak) QYCLA_PlaceholderTextView *qyParm_signatureTV;
@property (nonatomic, weak) UILabel *qyParm_titleLab;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_saveBtn;

@property(nonatomic, copy) void (^qyParm_clickSure)(NSString *qyParm_str);

@end

NS_ASSUME_NONNULL_END
