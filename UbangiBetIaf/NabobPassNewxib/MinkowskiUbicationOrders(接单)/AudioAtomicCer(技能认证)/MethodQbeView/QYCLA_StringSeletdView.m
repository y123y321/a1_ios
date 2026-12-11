
#import "QYCLA_StringSeletdView.h"
#import "QYCLA_OrderModel.h"


@interface XZBaseStringCell : UITableViewCell

@property (strong, nonatomic) UILabel *leftLab;

@property (strong, nonatomic) UIImageView *rightImgV;

@property (strong, nonatomic) QYCLA_SeletModel *seleModel;

@end

@implementation XZBaseStringCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    _leftLab = [[UILabel alloc] init];
    
    _leftLab.textColor = kTitleColor222;
    _leftLab.font = kGlobelRegularFont(14);
    [self.contentView addSubview:_leftLab];
    
    [_leftLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kMargin16);
        make.centerY.equalTo(self.contentView);
        make.width.equalTo(self.contentView).multipliedBy(0.8);
    }];
    
    _rightImgV = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("evaluation_icon_select"))];

    [self.contentView addSubview:_rightImgV];
    
    [_rightImgV mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.right.offset(-kMargin16);
    }];
    
    
}

- (void)setSeleModel:(QYCLA_SeletModel *)seleModel {
    _seleModel = seleModel;
    
    
    if (seleModel.model) {
        
        _leftLab.attributedText = seleModel.fwb;
        
    } else {
        _leftLab.text = seleModel.text;
    }
    
    
    
    _rightImgV.image = seleModel.isSeleted ? kIMAGEMake(kHMD("evaluation_icon_select")) : nil;

}

@end

@interface QYCLA_StringSeletdView ()<UITableViewDelegate,UITableViewDataSource>

@property (nonatomic, strong) UITableView *tableView;

@property (nonatomic, strong) NSMutableArray *textS;

@property (nonatomic, strong) NSMutableArray *seltedArrs;

@property (nonatomic, strong) QYCLA_SeletModel *seletModel;



@end

@implementation QYCLA_StringSeletdView

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.backgroundColor = [UIColor whiteColor];
    
    UILabel *tipLab = [[UILabel alloc] init];
    tipLab.text = @"申请原因";
    tipLab.textColor = kTitleColor222;
    tipLab.font = kGlobelMediumFont(16);
    [self addSubview:tipLab];
    _titleLab = tipLab;
    
    [tipLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kMargin16);
        make.centerX.equalTo(self);
    }];
    
    MJWeakSelf;
    UIButton *canleBtn = [[UIButton alloc] init];
    [canleBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [weakSelf qyFunc_dismissAnimated:true completion:nil];
    }];
    [canleBtn setImage:kIMAGEMake(kHMD("icon_cancel-2")) forState:(UIControlStateNormal)];

    [self addSubview:canleBtn];
    
    [canleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(tipLab);
        make.right.offset(-kMargin20);
    }];
    
    UIView *lineView = [[UIView alloc] init];
    lineView.backgroundColor = kLineColor;
    [self addSubview:lineView];
    
    [lineView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self);
        make.top.equalTo(tipLab.mas_bottom).offset(kMargin16);
        make.height.offset(1);
    }];
    
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(lineView.mas_bottom).offset(kMargin16);
        make.left.right.equalTo(self);
        make.height.offset(kScaleWidth(280));
    }];
    
    
    UIButton *saveBtn = [[UIButton alloc] init];
    [saveBtn setTitle:@"确定" forState:(UIControlStateNormal)];
    saveBtn.titleLabel.font = kGlobelMediumFont(14);
    saveBtn.backgroundColor = kThemeColor;
    [saveBtn addTarget:self action:@selector(seletdAction) forControlEvents:(UIControlEventTouchUpInside)];
    [saveBtn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
    [self addSubview:saveBtn];
    
    [saveBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.top.equalTo(self.tableView.mas_bottom).offset(kMargin16);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(240), kScaleWidth(40)));
    }];
    
    kCornerViewBorderRadius(saveBtn, kScaleWidth(20), 0, [UIColor clearColor]);
    
    
}

- (void)seletdAction {
    
    if (_isChoices) {
        if (self.seltedArrs.count >= 1) {
            if (self.cilkActions) {
                self.cilkActions(self.seltedArrs);
            }
        } else {
            [Toast showTipsViewWithString:@"最少选择一个哦~"];
        }
        return;
    }
    
    if (self.seletModel) {
        if (self.cilkAction) {
            self.cilkAction(self.seletModel.text);
            [self qyFunc_dismissAnimated:true completion:nil];
        }
    } else {
        [Toast showTipsViewWithString:@"请先选择~"];
    }
    
}

- (void)setArr:(NSArray *)arr {
    _arr = arr;
    
    [arr enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if ([obj isKindOfClass:[NSString class]]) {
            QYCLA_SeletModel *model = [QYCLA_SeletModel new];
            model.text = obj;
            [self.textS addObject:model];
        } else {
            [self.textS addObjectsFromArray:arr];
            
            [self.textS enumerateObjectsUsingBlock:^(QYCLA_SeletModel *obj, NSUInteger idx, BOOL * _Nonnull stop) {
                
                if (obj.isSeleted) {
                    [self.seltedArrs addObject:obj.model];
                }
                
            }];
            
            *stop = true;
            return;
        }
    }];
    
    
    
    
    
    [self.tableView reloadData];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.textS.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    XZBaseStringCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("XZBaseStringCell")];

    cell.seleModel = self.textS[indexPath.row];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    [self.textS enumerateObjectsUsingBlock:^(QYCLA_SeletModel *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        if (self.isChoices) {
            if (indexPath.row == idx) {
                obj.isSeleted = !obj.isSeleted;
                if (obj.isSeleted) {
                    [self.seltedArrs addObject:obj.model];
                } else {
                    [self.seltedArrs removeObject:obj.model];
                }
            }
        } else {
            obj.isSeleted = indexPath.row == idx;
            if (obj.isSeleted) {
                self.seletModel = obj;
            }
        }
        
        
    }];
    
    [self.tableView reloadData];
    
}

- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc] init];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.estimatedRowHeight = 0;
        _tableView.rowHeight = kScaleWidth(49);
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.showsVerticalScrollIndicator = false;
        _tableView.showsHorizontalScrollIndicator = false;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.tableFooterView = [[UIView alloc] init];
        _tableView.backgroundColor = [UIColor clearColor];
        [_tableView registerClass:[XZBaseStringCell class] forCellReuseIdentifier:kHMD("XZBaseStringCell")];

        
        [self addSubview:self.tableView];
        
    }
    return _tableView;
}

- (NSMutableArray *)textS {
    if (!_textS) {
        _textS = @[].mutableCopy;
        _seltedArrs = @[].mutableCopy;
    }
    return _textS;
}

- (CGFloat)cornerRadius {
    return 10;
}

- (PanModalHeight)longFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(404) + kSafeAreaBottomHeight + kMargin20);
}

- (PanModalHeight)shortFormHeight {
    return [self longFormHeight];
}

- (BOOL)qyParm_anchorModalToLongForm {
    return NO;
}

- (BOOL)shouldRespondToPanModalGestureRecognizer:(UIPanGestureRecognizer *)panGestureRecognizer {
    CGPoint loc = [panGestureRecognizer locationInView:self];
    return !CGRectContainsPoint(self.frame, loc);
}

@end
