
#define  FASTLABEL_FONT   kGlobelMediumFont(12)
#define  ITEM_HEIGHT ceil(kScaleWidth(25))
#import "QYCLA_VoiceRoomFastReplyView.h"
#import "QYCLA_HorizontalFitFlowLayout.h"

@interface YZEVoiceRoomFastRepyCell : UICollectionViewCell
@property (nonatomic, weak) UILabel *qyParm_fastLabel;
@end

@implementation YZEVoiceRoomFastRepyCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        UILabel *qyParm_fastLabel = [[UILabel alloc] init];
        qyParm_fastLabel.textAlignment =NSTextAlignmentCenter;
        qyParm_fastLabel.font = FASTLABEL_FONT;
        qyParm_fastLabel.backgroundColor = kColor(0xffffff);
        qyParm_fastLabel.textColor = kTitleColor222;
        [self.contentView addSubview:qyParm_fastLabel];
        self.qyParm_fastLabel = qyParm_fastLabel;

        
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.qyParm_fastLabel.frame = self.bounds;
    [self.qyParm_fastLabel qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_fastLabel.height * 0.5];
   
}



@end

@interface QYCLA_VoiceRoomFastReplyView ()<UICollectionViewDataSource, UICollectionViewDelegate, YZEHorizontalFitFlowLayoutDelegate>
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@end

static NSString * const reuseId = @"YZEVoiceRoomFastRepyCell";
@implementation QYCLA_VoiceRoomFastReplyView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    QYCLA_HorizontalFitFlowLayout  *layout = [[QYCLA_HorizontalFitFlowLayout alloc] init];
    layout.delegate = self;
    layout.minimumLineSpacing = kScaleWidth(15);
    layout.estimatedItemSize = CGSizeMake(ceil(kScaleWidth(180)), ITEM_HEIGHT);
    layout.scrollDirection =  UICollectionViewScrollDirectionHorizontal;
    layout.sectionInset = UIEdgeInsetsMake(0,kScaleWidth(15),0,kScaleWidth(15));
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.showsHorizontalScrollIndicator = NO;
    collectionView.backgroundColor = [UIColor clearColor];
    collectionView.delegate = self;
    collectionView.dataSource = self;
    [collectionView registerClass:[YZEVoiceRoomFastRepyCell class] forCellWithReuseIdentifier:reuseId];
    [self addSubview:collectionView];
    self.collectionView = collectionView;
}

- (void)qyFunc_setViewDataWithArray:(NSArray<NSString *> *)Array {
    
    [self.dataSourceArray removeAllObjects];
    
    [self.dataSourceArray addObjectsFromArray:Array];
 
    [self.collectionView reloadData];
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.dataSourceArray.count;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    
    YZEVoiceRoomFastRepyCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    cell.qyParm_fastLabel.text = self.dataSourceArray[indexPath.row];
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    NSString *string = self.dataSourceArray[indexPath.row];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_replyViewDidSendMessage:)]) {
        [self.delegate qyFunc_replyViewDidSendMessage:string];
    }
    
}


- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    
    NSString *string = self.dataSourceArray[indexPath.row];
    CGSize size = [string qyFunc_sizeWithFont:FASTLABEL_FONT];
    return CGSizeMake(ceil(size.width + kScaleWidth(28)), ITEM_HEIGHT);
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat collectionViewH = ITEM_HEIGHT;
    CGFloat collectionViewX = 0;
    CGFloat collectionViewY = (self.height - collectionViewH) * 0.5;
    CGFloat collectionViewW = self.width - collectionViewX * 2;
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);

}

@end
