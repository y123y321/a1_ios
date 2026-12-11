
#import "QYCLA_XZMineMoreView.h"


@interface XZMoreCell : UICollectionViewCell

@property (nonatomic, weak) UIImageView *iconImageView;

@property (nonatomic, strong) QYCLA_BUserImageView *qyParm_giftView;

@property (nonatomic, weak) UILabel *titleLabel;

@property (nonatomic, weak) UILabel *qyParm_redLabel;

@property (nonatomic, strong) NSDictionary *qyParm_dict;

@end

@implementation XZMoreCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        
        UIImageView *iconImageView = [[UIImageView alloc] init];
        iconImageView.contentMode = UIViewContentModeScaleAspectFit;
        [self.contentView addSubview:iconImageView];
        self.iconImageView = iconImageView;
        
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.textAlignment = NSTextAlignmentCenter;
        titleLabel.font = kGlobelRegularFont(12);
        titleLabel.textColor = kTitleColor222;
        [self.contentView addSubview:titleLabel];
        self.titleLabel = titleLabel;
        
        UILabel *qyParm_redLabel = [[UILabel alloc] init];
        qyParm_redLabel.backgroundColor = [UIColor redColor];
        qyParm_redLabel.layer.cornerRadius = 2.5;
        qyParm_redLabel.layer.masksToBounds = YES;
        qyParm_redLabel.hidden = YES;
        [self.contentView addSubview:qyParm_redLabel];
        self.qyParm_redLabel = qyParm_redLabel;
        
        self.qyParm_giftView = [[QYCLA_BUserImageView alloc] init];
        self.qyParm_giftView.contentMode = UIViewContentModeScaleAspectFill;

        [self.contentView addSubview:self.qyParm_giftView];
        
        [self.iconImageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self.contentView);
            make.centerY.equalTo(self.contentView).multipliedBy(0.8);
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(32), kScaleWidth(32)));
        }];
        [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self.iconImageView);
            make.top.equalTo(self.iconImageView.mas_bottom).offset(kScaleWidth(7));
        }];
        
        [self.qyParm_redLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.equalTo(self.iconImageView).offset(3);
            make.top.equalTo(self.iconImageView);
            make.size.mas_equalTo(CGSizeMake(5, 5));
        }];
        
        [self.qyParm_giftView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self.contentView);
            make.centerY.equalTo(self.contentView).multipliedBy(0.8);
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(33), kScaleWidth(33)));
        }];
    }
    return self;
}

- (void)setQyParm_dict:(NSDictionary *)qyParm_dict {
    _iconImageView.image = kIMAGEMake(qyParm_dict[kHMD("icon")]);

    _titleLabel.text = qyParm_dict[kHMD("title")];
}

@end

@interface QYCLA_XZMineMoreView ()<UICollectionViewDelegate, UICollectionViewDataSource>

@property (nonatomic, weak) UICollectionView  *collectionView;
@property (nonatomic, strong) NSMutableArray *items;


@end

@implementation QYCLA_XZMineMoreView

- (instancetype)init {
    if (self == [super init]) {
        
        NSMutableArray *qyParm_imgArr = [@[kHMD("page_icon_my_room"),@"page_icon_my_skill",kHMD("page_icon_certification"),kHMD("icon_me_myLv"),kHMD("page_icon_help"),kHMD("page_icon_set")]mutableCopy];
        NSMutableArray *qyParm_titleArr = [@[@"创建房间",@"达人认证",@"主播认证",@"我的等级",@"专属客服",@"通用设置"] mutableCopy];

        if ([[QYCLA_UserDefaults qyFunc_getUserModel].anchor_status isEqualToString:@"Y"]) {
            [qyParm_titleArr insertObject:@"粉丝团" atIndex:2];
            [qyParm_imgArr insertObject:@"page_icon_fans" atIndex:2];
        }
        
//        anchor_center_url 主播中心
        for (int i = 0; i < qyParm_imgArr.count; i++) {
            NSDictionary *qyParm_dict = @{
                @"icon" : qyParm_imgArr[i],
                @"title" :  qyParm_titleArr[i]
            };
            [self.items addObject:qyParm_dict];
        }
       
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    UILabel *myTitle = [[UILabel alloc] init];
    myTitle.text = @"更多服务";
    myTitle.textColor = kColor(0x4C4C4C);
    myTitle.font = kGlobelMediumFont(15);
    [self addSubview:myTitle];
    [myTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(8));
        make.left.offset(kScaleWidth(12));
        make.height.offset(kScaleWidth(24));
    }];
    
    NSInteger width = (kWidth - kScaleWidth(33))/4 - 0.01;
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(width, kScaleWidth(70));
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = 0;
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.showsHorizontalScrollIndicator = NO;
    collectionView.showsVerticalScrollIndicator = NO;
    collectionView.delegate = self;
    collectionView.dataSource = self;
    collectionView.backgroundColor = [UIColor clearColor];
    [collectionView registerClass:[XZMoreCell class] forCellWithReuseIdentifier:kHMD("XZMoreCell")];
    [self addSubview:collectionView];
    self.collectionView = collectionView;
    
    [collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(30));
        make.left.right.equalTo(self);
        make.bottom.equalTo(self).offset(-kScaleWidth(12));
    }];
    
    [self.collectionView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(70)* ceil(self.items.count/4.0));
    }];
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    XZMoreCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("XZMoreCell") forIndexPath:indexPath];
    cell.qyParm_dict = self.items[indexPath.row];
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.items.count;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    if (_qyParm_cilkBack) {
        _qyParm_cilkBack(self.items[indexPath.row][kHMD("title")]);
    }
}



- (NSMutableArray *)items {
    if (!_items) {
        _items = [@[] mutableCopy];
    }
    return _items;
}

@end
