
#import "QYCLA_VoiceRoomSelectUserView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_VoiceRoomBaseModel.h"

@interface QYCLA_VoiceRoomSelectUserView()
@property(nonatomic, weak) UIScrollView *scrView;
@end


@implementation QYCLA_VoiceRoomSelectUserView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.size = CGSizeMake(kWidth, kScaleWidth(340));
        [self setupView];
    }
    return self;
}

- (void)setupView {
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    lab1.text = @"亲密关系";
    [self addSubview:lab1];
    lab1.whc_CenterX(0).whc_TopSpace(kMargin16);
    
    UIButton *leftBt = [UIButton new];
    [leftBt setImage:[UIImage backNavBlack] forState:UIControlStateNormal];
    [self addSubview:leftBt];
    [leftBt addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [QYCLA_YZEGlobalTool qyFunc_closeLee];
    }];
    leftBt.whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16);
    
    UIScrollView *scr = [UIScrollView new];
    [self addSubview:scr];
    scr.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpace(kScaleWidth(54));
    self.scrView = scr;
    
    UIView *backView = [UIView new];
    [self addSubview:backView];
    backView.whc_CenterToView(CGPointZero, scr);
    backView.hidden = true;
    backView.tag = 8975438543;
    UIImageView *img1 = [[UIImageView alloc] initWithImage:kListImage];
    [backView addSubview:img1];
    img1.whc_Center(0, 0);
    
    UILabel *lab132 = [UILabel newLabByColor:kTitleColor666 font:kRegularF14];
    lab132.text = @"麦上没有人哦";
    [backView addSubview:lab132];
    lab132.whc_CenterX(0).whc_TopSpaceToView(5, img1);
}

- (void)setSeatArr:(NSArray *)seatArr{
    _seatArr = seatArr;
    CGFloat top = kScaleWidth(23);
    NSInteger index = 100;
    BOOL haveSeat = false;
    for (YZEVoiceRoomBaseRoomSeatModel *model in seatArr) {
        if (!model.user_id.isNotBlank || [model.user_id isEqualToString:@"0"] || [model.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {

            index ++;
            continue;;
        }
        haveSeat = true;
        
        UIButton *rihgtbTn = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(11) title:@"建立关系"];
        rihgtbTn.backgroundColor = kThemeColor;
        rihgtbTn.layer.cornerRadius = kScaleWidth(14);
        [self.scrView addSubview:rihgtbTn];
        
        rihgtbTn.tag = index;
        index ++;

        
        rihgtbTn.whc_Size(kScaleWidth(76), kScaleWidth(28)).whc_LeftSpace(kScaleWidth(283)).whc_TopSpace(top);
        [rihgtbTn addTarget:self action:@selector(touchRight:) forControlEvents:UIControlEventTouchUpInside];
        
        SDAnimatedImageView *avi = [SDAnimatedImageView new];
        [self.scrView addSubview:avi];
        avi.whc_LeftSpace(kMargin16).whc_SizeWH(kScaleWidth(48)).whc_CenterYToView(0, rihgtbTn);
        avi.layer.cornerRadius = kScaleWidth(24);
        avi.layer.masksToBounds = true;
        
        UILabel *toplab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
        [self.scrView addSubview:toplab1];
        toplab1.whc_CenterYToView(0, avi).whc_LeftSpaceToView(8, avi);
        
        UIView *line = [UIView new];
        line.backgroundColor = kLineColor;
        [self.scrView addSubview:line];
        line.whc_LeftSpace(kMargin16).whc_Width(kWidth - kMargin16).whc_Height(1).whc_TopSpaceToView(kScaleWidth(20), rihgtbTn);

        [avi qyFunc_setImageWithUrl:model.user_avatar];
        toplab1.text = model.user_nickname;

        
        top += kScaleWidth(28 + 44);
    }
    
    if (!haveSeat) {
        [self viewWithTag:8975438543].hidden = false;
    }else{
        [self viewWithTag:8975438543].hidden = true;
    }

    self.scrView.contentSize = CGSizeMake(kWidth, top);
}


- (void)touchRight:(UIButton *)sender {
    NSInteger index = sender.tag - 100;
    if (index < self.seatArr.count) {
        if (self.clickUser) {
            self.clickUser(index);
        }
    }
}


@end
