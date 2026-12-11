#define STEP_NORMAL_FONT  kGlobelRegularFont(11)
#define STEP_SELECT_FONT  [UIFont fontWithName:@"HYZhuZiMeiXinTiW" size:kScaleWidth(14)]

#define STEP_NORMAL_IMAGE  [@"room_dating_step_normal" qyFunc_defaultCapInsetsResizableImage]
#define STEP_SELECT_IMAGE_BIG  [@"room_dating_step_select_big" qyFunc_defaultCapInsetsResizableImage]

#define STEP_SELECT_IMAGE_SMALL  [@"room_dating_step_select_small" qyFunc_defaultCapInsetsResizableImage]

#import "QYCLA_DatingStepView.h"
#import "QYCLA_VoiceRoomBaseModel.h"
@interface QYCLA_DatingStepView ()
@property (nonatomic, weak) UIButton *qyParm_introduceButton;
@property (nonatomic, weak) UIButton *qyParm_chooseCoupleButton;
@property (nonatomic, weak) UIButton *qyParm_resultButton;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@end

@implementation QYCLA_DatingStepView

- (instancetype)init {
    
    if (self = [super init]) {
        self.userInteractionEnabled = YES;
        [self qyFunc_setUpView];
        
    }
    return self;
}


- (void)qyFunc_setUpView {
    
    UIButton *qyParm_introduceButton = [[UIButton alloc] init];
    [qyParm_introduceButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    [qyParm_introduceButton addTarget:self action:@selector(qyFunc_stepIntroduce) forControlEvents:UIControlEventTouchUpInside];
    qyParm_introduceButton.userInteractionEnabled = NO;
    [self addSubview:qyParm_introduceButton];
    self.qyParm_introduceButton = qyParm_introduceButton;
    
    UIButton *qyParm_chooseCoupleButton = [[UIButton alloc] init];
    [qyParm_chooseCoupleButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    [qyParm_chooseCoupleButton addTarget:self action:@selector(qyFunc_stepChooseCouple) forControlEvents:UIControlEventTouchUpInside];
    qyParm_chooseCoupleButton.userInteractionEnabled = NO;
    [self addSubview:qyParm_chooseCoupleButton];
    self.qyParm_chooseCoupleButton = qyParm_chooseCoupleButton;
    
    UIButton *qyParm_resultButton = [[UIButton alloc] init];
    [qyParm_resultButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    [qyParm_resultButton addTarget:self action:@selector(qyFunc_stepResult) forControlEvents:UIControlEventTouchUpInside];
    qyParm_resultButton.userInteractionEnabled = NO;
    [self addSubview:qyParm_resultButton];
    self.qyParm_resultButton = qyParm_resultButton;
    
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    
    if (qyParm_baseModel.room_step == YZEVoiceRoomStepOne) {
        
        self.qyParm_introduceButton.userInteractionEnabled = NO;
        self.qyParm_introduceButton.titleLabel.font = STEP_SELECT_FONT;
        [self.qyParm_introduceButton setTitle:@"自我介绍" forState:UIControlStateNormal];
        [self.qyParm_introduceButton setBackgroundImage:STEP_SELECT_IMAGE_SMALL forState:UIControlStateNormal];
    
        if (self.qyParm_baseModel.is_onHost) {
            [self.qyParm_chooseCoupleButton setTitle:@"进入心动选择" forState:UIControlStateNormal];
        } else {
            [self.qyParm_chooseCoupleButton setTitle:@"心动选择" forState:UIControlStateNormal];
        }
    
        self.qyParm_chooseCoupleButton.userInteractionEnabled = YES;
        self.qyParm_chooseCoupleButton.titleLabel.font = STEP_NORMAL_FONT;
        
        [self.qyParm_chooseCoupleButton setBackgroundImage:STEP_NORMAL_IMAGE forState:UIControlStateNormal];
        
        if (self.qyParm_baseModel.is_onHost) {
            [self.qyParm_chooseCoupleButton setTitle:@"进入心动选择" forState:UIControlStateNormal];
        } else {
            [self.qyParm_chooseCoupleButton setTitle:@"心动选择" forState:UIControlStateNormal];
        }
        
        self.qyParm_resultButton.userInteractionEnabled = NO;
        self.qyParm_resultButton.titleLabel.font = STEP_NORMAL_FONT;
        [self.qyParm_resultButton setTitle:@"心动公布" forState:UIControlStateNormal];
        [self.qyParm_resultButton setBackgroundImage:STEP_NORMAL_IMAGE forState:UIControlStateNormal];
        
        
        self.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_dating_step_other_background")];

        
    } else if (qyParm_baseModel.room_step == YZEVoiceRoomStepTwo) {
        
       

        self.qyParm_introduceButton.userInteractionEnabled = NO;
        self.qyParm_introduceButton.titleLabel.font = STEP_NORMAL_FONT;
        [self.qyParm_introduceButton setTitle:@"自我介绍" forState:UIControlStateNormal];
        [self.qyParm_introduceButton setBackgroundImage:STEP_NORMAL_IMAGE forState:UIControlStateNormal];
        
        
        self.qyParm_chooseCoupleButton.userInteractionEnabled = NO;
        self.qyParm_chooseCoupleButton.titleLabel.font = STEP_SELECT_FONT;
        [self.qyParm_chooseCoupleButton setBackgroundImage:STEP_SELECT_IMAGE_BIG forState:UIControlStateNormal];
        
        
        self.qyParm_resultButton.userInteractionEnabled = YES;
        self.qyParm_resultButton.titleLabel.font = STEP_NORMAL_FONT;
        [self.qyParm_resultButton setTitle:@"心动公布" forState:UIControlStateNormal];
        [self.qyParm_resultButton setBackgroundImage:STEP_NORMAL_IMAGE forState:UIControlStateNormal];
        
        self.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_dating_step_choose_couple_background")];

        
    } else if (qyParm_baseModel.room_step == YZEVoiceRoomStepThree) {
        
        
        self.qyParm_introduceButton.userInteractionEnabled = YES;
        self.qyParm_introduceButton.titleLabel.font = STEP_NORMAL_FONT;
        [self.qyParm_introduceButton setBackgroundImage:STEP_NORMAL_IMAGE forState:UIControlStateNormal];
        
        if (self.qyParm_baseModel.is_onHost == YES) {
           [self.qyParm_introduceButton setTitle:@"重新开始" forState:UIControlStateNormal];
        } else {
           [self.qyParm_introduceButton setTitle:@"自我介绍" forState:UIControlStateNormal];
        }
        

        [self.qyParm_chooseCoupleButton setTitle:@"心动选择" forState:UIControlStateNormal];

        self.qyParm_chooseCoupleButton.userInteractionEnabled = NO;
        self.qyParm_chooseCoupleButton.titleLabel.font = STEP_NORMAL_FONT;
        [self.qyParm_chooseCoupleButton setBackgroundImage:STEP_NORMAL_IMAGE forState:UIControlStateNormal];
        
        
        self.qyParm_resultButton.userInteractionEnabled = NO;
        self.qyParm_resultButton.titleLabel.font = STEP_SELECT_FONT;
        [self.qyParm_resultButton setTitle:@"心动公布" forState:UIControlStateNormal];
        [self.qyParm_resultButton setBackgroundImage:STEP_SELECT_IMAGE_SMALL forState:UIControlStateNormal];
        
        
       self.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_dating_step_other_background")];

        
    }
    [self setNeedsLayout];
    [self layoutIfNeeded];
}




- (void)qyFunc_updateChooseCoupleTime:(NSInteger)time {
    
    NSInteger minute = time / 60;
    NSInteger second = time % 60;
    
    [self.qyParm_chooseCoupleButton setTitle:[NSString stringWithFormat:@"心动选择 %02ld:%02ld", minute, second] forState:UIControlStateNormal];
}

- (void)qyFunc_stepChooseCouple {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToChooseCoupleWithStepView:)]) {
        [self.delegate qyFunc_didTouchToChooseCoupleWithStepView:self];
    }
    
}

- (void)qyFunc_stepResult {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToShowResultWithStepView:)]) {
        [self.delegate qyFunc_didTouchToShowResultWithStepView:self];
    }
}

- (void)qyFunc_stepIntroduce {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToRestartWithStepView:)]) {
        [self.delegate qyFunc_didTouchToRestartWithStepView:self];
    }
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat introduceButtonX = 0;
     CGFloat introduceButtonY = 0;
     CGFloat introduceButtonW = kScaleWidth(75);
     CGFloat introduceButtonH = self.height;
     self.qyParm_introduceButton.frame = CGRectMake(introduceButtonX, introduceButtonY, introduceButtonW, introduceButtonH);
    
     
     CGFloat chooseCoupleButtonW = kScaleWidth(80);
     if (self.qyParm_baseModel.room_step == YZEVoiceRoomStepTwo) {
         chooseCoupleButtonW = kScaleWidth(123);
     }
     
     CGFloat chooseCoupleButtonX = (self.width - chooseCoupleButtonW) * 0.5;
     CGFloat chooseCoupleButtonY = 0;
     CGFloat chooseCoupleButtonH = self.height;
     self.qyParm_chooseCoupleButton.frame = CGRectMake(chooseCoupleButtonX, chooseCoupleButtonY, chooseCoupleButtonW, chooseCoupleButtonH);
     
     
     
     CGFloat resultButtonY = 0;
     CGFloat resultButtonW = kScaleWidth(75);
     CGFloat resultButtonX = self.width - resultButtonW;
     CGFloat resultButtonH = self.height;
     self.qyParm_resultButton.frame = CGRectMake(resultButtonX, resultButtonY, resultButtonW, resultButtonH);
    
}

@end

 








