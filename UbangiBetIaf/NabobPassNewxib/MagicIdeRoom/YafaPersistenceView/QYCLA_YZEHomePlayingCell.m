
#import "QYCLA_YZEHomePlayingCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_ZoneEnterRoomView.h"
#import "QYCLA_HomePlayingModel.h"
#import <SVGAPlayer.h>
#import <SVGAParser.h>
#import "QYCLA_GradientButton.h"


@interface QYCLA_YZEHomePlayingCell()<SVGAPlayerDelegate>
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_userImg;
@property (weak, nonatomic) IBOutlet UILabel *qyParm_nameLab;
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_sexImg;
@property (weak, nonatomic) IBOutlet UILabel *qyParm_sexLab;
@property (weak, nonatomic) IBOutlet UILabel *qyParm_detailLab;
@property (weak, nonatomic) IBOutlet UILabel *qyParm_promptLab;

@property (strong, nonatomic) UIImageView *qyParm_userNewImg;
@property (strong, nonatomic) QYCLA_GradientButton *qyParm_typeBtn;

@property (strong, nonatomic) QYCLA_ZoneEnterRoomView *qyParm_enterRoomButton;

@property (strong, nonatomic) QYCLA_HomePlayingModel *qyParm_palyModel;

@property (strong, nonatomic) SDAnimatedImageView *qyParm_amplitudeView;

@property (nonatomic, strong) SVGAParser *parse;
@property (nonatomic, strong) SVGAPlayer *player;

@end

@implementation QYCLA_YZEHomePlayingCell

- (void)awakeFromNib {
    [super awakeFromNib];
    self.selectionStyle = UITableViewCellSelectionStyleNone;
    _qyParm_nameLab.textColor = kTitleColor222;
    _qyParm_nameLab.font = kGlobelRegularFont(14);
    _qyParm_sexLab.font = kGlobelRegularFont(10);
    _qyParm_detailLab.textColor = kTitleColor999;
    _qyParm_detailLab.font = kGlobelRegularFont(12);
    _qyParm_promptLab.textColor = kTitleColor222;
    _qyParm_promptLab.font = kGlobelRegularFont(12);
    [_qyParm_rightBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [_qyParm_rightBtn.titleLabel setFont:kGlobelRegularFont(kScaleWidth(12))];
    _qyParm_userImg.whc_Size(kScaleWidth(60), kScaleWidth(60)).whc_LeftSpace(kMargin15).whc_CenterY(-4);
    _qyParm_nameLab.whc_LeftSpaceToView(kMargin15, _qyParm_userImg).whc_TopSpaceEqualView(_qyParm_userImg).whc_WidthAuto().whc_Width(kScaleWidth(150)).whc_LessOrEqual();
    _qyParm_rightBtn.whc_RightSpace(kMargin15).whc_Size(kScaleWidth(60), kScaleWidth(25)).whc_CenterYToView(0, _qyParm_userImg);
    _qyParm_detailLab.whc_LeftSpaceToView(kMargin15, _qyParm_userImg).whc_RightSpaceToView(4, _qyParm_rightBtn).whc_TopSpaceToView(kScaleWidth(5), _qyParm_nameLab);//.whc_CenterY(0);//



    
    _qyParm_sexImg.whc_LeftSpaceToView(4, _qyParm_nameLab).whc_Size(kScaleWidth(36), kScaleWidth(15)).whc_CenterYToView(0, _qyParm_nameLab);
    _qyParm_sexLab.whc_LeftSpaceEqualViewOffset(_qyParm_sexImg, kScaleWidth(17)).whc_Size(kScaleWidth(27), kSEXICONWIDTH-2).whc_CenterYToView(0, _qyParm_sexImg);
    _qyParm_userNewImg = [UIImageView new];
    _qyParm_userNewImg.contentMode = UIViewContentModeScaleAspectFit;

    [_qyParm_userNewImg setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("sweet_talk_new_user_icon")]];

    _qyParm_userNewImg.hidden = true;
    [self addSubview:_qyParm_userNewImg];
    _qyParm_userNewImg.whc_Size(kNEWUSERICONWIDTH, kNEWUSERICONHEIGHT).whc_LeftSpaceToView(4, _qyParm_sexLab).whc_CenterYToView(0, _qyParm_sexImg);
    
    QYCLA_GradientButton *qyParm_typeBtn = [QYCLA_GradientButton new];
    [qyParm_typeBtn.titleLabel setFont:kGlobelRegularFont(10)];
    qyParm_typeBtn.qyParm_gradientType = YZEGradientTypeLeftToRight;
    NSArray *arr = @[
    @[kColor(0xFF7FC1), kColor(0xF43EFF)],
    @[kColor(0x9F7FFF), kColor(0xB53EFF)],
    @[kColor(0x80D9FF), kColor(0x3EC6FF)]];
    int rand = arc4random()%arr.count;
    qyParm_typeBtn.qyParm_gradientColorArrays = arr[rand];
    self.qyParm_typeBtn = qyParm_typeBtn;
    [self addSubview:qyParm_typeBtn];
    qyParm_typeBtn.whc_LeftSpaceToView(kMargin15, _qyParm_userImg).whc_CenterYToView(0, _qyParm_nameLab).whc_Height(kScaleWidth(15));
    qyParm_typeBtn.hidden = true;
    
    
    
    QYCLA_ZoneEnterRoomView *qyParm_enterRoomButton = [[QYCLA_ZoneEnterRoomView alloc] init];
    [qyParm_enterRoomButton addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_enterRoom)]];
    [self addSubview:qyParm_enterRoomButton];
    self.qyParm_enterRoomButton = qyParm_enterRoomButton;

    qyParm_enterRoomButton.whc_Size(kScaleWidth(12), kScaleWidth(14)).whc_LeftSpaceToView(kMargin15, _qyParm_userImg).whc_TopSpaceToView(kScaleWidth(5), _qyParm_detailLab);
    _qyParm_promptLab.whc_LeftSpaceToView(4, qyParm_enterRoomButton).whc_TopSpaceToView(kScaleWidth(5), _qyParm_detailLab);
    
    UILabel *linew = [UILabel new];
    [linew setBackgroundColor:kBackgroundColor];
    [self addSubview:linew];
    linew.whc_BottomSpace(0).whc_Height(0).whc_LeftSpace(0).whc_RightSpace(0);
    
    
    [self bringSubviewToFront:_qyParm_sexImg];
    
    _qyParm_userImg.userInteractionEnabled = true;
    MJWeakSelf
    [_qyParm_userImg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        if (weakSelf.cellDelegate) {
            [weakSelf.cellDelegate cellClickPushVC:weakSelf.qyParm_palyModel user_id:weakSelf.qyParm_palyModel.user_id];
        }
    }]];
    
    _qyParm_promptLab.userInteractionEnabled = true;
    [_qyParm_promptLab addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf.cellDelegate cellClickPushVC:weakSelf.qyParm_palyModel user_id:@""];




    }]];
    
    
    SDAnimatedImage *image = [SDAnimatedImage imageNamed:kHMD("home_user_palying")];


    SDAnimatedImageView *qyParm_amplitudeView = [[SDAnimatedImageView alloc] initWithImage:image];
    [self addSubview:qyParm_amplitudeView];
    qyParm_amplitudeView.hidden = true;
    self.qyParm_amplitudeView = qyParm_amplitudeView;
    qyParm_amplitudeView.whc_Size(kScaleWidth(76), kScaleWidth(76)).whc_CenterToView(CGPointZero, _qyParm_userImg);
    [self sendSubviewToBack:qyParm_amplitudeView];
}
- (IBAction)qyParm_click:(UIButton *)sender {
    if (self.cellDelegate) {
        [self.cellDelegate cellRightClickPushVC:self.qyParm_palyModel];
    }
    if (!self.qyParm_isOnline) {
        return;
    }
    kWeakObj(self);
    [sender setBackgroundColor:kThemeAlphaColor(0.4)];
    sender.userInteractionEnabled = false;
    CGAffineTransform moveRight =CGAffineTransformMakeRotation(M_PI*0.1);
    CGAffineTransform moveLeft =CGAffineTransformMakeRotation(-M_PI*0.1);
    CGAffineTransform resetTransform = CGAffineTransformTranslate(CGAffineTransformIdentity, 0, 0);
    [UIView animateWithDuration:0.1 animations:^{
        self.qyParm_userImg.transform = moveLeft;
    } completion:^(BOOL finished) {
        [UIView animateWithDuration:0.1 animations:^{
            self.qyParm_userImg.transform = moveRight;
        } completion:^(BOOL finished) {
            [UIView animateWithDuration:0.1 animations:^{
                self.qyParm_userImg.transform = moveLeft;
            } completion:^(BOOL finished) {
                [UIView animateWithDuration:0.1 animations:^{
                    self.qyParm_userImg.transform = resetTransform;
                }];
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    [UIView animateWithDuration:0.1 animations:^{
                        self.qyParm_userImg.transform = moveLeft;
                    } completion:^(BOOL finished) {
                        [UIView animateWithDuration:0.1 animations:^{
                            self.qyParm_userImg.transform = moveRight;
                        } completion:^(BOOL finished) {
                            [UIView animateWithDuration:0.1 animations:^{
                                self.qyParm_userImg.transform = moveLeft;
                            } completion:^(BOOL finished) {
                                [UIView animateWithDuration:0.1 animations:^{
                                    self.qyParm_userImg.transform = resetTransform;
                                }];
                            }];
                        }];
                    }];
                });
            }];
        }];
    }];
}

- (void)qyFunc_enterRoom {
    
}

- (void)setModel:(QYCLA_HomePlayingModel *)model{
    self.qyParm_palyModel = model;
    self.qyParm_amplitudeView.hidden = !self.showPalying;

    [_qyParm_sexLab setText:[model.user_birth qyFunc_returnAgeWithUserBirth]];


    [_qyParm_userImg qyFunc_setImageWithUrl:model.user_avatar];
    [_qyParm_nameLab setText:model.user_nickname];
    [_qyParm_detailLab setText:model.show_title.isNotBlank?model.show_title:@"这个人很懒，什么都没有留下~"];
    NSString *sexStr;
    NSString *sexStr2;
    int labC = 0xFF71B4;
    if ([model.user_gender isEqualToString:kFemale]) {


        _qyParm_sexImg.image = kIMAGEMake(kHMD("recommnd_friend_nv"));


        sexStr = @" 小姐姐 ";
        sexStr2 = @"她";
    } else {
        labC = 0x3EC6FF;
        _qyParm_sexImg.image = kIMAGEMake(kHMD("recommnd_friend_nan"));


        sexStr = @" 小哥哥 ";
        sexStr2 = @"他";
    }
    _qyParm_sexLab.textColor = [UIColor whiteColor];

    _qyParm_enterRoomButton.hidden = true;
    _qyParm_enterRoomButton.whc_Width(0);
    
    _qyParm_typeBtn.hidden = true;
    _qyParm_nameLab.whc_LeftSpaceToView(kMargin15, _qyParm_userImg);
    

    _qyParm_userNewImg.hidden = ![model.user_show_new isEqualToString:@"Y"];




    [_qyParm_userNewImg setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("sweet_talk_new_user_icon")]];

    _qyParm_userNewImg.whc_LeftSpaceToView(4, _qyParm_sexImg);

    if ([model.show_flg isEqualToString:kHMD("room")]) {


        _qyParm_enterRoomButton.hidden = false;
        _qyParm_enterRoomButton.whc_Width(kScaleWidth(12));
        NSString *str = [NSString stringWithFormat:@"正在 %@",model.light_show_name];
        NSMutableAttributedString *attr = [[NSMutableAttributedString alloc]initWithString:str];
        [attr yy_setColor:kPinkColor range:[str rangeOfString:model.light_show_name]];
        [_qyParm_promptLab setAttributedText:attr];
    }else if([model.show_flg isEqualToString:kHMD("technician")]) {


        NSString *str = [NSString stringWithFormat:@"求约玩 %@",model.light_show_name];
        NSMutableAttributedString *attr = [[NSMutableAttributedString alloc]initWithString:str];
        [attr yy_setColor:kColor(0x3EC6FF) range:[str rangeOfString:model.light_show_name]];
        [_qyParm_promptLab setAttributedText:attr];
    }else{
        NSString *str = [NSString stringWithFormat:@"一个安静的%@戳一下%@吧",sexStr,sexStr2];
        NSMutableAttributedString *attr = [[NSMutableAttributedString alloc]initWithString:str];
        [attr yy_setColor:kColor(labC) range:[str rangeOfString:sexStr]];
        [_qyParm_promptLab setAttributedText:attr];
    }
    if (!self.qyParm_isOnline) {
        [_qyParm_rightBtn setTitle:@"围观" forState:UIControlStateNormal];
    }else{
        [_qyParm_rightBtn setTitle:@"拍一拍" forState:UIControlStateNormal];
    }
}

- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player {
}


- (SVGAParser *)parse {
    if (!_parse) {
        _parse = [[SVGAParser alloc]init];
    }
    return _parse;
}

- (SVGAPlayer *)player {
    if (!_player) {
        CGFloat playerW = kScaleWidth(60);
        CGFloat playerH = kScaleWidth(60);
        CGFloat playerX = kMargin15 + kScaleWidth(15);
        CGFloat playerY = -kMargin15;
        CGRect playerF = CGRectMake(playerX, playerY, playerW, playerH);
        
        _player = [[SVGAPlayer alloc]initWithFrame:playerF];
        _player.delegate = self;
        _player.loops = 2;
        _player.clearsAfterStop = YES;
        [self addSubview:_player];
    }
    return _player;
}


- (void)layoutSubviews{
    [super layoutSubviews];
    [self.qyParm_typeBtn qyFunc_cornerAllCornersWithCornerRadius:3];
        [self.qyParm_userImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(30)];
        [self.qyParm_rightBtn qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12.5)];

}


- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];
}

@end
