
#define CHAT_AVATAR_WIDTH_HEIGHT  kScaleWidth(46)

#define AVATAR_TO_BORDER_WIDTH  kScaleWidth(16)
#define AVATAR_TO_BORDER_HEIGHT  kScaleWidth(20)
#define AVATAR_TO_CONTENT_WIDTH  kScaleWidth(10)
#define CONTENT_MAX_WIDTH  kScaleWidth(212)
#define NICKNAME_TO_CONTENT_HEIGHT  kScaleWidth(10)
#define CONTENT_PADDING  kScaleWidth(12)


#import <Foundation/Foundation.h>
#import "QYCLA_PublicHotChatModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PublicHotChatBaseLayout : NSObject

@property (nonatomic, assign, readonly) CGRect qyParm_avatarLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_nicknameLayout;
@property (nonatomic, strong) YYTextLayout *qyParm_nicknameTextLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_bubbleLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_contentLayout;

@property (nonatomic, assign, readonly) CGRect qyParm_liangLayout;

@property (nonatomic, assign) NSTextAlignment alignment;

@property (nonatomic, strong) YYTextLayout *qyParm_contentTextLayout;
@property (nonatomic, assign, readonly) CGFloat cellHeight;
@property (nonatomic, strong) QYCLA_PublicHotChatModel *qyParm_chatModel;

@property (nonatomic, copy) void(^qyParm_refeshAction)();

@end

NS_ASSUME_NONNULL_END
