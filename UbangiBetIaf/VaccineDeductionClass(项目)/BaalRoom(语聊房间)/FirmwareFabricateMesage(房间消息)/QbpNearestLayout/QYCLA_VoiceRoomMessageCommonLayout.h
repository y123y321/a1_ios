
#define MORE_HEIGHT kScaleWidth(10)
#define PADDING_WIDTH   kScaleWidth(10)
#define PADDING_HEIGHT  kScaleWidth(7)
#import <Foundation/Foundation.h>
#import "QYCLA_VoiceRoomMessageCommonModel.h"
#import "QYCLA_JPSuspensionEntrance.h"
NS_ASSUME_NONNULL_BEGIN

@class QYCLA_VoiceRoomMessageCommonLayout;
@protocol QYCLA_VoiceRoomMessageCommonLayoutDelegate <NSObject>

- (void)qyFunc_voiceRoomMessageCommonRefreshCell:(QYCLA_VoiceRoomMessageCommonLayout *)layout;

@end


@interface QYCLA_VoiceRoomMessageCommonLayout : NSObject

@property (nonatomic, weak) id<QYCLA_VoiceRoomMessageCommonLayoutDelegate> delegate;

@property (nonatomic, copy) NSString *content;
@property (nonatomic, assign) CGFloat cellHeight;

@property (nonatomic, assign) BOOL qyParm_isGame;

@property (nonatomic, strong) QYCLA_VoiceRoomMessageCommonModel *model;

- (void)qyFunc_layoutWithModel:(QYCLA_VoiceRoomMessageCommonModel *)model;

- (void)qyFunc_showCardUser_id:(NSString *)user_id string:(NSMutableAttributedString *)string;

- (void)qyFunc_enterRoomWithRoom_id:(NSString *)room_id string:(NSMutableAttributedString *)string;

- (void)qyFunc_jumpToHomePageWithUser_id:(NSString *)user_id string:(NSMutableAttributedString *)string;

@end

NS_ASSUME_NONNULL_END
