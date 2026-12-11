
#import "QYCLA_XZKnighthoodUpView.h"
#import "QYCLA_TitleOfNobilityBaseModel.h"
#import "LEEAlert.h"

#import "WHC_AutoLayout.h"

@interface XZKnighthoodUpCell : UICollectionViewCell
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *titleLabel;

@property (nonatomic, strong) YZETitleOfNobilityIconModel *model;

@end

@implementation XZKnighthoodUpCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        
        self.contentView.backgroundColor = [UIColor clearColor];
        
        UIImageView *iconImageView = [[UIImageView alloc] init];
        iconImageView.contentMode = UIViewContentModeScaleAspectFit;
        [self.contentView addSubview:iconImageView];
        self.iconImageView = iconImageView;


        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.textAlignment = NSTextAlignmentCenter;
        titleLabel.font = kGlobelRegularFont(12);
        titleLabel.textColor = kColor(0xCCB284);
        [self.contentView addSubview:titleLabel];
        self.titleLabel = titleLabel;
        
        
        CGFloat iconImageViewW = kScaleWidth(33);
        iconImageView.whc_Size(iconImageViewW, iconImageViewW).whc_TopSpace(5).whc_CenterX(0);
        
        titleLabel.whc_TopSpaceToView(5, iconImageView).whc_CenterX(0);

    }
    return self;
}

- (void)setModel:(YZETitleOfNobilityIconModel *)model {
    [_iconImageView qyFunc_setImageWithUrl:model.nobility_rule_show_img];
    _titleLabel.text = model.nobility_rule_name;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
}

@end

@interface QYCLA_XZKnighthoodUpView ()<UICollectionViewDelegate, UICollectionViewDataSource>

@property (strong,nonatomic) UIImageView *qyParm_titleImgView;

@property (strong,nonatomic) UILabel *titleLabel;
@property (strong,nonatomic) UILabel *qyParm_tipLabel;
@property (strong,nonatomic) UILabel *bottomLabel;

@property (strong,nonatomic) UIView *centerView;

@property (strong,nonatomic) UICollectionView *collectionView;

@property (strong,nonatomic) YZETitleOfNobilityDetailModel *qyParm_detailModel;

@end

@implementation QYCLA_XZKnighthoodUpView

- (instancetype)init {
    if (self == [super init]) {
        self.size = CGSizeMake(kScaleWidth(285), kScaleWidth(340));
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    
    self.centerView = [[UIView alloc] init];
    self.centerView.layer.cornerRadius = kScaleWidth(6);
    [self addSubview:self.centerView];
    
    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("titile_notity_pop_bottom_bg"))];

    [self.centerView addSubview:img];
    [img whc_AutoSize:0 top:0 right:0 bottom:0];
    
    
    self.qyParm_titleImgView = [[UIImageView alloc] init];
    self.qyParm_titleImgView.contentMode = UIViewContentModeScaleAspectFill;
    [self.centerView addSubview:self.qyParm_titleImgView];
    
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.textAlignment = NSTextAlignmentCenter;
    self.titleLabel.font = kGlobelRegularFont(14);
    self.titleLabel.textColor = kColor(0xCCB284);
    [self.centerView addSubview:self.titleLabel];
    
    
    UILabel *qyParm_tipLabel = [[UILabel alloc] init];
    qyParm_tipLabel.text = @"获得以下特权";
    qyParm_tipLabel.font = kGlobelRegularFont(12);
    qyParm_tipLabel.textColor = kTitleColor999;
    [self.centerView addSubview:qyParm_tipLabel];
    self.qyParm_tipLabel = qyParm_tipLabel;
    
    self.bottomLabel = [[UILabel alloc] init];
    self.bottomLabel.text = @"*消费任意金额即可激活特权";
    self.bottomLabel.font = kGlobelRegularFont(14);
    self.bottomLabel.textColor = kColor(0xCCB284);
    self.bottomLabel.hidden = YES;
    [self.centerView addSubview:self.bottomLabel];
    
    UIButton *qyParm_closeBtn = [[UIButton alloc] init];
    [qyParm_closeBtn setImage:kIMAGEMake(kHMD("title_notity_close_icon")) forState:(UIControlStateNormal)];


    [qyParm_closeBtn addTarget:self action:@selector(close) forControlEvents:(UIControlEventTouchUpInside)];
    [qyParm_closeBtn setEnlargeEdgeWithTop:10 right:10 bottom:10 left:10];
    [self.centerView addSubview:qyParm_closeBtn];
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = 0;
    layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
    
    self.collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    self.collectionView.delegate = self;
    self.collectionView.dataSource = self;
    self.collectionView.showsVerticalScrollIndicator = NO;
    self.collectionView.showsHorizontalScrollIndicator = NO;
    self.collectionView.backgroundColor = [UIColor clearColor];
    [self.collectionView registerClass:[XZKnighthoodUpCell class] forCellWithReuseIdentifier:kHMD("XZKnighthoodUpCell")];


    [self.centerView addSubview:self.collectionView];
    
    float vW = kScaleWidth(285);
    float vH = kScaleWidth(289);
    [self.centerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.centerY.equalTo(self).multipliedBy(1.1);
        make.size.mas_equalTo(CGSizeMake(vW, vH));
    }];
    
    float cW = kScaleWidth(105);
    float cH = kScaleWidth(95);
    [self.qyParm_titleImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.centerView).offset(-cW/2);
        make.centerX.equalTo(self.centerView);
        make.size.mas_equalTo(CGSizeMake(cW, cH));
    }];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.centerView).offset(kScaleWidth(15));
        make.right.equalTo(self.centerView).offset(kScaleWidth(-15));
        make.top.equalTo(self.qyParm_titleImgView.mas_bottom).offset(kScaleWidth(5));
    }];
    
    [qyParm_tipLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.centerView);
        make.top.equalTo(self.titleLabel.mas_bottom).offset(kScaleWidth(5));
    }];
    
    [self.bottomLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.centerView);
        make.left.offset(kScaleWidth(28));
        make.right.offset(kScaleWidth(-28));
        make.height.offset(kScaleWidth(45));
     }];
    
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.centerView);
        make.top.equalTo(qyParm_tipLabel.mas_bottom).offset(kScaleWidth(10));
        make.bottom.equalTo(self.bottomLabel.mas_top);
    }];
    
    [qyParm_closeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(15));
        make.right.equalTo(self.centerView).offset(kScaleWidth(-15));
    }];
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    XZKnighthoodUpCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("XZKnighthoodUpCell") forIndexPath:indexPath];


    cell.model = self.qyParm_detailModel.rule[indexPath.row];
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_detailModel.rule.count;
}

- (CGSize)collectionView:( UICollectionView *)collectionView layout:( UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:( NSIndexPath *)indexPath {
    float w = 0;
    if (self.qyParm_detailModel.rule.count > 4) {
        w = kScaleWidth(282)/3;
    } else {
        w = kScaleWidth(282)/2;
    }
    return CGSizeMake(w, kScaleWidth(65));
}

- (void)close {
    [LEEAlert closeWithCompletionBlock:nil];
}


- (void)setModel:(id)model {
    _model = model;
    
    YZETitleOfNobilityDetailModel *qyParm_detailModel = [YZETitleOfNobilityDetailModel yy_modelWithDictionary:model];
    
    float bH = 45;
    if ([model[kHMD("ts_type")] isEqualToString:kHMD("my_nobility_hide")]) {

        self.titleLabel.text = kstrForMat(qyParm_detailModel.nobility_name, @"特权已失效");
        self.qyParm_tipLabel.text = @"以下特权暂不可使用";
        self.bottomLabel.hidden = NO;
        [self.bottomLabel mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(45));
        }];
    } else {
        self.titleLabel.text = kstrForMat(@"恭喜您升级为", qyParm_detailModel.nobility_name);
        self.qyParm_tipLabel.text = @"获得以下特权";
        self.bottomLabel.hidden = YES;
        [self.bottomLabel mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(10);
        }];
        bH = 0;
    }
    
    [self.qyParm_titleImgView qyFunc_setImageWithUrl:qyParm_detailModel.nobility_show_img];
    self.qyParm_detailModel = qyParm_detailModel;
    [self.collectionView reloadData];
    if (qyParm_detailModel.rule.count > 6) {
        self.height =  kScaleWidth(425 + bH);
        [self.centerView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(self.height-kScaleWidth(60));
        }];
    }
}


@end
