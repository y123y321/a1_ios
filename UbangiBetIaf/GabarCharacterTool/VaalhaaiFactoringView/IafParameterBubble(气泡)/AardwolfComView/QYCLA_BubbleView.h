
#import <UIKit/UIKit.h>
#import "QYCLA_BubbleGifModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_BubbleView : UIView

@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_bubbleImageView;

@property (nonatomic, assign) BOOL isRoom;

@property (nonatomic, assign) BOOL qyParm_isSelf;
@property (nonatomic, strong) QYCLA_BubbleGifModel *qyParm_gifModel;

- (void)qyFunc_setViewDataWithBubbleId:(NSString *)bubbleId bubbleUrl:(NSString *)bubbleUrl qyParm_gifModel:(QYCLA_BubbleGifModel *)qyParm_gifModel;

- (void)qyFunc_setViewDataWithBubbleId:(NSString *)bubbleId bubbleLocalImage:(NSString *)bubbleLocalImage bubbleUrl:(NSString *)bubbleUrl qyParm_gifModel:(QYCLA_BubbleGifModel *)qyParm_gifModel;


- (void)qyFunc_setViewDataWithImage:(UIImage *)image;

@end

NS_ASSUME_NONNULL_END
