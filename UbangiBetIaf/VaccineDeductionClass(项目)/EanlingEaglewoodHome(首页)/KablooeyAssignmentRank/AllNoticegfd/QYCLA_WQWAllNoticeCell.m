
#import "QYCLA_WQWAllNoticeCell.h"
#import "WHC_AutoLayout.h"
#import "SWEETGiftHeadLineModel.h"


@interface QYCLA_WQWAllNoticeTopView()



@property(nonatomic, weak) QYCLA_BUserImageView *qyParm_userImg;
@property(nonatomic, weak) UILabel *qyParm_contentLab;
@property(nonatomic, weak) UILabel *qyParm_nameLab;
@property(nonatomic, weak) UILabel *qyParm_coinLab;

@property(nonatomic, weak) UIView *contentView;
@end


@implementation QYCLA_WQWAllNoticeTopView

- (instancetype)init
{
    self = [super init];
    if (self) {
        UIView *view = [UIView new];
        self.contentView = view;
        [self addSubview:view];
        [view whc_AutoSize:0 top:0 right:0 bottom:0];
        [self qyFunc_setupView];
        self.backgroundColor = kBackgroundColor;
    }
    return self;
}

- (void)qyFunc_setupView {
    UIImageView *bhimg = [UIImageView qyFunc_markImageByName:kHMD("allnotice_top_bg")];

    [self.contentView addSubview:bhimg];
    
    UIImageView *carImg = [UIImageView new];
    carImg.image = [kHMD("allnotice_price")qyFunc_defaultCapInsetsResizableImage];

    [self.contentView addSubview:carImg];
    
    UIImageView *labImg = [UIImageView new];
    labImg.image = [kIMAGEMake(kHMD("allnotice_laba_w"))  imageChangeColor:kWhiteColor];

    [self.contentView addSubview:labImg];
    
    QYCLA_BUserImageView *userImg = [QYCLA_BUserImageView new];
    userImg.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:userImg];
    self.qyParm_userImg = userImg;
    kCornerViewBorderRadius(userImg, kScaleWidth(26), 2, kWhiteColor);
    
    UILabel *nameLab = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(14)];
    self.qyParm_nameLab = nameLab;
    [self.contentView addSubview:nameLab];
    
    UILabel *nameLab2 = [UILabel newLabByColor:kColor(0x4F4099) font:kGlobelMediumFont(12)];
    self.qyParm_contentLab = nameLab2;
    nameLab2.numberOfLines = 2;
    [self.contentView addSubview:nameLab2];
    
    UIImageView *imccoin = [[UIImageView alloc]initWithImage:kLitCoinImage];;
    [self.contentView addSubview:imccoin];
    UILabel *coinLab = [UILabel newLabByColor:kColor(0x4F4099)  font:kGlobelDINABoldFont(11)];
    self.qyParm_coinLab = coinLab;
    [self.contentView addSubview:coinLab];
    
    
    bhimg.whc_Size(kScaleWidth(359), kScaleWidth(155)).whc_Center(0, 0);
    userImg.whc_TopSpaceEqualViewOffset(bhimg, kScaleWidth(2)).whc_LeftSpaceEqualViewOffset(bhimg, kScaleWidth(22)).whc_Size(kScaleWidth(52), kScaleWidth(52));
    nameLab.whc_LeftSpaceToView(kScaleWidth(10), userImg).whc_CenterYToView(kScaleWidth(4), userImg);
    labImg.whc_LeftSpaceToView(5, nameLab).whc_CenterYToView(0, nameLab);
    nameLab2.whc_TopSpaceToView(kScaleWidth(20), userImg).whc_LeftSpaceEqualViewOffset(bhimg, kScaleWidth(36)).whc_RightSpaceEqualViewOffset(bhimg, kScaleWidth(36)).whc_HeightAuto();
    
    

    coinLab.whc_RightSpaceEqualViewOffset(bhimg,kScaleWidth(44)).whc_TopSpaceEqualViewOffset(bhimg, kScaleWidth(50)).whc_Height(kScaleWidth(19)).whc_WidthAuto();
    imccoin.whc_Size(kScaleWidth(12), kScaleWidth(12)).whc_CenterYToView(0, coinLab).whc_RightSpaceToView(3, coinLab);
    carImg.whc_HeightEqualView(coinLab).whc_LeftSpaceEqualViewOffset(imccoin, -kScaleWidth(8)).whc_RightSpaceEqualViewOffset(coinLab, -kScaleWidth(11)).whc_CenterYToView(0, coinLab);
    
    
}


- (void)qyFunc_setDataModel:(SWEETAllNoticeModel *)model{
    [self.qyParm_userImg qyFunc_setImageWithUrl:model.user_avatar];
    self.qyParm_nameLab.text = model.user_nickname;
    self.qyParm_contentLab.text = model.content;
    
    self.qyParm_coinLab.text = model.coin;
    self.room_id = model.room_id;
    self.user_id = model.user_id;
}

- (void)qyFunc_setNull {
    [self.qyParm_userImg setImage:kPlaceUserImage];
    self.qyParm_nameLab.text = @"虚位以待";
    self.qyParm_contentLab.text = @"当前的全服广播没有人哦～";
    self.qyParm_coinLab.text = kHMD("  0");

    self.room_id = @"";

    self.user_id = @"";

}


@end

@interface QYCLA_WQWAllNoticeCell()
@property(nonatomic, weak) QYCLA_BUserImageView *qyParm_userImg;
@property(nonatomic, weak) UILabel *qyParm_contentLab;
@property(nonatomic, weak) UILabel *qyParm_nameLab;
@end


@implementation QYCLA_WQWAllNoticeCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self qyFunc_setupView];
        self.backgroundColor = kBackgroundColor;
    }
    return self;
}

- (void)qyFunc_setupView {
    UIImageView *bhimg = [UIImageView qyFunc_markImageByName:kHMD("allnotice_cell_bg")];

    [self.contentView addSubview:bhimg];
    
    
    QYCLA_BUserImageView *userImg = [QYCLA_BUserImageView new];
    userImg.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:userImg];
    self.qyParm_userImg = userImg;
    
    UILabel *nameLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(14)];
    self.qyParm_nameLab = nameLab;
    [self.contentView addSubview:nameLab];
    
    UILabel *nameLab2 = [UILabel newLabByColor:kTitleColor999 font:kGlobelMediumFont(12)];
    self.qyParm_contentLab = nameLab2;
    [self.contentView addSubview:nameLab2];

    
    UIImageView *labImg = [UIImageView new];
    labImg.image = kIMAGEMake(kHMD("allnotice_laba_w")) ;

    [self.contentView addSubview:labImg];

    
    
    bhimg.whc_Size(kScaleWidth(359), kScaleWidth(104)).whc_Center(0, 0);
    userImg.whc_CenterY(0).whc_LeftSpaceEqualViewOffset(bhimg, kScaleWidth(22)).whc_Size(kScaleWidth(48), kScaleWidth(48));
    nameLab.whc_LeftSpaceToView(kScaleWidth(8), userImg).whc_TopSpaceEqualView(userImg);
    labImg.whc_LeftSpaceToView(5, nameLab).whc_CenterYToView(0, nameLab);
    nameLab2.whc_LeftSpaceEqualView(nameLab).whc_RightSpace(kScaleWidth(60)).whc_BottomSpaceEqualView(userImg);
    
    kCornerViewBorderRadius(userImg, kScaleWidth(24), 0, kWhiteColor);

}


- (void)qyFunc_setDataModel:(SWEETAllNoticeModel *)model{
    [self.qyParm_userImg qyFunc_setImageWithUrl:model.user_avatar];
    self.qyParm_nameLab.text = model.user_nickname;
    self.qyParm_contentLab.text = model.content;
    
}

@end
