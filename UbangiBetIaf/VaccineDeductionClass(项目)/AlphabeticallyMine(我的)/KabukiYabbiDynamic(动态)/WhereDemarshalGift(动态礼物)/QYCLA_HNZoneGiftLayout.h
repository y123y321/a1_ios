#define COMMENT_AVATAR_WIDTH_HEIGHT kScaleWidth(40)
#import <Foundation/Foundation.h>
#import "HNZoneGiftModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNZoneGiftLayout : NSObject

@property (nonatomic, assign, readonly) CGRect qyParm_userLevelViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_avatarImageViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_nicknameLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_sexImageViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_richLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_charmLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_contentLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_giftImageViewLayout;

@property (nonatomic, strong, readonly) NSURL *qyParm_avatarUrl;
@property (nonatomic, copy, readonly) NSString *qyParm_nicknameString;
@property (nonatomic, copy, readonly) NSString *qyParm_ageString;
@property (nonatomic, copy, readonly) NSString *qyParm_rich;
@property (nonatomic, copy, readonly) NSString *qyParm_charm;
@property (nonatomic, copy, readonly) NSString *qyParm_contentString;
@property (nonatomic, strong, readonly) NSURL *qyParm_giftUrl;

@property (nonatomic, strong) HNZoneGiftModel *qyParm_giftModel;

- (void)qyFunc_layoutWithGiftModel:(HNZoneGiftModel *)qyParm_giftModel;

@end

NS_ASSUME_NONNULL_END

 








