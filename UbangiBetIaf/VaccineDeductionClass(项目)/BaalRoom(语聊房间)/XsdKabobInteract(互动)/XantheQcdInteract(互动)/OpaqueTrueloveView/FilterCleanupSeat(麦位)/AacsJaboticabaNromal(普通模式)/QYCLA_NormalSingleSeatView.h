
#import "QYCLA_SingleSeatBaseView.h"
#import "QYCLA_SeatBaseHoneyView.h"

NS_ASSUME_NONNULL_BEGIN



@interface QYCLA_NormalSingleSeatView : QYCLA_SingleSeatBaseView

@property (nonatomic, weak) UILabel *qyParm_seatNumberLabel;
@property (nonatomic, weak) QYCLA_SeatBaseHoneyView *qyParm_honeyView;
@property (nonatomic, assign) NSString *qyParm_room_heart_stat_open_flg;

@end

NS_ASSUME_NONNULL_END
