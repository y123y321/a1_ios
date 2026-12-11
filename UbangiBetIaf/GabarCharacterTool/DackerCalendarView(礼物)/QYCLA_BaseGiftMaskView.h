
#define NORMAL_GIFT_VIEW_HEIGHT  (kScaleWidth(345 + 25) + kSafeAreaBottomHeight)

#import <UIKit/UIKit.h>
#import "QYCLA_BaseGiftModel.h"
#import "QYCLA_BaseGiftRecieveUserView.h"
#import "QYCLA_BaseGiftFunctionView.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_BaseGiftMaskView : UIView

- (instancetype)initWithFrameInRoom:(CGRect)frame roomId:(NSString *)roomId;

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) QYCLA_BaseGiftRecieveUserView *qyParm_recieveUserView;
@property (nonatomic, copy) NSString *qyParm_posts_id;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *qyParm_public_chat_room_id;
@property (nonatomic, copy) void (^qyParm_sendGiftSuccessHandler)(QYCLA_BaseGiftDetailModel *qyParm_detailModel);
@property (nonatomic, copy) void (^qyParm_hideViewHandler)(void);
@property (nonatomic, assign) BOOL qyParm_onlyShowPack;

@property (nonatomic, copy) NSString *qyParm_select_gift_id;

@property (nonatomic, strong) QYCLA_BaseGiftDetailModel *qyParm_selectNormalDetailModel;

@property (nonatomic, weak) QYCLA_BaseGiftFunctionView *qyParm_functionView;
@property (nonatomic, copy) NSString *qyParm_select_gift_number;


@property (nonatomic, assign) BOOL showRedBagGift;
//拍拍房里面的是否是赠送的礼物弹框
@property (nonatomic, assign) BOOL is_help_flg;


@property (nonatomic, copy) NSString *qyParm_music_game_room_id;

- (void)qyFunc_setUpView;

- (void)qyFunc_showView;
- (void)qyFunc_hideView ;

- (void)qyFunc_sendGift;
- (void)qyFunc_sendGiftWithParameters:(NSMutableDictionary *)parameters;
- (void)qyFunc_recieveUserWithUser_avatar:(NSString *)user_avatar user_nickname:(NSString *)user_nickname;

- (void)qyFunc_showDarwView:(BOOL)show;

- (void)qyFunc_updateNeedPrice:(NSInteger)count;



- (void)clickBtw;
- (void)showBtw:(NSString *)user_id :(NSString *)user_avatar;

//委托代理
- (void)qyFunc_detailViewDidSelectItemAtIndexPath:(nonnull NSIndexPath *)indexPath;
@end

NS_ASSUME_NONNULL_END


