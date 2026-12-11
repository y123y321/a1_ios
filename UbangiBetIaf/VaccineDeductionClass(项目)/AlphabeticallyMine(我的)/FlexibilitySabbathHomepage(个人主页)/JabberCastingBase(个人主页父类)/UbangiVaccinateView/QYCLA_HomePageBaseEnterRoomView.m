
#import "QYCLA_HomePageBaseEnterRoomView.h"
#import "QYCLA_HomePageBaseModel.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_GradientView.h"
#import "QYCLA_YZEUIKit.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_HomePageBaseEnterRoomView ()

@property (nonatomic, strong) QYCLA_HomePageBaseModel *qyParm_baseModel;

@property(nonatomic, weak) QYCLA_BUserImageView *qyParm_roomImg;
@property(nonatomic, weak) UILabel *qyParm_nameLab;
@property(nonatomic, weak) UILabel *roomNameLab;
@end

@implementation QYCLA_HomePageBaseEnterRoomView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_enterRoom)]];
   
    QYCLA_GradientView *bgview = [[QYCLA_GradientView alloc]initWithFrame:CGRectMake(0, 0, kScaleWidth(343), kScaleWidth(72))];
    [self addSubview:bgview];
    bgview.qyParm_gradientType = YZEGradientTypeLeftToRight;
    bgview.qyParm_gradientColorArrays = @[kColor(0xFF97C4),kColor(0xCC8FFF)];
    [bgview qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];

    QYCLA_BUserImageView *qyParm_roomImg = [[QYCLA_BUserImageView alloc]init];
    qyParm_roomImg.contentMode = UIViewContentModeScaleAspectFill;

    self.qyParm_roomImg = qyParm_roomImg;
    [self addSubview:qyParm_roomImg];
    
    qyParm_roomImg.whc_LeftSpace(kScaleWidth(16)).whc_TopSpace(kScaleWidth(12)).whc_Size(kScaleWidth(48), kScaleWidth(48));
    [qyParm_roomImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];

    UILabel *lab = [UILabel new];
    lab.textColor = kWhiteColor;
    lab.font = kGlobelMediumFont(12);
    [self addSubview:lab];
    lab.text = @"正在派对房";
    self.qyParm_nameLab = lab;
    
    SDAnimatedImageView *qyParm_voiceImageView = [[SDAnimatedImageView alloc] init];
    [qyParm_voiceImageView setImage:[SDAnimatedImage imageNamed:[kHMD("home_roomtype_bg")qyFunc_AppendGif]]];


    [self addSubview:qyParm_voiceImageView];

    UILabel *lab2 = [UILabel new];
    lab2.textColor = kWhiteColor;
    lab2.font = kGlobelMediumFont(12);
    [self addSubview:lab2];
    lab2.text = @"正在房间";
    self.roomNameLab = lab2;
    
    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("homepage_inroom"))];

    [self addSubview:img];
    UIImageView *img2 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("live_icon_right"))];

    [self addSubview:img2];

    img2.whc_RightSpace(kMargin16).whc_CenterYToView(0, qyParm_roomImg).whc_Size(kScaleWidth(8), kScaleWidth(14));
    img.whc_RightSpaceToView(kScaleWidth(12), img2).whc_CenterYToView(0, img2);

    lab.whc_LeftSpaceToView(kScaleWidth(12), qyParm_roomImg).whc_TopSpaceEqualView(qyParm_roomImg).whc_Height(kScaleWidth(22));
    lab2.whc_BottomSpaceEqualView(qyParm_roomImg).whc_LeftSpaceEqualView(lab).whc_RightSpaceToView(3, img).whc_Height(kScaleWidth(22));
    qyParm_voiceImageView.whc_LeftSpaceToView(7, lab).whc_CenterYToView(0, lab).whc_Size(kScaleWidth(10), kScaleWidth(6));


}


- (void)qyFunc_setViewDataWithModel:(QYCLA_HomePageBaseModel *)qyParm_baseModel {
    
    self.qyParm_baseModel = qyParm_baseModel;
    
    if ([qyParm_baseModel.room_type isEqualToString:kHMD("music_game")]) {

        self.qyParm_nameLab.text = @"正在歌唱房";
        [self.qyParm_roomImg setImage:kIMAGEMake(kHMD("music_cover_bg_icon"))];
        [self.roomNameLab setText:qyParm_baseModel.text];
    } else if ([qyParm_baseModel.room_type isEqualToString:kHMD("music_team")]) {

        self.qyParm_nameLab.text = @"正在组队房";
        [self.qyParm_roomImg setImage:kIMAGEMake(kHMD("music_cover_bg_icon"))];
        [self.roomNameLab setText:qyParm_baseModel.text];
    }else{
        [self.qyParm_roomImg qyFunc_setImageWithUrl:qyParm_baseModel.user_enter_room.room_cover];
        [self.roomNameLab setText:kstrForMat(@"", qyParm_baseModel.user_enter_room.room_name)];



    }
}

- (void)qyFunc_enterRoom {
    
    NSString *room_id = self.qyParm_baseModel.user_enter_room.room_id;
    
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:self.qyParm_baseModel.user_id room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




        
    }];
}

- (void)qyFunc_deallocView {
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    
    

}

@end
