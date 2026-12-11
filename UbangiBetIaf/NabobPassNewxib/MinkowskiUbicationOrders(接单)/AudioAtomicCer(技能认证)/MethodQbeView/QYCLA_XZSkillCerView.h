
#import <UIKit/UIKit.h>
#import "QYCLA_YZESkillSharingVoiceView.h"

@class XZSkillDetailModel;
@class QYCLA_XZCerVoiceView;

NS_ASSUME_NONNULL_BEGIN

@protocol XZSkillCerViewDelegate;

@interface QYCLA_XZSkillCerView : UIView

lgf_XibViewForH;

@property (weak, nonatomic) IBOutlet UIView *skillView;

@property (nonatomic, assign) id<XZSkillCerViewDelegate> delegate;

@property (weak, nonatomic) IBOutlet UITextView *textView;

@property(strong, nonatomic) XZSkillDetailModel *qyParm_skillModel;

@property (weak, nonatomic) IBOutlet UIView *qyParm_vicoeView;

@property (weak, nonatomic) IBOutlet UILabel *qyParm_vicoeLabel;

@property (strong, nonatomic) QYCLA_XZCerVoiceView *qyParm_voicePlayView;

@property (weak, nonatomic) IBOutlet UILabel *qyParm_voiceTipLabel;

@property (weak, nonatomic) IBOutlet UILabel *qyParm_dwDesLabel;
@property (weak, nonatomic) IBOutlet UILabel *qyParm_fixLabel;

@property (copy, nonatomic) void(^qyParm_endRecording)(int duration,NSString *voicePath);

@end

@protocol XZSkillCerViewDelegate <NSObject>

@optional

- (void)qyFunc_didClickActionType:(NSInteger)type imgBtn:(UIButton *)imgBtn;


@end

NS_ASSUME_NONNULL_END
