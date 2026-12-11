
#import "QYCLA_WQWMainPartyCell.h"

#import "QYCLA_AmplitudeView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_HomeCategoryModel.h"


@interface QYCLA_WQWMainPartyCell()

@property(nonatomic, weak) UIView *qyParm_bgView;

@property(nonatomic, weak) QYCLA_BUserImageView *roomCoverImg;
@property(nonatomic, weak) UIImageView *qyParm_lockImageView;
@property(nonatomic, weak) UIImageView *qyParm_categoryBtn;

@property(nonatomic, weak) UILabel *qyParm_nameLab;
@property(nonatomic, weak) UILabel *qyParm_countLab;
@property(nonatomic, weak) UILabel *qyParm_IdLab;
@property(nonatomic, weak) UIView *qyParm_seatView;

@property(nonatomic, strong) SDAnimatedImageView *qyParm_pk_ImgView;
@property(nonatomic, strong) SDAnimatedImageView *qyParm_fireIconImg;

@property(nonatomic,strong) NSMutableArray<QYCLA_BUserImageView *> *qyParm_imgLayerArr;

@property(nonatomic, strong) UIImageView *topImg;

@property(nonatomic, strong) UIImageView *qyParm_rankImg;

@end

@implementation QYCLA_WQWMainPartyCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self setupView];
    }
    return self;
}

- (void)setupView {
    UIView *qyParm_bgView = [UIView new];
    self.qyParm_bgView = qyParm_bgView;
    [self addSubview:qyParm_bgView];
    [qyParm_bgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(12));
        make.right.offset(-kScaleWidth(12));
        make.top.offset(kScaleWidth(5));
        make.bottom.offset(-kScaleWidth(5));
    }];
    
    qyParm_bgView.layer.backgroundColor = kWhiteColor.CGColor;
    qyParm_bgView.layer.cornerRadius = kScaleWidth(9);
    qyParm_bgView.layer.masksToBounds = true;

    
    QYCLA_BUserImageView *qyParm_userImg = [[QYCLA_BUserImageView alloc] init];
    qyParm_userImg.contentMode = UIViewContentModeScaleToFill;
    [qyParm_bgView addSubview:qyParm_userImg];
    self.roomCoverImg = qyParm_userImg;

    UIImageView *qyParm_lockImageView = [[UIImageView alloc] init];
    qyParm_lockImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("voice_room_home_lock_icon")];

    [qyParm_bgView addSubview:qyParm_lockImageView];
    self.qyParm_lockImageView = qyParm_lockImageView;

    [qyParm_userImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.offset(kScaleWidth(80));
        make.centerY.offset(0);
        make.left.offset(kScaleWidth(10));
    }];

    kCornerViewBorderRadius(qyParm_userImg, kScaleWidth(8), 0, UIColor.clearColor);
    [qyParm_lockImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(qyParm_userImg);
    }];
    
    SDAnimatedImageView *qyParm_pk_ImgView = [[SDAnimatedImageView alloc]initWithImage:[SDAnimatedImage imageNamed:[kHMD("host_pkAnation")qyFunc_AppendGif]]];

    [qyParm_bgView addSubview:qyParm_pk_ImgView];
    self.qyParm_pk_ImgView = qyParm_pk_ImgView;
    qyParm_pk_ImgView.hidden = true;

    UILabel *qyParm_nameLab = [UILabel new];
    qyParm_nameLab.textColor = kTitleColor222;
    qyParm_nameLab.font = kGlobelMediumFont(14);
    self.qyParm_nameLab = qyParm_nameLab;
    [qyParm_bgView addSubview:qyParm_nameLab];

    
    UIImageView *qyParm_rankImg = [UIImageView new];
    qyParm_rankImg.contentMode = UIViewContentModeScaleAspectFill;
    [qyParm_bgView addSubview:qyParm_rankImg];
    [qyParm_rankImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(0);
        make.top.offset(0);
        make.width.offset(kScaleWidth(70));
        make.height.offset(kScaleWidth(24));
    }];
    self.qyParm_rankImg = qyParm_rankImg;
    self.qyParm_rankImg.hidden = true;
    
    
    UIImageView *topImg = [UIImageView new];
    topImg.contentMode = UIViewContentModeScaleAspectFill;
    [qyParm_bgView addSubview:topImg];
    
    [topImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(0);
        make.top.offset(0);
        make.width.offset(0);
        make.height.offset(kScaleWidth(18));
    }];
    self.topImg = topImg;

    [qyParm_nameLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_userImg.mas_right).offset(kScaleWidth(10));
        make.top.equalTo(qyParm_userImg).offset(kScaleWidth(8));
        make.right.equalTo(topImg.mas_left).offset(-kScaleWidth(4));
    }];

    UIImageView *but = [UIImageView new];
    but.contentMode = UIViewContentModeScaleAspectFill;
    self.qyParm_categoryBtn = but;
    [qyParm_bgView addSubview:but];
    [but mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.offset(kScaleWidth(43));
        make.height.offset(kScaleWidth(14));
        make.left.equalTo(qyParm_nameLab);
        make.top.equalTo(qyParm_nameLab.mas_bottom).offset(kScaleWidth(5));
    }];
    
    UILabel *qyParm_IdLab = [UILabel new];
    qyParm_IdLab.textColor = kColor(0x9294AB);
    qyParm_IdLab.font = kGlobelRegularFont(11);
    self.qyParm_IdLab = qyParm_IdLab;
    [qyParm_bgView addSubview:qyParm_IdLab];
    
    [qyParm_IdLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(but.mas_right).offset(kScaleWidth(5));
        make.centerY.equalTo(but);
        make.height.offset(kScaleWidth(14));
    }];
    
    UIView *qyParm_seatView = [UIView new];
    CGFloat left = 0;
    for (int i = 0; i<6; i++) {
     
        
        
        QYCLA_BUserImageView *userImg = [QYCLA_BUserImageView new];
        userImg.contentMode = UIViewContentModeScaleAspectFill;
        [userImg setImage:[UIImage imageNamed:@"home_seat_icon"]];
        userImg.layer.masksToBounds = true;
        
        
        CGFloat imgW = kScaleWidth(20);
        if (i== 0) {
            imgW = kScaleWidth(28);
            UIView *firstView = [[UIView alloc] init];
            firstView.layer.masksToBounds = true;
            firstView.layer.borderWidth = kScaleWidth(0.5);
            firstView.layer.borderColor = kColor(0x2879FF).CGColor;
            firstView.layer.cornerRadius = imgW/2;

            [qyParm_seatView addSubview:firstView];
            [firstView addSubview:userImg];
            
            userImg.layer.borderColor = kWhiteColor.CGColor;
            userImg.layer.borderWidth = kScaleWidth(2);
            userImg.layer.cornerRadius = imgW/2;

            [firstView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.centerY.offset(0);
                make.width.height.offset(imgW);
                make.left.offset(left);
            }];
            
            [userImg mas_makeConstraints:^(MASConstraintMaker *make) {
                make.center.offset(0);
                make.width.height.offset(imgW);
            }];
            
        }else {
            if (i == 1){
                left = kScaleWidth(36);
            }else{
                left += kScaleWidth(14);
            }
            
            [qyParm_seatView addSubview:userImg];
            userImg.layer.borderColor = kWhiteColor.CGColor;
            userImg.layer.borderWidth = kScaleWidth(1);
            userImg.layer.cornerRadius = imgW/2;
            [userImg mas_makeConstraints:^(MASConstraintMaker *make) {
                make.centerY.offset(0);
                make.width.height.offset(imgW);
                make.left.offset(left);
            }];
            
        }
        
      
        [self.qyParm_imgLayerArr addObject:userImg];
    }
    [qyParm_bgView addSubview:qyParm_seatView];
    self.qyParm_seatView = qyParm_seatView;
    
    [qyParm_seatView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(but);
        make.top.equalTo(but.mas_bottom).offset(kScaleWidth(5));
        make.height.offset(kScaleWidth(28));
        make.width.offset(left);
    }];
    
    SDAnimatedImageView *img = [[SDAnimatedImageView alloc]initWithImage:[UIImage imageNamed:@"home_party_hot_icon"]];
    [qyParm_bgView addSubview:img];
    self.qyParm_fireIconImg = img;
    
    UILabel *qyParm_countLab = [UILabel new];
    qyParm_countLab.textColor = kTitleColor999;
    qyParm_countLab.font = kGlobelDINABoldFont(12);
    self.qyParm_countLab = qyParm_countLab;
    [qyParm_bgView addSubview:qyParm_countLab];

    [qyParm_countLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(12));
        make.bottom.equalTo(qyParm_seatView);
    }];
    
    [qyParm_pk_ImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(10));
        make.width.offset(kScaleWidth(40));
        make.height.offset(kScaleWidth(20));
        make.bottom.equalTo(qyParm_countLab.mas_top);
    }];
    
    [img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(qyParm_countLab);
        make.width.height.offset(kScaleWidth(12));
        make.right.equalTo(qyParm_countLab.mas_left).offset(-kScaleWidth(4));
    }];
}


- (void)setDataModel:(QYCLA_HomeCategoryModel *)model{
    
    self.qyParm_nameLab.text = model.room_name;
    self.qyParm_IdLab.text = [NSString stringWithFormat:@"ID %@",model.room_number];
    
    if (model.party_tag_bg.isNotBlank) {
        [self.qyParm_categoryBtn qyFunc_setImageWithUrl:model.party_tag_bg];
    }else{
        [self.qyParm_categoryBtn setImage:kIMAGEMake(kHMD("party_cat_tag"))];

    }

    self.qyParm_countLab.text = model.room_hot_value;

    self.qyParm_lockImageView.hidden = ![model.room_auth_flg isEqualToString:@"Y"];

    [self.roomCoverImg qyFunc_setImagePlaceWithUrl:model.room_cover];


    NSInteger maxCount = model.room_seat_list.count;
    
    
    [self.qyParm_imgLayerArr enumerateObjectsUsingBlock:^(QYCLA_BUserImageView * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        if (idx < maxCount) {
            
            NSString * url;
            if (idx == 0) {
                url = model.boss_avatar;
            }else{
                url = [model.room_seat_list ls_objectAtIndex:idx-1];
            }
            [obj sd_setImageWithURL:[NSURL URLWithString:url] placeholderImage:kUserImage options:SDWebImageLowPriority|SDWebImageDecodeFirstFrameOnly];
        }else{
            [obj setImage:[UIImage imageNamed:@"home_seat_icon"]];
        }
    }];
    self.qyParm_pk_ImgView.hidden = ![model.in_pk_flg isEqualToString:@"Y"];

    if (model.room_show_tag.isNotBlank && model.room_show_tag.length > 0) {
        
        [self.topImg mas_updateConstraints:^(MASConstraintMaker *make) {
            make.width.offset(kScaleWidth(70));
            make.height.offset(kScaleWidth(18));

        }];
        if ([model.room_show_tag hasPrefix:kHMD("http")]) {
            [self.topImg qyFunc_setImageWithUrl:model.room_show_tag];
        }else if ([model.room_show_tag hasPrefix:@"activity_room_first"] || [model.room_show_tag hasPrefix:@"activity_room_second"] || [model.room_show_tag hasPrefix:@"activity_room_third"]){
            
            [self.topImg mas_updateConstraints:^(MASConstraintMaker *make) {
                make.width.height.offset(kScaleWidth(44));
            }];
            [self.topImg setImage:kIMAGEMake([model.room_show_tag returnPkTitleImg])];
        }else{
            [self.topImg setImage:kIMAGEMake([model.room_show_tag returnPkTitleImg])];
        }
    }else{
        
        [self.topImg mas_updateConstraints:^(MASConstraintMaker *make) {
            make.width.height.offset(0);
        }];
    }
    
    if (model.room_tag_icon.isNotBlank && model.room_tag_icon.length > 0) {
        self.qyParm_rankImg.hidden = false;
        
        [self.qyParm_rankImg qyFunc_setImageWithUrl:model.room_tag_icon];

        if (model.room_show_tag.isNotBlank && model.room_show_tag.length > 0) {
            [self.qyParm_rankImg mas_updateConstraints:^(MASConstraintMaker *make) {
                make.top.equalTo(self.topImg.mas_bottom);
            }];
        }else{
            [self.qyParm_rankImg mas_updateConstraints:^(MASConstraintMaker *make) {
                make.top.equalTo(self.topImg.mas_bottom).offset(-kScaleWidth(23));
            }];
        }
    }else{
        self.qyParm_rankImg.hidden = true;
    }
    
}



-(void)layoutSubviews{
    [super layoutSubviews];

}

- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

- (NSMutableArray *)qyParm_imgLayerArr{
    if (!_qyParm_imgLayerArr) {
        _qyParm_imgLayerArr = [NSMutableArray array];
    }
    return _qyParm_imgLayerArr;
}


@end



@interface QYCLA_WQWRoomMorePartyCell()

@property(nonatomic, weak) UIView *qyParm_bgView;

@property(nonatomic, weak) QYCLA_BUserImageView *roomCoverImg;
@property(nonatomic, weak) UIImageView *qyParm_lockImageView;
@property(nonatomic, weak) UIImageView *qyParm_categoryBtn;
@property(nonatomic, weak) UILabel *qyParm_nameLab;
@property(nonatomic, weak) UIView *qyParm_seatView;


@property(nonatomic,strong) NSMutableArray<CALayer *> *qyParm_imgLayerArr;


@end

@implementation QYCLA_WQWRoomMorePartyCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self setupView];
    }
    return self;
}

- (void)setupView {
    UIView *qyParm_bgView = [UIView new];
    self.qyParm_bgView = qyParm_bgView;
    [self addSubview:qyParm_bgView];
    qyParm_bgView.whc_Size(kScaleWidth(260), kScaleWidth(72)).whc_Center(0, 0);
    
    qyParm_bgView.layer.backgroundColor = [UIColor colorWithRed:255/255.0 green:255/255.0 blue:255/255.0 alpha:0.12].CGColor;
    qyParm_bgView.layer.cornerRadius = 12;
  
    
    QYCLA_BUserImageView *qyParm_userImg = [[QYCLA_BUserImageView alloc] init];
    qyParm_userImg.contentMode = UIViewContentModeScaleAspectFill;

    [qyParm_bgView addSubview:qyParm_userImg];
    self.roomCoverImg = qyParm_userImg;

    UIImageView *qyParm_lockImageView = [[UIImageView alloc] init];
    qyParm_lockImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("voice_room_home_lock_icon")];

    [qyParm_bgView addSubview:qyParm_lockImageView];
    self.qyParm_lockImageView = qyParm_lockImageView;


    qyParm_userImg.whc_Size(kScaleWidth(56), kScaleWidth(56)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(8));
    
    qyParm_lockImageView.whc_SizeEqualView(qyParm_userImg).whc_CenterToView(CGPointZero, qyParm_userImg);
    

    
    UILabel *qyParm_nameLab = [UILabel new];
    qyParm_nameLab.textColor = kWhiteColor;
    qyParm_nameLab.font = kGlobelMediumFont(12);
    self.qyParm_nameLab = qyParm_nameLab;
    [qyParm_bgView addSubview:qyParm_nameLab];


    
    
    UIImageView *but = [UIImageView new];
    self.qyParm_categoryBtn = but;
    [qyParm_bgView addSubview:but];
    but.whc_Size(kScaleWidth(34), kScaleWidth(18)).whc_LeftSpaceToView(kScaleWidth(12), qyParm_userImg).whc_BottomSpaceEqualViewOffset(qyParm_userImg, 5);
        
    
    qyParm_nameLab.whc_LeftSpaceEqualView(but).whc_TopSpaceEqualViewOffset(qyParm_userImg, 5).whc_RightSpace(5);

    


    
    UIView *qyParm_seatView = [UIView new];
    CGFloat left = 2;
    for (int i = 0; i<5; i++) {
        
        CALayer *Mylayer = [CALayer new];
        Mylayer.frame = CGRectMake(left, 0, kScaleWidth(20), kScaleWidth(20));
        Mylayer.hidden = true;
        [self.qyParm_imgLayerArr addObject:Mylayer];
        [qyParm_seatView.layer addSublayer:Mylayer];

        Mylayer.borderWidth = 1;
        Mylayer.borderColor = kWhiteColor.CGColor;
        Mylayer.cornerRadius = kScaleWidth(10);
        Mylayer.masksToBounds = true;

        
        left += kScaleWidth(17);
    }
    [qyParm_bgView addSubview:qyParm_seatView];
    self.qyParm_seatView = qyParm_seatView;
    qyParm_seatView.whc_LeftSpaceToView(4, but).whc_CenterYToView(0, but).whc_Width(left).whc_Height(kScaleWidth(20));
    [self.roomCoverImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
}


- (void)setDataModel:(QYCLA_HomeCategoryModel *)model{
    
    self.qyParm_nameLab.text = model.room_name;
    
    NSString *room_category = [model.room_category qyFunc_returnTypeWithCategoryType];

    if (model.party_tag_bg.isNotBlank) {
        [self.qyParm_categoryBtn qyFunc_setImageWithUrl:model.party_tag_bg];
    }else{
        [self.qyParm_categoryBtn setImage:kIMAGEMake(kHMD("party_cat_tag"))];

    }


    self.qyParm_lockImageView.hidden = ![model.room_auth_flg isEqualToString:@"Y"];

    [self.roomCoverImg qyFunc_setImageWithUrl:model.room_cover];


    
    [self.qyParm_imgLayerArr enumerateObjectsUsingBlock:^(CALayer * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        obj.hidden = true;
    }];


    NSInteger maxCount = model.room_seat_list.count ;
    
    __block CGFloat x = 0;
    MJWeakSelf
    [self.qyParm_imgLayerArr enumerateObjectsUsingBlock:^(CALayer * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (idx < maxCount) {
            x += kScaleWidth(20);

            obj.hidden = false;
            NSString *url = model.room_seat_list[idx];
            if ([url containsString:IMAGE_CDN_PATH]) {
                url = [NSString stringWithFormat:@"%@?imageMogr2/strip/size-limit/50k!",url];
            }

            [[YYWebImageManager sharedManager]requestImageWithURL:[NSURL URLWithString:url] options:YYWebImageOptionIgnoreAnimatedImage | YYWebImageOptionIgnoreImageDecoding progress:^(NSInteger receivedSize, NSInteger expectedSize) {
            } transform:nil completion:^(UIImage * _Nullable image, NSURL * _Nonnull url, YYWebImageFromType from, YYWebImageStage stage, NSError * _Nullable error) {
                [[NSOperationQueue mainQueue] addOperationWithBlock:^{
                    obj.contents=(id)image.CGImage;
                }];
            }];

        }else{
            *stop = true;
        }
    }];

}



-(void)layoutSubviews{
    [super layoutSubviews];

}

- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

- (NSMutableArray<CALayer *> *)qyParm_imgLayerArr{
    if (!_qyParm_imgLayerArr) {
        _qyParm_imgLayerArr = [NSMutableArray array];
    }
    return _qyParm_imgLayerArr;
}


@end

