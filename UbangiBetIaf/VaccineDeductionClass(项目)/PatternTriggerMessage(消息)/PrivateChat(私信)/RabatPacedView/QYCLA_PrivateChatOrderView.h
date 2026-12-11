
#import <UIKit/UIKit.h>
#import "QYCLA_HomePageBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PrivateChatOrderView : UIView

@property(nonatomic, strong) NSArray *qyParm_skillArr;

@property (nonatomic, copy) void (^clickBlock)(UIButton *);

@property (nonatomic, copy) void (^qyParm_detailClickBlock)(NSInteger row);

@end

NS_ASSUME_NONNULL_END
