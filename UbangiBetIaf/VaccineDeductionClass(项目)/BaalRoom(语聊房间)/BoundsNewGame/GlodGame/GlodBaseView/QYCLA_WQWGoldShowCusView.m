
#import "QYCLA_WQWGoldShowCusView.h"
#import "WHC_AutoLayout.h"
#import <LEEAlert.h>
#import "QYCLA_WQWNewGameModel.h"
#import "QYCLA_WQWMiningRuleView.h"


@interface QYCLA_WQWGoldShowCusView()

@property(nonatomic, weak) UILabel *topLab;
@property(nonatomic, weak) UIScrollView *contentScroll;

@end

@implementation QYCLA_WQWGoldShowCusView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (instancetype)initWithBlock:(void (^)(void))clickRight{
    self = [super init];
    if (self) {
        [self setupUI];
        
        UIButton *left = [UIButton new];
        [left setImage:kIMAGEMake(kHMD("gold_show_lef")) forState:UIControlStateNormal];

        [self addSubview:left];
        
        UIButton *lef2t = [UIButton new];
        [lef2t setImage:kIMAGEMake(kHMD("gold_show_rig")) forState:UIControlStateNormal];

        [self addSubview:lef2t];
        MJWeakSelf
        [lef2t addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            [LEEAlert closeWithCompletionBlock:nil];
            if (clickRight) {
                clickRight();
            }
        }];
        [left addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            [LEEAlert closeWithCompletionBlock:nil];
        }];

        left.whc_Size(kScaleWidth(100), kScaleWidth(40)).whc_TopSpaceToView(20, self.contentScroll).whc_CenterX(-kScaleWidth(60));
        lef2t.whc_SizeEqualView(left).whc_TopSpaceEqualView(left).whc_CenterX(kScaleWidth(60));
    }
    return self;
}


- (void)setupUI {
    UIImageView *bg = [[UIImageView alloc]initWithImage:[kHMD("gold_rule_bg") qyFunc_defaultCapInsetsResizableImage]];

    [self addSubview:bg];
    
    UIImageView *topIMg = [UIImageView qyFunc_markImageByName:kHMD("gold_rule_top")];

    [self addSubview:topIMg];
    
    UILabel *topLab = [UILabel newLabByColor:kColor(0x803C1E) font:kGlobelMediumFont(14)];
    [self addSubview:topLab];

    UIButton *colosBnt = [UIButton new];
    [colosBnt setImage:kIMAGEMake(kHMD("gold_rule_close")) forState:UIControlStateNormal];

    [self addSubview:colosBnt];
    colosBnt.tag = 999;
    
    UIScrollView *scrView = [UIScrollView new];
    [self addSubview:scrView];
    self.contentScroll = scrView;
    scrView.showsVerticalScrollIndicator = FALSE;
    
    
    UIImageView *cententImg = [UIImageView new];
    [scrView addSubview:cententImg];
    self.cententImg = cententImg;
    
    UILabel *contLab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
    contLab.numberOfLines = 0;
    [scrView addSubview:contLab];

    
    topIMg.whc_Size(kScaleWidth(196), kScaleWidth(36)).whc_CenterX(0).whc_TopSpace(0);
    topLab.whc_CenterX(0).whc_CenterYToView(0, topIMg);
    
    bg.whc_TopSpace(kScaleWidth(9)).whc_Width(kScaleWidth(295)).whc_CenterX(0).whc_BottomSpace(15);
    
    colosBnt.whc_TopSpaceEqualViewOffset(bg, 18).whc_RightSpaceEqualViewOffset(bg, -15);
    [colosBnt addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [LEEAlert closeWithCompletionBlock:nil];
    }];
    scrView.whc_TopSpaceToView(kScaleWidth(8), topIMg).whc_WidthEqualView(bg).whc_CenterX(0);
    
    cententImg.whc_TopSpace(0).whc_CenterX(0).whc_SizeWH(0);
    contLab.whc_TopSpace(0).whc_LeftSpace(kScaleWidth(34)).whc_Width(kScaleWidth(227)).whc_HeightAuto();
    
    
    self.topLab = topLab;
    self.contentLab = contLab;
}

- (void)qyFunc_setTitle:(NSString *)title withContent:(NSString *)content{
    self.topLab.text = title;
    self.contentLab.text = content;
    
    CGSize size = [content qyFunc_sizeWithFont:self.contentLab.font maxW:kScaleWidth(227)];
    
    self.contentScroll.whc_Height(MIN(size.height, kScaleWidth(340)));
    self.contentScroll.contentSize = CGSizeMake(kScaleWidth(295), size.height);
    
    self.size = CGSizeMake(kScaleWidth(330), MIN(size.height, kScaleWidth(340)) + 30 + kScaleWidth(44));
}

- (void)qyFunc_setArray:(NSArray *)array{
    if (array && array.count > 0) {
        CGFloat heigh = self.contentScroll.contentSize.height;
        heigh = [self addJackpotViewByArray:array :heigh :true];

        self.contentScroll.whc_Height(MIN(heigh, kScaleWidth(340)));
        self.contentScroll.contentSize = CGSizeMake(kScaleWidth(295), heigh);
        self.size = CGSizeMake(kScaleWidth(330), MIN(heigh, kScaleWidth(340)) + 30 + kScaleWidth(44));

    }
}
- (CGFloat)addJackpotViewByArray:(NSArray *)ars1 :(CGFloat)height1 :(BOOL)isTop{

    
    __block CGFloat height = height1;
    UILabel *lab1 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
    lab1.text = @"【升级礼物成功概率】";
    
    [self.contentScroll addSubview:lab1];
    lab1.whc_CenterXToView(0, self.contentLab).whc_TopSpace(height + 20);

    
    
    height += kScaleWidth(25)+20;
    QYCLA_WQWGiftDetailCellView *view = [QYCLA_WQWGiftDetailCellView new];
    view.leftLab.whc_LeftSpace(kMargin16);
    view.leftLab.text = @"礼物名称";
    view.rightLab.text = @"概率";

    view.leftLab.textColor = kColor(0xF5D7AF);
    view.rightLab.textColor = kColor(0xF5D7AF);
    view.backgroundColor = [kColor(0xFFD5D5) colorWithAlphaComponent:0.1];
    [self.contentScroll addSubview:view];
    view.whc_TopSpace(height).whc_Size(kScaleWidth(251), kScaleWidth(36)).whc_LeftSpace(kScaleWidth(22));
    view.layer.cornerRadius = 7;
    [ars1 enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        height += kScaleWidth(42);
        QYCLA_WQWGiftDetailCellView *vie1w = [QYCLA_WQWGiftDetailCellView new];
        vie1w.leftLab.textColor = kWhiteColor;
        vie1w.rightLab.textColor = kWhiteColor;
        [vie1w.giftImg qyFunc_setImageWithUrl:((WAlchemyItems*)obj).alchemy_gift_setting_gift.gift_logo];
        vie1w.leftLab.text = ((WAlchemyItems*)obj).alchemy_gift_setting_gift.gift_name;
        vie1w.rightLab.text = ((WAlchemyItems*)obj).success_rate;
        vie1w.layer.cornerRadius = 7;

        [self.contentScroll addSubview:vie1w];
        vie1w.whc_TopSpace(height).whc_SizeEqualView(view).whc_LeftSpace(kScaleWidth(22));
        if (idx % 2 != 0) {
            vie1w.backgroundColor = [kColor(0xFFD5D5) colorWithAlphaComponent:0.1];
        }else{
            vie1w.backgroundColor = [kColor(0x000000) colorWithAlphaComponent:0.1];
        }
    }];
    height += kScaleWidth(60);
    return height;
}

@end
