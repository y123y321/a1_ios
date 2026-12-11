
#import "QYCLA_WQWRotaryExcCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWRotaryModel.h"


@interface QYCLA_WQWRotaryExcCell()
@property(nonatomic, weak) UIImageView *bgImg;
@property(nonatomic, weak) QYCLA_BUserImageView *giftImg;
@property(nonatomic, weak) UILabel *giftNameLab;

@property(nonatomic, weak) UILabel *countLab;

@property(nonatomic, weak) UILabel *coinLab;

@end

@implementation QYCLA_WQWRotaryExcCell

- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupUI];
    }
    return self;
}


- (void)setupUI {
    UIImageView *img1 = [UIImageView qyFunc_markImageByName:kHMD("rot_exc_bg")];

    [self.contentView addSubview:img1];
    img1.whc_Size(kScaleWidth(328), kScaleWidth(90)).whc_Center(0, 0);
    QYCLA_BUserImageView *gifimg = [QYCLA_BUserImageView new];
    gifimg.clipsToBounds = true;
    gifimg.contentMode = UIViewContentModeScaleAspectFit;

    [self.contentView addSubview:gifimg];
    self.giftImg = gifimg;
    
    UILabel *namLab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(14)];
    [self.contentView addSubview:namLab];
    self.giftNameLab = namLab;
    UIImageView *coinimg = [UIImageView qyFunc_markImageByName:kHMD("coin_icon")];
    [self.contentView addSubview:coinimg];
    UILabel *namLab2 = [UILabel newLabByColor:kColor(0xCAACFF) font:kGlobelRegularFont(12)];
    [self.contentView addSubview:namLab2];
    self.coinLab = namLab2;

    
    
    

    UILabel *namLab232 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
    [self.contentView addSubview:namLab232];
    self.countLab = namLab232;
    UIImageView *coinimg2 = [[UIImageView alloc]init];
    [self.contentView addSubview:coinimg2];
    self.countImg = coinimg2;
    
    gifimg.whc_SizeWH(kScaleWidth(64)).whc_LeftSpace(kScaleWidth(48)).whc_CenterY(0);
    namLab.whc_LeftSpaceToView(kMargin16, gifimg).whc_TopSpaceEqualViewOffset(gifimg, kMargin15);
    coinimg.whc_SizeWH(kScaleWidth(11)).whc_LeftSpaceEqualView(namLab).whc_BottomSpaceEqualViewOffset(gifimg, kMargin15);
    namLab2.whc_CenterYToView(0, coinimg).whc_LeftSpaceToView(3, coinimg);
    namLab232.whc_CenterY(0).whc_RightSpace(kScaleWidth(49));
    coinimg2.whc_RightSpaceToView(5, namLab232).whc_CenterY(0).whc_SizeWH(kScaleWidth(20));
}

- (void)setModel:(GiftPatchData *)model{
    [self.giftImg qyFunc_setImageWithUrl:model.patch_logo];
    self.giftNameLab.text = [NSString stringWithFormat:@"%@*%@",model.patch_name,@"1"];
    self.coinLab.text = model.patch_coin;
    self.countLab.text = model.patch_number;
}


@end
