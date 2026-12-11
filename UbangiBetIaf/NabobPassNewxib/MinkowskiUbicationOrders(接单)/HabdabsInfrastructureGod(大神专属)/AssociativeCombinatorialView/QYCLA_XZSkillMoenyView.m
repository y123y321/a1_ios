
#import "QYCLA_XZSkillMoenyView.h"
#import "QYCLA_PublicLabel.h"
#import "QYCLA_SkillModel.h"
#import "LEEAlert.h"

@interface XZSkillColltectionCell : UICollectionViewCell

@property (strong, nonatomic) UIButton *qyParm_moenyBtn;

@property (assign, nonatomic) BOOL isSeleted;

@end


@implementation XZSkillColltectionCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        
        UIButton *button = [[UIButton alloc] init];
        [button setTitleColor:kTitleColor666 forState:(UIControlStateNormal)];
        [button setTitleColor:[UIColor whiteColor] forState:(UIControlStateSelected)];
        button.titleLabel.font = kGlobelRegularFont(14);
        button.userInteractionEnabled = NO;
        [button setTitle:kHMD("xxxxxx") forState:(UIControlStateNormal)];

        [self.contentView addSubview:button];
        _qyParm_moenyBtn = button;
        
        [button mas_makeConstraints:^(MASConstraintMaker *make) {
            make.center.equalTo(self.contentView);
            make.width.equalTo(self.contentView).multipliedBy(0.8);
            make.height.offset(kScaleWidth(36));
        }];
        
        kCornerViewBorderRadius(button, kScaleWidth(36)/2, 1, kColor(0xCCCCCC));
    }
    return self;
}

- (void)setIsSeleted:(BOOL)isSeleted {
    _isSeleted = isSeleted;
    _qyParm_moenyBtn.selected = isSeleted;
    if (isSeleted) {
        [_qyParm_moenyBtn setBackgroundColor:kThemeColor];
        kCornerViewBorderRadius(_qyParm_moenyBtn, kScaleWidth(36)/2, 0, [UIColor clearColor]);
    } else {
        [_qyParm_moenyBtn setBackgroundColor:[UIColor whiteColor]];
        kCornerViewBorderRadius(_qyParm_moenyBtn, kScaleWidth(36)/2, 1, kColor(0xCCCCCC));
    }
}

@end


@interface QYCLA_XZSkillMoenyView ()<UICollectionViewDataSource, UICollectionViewDelegate>

@property (strong, nonatomic) UICollectionView *collectionView;

@property (assign, nonatomic) NSInteger index;

@end

@implementation QYCLA_XZSkillMoenyView

- (instancetype)init {
    if (self == [super init]) {
        self.frame = CGRectMake(0, 0, kWidth, 280);
        [self setupUI];
        
        _index = 1000;
    }
    return self;
}

- (void)setupUI {
    
    
    UIView *titleView = [[UIView alloc] init];
    titleView.backgroundColor = [UIColor whiteColor];
    [self addSubview:titleView];
    
    UIButton *canleBtn = [[UIButton alloc] init];
    [canleBtn setTitle:@"取消" forState:(UIControlStateNormal)];
    [canleBtn setTitleColor:kTitleColor999 forState:(UIControlStateNormal)];
    canleBtn.titleLabel.font = kGlobelRegularFont(16);
    [canleBtn addTarget:self action:@selector(selectedAction:) forControlEvents:(UIControlEventTouchUpInside)];
    [titleView addSubview:canleBtn];
    
    UIButton *qdBtn = [[UIButton alloc] init];
    [qdBtn setTitle:@"确定" forState:(UIControlStateNormal)];
    [qdBtn setTitleColor:kThemeColor2 forState:(UIControlStateNormal)];
    qdBtn.titleLabel.font = kGlobelRegularFont(16);
    [qdBtn addTarget:self action:@selector(selectedAction:) forControlEvents:(UIControlEventTouchUpInside)];
    [titleView addSubview:qdBtn];
    
    QYCLA_PublicLabel *titleLabel = [[QYCLA_PublicLabel alloc] init];
    titleLabel.text = @"设置价格";
    titleLabel.font = [UIFont systemFontOfSize:14];
    [titleView addSubview:titleLabel];
    
    QYCLA_PublicLabel *viceTitleLabel = [[QYCLA_PublicLabel alloc] init];
    viceTitleLabel.text = @"每天只能设置一次哦";
    viceTitleLabel.font = [UIFont systemFontOfSize:11];
    viceTitleLabel.textColor = kTitleColor999;
    [titleView addSubview:viceTitleLabel];
    
    [titleView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self);
        make.height.offset(kScaleWidth(85));
    }];
    
    [canleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(24));
        make.top.offset(kScaleWidth(20));
    }];
    
    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(canleBtn).multipliedBy(0.9);
        make.centerX.equalTo(titleView);
    }];
    
    [viceTitleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(titleLabel);
        make.top.equalTo(titleLabel.mas_bottom).offset(17);
    }];
    
    [qdBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(kScaleWidth(-24));
        make.top.equalTo(canleBtn);
    }];
    
    
    float w = kWidth/2;
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    layout.itemSize = CGSizeMake(w, kScaleWidth(45));
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = 0;
    
    _collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
     
     _collectionView.showsHorizontalScrollIndicator = NO;
     _collectionView.collectionViewLayout = layout;
     _collectionView.backgroundColor = [UIColor whiteColor];
     _collectionView.dataSource = self;
     _collectionView.delegate = self;
     [_collectionView registerClass:[XZSkillColltectionCell class] forCellWithReuseIdentifier:kHMD("XZSkillColltectionCell")];


     [_collectionView qyFunc_contentInsetAdjustmentBehavior];
    
    [self addSubview:_collectionView];
    
    [_collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self);
        make.top.equalTo(titleView.mas_bottom);
    }];
    
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    XZSkillColltectionCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("XZSkillColltectionCell") forIndexPath:indexPath];


    NSString *titleName = [NSString stringWithFormat:@"%@%@/%@",_model.skill_price_list[indexPath.row].skill_price,kCoinNameTechnician,_model.skill_single_unit];
    [cell.qyParm_moenyBtn setTitle:titleName forState:(UIControlStateNormal)];
    cell.isSeleted = _model.skill_price_list[indexPath.row].isSeleted;
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return _model.skill_price_list.count;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    _index = indexPath.row;
    
    [_model.skill_price_list enumerateObjectsUsingBlock:^(XZSkillMangerModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        obj.isSeleted = idx == indexPath.row ? YES : NO;
    }];
    [collectionView reloadData];
}


- (void)setModel:(XZSkillMangerModel *)model {
    _model = model;
    [self.collectionView reloadData];
}

- (void)selectedAction:(UIButton *)sender {
    
    if ([sender.currentTitle isEqualToString:@"取消"]) {
        [self qyFunc_dismissAnimated:YES completion:nil];
    } else {
        if (_index == 1000) {
            [self qyFunc_dismissAnimated:YES completion:nil];
            return;
        }
        
        if (_qyParm_seletedAction) {
            _qyParm_seletedAction(_index,_model.skill_price_list[_index].skill_price);
            [self qyFunc_dismissAnimated:YES completion:nil];
        }
    }
}



@end
