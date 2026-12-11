#define  ITEM_HEIGHT  kScaleWidth(36)
#define  LABEL_FONT   kGlobelRegularFont(12)
#import "QYCLA_SearchHistoryView.h"
#import "QYCLA_FitFlowLayout.h"
#import "QYCLA_SearchTool.h"
#import "QYCLA_TagViewModel.h"

@interface YZESearchHistoryCell : UICollectionViewCell

@property (nonatomic, weak) UILabel *qyParm_historyLabel;

@end


@implementation YZESearchHistoryCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        UILabel *qyParm_historyLabel = [[UILabel alloc] init];
        qyParm_historyLabel.textAlignment = NSTextAlignmentCenter;
        qyParm_historyLabel.font = LABEL_FONT;
        qyParm_historyLabel.textColor = kTitleColor999;
        [self.contentView addSubview:qyParm_historyLabel];
        self.qyParm_historyLabel = qyParm_historyLabel;
        
        kCornerViewBorderRadius(self.qyParm_historyLabel, kScaleWidth(14), 1, kTitleColor999);
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_historyLabel.frame = self.bounds;
}

@end

@interface QYCLA_SearchHistoryView ()<UICollectionViewDelegate, UICollectionViewDataSource, YZEFitFlowLayoutDelegate>
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UIButton *qyParm_deleteBotton;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, weak) UICollectionView *qyParm_colletionView;

@property (nonatomic, strong) UIView *qyParm_searchFoundView;

@property (nonatomic, strong) NSArray *datas;

@end
static NSString *const reuseId = @"YZESearchHistoryCell";
@implementation QYCLA_SearchHistoryView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_getData];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"历史记录";
    titleLabel.font = kGlobelRegularFont(14);
    titleLabel.textColor = kTitleColor666;
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UIButton *qyParm_deleteBotton = [[UIButton alloc] init];
    [qyParm_deleteBotton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("search_delete")] forState:(UIControlStateNormal)];

    [qyParm_deleteBotton addTarget:self action:@selector(qyFunc_deleteHistory) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_deleteBotton];
    self.qyParm_deleteBotton = qyParm_deleteBotton;
    
    QYCLA_FitFlowLayout *qyParm_flowLayout = [[QYCLA_FitFlowLayout alloc] init];
    qyParm_flowLayout.delegate = self;
    qyParm_flowLayout.minimumLineSpacing = kScaleWidth(10);
    qyParm_flowLayout.minimumInteritemSpacing = kScaleWidth(10);
    qyParm_flowLayout.sectionInset = UIEdgeInsetsMake(0, kScaleWidth(16), 0, kScaleWidth(16));
    
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:qyParm_flowLayout];
    collectionView.backgroundColor = kBackgroundColor;
    collectionView.delegate = self;
    collectionView.dataSource = self;
    [self addSubview:collectionView];
    self.qyParm_colletionView = collectionView;
    
    [collectionView registerClass:[YZESearchHistoryCell class] forCellWithReuseIdentifier:reuseId];
    
    _qyParm_searchFoundView = [[UIView alloc] init];
    [self addSubview:_qyParm_searchFoundView];
    _qyParm_searchFoundView.hidden = true;
}

- (void)qyFunc_deleteHistory {
    
    if (self.isRoom) {
        [QYCLA_SearchTool qyFunc_deleteLeaderHistory];
    }else{
        [QYCLA_SearchTool qyFunc_deleteHistory];
    }
    [self qyFunc_getData];
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_deleteData)]) {
        [self.delegate qyFunc_deleteData];
    }
    
}

- (void)qyFunc_updateHistory {
    if (self.qyParm_tip.isNotBlank) {
        [self setQyParm_tip:self.qyParm_tip];
    } else {
        [self qyFunc_getData];
    }
}

- (void)setQyParm_tip:(NSString *)qyParm_tip {
    _qyParm_tip = qyParm_tip;
    return;
    if (!qyParm_tip.isNotBlank) {
        [self sethotData];
        return;
    }
    
    [self.dataSourceArray removeAllObjects];
    
    NSArray *array = [QYCLA_SearchTool qyFunc_getLeaderHistory];
    
    [self.dataSourceArray addObjectsFromArray:array];
    
    [self.qyParm_colletionView reloadData];
    
    [self.qyParm_searchFoundView removeAllSubviews];
    MJWeakSelf
    [QYCLA_TagViewModel CreatLeaderHotSuccessHandler:^(NSArray * _Nonnull titles, NSArray<NSDictionary *> * _Nonnull datas) {
        
        weakSelf.datas = datas;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            
            UIView *qyParm_lineView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, weakSelf.width, kScaleWidth(8))];
            qyParm_lineView.backgroundColor = kColor(0xf4f5fa);
            [weakSelf.qyParm_searchFoundView addSubview:qyParm_lineView];
            
            UILabel *qyParm_secondLabel = [[UILabel alloc] initWithFrame:CGRectMake(kScaleWidth(15), qyParm_lineView.bottom + kScaleWidth(20), kScaleWidth(65), kScaleWidth(23))];
            qyParm_secondLabel.text = @"热门推荐";
            qyParm_secondLabel.font = kGlobelRegularFont(16);
            qyParm_secondLabel.textColor = kTitleColor222;
            [weakSelf.qyParm_searchFoundView addSubview:qyParm_secondLabel];
            
            NSInteger row = 2;
            NSInteger qyParm_marign = 15;
            NSInteger w = weakSelf.width / row - qyParm_marign;
            
            NSArray *datas = titles;
            [datas enumerateObjectsUsingBlock:^(NSString *obj, NSUInteger idx, BOOL * _Nonnull stop) {
                
                NSMutableAttributedString *nicknameBase = [[NSMutableAttributedString alloc] init];
                NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@"  "];




                UILabel *label = [[UILabel alloc] init];
                label.tag = idx;
                label.font = kGlobelRegularFont(12);
                NSInteger col = idx % row;
                NSInteger r = idx / row;
                CGFloat shopX = col * w + qyParm_marign;
                CGFloat shopY = r * (kScaleWidth(20) + qyParm_marign) + (qyParm_secondLabel.bottom + kScaleWidth(24));
                label.frame = CGRectMake(shopX,shopY, w, kScaleWidth(20));
                [weakSelf.qyParm_searchFoundView addSubview:label];
                
                NSString *name = obj.length > 8 ? kstrForMat([obj substringWithRange:NSMakeRange(0, 8)], kHMD("...")) : obj;

                [nicknameBase yy_appendString:name];
                
                if (idx < 2) {
                    NSTextAttachment *attch = [[NSTextAttachment alloc] init];
                    attch.image = [QYCLA_Image qyFunc_imageNamed:kHMD("remen")];

                    attch.bounds = CGRectMake(0, 0, 11, 12);
                    NSAttributedString *string = [NSAttributedString attributedStringWithAttachment:attch];
                    [nicknameBase appendAttributedString:blank];
                    [nicknameBase appendAttributedString:string];
                }
                label.attributedText = nicknameBase;
                label.userInteractionEnabled = YES;
                
                [label addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(UITapGestureRecognizer *sender) {
                    
                    if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(qyFunc_HotLabelData:)]) {
                        [weakSelf.delegate qyFunc_HotLabelData:weakSelf.datas[sender.view.tag]];
                    }
                    
                }]];
            }];
            
        });
        
        
    }];
    
}

- (void)setIsRoom:(BOOL)isRoom{
    _isRoom = isRoom ;
    [self qyFunc_getData];
}

- (void)qyFunc_getData {
    
    [self.dataSourceArray removeAllObjects];
    
    NSArray *array;
    if (self.isRoom) {
        array = [QYCLA_SearchTool qyFunc_getLeaderHistory];;
    }else{
        array = [QYCLA_SearchTool qyFunc_getHistory];;
    }
    
    [self.dataSourceArray addObjectsFromArray:array];
    [self.qyParm_colletionView reloadData];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (self.dataSourceArray.count == 0) {
            self.titleLabel.hidden = YES;
            self.qyParm_deleteBotton.hidden = YES;
            self.qyParm_colletionView.hidden = YES;
            self.qyParm_searchFoundView.mj_y = 0;
            self.mj_h = 0;
        } else {
            self.titleLabel.hidden = NO;
            self.qyParm_deleteBotton.hidden = NO;
            self.qyParm_colletionView.hidden = NO;
            [self layoutSubviews];
        }
    });
}

- (void)sethotData {
    MJWeakSelf
    [QYCLA_TagViewModel CreatHotSuccessHandler:^(NSArray * _Nonnull titles,NSArray <NSDictionary *>*datas) {
        
        weakSelf.datas = datas;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            
            UIView *qyParm_lineView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, weakSelf.width, kScaleWidth(8))];
            qyParm_lineView.backgroundColor = kColor(0xf4f5fa);
            [weakSelf.qyParm_searchFoundView addSubview:qyParm_lineView];
            
            UILabel *qyParm_secondLabel = [[UILabel alloc] initWithFrame:CGRectMake(kScaleWidth(15), qyParm_lineView.bottom + kScaleWidth(20), kScaleWidth(65), kScaleWidth(23))];
            qyParm_secondLabel.text = @"热门推荐";
            qyParm_secondLabel.font = kGlobelRegularFont(16);
            qyParm_secondLabel.textColor = kTitleColor222;
            [weakSelf.qyParm_searchFoundView addSubview:qyParm_secondLabel];
            
            NSInteger row = 2;
            NSInteger qyParm_marign = 15;
            NSInteger w = weakSelf.width / row - qyParm_marign;
            
            NSArray *datas = titles;
            [datas enumerateObjectsUsingBlock:^(NSString *obj, NSUInteger idx, BOOL * _Nonnull stop) {
                
                NSMutableAttributedString *nicknameBase = [[NSMutableAttributedString alloc] init];
                NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@"  "];




                UILabel *label = [[UILabel alloc] init];
                label.tag = idx;
                label.font = kGlobelRegularFont(12);
                NSInteger col = idx % row;
                NSInteger r = idx / row;
                CGFloat shopX = col * w + qyParm_marign;
                CGFloat shopY = r * (kScaleWidth(20) + qyParm_marign) + (qyParm_secondLabel.bottom + kScaleWidth(24));
                label.frame = CGRectMake(shopX,shopY, w, kScaleWidth(20));
                [weakSelf.qyParm_searchFoundView addSubview:label];
                
                NSString *name = obj.length > 8 ? kstrForMat([obj substringWithRange:NSMakeRange(0, 8)], kHMD("...")) : obj;

                [nicknameBase yy_appendString:name];
                
                if (idx < 2) {
                    NSTextAttachment *attch = [[NSTextAttachment alloc] init];
                    attch.image = [QYCLA_Image qyFunc_imageNamed:kHMD("remen")];

                    attch.bounds = CGRectMake(0, 0, 11, 12);
                    NSAttributedString *string = [NSAttributedString attributedStringWithAttachment:attch];
                    [nicknameBase appendAttributedString:blank];
                    [nicknameBase appendAttributedString:string];
                }
                label.attributedText = nicknameBase;
                label.userInteractionEnabled = YES;
                
                [label addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(UITapGestureRecognizer *sender) {
                    
                    if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(qyFunc_HotLabelData:)]) {
                        [weakSelf.delegate qyFunc_HotLabelData:weakSelf.datas[sender.view.tag]];
                    }
                    
                }]];
            }];
            
        });
        
    }];
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZESearchHistoryCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    cell.qyParm_historyLabel.text = self.dataSourceArray[indexPath.item];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    NSString *string = self.dataSourceArray[indexPath.item];
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyParm_historyView:didClickToSearch:)]) {
        [self.delegate qyParm_historyView:self didClickToSearch:string];
    }
    
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    
    NSString *string = self.dataSourceArray[indexPath.item];
    return CGSizeMake(([string qyFunc_sizeWithFont:LABEL_FONT].width + kScaleWidth(40)), kScaleWidth(28));
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat titleLabelX = kScaleWidth(16);
    CGFloat titleLabelY = kScaleWidth(15);
    CGFloat titleLabelW = [self.titleLabel.text qyFunc_sizeWithFont:self.titleLabel.font].width;
    CGFloat titleLabelH = kScaleWidth(16);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat deleteBottonW = kScaleWidth(40);
    CGFloat deleteBottonX = self.width - titleLabelX - deleteBottonW;
    CGFloat deleteBottonY = titleLabelY;
    CGFloat deleteBottonH = kScaleWidth(40);
    self.qyParm_deleteBotton.frame = CGRectMake(deleteBottonX, deleteBottonY, deleteBottonW, deleteBottonH);
    
    CGFloat tagsX = 0;
    CGFloat tagsY = kScaleWidth(42);
    CGFloat tagsW = self.width - tagsX * 2;
    CGFloat tagsH = self.qyParm_colletionView.contentSize.height + kScaleWidth(30);
    self.qyParm_colletionView.frame = CGRectMake(tagsX, tagsY, tagsW, tagsH);
    self.height = CGRectGetMaxY(self.qyParm_colletionView.frame);
}

@end

 








