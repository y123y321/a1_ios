
#import "QYCLA_PriceBaseCell.h"

@interface QYCLA_PriceBaseCell ()

@property (strong, nonatomic) NSMutableArray<UILabel *> *leftlabS;
@property (strong, nonatomic) NSMutableArray<UILabel *> *rightlabS;

@property (strong, nonatomic) UIImageView *rightImgView;
@property (strong, nonatomic) UIImageView *leftImgView;

@end

@implementation QYCLA_PriceBaseCell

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
        make.top.left.offset(kMargin16);
        make.right.offset(-kMargin16);
        make.bottom.equalTo(self.contentView);
    }];


    UILabel *fristLab;
    
     
    
    for (int idx = 0; idx < 25; idx++) {
        if (idx == 0) {
            
            self.leftImgView = [[UIImageView alloc] initWithImage:kIMAGEMake(@"v1")];



            self.leftImgView.contentMode = UIViewContentModeLeft;
           
            self.rightImgView = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("evaluation_icon_unchecked"))];

            self.rightImgView.contentMode = UIViewContentModeRight;
            
            [bgCtView addSubview:self.leftImgView];
            [bgCtView addSubview:self.rightImgView];
            
            [self.leftImgView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.top.offset(kMargin16);
            }];
            
            [self.rightImgView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.centerY.equalTo(self.leftImgView);
                make.right.offset(-kMargin16);
            }];
            
            
            
        } else {
            UILabel *leftLab = [UILabel new];
            leftLab.textColor = kTitleColor999;
            leftLab.font = kGlobelRegularFont(12);
            [bgCtView addSubview:leftLab];
            
            UILabel *rightLab = [UILabel new];
            rightLab.textAlignment = NSTextAlignmentRight;
            rightLab.textColor = kTitleColor999;
            rightLab.font = kGlobelRegularFont(12);
            [bgCtView addSubview:rightLab];
            
            [self.leftlabS addObject:leftLab];
            [self.rightlabS addObject:rightLab];
            
            [leftLab mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.equalTo(self.leftImgView);
                if (idx == 1) {
                    make.top.equalTo(self.leftImgView.mas_bottom).offset(kMargin16);
                } else {
                    make.top.equalTo(fristLab.mas_bottom).offset(kMargin16);
                }
            }];
            
            [rightLab mas_makeConstraints:^(MASConstraintMaker *make) {
                make.centerY.equalTo(leftLab);
                make.right.equalTo(self.rightImgView);
            }];
            
            fristLab = leftLab;
        }
    }
    
  
    
    
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [bgCtView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
    });
    
}

- (NSMutableArray *)leftlabS {
    if (!_leftlabS) {
        _leftlabS = @[].mutableCopy;
    }
    return _leftlabS;
}

- (NSMutableArray *)rightlabS {
    if (!_rightlabS) {
        _rightlabS = @[].mutableCopy;
    }
    return _rightlabS;
}

- (void)setModel:(QYCLA_SkillPriceModel *)model {
    _model = model;
    
    NSString *imgName = [model.is_selected isEqualToString:@"Y"] ? kHMD("evaluation_icon_select") : kHMD("evaluation_icon_unchecked");



    self.rightImgView.image = kIMAGEMake(imgName);
    
    [self.leftlabS enumerateObjectsUsingBlock:^(UILabel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        obj.hidden = true;
        self.rightlabS[idx].hidden = true;
        if (idx < model.price_list.count) {
            obj.hidden = false;
            self.rightlabS[idx].hidden = false;
            XZPriceListModel *listModel = model.price_list[idx];
            obj.text = model.price_list[idx].accompany_type;
            self.rightlabS[idx].text = [NSString stringWithFormat:@"%@%@/%@",listModel.skill_price,kCoinNameTechnician,listModel.skill_unit_name];
        }
    }];
    
    NSString *string = [model.technician_level_level qyFunc_returnSkillLevelImageName];
    self.leftImgView.image = kIMAGEMake(string);
    
}

@end
