
#define qyParm_TOPIC_NAME  @"topic"
#define AVATAR_WIDTH_HEIGHT kScaleWidth(50)
#import <Foundation/Foundation.h>
#import "HNZoneModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNZoneLayout : NSObject

@property (nonatomic, assign, readonly) CGRect qyParm_containerViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_avatarImageViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_nicknameLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_contentLabelLayout;
@property (nonatomic, strong) YYTextLayout *qyParm_contentTextLayout;
@property (nonatomic, assign, readonly) CGRect showMoreLabelLayout;
@property (nonatomic, assign, readonly) CGRect imagesViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_videoViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_voiceViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_moreButtonLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_browseButtonLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_commentsButtonLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_giftButtonLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_likeButtonLayout;

@property (nonatomic, assign, readonly) CGRect bottomLayout;
@property (nonatomic, assign, readonly) CGFloat cellHeight;


@property (nonatomic, strong, readonly) NSURL *qyParm_avatarUrl;
@property (nonatomic, copy, readonly) NSString *qyParm_nicknameString;
@property (nonatomic, copy, readonly) NSString *qyParm_ageString;
@property (nonatomic, copy, readonly) NSString *qyParm_rich;
@property (nonatomic, copy, readonly) NSString *qyParm_charm;
@property (nonatomic, copy, readonly) NSString *qyParm_contentString;
@property (nonatomic, assign, readonly) NSUInteger maxNumberOfLines;
@property (nonatomic, strong) UIImage *qyParm_videoCoverImage;

@property (nonatomic, strong) HNZoneModel *qyParm_zoneModel;


- (void)qyFunc_layoutWithZoneModel:(HNZoneModel *)qyParm_zoneModel;


@end

NS_ASSUME_NONNULL_END
