
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomBaseModel.h"
#import "QYCLA_SeatRippleView.h"
#import "WHC_AutoLayout.h"

#define AVATAR_WIDTH_HEIGHT kScaleWidth(51)
#define RIPPLE_WIDTH_HEIGHT kScaleWidth(80)
NS_ASSUME_NONNULL_BEGIN
@class QYCLA_SingleSeatBaseView;
@protocol YZESingleSeatBaseViewDelegate <NSObject>

- (void)qyFunc_didTouchSeatWithSingleSeatView:(QYCLA_SingleSeatBaseView *)singleSeatView;

@end

@class SVGAPlayer;
@interface QYCLA_SingleSeatBaseView : UIView
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_seatImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;
@property (nonatomic, weak) QYCLA_BUserBoxImageView *animatedImageView;
@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_magicImageView;
@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_decorationImageView;
@property(nonatomic, strong) SVGAPlayer *svgpaly;

@property (nonatomic, weak) UILabel *qyParm_countDownLabel;
@property (nonatomic, weak) UIImageView *qyParm_micClosedImageView;
@property (nonatomic, weak) QYCLA_SeatRippleView *qyParm_rippleView;
@property (nonatomic, strong) YZEVoiceRoomBaseRoomSeatModel *qyParm_seatModel;
@property (nonatomic, weak) id<YZESingleSeatBaseViewDelegate> delegate;


@property (nonatomic, weak) UILabel *qyParm_boosLabel;

- (void)qyFunc_setUpView;

- (void)qyFunc_showRipple;

- (void)qyFunc_showRippleWithEffUrl:(NSString *)url;

- (void)qyFunc_Hide;

- (void)qyFunc_setSeatViewDataWithModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel;

- (void)qyFunc_showEmoticonWithGifImage:(SDAnimatedImage *)gifImage :(NSString *)giftSource;

- (void)qyFunc_showMagiGiftWithGifSource:(NSString *)gifSource;

- (void)qyFunc_TeamGameShowRippleWithEffUrl:(NSString *)url;
@end

NS_ASSUME_NONNULL_END
