
#import "QYCLA_PartyGameDetailView.h"

#import "WHC_AutoLayout.h"
#import "QYCLA_PartyGameModel.h"


@interface QYCLA_PartyGameDetailView ()<UIGestureRecognizerDelegate>

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UITextView *titleLabel2;

@property (nonatomic, weak) UIButton *qyParm_addBtn;
@end


@implementation QYCLA_PartyGameDetailView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self qyFunc_addGesture];
        [self qyFunc_setUpView];
        [self qyFunc_showView];
    }
    return self;
}

- (void)qyFunc_addGesture {
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

-(BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    if ([touch.view isDescendantOfView:self.containerView]) {
        return NO;
    }
    return YES;
}


- (void)qyFunc_setUpView {
    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width;
    CGFloat containerViewH = kScaleWidth(290) + kSafeAreaBottomHeight;
    CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    UIView *containerView = [[UIView alloc] init];
    containerView.frame = containerViewF;
    containerView.backgroundColor = [UIColor clearColor];
    [self addSubview:containerView];
    self.containerView = containerView;
    
    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("room_show_game_listbg"))];

    [containerView addSubview:img];
    img.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(280)+kSafeAreaBottomHeight);
    MJWeakSelf
    UIButton *backbut = [UIButton buttonWithType:UIButtonTypeCustom];
    [containerView addSubview:backbut];
    [backbut setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("back_white")] forState:UIControlStateNormal];

    [backbut addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf qyFunc_hideView];
    }];
    
    backbut.whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16 *2 + 5);
    
    UILabel *lab1 = [UILabel new];
    lab1.font = kGlobelRegularFont(16);
    lab1.textColor = [UIColor whiteColor];
    [containerView addSubview:lab1];
    self.titleLabel = lab1;
    lab1.whc_CenterX(0).whc_CenterYToView(0, backbut);
    
    UITextView *lab2 = [UITextView new];
    lab2.backgroundColor = [UIColor clearColor];
    lab2.font = kGlobelRegularFont(14);
    lab2.textColor = [UIColor whiteColor];
    lab2.editable = false;
    [containerView addSubview:lab2];
    self.titleLabel2 = lab2;
    lab2.whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_TopSpaceToView(kMargin16, lab1).whc_BottomSpace(30);

    
    UIButton *but = [UIButton new];
    [but.titleLabel setFont:kGlobelRegularFont(12)];
    [but setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [but setTitle:@"我要玩这个" forState:UIControlStateNormal];
    [but setBackgroundColor:kThemeColor];
    [containerView addSubview:but];
    but.whc_Size(kScaleWidth(164), kScaleWidth(34)).whc_CenterX(0).whc_BottomSpace(5);
    kCornerViewBorderRadius(but, kScaleWidth(17), 0, [UIColor clearColor]);
    self.qyParm_addBtn = but;
    
    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/sendIWantToPlay") pamameters:@{@"room_id":self.roomId,kHMD("game_id"):self.gameId} qySucHandler:^(id  _Nonnull responseObject) {


            [weakSelf qyFunc_hideView];
            [QYCLA_MGJRouter openURL:kHMD("yze_/voiceRoomGame/touchMyPlay")];


        } qyFiaHandler:^(NSError * _Nonnull error) {
        } showLoading:true];
    }];
}

- (void)setDataText:(NSString *)title :(NSString *)content{
    self.titleLabel.text = title;
    self.titleLabel2.text = content;
}


- (void)qyFunc_showView {
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
    }];
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.height;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    
}


@end
