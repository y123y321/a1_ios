
#import "QYCLA_XZCerVoiceView.h"
#import "QYCLA_PublicLabel.h"
#import "QYCLA_YZESkillSharingVoiceView.h"
#import "UITextView+XZTextView.h"

#import "QYCLA_CZHFileManager.h"
#import "QYCLA_CZHRecordTool.h"
#import "QYCLA_CZHAvRelationTool.h"
#import <AudioToolbox/AudioToolbox.h>
#import "QYCLA_SkillModel.h"
#import "QYCLA_YZESkillSharingVoiceView.h"



#define RECORD_MIN_TIME  6
#define RECORD_MAX_TIME  30

@interface QYCLA_XZCerVoiceView ()



@property (weak, nonatomic) IBOutlet UILabel *qyParm_plareOldText;

@property (weak, nonatomic) IBOutlet UIButton *qyParm_voiceBtn;

@property (nonatomic, strong) CAReplicatorLayer *qyParm_replicatorLayer;
@property (nonatomic, strong) NSMutableArray *qyParm_layerArray;

@property (nonatomic, assign) float qyParm_timeNum;

@property (nonatomic, assign) BOOL qyParm_isClick;

@property (nonatomic, strong) YYTimer *yy_timer;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_timeLabel;
@property (nonatomic, copy) NSString *qyParm_localPath;
@property (weak, nonatomic) IBOutlet UIView *tagsView;

@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *lab1;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *lab2;

@end

@implementation QYCLA_XZCerVoiceView

lgf_XibViewForM(QYCLA_XZCerVoiceView, kHMD("NewTT_XZCerVoiceView"));


-(void)awakeFromNib {
    [super awakeFromNib];
    
    self.backgroundColor = kLineColor;
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(didChange:) name:UITextViewTextDidChangeNotification object:self.textView];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(didChange:) name:UITextViewTextDidChangeNotification object:self.nSkill_textView];
    
    
    [_qyParm_voiceBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("skill_cer_vioce")] forState:(UIControlStateNormal)];

    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyParm_tapAction:)];
    [_qyParm_voiceBtn addGestureRecognizer:tap];
    
    _qyParm_voicePlayView = [[QYCLA_YZESkillSharingVoiceView alloc] initWithFrame:_qyParm_vicoeView.bounds];
    [_qyParm_vicoeView addSubview:_qyParm_voicePlayView];
    
    self.qyParm_vicoeLabel.userInteractionEnabled = YES;
    
    [self.qyParm_vicoeLabel addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(czAction)]];
    
    _textView.font = kGlobelRegularFont(14);
    _textView.placeholder = @"  ";



    
    _textView.qyParm_limitLength = @40;
    
    self.nSkill_textView.placeholder = @"  ";



    
    _qyParm_timeLabel.textColor = kThemeColor;
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [_topView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
        [_top2View qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
    });
    
    kCornerViewBorderRadius(self.tagsView, kScaleWidth(12), 0, [UIColor clearColor]);
    
    
    UILabel *tip1lab = [[UILabel alloc] init];
    tip1lab.text = @"陪伴标签";
    tip1lab.textColor = kTitleColor222;
    tip1lab.font = kGlobelRegularFont(14);
    [self.tagsView addSubview:tip1lab];

    [tip1lab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.offset(kMargin16);
    }];
    
    _qyParm_plareOldText.textColor = kTitleColor999;
    _qyParm_plareOldText.font = kGlobelRegularFont(14);
    _lab1.textColor = kTitleColor222;
    _lab1.font = kGlobelRegularFont(14);
    _lab2.textColor = kTitleColor222;
    _lab2.font = kGlobelRegularFont(14);
    _qyParm_vicoeLabel.font = kGlobelRegularFont(12);
    _qyParm_vicoeLabel.textColor = kThemeColor;
    
    
    UILabel *tip2lab = [[UILabel alloc] init];
    tip2lab.text = @"（至少选择三个）";
    tip2lab.textColor = kTitleColor999;
    tip2lab.font = kGlobelRegularFont(12);
    [self.tagsView addSubview:tip2lab];
    tip2lab.tag = 46350;
    
    [tip2lab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(tip1lab);
        make.left.equalTo(tip1lab.mas_right);
    }];
    
    self.tag1View = [[TTTagView alloc] init];
    self.tag1View.ffPF_isCilk = true;
    self.tag1View.allowsSelection = true;
    self.tag1View.allowsMultipleSelection = true;
    self.tag1View.cornerRadius = kScaleWidth(14);
    self.tag1View.ffPF_tagTextColor = kColor(0xCCCBD0);
    self.tag1View.ffPF_tagSelectedTextColor = kWhiteColor;
    self.tag1View.ffPF_tagFont = kGlobelRegularFont(11);
    self.tag1View.ffPF_tagSelectedFont = kGlobelRegularFont(11);
    self.tag1View.ffPF_tagsArray = @[];
    self.tag1View.lineSpacing = kScaleWidth(12);
    self.tag1View.ffPF_itemSpacing = kScaleWidth(12);
    self.tag1View.ffPF_tagBorderColor = kColor(0xCCCBD0);
    self.tag1View.ffPF_tagSelectedBorderColor = [UIColor clearColor];
    self.tag1View.ffPF_tagBackgroundColor = kWhiteColor;
    self.tag1View.ffPF_tagSelectedBackgroundColor = kThemeColor;
    [self.tagsView addSubview:self.tag1View];
    
    [self.tag1View mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(tip1lab.mas_bottom);
        make.left.offset(kScaleWidth(6));
        make.right.offset(-kScaleWidth(6));
        make.bottom.offset(-kMargin16);
    }];
    
}

- (void)setTags:(NSString *)tags {
    _tags = tags;
    
    NSArray *tag = [tags componentsSeparatedByString:@","];



    [tag enumerateObjectsUsingBlock:^(NSString *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [self.tag1View FFPf_addTag:obj];
    }];
    
    
    
    
}

- (void)setQyParm_skillModel:(XZSkillMangerModel *)qyParm_skillModel {
    _qyParm_skillModel = qyParm_skillModel;
    if ([qyParm_skillModel.is_heartbeat_skill isEqualToString:@"Y"]) {
        [self.tagsView viewWithTag:46350].hidden = true;
    }
    
    if (qyParm_skillModel.technician_voice_intro.isNotBlank) {
        self.qyParm_vicoeView.hidden = NO;
        self.qyParm_voiceBtn.hidden = YES;
        self.qyParm_vicoeLabel.text = @"点击可重新录制";
        [self.qyParm_voicePlayView qyFunc_setViewDataWithVoiceUrl:qyParm_skillModel.technician_voice_intro voiceDuration:qyParm_skillModel.technician_voice_duration isPlaying:NO];
    }
    
    if (qyParm_skillModel.technician_intro.isNotBlank) {
        self.textView.text = qyParm_skillModel.technician_intro;
        NSNotification *fication = [[NSNotification alloc] initWithName:UITextViewTextDidChangeNotification object:self.textView userInfo:nil];
        [self didChange:fication];
    }
    
    if (qyParm_skillModel.technician_service_info.isNotBlank) {
        self.nSkill_textView.text = qyParm_skillModel.technician_service_info;
        NSNotification *fication = [[NSNotification alloc] initWithName:UITextViewTextDidChangeNotification object:self.nSkill_textView userInfo:nil];
        [self didChange:fication];
    }
    
    if (qyParm_skillModel.skill_tags.count > 0) {
        [qyParm_skillModel.skill_tags enumerateObjectsUsingBlock:^(NSDictionary *obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if ([obj[kHMD("select")] isEqualToString:@"Y"]) {



                [self.tag1View setFfPF_defaultSelectTags:@[obj[@"text"]]];

            }
            [self.tag1View FFPf_addTag:obj[@"text"]];

        }];
    }
}

-(void)didChange:(NSNotification *)notification
{
    
    UITextView *fixView = (UITextView *)notification.object;
    
    NSInteger maxLength = fixView == self.textView ? 40 : 200;
    
    NSString  * nsTextContent = fixView.text;
    
    if (fixView == self.textView) {
        self.qyParm_plareOldText.hidden = nsTextContent.length != 0 ? YES : NO;
    } else {
        self.nSkill_placeLab.hidden = nsTextContent.length != 0 ? YES : NO;
    }
    
    
    if (nsTextContent.length > maxLength) {
        fixView.text = [nsTextContent substringWithRange:NSMakeRange(0, maxLength)];
    }
}

- (void)longPress:(UILongPressGestureRecognizer *)longPress
{
    
    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
        return;
    }
    
    if (!self.yy_timer) {
        AudioServicesPlaySystemSound(kSystemSoundID_Vibrate);
        
        self.yy_timer = [YYTimer timerWithTimeInterval:0.4 target:self selector:@selector(lyAction) repeats:YES];
        
        [QYCLA_CZHFileManager czh_removeFile:self.qyParm_localPath];
        
        NSString *qyParm_localPath = [QYCLA_CZHFileManager czh_filePath];
        
        self.qyParm_localPath = qyParm_localPath;
        
        kLog(@"开始录音---%@---", self.qyParm_localPath);
        [[QYCLA_CZHRecordTool shareInstance] czh_beginRecordWithRecordPath:qyParm_localPath];
        
        self.qyParm_vicoeLabel.text = @"松开取消录制";
    }
    
    if (longPress.state == UIGestureRecognizerStateEnded) {
        [self endRecode];
    }
}

- (void)qyParm_tapAction:(UITapGestureRecognizer *)tap {
    self.qyParm_isClick = !self.qyParm_isClick;
    if (self.qyParm_isClick) {
        if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
            return;
        }
        
        if (!self.yy_timer) {
            
            AudioServicesPlaySystemSound(kSystemSoundID_Vibrate);
            
            self.yy_timer = [YYTimer timerWithTimeInterval:0.4 target:self selector:@selector(lyAction) repeats:YES];
            
            [QYCLA_CZHFileManager czh_removeFile:self.qyParm_localPath];
            
            NSString *qyParm_localPath = [QYCLA_CZHFileManager czh_filePath];
            
            self.qyParm_localPath = qyParm_localPath;
            
            kLog(@"开始录音---%@---", self.qyParm_localPath);
            [[QYCLA_CZHRecordTool shareInstance] czh_beginRecordWithRecordPath:qyParm_localPath];
            
            self.qyParm_vicoeLabel.text = @"点击取消录制";
        }
    } else {
        
        [self endRecode];
       
    }
    
}

- (void)sucess {
    double duration = [QYCLA_CZHAvRelationTool czh_getLocalAvTimeWithLocalPath:self.qyParm_localPath];
    if (_qyParm_endRecording) {
        _qyParm_endRecording(duration,self.qyParm_localPath);
    }
    self.qyParm_voiceBtn.hidden = YES;
    self.qyParm_vicoeLabel.text = @"点击可重新录制";
}

- (void)czAction {
    if ([self.qyParm_vicoeLabel.text isEqualToString:@"点击可重新录制"]) {
        [QYCLA_CZHFileManager czh_removeFile:self.qyParm_localPath];
        self.qyParm_vicoeLabel.text = @"点击录制6-30s";
        self.qyParm_vicoeView.hidden = YES;
        self.qyParm_voiceBtn.hidden = NO;
    }
}

- (void)lyAction {
    self.qyParm_timeNum += 0.4;
    int time = (int)self.qyParm_timeNum;
    self.qyParm_timeLabel.text = [NSString stringWithFormat:
                                  @"%d″",time];
    
    CAShapeLayer *qyParm_shapeLayer = [CAShapeLayer layer];
    qyParm_shapeLayer.frame = CGRectMake(0, 0, _qyParm_voiceBtn.width, _qyParm_voiceBtn.height);
    qyParm_shapeLayer.path = [UIBezierPath bezierPathWithOvalInRect:CGRectMake(0, 0, _qyParm_voiceBtn.width, _qyParm_voiceBtn.width)].CGPath;
    qyParm_shapeLayer.fillColor = kThemeColor.CGColor;
    qyParm_shapeLayer.opacity = 0.0;
    CAAnimationGroup *animationGroup = [CAAnimationGroup animation];
    animationGroup.animations = @[[self alphaAnimation],[self scaleAnimation]];
    animationGroup.duration = 1;
    animationGroup.autoreverses = NO;
    animationGroup.repeatCount = 1;
    animationGroup.removedOnCompletion = NO;
    
    [qyParm_shapeLayer addAnimation:animationGroup forKey:kHMD("animationGroup")];
    
    
    CAReplicatorLayer *qyParm_replicatorLayer = [CAReplicatorLayer layer];
    qyParm_replicatorLayer.frame = CGRectMake(0, 0, _qyParm_voiceBtn.width, _qyParm_voiceBtn.height);
    qyParm_replicatorLayer.instanceDelay = 0.5;
    qyParm_replicatorLayer.instanceCount = 3;
    [qyParm_replicatorLayer addSublayer:qyParm_shapeLayer];
    [self.qyParm_layerArray addObject:qyParm_replicatorLayer];
    
    [self.qyParm_voiceBtn.layer insertSublayer:qyParm_replicatorLayer atIndex:0];
    self.qyParm_replicatorLayer = qyParm_replicatorLayer;
    
    if (time == RECORD_MAX_TIME) {
        [self endRecode];
        return;
    }
}

- (void)endRecode {
    
    NSMutableArray *temleArray = [NSMutableArray array];
    [temleArray addObjectsFromArray:self.qyParm_layerArray];
    [self.qyParm_layerArray removeAllObjects];
    for (NSInteger i = 0; i < temleArray.count; i ++) {
        CAReplicatorLayer *qyParm_replicatorLayer = (CAReplicatorLayer *)temleArray[i];
        [qyParm_replicatorLayer removeFromSuperlayer];
        qyParm_replicatorLayer = nil;
    }
    
    [[QYCLA_CZHRecordTool shareInstance] czh_endRecord];
    [self.yy_timer timeInterval];
    self.yy_timer = nil;
    self.qyParm_timeLabel.text = @"";



    
    
    if (self.qyParm_timeNum < RECORD_MIN_TIME) {
        self.qyParm_timeNum = 0;
        [Toast showTipsViewWithString:[NSString stringWithFormat:@"录制时间小于%d秒", RECORD_MIN_TIME]];
        [QYCLA_CZHFileManager czh_removeFile:self.qyParm_localPath];
        self.qyParm_vicoeLabel.text = @"点击录制6-30s";
        return;
    } else {
        [self sucess];
    }
    self.qyParm_timeNum = 0;
    
}

- (CABasicAnimation *)alphaAnimation{
    CABasicAnimation *alpha = [CABasicAnimation animationWithKeyPath:kHMD("opacity")];

    
    alpha.fromValue = @(1.0);
    alpha.toValue = @(0.0);
    return alpha;
}


- (CABasicAnimation *)scaleAnimation{
    CABasicAnimation *scale = [CABasicAnimation animationWithKeyPath:@"transform"];
    
    scale.fromValue = [NSValue valueWithCATransform3D:CATransform3DScale(CATransform3DIdentity, 0.0, 0.0, 0.0)];
    scale.toValue = [NSValue valueWithCATransform3D:CATransform3DScale(CATransform3DIdentity, 1.5, 1.5, 0.0)];
    return scale;
}

- (NSMutableArray *)qyParm_layerArray {
    
    if (!_qyParm_layerArray) {
        _qyParm_layerArray = [NSMutableArray array];
    }
    return _qyParm_layerArray;
}

-(void)dealloc
{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    [QYCLA_CZHFileManager czh_removeFile:self.qyParm_localPath];
}





@end
