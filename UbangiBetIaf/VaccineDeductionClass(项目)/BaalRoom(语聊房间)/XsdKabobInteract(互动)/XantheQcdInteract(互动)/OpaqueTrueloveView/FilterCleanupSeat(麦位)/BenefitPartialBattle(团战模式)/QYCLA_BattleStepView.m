
#define BATTLE_CUSTOM_FONT(__VA_ARGS__)  [UIFont fontWithName:@"Impact" size:kScaleWidth(__VA_ARGS__)];
#define BATTLE_CENTER_FONT(__VA_ARGS__)  [UIFont fontWithName:@"HYLiLiangHeiJ" size:kScaleWidth(__VA_ARGS__)];



#import "QYCLA_BattleStepView.h"
#import "QYCLA_VoiceRoomBaseModel.h"

@interface QYCLA_BattleStepView ()
@property (nonatomic, weak) UILabel *qyParm_redValue;
@property (nonatomic, weak) UILabel *qyParm_redTitle;
@property (nonatomic, weak) UILabel *centerButton;
@property (nonatomic, weak) UILabel *qyParm_blueValue;
@property (nonatomic, weak) UILabel *qyParm_blueTitle;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@end

@implementation QYCLA_BattleStepView

- (instancetype)init {
    
    if (self = [super init]) {
        
        self.userInteractionEnabled = YES;
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    self.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_battle_step")];

    
    UILabel *centerButton = [[UILabel alloc] init];
    centerButton.textAlignment = NSTextAlignmentCenter;
    centerButton.textColor = kColor(0xffffff);
    [centerButton addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_start)]];
    [self addSubview:centerButton];
    self.centerButton = centerButton;

    UILabel *qyParm_redTitle = [[UILabel alloc] init];
    qyParm_redTitle.textColor = kColor(0xffffff);
    qyParm_redTitle.textAlignment = NSTextAlignmentCenter;
    [self addSubview:qyParm_redTitle];
    self.qyParm_redTitle = qyParm_redTitle;
    
    UILabel *qyParm_redValue = [[UILabel alloc] init];
    qyParm_redValue.textColor = kColor(0xffffff);
    qyParm_redValue.font = BATTLE_CUSTOM_FONT(19);
    qyParm_redValue.textAlignment = NSTextAlignmentRight;
    [self addSubview:qyParm_redValue];
    self.qyParm_redValue = qyParm_redValue;
    
    UILabel *qyParm_blueTitle = [[UILabel alloc] init];
    qyParm_blueTitle.textColor = kColor(0xffffff);
    qyParm_blueTitle.textAlignment = NSTextAlignmentCenter;
    [self addSubview:qyParm_blueTitle];
    self.qyParm_blueTitle = qyParm_blueTitle;
    
    UILabel *qyParm_blueValue = [[UILabel alloc] init];
    qyParm_blueValue.textColor = kColor(0xffffff);
    qyParm_blueValue.font = BATTLE_CUSTOM_FONT(19);
    qyParm_blueValue.textAlignment = NSTextAlignmentLeft;
    [self addSubview:qyParm_blueValue];
    self.qyParm_blueValue = qyParm_blueValue;
    
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    
    self.qyParm_redValue.text = [NSString stringWithFormat:kHMD("%08ld"), qyParm_baseModel.room_team_battles_value.red_value];

    self.qyParm_blueValue.text = [NSString stringWithFormat:kHMD("%08ld"), qyParm_baseModel.room_team_battles_value.blue_value];;

    
    
    NSMutableDictionary *textDict = [NSMutableDictionary dictionary];
    textDict[NSFontAttributeName] = BATTLE_CUSTOM_FONT(19);
    textDict[NSKernAttributeName] = @(1);
    
    
    self.qyParm_redValue.attributedText = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:textDict text:self.qyParm_redValue.text];
    self.qyParm_blueValue.attributedText = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:textDict text:self.qyParm_blueValue.text];
    
    if (qyParm_baseModel.room_step == YZEVoiceRoomStepOne) {
        
        if (self.qyParm_baseModel.is_onHost == YES) {
             self.centerButton.text = @"点击开始";
             self.centerButton.userInteractionEnabled = YES;
        } else {
            self.centerButton.text = @"未开始";
            
            self.centerButton.userInteractionEnabled = NO;
        }
        
        self.centerButton.font = BATTLE_CENTER_FONT(15);
        
        self.qyParm_redTitle.text = @"战斗值";
        self.qyParm_redTitle.font = kGlobelMediumFont(10);
        
        self.qyParm_blueTitle.text = @"战斗值";
        self.qyParm_blueTitle.font = kGlobelMediumFont(10);
                
    } else if (qyParm_baseModel.room_step == YZEVoiceRoomStepTwo) {
        
        
        self.centerButton.font = BATTLE_CUSTOM_FONT(20);
        self.centerButton.userInteractionEnabled = NO;
        
        self.qyParm_redTitle.text = @"战斗值";
        self.qyParm_redTitle.font = kGlobelMediumFont(10);
        
        self.qyParm_blueTitle.text = @"战斗值";
        self.qyParm_blueTitle.font = kGlobelMediumFont(10);
        
        
    } else if (qyParm_baseModel.room_step == YZEVoiceRoomStepThree) {
        
       
        self.centerButton.font = BATTLE_CUSTOM_FONT(20);
        self.centerButton.userInteractionEnabled = NO;
  
        if (qyParm_baseModel.battleResult == YZEVoiceRoomBattleWinBlue) {
            self.qyParm_redTitle.text = @"失败";
            self.qyParm_blueTitle.text = @"胜利";
            
            self.qyParm_redTitle.font = kGlobelMediumFont(10);
            self.qyParm_blueTitle.font = BATTLE_CENTER_FONT(12);
        } else if (qyParm_baseModel.battleResult == YZEVoiceRoomBattleWinRed) {
            self.qyParm_redTitle.text = @"胜利";
            self.qyParm_blueTitle.text = @"失败";
            
            self.qyParm_redTitle.font = BATTLE_CENTER_FONT(12);
            self.qyParm_blueTitle.font = kGlobelMediumFont(10);
        } else {
            self.qyParm_redTitle.text = @"平局";
            self.qyParm_blueTitle.text = @"平局";
            
            self.qyParm_redTitle.font = BATTLE_CENTER_FONT(12);
            self.qyParm_blueTitle.font = BATTLE_CENTER_FONT(12);
        }
        
    }
    
}

- (void)qyFunc_updateTime:(NSInteger)time {
    
    NSInteger minute = time / 60;
    NSInteger second = time % 60;
    
    self.centerButton.text = [NSString stringWithFormat:kHMD("%02ld:%02ld"), minute, second];

   
}


- (void)qyFunc_start {
    
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToStartBattleWithStepView:)]) {
        [self.delegate qyFunc_didTouchToStartBattleWithStepView:self];
    }
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat centerButtonW = kScaleWidth(76);
    CGFloat centerButtonX = (self.width - centerButtonW) * 0.5;
    CGFloat centerButtonY = 0;
    CGFloat centerButtonH = self.height;
    self.centerButton.frame = CGRectMake(centerButtonX, centerButtonY, centerButtonW, centerButtonH);
    
    CGFloat centerAndTitleMargin = kScaleWidth(8);
    CGFloat centerAndValueMargin = kScaleWidth(53);
    
    CGFloat redTitleW = kScaleWidth(62);
    CGFloat redTitleH = kScaleWidth(24);
    CGFloat redTitleX = centerButtonX + centerAndTitleMargin - redTitleW;
    CGFloat redTitleY = (self.height - redTitleH) * 0.5;
    self.qyParm_redTitle.frame = CGRectMake(redTitleX, redTitleY, redTitleW, redTitleH);
    
    
    CGFloat blueTitleX = self.centerButton.right - centerAndTitleMargin;
    CGFloat blueTitleY = redTitleY;
    CGFloat blueTitleW = redTitleW;
    CGFloat blueTitleH = redTitleH;
    self.qyParm_blueTitle.frame = CGRectMake(blueTitleX, blueTitleY, blueTitleW, blueTitleH);
    
    CGFloat redValueX = 0;
    CGFloat redValueY = 0;
    CGFloat redValueW = centerButtonX - centerAndValueMargin;
    CGFloat redValueH = self.height - redValueY * 2;
    self.qyParm_redValue.frame = CGRectMake(redValueX, redValueY, redValueW, redValueH);
    
    CGFloat blueValueX = self.centerButton.right + centerAndValueMargin;
    CGFloat blueValueY = 0;
    CGFloat blueValueW = self.width - blueValueX;
    CGFloat blueValueH = self.height - blueValueY * 2;
    self.qyParm_blueValue.frame = CGRectMake(blueValueX, blueValueY, blueValueW, blueValueH);
    
}

@end
