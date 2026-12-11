
#import "QYCLA_WQWGlodRecordCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWNewGameModel.h"


@interface QYCLA_WQWGlodRecordCell()
@property(nonatomic, weak) UIImageView *bgimg;
@property(nonatomic, weak) QYCLA_BUserImageView *giftImg;
@property(nonatomic, weak) UILabel *giftNameLab;
@property(nonatomic, weak) UILabel *timeLab;
@end

@implementation QYCLA_WQWGlodRecordCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    
    UIImageView *pricleft = [UIImageView new];
    [self.contentView addSubview:pricleft];
    pricleft.whc_Size(kScaleWidth(296), kScaleWidth(85)).whc_Center(0, 0);
    self.bgimg = pricleft;
    
    UILabel *stodLab = [UILabel newLabByColor:kColor(0xFAE0A9) font:kGlobelRegularFont(10)];
    [self.contentView addSubview:stodLab];

    UILabel *stodcLab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
    [self.contentView addSubview:stodcLab];

    QYCLA_BUserImageView *giftr = [QYCLA_BUserImageView new];
    giftr.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:giftr];
    
    self.giftImg = giftr;
    self.timeLab = stodLab;
    self.giftNameLab = stodcLab;

    stodLab.whc_RightSpaceEqualViewOffset(pricleft, kScaleWidth(13)).whc_TopSpaceEqualViewOffset(pricleft, kScaleWidth(4)).whc_Height(kScaleWidth(20));
    giftr.whc_SizeWH(kScaleWidth(55)).whc_CenterY(0).whc_LeftSpaceEqualViewOffset(pricleft, kScaleWidth(70));
    stodcLab.whc_CenterY(0).whc_LeftSpaceToView(10, giftr);
}

- (void)qyFunc_setModel:(WAlchemyRecordModel *)mode{
    NSString *str1 = @"得到 ";
    if ([mode.alchemy_gift_synthesis_record_type isEqualToString:@"0"]) {

        self.bgimg.image = kIMAGEMake(kHMD("gold_record_b3"));

        str1 = @"失去 ";
    }else{
        self.bgimg.image = kIMAGEMake([mode.alchemy_gift_synthesis_record_operate_type isEqualToString:@"0"]?kHMD("gold_record_b1"):kHMD("gold_record_b2"));

    }
    
    
    
    [self.giftImg qyFunc_setImageWithUrl:mode.gift_info.gift_logo];
    [self.giftNameLab setText:[NSString stringWithFormat:@"%@%@ x%@",str1,mode.gift_info.gift_name,mode.alchemy_alchemy_gift_synthesis_record_gift_number]];
    [self.timeLab setText:[mode.alchemy_gift_synthesis_record_createtime qyFunc_returnThisYearDateFromTimeStamp2]];
}
@end
