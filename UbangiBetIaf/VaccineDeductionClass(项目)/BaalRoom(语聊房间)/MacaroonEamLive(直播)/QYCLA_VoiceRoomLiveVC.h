
#import <UIKit/UIKit.h>

#import "QYCLA_VoiceRoomBaseModel.h"
#import "QYCLA_AnimatedGiftView.h"
#import "QYCLA_VoiceRoomGiftSpreadView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_VoiceRoomLiveVC : UIViewController
@property (nonatomic, strong) QYCLA_VoiceRoomGiftSpreadView *qyParm_giftSpreadView;

@property (nonatomic, strong) QYCLA_AnimatedGiftView *animatedView;

@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;

- (void)qyFunc_viewWillAppear;

- (void)qyFunc_viewWillDisappear;


- (void)qyFunc_setInteractControllerDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;


- (void)qyFunc_changeGameDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;

    
- (void)qyFunc_deallocOpration;

- (void)qyFunc_closeOrOpenRemoteVoice;


- (void)qyFunc_refreshSeatContainerView:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;

- (void)qyFunc_refreshRank:(NSString *)qyParm_rank;


@end

NS_ASSUME_NONNULL_END
