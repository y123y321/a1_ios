
#import <UIKit/UIKit.h>
#import "TTTagView.h"

@class XZSkillMangerModel;
@class QYCLA_YZESkillSharingVoiceView;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZCerVoiceView : UIView

lgf_XibViewForH;
@property (weak, nonatomic) IBOutlet UILabel *voiceDetailLab;

@property (weak, nonatomic) IBOutlet NSLayoutConstraint *topMargin;

@property (weak, nonatomic) IBOutlet UITextView *textView;

@property (weak, nonatomic) IBOutlet UITextView *nSkill_textView;
@property (weak, nonatomic) IBOutlet UILabel *nSkill_placeLab;

@property(strong, nonatomic) XZSkillMangerModel *qyParm_skillModel;

@property(copy, nonatomic) NSString *tags;
@property (nonatomic, strong) TTTagView *tag1View;

@property (weak, nonatomic) IBOutlet UIView *qyParm_vicoeView;

@property (weak, nonatomic) IBOutlet UILabel *qyParm_vicoeLabel;

@property (strong, nonatomic) QYCLA_YZESkillSharingVoiceView *qyParm_voicePlayView;

@property (weak, nonatomic) IBOutlet UILabel *qyParm_voiceTipLabel;

@property (weak, nonatomic) IBOutlet UIView *topView;
@property (weak, nonatomic) IBOutlet UIView *top2View;

@property (copy, nonatomic) void(^qyParm_endRecording)(int duration,NSString *voicePath);
@end

NS_ASSUME_NONNULL_END
