
#import "QYCLA_LiveRoomTopicDetailView.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_VoiceRoomBaseModel.h"
#import "QYCLA_CustomButton.h"

@interface QYCLA_LiveRoomTopicDetailView()
@property(nonatomic, assign) BOOL qyParm_isAdmin;
@property(nonatomic, strong) NSString *roomId;

@property(nonatomic, strong) UIImageView *userIcon;
@property(nonatomic, strong) UILabel *qyParm_titleLab;
@property(nonatomic, strong) UILabel *qyParm_contentLab;
@property(nonatomic, strong) QYCLA_CustomButton *qyParm_countBtn;
@property(nonatomic, strong) UIButton *qyParm_closeBtn;
@end

@implementation QYCLA_LiveRoomTopicDetailView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupView];
        self.backgroundColor = kColor(0xD9F7FF);
        self.height = 0;
        self.hidden = true;
    }
    return self;
}


- (void)setupView {
    UIColor *colorb = kRGBColor(0x000000, 0.1);
    QYCLA_BUserImageView *userIcon = [QYCLA_BUserImageView new];
    userIcon.contentMode = UIViewContentModeScaleAspectFill;

    [self addSubview:userIcon];
    self.userIcon = userIcon;
    userIcon.whc_LeftSpace(kMargin15).whc_TopSpace(kScaleWidth(9)).whc_Size(kScaleWidth(24), kScaleWidth(24));
    
    UIButton *but = [UIButton new];
    [but setTitle:@"关闭" forState:UIControlStateNormal];
    [but setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    [but.titleLabel setFont:kGlobelRegularFont(12)];
    kCornerViewBorderRadius(but, kScaleWidth(12), 1, colorb);
    self.qyParm_closeBtn = but;
    [self addSubview:but];
    but.whc_RightSpace(8).whc_CenterYToView(0, userIcon).whc_Size(kScaleWidth(64), kScaleWidth(24));
    [but addTarget:self action:@selector(closeClick) forControlEvents:UIControlEventTouchUpInside];

    UILabel *lab1 = [UILabel new];
    lab1.text = @"想跟大家聊聊";
    lab1.font = kGlobelRegularFont(12);
    lab1.textColor = kTitleColor222;
    [self addSubview:lab1];
    lab1.whc_LeftSpaceToView(5, userIcon).whc_CenterYToView(0, userIcon);
    
    UILabel *lab2 = [UILabel new];
    lab2.font = kGlobelMediumFont(12);
    lab2.textColor = kTitleColor222;
    [self addSubview:lab2];
    lab2.whc_LeftSpaceToView(3, lab1).whc_CenterYToView(0, userIcon).whc_RightSpaceToView(0, but);
    self.qyParm_titleLab = lab2;
    
    
    UILabel *line1 = [UILabel new];
    line1.backgroundColor = colorb;
    [self addSubview:line1];
    line1.whc_TopSpace(kScaleWidth(40)).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(1);
    
    
    
    
    UILabel *line2 = [UILabel new];
    line2.backgroundColor = colorb;
    [self addSubview:line2];
    line2.whc_TopSpace(kScaleWidth(66)).whc_RightSpace(kScaleWidth(75)).whc_Height(kScaleWidth(40)).whc_Width(1);


    UILabel *lab3 = [UILabel new];
    lab3.numberOfLines = 0;
    lab3.font = kGlobelMediumFont(14);
    lab3.textColor = kTitleColor222;
    [self addSubview:lab3];
    lab3.whc_LeftSpace(20).whc_TopSpaceToView(5, line1).whc_RightSpaceToView(20, line2).whc_BottomSpace(5);
    self.qyParm_contentLab = lab3;
    
    
    QYCLA_CustomButton *but2 = [QYCLA_CustomButton new];
    but2.qyParm_customType = YZECustomTypeTitleBottomImageTopCenter;
    [but2 setImage:kIMAGEMake(kHMD("room_live_topic_next_icon")) forState:UIControlStateNormal];

    [but2.titleLabel setFont:kGlobelRegularFont(9)];
    [but2 setTitleColor:kTitleColor666 forState:UIControlStateNormal];
    [self addSubview:but2];
    self.qyParm_countBtn = but2;
    but2.whc_RightSpace(0).whc_LeftSpaceToView(0, line2).whc_CenterYToView(0, line2);
    [but2 addTarget:self action:@selector(nextClick) forControlEvents:UIControlEventTouchUpInside];
}


- (void)roomSetAdmin:(BOOL)qyParm_isAdmin WithRoomId:(NSString *)roomId{
    self.qyParm_isAdmin = qyParm_isAdmin;
    self.roomId = roomId;
    if (qyParm_isAdmin) {
        [self.qyParm_countBtn setImage:kIMAGEMake(kHMD("room_live_topic_next_icon")) forState:UIControlStateNormal];

        self.qyParm_closeBtn.hidden = false;
    }else{
        self.qyParm_closeBtn.hidden = true;
        [self.qyParm_countBtn setImage:[UIImage new] forState:UIControlStateNormal];
    }
}

- (void)roomSetWaitCount:(NSString *)count{
    [self.qyParm_countBtn setTitle:[NSString stringWithFormat:@"%@条待聊",count] forState:UIControlStateNormal];
}

- (void)roomSetDataModel1:(YZERoomTopicModel *)model{
    if ([model.room_topic_status isEqualToString:@"Y"]) {

        self.height = kScaleWidth(130);
        self.hidden = false;
        
        [self.qyParm_countBtn setTitle:[NSString stringWithFormat:@"%@条待聊",model.wait_chat_count] forState:UIControlStateNormal];
        [self.userIcon qyFunc_setImageWithUrl:model.user.user_avatar];
        YZERoomTopicDetailModel *deta =  model.topic;
        [self.qyParm_titleLab setText:kstrForMat(@"#", deta.room_topic_category_title)];



        [self.qyParm_contentLab setText:deta.room_topic_content];
    }else{
        self.height = 0;
        self.hidden = true;
    }
}


- (void)nextClick {
    if (self.qyParm_isAdmin) {
        [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/switchNextRoomTopic") pamameters:@{@"room_id":self.roomId} qySucHandler:^(id  _Nonnull responseObject) {


        } qyFiaHandler:^(NSError * _Nonnull error) {
        } showLoading:true];
    }
}

- (void)closeClick {
    if (self.qyParm_isAdmin) {
        [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/closeRoomTopic") pamameters:@{@"room_id":self.roomId} qySucHandler:^(id  _Nonnull responseObject) {


            self.height = 0;
            self.hidden = true;
        } qyFiaHandler:^(NSError * _Nonnull error) {
        } showLoading:true];
    }
}

- (void)layoutSubviews{
    [super layoutSubviews];
    [self qyFunc_cornerAllCornersWithCornerRadius:6];
    [self.userIcon qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
}








@end
