
#import "QYCLA_WQWMiningRuleView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWNewGameModel.h"



@implementation QYCLA_WQWGiftDetailCellView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self qyFunc_setupUI];
    }
    return self;
}

- (void)qyFunc_setupUI {
    UILabel *lab1 = [UILabel new];
    lab1.font = kGlobelRegularFont(12);
    [self addSubview:lab1];
    self.leftLab = lab1;
    
    UILabel *lab21 = [UILabel new];
    lab21.font = kGlobelRegularFont(12);
    [self addSubview:lab21];
    self.rightLab = lab21;
    
    UILabel *lab2123 = [UILabel new];
    lab2123.font = kGlobelRegularFont(12);
    [self addSubview:lab2123];
    self.centerLab = lab2123;
    
    QYCLA_BUserImageView *img = [QYCLA_BUserImageView new];
    self.giftImg = img;
    [self addSubview:img];
    lab1.whc_LeftSpace(kScaleWidth(56)).whc_CenterY(0).whc_WidthAuto();
    lab21.whc_RightSpace(kMargin16).whc_CenterY(0).whc_WidthAuto();
    img.whc_SizeWH(kScaleWidth(32)).whc_LeftSpace(kMargin16).whc_CenterY(0);
    lab2123.whc_CenterY(0).whc_LeftSpace(kScaleWidth(145)).whc_WidthAuto();
}



- (void)qyFunc_setDataModel:(WNewGameGiftModel *)model {
    if (model == nil) {
        self.leftLab.whc_LeftSpace(kMargin16);
        self.leftLab.text = @"礼物名称";
        self.rightLab.text = @"概率";
    }else{
        [self.giftImg qyFunc_setImageWithUrl:model.gift_logo];
        self.leftLab.text = model.gift_name;
        self.rightLab.text = model.value;
    }
}

@end

@interface QYCLA_WQWMiningRuleView()

@property(nonatomic, weak) UIScrollView *contentScrollView;
@property(nonatomic, weak) UILabel *contLab;
@end


@implementation QYCLA_WQWMiningRuleView


- (instancetype)initWithDream:(BOOL)isDream{
    self = [super initWithDream:isDream];
    if (self) {
        [self qyFunc_setupUI];
    }
    return self;
}

- (void)setRuleData:(NSDictionary *)ruleData{
    _ruleData = ruleData;
    
    [self.contLab setText:ruleData[@"mining_rule_content"]];
    
    [self.contentScrollView layoutIfNeeded];
    __block CGFloat height = self.contLab.whc_maxY;
    
    height += kScaleWidth(24);
    
    NSArray *ars1 = [NSArray yy_modelArrayWithClass:[WNewGameGiftModel class] json:[ruleData[@"mining_lucky_rate"] yy_modelToJSONString]];
    
    if (ars1.count > 0) {
        height = [self addJackpotViewByArray:ars1 :height :true];
    }
    NSArray *ars21 = [NSArray yy_modelArrayWithClass:[WNewGameGiftModel class] json:[ruleData[@"mining_dream_rate"] yy_modelToJSONString]];
    
    if (ars21.count > 0) {
        height = [self addJackpotViewByArray:ars21 :height :false];
    }
    self.contentScrollView.contentSize = CGSizeMake(kScreenWidth, height);
}

- (CGFloat)addJackpotViewByArray:(NSArray *)ars1 :(CGFloat)height1 :(BOOL)isTop{
    UIColor *color1 = self.isDream?kColor(0xece0c6):kColor(0xece0c6);
    
    
    __block CGFloat height = height1;
    UIImageView *img1 = [UIImageView qyFunc_markImageByName:kstrForMat(@"mining_rule_con", isTop?(self.isDream?@"3":@"1"):(self.isDream?@"4":@"2"))];
    
    [self.contentScrollView addSubview:img1];
    img1.whc_Size(kScaleWidth(207), kScaleWidth(36)).whc_CenterX(0).whc_TopSpace(height);
    
    
    height += kScaleWidth(24 + 36);
    QYCLA_WQWGiftDetailCellView *view = [QYCLA_WQWGiftDetailCellView new];
    [view qyFunc_setDataModel:nil];
    view.leftLab.textColor = color1;
    view.rightLab.textColor = color1;
    view.backgroundColor = [kWhiteColor colorWithAlphaComponent:0.05];
    [self.contentScrollView addSubview:view];
    view.whc_TopSpace(height).whc_Size(kScaleWidth(343), kScaleWidth(44)).whc_LeftSpace(kMargin16);
    [ars1 enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        height += kScaleWidth(44);
        QYCLA_WQWGiftDetailCellView *vie1w = [QYCLA_WQWGiftDetailCellView new];
        [vie1w qyFunc_setDataModel:obj];
        vie1w.leftLab.textColor = [color1 colorWithAlphaComponent:0.5];
        vie1w.rightLab.textColor = [color1 colorWithAlphaComponent:0.5];
        
        [self.contentScrollView addSubview:vie1w];
        vie1w.whc_TopSpace(height).whc_SizeEqualView(view).whc_LeftSpace(kMargin16);
        if (idx % 2 != 0) {
            vie1w.backgroundColor = [kWhiteColor colorWithAlphaComponent:0.05];
        }
    }];
    height += kScaleWidth(60);
    return height;
}


- (void)qyFunc_setupUI {
    self.containerTopImg.whc_TopSpace(4);
    [self.containerTopImg setImage:kIMAGEMake(self.isDream?@"mining_rule_toph2":@"mining_rule_toph2")];
    
    
    UIScrollView *scrView = [UIScrollView new];
    [self.containerView addSubview:scrView];
    
    [scrView whc_AutoSize:0 top:kScaleWidth(60) right:0 bottom:0];
    self.contentScrollView = scrView;
    
    UIColor *color1 = self.isDream?kColor(0xece0c6):kColor(0xece0c6);
    UILabel *contLab = [UILabel newLabByColor:color1 font:kGlobelRegularFont(12)];
    contLab.numberOfLines = 0;
    [scrView addSubview:contLab];
    self.contLab = contLab;
    contLab.whc_LeftSpace(kMargin16).whc_TopSpace(0).whc_Width(kScaleWidth(343)).whc_HeightAuto();
    
    
    
    
}

@end
