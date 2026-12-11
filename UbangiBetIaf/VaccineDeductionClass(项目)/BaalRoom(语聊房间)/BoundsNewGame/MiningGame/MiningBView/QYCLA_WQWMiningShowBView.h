
#import <UIKit/UIKit.h>
#import "QYCLA_WQWNewGameModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWMiningShowBView : UIView
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIImageView *containerTopImg;
@property(nonatomic, assign) BOOL isDream;

@property(nonatomic, strong) WMiningInfoModel *infoModel;
@property(nonatomic, copy) NSString *room_id;

- (instancetype)initWithDream:(BOOL)isDream;

- (void)qyFunc_hideView ;
@end

NS_ASSUME_NONNULL_END
