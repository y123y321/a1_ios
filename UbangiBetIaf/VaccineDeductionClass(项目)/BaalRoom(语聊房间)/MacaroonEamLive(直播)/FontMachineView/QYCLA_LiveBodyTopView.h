
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomBaseModel;
@interface QYCLA_LiveBodyTopView : UIView


@property (nonatomic, weak) UIButton *qyParm_noticeBtn;
@property (nonatomic, weak) UIButton *qyParm_musicBtn;
@property (nonatomic, weak) UIButton *qyParm_guardBtn;
@property (nonatomic, strong) UIButton *qyParm_hotBtn;

@property (nonatomic, weak) UIButton *qyParm_fansBtn;
@property (nonatomic, weak) UIButton *rankButton;
//@property (nonatomic, weak) UILabel *qyParm_rankLab;
//@property (nonatomic, weak) UIView *qyParm_rankView;


- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;
- (void)setRankText:(NSString *)text;

@end

NS_ASSUME_NONNULL_END

