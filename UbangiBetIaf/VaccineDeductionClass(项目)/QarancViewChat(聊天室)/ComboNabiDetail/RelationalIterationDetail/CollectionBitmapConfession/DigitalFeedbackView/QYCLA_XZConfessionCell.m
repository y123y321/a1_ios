
#import "QYCLA_XZConfessionCell.h"
#import "QYCLA_XZLevelLabelView.h"
#import "QYCLA_ConfessionModel.h"
#import "QYCLA_AvatarView.h"
#import "UIView+ZHNFirework.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_XZConfessionCell ()

@property (strong, nonatomic) QYCLA_AvatarView *qyParm_leftImgBtn;
@property (strong, nonatomic) UILabel *qyParm_leftNickLabel;

@property (strong, nonatomic) QYCLA_AvatarView *qyParm_rigthImgBtn;
@property (strong, nonatomic) UILabel *qyParm_rigthNickLabel;

@property (strong, nonatomic) UIImageView *centerImgView;

@property (strong, nonatomic) UILabel *qyParm_timeLabel;

@property (strong, nonatomic) UILabel *qyParm_contenLabel;

@property (strong, nonatomic) UIButton *qyParm_commentBtn;

@property (strong, nonatomic) UIButton *qyParm_likeBtn;


@end

@implementation QYCLA_XZConfessionCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self setupUI];
        self.backgroundColor = [UIColor clearColor];
    }
    return self;
}

- (void)setupUI {
    
    float margin = kScaleWidth(16);
    
    
    UIView *contentView = [[UIView alloc] init];
    [self.contentView addSubview:contentView];
    
    [contentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.contentView);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(343), kScaleWidth(129)));
    }];
    
    UIImageView *qyParm_bgImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("bbimg_bg")]];

    [contentView addSubview:qyParm_bgImgView];
    
    [qyParm_bgImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(contentView);
    }];
    
    
    self.centerImgView = [[UIImageView alloc] init];
    [contentView addSubview:self.centerImgView];
    
    float qyParm_lwWH = kScaleWidth(60);
    [self.centerImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(contentView);
        make.top.offset(kScaleWidth(26));
        make.size.mas_equalTo(CGSizeMake(qyParm_lwWH, qyParm_lwWH));
    }];
    
    self.qyParm_timeLabel = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(10)];
    [contentView addSubview:self.qyParm_timeLabel];
    
    self.qyParm_timeLabel.whc_LeftSpace(8).whc_TopSpace(6);
    
    
    self.qyParm_leftImgBtn = [[QYCLA_AvatarView alloc] init];
    self.qyParm_leftImgBtn.userInteractionEnabled = YES;
    [self.qyParm_leftImgBtn addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyParm_tapAction:)]];
    [contentView addSubview:self.qyParm_leftImgBtn];
    
    float qyParm_iconWH = kScaleWidth(65);
    [self.qyParm_leftImgBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.centerImgView);
        make.size.mas_equalTo(CGSizeMake(qyParm_iconWH, qyParm_iconWH));
    }];
    
    self.qyParm_leftNickLabel = [[UILabel alloc] init];
    
    self.qyParm_leftNickLabel.textColor = kTitleColor222;
    self.qyParm_leftNickLabel.font = kGlobelRegularFont(12);
    [contentView addSubview:self.qyParm_leftNickLabel];
    
    [self.qyParm_leftNickLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.qyParm_leftImgBtn);
        make.top.equalTo(self.qyParm_leftImgBtn.mas_bottom).offset(kScaleWidth(3));
    }];
    
    
    
    
    self.qyParm_rigthImgBtn = [[QYCLA_AvatarView alloc] init];
    self.qyParm_rigthImgBtn.userInteractionEnabled = YES;
    [self.qyParm_rigthImgBtn addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyParm_tapAction:)]];
    [contentView addSubview:self.qyParm_rigthImgBtn];
    
    [self.qyParm_rigthImgBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.centerImgView);
        make.size.mas_equalTo(CGSizeMake(qyParm_iconWH, qyParm_iconWH));
    }];
    
    self.qyParm_rigthNickLabel = [[UILabel alloc] init];
    
    self.qyParm_rigthNickLabel.textColor = kTitleColor222;
    self.qyParm_rigthNickLabel.font = kGlobelRegularFont(12);
    [contentView addSubview:self.qyParm_rigthNickLabel];
    
    [self.qyParm_rigthNickLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.qyParm_rigthImgBtn);
        make.top.equalTo(self.qyParm_rigthImgBtn.mas_bottom).offset(kScaleWidth(3));
    }];
    
    
    self.qyParm_contenLabel = [[UILabel alloc] init];
    self.qyParm_contenLabel.textAlignment = NSTextAlignmentCenter;
    self.qyParm_contenLabel.textColor = kTitleColor222;
    self.qyParm_contenLabel.font = kGlobelRegularFont(14);
    [contentView addSubview:self.qyParm_contenLabel];
    
    self.qyParm_contenLabel.whc_LeftSpace(kScaleWidth(25)).whc_RightSpace(kScaleWidth(25)).whc_BottomSpace(kScaleWidth(16));
    

    
    NSArray<NSString *> *leftImgName = @[kHMD("timeline_comment"),kHMD("timeline_praise_no")];

    
    UIButton *button = [UIButton new];
    [button setImage:[QYCLA_Image qyFunc_imageNamed:leftImgName[1]] forState:(UIControlStateNormal)];
    [button setImage:[[QYCLA_Image qyFunc_imageNamed:kHMD("timeline_praise_yes")] kkkimageWithTintColor:kColor(0xCC96FF)] forState:UIControlStateSelected];
    [button addTarget:self action:@selector(buttonClick:) forControlEvents:(UIControlEventTouchUpInside)];
    self.qyParm_likeBtn = button;


    [contentView addSubview:button];
    button.whc_SizeWH(kScaleWidth(24)).whc_RightSpace(8).whc_TopSpace(8);

    
    UIImageView *xin1 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("giftheadrank_left_xin"))];
    [self.contentView addSubview:xin1];
    UIImageView *xin2 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("giftheadrank_right_xin"))];
    [self.contentView addSubview:xin2];
    
    CGFloat space = kScaleWidth(13);

    xin1.whc_RightSpaceToView(space, self.centerImgView).whc_CenterYToView(0, self.centerImgView);
    xin2.whc_LeftSpaceToView(space, self.centerImgView).whc_CenterYToView(0, self.centerImgView);
    self.qyParm_leftImgBtn.whc_RightSpaceToView(kScaleWidth(7), xin1);
    self.qyParm_rigthImgBtn.whc_LeftSpaceToView(kScaleWidth(7), xin2);

}


- (void)setModel:(QYCLA_ConfessionModel *)model {
    _model = model;
  
    [_qyParm_leftImgBtn qyFunc_setViewDataWithAvatarUrl:model.user_avatar decorationUrl:model.user_frame_source];




    
    [_qyParm_rigthImgBtn qyFunc_setViewDataWithAvatarUrl:model.get_user_avatar decorationUrl:model.get_user_frame_source];




    
    [self.centerImgView qyFunc_setImageWithUrl:model.love_wall_gift_logo];
    _qyParm_timeLabel.text = [model.love_wall_create_time qyFunc_returnChatDateFromTimeStamp];
    [_qyParm_likeBtn setTitle:kstrForMat(@" ", model.love_wall_like_number) forState:(UIControlStateNormal)];



    NSMutableAttributedString *attr1 = [QYCLA_YZEGlobalTool qyFunc_markString:[model.user_nickname qyFunc_returnMaxLengthStr:5] color:kTitleColor222 font:kGlobelRegularFont(12)];
    [attr1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"对" color:kPinkColor font:kGlobelRegularFont(12)]];
    
    NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:[model.get_user_nickname qyFunc_returnMaxLengthStr:5] color:kTitleColor222 font:kGlobelRegularFont(12)];
    [attr appendAttributedString: [QYCLA_YZEGlobalTool qyFunc_markString:@"表白：" color:kPinkColor font:kGlobelRegularFont(12)]];
    [attr1 appendAttributedString:attr];
    
    [attr1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:model.love_wall_content color:kTitleColor222 font:kGlobelRegularFont(12)]];
    
    _qyParm_contenLabel.attributedText = attr1;

    
    
    
    self.qyParm_likeBtn.selected = [model.my_like_flg isEqualToString:@"Y"] ? YES : NO;




}

- (void)qyParm_tapAction:(UITapGestureRecognizer *)tap {
    
    if (_qyParm_iconUserAction) {
        _qyParm_iconUserAction([tap.view isEqual:self.qyParm_rigthImgBtn] ? self.model.get_user_id : self.model.user_id);
    }
}


- (void)buttonClick:(UIButton *)sender {
    
    QYCLA_ConfessionModel *commentsModel = self.model;
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("love_wall_id")] = commentsModel.love_wall_id;

    parameters[kHMD("add_flg")] = [commentsModel.my_like_flg isEqualToString:@"Y"] ? @"N" : @"Y";




   
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/lovewall/like") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSInteger count = [commentsModel.love_wall_like_number integerValue];
        
        if ([commentsModel.my_like_flg isEqualToString:@"Y"]) {




            count--;
            commentsModel.my_like_flg = @"N";




        } else {
            count++;
            commentsModel.my_like_flg = @"Y";




        }
        
        commentsModel.love_wall_like_number = @(count).stringValue;
        
        self.qyParm_likeBtn.selected = [commentsModel.my_like_flg isEqualToString:@"Y"] ? YES : NO;




        [self.qyParm_likeBtn setTitle:kstrForMat(@" ", commentsModel.love_wall_like_number) forState:(UIControlStateNormal)];




        if (self.qyParm_likeBtn.selected) {
            [self.qyParm_likeBtn qyFunc_fireInTheHole];
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
    
    

}

@end
