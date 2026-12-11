
#import "QYCLA_WQWMiningJpGfitColCell.h"
#import "WHC_AutoLayout.h"


@implementation QYCLA_WQWMiningGetGfitColCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        self.backgroundColor = [UIColor clearColor];
        
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    UIImageView *imgb1g = [UIImageView new];
    self.bgImg = imgb1g;
    [self.contentView addSubview:imgb1g];
    
    QYCLA_BUserImageView *img = [QYCLA_BUserImageView new];
    img.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:img];
    self.giftImg = img;
    
    UILabel *namLab = [UILabel newLabByColor:kColor(0xFFF9F0) font:kGlobelRegularFont(12)];
    [self.contentView addSubview:namLab];
    self.giftNameLab = namLab;
    
    UIImageView *coinimg = [[UIImageView alloc]init];
    self.countImg = coinimg;
    
    UILabel *namLab2 = [UILabel newLabByColor:kColor(0xFFF9F0) font:kGlobelRegularFont(10)];
    [self.contentView addSubview:namLab2];
    self.countLab = namLab2;
    



    imgb1g.whc_SizeWH(kScaleWidth(88)).whc_TopSpace(15).whc_CenterX(0);
    img.whc_SizeWH(kScaleWidth(60)).whc_CenterToView(CGPointZero, imgb1g);
    namLab.whc_CenterX(0).whc_TopSpaceToView(6, imgb1g);
    
    namLab2.whc_Height(17).whc_RightSpaceEqualViewOffset(imgb1g, 15).whc_BottomSpaceEqualView(imgb1g);

    

}


@end

@implementation QYCLA_WQWMiningJpGfitColCell


- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        self.backgroundColor = [UIColor clearColor];
        
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    UIImageView *imgb1g = [UIImageView new];
    self.bgImg = imgb1g;
    [self.contentView addSubview:imgb1g];
    
    QYCLA_BUserImageView *img = [QYCLA_BUserImageView new];
    img.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:img];
    self.giftImg = img;
    
    UILabel *namLab = [UILabel newLabByColor:kColor(0xFFF9F0) font:kGlobelRegularFont(12)];
    [self.contentView addSubview:namLab];
    self.giftNameLab = namLab;
    UILabel *namLab2 = [UILabel newLabByColor:[kWhiteColor colorWithAlphaComponent:0.5] font:kGlobelRegularFont(10)];
    [self.contentView addSubview:namLab2];
    self.giftPiceLab = namLab2;
    
    UIImageView *coinimg = [[UIImageView alloc]initWithImage:kLitCoinImage];
    [self.contentView addSubview:coinimg];



    imgb1g.whc_SizeWH(kScaleWidth(88)).whc_TopSpace(10).whc_CenterX(0);
    img.whc_SizeWH(kScaleWidth(60)).whc_CenterToView(CGPointZero, imgb1g);
    namLab.whc_CenterX(0).whc_TopSpaceToView(6, imgb1g);
    
    namLab2.whc_CenterX(5).whc_TopSpaceToView(6, namLab);
    coinimg.whc_SizeWH(kScaleWidth(8)).whc_CenterYToView(0, namLab2).whc_RightSpaceToView(2, namLab2);

}



@end

