
#import "QYCLA_WQWRotaryGetGiftCell.h"
#import "WHC_AutoLayout.h"

@implementation QYCLA_WQWRotaryGetGiftCell
- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        self.backgroundColor = [UIColor clearColor];
        
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    UIImageView *bgImg = [UIImageView new];
    [self.contentView addSubview:bgImg];
    self.giftBgImg = bgImg;
    
    QYCLA_BUserImageView *img = [QYCLA_BUserImageView new];
    img.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:img];
    self.giftImg = img;
    
    UILabel *namLab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(10)];
    namLab.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:namLab];
    self.giftNameLab = namLab;
    img.whc_SizeWH(kScaleWidth(50)).whc_CenterX(0).whc_TopSpace(kScaleWidth(13));
    namLab.whc_LeftSpace(3).whc_RightSpace(3).whc_TopSpaceToView(6, img);
    bgImg.whc_SizeWH(kScaleWidth(80)).whc_CenterToView(CGPointZero, img);
}
@end
