
#import "QYCLA_MenuView.h"
#import "QYCLA_YZEUIKit.h"

@implementation YZEMenuCellData

@end

@implementation YZEMenuCell

- (id)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if(self){
        [self setupViews];
        [self defaultLayout];
    }
    return self;
}

- (void)setupViews
{
    CGFloat qyParm_iconWH = kScaleWidth(35);
    CGFloat menuWH = kScaleWidth(30);
    self.qyParm_menuView = [[UIView alloc] init];
    self.qyParm_menuView.backgroundColor = kBackgroundColor;
    [self.contentView addSubview:self.qyParm_menuView];
    
    [self.qyParm_menuView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.contentView);
        make.size.mas_equalTo(CGSizeMake(qyParm_iconWH, qyParm_iconWH));
    }];
    
    
    _menu = [[UIImageView alloc] init];
    _menu.contentMode = UIViewContentModeScaleAspectFit;
    [self.qyParm_menuView addSubview:_menu];
    
    [self.menu mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.qyParm_menuView);
        make.size.mas_equalTo(CGSizeMake(menuWH, menuWH));
    }];
    
    kCornerViewBorderRadius(self.qyParm_menuView, kScaleWidth(11), 1, [UIColor clearColor]);
    
}

- (void)defaultLayout
{
}

- (void)setData:(YZEMenuCellData *)data
{
    _menu.image = [[[QYCLA_YZEUIKit sharedInstance] getConfig] getFaceFromCache:data.path];
    if(data.isSelected){
        kCornerViewBorderRadius(self.qyParm_menuView, kScaleWidth(11), 1, kThemeColor);
    } else {
        kCornerViewBorderRadius(self.qyParm_menuView, kScaleWidth(11), 1, [UIColor clearColor]);
    }
}

- (void)setQyParm_classModel:(QYCLA_GiftClassModel *)qyParm_classModel {
    _qyParm_classModel = qyParm_classModel;
    [_menu qyFunc_setImageWithUrl:qyParm_classModel.expression_category_image];
    if(qyParm_classModel.isSelected){
        kCornerViewBorderRadius(self.qyParm_menuView, kScaleWidth(11), 1, kThemeColor);
    } else {
        kCornerViewBorderRadius(self.qyParm_menuView, kScaleWidth(11), 1, [UIColor clearColor]);
    }
}

@end

@interface QYCLA_MenuView () <UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout>
@property (nonatomic, strong) NSMutableArray *data;
@end

static NSString *const TMenuCell_ReuseId = @"YZEMenuCell";
static NSString * const qyParm_TMenuCell_Line_ReuseId = @"TMenuCell_Line_ReuseId";
@implementation QYCLA_MenuView

- (id)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if(self){
        [self setupViews];
        [self defaultLayout];
    }
    return self;
}


- (void)setData:(NSMutableArray *)data
{
    _data = data;
    [_qyParm_menuCollectionView reloadData];
    [self defaultLayout];
    [_qyParm_menuCollectionView layoutIfNeeded];
    [_qyParm_menuCollectionView selectItemAtIndexPath:[NSIndexPath indexPathForItem:0 inSection:0] animated:NO scrollPosition:UICollectionViewScrollPositionNone];
}

- (void)setNewGiftData:(NSMutableArray *)data {
    [_data addObjectsFromArray:data];
    [_qyParm_menuCollectionView reloadData];
    [self defaultLayout];
    [_qyParm_menuCollectionView layoutIfNeeded];
    [_qyParm_menuCollectionView selectItemAtIndexPath:[NSIndexPath indexPathForItem:0 inSection:0] animated:NO scrollPosition:UICollectionViewScrollPositionNone];
}

- (void)setupViews
{
    self.backgroundColor = kLineColor;

    _qyParm_sendButton = [[UIButton alloc] init];
    _qyParm_sendButton.titleLabel.font = [UIFont systemFontOfSize:15.0];
    [_qyParm_sendButton setTitle:@"发送" forState:UIControlStateNormal];
    _qyParm_sendButton.backgroundColor = kThemeColor;
    [_qyParm_sendButton addTarget:self action:@selector(sendUpInside:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:_qyParm_sendButton];
    
    _qyParm_menuFlowLayout = [[UICollectionViewFlowLayout alloc] init];
    _qyParm_menuFlowLayout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    _qyParm_menuFlowLayout.minimumLineSpacing = kMargin16;
    _qyParm_menuFlowLayout.minimumInteritemSpacing = kMargin16;
    
    _qyParm_menuCollectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:_qyParm_menuFlowLayout];
    [_qyParm_menuCollectionView registerClass:[YZEMenuCell class] forCellWithReuseIdentifier:TMenuCell_ReuseId];
    [_qyParm_menuCollectionView registerClass:[UICollectionViewCell class] forCellWithReuseIdentifier:qyParm_TMenuCell_Line_ReuseId];
    _qyParm_menuCollectionView.collectionViewLayout = _qyParm_menuFlowLayout;
    _qyParm_menuCollectionView.delegate = self;
    _qyParm_menuCollectionView.dataSource = self;
    _qyParm_menuCollectionView.showsHorizontalScrollIndicator = NO;
    _qyParm_menuCollectionView.showsVerticalScrollIndicator = NO;
    _qyParm_menuCollectionView.backgroundColor = self.backgroundColor;
    _qyParm_menuCollectionView.alwaysBounceHorizontal = YES;
    [self addSubview:_qyParm_menuCollectionView];
}

- (void)defaultLayout
{
    CGFloat buttonWidth = kScaleWidth(65);
    _qyParm_sendButton.frame = CGRectMake(self.frame.size.width - buttonWidth, 0, buttonWidth, self.frame.size.height);
    _qyParm_menuCollectionView.frame = CGRectMake(0, 0, self.frame.size.width - buttonWidth, self.frame.size.height);
}

- (void)sendUpInside:(UIButton *)sender
{
    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_menuViewDidSendMessage:)]){
        [_delegate qyFunc_menuViewDidSendMessage:self];
    }
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
    return _data.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
    YZEMenuCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:TMenuCell_ReuseId forIndexPath:indexPath];
    
    NSObject *model = _data[indexPath.row];
    if ([model isKindOfClass:[QYCLA_GiftClassModel class]]) {
        [cell  setQyParm_classModel:model];
    } else {
        [cell setData:_data[indexPath.row]];
    }
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath
{
    for (NSInteger i = 0; i < _data.count; ++i) {
        YZEMenuCellData *data = _data[i];
        data.isSelected = (i == indexPath.row);
    }
    [_qyParm_menuCollectionView reloadData];
    if(_delegate && [_delegate respondsToSelector:@selector(qyParm_menuView:didSelectItemAtIndex:)]){
        [_delegate qyParm_menuView:self didSelectItemAtIndex:indexPath.row];
    }
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    CGFloat wh = collectionView.frame.size.height;
    return CGSizeMake(wh, wh);
}

- (void)scrollToMenuIndex:(NSInteger)index
{
    for (NSInteger i = 0; i < _data.count; ++i) {
        YZEMenuCellData *data = _data[i];
        data.isSelected = (i == index);
    }
    [_qyParm_menuCollectionView reloadData];
}


@end
