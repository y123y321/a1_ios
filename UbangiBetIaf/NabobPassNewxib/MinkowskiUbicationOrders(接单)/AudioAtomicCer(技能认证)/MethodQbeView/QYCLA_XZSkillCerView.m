
#import "QYCLA_XZSkillCerView.h"
#import "QYCLA_PublicLabel.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_CZHFileManager.h"
#import "QYCLA_CZHRecordTool.h"
#import "QYCLA_CZHAvRelationTool.h"
#import <AudioToolbox/AudioToolbox.h>
#import "UITextView+XZTextView.h"
#import "QYCLA_XZCerVoiceView.h"
#import "QYCLA_YYPhotoGroupView.h"

#define RECORD_MIN_TIME  6
#define RECORD_MAX_TIME  30

@interface QYCLA_XZSkillCerView ()

@property (weak, nonatomic) IBOutlet NSLayoutConstraint *viewHHH;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *cerViewH;


@property (weak, nonatomic) IBOutlet UILabel *qyParm_plareOldText;
@property (weak, nonatomic) IBOutlet UIView *qyParm_falseView;
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_rigthImgView;
@property (weak, nonatomic) IBOutlet UIButton *qyParm_bgImgBtn;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_tipLabel;

@property (weak, nonatomic) IBOutlet UIButton *qyParm_voiceBtn;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *qyParm_dwView;

@property (nonatomic, strong) CAReplicatorLayer *qyParm_replicatorLayer;
@property (nonatomic, strong) NSMutableArray *qyParm_layerArray;
@property (weak, nonatomic) IBOutlet UIScrollView *scrView;

@property (nonatomic, assign) float qyParm_timeNum;

@property (nonatomic, strong) YYTimer *yy_timer;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_timeLabel;
@property (nonatomic, copy) NSString *qyParm_localPath;

@property (weak, nonatomic) IBOutlet UIView *qyParm_dwHeaderView;
@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_rigthTipLabel;
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_slImg;
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_leftSlImg;

@end

@implementation QYCLA_XZSkillCerView

lgf_XibViewForM(QYCLA_XZSkillCerView, kHMD("NewTT_XZSkillCerView"));


-(void)awakeFromNib {
    [super awakeFromNib];
    
    _scrView.showsVerticalScrollIndicator = false;
    _scrView.showsHorizontalScrollIndicator = false;
    
    [_qyParm_voiceBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("skill_cer")] forState:(UIControlStateNormal)];

    
    _qyParm_rigthImgView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_category_room_set")];

    
    MJWeakSelf;
    _qyParm_voicePlayView = [QYCLA_XZCerVoiceView lgf];
    _qyParm_voicePlayView.qyParm_endRecording = ^(int duration, NSString * _Nonnull voicePath) {
        if (weakSelf.qyParm_endRecording) {
            weakSelf.qyParm_endRecording(duration,voicePath);
        }
    };
    [_qyParm_vicoeView addSubview:_qyParm_voicePlayView];
    
    [_qyParm_voicePlayView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(_qyParm_vicoeView);
    }];
    
    _qyParm_rigthTipLabel.text = @"上传图片\n点击进行更换";
    _qyParm_rigthTipLabel.attributedText = [QYCLA_YZEGlobalTool setLabelSpace:_qyParm_rigthTipLabel withSpace:kScaleWidth(7) withFont:kGlobelRegularFont(12) substring:@"上传图片" color:kTitleColor666];
    _textView.placeholder = @"  ";




    _textView.qyParm_limitLength = @40;
    
    
    
    [self.qyParm_leftSlImg setUserInteractionEnabled:YES];
    [self.qyParm_leftSlImg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
    
        YYPhotoGroupItem *item = [YYPhotoGroupItem new];
        item.qyParm_isNeedWatermark = true;
        item.qyParm_thumbView = weakSelf.qyParm_leftSlImg;
        item.qyParm_largeImageURL = [NSURL URLWithString:weakSelf.qyParm_skillModel.skill_requirement];
        QYCLA_YYPhotoGroupView *view = [[QYCLA_YYPhotoGroupView alloc] initWithGroupItems:@[item]];
        [view qyFunc_presentFromImageView:weakSelf.qyParm_leftSlImg toContainer:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController.tabBarController.view animated:YES completion:nil imageLoadCompletion:nil needToSave:false];
    }]];
    
    self.backgroundColor = kLineColor;
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [_skillView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
    });
    
    
}





-(void)dealloc
{
    [[NSNotificationCenter defaultCenter] removeObserver:self];

}

- (IBAction)qyParm_cilkAction:(UIButton *)sender {
    
    if (_delegate && [_delegate respondsToSelector:@selector(qyFunc_didClickActionType:imgBtn:)]) {
        [_delegate qyFunc_didClickActionType:sender.tag imgBtn:sender];
    }
    
}

- (void)setQyParm_skillModel:(XZSkillDetailModel *)qyParm_skillModel {
    _qyParm_skillModel = qyParm_skillModel;
    _qyParm_tipLabel.text = kstrForMat(@"示例展示\n", qyParm_skillModel.skill_requirement);
    
    _qyParm_tipLabel.attributedText = [QYCLA_YZEGlobalTool setLabelSpace:_qyParm_tipLabel withSpace:kScaleWidth(7) withFont:kGlobelRegularFont(12) substring:@"示例展示" color:kTitleColor666];
    
    if (qyParm_skillModel.skill_subtitle.isNotBlank) {
        self.qyParm_dwView.constant = 80;
        self.qyParm_dwHeaderView.hidden = NO;
        _qyParm_dwDesLabel.text = qyParm_skillModel.skill_subtitle_notice;
    }
    
    
    
    self.qyParm_voicePlayView.tags = qyParm_skillModel.skill_tags;
    [_qyParm_slImg qyFunc_setImageWithUrl:qyParm_skillModel.skill_diagram];
    
    
    if ([qyParm_skillModel.skill_image_required_flg isEqualToString:@"N"]) {



        self.skillView.hidden = true;
        [self.skillView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.left.right.equalTo(self);
            make.height.offset(0.01);
        }];
    }
    
 
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.cerViewH.constant = self.qyParm_voicePlayView.tag1View.height + 400+  self.qyParm_voicePlayView.topView.height -140;
    });
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSelectBase pamameters:@{@"type":kHMD("sound_intro")} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSString *select = [NSString stringWithFormat:@"%@",[data valueForKey:kHMD("select")]];
        if (!select.isNotBlank) {
            return;
        }
        self.qyParm_voicePlayView.voiceDetailLab.text = select;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.cerViewH.constant = self.qyParm_voicePlayView.tag1View.height + 400 +  self.qyParm_voicePlayView.topView.height -140;
    });

    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];

}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        CAShapeLayer *border = [CAShapeLayer layer];
        border.strokeColor = kColor(0xCCCCCC).CGColor;
        border.fillColor = [UIColor clearColor].CGColor;
        
        UIBezierPath *path = [UIBezierPath bezierPathWithRoundedRect:self.qyParm_falseView.bounds cornerRadius:10];
        border.path = path.CGPath;
        
        border.frame = self.qyParm_falseView.bounds;
        border.lineWidth = 2.f;
        border.lineDashPattern = @[@4, @2];
        self.qyParm_falseView.layer.cornerRadius = 10.f;
        self.qyParm_falseView.layer.masksToBounds = YES;
        [self.qyParm_falseView.layer addSublayer:border];
    });
}

@end
