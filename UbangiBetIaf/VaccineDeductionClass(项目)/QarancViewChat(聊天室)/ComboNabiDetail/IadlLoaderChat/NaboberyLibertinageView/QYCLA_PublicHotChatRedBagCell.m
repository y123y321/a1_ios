
#import "QYCLA_PublicHotChatRedBagCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_PublicHotChatModel.h"

@interface QYCLA_PublicHotChatRedBagCell()

@property (nonatomic, strong) UILabel *qyParm_nameLab;
@property (nonatomic, strong) UILabel *qyParm_detailLab;

@end

@implementation QYCLA_PublicHotChatRedBagCell

static NSString *const reuseId = @"QYCLA_PublicHotChatRedBagCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_PublicHotChatRedBagCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PublicHotChatRedBagCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
        
        
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.backgroundColor = kBackgroundColor;
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_PublicHotChatModel *)model{
    [self.qyParm_nameLab setText:model.fromUser.user_nickname];
    [self.qyParm_detailLab setText:[NSString stringWithFormat:@"在【%@】发红包啦！",[model.room_name qyFunc_returnMaxLengthStr:5]]];
}

- (void)qyFunc_setUpCell {
    
    UIView *qyParm_bgView = [UIView new];
    qyParm_bgView.backgroundColor = kColor(0xFFB440);
    [self addSubview:qyParm_bgView];
    
    qyParm_bgView.whc_Size(kScaleWidth(230), kScaleWidth(70)).whc_CenterY(0).whc_LeftSpace(kMargin16);
    
    UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("public_hot_chat_icon_redbag")]];

    [qyParm_bgView addSubview:qyParm_img];
    qyParm_img.whc_LeftSpace(kScaleWidth(10)).whc_Size(kScaleWidth(31), kScaleWidth(43)).whc_CenterY(0);
    
   
    UIButton *qyParm_pushBtn = [UIButton new];
    qyParm_pushBtn.userInteractionEnabled = true;
    [qyParm_pushBtn setTitle:@"去围观" forState:UIControlStateNormal];
    [qyParm_pushBtn setTitleColor:kRedColor forState:UIControlStateNormal];
    [qyParm_pushBtn.titleLabel setFont:kGlobelRegularFont(12)];
    [qyParm_pushBtn setBackgroundColor:[UIColor whiteColor]];
    [qyParm_bgView addSubview:qyParm_pushBtn];
    qyParm_pushBtn.whc_RightSpace(kScaleWidth(10)).whc_TopSpace(kScaleWidth(10)).whc_Size(kScaleWidth(60), kScaleWidth(25));
    
    
    [qyParm_bgView addSubview:self.qyParm_nameLab];
    [qyParm_bgView addSubview:self.qyParm_detailLab];
    self.qyParm_nameLab.whc_LeftSpaceToView(8, qyParm_img).whc_TopSpaceEqualView(qyParm_img).whc_RightSpaceToView(3, qyParm_pushBtn);
    self.qyParm_detailLab.whc_LeftSpaceEqualView(self.qyParm_nameLab).whc_BottomSpaceEqualView(qyParm_img).whc_RightSpace(7);
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.03 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [qyParm_pushBtn qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12.5)];
        [qyParm_bgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
    });
    
}

- (UILabel *)qyParm_nameLab{
    if (!_qyParm_nameLab) {
        UILabel *lab = [UILabel new];
        lab.textColor = [UIColor whiteColor];
        lab.font = kGlobelRegularFont(14);
        _qyParm_nameLab = lab;
    }
    return _qyParm_nameLab;
}
- (UILabel *)qyParm_detailLab{
    if (!_qyParm_detailLab) {
        UILabel *lab = [UILabel new];
        lab.textColor = [UIColor whiteColor];
        lab.font = kGlobelRegularFont(12);
        _qyParm_detailLab = lab;
    }
    return _qyParm_detailLab;
}





- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

@end
