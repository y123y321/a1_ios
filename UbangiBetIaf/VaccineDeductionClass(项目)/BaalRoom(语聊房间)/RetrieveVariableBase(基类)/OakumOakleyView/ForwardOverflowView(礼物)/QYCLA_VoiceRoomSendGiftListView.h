
#define LIST_VIEW_HEIGHT kScaleWidth(58)

typedef NS_ENUM(NSInteger, YZEVoiceRoomSendUserType) {
    
    YZEVoiceRoomSendUserAll,
    
    YZEVoiceRoomSendUserHost,
    
    YZEVoiceRoomSendUserNoraml
    
};

#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomBaseModel.h"
#import "YZEVoiceRoomSendGiftListModel.h"

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomSendGiftListView;
@protocol YZEVoiceRoomSendGiftListViewDelegate <NSObject>

- (void)qyFunc_listViewDidSelectOneUserWithUser_id:(NSString *)user_id allUser_id:(NSString *)allUser_id isAllBtnClick:(BOOL)isAll;

@end

@interface QYCLA_VoiceRoomSendGiftListView : UIView

@property (assign, nonatomic) NSString *qyParm_isMusicGame;
@property (nonatomic, weak) id<YZEVoiceRoomSendGiftListViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;

- (void)qyFunc_updateSelectUserID:(NSString *)user_id;

@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@end





NS_ASSUME_NONNULL_END


