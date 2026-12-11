
#import "QYCLA_PrivateChatDetailBubbleLayout.h"

NS_ASSUME_NONNULL_BEGIN


@interface QYCLA_PrivateChatDetailVoiceLayout : QYCLA_PrivateChatDetailBubbleLayout

@property (nonatomic, assign, readonly) CGRect qyParm_audioLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_audioImageViewLayout;


@property (nonatomic, strong, readonly) UIImage *qyParm_audioImage;
@property (nonatomic, strong, readonly) NSArray *qyParm_audioImagesArray;
@property (nonatomic, copy, readonly) NSString *qyParm_audioDuration;



@end

NS_ASSUME_NONNULL_END
