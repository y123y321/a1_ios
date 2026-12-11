

#import "QYCLA_XZTagBottomView.h"
#import "QYCLA_TagViewModel.h"


@implementation XZTagCell


- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        


        self.contentView.backgroundColor = kColor(0xFAFAFA);
        _qyParm_hiLabel = [[YYLabel alloc] init];

        _qyParm_hiLabel.textColor = kTitleColor222;
        _qyParm_hiLabel.font = kGlobelRegularFont(12);
        _qyParm_hiLabel.textAlignment = NSTextAlignmentCenter;
        [self.contentView addSubview:self.qyParm_hiLabel];
        
        [_qyParm_hiLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.contentView);
            make.height.offset(kScaleWidth(23));
            make.left.offset(kScaleWidth(5));
        }];
        
        kCornerViewBorderRadius(self.contentView, kScaleWidth(24/2), 0, [UIColor clearColor]);
        
        self.qyParm_rightBtn = [[UIButton alloc] init];
        [self.qyParm_rightBtn  setImage:[UIImage imageNamed:kHMD("icon_cancel-2")] forState:(UIControlStateNormal)];

        self.qyParm_rightBtn.hidden = true;
        [self.contentView addSubview:self.qyParm_rightBtn];
        [self.qyParm_rightBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.offset(-5);
            make.centerY.equalTo(_qyParm_hiLabel);
        }];
        
        MJWeakSelf;
        [self.qyParm_rightBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
            if (weakSelf.qyParm_callBack) {
                weakSelf.qyParm_callBack(weakSelf.index);
            }
        }];
    }
    return self;
}

@end


@interface QYCLA_XZTagBottomView ()<UICollectionViewDelegate, UICollectionViewDataSource>

@property (strong, nonatomic) UICollectionView *collectionView;

@end

@implementation QYCLA_XZTagBottomView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        
        self.backgroundColor = [UIColor clearColor];
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        layout.minimumLineSpacing = kScaleWidth(8);
        layout.minimumInteritemSpacing = 24;
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.showsHorizontalScrollIndicator = NO;
        collectionView.showsVerticalScrollIndicator = NO;
        collectionView.backgroundColor = [UIColor clearColor];
        collectionView.delegate = self;
        collectionView.dataSource = self;
        [collectionView registerClass:[XZTagCell class] forCellWithReuseIdentifier:kHMD("XZTagCell")];


        [self addSubview:collectionView];
        self.collectionView = collectionView;
        
        [collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.bottom.equalTo(self);
            make.left.offset(kMargin16);
            make.right.offset(-kMargin16);
        }];
        
    }
    return self;
}

- (void)setTitles:(NSArray *)titles {
    _titles = titles;
    [self.collectionView reloadData];
}

- (void)removeTitle:(NSInteger)index {
    
    NSMutableArray *arr = [NSMutableArray arrayWithArray:self.titles];
    [arr removeObjectAtIndex:index];
    self.titles = arr.copy;
    [self.collectionView reloadData];
    if (self.qyParm_cilkArr) {
        self.qyParm_cilkArr(arr);
    }
}


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    
    return self.titles.count;
    
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    XZTagCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("XZTagCell") forIndexPath:indexPath];
    cell.index = indexPath.row;

    
    NSString *text = @"";




    if ([self.titles[indexPath.row] isKindOfClass:[XZTagModel class]]) {
        XZTagModel *qyParm_tagModel = self.titles[indexPath.row];
        text = qyParm_tagModel.short_posts_tag_text;
    } else {
        text = self.titles[indexPath.row];
    }
    
    NSMutableAttributedString *nicknameBase = [[NSMutableAttributedString alloc] init];
    [nicknameBase yy_appendString:@" "];

    NSMutableAttributedString *qyParm_rich = [NSMutableAttributedString yy_attachmentStringWithContent:[UIImage imageNamed:kHMD("icon_topic")] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kHUATI, kHUATI) alignToFont:kGlobelRegularFont(11) alignment:YYTextVerticalAlignmentCenter];

    [nicknameBase appendAttributedString:qyParm_rich];
    
    [nicknameBase yy_appendString:@" "];

    if(!text.isNotBlank){
        text = @"";
    }
    [nicknameBase yy_appendString:text];
    nicknameBase.yy_color = kTitleColor666;

    YYTextContainer *nicknameContainer = [YYTextContainer containerWithSize:CGSizeMake(MAXFLOAT, kScaleWidth(30)) insets:UIEdgeInsetsMake(1, 0, 0, 0)];
    cell.qyParm_hiLabel.textLayout = [YYTextLayout layoutWithContainer:nicknameContainer text:nicknameBase];
    cell.qyParm_rightBtn.hidden = !self.qyParm_isEdit;
    
    
    MJWeakSelf;
    cell.qyParm_callBack = ^(NSInteger index) {
        [weakSelf removeTitle:index];
    };
    
    return cell;
    
}

- (CGSize)collectionView:( UICollectionView *)collectionView layout:( UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:( NSIndexPath *)indexPath {
    NSString *text = @"";

    NSInteger row = kHUATI;
    if ([self.titles[indexPath.row] isKindOfClass:[XZTagModel class]]) {
        XZTagModel *qyParm_tagModel = self.titles[indexPath.row];
        text = qyParm_tagModel.short_posts_tag_text;
    } else {
        text = self.titles[indexPath.row];
        row += 15;
    }
    CGFloat wid = [text qyFunc_sizeWithFont:kGlobelRegularFont(11)].width;
    return CGSizeMake(wid + 26+row, kScaleWidth(24));
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    if (_qyParm_cilkTitleAction) {
        _qyParm_cilkTitleAction(self.titles[indexPath.row]);
    }
}


@end
