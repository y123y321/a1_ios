
#import "QYCLA_WQWRotaryDynamicDView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWRotaryModel.h"

@interface QYCLA_WQWRotaryDynamicDView()

@end

@implementation QYCLA_WQWRotaryDynamicDView

- (instancetype)init
{
    self = [super initWithDream:false];
    if (self) {
        self.containerBGImg.image = [kHMD("rot_rule_bg") qyFunc_defaultCapInsetsResizableImage];

        [self.containerBackBtn setImage:kIMAGEMake(@"navigationbar_back_white") forState:UIControlStateNormal];
        self.containerTopImg.image = kIMAGEMake(kHMD("rot_rule_t1"));

        
        [self setupBUI];
    }
    return self;
}


- (void)setupBUI {
    
}
- (void)setDataText:(NSString *)topText :(NSArray *)array :(BOOL)isS{
    UIScrollView *scrView = [UIScrollView new];
    [self.containerView addSubview:scrView];
    [scrView whc_AutoSize:0 top:kScaleWidth(55) right:0 bottom:0];
    
    
    UILabel *lab1 = [UILabel newLabByColor:kBlue2Color font:kGlobelRegularFont(12)];
    lab1.text = topText;
    lab1.numberOfLines = 0;
    [scrView addSubview:lab1];
    lab1.whc_LeftSpace(kScaleWidth(20)).whc_TopSpace(5).whc_Width(kScaleWidth(333)).whc_HeightAuto();
    
    UILabel *lab3 = [UILabel newLabByColor:kYellowColor font:kGlobelRegularFont(14)];
    lab3.text = isS?@"活力转盘抽奖列表":@"豪华转盘抽奖列表";
    lab3.textAlignment = NSTextAlignmentCenter;
    [scrView addSubview:lab3];
    lab3.whc_TopSpaceToView(kScaleWidth(20), lab1).whc_LeftSpace(0).whc_Width(kWidth);
    
    UIView *view1 = [self backUIView:@[@"昵称",@"抽奖次数",@"时间",@"当前活力值"] :false];
    [scrView addSubview:view1];
    
    CGFloat y = kScaleWidth(120);
    view1.whc_TopSpace(y).whc_LeftSpace(0).whc_Width(kWidth).whc_Height(kScaleWidth(25));
    
    for (RotaryAjaxRewardModel *model in array) {
        y += kScaleWidth(25);
        
        UIView *view231 = [self backUIView:@[model.user_nickname,model.turntable_start_number,model.turntable_start_time,model.turntable_current_global_times] :true];
        [scrView addSubview:view231];
        view231.whc_TopSpace(y).whc_LeftSpace(0).whc_Width(kWidth).whc_Height(kScaleWidth(25));
    }
    scrView.contentSize = CGSizeMake(kWidth, y+=50);
}

- (UIView *)backUIView:(NSArray *)titleArray :(BOOL)isTen{
    UIFont *font = isTen?kGlobelRegularFont(10):kGlobelRegularFont(12);
    UIView *view = [UIView new];
    
    WHC_StackView *staView = [WHC_StackView new];
    staView.whc_Orientation = All;
    staView.whc_Column = 4;
    [view addSubview:staView];
    [staView whc_AutoSize:0 top:0 right:0 bottom:0];
    
    for (NSString *str in titleArray) {
        UILabel *lab = [UILabel newLabByColor:kWhiteColor font:font];
        lab.text = str;
        lab.textAlignment = NSTextAlignmentCenter;
        [staView addSubview:lab];
    }
    
    [staView whc_StartLayout];
    return view;
}

@end
