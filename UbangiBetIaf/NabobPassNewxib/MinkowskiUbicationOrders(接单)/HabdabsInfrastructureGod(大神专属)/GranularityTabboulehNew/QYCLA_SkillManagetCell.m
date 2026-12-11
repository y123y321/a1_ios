
#import "QYCLA_SkillManagetCell.h"
#import "QYCLA_GradientProgressView.h"
#import "QYCLA_OrderModel.h"

@interface QYCLA_SkillManagetCell ()

@property (strong, nonatomic) XZDefaultCell *cell1;
@property (strong, nonatomic) XZDefaultCell *cell2;
@property (strong, nonatomic) XZDefaultCell *cell3;

@end

@implementation QYCLA_SkillManagetCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.selectionStyle = UITableViewCellSelectionStyleNone;
    
    self.backgroundColor = [UIColor clearColor];
    
    UIView *bgCtView = [[UIView alloc] init];
    bgCtView.backgroundColor = kColor(0xffffff);
    [self.contentView addSubview:bgCtView];
    
    [bgCtView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(8));
        make.left.offset(kScaleWidth(15));
        make.right.offset(-kScaleWidth(15));
        make.bottom.equalTo(self.contentView);
    }];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [bgCtView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
    });

    NSArray *arr = @[@"聊天陪伴",@"陪伴时长",@"价格"];
    
    MJWeakSelf;
    [arr enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        XZDefaultCell *cell = [[XZDefaultCell alloc] init];
        cell.needLine = true;
        if (idx == 0) {
            [cell setTitle:obj isShowSWitch:true];
            weakSelf.cell1 = cell;
            cell.seltedAction = ^(BOOL isOn) {
                if (weakSelf.selectAction) {
                    weakSelf.selectAction(weakSelf.skillModel,isOn);
                }
            };
        } else if (idx == 1) {
            [cell setTitle:obj desLab:@""];



            cell.cilkAction = ^{
                if (weakSelf.otherAction) {
                    weakSelf.otherAction(weakSelf.skillModel);
                }
            };
            weakSelf.cell2 = cell;
        } else {
            weakSelf.cell3 = cell;
            [cell setTitle:obj desLab:@""];




            cell.needLine = false;
            cell.cilkAction = ^{
                if (weakSelf.priceAciton) {
                    weakSelf.priceAciton(weakSelf.skillModel);
                }
                
            };
        }
        [bgCtView addSubview:cell];
    }];
    
    
    [bgCtView.subviews mas_distributeViewsAlongAxis:(MASAxisTypeVertical) withFixedSpacing:0 leadSpacing:0 tailSpacing:0];
    [bgCtView.subviews mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.equalTo(bgCtView.mas_height).multipliedBy(0.33);
        make.width.equalTo(bgCtView);
    }];
    
}

- (void)setSkillModel:(XZOrderSkillPriceModel *)skillModel {
    _skillModel = skillModel;
    
    [self.cell1 setTitle:skillModel.accompany_type isShowSWitch:true];
    [self.cell1.rightSwitch setOn:[skillModel.selected isEqualToString:@"Y"] animated:true];



    
    [self.cell3 setTitle:@"价格" desLab:[NSString stringWithFormat:@"%@%@起",skillModel.min_price,kCoinNameTechnician]];
    
    NSMutableAttributedString *coinString = [[NSMutableAttributedString alloc] initWithString:skillModel.min_price];
    coinString.yy_color = kRed3Color;
    coinString.yy_font = kGlobelRegularFont(12);
    
    NSString *coinName = kCoinNameTechnician;
    NSMutableAttributedString *ttString = [[NSMutableAttributedString alloc] initWithString:kstrForMat(coinName,@"起")];
    ttString.yy_color = kTitleColor999;
    ttString.yy_font = kGlobelRegularFont(12);
    [coinString appendAttributedString:ttString];
    
    self.cell3.descLab.attributedText = coinString;
    

    
}

@end
