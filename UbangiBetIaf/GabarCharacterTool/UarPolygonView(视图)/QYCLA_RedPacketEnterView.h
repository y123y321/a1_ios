
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_RedPacketModel;
@interface QYCLA_RedPacketEnterView : UIView

@property (nonatomic, strong) QYCLA_RedPacketModel *model;

- (void)qyFunc_setViewDataWithModel:(QYCLA_RedPacketModel *)model;

- (void)qyFunc_hideView;

@end

NS_ASSUME_NONNULL_END
