
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_RadioChooseGuardTypeView;
@protocol YZERadioChooseGuardTypeViewDelegate <NSObject>

- (void)qyFunc_guardViewDidSelectSeatWithSeat_number:(NSString *)seat_number;

- (void)qyFunc_guardViewDidBuyGuardWithGuardType:(YZEGuardType)qyParm_guardType;

@end

@interface QYCLA_RadioChooseGuardTypeView : UIView
@property (nonatomic, weak) id<YZERadioChooseGuardTypeViewDelegate> delegate;
@property (nonatomic, copy) NSString *room_id;
@property (nonatomic, copy) NSString *user_id;

- (instancetype)initWithFrame:(CGRect)frame data:(NSDictionary *)data;

@end

NS_ASSUME_NONNULL_END
